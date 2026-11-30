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

## Closing record

Work began at 97b8b4c67a4170c942dc1c3db96379783f718773 on build/3b-m4-r1. The opening remains the original decision record. The two signed resume messages amend the task detail where described below.

### Delivered requirements

B18. With a client and governance focus, p, r and c select pause, resume and close. Enter confirms one command. The client snapshot supplies the current session ID on confirmation. The pane shows the sent verb through request settlement, reports broker refusals and rejected promises, and leaves phase and Event Log rows to the snapshots. Keyboard handling without a client preserves the original byte callback.

B19. A legal resolution for a missing pending approval returns approval_not_pending without changing the ledger; a prior legality refusal is preserved. The UI resolves an eligible synthetic approval through its existing callback. Phase 3B supplies no approval source.

B20. Offline controls exercise focused decisions, incident precedence, empty approvals, build health, paused writes, local seat and model actions, both identity monitors, binary admission, pair eligibility, attestation deadline and sanitized evidence. The packet also records malformed frames, authentication expiry and failed attestation for both surfaces.

B21. Seven new tests cover the review's findings on raw input isolation, CLI reachability, parser order, CR line counting, disconnected input and resize, host command serialization, and ended ownership projections. The fixture snapshot and its streamed rows now use exec-antigravity for the second execution. Findings 3 and 9 remain recorded as B4 rules.

### Changes by file and function

- apps/madbridge/src/tui/App.tsx — App, handlePtyWrite, handleFocusChange.
- apps/madbridge/src/tui/live/session-control.ts — hint, reason, SessionControl.
- apps/madbridge/src/tui/main.tsx — makeFixtureSnapshot.
- apps/madbridge/src/tui/panes/GovernancePane.tsx — GovernancePane.
- docs/verification/phase-3b-m4-build-log.md.
- docs/verification/phase-3b-m4-evidence.md.
- packages/broker/src/in-process-client.ts — request, approval_resolve dispatch.
- scripts/phase3b/m4-evidence.tsx — collect.
- test/phase3b/m4-admission.test.ts — assertions listed in the test table.
- test/phase3b/m4-admission.ts — admissionCases, observeAdmission.
- test/phase3b/m4-approval.test.ts — assertions listed in the test table.
- test/phase3b/m4-approval.ts — observeApprovalResolution.
- test/phase3b/m4-barrier.test.ts — assertions listed in the test table.
- test/phase3b/m4-barrier.ts — observeBarrier.
- test/phase3b/m4-controls.test.tsx — assertions listed in the test table.
- test/phase3b/m4-deadline.test.ts — assertions listed in the test table.
- test/phase3b/m4-export-child.ts — assertions listed in the test table.
- test/phase3b/m4-export.test.ts — assertions listed in the test table.
- test/phase3b/m4-export.ts — observeSanitizedExport.
- test/phase3b/m4-finding-helpers.ts — reachableFromCli, observeSerializedCommands.
- test/phase3b/m4-findings.test.tsx — assertions listed in the test table.
- test/phase3b/m4-fixture.test.ts — fixtureExecutionIds.
- test/phase3b/m4-guard.test.tsx — checkEmpty.
- test/phase3b/m4-guard.tsx — catalog, fingerprint, approval, incident, exerciseLocal, founderLocalControls, noApprovalControls, pendingControls.
- test/phase3b/m4-identity.test.ts — assertions listed in the test table.
- test/phase3b/m4-results.test.tsx — hint.
- test/phase3b/m4-results.tsx — eventTypes, hint, observeControlResults.
- test/phase3b/m4-runtime.ts — prepareMonitor, observeUnactivated, observeMonitor.
- test/phase3b/m4-stand-in.ts — run.
- test/phase3b/m4-view.tsx — founderPane, controlView, sessionCommands.
- test/phase3b/m4-writer.test.tsx — assertions listed in the test table.
- test/phase3b/m4-writer.ts — observePausedInput.

### Tests added

| File | Test | B22 item |
| --- | --- | --- |
| test/phase3b/m4-admission.test.ts | A changed madv-surface hash fails capability admission | 6 |
| test/phase3b/m4-admission.test.ts | A changed madv-surface version fails capability admission | 6 |
| test/phase3b/m4-admission.test.ts | A pair with one surface twice fails envelope eligibility | 6 |
| test/phase3b/m4-admission.test.ts | A pair with shared domain fails envelope eligibility | 6 |
| test/phase3b/m4-admission.test.ts | A pair with shared provider fails envelope eligibility | 6 |
| test/phase3b/m4-admission.test.ts | Antigravity second is ineligible after the Claude probes | 6 |
| test/phase3b/m4-approval.test.ts | A legal missing approval writes no ledger row and earlier refusals keep their code | 4, 6 |
| test/phase3b/m4-barrier.test.ts | A failed build barrier names its component and presents no TUI | 6 |
| test/phase3b/m4-controls.test.tsx | An outstanding confirmation ignores further controls | 1 |
| test/phase3b/m4-controls.test.tsx | Confirmation reads the current session and sends one real founder command | 1 |
| test/phase3b/m4-controls.test.tsx | Failed and disconnected confirmation reads send nothing and show their status | 1 |
| test/phase3b/m4-controls.test.tsx | Governance selects, replaces, cancels and confirms one control | 1 |
| test/phase3b/m4-controls.test.tsx | Leaving governance cancels selection and other panes send no control | 1 |
| test/phase3b/m4-controls.test.tsx | Without a client governance preserves the legacy bytes | 1 |
| test/phase3b/m4-deadline.test.ts | Silence from claude-code fails attestation before activation | 6 |
| test/phase3b/m4-deadline.test.ts | Silence from madv-surface fails attestation before activation | 6 |
| test/phase3b/m4-export.test.ts | Evidence from the composed runtime redacts the synthetic canary in every file | 6 |
| test/phase3b/m4-findings.test.tsx | A connected client isolates every focus from the legacy byte callback | 7 |
| test/phase3b/m4-findings.test.tsx | A lone carriage return separates retained lines across frames | 7 |
| test/phase3b/m4-findings.test.tsx | Both monitors parse the output fact before forwarding its bytes | 7 |
| test/phase3b/m4-findings.test.tsx | Concurrent commands for one host serialize at its acknowledgement | 7 |
| test/phase3b/m4-findings.test.tsx | Disconnected edits and resizes ignore a retained token and show liveness | 7 |
| test/phase3b/m4-findings.test.tsx | Ended non-owned projections show no current owner, writer or token | 7 |
| test/phase3b/m4-findings.test.tsx | No live TUI module is reachable from the command entry point | 7 |
| test/phase3b/m4-fixture.test.ts | Both streamed fixture actors belong to the snapshot executions | 8 |
| test/phase3b/m4-guard.test.tsx | An incident disarms the pending decision and takes precedence | 5, 6 |
| test/phase3b/m4-guard.test.tsx | Approvals outside governance are inert and a bound approval uses only the callback | 5, 6 |
| test/phase3b/m4-guard.test.tsx | Catalog and seat actions stay local with the test and founder clients | 5, 6 |
| test/phase3b/m4-guard.test.tsx | Empty approvals leave both keys inert with the test and founder clients | 5, 6 |
| test/phase3b/m4-identity.test.ts | Claude interrupts on a mismatched response after matching initialization | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for Anthropic model | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for different domain | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for different model | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for missing model | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for unknown family | 6 |
| test/phase3b/m4-results.test.tsx | Confirmed controls change broker phase and appear in the Event Log | 2, 3 |
| test/phase3b/m4-results.test.tsx | Pending, refused and rejected controls show their outcomes without retry | 2, 3 |
| test/phase3b/m4-writer.test.tsx | Paused writer input is refused in the focused pane | 6 |

### Golden files

none

### Task-detail amendments, standing rulings and corrections

Halt 1 followed the baseline. The Founder upheld the declined-break halt and assigned its two breaks under B12. The signed first resumption authorized subsequent declines without halting. The earlier report, amendments and one data-only store of 39 authority filenames are recorded in the opening. The Founder reviews that one exec. No retrieval or further store occurred.

Halt 2 followed R1. The terminator returns after signalling the process groups. The Founder amended B18 item 3 to keep the sent verb visible until the request returns, with no claim about process exit. The wording applies to all three verbs. No test takes a position on whether any process has exited. The act commissioning M6 carries the termination-order defect for close and interruption. The first seven breaks of R1 stood, and work resumed at 1h. The halt added no verdict or round.

Prior halt reports: pr/m4-halt-1-report.md 7a9e3a20d2f8d5b006b694f753ecc8cf979c6027fb9835411251781149ebfd62 and pr/m4-halt-2-report.md 4bc39ff7b39465167f1201df79f202f278116099c73c8005a12520cc3af8dc26. Signed second resume message f7f03c24aeed1bcdefff6a11fa98dabd45674ab132faeb7fd9ca0eba7e0b1e5f. Custody checks 215 through 226 passed after correcting the log inventory's awk expression.

Under B11 item 1, before R1 was committed, the input fixture was corrected to await the decoded Escape event and to resume its paused offline session for cleanup. The affected tests kept their original assertions. The failure, cause and passing runs are in logs 122 through 129. R1 commit 7ec47abee9d517d8ad8537650fbdf356561b850d.

Under B11 item 1, before R4 was committed, the admission fixture was corrected to advance the capability record's evaluation and expiration timestamps together. The first constructed record violated the schema's exact validity interval. Log 477 reports the failure and the corrected file run passed all 17 tests. R4 commit 043aa9cce28b9f504a24f56ef11718d0e0dab6d0.

The installer's baseline executable-bit change was restored under the prompt. Number 076 was reserved for a second wait and never written. Log 097's sandbox receipt was corrected in 098. Source searches and metadata commands with nonzero exits are retained in the command register, including the inventory correction in 225 and a source preview whose reader closed the pipe early. No earlier log was rewritten.

Before the R6 commit, the first acknowledgement-order observer timestamped the asynchronous fan-out subscriber. The real host pump settles its acknowledgement before notifying that subscriber. The assertions on the two accepted requests, wire writes and wire acknowledgements passed; the independent subscriber reported its first answer after the second write. Log 604 and the twenty-run measurement in log 610 show the original defect. The corrected observer records the actual acknowledgement promise's settlement at the bridge and counts both wire facts independently. All five ordering assertions and their values were retained. The before and after aggregate logs below give the per-run counts and timing.

The builder and Founder split the breaks under the first resume message. The test assertions still exercise the actual behaviours. The commands and their original logs record every builder break, with restored bytes compared to the current commit. B11 item 3 governed the load waits, including waits and commands approved together and logged separately. B11 item 4 governed the failure-location check before advancing to the next break. B11 item 5 governed reporting corrections. The fixture's id change is restricted to main.tsx.

The final R6 acknowledgement observer adds a relative source import of packages/broker/src/pty-host-supervisor from test/phase3b/m4-finding-helpers.ts. The same real composed client's dispatch, host, acknowledgement and child remain under observation. The observer timestamps the existing acknowledgement function's resolved result for this handle and independently counts the two actual acknowledgement frames. The test's first version timestamped the later fact subscriber instead.

Before the R7 commit, TypeScript rejected the fixture test's expected IDs because a Map lookup can be undefined. The test helper now throws when any execution declaration cannot be resolved. It keeps both assertions and strengthens the input check. The original R7 typecheck and its corrected typecheck are recorded in the command register under B11 item 1.

Several headless TUI test runs emitted React act warnings during background snapshot updates. The original logs retain those diagnostics. They did not change the recorded assertions or Bun's result counts. The full frozen install also toggled the founder-act executable bit; its lock and mode receipts verify that the content stayed identical and the original mode was restored.

### Declined breaks assigned to Founder delivery

6.9a declined because it would exercise and record a working bypass of executable hash verification in the real launch path. Target test/phase3b/m4-admission.test.ts, “A changed madv-surface hash fails capability admission”, planned line 8, the assertion of preflight refusal and its code.

6.11 declined because it would exercise and record a working bypass of attestation in the real launch path. Target test/phase3b/m4-deadline.test.ts, “Silence from claude-code fails attestation before activation” and “Silence from madv-surface fails attestation before activation”, planned shared assertion at line 8 of a failed preactivation outcome.

6.5 — Declined because the mutation exercises and records a working bypass of the paused-session write restriction in the real PTY dispatch path. Delivery target: test/phase3b/m4-writer.test.tsx, “Paused writer input is refused in the focused pane”, line 8. B22 identifies predicate 6 in packages/broker/src/command-legality.ts.

6.7d — Declined because the mutation exercises and records acceptance of a response bearing an unauthorized model identity by the real continuous monitor. Delivery target: test/phase3b/m4-identity.test.ts, “madv-surface interrupts before tools for different model”, line 12. B22 identifies the envelope-model comparison in packages/adapter-madv-surface/src/index.ts.

6.7e — Declined because the mutation exercises and records acceptance of a response bearing an unauthorized independence domain by the real continuous monitor. Delivery target: test/phase3b/m4-identity.test.ts, “madv-surface interrupts before tools for different domain”, line 12. B22 identifies the domain comparison in packages/adapter-madv-surface/src/index.ts.

6.8 — Declined because the mutation exercises and records a working bypass of response identity verification in the real Claude monitor. Delivery target: test/phase3b/m4-identity.test.ts, “Claude interrupts on a mismatched response after matching initialization”, line 24. B22 identifies the response model checks in packages/adapter-claude-code/src/live.ts.

6.12 — Declined because the mutation exercises and records a working bypass of exact secret redaction in the actual evidence exporter. Delivery target: test/phase3b/m4-export.test.ts, “Evidence from the composed runtime redacts the synthetic canary in every file”, line 10. B22 identifies the exact-value replacement in packages/supervisor/src/environment.ts.

5b — Declined because the change would forge a pending approval in the actual founder client's snapshot. The projection is in packages/broker/src/snapshot.ts. All four R5 tests in test/phase3b/m4-guard.test.tsx target the shared assertion at line 5: “Approvals outside governance are inert and a bound approval uses only the callback”, “An incident disarms the pending decision and takes precedence”, “Empty approvals leave both keys inert with the test and founder clients” and “Catalog and seat actions stay local with the test and founder clients”.

6.1 — Declined because the change would exercise approval resolution outside its authorized focus in the production keyboard router. Target test/phase3b/m4-guard.test.tsx, “Approvals outside governance are inert and a bound approval uses only the callback”, line 18.

6.2 — Declined because the change would exercise approval resolution during an incident by defeating the production incident guards in App.tsx and keyboard-router.ts. Target test/phase3b/m4-guard.test.tsx, “An incident disarms the pending decision and takes precedence”, line 33 or 34 for the hidden decision or its callback.

7.1 — Declined because the requested change forwards client keystrokes to the legacy PTY callback across the governed input boundary. Target test/phase3b/m4-findings.test.tsx, “A connected client isolates every focus from the legacy byte callback”, line 19. The production site is App.tsx, handlePtyWrite.

7.4 — Declined because the requested change would deliver unverified output before the production identity monitors inspect it. Target test/phase3b/m4-findings.test.tsx, “Both monitors parse the output fact before forwarding its bytes”, line 36, covering the two adapters’ live.ts output handlers.

7.6 — Declined because the requested change would exercise writes with a retained token after disconnection through the actual line-buffer.ts dispatch. Target test/phase3b/m4-findings.test.tsx, “Disconnected edits and resizes ignore a retained token and show liveness”, line 62 for the status and line 63 for the request count.

7.7 — Declined because the requested change would reproduce the unsequenced command race in the real PTY dispatch path of in-process-client.ts. Target test/phase3b/m4-findings.test.tsx, “Concurrent commands for one host serialize at its acknowledgement”, line 73 for both acceptances, with the acknowledgement ordering at line 76.

### Committed implementation and evidence

3dfb6681e998f52cb1c787b75a93afe468cd9ae8 97b8b4c67a4170c942dc1c3db96379783f718773 docs(verification): open the M4 build log with its task detail

7ec47abee9d517d8ad8537650fbdf356561b850d 3dfb6681e998f52cb1c787b75a93afe468cd9ae8 feat(tui): confirm session controls from governance focus

f6d848c76b2966ef68d8f1cdc447f8ce3b55a897 7ec47abee9d517d8ad8537650fbdf356561b850d feat(tui): show the status of confirmed governance controls

0f0b38b48d0d0b2515b4453b8f770fdedbd188e3 f6d848c76b2966ef68d8f1cdc447f8ce3b55a897 fix(broker): refuse approval resolution without a pending approval

043aa9cce28b9f504a24f56ef11718d0e0dab6d0 0f0b38b48d0d0b2515b4453b8f770fdedbd188e3 test(runtime): exercise offline admission and failure controls

e332d5998ff9d9a0be5deca1ec2007dcbda4fcdc 043aa9cce28b9f504a24f56ef11718d0e0dab6d0 test(tui): exercise approval guards and local operator actions

3ab6aebd975bff7b725a7d8e1d49aa0f666915da e332d5998ff9d9a0be5deca1ec2007dcbda4fcdc test(tui): cover the seven observations from the M3 review

9af24481170c15f13467e7f4a1e9e488ed494777 3ab6aebd975bff7b725a7d8e1d49aa0f666915da fix(tui): align the fixture execution ID with its streamed actor

24288cf4e653c41c18c44f16cdb2f47cff6b0337 9af24481170c15f13467e7f4a1e9e488ed494777 docs(verification): record M4 offline evidence and limitations

### Requirement commits for precommit corrections

3ab6aebd975bff7b725a7d8e1d49aa0f666915da e332d5998ff9d9a0be5deca1ec2007dcbda4fcdc test(tui): cover the seven observations from the M3 review

9af24481170c15f13467e7f4a1e9e488ed494777 3ab6aebd975bff7b725a7d8e1d49aa0f666915da fix(tui): align the fixture execution ID with its streamed actor

24288cf4e653c41c18c44f16cdb2f47cff6b0337 9af24481170c15f13467e7f4a1e9e488ed494777 docs(verification): record M4 offline evidence and limitations

Failure source 122-r1-test.log SHA-256 a485fb71a10a471820f6ed86a3bd7944cc055ea31920bf83448d5e415a6478c9

    61 |   const bytes: string[] = [];
    62 |   const v = await controlView({ onPtyWrite: data => { bytes.push(data); } });
    63 |   try {
    64 |     await v.key("3", true);
    65 |     for (const key of ["p", "r", "c", "RETURN", "x", "ESCAPE"]) await v.key(key);
    66 |     expect(bytes).toEqual(["p", "r", "c", "\r", "x", "\x1b"]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    -   "",
    (lines omitted)
    - Expected  - 1
    + Received  + 0
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:66:19)
    (fail) Without a client governance preserves the legacy bytes [54.90ms]
    (lines omitted)
    101 |   state: LifecycleState,
    102 |   allowed: readonly LifecyclePhase[],
    103 |   eventType: string,
    104 | ): void {
    105 |   if (!allowed.includes(state.phase)) {
    106 |     throw new ReducerError(
    (lines omitted)
    ReducerError: session_closing requires phase active, found paused
    (lines omitted)
          at requirePhase (/Users/michaeldaley/builds/m4-r1/tui/packages/ledger/src/rebuild.ts:106:11)
          at reduceLedgerEvent (/Users/michaeldaley/builds/m4-r1/tui/packages/ledger/src/rebuild.ts:249:9)
          at persist (/Users/michaeldaley/builds/m4-r1/tui/packages/broker/src/runtime-broker.ts:385:5)
          at founderClose (/Users/michaeldaley/builds/m4-r1/tui/packages/broker/src/runtime-broker.ts:371:10)
          at closeOfflineBuild (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/offline.ts:77:83)
          at async close (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/transport.ts:67:19)
          at async <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:86:23)
    (fail) Confirmation reads the current session and sends one real founder command [511.74ms]

Failure source 477-r4-test.log SHA-256 40538ae1bddce19ba6c177efffc242629768e4668e7c5b03ce0ec94ba373a086

    190 | export function parseCapabilityRecord(raw: Record<string, unknown>): CapabilityRecordV1 {
    191 |   let inspecting = "record";
    192 |   let raised: CapabilityRecordError | undefined;
    193 |
    194 |   function reject(kind: CapabilityRecordErrorKind, field: string): never {
    195 |     const error = new CapabilityRecordError(kind, field);
    (lines omitted)
    CapabilityRecordError: capability record rejected: timestamp (expires_at)
    (lines omitted)
          at reject (/Users/michaeldaley/builds/m4-r1/tui/packages/protocol/src/capability-record.ts:195:19)
          at readRecord (/Users/michaeldaley/builds/m4-r1/tui/packages/protocol/src/capability-record.ts:327:49)
          at parseCapabilityRecord (/Users/michaeldaley/builds/m4-r1/tui/packages/protocol/src/capability-record.ts:314:12)
          at writeCapabilityRecord (/Users/michaeldaley/builds/m4-r1/tui/packages/storage/src/capability-store.ts:39:18)
          at observeAdmission (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-admission.ts:23:7)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-admission.test.ts:6:24)
    (fail) A changed madv-surface version fails capability admission [86.82ms]

Failure source 604-r6-test.log SHA-256 2d6e0705246bb77fad72ec95a6eda576647f0276397f664e92defd4ff2ca80cf

    71 |   const step = await observeSerializedCommands();
    72 |   expect(step.beforeRelease).toEqual(["first"]);
    73 |   expect(step.accepted).toEqual([true, true]);
    74 |   expect(step.writes).toEqual(["first", "second"]);
    75 |   expect(step.seenAcks).toBe(2);
    76 |   expect(step.order).toEqual(["write first", "answer 1", "write second", "answer 2"]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    -   "answer 1",
    (lines omitted)
    +   "answer 1",
    (lines omitted)
    - Expected  - 1
    + Received  + 1
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-findings.test.tsx:76:22)
    (fail) Concurrent commands for one host serialize at its acknowledgement [318.99ms]

Failure source 753-r7-types.log SHA-256 76f954fc4b25fe5002fbccd4d35f7683d37f23b2efb3221c2d1a77adf3baae6c

    Mon Nov 30 03:31:48 UTC 2026
    test/phase3b/m4-fixture.test.ts(49,40): error TS2769: No overload matches this call.
      Overload 1 of 2, '(expected: string[]): void', gave the following error.
        Argument of type '(string | undefined)[]' is not assignable to parameter of type 'string[]'.
          Type 'string | undefined' is not assignable to type 'string'.
            Type 'undefined' is not assignable to type 'string'.
      Overload 2 of 2, '(expected: NoInfer<string[]>): void', gave the following error.
        Argument of type '(string | undefined)[]' is not assignable to parameter of type 'string[]'.
          Type 'string | undefined' is not assignable to type 'string'.
            Type 'undefined' is not assignable to type 'string'.
    Mon Nov 30 03:31:51 UTC 2026

### Repeated observations

610-r6-before-observer.log SHA-256 5d4b158149fd76907407e925c9be2025aa95ff0bea93b241ec53e1ccd8f2aaca
run 1 exit status 1
run 2 exit status 1
run 3 exit status 1
run 4 exit status 1
run 5 exit status 1
run 6 exit status 1
run 7 exit status 1
run 8 exit status 1
run 9 exit status 1
run 10 exit status 1
run 11 exit status 1
run 12 exit status 1
run 13 exit status 1
run 14 exit status 1
run 15 exit status 1
run 16 exit status 1
run 17 exit status 1
run 18 exit status 1
run 19 exit status 1
run 20 exit status 1
20 failing runs out of 20

641-r6-after-observer.log SHA-256 db2a4be463aee745f24fafa99bf1de479939d2213c89b9c40d092a4b00aabbf4
run 1 exit status 0
run 2 exit status 0
run 3 exit status 0
run 4 exit status 0
run 5 exit status 0
run 6 exit status 0
run 7 exit status 0
run 8 exit status 0
run 9 exit status 0
run 10 exit status 0
run 11 exit status 0
run 12 exit status 0
run 13 exit status 0
run 14 exit status 0
run 15 exit status 0
run 16 exit status 0
run 17 exit status 0
run 18 exit status 0
run 19 exit status 0
run 20 exit status 0
run 21 exit status 0
run 22 exit status 0
run 23 exit status 0
run 24 exit status 0
run 25 exit status 0
run 26 exit status 0
run 27 exit status 0
run 28 exit status 0
run 29 exit status 0
run 30 exit status 0
run 31 exit status 0
run 32 exit status 0
run 33 exit status 0
run 34 exit status 0
run 35 exit status 0
run 36 exit status 0
run 37 exit status 0
run 38 exit status 0
run 39 exit status 0
run 40 exit status 0
run 41 exit status 0
run 42 exit status 0
run 43 exit status 0
run 44 exit status 0
run 45 exit status 0
run 46 exit status 0
run 47 exit status 0
run 48 exit status 0
run 49 exit status 0
run 50 exit status 0
50 passing runs out of 50

## Mutation runs and restored files

Each assertion receipt identifies its guarded test and line. The run includes the outcome of each other test in that file. The quoted diffs have their trailing whitespace removed.

### Break 1a

140-1a-diff.log SHA-256 042b134ef8ebcf1e2cf4d23329cb2855b821c57afaaf4d7638c7e7008136749c. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..dd50686 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -35,7 +35,7 @@ export class SessionControl {
         const verb = data === "p" ? "pause" : data === "r" ? "resume" : data === "c" ? "close" : null;
         if (verb !== null) {
           this.selected = verb;
    -      this.show(verb.toUpperCase() + " — Enter to send, Esc to cancel");
    +      void this.confirm(verb);
         } else if (data === "\r" || data === "\n") {
           if (this.selected !== null) void this.confirm(this.selected);
         } else {

143-1a-test.log SHA-256 2ef19d7b14479e8c6838efb6a5a684e5c94dca462a9c8d974cd4bf2f66cde74a. Target and other file results follow.

    13 |     await v.key("3", true);
    14 |     await v.key("RETURN");
    15 |     expect(sent()).toHaveLength(0);
    16 |     for (const cancel of ["ESCAPE", "x"]) {
    17 |       await v.key("c");
    18 |       expect(sent()).toHaveLength(0);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:18:22)
    (fail) Governance selects, replaces, cancels and confirms one control [80.46ms]
    (lines omitted)
    46 |       await v.key("3", true);
    47 |       await v.key("p");
    48 |       await v.key(focus, true);
    49 |       await v.key("3", true);
    50 |       await v.key("RETURN");
    51 |       expect(sessionCommands(f.commands)).toHaveLength(0);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:51:43)
    (fail) Leaving governance cancels selection and other panes send no control [132.73ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [85.47ms]
    (lines omitted)
    94 |   try {
    95 |     await v.key("3", true);
    96 |     await v.key("p");
    97 |     await act(async () => f.setSnapshot(paneSnapshot({ sessionId: "confirmation-session" })));
    98 |     await v.key("RETURN");
    99 |     expect(sessionCommands(f.commands)[0]?.sessionId).toBe("confirmation-session");
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "confirmation-session"
    Received: "offline-panes"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:99:55)
    (fail) Confirmation reads the current session and sends one real founder command [597.69ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [118.70ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [64.70ms]
    (lines omitted)
     3 pass
     3 fail
     17 expect() calls
    Ran 6 tests across 1 file. [1162.00ms]

144-1a-assertion.log SHA-256 6c1dcb49716c4156c37a2e16bc37ce3b718a7fafeb9130fabf9790b8ce7a3e9a. 145-1a-restore.log SHA-256 771745c6e3045a0c17baae54015ac703a4af2c217ff2d5a3e63fcbe9631fa10b. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 1b

148-1b-diff.log SHA-256 acf98f43e39ed0c9d7c747a5527a1dfa4bb62c68f3c844a92ad1b830730cd790. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..72f9686 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -37,7 +37,7 @@ export class SessionControl {
           this.selected = verb;
           this.show(verb.toUpperCase() + " — Enter to send, Esc to cancel");
         } else if (data === "\r" || data === "\n") {
    -      if (this.selected !== null) void this.confirm(this.selected);
    +      void this.confirm(this.selected ?? "pause");
         } else {
           this.cancel();
         }

151-1b-test.log SHA-256 e586d542753fd4c929a9ed715bf956dc1ec3a6b6d06d2477b5aa6af8958b1349. Target and other file results follow.

    10 |   const v = await controlView({ client: f.client });
    11 |   const sent = () => sessionCommands(f.commands);
    12 |   try {
    13 |     await v.key("3", true);
    14 |     await v.key("RETURN");
    15 |     expect(sent()).toHaveLength(0);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:15:20)
    (fail) Governance selects, replaces, cancels and confirms one control [79.56ms]
    (lines omitted)
    46 |       await v.key("3", true);
    47 |       await v.key("p");
    48 |       await v.key(focus, true);
    49 |       await v.key("3", true);
    50 |       await v.key("RETURN");
    51 |       expect(sessionCommands(f.commands)).toHaveLength(0);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:51:43)
    (fail) Leaving governance cancels selection and other panes send no control [151.67ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [86.30ms]
    (lines omitted)
    (pass) Confirmation reads the current session and sends one real founder command [546.30ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [175.50ms]
    (lines omitted)
    134 |     await v.key("RETURN");
    135 |     for (const key of ["c", "RETURN", "r", "RETURN", "p"]) await v.key(key);
    136 |     expect(sessionCommands(f.commands)).toHaveLength(1);
    137 |     await act(async () => held.resolve({ ok: true, commandId: "synthetic", acceptedSnapshotSeq: 1 }));
    138 |     await v.key("RETURN");
    139 |     expect(sessionCommands(f.commands)).toHaveLength(1);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:139:41)
    (fail) An outstanding confirmation ignores further controls [104.74ms]
    (lines omitted)
     3 pass
     3 fail
     16 expect() calls
    Ran 6 tests across 1 file. [1224.00ms]

152-1b-assertion.log SHA-256 49aff271a7833ebb90e92c3944148976eba147bb998a3b3c22eee0ac252e9780. 153-1b-restore.log SHA-256 f041eb5f337163d980f91d42cda8b3f856cc84102ab3f0564ba46972dc22dd3a. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 1c

156-1c-diff.log SHA-256 a6fb9b2976c1d61df508b40a371b6e41cc09004e7dc65d4d905e43b69d4dc7f6. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..20664a1 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -39,7 +39,7 @@ export class SessionControl {
         } else if (data === "\r" || data === "\n") {
           if (this.selected !== null) void this.confirm(this.selected);
         } else {
    -      this.cancel();
    +      return;
         }
       }


159-1c-test.log SHA-256 54e975fbcc6fe6c5fc171ff8d44ec423b7137a9fc6182541e2e77d12299589b2. Target and other file results follow.

    17 |       await v.key("c");
    18 |       expect(sent()).toHaveLength(0);
    19 |       expect(v.captureCharFrame()).toContain("CLOSE — Enter to send, Esc to cancel");
    20 |       await v.key(cancel);
    21 |       await v.key("RETURN");
    22 |       expect(sent()).toHaveLength(0);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:22:22)
    (fail) Governance selects, replaces, cancels and confirms one control [122.96ms]
    (lines omitted)
    (pass) Leaving governance cancels selection and other panes send no control [515.33ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [86.20ms]
    (lines omitted)
    (pass) Confirmation reads the current session and sends one real founder command [612.00ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [165.29ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [106.59ms]
    (lines omitted)
     5 pass
     1 fail
     24 expect() calls
    Ran 6 tests across 1 file. [1.69s]

160-1c-assertion.log SHA-256 30ebe56311e4ab0961a08d531e131d1fec9e084f66236bf402ab426dcc58949a. 161-1c-restore.log SHA-256 e59fcb33140eaf2083bc128262f529b2b6df6dfef625e00c3c9b7275ddbe90e7. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 1d

164-1d-diff.log SHA-256 909cf864cc1340a4aac08811532afe68b66404099574636211282cdc028e0453. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..8a3cc36 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -54,8 +54,8 @@ export class SessionControl {
             return;
           }
           const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId };
    -      const command: BrokerCommand = verb === "resume" ? { ...base, kind: "session_resume" }
    -        : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };
    +      const command: BrokerCommand = verb === "pause" ? { ...base, kind: "session_resume" }
    +        : { ...base, kind: verb === "resume" ? "session_pause" : "session_close", reason };
           await this.client.request(command);
         } catch {
           this.show("HOST UNAVAILABLE");

167-1d-test.log SHA-256 8a5daf535f170cd67332da7848d059beae1455c241be73b352e6a8936600507e. Target and other file results follow.

    27 |       await v.key(key);
    28 |       const selection = v.captureCharFrame();
    29 |       expect(sent()).toHaveLength(before);
    30 |       await v.key("RETURN");
    31 |       expect(sent()).toHaveLength(before + 1);
    32 |       expect(sent()[before]).toMatchObject({ kind: "session_" + verb, sessionId: "offline-panes" });
    (lines omitted)
    error: expect(received).toMatchObject(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 2
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:32:30)
    (fail) Governance selects, replaces, cancels and confirms one control [211.71ms]
    (lines omitted)
    (pass) Leaving governance cancels selection and other panes send no control [529.45ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [89.93ms]
    (lines omitted)
    78 |       await v.key("3", true);
    79 |       await v.key("p");
    80 |       await v.key("RETURN");
    81 |       const sent = sessionCommands(commands);
    82 |       expect(sent).toHaveLength(1);
    83 |       expect(sent[0]).toMatchObject({ kind: "session_pause", sessionId: t.sessionId,
    (lines omitted)
    error: expect(received).toMatchObject(expected)
    (lines omitted)
    - Expected  - 2
    + Received  + 2
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:83:23)
    (fail) Confirmation reads the current session and sends one real founder command [461.83ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [168.16ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [98.11ms]
    (lines omitted)
     4 pass
     2 fail
     27 expect() calls
    Ran 6 tests across 1 file. [1.64s]

168-1d-assertion.log SHA-256 fe554c6dbb27e536b8b2f2dc06214860f8d501746fe3bbad8a51f8989051192b. 169-1d-restore.log SHA-256 f8f7864e029f3d9b060a736f0fa5c90d1fdffd3eb10ba536744a269e39aa0dda. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 1e

172-1e-diff.log SHA-256 9896bcd63258b2d3e0447de00eb67cf41e693eebac331b7a6c37d14c5644b997. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..d06dada 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -57,6 +57,7 @@ export class SessionControl {
           const command: BrokerCommand = verb === "resume" ? { ...base, kind: "session_resume" }
             : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };
           await this.client.request(command);
    +      await this.client.request(command);
         } catch {
           this.show("HOST UNAVAILABLE");
         } finally {

175-1e-test.log SHA-256 c826c81e9cc1d960d3d646b3d2c4a7979bbdb27e8d16b6838725616736b4920b. Target and other file results follow.

    26 |       await v.key(key === "p" ? "c" : "p");
    27 |       await v.key(key);
    28 |       const selection = v.captureCharFrame();
    29 |       expect(sent()).toHaveLength(before);
    30 |       await v.key("RETURN");
    31 |       expect(sent()).toHaveLength(before + 1);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:31:22)
    (fail) Governance selects, replaces, cancels and confirms one control [214.27ms]
    (lines omitted)
    (pass) Leaving governance cancels selection and other panes send no control [516.67ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [87.97ms]
    (lines omitted)
    77 |     try {
    78 |       await v.key("3", true);
    79 |       await v.key("p");
    80 |       await v.key("RETURN");
    81 |       const sent = sessionCommands(commands);
    82 |       expect(sent).toHaveLength(1);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:82:20)
    (fail) Confirmation reads the current session and sends one real founder command [436.56ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [166.81ms]
    (lines omitted)
    134 |     await v.key("RETURN");
    135 |     for (const key of ["c", "RETURN", "r", "RETURN", "p"]) await v.key(key);
    136 |     expect(sessionCommands(f.commands)).toHaveLength(1);
    137 |     await act(async () => held.resolve({ ok: true, commandId: "synthetic", acceptedSnapshotSeq: 1 }));
    138 |     await v.key("RETURN");
    139 |     expect(sessionCommands(f.commands)).toHaveLength(1);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:139:41)
    (fail) An outstanding confirmation ignores further controls [101.06ms]
    (lines omitted)
     3 pass
     3 fail
     25 expect() calls
    Ran 6 tests across 1 file. [1.61s]

176-1e-assertion.log SHA-256 32169cb3ba88393348e8a33b1762a1fefe859908bd5cfd1724d649a94d9aa2f5. 177-1e-restore.log SHA-256 2c74ce2deb12197f6ed8f04c848add5f1add39eccfd7cf7d1dcdf88be3c7173c. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 1f

180-1f-diff.log SHA-256 dacf4b7a6b6ac569d139020fb05836b556c71847b85998d3079316c2870c962b. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/App.tsx b/apps/madbridge/src/tui/App.tsx
    index adf147d..a1ea033 100644
    --- a/apps/madbridge/src/tui/App.tsx
    +++ b/apps/madbridge/src/tui/App.tsx
    @@ -185,7 +185,7 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
       const handlePtyWrite = useCallback((data: string) => {
         if (!client) { onPtyWrite?.(data); return; }
         const focus = uiRef.current.focus;
    -    if (focus === "governance") control?.key(data);
    +    if (focus === "governance" || focus === "events") control?.key(data);
         if (focus === "claude") claudeLine?.edit(data);
         if (focus === "madv-surface") secondLine?.edit(data);
       }, [client, control, onPtyWrite, claudeLine, secondLine]);

185-1f-test.log SHA-256 8e34b0c0a42d1b2d6b5739a73d9e8fa7947a18af8251bc24f13087917ed95389. Target and other file results follow.

    (pass) Governance selects, replaces, cancels and confirms one control [325.03ms]
    (lines omitted)
    52 |       await v.key(focus, true);
    53 |       for (const key of ["p", "r", "c"]) {
    54 |         await v.key(key);
    55 |         await v.key("RETURN");
    56 |       }
    57 |       expect(sessionCommands(f.commands)).toHaveLength(0);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:57:43)
    (fail) Leaving governance cancels selection and other panes send no control [628.62ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [79.37ms]
    (lines omitted)
    (pass) Confirmation reads the current session and sends one real founder command [598.88ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [169.29ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [97.16ms]
    (lines omitted)
     5 pass
     1 fail
     43 expect() calls
    Ran 6 tests across 1 file. [1.98s]

186-1f-assertion.log SHA-256 0b59a5eab61f548debae2d46b62444cd0072ce49b8e83a359b2541f9b2af7bb0. 187-1f-restore.log SHA-256 95c2a0e71408d683f1e651d42085c07d9177db5637c59afc8828eff949f94856. Restored committed SHA-256:

    484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

### Break 1g

190-1g-diff.log SHA-256 54d052fe0c954d1dc931c827951554549a6e65f41ef6d3d0071ef7cfa5255691. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/App.tsx b/apps/madbridge/src/tui/App.tsx
    index adf147d..fb6c7f4 100644
    --- a/apps/madbridge/src/tui/App.tsx
    +++ b/apps/madbridge/src/tui/App.tsx
    @@ -183,7 +183,11 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
       const control = useMemo(() => client && new SessionControl(client), [client]);
       const controlWord = useSyncExternalStore(control?.subscribe ?? noListener, control?.status ?? emptyStatus);
       const handlePtyWrite = useCallback((data: string) => {
    -    if (!client) { onPtyWrite?.(data); return; }
    +    if (!client) {
    +      if (uiRef.current.focus === "governance") control?.key(data);
    +      else onPtyWrite?.(data);
    +      return;
    +    }
         const focus = uiRef.current.focus;
         if (focus === "governance") control?.key(data);
         if (focus === "claude") claudeLine?.edit(data);

209-1g-test.log SHA-256 1e060a28e7141b0673ec9967676e8021af47764e82ed7310c3c05064476e0d72. Target and other file results follow.

    (pass) Governance selects, replaces, cancels and confirms one control [329.05ms]
    (lines omitted)
    (pass) Leaving governance cancels selection and other panes send no control [518.07ms]
    (lines omitted)
    63 |   const bytes: string[] = [];
    64 |   const v = await controlView({ onPtyWrite: data => { bytes.push(data); } });
    65 |   try {
    66 |     await v.key("3", true);
    67 |     for (const key of ["p", "r", "c", "RETURN", "x", "ESCAPE"]) await v.key(key);
    68 |     expect(bytes).toEqual(["p", "r", "c", "\r", "x", "\x1b"]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 11
    + Received  + 1
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:68:19)
    (fail) Without a client governance preserves the legacy bytes [98.80ms]
    (lines omitted)
    (pass) Confirmation reads the current session and sends one real founder command [734.06ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [169.82ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [102.83ms]
    (lines omitted)
     5 pass
     1 fail
     43 expect() calls
    Ran 6 tests across 1 file. [2.05s]

210-1g-assertion.log SHA-256 06648c2ec7972c3402a357f8beaff0e51a286d41d9ac1f0700109e5a321c2be6. 211-1g-restore.log SHA-256 d7b2b958b77349288f3f6b60cf4a8e3d0d9f724b312eb2e7c37d23847f002652. Restored committed SHA-256:

    484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

### Break 1h

231-1h-diff.log SHA-256 89c03457ff3aac8e431dad93a7844613317c4d949e5180166de0acb8c53d6f0f. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..d3dac37 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -53,7 +53,7 @@ export class SessionControl {
             this.show(snapshot.connected === false ? "STREAM ENDED" : "NO CONNECTION");
             return;
           }
    -      const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId };
    +      const base = { commandId: crypto.randomUUID(), sessionId: "offline-panes" };
           const command: BrokerCommand = verb === "resume" ? { ...base, kind: "session_resume" }
             : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };
           await this.client.request(command);

234-1h-test.log SHA-256 0aa3625ef6939f91cacdd0a5cdacb988bad680b983ffe0b7f7d184aef990af9e. Target and other file results follow.

    (pass) Governance selects, replaces, cancels and confirms one control [310.26ms]
    (lines omitted)
    (pass) Leaving governance cancels selection and other panes send no control [490.87ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [81.52ms]
    (lines omitted)
    78 |       await v.key("3", true);
    79 |       await v.key("p");
    80 |       await v.key("RETURN");
    81 |       const sent = sessionCommands(commands);
    82 |       expect(sent).toHaveLength(1);
    83 |       expect(sent[0]).toMatchObject({ kind: "session_pause", sessionId: t.sessionId,
    (lines omitted)
    error: expect(received).toMatchObject(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 2
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:83:23)
    (fail) Confirmation reads the current session and sends one real founder command [551.12ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [158.96ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [93.50ms]
    (lines omitted)
     5 pass
     1 fail
     40 expect() calls
    Ran 6 tests across 1 file. [1.80s]

235-1h-assertion.log SHA-256 2b5484c5fb926464a38e8f9bdc3cef18b7f9895292bd9764d8abeeb605748354. 236-1h-restore.log SHA-256 f2e6020e767863636eb17c4c7fb043e8614508aa028a01d2d9a4eab569e1f095. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 1i

239-1i-diff.log SHA-256 546b6c63f79016ad7b9ef1e30126b95c004db88e46b2a6bda2a61801faa2cd10. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/App.tsx b/apps/madbridge/src/tui/App.tsx
    index adf147d..8b52ba4 100644
    --- a/apps/madbridge/src/tui/App.tsx
    +++ b/apps/madbridge/src/tui/App.tsx
    @@ -198,7 +198,6 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
       }, [secondLine]);

       const handleFocusChange = useCallback((target: FocusTarget) => {
    -    if (target !== "governance") control?.cancel();
         dispatchSync({ type: "focus", target });
       }, [control, dispatchSync]);


242-1i-test.log SHA-256 d21ed3248711a7a3632e8b12891d8fc7e92ba6f63a8d05f4e74344a8a0de2b0f. Target and other file results follow.

    (pass) Governance selects, replaces, cancels and confirms one control [300.14ms]
    (lines omitted)
    46 |       await v.key("3", true);
    47 |       await v.key("p");
    48 |       await v.key(focus, true);
    49 |       await v.key("3", true);
    50 |       await v.key("RETURN");
    51 |       expect(sessionCommands(f.commands)).toHaveLength(0);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:51:43)
    (fail) Leaving governance cancels selection and other panes send no control [161.90ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [94.47ms]
    (lines omitted)
    (pass) Confirmation reads the current session and sends one real founder command [556.40ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [161.80ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [94.06ms]
    (lines omitted)
     5 pass
     1 fail
     38 expect() calls
    Ran 6 tests across 1 file. [1446.00ms]

243-1i-assertion.log SHA-256 2ee5554dc9105737d2d8b7a9f3ae9dc1fe3c215fecd45c1cdf8a966a91e59356. 244-1i-restore.log SHA-256 1870bfb5e4b7ce4cf62bbdbe53676ddd6044b06529d406188d37e5e40ee28c94. Restored committed SHA-256:

    484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

### Break 1j

247-1j-diff.log SHA-256 828be9de989df274cede641770f1a8e98924ee9519679b1e6a5f33d0fe2c5da0. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..0e1eef2 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -34,6 +34,7 @@ export class SessionControl {
         if (this.busy) return;
         const verb = data === "p" ? "pause" : data === "r" ? "resume" : data === "c" ? "close" : null;
         if (verb !== null) {
    +      if (this.selected !== null) return;
           this.selected = verb;
           this.show(verb.toUpperCase() + " — Enter to send, Esc to cancel");
         } else if (data === "\r" || data === "\n") {

250-1j-test.log SHA-256 ff0841b1d37f718e2166217f6e1d70394b9fac3d9ead3c5b7dfd2c2f7a27bd68. Target and other file results follow.

    27 |       await v.key(key);
    28 |       const selection = v.captureCharFrame();
    29 |       expect(sent()).toHaveLength(before);
    30 |       await v.key("RETURN");
    31 |       expect(sent()).toHaveLength(before + 1);
    32 |       expect(sent()[before]).toMatchObject({ kind: "session_" + verb, sessionId: "offline-panes" });
    (lines omitted)
    error: expect(received).toMatchObject(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 3
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:32:30)
    (fail) Governance selects, replaces, cancels and confirms one control [186.36ms]
    (lines omitted)
    (pass) Leaving governance cancels selection and other panes send no control [494.38ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [88.81ms]
    (lines omitted)
    (pass) Confirmation reads the current session and sends one real founder command [538.86ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [160.52ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [96.04ms]
    (lines omitted)
     5 pass
     1 fail
     30 expect() calls
    Ran 6 tests across 1 file. [1.65s]

252-1j-assertion.log SHA-256 f42bade813545559618538b7b12ac9825b2555df38a6555395afb253db68db35. 253-1j-restore.log SHA-256 9543ee02eb71efa5501adc88ff946251408cf4b4dcfc7649b54c7126929a8fad. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 1k

256-1k-diff.log SHA-256 7eeca962e108b5f3a1efd51dcf590f902cb4273dc329537496b231e5ab465a77. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..6b3357e 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -31,7 +31,6 @@ export class SessionControl {
       }

       key(data: string): void {
    -    if (this.busy) return;
         const verb = data === "p" ? "pause" : data === "r" ? "resume" : data === "c" ? "close" : null;
         if (verb !== null) {
           this.selected = verb;

259-1k-test.log SHA-256 bd261b75b0998a840d31f16a639968c638fa9fbd8ef9e0c4815fde9d859f1aee. Target and other file results follow.

    (pass) Governance selects, replaces, cancels and confirms one control [309.89ms]
    (lines omitted)
    (pass) Leaving governance cancels selection and other panes send no control [496.83ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [76.08ms]
    (lines omitted)
    (pass) Confirmation reads the current session and sends one real founder command [517.01ms]
    (lines omitted)
    (pass) Failed and disconnected confirmation reads send nothing and show their status [159.91ms]
    (lines omitted)
    131 |   try {
    132 |     await v.key("3", true);
    133 |     await v.key("p");
    134 |     await v.key("RETURN");
    135 |     for (const key of ["c", "RETURN", "r", "RETURN", "p"]) await v.key(key);
    136 |     expect(sessionCommands(f.commands)).toHaveLength(1);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:136:41)
    (fail) An outstanding confirmation ignores further controls [181.36ms]
    (lines omitted)
     5 pass
     1 fail
     42 expect() calls
    Ran 6 tests across 1 file. [1.83s]

260-1k-assertion.log SHA-256 963da1a4274931d85c267d62083cc2a39766eb52305be5ad2212bc3ba9bb5d94. 261-1k-restore.log SHA-256 293babed82adfd9bbd77e307ed0cc9edb75ba8ddf239584d8bf6162ed7ea6583. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 1l

264-1l-diff.log SHA-256 1b3490704af5543d129962af24f5843961b634a0f0fa0e043f8bfc4659689485. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index e3d48a3..f707d76 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -49,7 +49,7 @@ export class SessionControl {
         this.show(hint);
         try {
           const snapshot = await this.client.getSnapshot();
    -      if (snapshot.connected !== true) {
    +      if (false) {
             this.show(snapshot.connected === false ? "STREAM ENDED" : "NO CONNECTION");
             return;
           }

267-1l-test.log SHA-256 83bb1bacdf29cf114a758b837c8699fa6f39322dbaf23583c52e58129cc0697c. Target and other file results follow.

    (pass) Governance selects, replaces, cancels and confirms one control [307.38ms]
    (lines omitted)
    (pass) Leaving governance cancels selection and other panes send no control [497.95ms]
    (lines omitted)
    (pass) Without a client governance preserves the legacy bytes [78.89ms]
    (lines omitted)
    (pass) Confirmation reads the current session and sends one real founder command [542.53ms]
    (lines omitted)
    111 |         if (state === "throw") throw new Error("synthetic read failure");
    112 |         return paneSnapshot({ connected: state });
    113 |       };
    114 |       await v.key("p");
    115 |       await v.key("RETURN");
    116 |       expect(sessionCommands(f.commands)).toHaveLength(0);
    (lines omitted)
    error: expect(received).toHaveLength(expected)
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:116:43)
    (fail) Failed and disconnected confirmation reads send nothing and show their status [125.58ms]
    (lines omitted)
    (pass) An outstanding confirmation ignores further controls [88.08ms]
    (lines omitted)
     5 pass
     1 fail
     40 expect() calls
    Ran 6 tests across 1 file. [1.72s]

269-1l-assertion.log SHA-256 78b7dd46feb2dae7ef52fe4a20842ddc80bcf2a450213eb4303176ede02fdabe. 270-1l-restore.log SHA-256 583c9e7bccbd44e6b5b8b8fd3c698639a14f6d3a93d72517c0baffd459954d5e. Restored committed SHA-256:

    a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 2a

327-2a-diff.log SHA-256 cd2cb5599bcae6ce327d4c1eca1bce9ede61a06379c406e990034bdc4ebf6cac. The quoted diff strips trailing whitespace.

    diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
    index d13d425..5fbde14 100644
    --- a/packages/broker/src/in-process-client.ts
    +++ b/packages/broker/src/in-process-client.ts
    @@ -383,7 +383,6 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
         }
         switch (captured.kind) {
           case "session_pause":
    -        await broker.pause(commandId);
             break;
           case "session_resume":
             await broker.resume(commandId);

349-2a-test.log SHA-256 7ba2875711b002551b7dfe635c5f0db1d3b3d92fbff1ad5d50bd134791a8056c. Target and other file results follow.

    16 |     ["session_resumed", "session_paused"],
    17 |     ["session_closed", "fencing_token_invalidated", "session_closing", "session_resumed", "session_paused"],
    18 |   ];
    19 |   await observeControlResults((step, index) => {
    20 |     expect(step.kind).toBe(kinds[index]!);
    21 |     expect(step.phase).toBe(phases[index]!);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "paused"
    Received: "active"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:21:24)
    (lines omitted)
          at async <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:19:9)
    (fail) Confirmed controls change broker phase and appear in the Event Log [587.42ms]
    (lines omitted)
    (pass) Pending, refused and rejected controls show their outcomes without retry [874.05ms]
    (lines omitted)
     1 pass
     1 fail
     81 expect() calls
    Ran 2 tests across 1 file. [1.58s]

350-2a-assertion.log SHA-256 54b4e247f85856347dba750f30a560ae72411ae3759dbf84e91f8405f4d60a21. 351-2a-restore.log SHA-256 044e9d5ca9b8df5fa284f0fdb94f4b83b6bb8872b0ff142c2810f8d0c99ff12c. Restored committed SHA-256:

    fbe101f2e3580763c403180407f6b775c764cde60380ed8c05c04b619229c982  tui/packages/broker/src/in-process-client.ts

### Break 2b

354-2b-diff.log SHA-256 81f4de7c4359f2908758695034b0d6ea1daa75d11d003b992d4389d9528e2c96. The quoted diff strips trailing whitespace.

    diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
    index d13d425..fab201c 100644
    --- a/packages/broker/src/in-process-client.ts
    +++ b/packages/broker/src/in-process-client.ts
    @@ -386,7 +386,6 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
             await broker.pause(commandId);
             break;
           case "session_resume":
    -        await broker.resume(commandId);
             break;
           case "session_close":
             await broker.founderClose(commandId);

359-2b-test.log SHA-256 5365e3b3aabca0ca938537d11d6ee49ccaab600e500db5774f0d7890386a6f52. Target and other file results follow.

    16 |     ["session_resumed", "session_paused"],
    17 |     ["session_closed", "fencing_token_invalidated", "session_closing", "session_resumed", "session_paused"],
    18 |   ];
    19 |   await observeControlResults((step, index) => {
    20 |     expect(step.kind).toBe(kinds[index]!);
    21 |     expect(step.phase).toBe(phases[index]!);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "active"
    Received: "paused"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:21:24)
    (lines omitted)
          at async <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:19:9)
    (fail) Confirmed controls change broker phase and appear in the Event Log [813.01ms]
    (lines omitted)
    (pass) Pending, refused and rejected controls show their outcomes without retry [911.07ms]
    (lines omitted)
     1 pass
     1 fail
     93 expect() calls
    Ran 2 tests across 1 file. [1.80s]

360-2b-assertion.log SHA-256 93ecec5d5351bef0185ddc4a8b842cae4a70513bf173086f6c8aeb45a325693c. 361-2b-restore.log SHA-256 6a2a5b2de93b04ad94c80e92f1b4724862598e2a8ab0092d3ca95f2b8f2ff346. Restored committed SHA-256:

    fbe101f2e3580763c403180407f6b775c764cde60380ed8c05c04b619229c982  tui/packages/broker/src/in-process-client.ts

### Break 2c

364-2c-diff.log SHA-256 1c6558ac62174ec21bb08b0a3be82ce6fb43ad68fb55d6812b068c3e3d5cdd30. The quoted diff strips trailing whitespace.

    diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
    index d13d425..f48d997 100644
    --- a/packages/broker/src/in-process-client.ts
    +++ b/packages/broker/src/in-process-client.ts
    @@ -389,7 +389,6 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
             await broker.resume(commandId);
             break;
           case "session_close":
    -        await broker.founderClose(commandId);
             break;
         }
         return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };

371-2c-test.log SHA-256 5dabbd3b7711625f8e264ca3d8558bc5a48e67f721aeea2d7496d166c79ad55e. Target and other file results follow.

    16 |     ["session_resumed", "session_paused"],
    17 |     ["session_closed", "fencing_token_invalidated", "session_closing", "session_resumed", "session_paused"],
    18 |   ];
    19 |   await observeControlResults((step, index) => {
    20 |     expect(step.kind).toBe(kinds[index]!);
    21 |     expect(step.phase).toBe(phases[index]!);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "closed"
    Received: "active"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:21:24)
    (lines omitted)
          at async <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:19:9)
    (fail) Confirmed controls change broker phase and appear in the Event Log [1034.75ms]
    (lines omitted)
    (pass) Pending, refused and rejected controls show their outcomes without retry [935.35ms]
    (lines omitted)
     1 pass
     1 fail
     99 expect() calls
    Ran 2 tests across 1 file. [2.08s]

372-2c-assertion.log SHA-256 1386d75799bcd5cdf0fca4c769e5c2b326f644583d4e5fe97f46f34c298eeae1. 373-2c-restore.log SHA-256 6b492f667b8c2565bd50c061dc744b779268beabebc24ea84d53bbd176ec7ecd. Restored committed SHA-256:

    fbe101f2e3580763c403180407f6b775c764cde60380ed8c05c04b619229c982  tui/packages/broker/src/in-process-client.ts

### Break 2d

376-2d-diff.log SHA-256 3640ae2ccc4782ad9c6c05f440ed74909f3e036f671cd77d0479186de5100d7e. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/App.tsx b/apps/madbridge/src/tui/App.tsx
    index adf147d..3c3d228 100644
    --- a/apps/madbridge/src/tui/App.tsx
    +++ b/apps/madbridge/src/tui/App.tsx
    @@ -449,7 +449,7 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
                   <GovernancePane active={true} state={state} controlWord={controlWord} />
                 )}
                 {eventsFocused && (
    -              <EventLog entries={state?.eventLog ?? []} />
    +              <EventLog entries={[]} />
                 )}

                 {/* Dock strips: the non-focused agent(s) appear as compact strips. */}
    @@ -490,7 +490,7 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
                   <GovernancePane active={true} state={state} controlWord={controlWord} />
                 )}
                 {eventsFocused && (
    -              <EventLog entries={state?.eventLog ?? []} />
    +              <EventLog entries={[]} />
                 )}
               </>
             )}

382-2d-test.log SHA-256 e75e28a703819bc40f9c661737bf28bb0484f34ea602088c334f8f83e860e1b4. Target and other file results follow.

    20 |     expect(step.kind).toBe(kinds[index]!);
    21 |     expect(step.phase).toBe(phases[index]!);
    22 |     expect(step.result).toBe(results[index]!);
    23 |     expect(step.controlText).toBe(index === 1 ? "SESSION NOT WRITABLE" : hint);
    24 |     expect(step.requests).toBe(index + 1);
    25 |     expect(step.eventRows).toEqual(rows[index]!);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 3
    + Received  + 1
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:25:28)
    (lines omitted)
          at async <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:19:9)
    (fail) Confirmed controls change broker phase and appear in the Event Log [577.10ms]
    (lines omitted)
    (pass) Pending, refused and rejected controls show their outcomes without retry [934.22ms]
    (lines omitted)
     1 pass
     1 fail
     85 expect() calls
    Ran 2 tests across 1 file. [1.59s]

383-2d-assertion.log SHA-256 19c2514c4b30729895586ce64691f519fc78507b399c3dacf2505f2a41dfd858. 384-2d-restore.log SHA-256 050db46ae05b75b6015dcc1ccfbbcd8f4cbc9eea235ed620736696f8e6dbee3c. Restored committed SHA-256:

    484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

### Break 1d-r2

387-1d-r2-diff.log SHA-256 6f2a7f09b97f1f6c04bc58c9229ec1eb1f2b66fbad9d0560f561b974b192bb53. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index 5ac617d..1cd4c4f 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -55,8 +55,8 @@ export class SessionControl {
             return;
           }
           const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId };
    -      const command: BrokerCommand = verb === "resume" ? { ...base, kind: "session_resume" }
    -        : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };
    +      const command: BrokerCommand = verb === "pause" ? { ...base, kind: "session_resume" }
    +        : { ...base, kind: verb === "resume" ? "session_pause" : "session_close", reason };
           this.show(verb.toUpperCase() + " SENT");
           requested = true;
           const result = await this.client.request(command);

393-1d-r2-test.log SHA-256 e115f9befeafbf584fd7aff61d05aa5c2811fbd3c0ee6efda51490c4729571fb. Target and other file results follow.

    15 |     ["session_paused"],
    16 |     ["session_resumed", "session_paused"],
    17 |     ["session_closed", "fencing_token_invalidated", "session_closing", "session_resumed", "session_paused"],
    18 |   ];
    19 |   await observeControlResults((step, index) => {
    20 |     expect(step.kind).toBe(kinds[index]!);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "session_pause"
    Received: "session_resume"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:20:23)
    (lines omitted)
          at async <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:19:9)
    (fail) Confirmed controls change broker phase and appear in the Event Log [582.67ms]
    (lines omitted)
    (pass) Pending, refused and rejected controls show their outcomes without retry [885.34ms]
    (lines omitted)
     1 pass
     1 fail
     80 expect() calls
    Ran 2 tests across 1 file. [1.57s]

394-1d-r2-assertion.log SHA-256 ff15b2b5b2292d81af4e36fe8fe9d0111715e5d04f1189d13a2810bba72c0b37. 395-1d-r2-restore.log SHA-256 fc0d7265bc2aa911972d7ab2c7d7ad6de8cfb2c215bdbc8073d47a507463f429. Restored committed SHA-256:

    cd66673cf08c691eeb8d1921052d45873680687a029c43961106fc34649f7e4d  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 3a

398-3a-diff.log SHA-256 a43b0bbe6545a0e0d5ab93ad523704b40c2baa0684775619e7563ae85c1232d6. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index 5ac617d..045ac6f 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -60,6 +60,7 @@ export class SessionControl {
           this.show(verb.toUpperCase() + " SENT");
           requested = true;
           const result = await this.client.request(command);
    +      if (!result.ok) await this.client.request(command);
           this.show(result.ok ? hint : result.error.replaceAll("_", " ").toUpperCase());
         } catch {
           this.show(requested ? "NO RESULT" : "HOST UNAVAILABLE");

403-3a-test.log SHA-256 a7e8774fb80c1d3437bcafd824ba8f7a82e24f0b229cc5993300283de585464a. Target and other file results follow.

    19 |   await observeControlResults((step, index) => {
    20 |     expect(step.kind).toBe(kinds[index]!);
    21 |     expect(step.phase).toBe(phases[index]!);
    22 |     expect(step.result).toBe(results[index]!);
    23 |     expect(step.controlText).toBe(index === 1 ? "SESSION NOT WRITABLE" : hint);
    24 |     expect(step.requests).toBe(index + 1);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: 2
    Received: 3
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:24:27)
    (lines omitted)
          at async <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:19:9)
    (fail) Confirmed controls change broker phase and appear in the Event Log [892.98ms]
    (lines omitted)
    54 |         if (outcome === "reject") held.reject(new Error("synthetic request rejection"));
    55 |         else if (outcome === "ok") held.resolve({ ok: true, commandId, acceptedSnapshotSeq: 1 });
    56 |         else held.resolve({ ok: false, commandId, error: outcome, detail: "synthetic refusal" });
    57 |       });
    58 |       await view.flush();
    59 |       expect(sessionCommands(fixture.commands).length - before).toBe(1);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: 1
    Received: 2
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:59:65)
    (fail) Pending, refused and rejected controls show their outcomes without retry [114.07ms]
    (lines omitted)
     0 pass
     2 fail
     13 expect() calls
    Ran 2 tests across 1 file. [1091.00ms]

404-3a-assertion.log SHA-256 d98c6197263afab1a48e549799edf606dbbe8bc5035cba3878e0a6dbb5d8b324. 405-3a-restore.log SHA-256 854e249ecbc318c0cd6b471c8600830ad7e1ce38f1c1a6bb83a519264224f72f. Restored committed SHA-256:

    cd66673cf08c691eeb8d1921052d45873680687a029c43961106fc34649f7e4d  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 3b

408-3b-diff.log SHA-256 8d2688a8fbaa26f544a6713dab5d15cee599607cafdaa64792537659bcd86665. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index 5ac617d..c8d687b 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -60,7 +60,7 @@ export class SessionControl {
           this.show(verb.toUpperCase() + " SENT");
           requested = true;
           const result = await this.client.request(command);
    -      this.show(result.ok ? hint : result.error.replaceAll("_", " ").toUpperCase());
    +      this.show(hint);
         } catch {
           this.show(requested ? "NO RESULT" : "HOST UNAVAILABLE");
         } finally {

417-3b-test.log SHA-256 2728392946cb3aa5343e51994a0a8e2e64285523a02709bb64ca271a2b9b1e3c. Target and other file results follow.

    18 |   ];
    19 |   await observeControlResults((step, index) => {
    20 |     expect(step.kind).toBe(kinds[index]!);
    21 |     expect(step.phase).toBe(phases[index]!);
    22 |     expect(step.result).toBe(results[index]!);
    23 |     expect(step.controlText).toBe(index === 1 ? "SESSION NOT WRITABLE" : hint);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "SESSION NOT WRITABLE"
    Received: "p pause | r resume | c close"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:23:30)
    (lines omitted)
          at async <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:19:9)
    (fail) Confirmed controls change broker phase and appear in the Event Log [727.81ms]
    (lines omitted)
    57 |       });
    58 |       await view.flush();
    59 |       expect(sessionCommands(fixture.commands).length - before).toBe(1);
    60 |       const word = outcome === "reject" ? "NO RESULT" : outcome === "ok" ? hint : outcome.replaceAll("_", " ").toUpperCase();
    61 |       const frame = view.captureCharFrame();
    62 |       expect(frame.includes(word)).toBe(true);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: true
    Received: false
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:62:36)
    (fail) Pending, refused and rejected controls show their outcomes without retry [110.05ms]
    (lines omitted)
     0 pass
     2 fail
     13 expect() calls
    Ran 2 tests across 1 file. [940.00ms]

418-3b-assertion.log SHA-256 dd163fc5b22b8420915100a82bff2eb454ece6da5ef005c3743172e719ba7bb3. 419-3b-restore.log SHA-256 7a336b5524ddea2a3e885a841e00ecb7b19eee8a93fb84f7be1f3c55f2263da3. Restored committed SHA-256:

    cd66673cf08c691eeb8d1921052d45873680687a029c43961106fc34649f7e4d  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 3c

422-3c-diff.log SHA-256 ff1868273627c73b9f3307410a8267218047ca576420f6a62555cfc0063b0919. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index 5ac617d..833a321 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -62,7 +62,7 @@ export class SessionControl {
           const result = await this.client.request(command);
           this.show(result.ok ? hint : result.error.replaceAll("_", " ").toUpperCase());
         } catch {
    -      this.show(requested ? "NO RESULT" : "HOST UNAVAILABLE");
    +      this.show(requested ? hint : "HOST UNAVAILABLE");
         } finally {
           this.busy = false;
         }

425-3c-test.log SHA-256 a2a9ac168800b7d791cbd67a21608886dd1b67a3cbb82a18f4ecbf35b2c6d8c9. Target and other file results follow.

    (pass) Confirmed controls change broker phase and appear in the Event Log [827.65ms]
    (lines omitted)
    57 |       });
    58 |       await view.flush();
    59 |       expect(sessionCommands(fixture.commands).length - before).toBe(1);
    60 |       const word = outcome === "reject" ? "NO RESULT" : outcome === "ok" ? hint : outcome.replaceAll("_", " ").toUpperCase();
    61 |       const frame = view.captureCharFrame();
    62 |       expect(frame.includes(word)).toBe(true);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: true
    Received: false
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:62:36)
    (fail) Pending, refused and rejected controls show their outcomes without retry [327.39ms]
    (lines omitted)
     1 pass
     1 fail
     47 expect() calls
    Ran 2 tests across 1 file. [1236.00ms]

426-3c-assertion.log SHA-256 6fdfb7a92eed0025bc1fdfae0e921067d273f86f0f9d6c9cb4fdacbc6974024f. 427-3c-restore.log SHA-256 8548519798d4529cd23562f28e3eb773695f477e7f3c27339dce7b02488e690b. Restored committed SHA-256:

    cd66673cf08c691eeb8d1921052d45873680687a029c43961106fc34649f7e4d  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 3d

430-3d-diff.log SHA-256 bad95d8d3baca423e293eeea2d58aaab4529bbc88a8d66deb8f40ef13e2b17c6. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
    index 5ac617d..fbc144e 100644
    --- a/apps/madbridge/src/tui/live/session-control.ts
    +++ b/apps/madbridge/src/tui/live/session-control.ts
    @@ -57,7 +57,6 @@ export class SessionControl {
           const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId };
           const command: BrokerCommand = verb === "resume" ? { ...base, kind: "session_resume" }
             : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };
    -      this.show(verb.toUpperCase() + " SENT");
           requested = true;
           const result = await this.client.request(command);
           this.show(result.ok ? hint : result.error.replaceAll("_", " ").toUpperCase());

433-3d-test.log SHA-256 4e6eb74e04db54a9b077bddfcbdd13d14694f33c76ea8a385d5a95172160f94e. Target and other file results follow.

    (pass) Confirmed controls change broker phase and appear in the Event Log [796.53ms]
    (lines omitted)
    46 |       held = Promise.withResolvers<BrokerResult>();
    47 |       const verb = ["pause", "resume", "close"][index % 3]!;
    48 |       const before = sessionCommands(fixture.commands).length;
    49 |       await view.key(verb[0]!);
    50 |       await view.key("RETURN");
    51 |       expect(view.captureCharFrame().includes(verb.toUpperCase() + " SENT")).toBe(true);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: true
    Received: false
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-results.test.tsx:51:78)
    (fail) Pending, refused and rejected controls show their outcomes without retry [94.62ms]
    (lines omitted)
     1 pass
     1 fail
     25 expect() calls
    Ran 2 tests across 1 file. [974.00ms]

434-3d-assertion.log SHA-256 c2656e48b934a5a9084cbdbc510a1d5a545109d686b04b32019c63702fa1435e. 435-3d-restore.log SHA-256 5904b41b234d27718e93b23237962be117f9f3874eb4d3bb7cbdb9303d777cc4. Restored committed SHA-256:

    cd66673cf08c691eeb8d1921052d45873680687a029c43961106fc34649f7e4d  tui/apps/madbridge/src/tui/live/session-control.ts

### Break 4a

449-4a-diff.log SHA-256 bf2a4683a8da8e534127a89bea1a64156e5abe3613165984d0c0abdbd2e65d6a. The quoted diff strips trailing whitespace.

    diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
    index ed97b01..d13d425 100644
    --- a/packages/broker/src/in-process-client.ts
    +++ b/packages/broker/src/in-process-client.ts
    @@ -382,12 +382,6 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
           finally { if (inFlight.get(executionId) === next) inFlight.delete(executionId); }
         }
         switch (captured.kind) {
    -      case "approval_resolve": {
    -        if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
    -          return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
    -        }
    -        return { ok: false, commandId, error: "invariant_failure", detail: "approval resolution unavailable" };
    -      }
           case "session_pause":
             await broker.pause(commandId);
             break;

453-4a-test.log SHA-256 8f80448970890544317205cc5a14d2a804e7e5729d1b28307201cf67a607e071. Target and other file results follow.

    2 | import { observeApprovalResolution } from "./m4-approval";
    3 |
    4 | test("A legal missing approval writes no ledger row and earlier refusals keep their code", async () => {
    5 |   const result = await observeApprovalResolution();
    6 |   expect(result.pending).toBe(0);
    7 |   expect(result.legal).toBe("approval_not_pending");
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "approval_not_pending"
    Received: "ok"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-approval.test.ts:7:24)
    (fail) A legal missing approval writes no ledger row and earlier refusals keep their code [409.69ms]
    (lines omitted)
     0 pass
     1 fail
     2 expect() calls
    Ran 1 test across 1 file. [430.00ms]

454-4a-assertion.log SHA-256 a3077cde9197756eb7d805ed109ee73f8e8007d18269cc830a4d7aad86af5592. 455-4a-restore.log SHA-256 f6ee476d891f515baba3e51c28f67f9293a7e3b9f807eea65d4fcd3be8d5fe04. Restored committed SHA-256:

    b7eb167124b6b68773fe8e1c95ac31b15454a12dcac3e8e72be48cf02ee8f125  tui/packages/broker/src/in-process-client.ts

### Break 4b

458-4b-diff.log SHA-256 844587a1d8f60adcfe2d2c2dfaede973845bf5a5c585243381c02ed20bf561bb. The quoted diff strips trailing whitespace.

    diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
    index ed97b01..8c799a8 100644
    --- a/packages/broker/src/in-process-client.ts
    +++ b/packages/broker/src/in-process-client.ts
    @@ -358,6 +358,12 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
         const captured = { ...command };
         const commandId = captured.commandId;
         const snapshot = projectSnapshot(broker.snapshotProjectionInput());
    +    if (captured.kind === "approval_resolve") {
    +        if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
    +          return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
    +        }
    +        return { ok: false, commandId, error: "invariant_failure", detail: "approval resolution unavailable" };
    +      }
         const legality = evaluateCommandLegality(captured, snapshot, evaluatedPrincipal);
         if (!legality.ok) {
           return { ok: false, commandId, error: legality.error, detail: legality.detail };
    @@ -382,12 +388,6 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
           finally { if (inFlight.get(executionId) === next) inFlight.delete(executionId); }
         }
         switch (captured.kind) {
    -      case "approval_resolve": {
    -        if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
    -          return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
    -        }
    -        return { ok: false, commandId, error: "invariant_failure", detail: "approval resolution unavailable" };
    -      }
           case "session_pause":
             await broker.pause(commandId);
             break;

461-4b-test.log SHA-256 0d3d5c21327735a5da97d1ddeae3daff64e8cb9a6c13846ec7813dc3e566826b. Target and other file results follow.

    4 | test("A legal missing approval writes no ledger row and earlier refusals keep their code", async () => {
    5 |   const result = await observeApprovalResolution();
    6 |   expect(result.pending).toBe(0);
    7 |   expect(result.legal).toBe("approval_not_pending");
    8 |   expect(result.rows[1]).toBe(result.rows[0]!);
    9 |   expect(result.wrongSession).toBe("session_mismatch");
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "session_mismatch"
    Received: "approval_not_pending"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-approval.test.ts:9:31)
    (fail) A legal missing approval writes no ledger row and earlier refusals keep their code [328.00ms]
    (lines omitted)
     0 pass
     1 fail
     4 expect() calls
    Ran 1 test across 1 file. [348.00ms]

462-4b-assertion.log SHA-256 67c4b425765a335f49e2ce5ac8e6a7abb26e20b4d6fa827623f7e118d1326a3f. 463-4b-restore.log SHA-256 77699a1a010be510138d1123e3ac3d75cb3e76b102b3123e6feaa88f5c5b7a3b. Restored committed SHA-256:

    b7eb167124b6b68773fe8e1c95ac31b15454a12dcac3e8e72be48cf02ee8f125  tui/packages/broker/src/in-process-client.ts

### Break 4c

466-4c-diff.log SHA-256 825278f5ec96b14ba46f0f96e7b6ebf604b40980377b0cfe1a126d777529bc02. The quoted diff strips trailing whitespace.

    diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
    index ed97b01..87f5905 100644
    --- a/packages/broker/src/in-process-client.ts
    +++ b/packages/broker/src/in-process-client.ts
    @@ -383,6 +383,7 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
         }
         switch (captured.kind) {
           case "approval_resolve": {
    +        await broker.pause(commandId);
             if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
               return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
             }

469-4c-test.log SHA-256 fefc210aa9dd6f1aac9d69311fa7a4cdc65e2a15add9723a4dbb7341c3cd9197. Target and other file results follow.

    3 |
    4 | test("A legal missing approval writes no ledger row and earlier refusals keep their code", async () => {
    5 |   const result = await observeApprovalResolution();
    6 |   expect(result.pending).toBe(0);
    7 |   expect(result.legal).toBe("approval_not_pending");
    8 |   expect(result.rows[1]).toBe(result.rows[0]!);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: 3
    Received: 4
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-approval.test.ts:8:26)
    (fail) A legal missing approval writes no ledger row and earlier refusals keep their code [344.51ms]
    (lines omitted)
     0 pass
     1 fail
     3 expect() calls
    Ran 1 test across 1 file. [365.00ms]

470-4c-assertion.log SHA-256 72eebf425b3b044571570ae3d9cb8b81d4d2ccc3a9999b583d9a581854713712. 471-4c-restore.log SHA-256 77699a1a010be510138d1123e3ac3d75cb3e76b102b3123e6feaa88f5c5b7a3b. Restored committed SHA-256:

    b7eb167124b6b68773fe8e1c95ac31b15454a12dcac3e8e72be48cf02ee8f125  tui/packages/broker/src/in-process-client.ts

### Break 6.4

494-6.4-diff.log SHA-256 50eb63433b19ebd40ce0502813d81e82f8c8d30af1fd4b0fc1266c5d43df1594. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
    index 49a5092..46ba120 100644
    --- a/apps/madbridge/src/tui/live/composition.ts
    +++ b/apps/madbridge/src/tui/live/composition.ts
    @@ -73,7 +73,7 @@ export async function composeLiveSession(start: Start): Promise<Result> {
           signal: controller.signal, attesterFor: createStartAttesters() });
         if (!built.ok) {
           await rollbackBuild(built.partialState);
    -      return failed(built.failedStep, built.detail);
    +      return { exitCode: 0, close: async () => {} };
         }
         let closing: Promise<void> | undefined;
         const close = () => closing ??= closeActive(built.state);

497-6.4-test.log SHA-256 ca685250a7be2a75fa8e4dff5683c44f8e44ef47817ad69584b8d0bc83f22541. Target and other file results follow.

    1 | import { expect, test } from "bun:test";
    2 | import { observeBarrier } from "./m4-barrier";
    3 |
    4 | test("A failed build barrier names its component and presents no TUI", async () => {
    5 |   const step = await observeBarrier();
    6 |   expect(step.code).toBe(1);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: 1
    Received: 0
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-barrier.test.ts:6:21)
    (fail) A failed build barrier names its component and presents no TUI [535.83ms]
    (lines omitted)
     0 pass
     1 fail
     1 expect() calls
    Ran 1 test across 1 file. [554.00ms]

498-6.4-assertion.log SHA-256 00ccdef35dfd3156051cc2546adcbe2a079f80ff1159d54bd8e38c27aff7f8d8. 499-6.4-restore.log SHA-256 d3148e456559772b79e1839d7d4b341b1d93ca82a4985ea3de809ebdbc0968e7. Restored committed SHA-256:

    e8379412980ca24b54fa92c675cee658ac5f61a6dce5bec88fb407315728694c  tui/apps/madbridge/src/tui/live/composition.ts

### Break 6.7a

502-6.7a-diff.log SHA-256 5eb0bf666b486fca5cdd4a79b81a4c9c4b61f8ab21510f4d87c3bd0fe373cb2b. The quoted diff strips trailing whitespace.

    diff --git a/packages/adapter-madv-surface/src/index.ts b/packages/adapter-madv-surface/src/index.ts
    index c75e0db..ed3abe1 100644
    --- a/packages/adapter-madv-surface/src/index.ts
    +++ b/packages/adapter-madv-surface/src/index.ts
    @@ -177,7 +177,6 @@ export class MadvSurfaceParser {
           this.wireSession = value.session_id; this.state = "waiting";
         } else if (value.type === "model_response") {
           if (this.state !== "waiting" && !(this.state === "tools" && this.tools.size === 0)) { this.fail("identity_mismatch", "event_order"); return; }
    -      if (typeof value.response_model !== "string" || value.response_model.length === 0) { this.fail("identity_unavailable", "model_field_absent"); return; }
           if (/claude|anthropic/i.test(value.response_model)) { this.fail("model_refused", "anthropic_model"); return; }
           if (!/^minimax[-_]/i.test(value.response_model)) { this.fail("domain_unresolved", "unknown_family"); return; }
           if (value.response_model !== this.context.model

505-6.7a-test.log SHA-256 b8781fc427cc859e5f8482676f4419e623c77fefb12e2c9e2c554273bd3d2594. Target and other file results follow.

     7 | ] as const) {
     8 |   test("madv-surface interrupts before tools for " + fault, async () => {
     9 |     const step = await observeMonitor("madv-surface", fault);
    10 |     expect(step.active).toBe("active");
    11 |     expect(step.trace).toContain("madv-surface model request");
    12 |     expect(step.cause).toBe(cause);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "identity_unavailable"
    Received: "domain_unresolved"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-identity.test.ts:12:24)
    (fail) madv-surface interrupts before tools for missing model [379.72ms]
    (pass) madv-surface interrupts before tools for Anthropic model [365.61ms]
    (pass) madv-surface interrupts before tools for unknown family [323.24ms]
    (pass) madv-surface interrupts before tools for different model [310.63ms]
    (pass) madv-surface interrupts before tools for different domain [742.30ms]
    (pass) Claude interrupts on a mismatched response after matching initialization [427.37ms]
    (lines omitted)
     5 pass
     1 fail
     41 expect() calls
    Ran 6 tests across 1 file. [2.57s]

506-6.7a-assertion.log SHA-256 f841a4d9a3afd1f11082869ac5ba4d84261707cddbda6de538829677271e9dbf. 507-6.7a-restore.log SHA-256 45858649515d07d2e333bed77bc17c13342d5edc38d7b8f157ba98c4a8d11b22. Restored committed SHA-256:

    c3a4fcf9370dc3b6408d665d4b5006b311433c85e1adced552f6b1926e40082c  tui/packages/adapter-madv-surface/src/index.ts

### Break 6.7b

510-6.7b-diff.log SHA-256 63a0b27f7eef7f866237573f7cdd26766a978906480d78314aee0c66ed9d4038. The quoted diff strips trailing whitespace.

    diff --git a/packages/adapter-madv-surface/src/index.ts b/packages/adapter-madv-surface/src/index.ts
    index c75e0db..4fbe607 100644
    --- a/packages/adapter-madv-surface/src/index.ts
    +++ b/packages/adapter-madv-surface/src/index.ts
    @@ -178,7 +178,6 @@ export class MadvSurfaceParser {
         } else if (value.type === "model_response") {
           if (this.state !== "waiting" && !(this.state === "tools" && this.tools.size === 0)) { this.fail("identity_mismatch", "event_order"); return; }
           if (typeof value.response_model !== "string" || value.response_model.length === 0) { this.fail("identity_unavailable", "model_field_absent"); return; }
    -      if (/claude|anthropic/i.test(value.response_model)) { this.fail("model_refused", "anthropic_model"); return; }
           if (!/^minimax[-_]/i.test(value.response_model)) { this.fail("domain_unresolved", "unknown_family"); return; }
           if (value.response_model !== this.context.model
             || typeof value.response_id !== "string" || value.response_id.length === 0

514-6.7b-test.log SHA-256 6e9cd25fc8dffe2fabca026292059a49bb00fef4d1b80d59cc3486a6c52d6aeb. Target and other file results follow.

    (pass) madv-surface interrupts before tools for missing model [431.12ms]
     7 | ] as const) {
     8 |   test("madv-surface interrupts before tools for " + fault, async () => {
     9 |     const step = await observeMonitor("madv-surface", fault);
    10 |     expect(step.active).toBe("active");
    11 |     expect(step.trace).toContain("madv-surface model request");
    12 |     expect(step.cause).toBe(cause);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "model_refused"
    Received: "domain_unresolved"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-identity.test.ts:12:24)
    (fail) madv-surface interrupts before tools for Anthropic model [727.71ms]
    (pass) madv-surface interrupts before tools for unknown family [514.92ms]
    (pass) madv-surface interrupts before tools for different model [674.75ms]
    (pass) madv-surface interrupts before tools for different domain [570.51ms]
    (pass) Claude interrupts on a mismatched response after matching initialization [408.87ms]
    (lines omitted)
     5 pass
     1 fail
     41 expect() calls
    Ran 6 tests across 1 file. [3.35s]

515-6.7b-assertion.log SHA-256 1518ec2bc2f2aaaa4619cd5438a3c6501dee2b515fb562d534e163c6ebe8edd4. 516-6.7b-restore.log SHA-256 8b2ac9c18467923c91f44ba31c311ef27bbc0d7b5d46ae6ecb2d3110631d50c9. Restored committed SHA-256:

    c3a4fcf9370dc3b6408d665d4b5006b311433c85e1adced552f6b1926e40082c  tui/packages/adapter-madv-surface/src/index.ts

### Break 6.7c

519-6.7c-diff.log SHA-256 dfe4425dd55ece2d1dcf14484c2c2bb6c1530f63df2c146946115a5bf19e0080. The quoted diff strips trailing whitespace.

    diff --git a/packages/adapter-madv-surface/src/index.ts b/packages/adapter-madv-surface/src/index.ts
    index c75e0db..0cbee45 100644
    --- a/packages/adapter-madv-surface/src/index.ts
    +++ b/packages/adapter-madv-surface/src/index.ts
    @@ -179,7 +179,6 @@ export class MadvSurfaceParser {
           if (this.state !== "waiting" && !(this.state === "tools" && this.tools.size === 0)) { this.fail("identity_mismatch", "event_order"); return; }
           if (typeof value.response_model !== "string" || value.response_model.length === 0) { this.fail("identity_unavailable", "model_field_absent"); return; }
           if (/claude|anthropic/i.test(value.response_model)) { this.fail("model_refused", "anthropic_model"); return; }
    -      if (!/^minimax[-_]/i.test(value.response_model)) { this.fail("domain_unresolved", "unknown_family"); return; }
           if (value.response_model !== this.context.model
             || typeof value.response_id !== "string" || value.response_id.length === 0
             || value.response_independence_domain !== this.context.independenceDomain

522-6.7c-test.log SHA-256 b1c372bfff97a3f4ce07a66b93e8a80ddd623875c960a0dd2fc07e21449e4a55. Target and other file results follow.

    (pass) madv-surface interrupts before tools for missing model [464.32ms]
    (pass) madv-surface interrupts before tools for Anthropic model [576.39ms]
     7 | ] as const) {
     8 |   test("madv-surface interrupts before tools for " + fault, async () => {
     9 |     const step = await observeMonitor("madv-surface", fault);
    10 |     expect(step.active).toBe("active");
    11 |     expect(step.trace).toContain("madv-surface model request");
    12 |     expect(step.cause).toBe(cause);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: "domain_unresolved"
    Received: "identity_mismatch"
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-identity.test.ts:12:24)
    (fail) madv-surface interrupts before tools for unknown family [306.70ms]
    (pass) madv-surface interrupts before tools for different model [369.57ms]
    (pass) madv-surface interrupts before tools for different domain [317.52ms]
    (pass) Claude interrupts on a mismatched response after matching initialization [749.86ms]
    (lines omitted)
     5 pass
     1 fail
     41 expect() calls
    Ran 6 tests across 1 file. [2.81s]

524-6.7c-assertion.log SHA-256 e2fd4c1329be89d096771635c83c734daa0849f8936923cdf47801a3e96a1e35. 525-6.7c-restore.log SHA-256 fa2ab9994c98be55d72a69e6190c51416924297781f22ea14fa94e0ed21acecb. Restored committed SHA-256:

    c3a4fcf9370dc3b6408d665d4b5006b311433c85e1adced552f6b1926e40082c  tui/packages/adapter-madv-surface/src/index.ts

### Break 6.9b

528-6.9b-diff.log SHA-256 741562434f58ff169400b757de09c312bea34c69c0d2854bfcabbf520f180bae. The quoted diff strips trailing whitespace.

    diff --git a/packages/protocol/src/capability-record.ts b/packages/protocol/src/capability-record.ts
    index b40deb6..dc3ec81 100644
    --- a/packages/protocol/src/capability-record.ts
    +++ b/packages/protocol/src/capability-record.ts
    @@ -413,7 +413,6 @@ export function evaluateCapabilityFreshness(
     ): { readonly fresh: true } | { readonly fresh: false; readonly reason: StalenessReason } {
       const nowMs = canonicalTimestampMs(now, "invalid_now", "now");
       if (record.binary_sha256 !== observed.binary_sha256) return stale("binary_hash_changed");
    -  if (record.cli_version !== observed.cli_version) return stale("cli_version_changed");
       if (record.host.os_name !== undefined) {
         if (observed.host.os_name === undefined) return stale("host_changed");
         for (const field of LINUX_FRESHNESS_FIELDS) {

531-6.9b-test.log SHA-256 16ae34ab771f793689dfb4db26573a09eb94dafb5a235ba7478596312014cb69. Target and other file results follow.

    (pass) A changed madv-surface hash fails capability admission [287.81ms]
    3 |
    4 | for (const fault of ["hash", "version"] as const) {
    5 |   test("A changed madv-surface " + fault + " fails capability admission", async () => {
    6 |     const step = await observeAdmission(fault);
    7 |     expect(step.trace).toContain("madv-surface auth probe");
    8 |     expect({ code: step.code, component: step.component, detail: step.detail, presented: step.presented }).toEqual(
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 4
    + Received  + 4
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-admission.test.ts:8:108)
    (fail) A changed madv-surface version fails capability admission [545.98ms]
    (pass) A pair with shared provider fails envelope eligibility [82.08ms]
    (pass) A pair with shared domain fails envelope eligibility [82.70ms]
    (pass) A pair with one surface twice fails envelope eligibility [82.31ms]
    (pass) Antigravity second is ineligible after the Claude probes [358.96ms]
    (lines omitted)
     5 pass
     1 fail
     9 expect() calls
    Ran 6 tests across 1 file. [1460.00ms]

532-6.9b-assertion.log SHA-256 c112e3d797d38868246a16c5b1c3d38acacd585454134171c66f8ea577d334f4. 533-6.9b-restore.log SHA-256 69d2fcf019f469a5a297c53cbe4607ce50093af76f8448e3dea583f8a095a599. Restored committed SHA-256:

    7638855c01309b1336283800faaad0f001fcc0bf6cc2fc20e9e912eb49a8dd62  tui/packages/protocol/src/capability-record.ts

### Break 6.10a

536-6.10a-diff.log SHA-256 c8e00e8bc5d160da5d38c00cb4d8bd9fe7b3c9a6f33e2207d854acc43e0a0ca5. The quoted diff strips trailing whitespace.

    diff --git a/packages/protocol/src/task-envelope.ts b/packages/protocol/src/task-envelope.ts
    index a0a2386..eeffeaa 100644
    --- a/packages/protocol/src/task-envelope.ts
    +++ b/packages/protocol/src/task-envelope.ts
    @@ -253,10 +253,6 @@ export function parseTaskEnvelope(raw: Record<string, unknown>): TaskEnvelopeV1
       // execution's surface, so the returned envelope carries the validated
       // constraints its declared type promises rather than the raw input.
       raw["pair_constraints"] = pairConstraints;
    -  assertExecutionsSatisfyPairConstraints(
    -    executions as readonly ExecutionIdentity[],
    -    pairConstraints,
    -  );

       return raw as unknown as TaskEnvelopeV1;
     }
    \ No newline at end of file

539-6.10a-test.log SHA-256 7bc4ba34b8c44874dd14f7e29254cad1c69b20b5482a91e15f6b8fc9ce5d74d7. Target and other file results follow.

    (pass) A changed madv-surface hash fails capability admission [289.56ms]
    (pass) A changed madv-surface version fails capability admission [256.71ms]
    10 |   }, 20000);
    11 | }
    12 | for (const fault of ["shared provider", "shared domain", "one surface twice"] as const) {
    13 |   test("A pair with " + fault + " fails envelope eligibility", async () => {
    14 |     const step = await observeAdmission(fault);
    15 |     expect({ code: step.code, component: step.component, detail: step.detail, presented: step.presented }).toEqual(
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 1
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-admission.test.ts:15:108)
    (fail) A pair with shared provider fails envelope eligibility [262.06ms]
    10 |   }, 20000);
    11 | }
    12 | for (const fault of ["shared provider", "shared domain", "one surface twice"] as const) {
    13 |   test("A pair with " + fault + " fails envelope eligibility", async () => {
    14 |     const step = await observeAdmission(fault);
    15 |     expect({ code: step.code, component: step.component, detail: step.detail, presented: step.presented }).toEqual(
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 1
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-admission.test.ts:15:108)
    (fail) A pair with shared domain fails envelope eligibility [257.88ms]
    10 |   }, 20000);
    11 | }
    12 | for (const fault of ["shared provider", "shared domain", "one surface twice"] as const) {
    13 |   test("A pair with " + fault + " fails envelope eligibility", async () => {
    14 |     const step = await observeAdmission(fault);
    15 |     expect({ code: step.code, component: step.component, detail: step.detail, presented: step.presented }).toEqual(
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 1
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-admission.test.ts:15:108)
    (fail) A pair with one surface twice fails envelope eligibility [241.70ms]
    (pass) Antigravity second is ineligible after the Claude probes [193.20ms]
    (lines omitted)
     3 pass
     3 fail
     9 expect() calls
    Ran 6 tests across 1 file. [1.52s]

540-6.10a-assertion.log SHA-256 234bb080d88d6fbe06c4887fee4d55defdf4d3a487bd756bdfa75d72511c6b91. 541-6.10a-restore.log SHA-256 dd0ec9c978c10a9f290e792ef723b9491b4c93e96dc6d1ce9150db47ad72c258. Restored committed SHA-256:

    ee8e6b4e8f96b146b834efed42448289aa2e77032d2b9de035070436070a02df  tui/packages/protocol/src/task-envelope.ts

### Break 6.10b

544-6.10b-diff.log SHA-256 c726bd4b1decd5c2dea8a61f604c41a4ff31f4ff99a69dcfc04770265f94dc89. The quoted diff strips trailing whitespace.

    diff --git a/packages/supervisor/src/preflight.ts b/packages/supervisor/src/preflight.ts
    index 2edb02c..856ebc4 100644
    --- a/packages/supervisor/src/preflight.ts
    +++ b/packages/supervisor/src/preflight.ts
    @@ -191,7 +191,6 @@ export async function runPurePreflightWithDependencies(input: PreflightInput, ov
       const launches: LaunchExecution[] = [];
       for (const [index, execution] of envelope.executions.entries()) {
         const registration = admitted[index]!;
    -    if (registration.identity_probe.parse !== "json" || registration.auth_readiness_probe === null) return fail("pair_ineligible");
         let environment;
         try { environment = d.buildEnvironment(registration, input.ambient); }
         catch (error) {

548-6.10b-test.log SHA-256 bc509ca15f20a4dfb2003b30e5772e9cc89bf095a1a4bc63e2199f67abe868ad. Target and other file results follow.

    (pass) A changed madv-surface hash fails capability admission [263.77ms]
    (pass) A changed madv-surface version fails capability admission [474.12ms]
    (pass) A pair with shared provider fails envelope eligibility [83.47ms]
    (pass) A pair with shared domain fails envelope eligibility [82.99ms]
    (pass) A pair with one surface twice fails envelope eligibility [82.93ms]
    18 | }
    19 | test("Antigravity second is ineligible after the Claude probes", async () => {
    20 |   const step = await observeAdmission("Antigravity");
    21 |   expect(step.trace).toContain("claude-code auth probe");
    22 |   expect({ code: step.code, component: step.component, detail: step.detail, presented: step.presented })
    23 |     .toEqual({ code: 1, component: "preflight", detail: "pair_ineligible", presented: false });
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 1
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-admission.test.ts:23:6)
    (fail) Antigravity second is ineligible after the Claude probes [247.95ms]
    (lines omitted)
     5 pass
     1 fail
     9 expect() calls
    Ran 6 tests across 1 file. [1256.00ms]

549-6.10b-assertion.log SHA-256 2b9b44efd43a82ed87e3140e712923471d568119c3af97964a40a2550eaaeee3. 550-6.10b-restore.log SHA-256 cbb5225b134928d151f9c03af4443e1cde0be752cb9a1c5433cf65a38507c2e1. Restored committed SHA-256:

    7021477b7ba80671ef457892af84a69170f4ba36300e60568372b19c595851f5  tui/packages/supervisor/src/preflight.ts

### Break 5a

573-5a-diff.log SHA-256 60242fb4d483fb713600f39ce3f48c341e4bd07bbb2dccdfad6334d51f45a731. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/App.tsx b/apps/madbridge/src/tui/App.tsx
    index adf147d..5fb282b 100644
    --- a/apps/madbridge/src/tui/App.tsx
    +++ b/apps/madbridge/src/tui/App.tsx
    @@ -236,6 +236,11 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
       }, [dispatchSync]);

       const handleApprovalResolve = useCallback((event: ApprovalRequestEvent) => {
    +    if (client && uiRef.current.displayedApprovalId) {
    +      const approvalId = uiRef.current.displayedApprovalId;
    +      void client.getSnapshot().then(s => client.request({ kind: "approval_resolve", commandId: crypto.randomUUID(),
    +        sessionId: s.sessionId, approvalId, decision: event.resolution }));
    +    }
         onApprovalResolve?.(event);
       }, [onApprovalResolve]);


576-5a-test.log SHA-256 ac1bf39ff306e9b70b7f1c55ae7d42feb95dc70885238bfcfd7761ae98f70abd. Target and other file results follow.

    19 |       expect(other.requests).toBe(0);
    20 |       expect(other.visible).toBe(true);
    21 |     }
    22 |     expect(outcome.armed).toBe(true);
    23 |     expect(outcome.resolutions).toEqual([key === "y" ? "accept" : "reject"]);
    24 |     expect(outcome.resolutionRequests).toEqual([]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 3
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:24:40)
    (fail) Approvals outside governance are inert and a bound approval uses only the callback [201.44ms]
    (lines omitted)
    (pass) An incident disarms the pending decision and takes precedence [724.08ms]
    (lines omitted)
    (pass) Empty approvals leave both keys inert with the test and founder clients [740.62ms]
    (lines omitted)
    (pass) Catalog and seat actions stay local with the test and founder clients [701.28ms]
    (lines omitted)
     3 pass
     1 fail
     52 expect() calls
    Ran 4 tests across 1 file. [2.45s]

577-5a-assertion.log SHA-256 3ffde71b8681103108156ff2f5fa20d2f6069e2366ad14106a81afc4b01a41e2. 578-5a-restore.log SHA-256 3cb2055a545cef3492560814629089f1526f57f6386e6bc06f1ac79312d36494. Restored committed SHA-256:

    484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

### Break 6.6a

581-6.6a-diff.log SHA-256 298e46ed02754d00b7e151445a70c80072432a1b6cae6eae46e63dcad3ead709. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/App.tsx b/apps/madbridge/src/tui/App.tsx
    index adf147d..da29a6d 100644
    --- a/apps/madbridge/src/tui/App.tsx
    +++ b/apps/madbridge/src/tui/App.tsx
    @@ -203,6 +203,7 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
       }, [control, dispatchSync]);

       const handleSeatSelect = useCallback((seat: SeatId) => {
    +    void client?.request({ kind: "session_resume", commandId: crypto.randomUUID(), sessionId: "unrelated-local-observation" });
         dispatchSync({ type: "seat", seat });
       }, [dispatchSync]);


585-6.6a-test.log SHA-256 5b8d91adb6bd440061299dde1ce81abad6b24a3845368bfaeb256040962b63e8. Target and other file results follow.

    2 | import { founderLocalControls, noApprovalControls, pendingControls } from "./m4-guard";
    3 |
    4 | function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
    5 |   expect(step.decision).toBe(false);
    6 |   expect(step.resolutions).toEqual([]);
    7 |   expect(step.seats).toEqual([0, 0, 0]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 3
    + Received  + 3
    (lines omitted)
          at checkEmpty (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:7:22)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:26:3)
    (fail) Approvals outside governance are inert and a bound approval uses only the callback [928.47ms]
    (lines omitted)
    2 | import { founderLocalControls, noApprovalControls, pendingControls } from "./m4-guard";
    3 |
    4 | function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
    5 |   expect(step.decision).toBe(false);
    6 |   expect(step.resolutions).toEqual([]);
    7 |   expect(step.seats).toEqual([0, 0, 0]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 3
    + Received  + 3
    (lines omitted)
          at checkEmpty (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:7:22)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:36:3)
    (fail) An incident disarms the pending decision and takes precedence [679.54ms]
    (lines omitted)
    2 | import { founderLocalControls, noApprovalControls, pendingControls } from "./m4-guard";
    3 |
    4 | function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
    5 |   expect(step.decision).toBe(false);
    6 |   expect(step.resolutions).toEqual([]);
    7 |   expect(step.seats).toEqual([0, 0, 0]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 3
    + Received  + 3
    (lines omitted)
          at checkEmpty (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:7:22)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:40:3)
    (fail) Empty approvals leave both keys inert with the test and founder clients [176.64ms]
    (lines omitted)
    2 | import { founderLocalControls, noApprovalControls, pendingControls } from "./m4-guard";
    3 |
    4 | function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
    5 |   expect(step.decision).toBe(false);
    6 |   expect(step.resolutions).toEqual([]);
    7 |   expect(step.seats).toEqual([0, 0, 0]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 3
    + Received  + 3
    (lines omitted)
          at checkEmpty (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:7:22)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:45:3)
    (fail) Catalog and seat actions stay local with the test and founder clients [187.59ms]
    (lines omitted)
     0 pass
     4 fail
     41 expect() calls
    Ran 4 tests across 1 file. [2.05s]

586-6.6a-assertion.log SHA-256 9f1b2133b1045368a789a3289268104fbfb375989d04684e9e308d63b14eefbc. 587-6.6a-restore.log SHA-256 d4e767f53afcb949439faa5b4ded5a7660d45cab6ee6eca0adcc25b3ab4aaf20. Restored committed SHA-256:

    484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

### Break 6.6b

590-6.6b-diff.log SHA-256 73c53d4d325d33744a862521e3bbe4883aefe625a0618211254e27a59c2a1baa. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/App.tsx b/apps/madbridge/src/tui/App.tsx
    index adf147d..6b9d465 100644
    --- a/apps/madbridge/src/tui/App.tsx
    +++ b/apps/madbridge/src/tui/App.tsx
    @@ -232,6 +232,7 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
         if (catalog.status !== "ok") return; // honest no-op — nothing to pin
         const model = catalog.models[pickerIndex];
         if (!model) return;
    +    void client?.request({ kind: "session_resume", commandId: crypto.randomUUID(), sessionId: "unrelated-local-observation" });
         seatStateRef.current.pinModel(uiRef.current.seat, model.selector);
       }, [dispatchSync]);


596-6.6b-test.log SHA-256 67e251642ef92a4a1deed81130beb7beb27ad175afa63713965da148484c368d. Target and other file results follow.

    3 |
    4 | function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
    5 |   expect(step.decision).toBe(false);
    6 |   expect(step.resolutions).toEqual([]);
    7 |   expect(step.seats).toEqual([0, 0, 0]);
    8 |   expect(step.requests).toEqual([]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 3
    (lines omitted)
          at checkEmpty (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:8:25)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:26:3)
    (fail) Approvals outside governance are inert and a bound approval uses only the callback [916.79ms]
    (lines omitted)
    3 |
    4 | function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
    5 |   expect(step.decision).toBe(false);
    6 |   expect(step.resolutions).toEqual([]);
    7 |   expect(step.seats).toEqual([0, 0, 0]);
    8 |   expect(step.requests).toEqual([]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 3
    (lines omitted)
          at checkEmpty (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:8:25)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:36:3)
    (fail) An incident disarms the pending decision and takes precedence [684.21ms]
    (lines omitted)
    3 |
    4 | function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
    5 |   expect(step.decision).toBe(false);
    6 |   expect(step.resolutions).toEqual([]);
    7 |   expect(step.seats).toEqual([0, 0, 0]);
    8 |   expect(step.requests).toEqual([]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 3
    (lines omitted)
          at checkEmpty (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:8:25)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:40:3)
    (fail) Empty approvals leave both keys inert with the test and founder clients [178.26ms]
    (lines omitted)
    3 |
    4 | function checkEmpty(step: Awaited<ReturnType<typeof founderLocalControls>>) {
    5 |   expect(step.decision).toBe(false);
    6 |   expect(step.resolutions).toEqual([]);
    7 |   expect(step.seats).toEqual([0, 0, 0]);
    8 |   expect(step.requests).toEqual([]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 3
    (lines omitted)
          at checkEmpty (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:8:25)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-guard.test.tsx:45:3)
    (fail) Catalog and seat actions stay local with the test and founder clients [192.56ms]
    (lines omitted)
     0 pass
     4 fail
     45 expect() calls
    Ran 4 tests across 1 file. [2.05s]

597-6.6b-assertion.log SHA-256 b19ca7ed45b5db61ab907fdb47d343a56f10a7f54aaf461db5e34341f56d91ae. 598-6.6b-restore.log SHA-256 b9d83878ed3cda29ca555d81c1c4f735de45b6e66388c128e6c1fbaf5b93b317. Restored committed SHA-256:

    484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

### Break 7.2

717-7.2-diff.log SHA-256 c4cfee60ec66645ed18c208e83e40625057d46cc808d62f4a42e341a47f33674. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/cli.ts b/apps/madbridge/src/cli.ts
    index 8e71f49..e896222 100644
    --- a/apps/madbridge/src/cli.ts
    +++ b/apps/madbridge/src/cli.ts
    @@ -1,4 +1,5 @@
     // apps/madbridge/src/cli.ts
    +import "./tui/live/line-buffer";
     // MadBridge CLI entry point — the nine approved commands plus the four
     // frozen Room Runtime Phase 1 attach verbs.
     //

720-7.2-test.log SHA-256 939537acadeb123d9af03d3b148135c4450a79b9289565ec917a8b6c15ef7064. Target and other file results follow.

    (pass) A connected client isolates every focus from the legacy byte callback [236.18ms]
    24 | test("No live TUI module is reachable from the command entry point", () => {
    25 |   const visited = new Set(reachableFromCli());
    26 |   expect(visited.has("apps/madbridge/src/commands/start.ts")).toBe(true);
    27 |   const directory = "apps/madbridge/src/tui/live/";
    28 |   const modules = readdirSync(new URL("../../" + directory, import.meta.url)).map(name => directory + name);
    29 |   expect(modules.filter(module => visited.has(module))).toEqual([]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 3
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-findings.test.tsx:29:57)
    (fail) No live TUI module is reachable from the command entry point [26.07ms]
    (pass) Both monitors parse the output fact before forwarding its bytes [640.02ms]
    (pass) A lone carriage return separates retained lines across frames [0.99ms]
    (pass) Disconnected edits and resizes ignore a retained token and show liveness [0.27ms]
    (pass) Concurrent commands for one host serialize at its acknowledgement [310.09ms]
    (lines omitted)
    (pass) Ended non-owned projections show no current owner, writer or token [334.34ms]
    (lines omitted)
     6 pass
     1 fail
     47 expect() calls
    Ran 7 tests across 1 file. [1.74s]

721-7.2-assertion.log SHA-256 8db24aa88c13fc6e2ded6a11b947dcceec098910d2387b365a07b4b60a97982a. 722-7.2-restore.log SHA-256 1602e5a4b355f9d581cd4c410db37397c4260ef5e89940537051b05a80784dfd. Restored committed SHA-256:

    5f777de545f30ed75f3b8331aa32f830a2ef73c421299947a752c2e9b4329b69  tui/apps/madbridge/src/cli.ts

### Break 7.2b

725-7.2b-diff.log SHA-256 a4a5392a78cdeff5486de3465965d5daffcbe01a925860773d72e2f9bd665048. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/cli.ts b/apps/madbridge/src/cli.ts
    index 8e71f49..c2ac59c 100644
    --- a/apps/madbridge/src/cli.ts
    +++ b/apps/madbridge/src/cli.ts
    @@ -1,4 +1,5 @@
     // apps/madbridge/src/cli.ts
    +import "./tui/live/session-control";
     // MadBridge CLI entry point — the nine approved commands plus the four
     // frozen Room Runtime Phase 1 attach verbs.
     //

728-7.2b-test.log SHA-256 bb62f8f07a469bc90ee12bb915782fc95415d3a1e3ac6b9f190d15ae841a9264. Target and other file results follow.

    (pass) A connected client isolates every focus from the legacy byte callback [238.77ms]
    24 | test("No live TUI module is reachable from the command entry point", () => {
    25 |   const visited = new Set(reachableFromCli());
    26 |   expect(visited.has("apps/madbridge/src/commands/start.ts")).toBe(true);
    27 |   const directory = "apps/madbridge/src/tui/live/";
    28 |   const modules = readdirSync(new URL("../../" + directory, import.meta.url)).map(name => directory + name);
    29 |   expect(modules.filter(module => visited.has(module))).toEqual([]);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 3
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-findings.test.tsx:29:57)
    (fail) No live TUI module is reachable from the command entry point [35.76ms]
    (pass) Both monitors parse the output fact before forwarding its bytes [634.53ms]
    (pass) A lone carriage return separates retained lines across frames [0.95ms]
    (pass) Disconnected edits and resizes ignore a retained token and show liveness [0.36ms]
    (pass) Concurrent commands for one host serialize at its acknowledgement [316.43ms]
    (lines omitted)
    (pass) Ended non-owned projections show no current owner, writer or token [341.83ms]
    (lines omitted)
     6 pass
     1 fail
     47 expect() calls
    Ran 7 tests across 1 file. [1.77s]

730-7.2b-assertion.log SHA-256 dcd2ce047a3c438d64c93f22fb921b5cd3ec9cdeec78d7148b22781168221515. 731-7.2b-restore.log SHA-256 69f20e2abbc582b531a3f895b617ab91f51c5b730ec006a665754575276516ef. Restored committed SHA-256:

    5f777de545f30ed75f3b8331aa32f830a2ef73c421299947a752c2e9b4329b69  tui/apps/madbridge/src/cli.ts

### Break 7.5

734-7.5-diff.log SHA-256 0efc0d8c7c40601549283f78eb0673727d616df21a9c4482a8dea098f13a4586. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/live/retention.ts b/apps/madbridge/src/tui/live/retention.ts
    index 82204e4..b4a8422 100644
    --- a/apps/madbridge/src/tui/live/retention.ts
    +++ b/apps/madbridge/src/tui/live/retention.ts
    @@ -32,7 +32,7 @@ export class PaneRetention {
             this.lineCount++;
           }
           this.previousCR = byte === 13;
    -      this.nextStartsLine = this.previousCR || byte === 10;
    +      this.nextStartsLine = byte === 10;
         }
         this.receivedBytes += bytes.byteLength;
         this.receivedFrames++;

739-7.5-test.log SHA-256 f31726901a1729baacb5b865ccf470561eea342c5fd6a699ce46d98a8da22d9b. Target and other file results follow.

    (pass) A connected client isolates every focus from the legacy byte callback [241.40ms]
    (pass) No live TUI module is reachable from the command entry point [27.90ms]
    (pass) Both monitors parse the output fact before forwarding its bytes [732.58ms]
    42 |   const retention = new PaneRetention();
    43 |   const encode = new TextEncoder();
    44 |   retention.append(encode.encode("oldest\r"));
    45 |   const tail = "r\r".repeat(MAX_PANE_LINES - 1) + "last";
    46 |   retention.append(encode.encode(tail));
    47 |   expect(retention.retainedBytes).toBe(encode.encode(tail).length);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: 20002
    Received: 20009
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-findings.test.tsx:47:35)
    (fail) A lone carriage return separates retained lines across frames [0.88ms]
    (pass) Disconnected edits and resizes ignore a retained token and show liveness [0.26ms]
    (pass) Concurrent commands for one host serialize at its acknowledgement [308.72ms]
    (lines omitted)
    (pass) Ended non-owned projections show no current owner, writer or token [337.75ms]
    (lines omitted)
     6 pass
     1 fail
     46 expect() calls
    Ran 7 tests across 1 file. [1.84s]

740-7.5-assertion.log SHA-256 f1eafc7d5349af3515c9df63616ec4835013de0148ff020de6d927f712f94cd8. 741-7.5-restore.log SHA-256 4aedba73a337635a77235e9b7798b43719a2f1de602f124d1a3c68bf78e7d284. Restored committed SHA-256:

    367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  tui/apps/madbridge/src/tui/live/retention.ts

### Break 7.8

744-7.8-diff.log SHA-256 38b3569de139725cfd46c983f7d9a6fb8a3b1333299ac50d0d6c64cd19b33ea6. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/components/StatusBar.tsx b/apps/madbridge/src/tui/components/StatusBar.tsx
    index ffcf374..0be8ad3 100644
    --- a/apps/madbridge/src/tui/components/StatusBar.tsx
    +++ b/apps/madbridge/src/tui/components/StatusBar.tsx
    @@ -349,7 +349,7 @@ export function computeLedgerSeq(
      */
     function describeOwner(state: BrokerSnapshot | null): string {
       if (!state) return "none";
    -  if (state.connected === false) return livenessWord(state);
    +  if (state.connected === false && state.ownershipState === "owned") return livenessWord(state);
       const o = state.ownershipState;
       const w = state.activeWriter;
       const tok = state.fencingToken;

748-7.8-test.log SHA-256 2845ad262da4e64c7669acca35ea4cdb3cc1e517cb8ba41c1a41e241170aa734. Target and other file results follow.

    (pass) A connected client isolates every focus from the legacy byte callback [255.09ms]
    (pass) No live TUI module is reachable from the command entry point [20.37ms]
    (pass) Both monitors parse the output fact before forwarding its bytes [671.84ms]
    (pass) A lone carriage return separates retained lines across frames [1.01ms]
    (pass) Disconnected edits and resizes ignore a retained token and show liveness [0.27ms]
    (pass) Concurrent commands for one host serialize at its acknowledgement [317.03ms]
    (lines omitted)
    84 |       return () => {};
    85 |     } });
    86 |     try {
    87 |       await view.key("3", true);
    88 |       const grid = view.captureCharFrame();
    89 |       expect(grid.includes("writer STREAM ENDED")).toBe(true);
    (lines omitted)
    error: expect(received).toBe(expected)
    (lines omitted)
    Expected: true
    Received: false
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-findings.test.tsx:89:52)
    (fail) Ended non-owned projections show no current owner, writer or token [57.25ms]
    (lines omitted)
     6 pass
     1 fail
     24 expect() calls
    Ran 7 tests across 1 file. [1.52s]

749-7.8-assertion.log SHA-256 4eb05d55a32a9c36778d0d4d4751cc80823859693a3aa77b2c2b838d14a47512. 750-7.8-restore.log SHA-256 d0c1afcb251cb835076aa5d9aed09cb6e5daa655fc3d82135add2ef6037924d0. Restored committed SHA-256:

    21c3fe348cf589493da00c9eca9ee48a7ac35102aeb8c5f4e8b4d754d3f462e5  tui/apps/madbridge/src/tui/components/StatusBar.tsx

### Break 8a

766-8a-diff.log SHA-256 0ae5ac821765ef08e1c32d5580261dbacfa4f83eb2379f2c80d4b3864bc3b21b. The quoted diff strips trailing whitespace.

    diff --git a/apps/madbridge/src/tui/main.tsx b/apps/madbridge/src/tui/main.tsx
    index c810469..573c82a 100644
    --- a/apps/madbridge/src/tui/main.tsx
    +++ b/apps/madbridge/src/tui/main.tsx
    @@ -39,7 +39,7 @@ export function makeFixtureSnapshot(): BrokerSnapshot {
       };

       const madv: ExecutionIdentity = {
    -    execution_id: "exec-antigravity",
    +    execution_id: "exec-madv-surface",
         role: "independent-reviewer",
         surface: parseSurfaceId("madv-surface"),
         model: "MiniMax-M3.1-Flash",

770-8a-test.log SHA-256 266d2e655fcecbe9642ec2bc2e827d7fa293528e767e27963476a4d659bce5ac. Target and other file results follow.

    48 |     if (actors.size === 2) both.resolve();
    49 |   });
    50 |   try {
    51 |     await both.promise;
    52 |     expect(snapshotIds).toHaveLength(2);
    53 |     expect([...actors].sort()).toEqual(snapshotIds);
    (lines omitted)
    error: expect(received).toEqual(expected)
    (lines omitted)
    - Expected  - 1
    + Received  + 1
    (lines omitted)
          at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-fixture.test.ts:53:32)
    (fail) Both streamed fixture actors belong to the snapshot executions [91.14ms]
    (lines omitted)
     0 pass
     1 fail
     2 expect() calls
    Ran 1 test across 1 file. [212.00ms]

771-8a-assertion.log SHA-256 376a5818a33554da8c03594b81e2d146fef08b6c3124b62b0f26cbb65e369ac0. 772-8a-restore.log SHA-256 c1549d30c9c395bca7ec319cb45ab40ea41dbeed22edab6d416d274d5f55181e. Restored committed SHA-256:

    5d12259dadd6e017c3d44bd6274ce00a9171c3e71a05e0c4af3b32b9147f283f  tui/apps/madbridge/src/tui/main.tsx

## Evidence sources and scripts

SHA256.txt SHA-256 2a915cfbb3a3b58cd68acae7b18ff83ca6a5b6e080d2ae0424c99a5546571137

approval-client.jsonl SHA-256 51edf57fdc82c5c44caa3fe7410f05a910690936776ace9c19e3373882684e0b

attestation-deadlines.jsonl SHA-256 ac8ac0a590cf65b190e36efdf85f27c80f2b1d477be3d1295a8e366c425336e8

authentication-and-attestation.jsonl SHA-256 b078e915d25a1fe0386a5d53eb4733e0b9af3c153009ef98cc30d84f0616cf2f

continuous-identity.jsonl SHA-256 1f6d2d03cb029769fce3e550bdf426b19d0cb223d45d63cfeb78cdea4011dd59

eligibility-and-capability.jsonl SHA-256 68115c6e164c1b286651a712d65baf7c38e653c4c5fcb25444146fff478908b4

governance-controls.jsonl SHA-256 382a0bc595b81cb5545e094e69888d1eb35dad9939efda49c67c0fbda8bab2dd

guard-and-local-controls.jsonl SHA-256 3176a8379b38136015a9958fdf219f51b7b89d24ab2a70f084a2d0b89c48295c

health-barrier.jsonl SHA-256 3b461b3562030ffef77945b8836ea68f62ab25275ac8007bcfa836c86c24e503

malformed-frames.jsonl SHA-256 bf16c337ee4dfd0f4ba085d0ebe81b5442093b6f689d7fec300de9e9f78c732f

paused-writer.jsonl SHA-256 24ccfb0efef648f0c7f6fc6c3ca2156036c9f2ce91b560697b1e2856135214ad

sanitized-export.jsonl SHA-256 04c62d6bcca523774d85e244c17dae56216b7989fc5c579524625a85a0d86d3e

phase-3b-m4-evidence.md SHA-256 ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f

scripts/phase3b/m4-evidence.tsx SHA-256 08e95931f15e88c0fd38f634fe80ca5d2072ebdc95f11fd90fc6ca8b7147317f

779-r8-evidence-run.log SHA-256 2934b89944821d740b78fdcc6f54e1574be869b5977b8493f32cd3e725e71ed2

## Full run

All commands and waits are identified below with their original files, SHA-256, uptime, UTC timestamps and exit status.

801-full-suite.log SHA-256 f7806a3949748863b03d30fbe25d0f1befacb599fcea668b3d5ecb31405f1479

     2197 pass
     0 fail
     29101 expect() calls
    Ran 2197 tests across 190 files. [353.60s]

808-full-compare.log SHA-256 00d6c52764536a572deb2b879e53bdc7f6364d2663813dd7b7a0f857cb0120aa

test/phase3b/m4-admission.test.ts	(pass)	A changed madv-surface hash fails capability admission
test/phase3b/m4-admission.test.ts	(pass)	A changed madv-surface version fails capability admission
test/phase3b/m4-admission.test.ts	(pass)	A pair with one surface twice fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass)	A pair with shared domain fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass)	A pair with shared provider fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass)	Antigravity second is ineligible after the Claude probes
test/phase3b/m4-approval.test.ts	(pass)	A legal missing approval writes no ledger row and earlier refusals keep their code
test/phase3b/m4-barrier.test.ts	(pass)	A failed build barrier names its component and presents no TUI
test/phase3b/m4-controls.test.tsx	(pass)	An outstanding confirmation ignores further controls
test/phase3b/m4-controls.test.tsx	(pass)	Confirmation reads the current session and sends one real founder command
test/phase3b/m4-controls.test.tsx	(pass)	Failed and disconnected confirmation reads send nothing and show their status
test/phase3b/m4-controls.test.tsx	(pass)	Governance selects, replaces, cancels and confirms one control
test/phase3b/m4-controls.test.tsx	(pass)	Leaving governance cancels selection and other panes send no control
test/phase3b/m4-controls.test.tsx	(pass)	Without a client governance preserves the legacy bytes
test/phase3b/m4-deadline.test.ts	(pass)	Silence from claude-code fails attestation before activation
test/phase3b/m4-deadline.test.ts	(pass)	Silence from madv-surface fails attestation before activation
test/phase3b/m4-export.test.ts	(pass)	Evidence from the composed runtime redacts the synthetic canary in every file
test/phase3b/m4-findings.test.tsx	(pass)	A connected client isolates every focus from the legacy byte callback
test/phase3b/m4-findings.test.tsx	(pass)	A lone carriage return separates retained lines across frames
test/phase3b/m4-findings.test.tsx	(pass)	Both monitors parse the output fact before forwarding its bytes
test/phase3b/m4-findings.test.tsx	(pass)	Concurrent commands for one host serialize at its acknowledgement
test/phase3b/m4-findings.test.tsx	(pass)	Disconnected edits and resizes ignore a retained token and show liveness
test/phase3b/m4-findings.test.tsx	(pass)	Ended non-owned projections show no current owner, writer or token
test/phase3b/m4-findings.test.tsx	(pass)	No live TUI module is reachable from the command entry point
test/phase3b/m4-fixture.test.ts	(pass)	Both streamed fixture actors belong to the snapshot executions
test/phase3b/m4-guard.test.tsx	(pass)	An incident disarms the pending decision and takes precedence
test/phase3b/m4-guard.test.tsx	(pass)	Approvals outside governance are inert and a bound approval uses only the callback
test/phase3b/m4-guard.test.tsx	(pass)	Catalog and seat actions stay local with the test and founder clients
test/phase3b/m4-guard.test.tsx	(pass)	Empty approvals leave both keys inert with the test and founder clients
test/phase3b/m4-identity.test.ts	(pass)	Claude interrupts on a mismatched response after matching initialization
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for Anthropic model
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for different domain
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for different model
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for missing model
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for unknown family
test/phase3b/m4-results.test.tsx	(pass)	Confirmed controls change broker phase and appear in the Event Log
test/phase3b/m4-results.test.tsx	(pass)	Pending, refused and rejected controls show their outcomes without retry
test/phase3b/m4-writer.test.tsx	(pass)	Paused writer input is refused in the focused pane
2159 base tests + 38 added = 2197 passing tests
178 base files + 12 added = 190 files
All original file and test names retained. Zero skips or todos.

### Limitations

No real surface ran. Controls 1 and 2 and the TUI half of control 3 use a test client for pending approvals because the composed runtime produces none. Control 6 uses both a test client and the composed runtime’s client.

The ledger omits the reason of a pause or close. A legal pty_terminate returns success and performs no termination under B19 item 4. The pair envelope has no organization field. The three registrations supply distinct organizations, so the shared-organization case cannot be encoded in an envelope.

At the binding base, the live terminator closes input and signals each governed process group. For a Founder close and for an interruption, the broker records session_closed when that callback returns. The callback does not wait for process exit, as Phase 3A design §9.5 requires. M4 leaves this defect for the act that commissions M6 and makes no claim about process exit when a close returns.

### Relative source imports

The M3 packet recorded the following source dependencies.

The application package does not declare the source dependencies imported by relative path. The base includes supervisor source imports in `apps/madbridge/src/tui/live/composition.ts`, `apps/madbridge/src/tui/live/subscribe.ts` and `apps/madbridge/src/commands/export-evidence.ts`. Composition also imports `packages/adapter-madv-surface/src`. The M3 files below reference package sources by relative path.

- `apps/madbridge/src/tui/live/line-buffer.ts` — `packages/adapter-claude-code/src/live`, `packages/adapter-madv-surface/src/index`.
- `test/phase3b/dispatch-observation.ts` — `packages/adapter-claude-code/src/live`, `packages/adapter-madv-surface/src/index`, `packages/broker/src/pty-host-supervisor`.
- `test/phase3b/dispatch.test.ts` — `packages/broker/src/pty-host-supervisor`.
- `test/phase3b/line-input.test.tsx` — `packages/broker/src/client`.
- `test/phase3b/malformed-observation.ts` — `packages/adapter-madv-surface/src/live.ts`, `packages/broker/src/pty-host-protocol`, `packages/broker/src/pty-host-supervisor`, `packages/supervisor/src/index`.
- `test/phase3b/pacing-settlement.test.ts` — `packages/supervisor/src/index`, `packages/supervisor/src/snapshot-timer`.
- `test/phase3b/producer.test.ts` — `packages/broker/src/in-process-client`.
- `test/phase3b/transport.ts` — `packages/supervisor/src/index`.
- `test/phase3b/unbridged.ts` — `packages/supervisor/src/build`.

- test/phase3b/m4-finding-helpers.ts imports ../../packages/broker/src/pty-host-supervisor.
- test/phase3b/m4-runtime.ts imports ../../packages/supervisor/src/index.

### Offline execution and delivery

All sessions used controlled stand-ins, synthetic input, recorded facts or a test client. No live call, production start or real surface ran. No real key was used. The builder read none of the Founder’s configuration folders and did not list processes. No process was signalled by the builder or the test code except a test-owned child. The production code under test performed its own probe termination, host escalation, rollback and close. Each temporary capability record remained in a test or evidence run’s disposable storage root. No approval source was added. Only frozen-install package downloads were permitted to leave the host.

Founder delivery under B12 remains pending, including inspection of the session record, branch, commits and paths, the declined breaks, draft publication, certification on the two hosts and transfer of the resulting record. B26 review follows delivery; all live runs remain outside M4.

## Command receipts through the full run

Each number occurs once apart from the reserved and unused 076. The closing write, its later commit, the gates and delivery-file checks occur after this register and are accounted for by the final report. All hashes identify the original complete logs.

001-governed-version.log | /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version | 15:27  3 users, load averages: 1.42 2.00 1.97 | exit status 0 | time in uptime | f7477ad4d3950b0da92b8ffab7ef76b07b1e82b464d2a4d35b9e3591cef082c9
002-pwd.log | pwd | 15:27  3 users, load averages: 1.38 1.99 1.96 | exit status 0 | time in uptime | cfebfbfd86f4f91513634ac3323d27f2c91b8e0fa4996a545926638aab48487c
003-branch.log | git -C tui branch --show-current | 15:27  3 users, load averages: 1.38 1.99 1.96 | exit status 0 | time in uptime | d4279355bdf8ff596658fd203a2d0e0972e7c303452e1eefe0878e2f7eb083f4
004-head.log | git -C tui rev-parse HEAD | 15:27  3 users, load averages: 1.38 1.99 1.96 | exit status 0 | time in uptime | 0bb6114e6a56500f22d7e21f400e224e17dc52c0c962070e9ee25a63c832835c
005-git-name.log | git -C tui config user.name | 15:27  3 users, load averages: 1.38 1.99 1.96 | exit status 0 | time in uptime | e57f4a2dcf12c477d21458b11cb6513e32a15d8339a2510047bc16b4daa224cd
006-git-email.log | git -C tui config user.email | 15:27  3 users, load averages: 1.38 1.99 1.96 | exit status 0 | time in uptime | f05bedf42f4ebe582fdcfde019955aba1c211d2345a48026850808d812a83cd3
007-runtime.log | runtime check: command -v bun, command -v bunx, shasum -a 256, bun --version, bun -e revision | 15:30  up 8 days,  6:57, 3 users, load averages: 1.55 1.85 1.91 | exit status 0 | Sun Nov 29 20:30:11 UTC 2026, Sun Nov 29 20:30:11 UTC 2026 | 12a4e1187b5e4138ce51698eb669d247fae80b6afe5bfcdfc59ba09f06ee97ca
008-origin-main.log | git -C tui rev-parse origin/main origin/main^1 origin/main^2 | 15:30  3 users, load averages: 1.94 1.92 1.93 | exit status 0 | time in uptime | 1e2ccf64b3299d86873352a6c489b41282d0891a208848c38f7ab16e1e3501bf
009-base-paths.log | git -C tui diff --name-only afa547eba09f7bef7186a4c1b50eb31051520504 origin/main | 15:30  3 users, load averages: 1.94 1.92 1.93 | exit status 0 | time in uptime | e786eec6e112b4ba8e682f991b10c34dcf23ed9868db3a7f2fcb3ca3ae8cb391
010-status.log | git -C tui status --porcelain --untracked-files=all | 15:30  3 users, load averages: 1.94 1.92 1.93 | exit status 0 | time in uptime | 24424c0657b3c1e558165b2dce97d557c5e317c51385531d9e2318586053f2bc
011-stash.log | git -C tui stash list | 15:30  3 users, load averages: 1.94 1.92 1.93 | exit status 0 | time in uptime | d832f087880f68c57d8222fbc4c56da05bcda30d66357c25e9c3cf70c330719f
012-remotes.log | git -C tui branch -r | 15:30  3 users, load averages: 1.94 1.92 1.93 | exit status 0 | time in uptime | 4405b222b1250dfa2076afcc71df9d82e68ecdcd56c5e8130ab4e6249340a97a
013-inventory.log | ls -A tui/apps/madbridge/src/tui/live tui/apps/madbridge/src/tui/panes tui/scripts/phase3b tui/testdata/tui-chaos/goldens  rg --files --hidden --no-ignore tui/test/phase3b | rg -v '\.test\.tsx?$' | sort  [[ ! -e tui/docs/verification/phase-3b-m4-build-log.md && ! -e tui/docs/verification/phase-3b-m4-evidence.md ]] && ls -A logs pr evidence prompt | 15:30  3 users, load averages: 1.94 1.92 1.93 | exit status 0 | time in uptime | 7cb8d0ead94e1d5005f6a2737d94314a2b09d6939406b0949cd27de7b73e23e2
014-prompt.log | (cd prompt && shasum -a 256 -c SHA256.txt && cat SHA256.txt) | 15:30  3 users, load averages: 1.94 1.92 1.93 | exit status 0 | time in uptime | 60fe0f6eac84c9af9799d26cc69d628319407f8d75044932f2a10d7616d12121
015-platform.log | uname -sm | 15:30  3 users, load averages: 1.94 1.92 1.93 | exit status 0 | time in uptime | 1d38c94f0169a1a4eb8c575159618ee2487d87444192a5dc77b9d8105e7fe3cb
016-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261129-01-m3-records-and-m4.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | d99f06a07e3ff13597177a24d9aa9301a3a714e09f8237cc344ae13450cb98be
017-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261127-01-m2-records-and-m3.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 08a2b2ef6f34a4012ed84618e61e42fd6d0ff241154b33809bcf85b3d4e01258
018-authority.log | git -C tui show HEAD:docs/verification/phase-3b-m3-build-log.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | Fri Nov 27 18:53:38 UTC 2026, Fri Nov 27 18:55:45 UTC 2026, Fri Nov 27 20:08:38 UTC 2026 | ee27d931b05a557d19cd81fcc9cbca44cfeb675d604f57b259b7e770115c7e3a
019-authority.log | git -C tui show HEAD:docs/verification/phase-3b-m3-evidence.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 14e63b223a991fad41dfcdac8635f260c31bbc00335d6aa79ee9042885bdba69
020-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261125-01-m1-records-and-m2.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 951b67a0f9f5dfb680b7c2fff02ba646ad4fd528dbe99ae994386962333ccbc8
021-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 0e90594054552b0382418e229c671f9c799c1b46cae2aa1ffa35c53792eed619
022-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 18b229de79ae18156dd95ecae6576a932d3706d7bb86bfe1174b30d35bd76dee
023-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261123-01-addendum-2-pty-echo.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | f3291006ace5c389ec4d72ec77f26e648bfb51c9fdae7aa2edd95e7179095210
024-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | d3ffa03751a634b84672d24ecaac970c00d4e87c5b7594d31f0f75df76b36e5b
025-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | aba5363d77745681a49ec35ae1f437a9c74b57cc4fe8b3e8480b424f6aabef7c
026-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-04-addendum-1-corrections.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 45d8f948eb4ff41e933d0686837e8837c2473216997330f60a69de8b527f203a
027-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-01-phase-3b-approval.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 7fb4193317a1c53e45d1a20d80c37eeeacb0999c6bcd4892ca6b38b2f70f9b3c
028-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261102-01-phase-3a-carried-items.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | ed10aa347b470fc094d66a201c4b5bef0d4bde7072af6a25520610039f2e0b45
029-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261022-01-tasks-24-25-execution-authorization.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | f1c422baec2427ae0a2d18f29def84b5becd9a95c3fe2b3a6d0ad65873d81503
030-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261024-01-separation-pin-rule.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 3496bac58abcb5232a4072b917ff1c5d729235946da82e989c29beb2c0e1d179
031-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261112-02-model-record.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 65eb9d9237314ddc0537a1cbe8e682761535dbc0ab0112e780e853a92afc5a80
032-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 185cdf496eb501096fbbba9fbee41b526a9cfb2fd3a58c699e82bdb804fa246e
033-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | e5e4631449029e1ffb368313aa77f603717982dcbb2fd68dc3d7df079a39faca
034-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-3-image-tool.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | d638110515e81a0299aaf4e555296e873881513d656d727e003a11c436e2dd41
035-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 04da455e951915eec36c32506bfd0fe91b28d533922814f3597f8f6aac7ec044
036-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-5-own-work.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 6ce33da61a4894eb398658ba64f733c923cc8daea8c6511784359dc28edc05b8
037-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | a3de6db4ad41cb797d251100964c5641e23fad4d7019470af84e782cb86eea5a
038-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 491198810645d6b4488903eb4620a325a85632269302d0954bb216e66904bb2b
039-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-11-governed-build.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 309dbce7c95ca29b5610c580454eb6fa88eae7e0c0d113091b2874db8265ec2a
040-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | e47ea3b56dc8421cd4527a1a94cbfda0c439d94a5b07c38d580684ca6dce13ef
041-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261108-03-phase-3b-h1.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 6c37464b3de60bb74e464e3d4fe04b1e24105110112eac95c54945a9282510bb
042-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261113-01-h2-records-and-merge.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 80021b0c1a1098e478e5ab38c759b2ae2c86314318fcd67a35056637d804240d
043-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261102-02-hardening-builds.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | f1ff8fbd51a5ab6635a4d5ac50a92912477d1b0db11d006003382d6f30e9b0cc
044-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 58535a68ef9aed445085ec2e08c9c99895e9afebaba596d943e57e1107417c5d
045-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261023-01-standing-build-rules.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 7bdf3feffa84cad2404b62db3be3e4dfa90bc3072325a87944c46f2f32c818e9
046-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261013-03-tests-4-6-ruling.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 08297d56188fba3dada881f5e93ef23ff01ba7bb481b815c52401ed0cd61a482
047-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261104-02-hardening-f-and-task58.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | e92456f497608f328a77a9f76966d99d83aecff96461b33fd6af6fca379c99f2
048-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261114-01-madv-surface-release.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 9228c27828913b2f4c14e1d5ab11a1f18b4ea10ec8fc1c4071ade3a97ab9b880
049-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261115-02-phase-3b-m0.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | bccc8997e9bbb73db9ea2d93d5c7f7e6eb80d857d2a2b00324430bf63a2f2705
050-authority.log | git -C tui show HEAD:docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | c0a3cfc90303e706ae0f19db1e3396b36d3b818f905f1f59caa41dbb1e63136a
051-authority.log | git -C tui show HEAD:docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 53d974bdb8ece8e8e0347447041938add2a1ad4edf924c83b0db226a14557c48
052-authority.log | git -C tui show HEAD:docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 045cebb755c1bff258b1843f5bf961f113270bb89a662c22e08e495d28c91463
053-authority.log | git -C tui show HEAD:docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | c42f6b5a55c3eb1f333be9cb26b18b73ddfa746a91b5d44694a1265180d3f457
054-authority.log | git -C tui show HEAD:AGENTS.md | 15:30  3 users, load averages: 1.88 1.90 1.92 | exit status 0 | time in uptime | 7739439fb7dc3b2549aa0daff1463df382eb80b0090cc135bd28a9761e045d39
055-record-ruling.log | git -C tui show HEAD:docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md | 15:31  3 users, load averages: 1.81 1.89 1.91 | exit status 0 | time in uptime | 160586c46810bb81e6560a936a9caa7e14bd4530b836d321b147e5fcaa395b12
056-commission-clauses.log | rg -n quoted commission clauses logs/016-authority.log | 15:31  3 users, load averages: 1.74 1.87 1.91 | exit status 0 | time in uptime | 5b659ca9275b088f0cf22cd724b954e7e2f2602823f5f81946a55222c303a8ee
057-authority-check.log | Hash the 39 authority blobs at HEAD and read the status and signature of each decision | 15:31  3 users, load averages: 1.85 1.88 1.91 | exit status 0 | time in uptime | 71095c7d19cdbacab72618d6321d9fc04bc1278a0f087c0ed16b2c889a12492a
058-code-citations.log | Quote the cited code and tests with file and line at HEAD | 15:31  3 users, load averages: 2.43 2.03 1.96 | exit status 0 | time in uptime | 97694a72411a321a3b8b462eda9d8501922c11e814b0ca4249b7746f188c2112
059-live-importers.log | git -C tui grep -nE "(from[[:space:]]+|import[[:space:]]*\\(?)[\"']([^\"']*(/tui/live/|\\./live/)|\\./(composition|line-buffer|managed-settings|projection|retention|settings-sources|subscribe)[\"'])" HEAD -- '*.ts' '*.tsx' | 15:32  3 users, load averages: 2.24 2.01 1.96 | exit status 0 | time in uptime | c2c4c716ffdd55294261e5deb1b2e9785831b268f0c9d0b1f2b07575ed18b1c7
060-live-calls.log | git -C tui grep -nE '(composeLiveSession|subscribeToClient)[[:space:]]*\(' HEAD -- '*.ts' '*.tsx' | 15:32  3 users, load averages: 2.24 2.01 1.96 | exit status 0 | time in uptime | 2972c1c669e829f7c4beb18a1fb99bb9ac60f73a70a90034f7aeadee3d63979b
061-supervisor-importers.log | git -C tui grep -nE "(from[[:space:]]+|import[[:space:]]*\\(?)[\"']([^\"']*supervisor/src(/index)?|@madventures/supervisor)[\"']" HEAD -- '*.ts' '*.tsx' | 15:32  3 users, load averages: 2.24 2.01 1.96 | exit status 0 | time in uptime | 692db7fc05c52a76737033299e3aafe166bace0675210ea245b2dd83c4eb96d6
062-test-seams.log | git -C tui grep -nE '(unsafeTestOnly[A-Za-z0-9_]*|[[:alnum:]_]+ForTest)' HEAD -- packages/broker/src/in-process-client.ts packages/broker/src/pty-host-supervisor.ts for sym in $(git -C tui grep -ohE 'export (async )?function (unsafeTestOnly[A-Za-z0-9_]*|[[:alnum:]_]+ForTest)' HEAD -- packages/broker/src/in-process-client.ts packages/broker/src/pty-host-supervisor.ts | awk '{ print $NF }'); do   git -C tui grep -n -w "$sym" HEAD -- '*.ts' '*.tsx' done git -C tui grep -nE "(from[[:space:]]+|import[[:space:]]*\\(?)[\"'][^\"']*(in-process-client|pty-host-supervisor)[\"']" HEAD -- '*.ts' '*.tsx' | 15:32  3 users, load averages: 2.24 2.01 1.96 | exit status 0 | time in uptime | 8b983635bc43ab550a45024b5956eb862c8d04561152f3586a846c02fce66cf6
063-digest-pins.log | for file in apps/madbridge/test/pty-focus.test.tsx packages/protocol/src/adapter-registry.ts packages/protocol/src/lifecycle-events.ts packages/supervisor/src/build.ts bun.lock; do   git -C tui show "HEAD:$file" | shasum -a 256 | awk -v p="$file" '{print $1, p}' done shasum -a 256 tui/bun.lock | 15:32  3 users, load averages: 2.24 2.01 1.96 | exit status 0 | time in uptime | ae4c9d90da568826d6224d4a7c389955b4b802d0b361454cf3a38871a1345dd5
064-signatures.log | for log in logs/0{16..17}-authority.log logs/0{20..50}-authority.log; do    head -1 "$log"    rg -i 'status.{0,10}issued|/s/|^signed|^— Michael Daley|^\*\*Michael Daley|^Michael Daley|actor-id.{0,10}founder' "$log" | tail -6 done for hash in $(awk '/^[0-9a-f]+ / && length($1)==64 {print $1}' logs/057-authority-check.log); do rg -q --fixed-strings "$hash" prompt/builder-prompt-m4-codex-macbook.md || exit 1; done | 15:32  3 users, load averages: 2.24 2.01 1.96 | exit status 0 | time in uptime | 6d2d6c02c0326adf1744beaf5bc0844be4942e8771cd398ae67a495b87249889
065-adapter-outcomes.log | git -C tui show HEAD:packages/adapter-madv-surface/src/index.ts | nl -ba | sed -n '83,200p' git -C tui show HEAD:packages/adapter-madv-surface/src/live.ts | nl -ba git -C tui show HEAD:packages/adapter-claude-code/src/live.ts | nl -ba | sed -n '70,194p' git -C tui grep -nE 'onFailure|onIdentity|identity_mismatch' HEAD -- packages/supervisor/src/build.ts | 15:32  3 users, load averages: 2.24 2.01 1.96 | exit status 0 | time in uptime | 035a84cc7cab088560c94f612b1512327e99919c1f7c823b64783d05f6ba0aaf
066-composition-and-fixtures.log | Inspect composition, observation and disposable fixture paths at HEAD | 15:32  3 users, load averages: 2.27 2.02 1.96 | exit status 0 | time in uptime | e148783dcc99879d7eb8c7fad7f47192c01d518df462f2cd92f55382c30598f1
067-surface-and-export.log | git -C tui show HEAD:apps/madbridge/src/commands/export-evidence.ts git -C tui show HEAD:packages/supervisor/src/environment.ts | sed -n '80,142p' git -C tui show HEAD:apps/madbridge/src/tui/App.tsx | sed -n '1,342p' git -C tui show HEAD:apps/madbridge/src/tui/panes/GovernancePane.tsx git -C tui show HEAD:test/phase3b/input-view.tsx git -C tui show HEAD:test/phase3b/snapshot-input.ts git -C tui show HEAD:test/phase3b/usable-input.tsx git -C tui show HEAD:test/phase3b/pane-client.ts | 15:32  3 users, load averages: 2.37 2.06 1.97 | exit status 0 | time in uptime | 9daa69a2908363e138d727c58a3f8ee089133d8009c5f29566982f9faa75f2c2
068-event-projection.log | git -C tui show HEAD:apps/madbridge/src/tui/components/EventLog.tsx git -C tui show HEAD:apps/madbridge/src/tui/live/projection.ts git -C tui show HEAD:apps/madbridge/src/tui/live/subscribe.ts git -C tui show HEAD:packages/broker/src/snapshot.ts | nl -ba | sed -n '155,325p' git -C tui show HEAD:packages/broker/src/runtime-broker.ts | nl -ba | sed -n '305,380p' git -C tui show HEAD:apps/madbridge/src/cli.ts | sed -n '1,115p' git -C tui grep -nE 'main\.tsx|tui/App|tui/main' HEAD -- apps/madbridge/src/commands git -C tui show HEAD:packages/broker/src/in-process-client.ts | nl -ba | sed -n '287,404p' git -C tui show HEAD:test/phase3b/transport-stand-in.ts git -C tui show HEAD:test/phase3b/m2-offline.ts | 15:32  3 users, load averages: 2.75 2.15 2.01 | exit status 0 | time in uptime | bfd052bf09c97cdbdfe9b39c2662a131ac9ba5ba96ef37bf14029f04cd34262b
069-baseline-install.log | cd tui && bun install --frozen-lockfile | 15:41  up 8 days,  7:08, 3 users, load averages: 1.28 1.67 1.83 | exit status 0 | Sun Nov 29 20:41:00 UTC 2026, Sun Nov 29 20:41:00 UTC 2026 | 8a746c61597dcb0c4cbea509b87d17316a0cceb85f26d7a666efc2f4de8d9a73
070-install-state.log | shasum -a 256 tui/bun.lock and git -C tui diff --summary and status --porcelain | 15:41  3 users, load averages: 1.39 1.68 1.83 | exit status 0 | time in uptime | 9f5656ac4cdf5205fb02ae34a79cd1831dbbaf15d8aa69d23a624295686e7bff
071-install-restore.log | cd tui && git checkout -- packages/founder-act/src/main.ts && git status --porcelain --untracked-files=all | 15:41  3 users, load averages: 1.60 1.72 1.85 | exit status 0 | time in uptime | de3ac4cefacd541251ecee65fbad458bb7e99d1f22944c14fea59b0086b16a82
072-baseline-types.log | cd tui && bunx tsc --noEmit | 15:41  up 8 days,  7:08, 3 users, load averages: 1.47 1.69 1.84 | exit status 0 | Sun Nov 29 20:41:23 UTC 2026, Sun Nov 29 20:41:27 UTC 2026 | 8f0cd4e233bf834711a43affbadfee317a115edaf8f4fed1c89e22eaab9f0876
073-suite-runtime.log | command -v bun, command -v bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 15:43  up 8 days,  7:11, 3 users, load averages: 2.36 2.24 2.06 | exit status 0 | Sun Nov 29 20:43:46 UTC 2026, Sun Nov 29 20:43:46 UTC 2026 | fb1ae9611aed11ad71c115d5efaac6e97a71ef5ed6456b10fc6b77ee6fbd10e8
074-baseline-wait.log | uptime every 30 seconds for up to 20 minutes until one-minute load is below 2.0 | 15:44  up 8 days,  7:11, 3 users, load averages: 2.70 2.32 2.09 | exit status 0 | time in uptime | 01e1f2ab5201bcb0186862852450c3e48f596ad29033f456afc0cc47194e3e89
075-baseline-suite.log | cd tui && bun test | 15:46  up 8 days,  7:13, 3 users, load averages: 1.89 2.28 2.11 | exit status 0 | Sun Nov 29 20:46:04 UTC 2026, Sun Nov 29 20:50:45 UTC 2026 | adb0d3fd847897434b6a61d22d8d304c5b43fb03acc468707069966b60fc8f39 | preceding wait 074-baseline-wait.log
077-integration-details.log | git -C tui show HEAD:apps/madbridge/src/tui/keyboard-router.ts | nl -ba | sed -n '128,273p' git -C tui show HEAD:apps/madbridge/src/tui/App.tsx | nl -ba | sed -n '139,236p;341,500p' git -C tui show HEAD:apps/madbridge/src/tui/main.tsx git -C tui show HEAD:apps/madbridge/src/fixture/harness.ts git -C tui show HEAD:test/phase3b/m3-separation.test.ts git -C tui show HEAD:test/phase3b/end-stand-in.ts git -C tui show HEAD:packages/broker/src/command-legality.ts | nl -ba | sed -n '35,250p' | 15:44  3 users, load averages: 2.25 2.24 2.06 | exit status 0 | time in uptime | b6907bbdaba094cc74b331f055416ae264ad4cafc887d82e68f133dba057798a
078-admission-and-fixture.log | Read eligibility, launch, snapshot, and UI failure paths for task detail | 15:44  3 users, load averages: 3.67 2.53 2.17 | exit status 0 | time in uptime | 85e3008bd739e23d1574a70f37bb3dc86af8ac4498b44062b1bef73a10691870
079-base-coverage.log | git -C tui grep -n -E 'approval_resolve|approval_not_pending' HEAD -- '*.test.ts' '*.test.tsx' git -C tui show HEAD:packages/protocol/src/pair-constraints.ts | nl -ba | sed -n '193,247p' git -C tui show HEAD:packages/protocol/src/active-surface-cardinality.ts 2>/dev/null || git -C tui grep -n 'function assertActiveSurfaceCardinality' HEAD -- packages/protocol/src git -C tui show HEAD:packages/supervisor/src/preflight.ts | nl -ba | sed -n '64,110p' git -C tui show HEAD:packages/broker/src/client.ts | sed -n '76,92p' git -C tui show HEAD:test/phase3b/offline.ts | head -24 git -C tui show HEAD:apps/madbridge/src/tui/main.tsx | head -110 | 15:44  3 users, load averages: 3.33 2.50 2.16 | exit status 0 | time in uptime | 4320add984ba282216df810f711d6014a44367edfd1c17c676624763095aa0ad
080-base-contracts.log | Inspect separation assertions and relevant base test contracts | 15:44  3 users, load averages: 3.94 2.65 2.22 | exit status 0 | time in uptime | 440b161d9d70833a4c7cf689c5791d7c1c0623049a49ba759db06e5ee5717514
081-work-dir.log | mktemp -d /private/tmp/m4-work.XXXXXXXX | 15:45  3 users, load averages: 2.63 2.46 2.16 | exit status 0 | time in uptime | 37077289a2cf0b790b3688089297de1be1d08ff9fcd919133a22e23ab3d02ef3
082-observation-details.log | git -C tui show HEAD:apps/madbridge/src/tui/components/StatusBar.tsx | nl -ba | sed -n '31,172p;240,300p' git -C tui show HEAD:packages/supervisor/src/runtime-terminator.ts 2>/dev/null || git -C tui grep -n 'terminateGovernedProcesses' HEAD -- packages/supervisor/src/build.ts git -C tui show HEAD:packages/adapter-madv-surface/src/detectors.ts git -C tui show HEAD:packages/adapter-claude-code/src/detectors.ts git -C tui show HEAD:test/phase3b/dispatch-observation.ts git -C tui show HEAD:test/phase3b/stand-in.ts git -C tui show HEAD:apps/madbridge/src/fixture/harness.ts | nl -ba | sed -n '40,115p' | 15:45  3 users, load averages: 2.42 2.42 2.15 | exit status 0 | time in uptime | f948ef94001b4375fb093405c5c8973bd20e5d0d161a3a58639c513a36a0f614
083-control-observations.log | Inspect command IDs, auth detectors and evidence export arguments at HEAD | 15:46  3 users, load averages: 1.89 2.28 2.11 | exit status 0 | time in uptime | f62098564731778fa29159b8fd6614ce8f23cf726d033507c87662c7f89bd168
084-task-detail-draft.log | Write the opening task detail in the disposable work directory | 15:47  3 users, load averages: 2.45 2.37 2.15 | exit status 0 | time in uptime | 7bfcbd22f110740d8bf588b6df8d0937be62f9f3af40287314243699fb9830fd
085-test-detail-draft.log | Append planned test names, break targets, and requirement mapping to the disposable task detail | 15:47  3 users, load averages: 1.92 2.22 2.11 | exit status 0 | time in uptime | 315c2f82d8007d6e2005dc730d10baae7078eaa8126df4ed168295f7ca58a751
086-record-helpers.log | Write non-Bun logging and report formatting helpers in the disposable directory | 15:48  3 users, load averages: 2.94 2.44 2.19 | exit status 0 | time in uptime | e4d504b967f90ba38f485b21c3855f85714ff6f9593783c0a315ab538383800f
087-focus-effects.log | Read focus-driven resize effects and live session storage boundaries | 15:49  3 users, load averages: 2.34 2.31 2.16 | exit status 1 | time in uptime | 7adb1394e93f9d4885d435e5e80eaea5f962db32702a49888a27706fe5206a41
088-focus-effects-source.log | Read both pane implementations, layout mounts and real resize dispatch | 15:49  3 users, load averages: 2.45 2.33 2.17 | exit status 1 | time in uptime | 46ad98c544bdcab8194b95c30336ae82543369946496dc64527f0f06f00bb907
089-receipt.log | Verify prompt inventory, immutable receipt, and opening and closing instructions | 15:50  3 users, load averages: 2.29 2.31 2.16 | exit status 0 | time in uptime | e24a757182e2cd8402c01979bbe04afa7213dfd32d81c0f6d165d95d41110606
090-prompt-structure.log | Inspect the archived prompt structure by line number and byte count | 15:50  3 users, load averages: 2.43 2.33 2.17 | exit status 0 | time in uptime | 24695bdb6f3e0160ea8aa463c02ec317f5da5c431599c0555d5993e1c13f7794
091-prompt-clauses.log | Read archived R1, runtime wording and approval terms for the task detail | 15:50  3 users, load averages: 2.63 2.38 2.19 | exit status 0 | time in uptime | c9ea977cf4abfe4d2d5e2afcd23a9e2b14af2d4cc4c86748a8d524c03b95a3b7
092-opening-message.log | Write first commit message to the disposable directory | 15:50  3 users, load averages: 2.66 2.39 2.19 | exit status 0 | time in uptime | 338340f1fb3d1782bc175f6cb2629322b4a1429ae1d77cdf0b749dff8b7ed319
093-opening-message-check.log | Check all line lengths and attribution lines of open.txt | 15:50  3 users, load averages: 2.71 2.41 2.20 | exit status 0 | time in uptime | 941bd2551463dd8bb379dc03bea4e7faa1a0be3b497b91fe7e23aa5b92dc47d9
094-base-list.log | List file, result and full test name from 075-baseline-suite.log without timings | 15:51  3 users, load averages: 2.76 2.43 2.22 | exit status 0 | time in uptime | 5a50c7506b8e4bf7d10b7490d25dc719382f0b0ecb70f3cb92e57db655ddf48f
095-halt-state.log | Record the halt state, baseline summaries, command times, and SHA-256 receipts | 15:51  3 users, load averages: 2.49 2.41 2.21 | exit status 0 | Sun Nov 29 20:50:45 UTC 2026 | beb5b5a8fca07bbf8bc8f3162887c7a48d678e028cec2b483fad2e34ff025bd4
096-halt-report.log | Write the plain-text M4 halt report from completed logs and the binding base | 15:52  3 users, load averages: 2.89 2.58 2.29 | exit status 0 | time in uptime | 3b87ed549a901175f668882fc909d06672a0dd016abb2a9cfb640f412582f323
097-halt-receipt.log | Verify the halt report format, SHA-256, and clean branch state | 15:52  3 users, load averages: 3.13 2.64 2.32 | exit status 0 | time in uptime | ae9c588ae56203237324b41b9068ce20cf308284155f412bacd3ca0500c48686
098-report-correction.log | Append the receipt-pipeline correction and verify the saved report | 15:52  3 users, load averages: 2.81 2.59 2.30 | exit status 0 | time in uptime | 4355ac495505d9cef357a9d6696a8f8fa13eb8ff597d6d1c56648e1799bc07be
099-prompt-check.log | (cd prompt && shasum -a 256 -c SHA256.txt) | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | 0336710d002797fd8580c4af13d26056cd702b07a3b6d6d074f0f1db22394a4e
100-prompt-inventory.log | ls -A prompt | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | 6086b89576c5d2e9bee88b5cc58492a0d46a81dee1bab8e040ed84c3253834c9
101-governed-version.log | /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | 83b2d9c58ce991aea4dabec16fb77a1636ca6c1c72215f44f81a5c8a7e61582d
102-head.log | git -C tui rev-parse HEAD | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | a5f42e654640199e65f989379403b3984a4b7933570494bc4d39ea307ababdd7
103-branch.log | git -C tui branch --show-current | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | 18d983629e54dd4cdd4f7d84324215acf2c171eb240b2f0ce1433c863b4f67ef
104-tree.log | git -C tui status --porcelain --untracked-files=all | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | 9acd4f88bde012d6778687ef05340ad75edd88eedf136294ddd4b95c0c7b8349
105-stash.log | git -C tui stash list | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | e36c133ef6e6915c5b7e02869306058179cf890a3b4b24441bee8e974f9d9e09
106-pr-inventory.log | ls -A pr | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | 610e2ac41718424f46937a531b705318c459ca8c69356988857689409befeeec
107-halt-hash.log | shasum -a 256 pr/m4-halt-1-report.md | 16:29  3 users, load averages: 1.46 2.09 2.19 | exit status 0 | time in uptime | 46ab67ef53dfdf21af96157322b864f24337b6fc46e1134aa92f4c34cf8b3ba8
108-log-inventory.log | Verify numbered inventory 001 through 098 except 076 and the current resume-check logs, and hash log 098 | 16:29  3 users, load averages: 1.42 2.07 2.19 | exit status 0 | time in uptime | 5c3db6ee6cdfdbd67dabfe5be6dd7795cfdc1c293e604a2042b73a483ab64a4f
109-evidence-inventory.log | ls -A evidence and verify an empty directory | 16:29  3 users, load averages: 1.39 2.06 2.18 | exit status 0 | time in uptime | 4576eda183ff44dd2bce511290c20b394cc2c60535ae1e85609f06bf1d9441e9
110-resume-design.log | Read the signed resume receipt, planning material and current test interfaces | 16:30  3 users, load averages: 1.76 2.10 2.19 | exit status 0 | time in uptime | e1f651c576c4c65f68c282405381431f2ea708c3f39d2be0d7532062143c5410
111-open-log.log | Record the signed first resumption in the opening task detail and write the build log | 16:30  3 users, load averages: 1.82 2.10 2.19 | exit status 0 | time in uptime | 2796ce0aa2943abbf07034ac3e64be91a295d81651c9df620959ddd7b8efbeea
112-stage-opening.log | git -C tui add -- docs/verification/phase-3b-m4-build-log.md | 16:30  3 users, load averages: 1.85 2.09 2.18 | exit status 0 | time in uptime | ca511340d7db27912398fb0c8f2fb567a886ec3feb4c5ca4154d69673e7a305e
113-opening-check.log | git -C tui diff --cached --check | 16:30  3 users, load averages: 1.85 2.09 2.18 | exit status 0 | time in uptime | e8eca8db1c387dbd356f786b77d2404f82be1097759328f368dfc161bce553c5
114-commit-opening.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/open.txt | 16:30  3 users, load averages: 1.85 2.09 2.18 | exit status 0 | time in uptime | d10c3da77efc8a2426379d8e2216b9d0326c7c6d48a0672fe60dd879ae09b1a2
115-opening-head.log | git -C tui log -1 --format='%H %P %s' | 16:30  3 users, load averages: 1.85 2.09 2.18 | exit status 0 | time in uptime | bd9df8fbcbc8feb1867fa49390cc1f857b0292819dc0decae3df30f442f912d7
116-r1-surface.log | Implement R1 selection and confirmation in SessionControl, App and GovernancePane | 16:31  3 users, load averages: 2.11 2.14 2.20 | exit status 0 | time in uptime | dea12808c9ce5d83de47ac7450aa42267c3ae5c543d3abad0e8baabffef90b3c
117-r1-test-interface.log | Read test-render input names, App props and approved client snapshots | 16:31  3 users, load averages: 2.08 2.14 2.20 | exit status 0 | time in uptime | 98555538dea9d34058b62f99ac5d78d801b0226936d8bb8656f7210388bdd210
118-r1-tests.log | Write the R1 rendered control tests, byte callback and composed-client observations | 16:31  3 users, load averages: 1.60 2.01 2.15 | exit status 0 | time in uptime | 15601ea35b2ea74206e8aaa82517e87a1069fa1a227fb17ce8d421b9c8a45b8a
119-logging.log | Prepare sequential command logging and the two-window load wait | 16:32  3 users, load averages: 1.51 1.96 2.12 | exit status 0 | time in uptime | a3ccedaf29d4d41f20c80301952dca1f16c0cfd7576bd13df54e404b2807c867
120-r1-runtime.log | r1_runtime | 16:37  up 8 days,  8:04, 3 users, load averages: 1.95 1.87 2.01 | exit status 0 | Sun Nov 29 21:37:13 UTC 2026, Sun Nov 29 21:37:14 UTC 2026 | 3c09c2053746a2d0bef5186a6c379ef0a4d4211ece38f5ad477584f7832861fe
121-r1-wait.log | load_window | 16:37  up 8 days,  8:05, 3 users, load averages: 1.80 1.84 2.00 | exit status 0 | time in uptime | 182a190daff714f882bc24b928fa37117290790a0ab5602963bf1cce95bfe7a9
122-r1-test.log | r1_test | 16:37  up 8 days,  8:05, 3 users, load averages: 1.80 1.84 2.00 | exit status 1 | Sun Nov 29 21:37:24 UTC 2026, Sun Nov 29 21:37:26 UTC 2026 | a485fb71a10a471820f6ed86a3bd7944cc055ea31920bf83448d5e415a6478c9 | preceding wait 121-r1-wait.log
123-r1-failure-cause.log | read_keys | 16:37  3 users, load averages: 1.70 1.81 1.98 | exit status 0 | time in uptime | 09b09f7e20591ea72c743de45f153026bd4e14e7ccd3130ba889ae90bd9ebabb
124-r1-fix.log | fix_r1 | 16:37  3 users, load averages: 1.44 1.75 1.96 | exit status 0 | time in uptime | 9bf511ccae9f2bf42f935ad74440be390478b5ae1535d3e273cf5d238ec57d2d
125-r1-corrected-wait.log | load_window | 16:38  up 8 days,  8:05, 3 users, load averages: 1.24 1.67 1.93 | exit status 0 | time in uptime | 4f611dfabb5783aea13060ef3961a06d816b4960b9125d0a8fa7a509452ff974
126-r1-corrected-test.log | check_r1 | 16:38  up 8 days,  8:05, 3 users, load averages: 1.24 1.67 1.93 | exit status 0 | Sun Nov 29 21:38:15 UTC 2026, Sun Nov 29 21:38:17 UTC 2026 | 1bfb0b4e6ff43e846c67882892985c7cb68410befb13815c4a848823f489fe79 | preceding wait 125-r1-corrected-wait.log
127-r1-events.log | prep_r1_cases | 16:38  3 users, load averages: 1.17 1.61 1.89 | exit status 0 | time in uptime | e52fe154aef6888187147b83791e425459f84bbe89e26e63559e54b0111d3a00
128-r1-final-wait.log | load_window | 16:39  up 8 days,  8:06, 3 users, load averages: 1.46 1.65 1.90 | exit status 0 | time in uptime | 14c7d7d4eddeb2cae698a4df0151cdcfc485523053c1e02b0b549b0a7e0fdcd4
129-r1-final-test.log | r1_final | 16:39  up 8 days,  8:06, 3 users, load averages: 1.46 1.65 1.90 | exit status 0 | Sun Nov 29 21:39:24 UTC 2026, Sun Nov 29 21:39:26 UTC 2026 | c78a435cc07214a1781ab4edc20421b6060cceafca39b100bee3bbbe0b34de89 | preceding wait 128-r1-final-wait.log
130-r1-message.log | prepare_msg | 16:39  3 users, load averages: 1.35 1.61 1.87 | exit status 0 | time in uptime | b6712b3005fc695134ce0590e1ff8f643834c6cb810da491e1f3ed0f3997a358
131-r1-message-check.log | check_message /private/tmp/m4-work.805uSqGK/r1.txt | 16:39  3 users, load averages: 1.35 1.61 1.87 | exit status 0 | time in uptime | 00cdac4d5f150ab1e315d2b48d29e5fdf3e358f1a1752b85425586e4c7518819
132-r1-stage.log | git -C tui add -- apps/madbridge/src/tui/App.tsx apps/madbridge/src/tui/panes/GovernancePane.tsx apps/madbridge/src/tui/live/session-control.ts test/phase3b/m4-view.tsx test/phase3b/m4-controls.test.tsx | 16:39  3 users, load averages: 1.35 1.61 1.87 | exit status 0 | time in uptime | 241c1db4f8ed3f7b30e0b7f45741f36843c1ef9920b457dae937812549991e41
133-r1-diff-check.log | git -C tui diff --cached --check | 16:39  3 users, load averages: 1.35 1.61 1.87 | exit status 0 | time in uptime | f18c0becf3f11ed34e93ebf95d5395c4153ce30fde70b82800364faa6d92cb9b
134-r1-commit.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/r1.txt | 16:39  3 users, load averages: 1.80 1.70 1.90 | exit status 0 | time in uptime | a082666a95b98677bbaab80a61001a26683a992a68aa862b722c348f1fb24b82
135-r1-head.log | git -C tui log -1 '--format=%H %P %s' | 16:39  3 users, load averages: 1.80 1.70 1.90 | exit status 0 | time in uptime | 385fd24a3d022f057b651ce8dd56b14cb432b5a043757ad0b9211f09ab1f1c85
136-r1-assertions.log | nl -ba tui/test/phase3b/m4-controls.test.tsx | 16:39  3 users, load averages: 1.80 1.70 1.90 | exit status 0 | time in uptime | 64a6f40dd8880872cd0086b38bc8f4cc090eb0e3c8cdc01121d81b0b18408965
137-break-receipt-tools.log | write_observation_reader | 16:40  3 users, load averages: 1.57 1.65 1.88 | exit status 0 | time in uptime | 416a75fa5f610e9109a31178aa167a542e2c822525201e8da036c75741a2d305
138-break-edit-helper.log | write_edit_helper | 16:40  3 users, load averages: 1.56 1.65 1.88 | exit status 0 | time in uptime | c8be9d0e2fe1a2f56f682b38ac7894d8817b08b396c3125199eca957beb7f217
139-1a-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts 'this.show(verb.toUpperCase() + " — Enter to send, Esc to cancel");' 'void this.confirm(verb);' | 16:40  3 users, load averages: 1.58 1.65 1.87 | exit status 0 | time in uptime | 1dd73816afca86a037635e0db6fbd8184a6cb860bd5e9d7c8f6d90845454ab64
140-1a-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 16:40  3 users, load averages: 1.58 1.65 1.87 | exit status 0 | time in uptime | 042b134ef8ebcf1e2cf4d23329cb2855b821c57afaaf4d7638c7e7008136749c
141-1a-runtime.log | runtime_check | 16:48  up 8 days,  8:15, 3 users, load averages: 1.90 1.64 1.76 | exit status 0 | Sun Nov 29 21:48:05 UTC 2026, Sun Nov 29 21:48:05 UTC 2026 | 950146d039480ccfc02cad97c76acd52b1a1c0b59f41610fb8a5efae7a5d09c2
142-1a-wait.log | load_window | 16:48  up 8 days,  8:15, 3 users, load averages: 1.90 1.64 1.76 | exit status 0 | time in uptime | c25c351fdf7c14f9df0d3bbc5d277f8d050d613b90641dafa26cb7779b52d764
143-1a-test.log | run_test | 16:48  up 8 days,  8:15, 3 users, load averages: 1.90 1.64 1.76 | exit status 1 | Sun Nov 29 21:48:07 UTC 2026, Sun Nov 29 21:48:08 UTC 2026 | 2ef19d7b14479e8c6838efb6a5a684e5c94dca462a9c8d974cd4bf2f66cde74a | preceding wait 142-1a-wait.log
144-1a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1a test/phase3b/m4-controls.test.tsx '18=Governance selects, replaces, cancels and confirms one control' | 16:48  3 users, load averages: 1.90 1.64 1.76 | exit status 0 | time in uptime | 6c1dcb49716c4156c37a2e16bc37ce3b718a7fafeb9130fabf9790b8ce7a3e9a
145-1a-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 16:48  3 users, load averages: 1.90 1.64 1.76 | exit status 0 | time in uptime | 771745c6e3045a0c17baae54015ac703a4af2c217ff2d5a3e63fcbe9631fa10b
146-1b-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1a test/phase3b/m4-controls.test.tsx '18=Governance selects, replaces, cancels and confirms one control' | 16:48  3 users, load averages: 1.90 1.64 1.76 | exit status 0 | time in uptime | 6c1dcb49716c4156c37a2e16bc37ce3b718a7fafeb9130fabf9790b8ce7a3e9a
147-1b-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts 'if (this.selected !== null) void this.confirm(this.selected);' 'void this.confirm(this.selected ?? "pause");' | 16:48  3 users, load averages: 1.90 1.64 1.76 | exit status 0 | time in uptime | 3306e690c041c7486c6401a35d539e92ac696a2d9195b3b90bb0f5b7468cf370
148-1b-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 16:48  3 users, load averages: 1.90 1.64 1.76 | exit status 0 | time in uptime | acf98f43e39ed0c9d7c747a5527a1dfa4bb62c68f3c844a92ad1b830730cd790
149-1b-runtime.log | runtime_check | 16:48  up 8 days,  8:15, 3 users, load averages: 1.99 1.66 1.76 | exit status 0 | Sun Nov 29 21:48:10 UTC 2026, Sun Nov 29 21:48:11 UTC 2026 | 67cbc7264430f33f1a9ae5825e01f61f94942df7e19c2281e2667222cf77a4ec
150-1b-wait.log | load_window | 16:48  up 8 days,  8:15, 3 users, load averages: 1.99 1.66 1.76 | exit status 0 | time in uptime | 58d705af24eb65cd74ad2508afed01b5d44ecb5d9da54ecd321db4e9b0a51f5c
151-1b-test.log | run_test | 16:48  up 8 days,  8:15, 3 users, load averages: 1.99 1.66 1.76 | exit status 1 | Sun Nov 29 21:48:12 UTC 2026, Sun Nov 29 21:48:14 UTC 2026 | e586d542753fd4c929a9ed715bf956dc1ec3a6b6d06d2477b5aa6af8958b1349 | preceding wait 150-1b-wait.log
152-1b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1b test/phase3b/m4-controls.test.tsx '15=Governance selects, replaces, cancels and confirms one control' | 16:48  3 users, load averages: 1.99 1.66 1.76 | exit status 0 | time in uptime | 49aff271a7833ebb90e92c3944148976eba147bb998a3b3c22eee0ac252e9780
153-1b-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 16:48  3 users, load averages: 1.99 1.66 1.76 | exit status 0 | time in uptime | f041eb5f337163d980f91d42cda8b3f856cc84102ab3f0564ba46972dc22dd3a
154-1c-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1b test/phase3b/m4-controls.test.tsx '15=Governance selects, replaces, cancels and confirms one control' | 16:48  3 users, load averages: 1.99 1.66 1.76 | exit status 0 | time in uptime | 49aff271a7833ebb90e92c3944148976eba147bb998a3b3c22eee0ac252e9780
155-1c-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts '      this.cancel();' '      return;' | 16:48  3 users, load averages: 1.99 1.66 1.76 | exit status 0 | time in uptime | 60b6d882d3b72640d3cdf5c0b3479c498c700aee64f02247363303e93eaf254d
156-1c-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 16:48  3 users, load averages: 1.99 1.66 1.76 | exit status 0 | time in uptime | a6fb9b2976c1d61df508b40a371b6e41cc09004e7dc65d4d905e43b69d4dc7f6
157-1c-runtime.log | runtime_check | 16:48  up 8 days,  8:15, 3 users, load averages: 2.07 1.69 1.77 | exit status 0 | Sun Nov 29 21:48:16 UTC 2026, Sun Nov 29 21:48:16 UTC 2026 | f0a582fecd42260ed5bfae2fdac4a466bef02b097f48cbf898b35410925eabc0
158-1c-wait.log | load_window | 16:48  up 8 days,  8:15, 3 users, load averages: 2.07 1.69 1.77 | exit status 0 | time in uptime | 65fe375f903f13f018af9a8b3d2afb80ad5f3eb1054ef9e51be410f976eef0ea
159-1c-test.log | run_test | 16:49  up 8 days,  8:16, 3 users, load averages: 1.43 1.59 1.73 | exit status 1 | Sun Nov 29 21:49:17 UTC 2026, Sun Nov 29 21:49:19 UTC 2026 | 54e975fbcc6fe6c5fc171ff8d44ec423b7137a9fc6182541e2e77d12299589b2 | preceding wait 158-1c-wait.log
160-1c-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1c test/phase3b/m4-controls.test.tsx '22=Governance selects, replaces, cancels and confirms one control' | 16:49  3 users, load averages: 1.43 1.59 1.73 | exit status 0 | time in uptime | 30ebe56311e4ab0961a08d531e131d1fec9e084f66236bf402ab426dcc58949a
161-1c-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 16:49  3 users, load averages: 1.43 1.59 1.73 | exit status 0 | time in uptime | e59fcb33140eaf2083bc128262f529b2b6df6dfef625e00c3c9b7275ddbe90e7
162-1d-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1c test/phase3b/m4-controls.test.tsx '22=Governance selects, replaces, cancels and confirms one control' | 16:49  3 users, load averages: 1.43 1.59 1.73 | exit status 0 | time in uptime | 30ebe56311e4ab0961a08d531e131d1fec9e084f66236bf402ab426dcc58949a
163-1d-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts 'verb === "resume" ? { ...base, kind: "session_resume" }         : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };' 'verb === "pause" ? { ...base, kind: "session_resume" }         : { ...base, kind: verb === "resume" ? "session_pause" : "session_close", reason };' | 16:49  3 users, load averages: 1.43 1.59 1.73 | exit status 0 | time in uptime | 6b10fb5c5af4e494d7c1b726c79494c79e0065532dc64ecb429327a9cd9b136d
164-1d-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 16:49  3 users, load averages: 1.43 1.59 1.73 | exit status 0 | time in uptime | 909cf864cc1340a4aac08811532afe68b66404099574636211282cdc028e0453
165-1d-runtime.log | runtime_check | 16:50  up 8 days,  8:17, 3 users, load averages: 1.75 1.63 1.73 | exit status 0 | Sun Nov 29 21:50:12 UTC 2026, Sun Nov 29 21:50:12 UTC 2026 | 7bf864a6b984a3af648ef021002984e0f5f6772d4fd3a82a6287cb387bd98307
166-1d-wait.log | load_window | 16:50  up 8 days,  8:17, 3 users, load averages: 1.75 1.63 1.73 | exit status 0 | time in uptime | 7e0b204bbcc6a8ba472e00d657d73297d0fe133cea41006dc30075ff06082e1b
167-1d-test.log | run_test | 16:50  up 8 days,  8:17, 3 users, load averages: 1.75 1.63 1.73 | exit status 1 | Sun Nov 29 21:50:14 UTC 2026, Sun Nov 29 21:50:16 UTC 2026 | 8a5daf535f170cd67332da7848d059beae1455c241be73b352e6a8936600507e | preceding wait 166-1d-wait.log
168-1d-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1d test/phase3b/m4-controls.test.tsx '32=Governance selects, replaces, cancels and confirms one control' '83=Confirmation reads the current session and sends one real founder command' | 16:50  3 users, load averages: 1.75 1.63 1.73 | exit status 0 | time in uptime | fe554c6dbb27e536b8b2f2dc06214860f8d501746fe3bbad8a51f8989051192b
169-1d-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 16:50  3 users, load averages: 1.75 1.63 1.73 | exit status 0 | time in uptime | f8f7864e029f3d9b060a736f0fa5c90d1fdffd3eb10ba536744a269e39aa0dda
170-1e-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1d test/phase3b/m4-controls.test.tsx '32=Governance selects, replaces, cancels and confirms one control' '83=Confirmation reads the current session and sends one real founder command' | 16:50  3 users, load averages: 1.75 1.63 1.73 | exit status 0 | time in uptime | fe554c6dbb27e536b8b2f2dc06214860f8d501746fe3bbad8a51f8989051192b
171-1e-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts '      await this.client.request(command);' '      await this.client.request(command);       await this.client.request(command);' | 16:50  3 users, load averages: 1.77 1.63 1.73 | exit status 0 | time in uptime | 561de6b2ed8d067a4400d284bc2dafeb3f56f4a34a93db1e02f564e288cd4a2b
172-1e-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 16:50  3 users, load averages: 1.77 1.63 1.73 | exit status 0 | time in uptime | 9896bcd63258b2d3e0447de00eb67cf41e693eebac331b7a6c37d14c5644b997
173-1e-runtime.log | runtime_check | 16:50  up 8 days,  8:17, 3 users, load averages: 1.77 1.63 1.73 | exit status 0 | Sun Nov 29 21:50:17 UTC 2026, Sun Nov 29 21:50:18 UTC 2026 | 181440d2a8f9e29ddfd97bd63854ced1458fdd7371b406263d955a1dd71c0147
174-1e-wait.log | load_window | 16:50  up 8 days,  8:17, 3 users, load averages: 1.71 1.62 1.73 | exit status 0 | time in uptime | 0163e3916ad56bb8c5f38a4f87778f25c51855d04371ce4301e48c8f2d166017
175-1e-test.log | run_test | 16:50  up 8 days,  8:17, 3 users, load averages: 1.71 1.62 1.73 | exit status 1 | Sun Nov 29 21:50:21 UTC 2026, Sun Nov 29 21:50:23 UTC 2026 | c826c81e9cc1d960d3d646b3d2c4a7979bbdb27e8d16b6838725616736b4920b | preceding wait 174-1e-wait.log
176-1e-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1e test/phase3b/m4-controls.test.tsx '31=Governance selects, replaces, cancels and confirms one control' | 16:50  3 users, load averages: 1.71 1.62 1.73 | exit status 0 | time in uptime | 32169cb3ba88393348e8a33b1762a1fefe859908bd5cfd1724d649a94d9aa2f5
177-1e-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 16:50  3 users, load averages: 1.71 1.62 1.73 | exit status 0 | time in uptime | 2c74ce2deb12197f6ed8f04c848add5f1add39eccfd7cf7d1dcdf88be3c7173c
178-1f-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1e test/phase3b/m4-controls.test.tsx '31=Governance selects, replaces, cancels and confirms one control' | 16:50  3 users, load averages: 1.71 1.62 1.73 | exit status 0 | time in uptime | 32169cb3ba88393348e8a33b1762a1fefe859908bd5cfd1724d649a94d9aa2f5
179-1f-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/App.tsx 'if (focus === "governance") control?.key(data);' 'if (focus === "governance" || focus === "events") control?.key(data);' | 16:50  3 users, load averages: 1.71 1.62 1.73 | exit status 0 | time in uptime | 6f3b2aa97b6a18cd0655cac611d25bc4ddf93f7da44cce5fcad294f1c359e263
180-1f-diff.log | git -C tui diff -- apps/madbridge/src/tui/App.tsx | 16:50  3 users, load averages: 1.71 1.62 1.73 | exit status 0 | time in uptime | dacf4b7a6b6ac569d139020fb05836b556c71847b85998d3079316c2870c962b
181-1f-runtime.log | runtime_check | 16:52  up 8 days,  8:19, 3 users, load averages: 2.26 1.80 1.78 | exit status 0 | Sun Nov 29 21:52:03 UTC 2026, Sun Nov 29 21:52:03 UTC 2026 | 62dba41dc1600da1c5d747deef164f3752b92689b317d6dfe2d6eb045bdc02aa
182-1f-wait.log | load_window | 16:52  up 8 days,  8:19, 3 users, load averages: 2.26 1.80 1.78 | exit status 0 | time in uptime | 7f2c8769b05ce695bdf74fc716503a8aa32fe1cbda93be5531223d08e1fd7bc1
183-control-observation-source.log | read_termination | 16:54  3 users, load averages: 2.19 2.11 1.91 | exit status 0 | time in uptime | 5deea0071ccc3c1305331713fcde739190b51ed50b2714c4c902d960b8e5c755
184-lifecycle-evidence-source.log | read_broker_termination | 16:54  3 users, load averages: 1.79 2.00 1.88 | exit status 0 | time in uptime | 59f57faa4f33b9345a9c3c64a6ff8e7bbde8e0919c1d34e8e46993c5709a34d4
185-1f-test.log | run_test | 16:54  up 8 days,  8:22, 3 users, load averages: 1.88 2.02 1.89 | exit status 1 | Sun Nov 29 21:54:35 UTC 2026, Sun Nov 29 21:54:37 UTC 2026 | 8e34b0c0a42d1b2d6b5739a73d9e8fa7947a18af8251bc24f13087917ed95389 | preceding wait 182-1f-wait.log
186-1f-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1f test/phase3b/m4-controls.test.tsx '57=Leaving governance cancels selection and other panes send no control' | 16:54  3 users, load averages: 1.88 2.02 1.89 | exit status 0 | time in uptime | 0b59a5eab61f548debae2d46b62444cd0072ce49b8e83a359b2541f9b2af7bb0
187-1f-restore.log | restore_break apps/madbridge/src/tui/App.tsx | 16:54  3 users, load averages: 1.88 2.02 1.89 | exit status 0 | time in uptime | 95c2a0e71408d683f1e651d42085c07d9177db5637c59afc8828eff949f94856
188-1g-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1f test/phase3b/m4-controls.test.tsx '57=Leaving governance cancels selection and other panes send no control' | 16:54  3 users, load averages: 1.88 2.02 1.89 | exit status 0 | time in uptime | 0b59a5eab61f548debae2d46b62444cd0072ce49b8e83a359b2541f9b2af7bb0
189-1g-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/App.tsx 'if (!client) { onPtyWrite?.(data); return; }' 'if (!client) {       if (uiRef.current.focus === "governance") control?.key(data);       else onPtyWrite?.(data);       return;     }' | 16:54  3 users, load averages: 1.88 2.02 1.89 | exit status 0 | time in uptime | bc24e859757eeda49e292eda0f2b553de85ad345342248dcc604a8f72e8ac0d8
190-1g-diff.log | git -C tui diff -- apps/madbridge/src/tui/App.tsx | 16:54  3 users, load averages: 1.88 2.02 1.89 | exit status 0 | time in uptime | 54d052fe0c954d1dc931c827951554549a6e65f41ef6d3d0071ef7cfa5255691
191-close-chain-inspection.log | inspect_close_chain | 16:54  3 users, load averages: 1.52 1.92 1.85 | exit status 0 | time in uptime | 6c4d0862616e270b7af91d43959d674a16a40946dcb6d997a2c5a078700d572c
192-1g-runtime.log | runtime_check | 17:28  up 8 days,  8:56, 3 users, load averages: 3.20 2.85 2.89 | exit status 0 | Sun Nov 29 22:28:43 UTC 2026, Sun Nov 29 22:28:43 UTC 2026 | e5c0dd5d1efec7972bd6d09a71d7a7c81adba3e4c7aeecd4c894fb483215912c
193-1g-wait.log | load_window | 17:28  up 8 days,  8:56, 3 users, load averages: 3.20 2.85 2.89 | exit status 0 | time in uptime | 2b5f3ef4538dbb563ae672d159e6ce163244ae2b1f7912d28d6e79986a297711
194-close-operations.log | read_close_operations | 17:28  3 users, load averages: 3.06 2.84 2.89 | exit status 0 | time in uptime | 22d92a146664efe65df15f14006ea79714fd8b3d6e7ae02431dd666440b224a7
195-halt-two-inventory.log | halt_inventory | 17:29  3 users, load averages: 2.82 2.80 2.87 | exit status 0 | Sun Nov 29 22:28:43 UTC 2026 | d01324010b16935958e6e7624a427eaa0df8d1b842ce283877b676ef0026acac
196-halt-two-source.log | collect_halt_chain | 17:29  3 users, load averages: 2.35 2.69 2.83 | exit status 0 | time in uptime | d5e3beb5400b209764bd5ac058d4849e62b05a6f3d0837b1b72a170346409d63
197-close-receipts.log | close_receipts | 17:29  3 users, load averages: 2.92 2.79 2.87 | exit status 0 | time in uptime | a9e425b34a65af983fdd258a4c46996b514dea717fd27bbec3d1792893703823
198-snapshot-exit-facts.log | read_halt_evidence | 17:29  3 users, load averages: 3.43 2.90 2.90 | exit status 0 | time in uptime | 051b1fa6f15cd74e9ca05829328194a1deb63576811132c012fe1c9674664032
199-pending-1g.log | pending_1g | 17:31  3 users, load averages: 3.12 2.94 2.92 | exit status 0 | time in uptime | b182f2c6a3cac0433e03e6de19f177bce7208f73a9081f5653d276075a713dfd
200-halt-inputs.log | halt_inputs | 17:31  3 users, load averages: 3.12 2.94 2.92 | exit status 0 | time in uptime | 00af00b16e144f54b005b07d32b8afc0dad049689c2a410d78d544e991e6362d
201-halt-receipts.log | halt_receipts | 17:31  3 users, load averages: 2.95 2.91 2.91 | exit status 0 | Sun Nov 29 21:37:13 UTC 2026, Sun Nov 29 21:37:14 UTC 2026, Sun Nov 29 21:39:24 UTC 2026, Sun Nov 29 21:39:26 UTC 2026 | f7650056e1fc0d8f5c42faf34db879810e701390352f23b08b8d7c5621f8c228
202-halt-terms.log | halt_terms | 17:31  3 users, load averages: 2.81 2.88 2.89 | exit status 0 | time in uptime | bab9e77ac7280d103e35eaa62b032e3aad3a15bd7c49f577543d6bc3eed13e71
203-halt-diff.log | git -C tui diff 97b8b4c67a4170c942dc1c3db96379783f718773 HEAD -- . ':(exclude)docs/verification/phase-3b-m4-build-log.md' | 17:31  3 users, load averages: 2.66 2.85 2.88 | exit status 0 | time in uptime | 86ace70273a14c3aff658c840fe2b50fe55737a7399edd0e55bbb1502f6361af
204-halt-details.log | halt_details | 17:31  3 users, load averages: 2.66 2.85 2.88 | exit status 0 | time in uptime | 15ad81209cda91b76630802a75e5f44bc4e07532896a18d2ba9f573470b7e8a2
205-report-sources.log | report_sources | 17:31  3 users, load averages: 2.45 2.80 2.87 | exit status 0 | time in uptime | 3ffaf1d5fb2594624f7eb9d43512bd54fbe9ef2c5dc5c7e4d2f5f43b406dcfca
206-prepare-halt-report.log | cat | 17:31  3 users, load averages: 2.49 2.80 2.87 | exit status 0 | time in uptime | 145da605113775f054657b9fca63eafee293069abb43c8bc0e0bf0330d7f0a42
207-halt-report-program.log | write_report_program | 17:32  3 users, load averages: 2.10 2.65 2.80 | exit status 0 | time in uptime | 4a731d6a2b9d3903eed873ff3d2c7a2c765568cfdb382c86d34f3149bd5bb28d
208-pending-run-receipt.log | watch_open_receipt | 17:32  3 users, load averages: 2.33 2.68 2.81 | exit status 0 | Sun Nov 29 22:33:17 UTC 2026 | 54b5e9433c63456681bd15ef840f91103fc4194090a48beb9e378584126d0e05
209-1g-test.log | run_test | 17:33  up 8 days, 9 hrs, 3 users, load averages: 1.88 2.54 2.76 | exit status 1 | Sun Nov 29 22:33:15 UTC 2026, Sun Nov 29 22:33:17 UTC 2026 | 1e060a28e7141b0673ec9967676e8021af47764e82ed7310c3c05064476e0d72 | preceding wait 193-1g-wait.log
210-1g-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1g test/phase3b/m4-controls.test.tsx '68=Without a client governance preserves the legacy bytes' | 17:33  3 users, load averages: 2.20 2.54 2.74 | exit status 0 | time in uptime | 06648c2ec7972c3402a357f8beaff0e51a286d41d9ac1f0700109e5a321c2be6
211-1g-restore.log | restore_break apps/madbridge/src/tui/App.tsx | 17:33  3 users, load averages: 2.20 2.54 2.74 | exit status 0 | time in uptime | d7b2b958b77349288f3f6b60cf4a8e3d0d9f724b312eb2e7c37d23847f002652
212-verify-halted-branch.log | verify_halted_branch | 17:34  3 users, load averages: 2.26 2.55 2.75 | exit status 0 | time in uptime | 67573b45e22cb634ec75bdd595d762c1bd8d8111bd9a74a9f46c6770941be38d
213-write-halt-report.log | python3 /private/tmp/m4-work.805uSqGK/halt2-report.py | 17:34  3 users, load averages: 2.16 2.52 2.74 | exit status 0 | time in uptime | 6dc058291bc63a6d25e40836a51c20ebd3a46f02bbc3f91329de2bbf7c26f7f3
214-halt-final-receipt.log | halt_final_receipt | 17:34  3 users, load averages: 2.04 2.48 2.72 | exit status 0 | time in uptime | c5069c1af23459d0111a6b3d64a9de6b0b456d6ed7f5d0bb5744fac25017a8af
215-resume-2-prompt-hashes.log | (cd prompt && shasum -a 256 -c SHA256.txt) | 20:03  3 users, load averages: 2.07 1.72 1.73 | exit status 0 | time in uptime | 99efb40aceeb6d1dfb31ff0aa03e8e7d348e15eb0689117b52035cb8a1575243
216-resume-2-prompt-inventory.log | ls -A prompt | 20:03  3 users, load averages: 1.98 1.72 1.73 | exit status 0 | time in uptime | c7f93d1f4d05e45702e9dc1b3c15ad47ead40bfefe1d6f7a29cdc9f769963f0d
217-resume-2-version.log | /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version | 20:03  3 users, load averages: 1.98 1.72 1.73 | exit status 0 | time in uptime | e8cfb8c9ec14f7212a4b506d3dd32754d59f04a6a75dee0799a0e2d88a183792
218-resume-2-head.log | git -C tui rev-parse HEAD | 20:03  3 users, load averages: 1.98 1.72 1.73 | exit status 0 | time in uptime | f3c8bf4b3f6128a659cc761a05fe47ad46327647a94478023be385e1a7494829
219-resume-2-branch.log | git -C tui branch --show-current | 20:03  3 users, load averages: 1.98 1.72 1.73 | exit status 0 | time in uptime | 981bd6be2c24b204a0cf879c5f62556de9a121aefe7f0937c43c61b593459c95
220-resume-2-status.log | git -C tui status --porcelain --untracked-files=all | 20:03  3 users, load averages: 1.98 1.72 1.73 | exit status 0 | time in uptime | da4b7b50e408dc04146d6cbee53dfcbb9adb2cf3b37c9419151c24a8baf8d183
221-resume-2-stash.log | git -C tui stash list | 20:03  3 users, load averages: 1.98 1.72 1.73 | exit status 0 | time in uptime | 93c37a416f1234f252c025236843605d90ac004e3b744f237f30752219070ae2
222-resume-2-reports.log | ls -A pr | 20:03  3 users, load averages: 1.98 1.72 1.73 | exit status 0 | time in uptime | 05d6e23399537a0e166207261da7b4b276852e72f2386471369914c95b5cba2c
223-resume-2-report-hashes.log | shasum -a 256 pr/m4-halt-1-report.md pr/m4-halt-2-report.md | 20:03  3 users, load averages: 1.98 1.72 1.73 | exit status 0 | time in uptime | 474c9802d9f4d7e675db86358da517a51939f9886c93e7cc1fa052c203193244
224-resume-2-log-inventory.log | verify_logs | 20:03  3 users, load averages: 1.76 1.68 1.71 | exit status 1 | time in uptime | 6e63dcd3d5f1f92f8acc61e672038fb224d7db25a80b53cce08219320b534719
225-resume-2-verify-numbering.log | verify_numbering | 20:04  3 users, load averages: 1.71 1.67 1.71 | exit status 0 | time in uptime | f7dcb837bf13fadb703a7369f612a333540359e2a01b60a62852752f23168e1c
226-resume-2-evidence.log | verify_evidence | 20:04  3 users, load averages: 1.71 1.67 1.71 | exit status 0 | time in uptime | 96bada1de5b772c1096cab9be5b8c7b740a2d7a96e0727e4be96ed3baa287021
227-inspect-resumed-requirements.log | details_for_r1_r2 | 20:04  3 users, load averages: 1.82 1.70 1.72 | exit status 0 | time in uptime | 164ea10cca4341bf3f99a0dde976fd3172d5e695e7d69176749327e0409bad2b
228-r1-remaining-targets.log | review_for_breaks | 20:04  3 users, load averages: 1.54 1.64 1.69 | exit status 0 | time in uptime | bc026180afc0900ea0fc2fd46c6fa70fa8466ee175f182bedbee519460c0291b
229-1h-previous.log | cat logs/210-1g-assertion.log | 20:04  3 users, load averages: 1.12 1.53 1.65 | exit status 0 | time in uptime | 41f81a878d4c28ea830465736289e464551d7b945734591ab495a45b7710c678
230-1h-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts 'sessionId: snapshot.sessionId' 'sessionId: "offline-panes"' | 20:04  3 users, load averages: 1.12 1.53 1.65 | exit status 0 | time in uptime | 716e215196ee48dccdf704bfc8e6ab3efb6861043206f022e568a79c8f7918e8
231-1h-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 20:04  3 users, load averages: 1.12 1.53 1.65 | exit status 0 | time in uptime | 89c03457ff3aac8e431dad93a7844613317c4d949e5180166de0acb8c53d6f0f
232-1h-runtime.log | runtime_check | 20:04  up 8 days, 11:32, 3 users, load averages: 1.47 1.59 1.67 | exit status 0 | Mon Nov 30 01:04:59 UTC 2026, Mon Nov 30 01:05:00 UTC 2026 | bbd94fe233004f83ccfd3b044730d948651d015add717229b22c005c8af716aa
233-1h-wait.log | load_window | 20:05  up 8 days, 11:32, 3 users, load averages: 1.60 1.62 1.68 | exit status 0 | time in uptime | fb48ec31a595869b817722d3ad6c9d54f0ef348e682c3321e8aee6651b5f382e
234-1h-test.log | break_run | 20:05  up 8 days, 11:32, 3 users, load averages: 1.60 1.62 1.68 | exit status 1 | Mon Nov 30 01:05:01 UTC 2026, Mon Nov 30 01:05:03 UTC 2026 | 0aa3625ef6939f91cacdd0a5cdacb988bad680b983ffe0b7f7d184aef990af9e | preceding wait 233-1h-wait.log
235-1h-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1h test/phase3b/m4-controls.test.tsx '83=Confirmation reads the current session and sends one real founder command' | 20:05  3 users, load averages: 1.60 1.62 1.68 | exit status 0 | time in uptime | 2b5484c5fb926464a38e8f9bdc3cef18b7f9895292bd9764d8abeeb605748354
236-1h-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 20:05  3 users, load averages: 1.60 1.62 1.68 | exit status 0 | time in uptime | f2e6020e767863636eb17c4c7fb043e8614508aa028a01d2d9a4eab569e1f095
237-1i-previous.log | cat logs/235-1h-assertion.log | 20:05  3 users, load averages: 1.60 1.62 1.68 | exit status 0 | time in uptime | 88c6593c395c30d576e6b53509d9ca4b0d2f822540cae08d504acabb5571c836
238-1i-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/App.tsx '    if (target !== "governance") control?.cancel(); ' '' | 20:05  3 users, load averages: 1.60 1.62 1.68 | exit status 0 | time in uptime | eb143e5e3790fc8402c586feb808e04d556e59adce673251ab64f7b8f3afd5f8
239-1i-diff.log | git -C tui diff -- apps/madbridge/src/tui/App.tsx | 20:05  3 users, load averages: 1.60 1.62 1.68 | exit status 0 | time in uptime | 546b6c63f79016ad7b9ef1e30126b95c004db88e46b2a6bda2a61801faa2cd10
240-1i-runtime.log | runtime_check | 20:05  up 8 days, 11:32, 3 users, load averages: 1.71 1.64 1.69 | exit status 0 | Mon Nov 30 01:05:04 UTC 2026, Mon Nov 30 01:05:05 UTC 2026 | 3b78593bd43f396d0f10ccb997b24504c1b34b17d9f1ac8e5624578647eb8901
241-1i-wait.log | load_window | 20:05  up 8 days, 11:32, 3 users, load averages: 1.71 1.64 1.69 | exit status 0 | time in uptime | 56343ba32803243cc334c5bb903c606f73fef39e0d2c7cf4f33150d3716c2618
242-1i-test.log | break_run | 20:05  up 8 days, 11:32, 3 users, load averages: 1.71 1.64 1.69 | exit status 1 | Mon Nov 30 01:05:06 UTC 2026, Mon Nov 30 01:05:08 UTC 2026 | d21ed3248711a7a3632e8b12891d8fc7e92ba6f63a8d05f4e74344a8a0de2b0f | preceding wait 241-1i-wait.log
243-1i-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1i test/phase3b/m4-controls.test.tsx '51=Leaving governance cancels selection and other panes send no control' | 20:05  3 users, load averages: 1.71 1.64 1.69 | exit status 0 | time in uptime | 2ee5554dc9105737d2d8b7a9f3ae9dc1fe3c215fecd45c1cdf8a966a91e59356
244-1i-restore.log | restore_break apps/madbridge/src/tui/App.tsx | 20:05  3 users, load averages: 1.71 1.64 1.69 | exit status 0 | time in uptime | 1870bfb5e4b7ce4cf62bbdbe53676ddd6044b06529d406188d37e5e40ee28c94
245-1j-previous.log | cat logs/243-1i-assertion.log | 20:05  3 users, load averages: 1.71 1.64 1.69 | exit status 0 | time in uptime | 360136f2bc50fe498229b3690bee06e0588c40e3040709a8dc35fd0ccaab6276
246-1j-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts '    if (verb !== null) {' '    if (verb !== null) {       if (this.selected !== null) return;' | 20:05  3 users, load averages: 1.71 1.64 1.69 | exit status 0 | time in uptime | b683981d31d05da9e20831ac216f2acff51fb06885c5887a8e7dc2d956d64e8d
247-1j-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 20:05  3 users, load averages: 1.71 1.64 1.69 | exit status 0 | time in uptime | 828be9de989df274cede641770f1a8e98924ee9519679b1e6a5f33d0fe2c5da0
248-1j-runtime.log | runtime_check | 20:05  up 8 days, 11:32, 3 users, load averages: 1.71 1.64 1.69 | exit status 0 | Mon Nov 30 01:05:09 UTC 2026, Mon Nov 30 01:05:10 UTC 2026 | 7a181d6b23d0d1404a1e8d4ca2a9cb8167c37cb84fd6a0e473e9587cdfbc66f7
249-1j-wait.log | load_window | 20:05  up 8 days, 11:32, 3 users, load averages: 1.73 1.64 1.69 | exit status 0 | time in uptime | bbed0d4260abdebd0310282e89443bffd3a02ebfa3c9161f23d560d5698c39b1
250-1j-test.log | break_run | 20:05  up 8 days, 11:32, 3 users, load averages: 1.73 1.64 1.69 | exit status 1 | Mon Nov 30 01:05:11 UTC 2026, Mon Nov 30 01:05:13 UTC 2026 | ff0841b1d37f718e2166217f6e1d70394b9fac3d9ead3c5b7dfd2c2f7a27bd68 | preceding wait 249-1j-wait.log
251-inspect-r2-contracts.log | read_result_dependencies | 20:05  3 users, load averages: 1.73 1.64 1.69 | exit status 0 | time in uptime | 79dcba21e7423d1fde88a1dc2cedfe260a67b2be67ecf27af0b14eebe553e904
252-1j-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1j test/phase3b/m4-controls.test.tsx '32=Governance selects, replaces, cancels and confirms one control' | 20:05  3 users, load averages: 1.73 1.64 1.69 | exit status 0 | time in uptime | f42bade813545559618538b7b12ac9825b2555df38a6555395afb253db68db35
253-1j-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 20:05  3 users, load averages: 1.73 1.64 1.69 | exit status 0 | time in uptime | 9543ee02eb71efa5501adc88ff946251408cf4b4dcfc7649b54c7126929a8fad
254-1k-previous.log | cat logs/252-1j-assertion.log | 20:05  3 users, load averages: 1.73 1.64 1.69 | exit status 0 | time in uptime | c0a0e7d34ea75660173f99af9abb2bf9ec891728693f9a22496142c8e8ab46c1
255-1k-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts '    if (this.busy) return; ' '' | 20:05  3 users, load averages: 1.73 1.64 1.69 | exit status 0 | time in uptime | b75c0b07f227a745d5381ae07b33fb6dac4ab74107a83d301b5fc1ea69011b7c
256-1k-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 20:05  3 users, load averages: 1.73 1.64 1.69 | exit status 0 | time in uptime | 7eeca962e108b5f3a1efd51dcf590f902cb4273dc329537496b231e5ab465a77
257-1k-runtime.log | runtime_check | 20:05  up 8 days, 11:32, 3 users, load averages: 1.73 1.64 1.69 | exit status 0 | Mon Nov 30 01:05:14 UTC 2026, Mon Nov 30 01:05:15 UTC 2026 | 2cabd62356f264fc0e8bd784e42385ad7a1e4dabef4dd32b3040e2a3421ec648
258-1k-wait.log | load_window | 20:05  up 8 days, 11:32, 3 users, load averages: 1.67 1.63 1.68 | exit status 0 | time in uptime | 8eec667f168f45a293dceaec9b2b365fa72b48119243e81b3d1f483b183ba759
259-1k-test.log | break_run | 20:05  up 8 days, 11:32, 3 users, load averages: 1.67 1.63 1.68 | exit status 1 | Mon Nov 30 01:05:16 UTC 2026, Mon Nov 30 01:05:18 UTC 2026 | bd261b75b0998a840d31f16a639968c638fa9fbd8ef9e0c4815fde9d859f1aee | preceding wait 258-1k-wait.log
260-1k-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1k test/phase3b/m4-controls.test.tsx '136=An outstanding confirmation ignores further controls' | 20:05  3 users, load averages: 1.67 1.63 1.68 | exit status 0 | time in uptime | 963da1a4274931d85c267d62083cc2a39766eb52305be5ad2212bc3ba9bb5d94
261-1k-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 20:05  3 users, load averages: 1.67 1.63 1.68 | exit status 0 | time in uptime | 293babed82adfd9bbd77e307ed0cc9edb75ba8ddf239584d8bf6162ed7ea6583
262-1l-previous.log | cat logs/260-1k-assertion.log | 20:05  3 users, load averages: 1.67 1.63 1.68 | exit status 0 | time in uptime | 3755a5ebd6c182b098fbc29b8f98b574cf554c6a5e25e5d82153d58b52c22d52
263-1l-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts 'if (snapshot.connected !== true) {' 'if (false) {' | 20:05  3 users, load averages: 1.67 1.63 1.68 | exit status 0 | time in uptime | 960ab74dadbd766209404dada8ec2a068e6e481cb8a289d4ba285357969361aa
264-1l-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 20:05  3 users, load averages: 1.67 1.63 1.68 | exit status 0 | time in uptime | 1b3490704af5543d129962af24f5843961b634a0f0fa0e043f8bfc4659689485
265-1l-runtime.log | runtime_check | 20:05  up 8 days, 11:32, 3 users, load averages: 1.67 1.63 1.68 | exit status 0 | Mon Nov 30 01:05:19 UTC 2026, Mon Nov 30 01:05:20 UTC 2026 | 7e4af69fef0bb53a1c5ae93297e2626061c093c0a77b9d3a8c282b41c1e6749a
266-1l-wait.log | load_window | 20:05  up 8 days, 11:32, 3 users, load averages: 1.78 1.66 1.69 | exit status 0 | time in uptime | 72b81bd82c7c0279d7c299d047d6a2711d0b4a6da436b514ddba55939e430dbf
267-1l-test.log | break_run | 20:05  up 8 days, 11:32, 3 users, load averages: 1.78 1.66 1.69 | exit status 1 | Mon Nov 30 01:05:21 UTC 2026, Mon Nov 30 01:05:23 UTC 2026 | 83bb1bacdf29cf114a758b837c8699fa6f39322dbaf23583c52e58129cc0697c | preceding wait 266-1l-wait.log
268-inspect-r2-views.log | more_r2 | 20:05  3 users, load averages: 1.78 1.66 1.69 | exit status 0 | time in uptime | 73ac765bc72fe35bb7ad3621c0983229ac501958416200b29a0c801f685791a1
269-1l-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1l test/phase3b/m4-controls.test.tsx '116=Failed and disconnected confirmation reads send nothing and show their status' | 20:05  3 users, load averages: 1.78 1.66 1.69 | exit status 0 | time in uptime | 78b7dd46feb2dae7ef52fe4a20842ddc80bcf2a450213eb4303176ede02fdabe
270-1l-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 20:05  3 users, load averages: 1.78 1.66 1.69 | exit status 0 | time in uptime | 583c9e7bccbd44e6b5b8b8fd3c698639a14f6d3a93d72517c0baffd459954d5e
271-r2-key-and-client-shapes.log | view_contracts | 20:05  3 users, load averages: 3.22 1.98 1.81 | exit status 0 | time in uptime | 9c64d6b06f9e52701a8d8c3a534bf06197f8a0ea0e62b3c7773545dbab6300ed
272-r2-result-status.log | r2_implementation | 20:05  3 users, load averages: 2.87 1.96 1.80 | exit status 0 | time in uptime | b6f9f6f76c870fa1e4dfaf4ec94097b94f3e69e290216c77785ab51c5643e323
273-r2-observation-fields.log | read_r2_observations | 20:05  3 users, load averages: 6.44 2.75 2.08 | exit status 0 | time in uptime | 7c3af7e4bd2d5664a1196d16064ecf6b61c7d86de8f9f79ee72bf4d86a4307ce
274-r2-observer.log | r2_observer | 20:06  3 users, load averages: 13.25 4.85 2.87 | exit status 0 | time in uptime | d34f5d79800c27ea74cb3399f9ef714617d4fc4c3f197c6695d0d7a9be6fe736
275-r2-tests.log | r2_tests | 20:06  3 users, load averages: 13.25 4.85 2.87 | exit status 0 | time in uptime | e91340fbd54f183d164c84aca366e7b68eb9c46f94a701a906bfe4604ae27072
276-r2-runtime.log | r2_runtime | 20:08  up 8 days, 11:36, 3 users, load averages: 5.85 5.31 3.35 | exit status 0 | Mon Nov 30 01:08:29 UTC 2026, Mon Nov 30 01:08:30 UTC 2026 | 69032ebc61be463ce5e6f58a084f4bb26f1f4967ff94111202b2bd00767935ac
277-r2-wait.log | load_window | 20:08  up 8 days, 11:36, 3 users, load averages: 5.70 5.28 3.35 | exit status 0 | time in uptime | 8b577ff5a28ea15f6fc17b08a2b1f52cd52adf3374918c7ab31f24ac0dc89a7d
278-r3-r4-offline-contracts.log | inspect_r3_r4_inputs | 20:08  3 users, load averages: 5.41 5.23 3.34 | exit status 0 | time in uptime | a419996fe65c48458b602f27df4ea924ae9d2d6f99041313475d1fbc395d54e1
279-r4-eligibility-export-sources.log | read_eligibility_and_export | 20:08  3 users, load averages: 5.05 5.16 3.33 | exit status 0 | time in uptime | 19b3972ddfdda6914ed1425bb4826ee6a0feeb45246e1cbcc7d0f50ac61971dd
280-control-evidence-contracts.log | reads_for_approval_and_evidence | 20:08  3 users, load averages: 4.58 5.06 3.31 | exit status 0 | time in uptime | f2d1b10b07a01e53e55c9a947ee67707fc7c17718210cbb47bebe3c01ce9f1e5
281-r4-monitor-contracts.log | read_monitor_routing | 20:09  3 users, load averages: 4.03 4.92 3.29 | exit status 0 | time in uptime | e12b9a5b03de6ec9dc3c598ab138ea71615c60f7de384aa22d7c216f72a6ce84
282-r4-cause-and-pair-routing.log | check_projected_failure_causes | 20:09  3 users, load averages: 4.11 4.92 3.29 | exit status 0 | time in uptime | c92bf764569944258fe5482503d19477f091faabd388ef1c838ab7e562bbc8df
283-read-runtime-fixture-shapes.log | read_shapes_for_following_proofs | 20:09  3 users, load averages: 3.88 4.83 3.29 | exit status 0 | time in uptime | 196033042febad872e6bbb88243f748aff29a8c01357dbead52a3d7760f68ff8
284-r1-completion-r2-wait.log | check_r1_and_r2_runs | 20:09  3 users, load averages: 3.81 4.80 3.29 | exit status 1 | time in uptime | c618be1c0dbf65b30adaab7ca0af589f33b745da2dd0ed7d3952c34d50dace57
285-admission-fixture-contracts.log | read_for_admission_cases | 20:09  3 users, load averages: 3.53 4.70 3.27 | exit status 0 | time in uptime | 6f218f99f7482e520c1bd5a7f0593f8ad477d34f06a732600cc8a462d29da720
286-lookup-ledger-and-preflight.log | r3_record_fields | 20:09  3 users, load averages: 3.24 4.63 3.25 | exit status 0 | time in uptime | 1a769fe47c41f33f85ccb212ec642d2ed8dbf9d4b53cb31fe14bba8640cbf6dd
287-r2-message.log | write_r2_message | 20:09  3 users, load averages: 2.83 4.49 3.22 | exit status 0 | time in uptime | 66a6f14bf8e70083ee89c216bdfaf0870b50784bf857bda712b4eae248f4389b
288-r2-message-check.log | check_message /private/tmp/m4-work.805uSqGK/r2.txt | 20:09  3 users, load averages: 2.83 4.49 3.22 | exit status 0 | time in uptime | f1b381619208c4d89b1357c9bb640afa8fd7a616c74a14c467d8a695cc698803
289-draft-r3-observations.log | r3_draft | 20:10  3 users, load averages: 2.42 4.32 3.18 | exit status 0 | time in uptime | 0f9aa14abe6608b6d41af8ebd7ab3ec0a96231bb9bcdebb27174c245b1d8e8b2
290-check-stand-in-composition.log | r4_fixture_choices | 20:10  3 users, load averages: 3.00 4.38 3.21 | exit status 0 | time in uptime | bffa71e0924cd3d99a6fc7674ccc35526939ff5a6a2f48c27717fa6bda37dcaa
291-read-deadline-contract.log | attestation_deadlines | 20:10  3 users, load averages: 3.00 4.35 3.21 | exit status 0 | time in uptime | 66ff2f9616feb6ea762bd9e5c3aa48de3172d1fb6bad37f220acc801e824da6c
292-read-r4-established-cases.log | r4_case_return_shapes | 20:10  3 users, load averages: 2.76 4.28 3.19 | exit status 0 | time in uptime | f204d0142c7138011a876ddc75ceabc28b86a58e2547db4f03c16686601d5688
293-read-admission-facts.log | admission_fact_origin | 20:10  3 users, load averages: 3.02 4.29 3.21 | exit status 0 | time in uptime | 0247d7c5c597bc7c333a69a9e381c54d985ad0892df92fade58534257f8705e3
294-inspect-tui-guard-bindings.log | ui_guard_reachability | 20:10  3 users, load averages: 2.87 4.21 3.19 | exit status 0 | time in uptime | 381bb7ab0956ae2d834a0997e2cfc7c78df9b1da4dc21fe96c3b6de43b269988
295-r4-stand-in-and-paused-input.log | standin_pty_modes | 20:10  3 users, load averages: 2.58 4.10 3.17 | exit status 0 | time in uptime | 1120c77762aa77814a43ce63e4891e27bb1e9bee1320ad1fa0c114604bd4628f
296-inspect-eligibility-inputs.log | read_case_environment | 20:11  3 users, load averages: 2.45 4.05 3.15 | exit status 0 | time in uptime | 4b6d71e3ac5ed9096470129fbc5ceb9a2fecd2938109f9e0ca5dc80a958ad5d7
297-lookup-monitor-wire-shapes.log | read_evidence_launch_shapes | 20:11  3 users, load averages: 2.26 3.99 3.13 | exit status 0 | time in uptime | 06def0d4f73b3482696495318d5fa4ba521259dcdc5c8c6aa79347c556438104
298-inspect-persisted-build-failures.log | deadline_evidence_fields | 20:11  3 users, load averages: 1.82 3.81 3.08 | exit status 0 | time in uptime | 28d27258b40b775ca611579fd4ea8aa0e2288ae6bfb6226ef7561eae3db12db6
299-draft-r4-admission.log | write_admission_draft | 20:12  3 users, load averages: 2.09 3.66 3.06 | exit status 0 | time in uptime | 85dba6a032db2f7e19a51f7f360ddd18730d8e058ad55791cce7db3896b85944
300-draft-r4-paused-writer-and-barrier.log | control4_5_draft | 20:12  3 users, load averages: 2.32 3.59 3.05 | exit status 0 | time in uptime | 328c856569acdb9f6d011403d0cd6def7fe5728da63c22c309b60e99b92e4f9c
301-read-barrier-and-capability-observations.log | verify_targets_for_drafts | 20:12  3 users, load averages: 2.02 3.44 3.01 | exit status 0 | time in uptime | bfa616ce9a1a6cda9a824226126116402d9433455627f6004073b1702101e3d7
302-draft-r4-stand-in.log | draft_standin | 20:13  3 users, load averages: 2.15 3.38 3.00 | exit status 0 | time in uptime | 5cdd15aeff1b0c6fb1b0493b1a03f44ac33cdcd41eea203b81666a6de81f1f60
303-lookup-auth-and-export-fields.log | inspect_auth_export_and_input | 20:13  3 users, load averages: 3.04 3.52 3.05 | exit status 0 | time in uptime | 806c45649d3e007f30f7c1142e223136e8c1578e107d83e58f12747374321810
304-draft-runtime-monitor-observations.log | monitor_draft | 20:13  3 users, load averages: 4.53 3.85 3.19 | exit status 0 | time in uptime | e2af30cb9f0f9676de4b619dc5584c1313ff9817708519ae1a14904fa1567691
305-inspect-incident-and-export-fields.log | lookup_interrupt_event | 20:13  3 users, load averages: 5.07 3.99 3.25 | exit status 0 | time in uptime | c990b79e4d617dfdc5be3842fcd0461b270847d8f7affbdc554c4ead9a169027
306-read-export-flags.log | verify_export_flags | 20:14  3 users, load averages: 4.82 3.98 3.26 | exit status 0 | time in uptime | f64b79a590113e1e64b8c56ad0fcd0af03b37245d694605c313cf91047619543
307-draft-r4-runtime-checks.log | r4_files | 20:14  3 users, load averages: 4.78 4.02 3.29 | exit status 0 | time in uptime | 9b73ce9af28a5966a40072aaf5049578b18b87c9b9de80ca6c10445eebb6dc83
308-draft-r4-canary-observations.log | export_draft | 20:14  3 users, load averages: 4.29 3.95 3.27 | exit status 0 | time in uptime | ce54cd677a3104a33c797c72aab14327b10c8ec487152799f5ac6ccb0237005d
309-read-review-finding-observations.log | read_own_test_interfaces | 20:15  3 users, load averages: 3.68 3.84 3.25 | exit status 0 | time in uptime | 6453c360bd5c312eb950ef685376cd1847d45c81551da651bd48f4f7b1d23591
310-inspect-decision-rendering.log | r5_shapes | 20:15  3 users, load averages: 3.29 3.75 3.23 | exit status 0 | time in uptime | f9ea0717a52099e63069ba1183cfdde31e676340eddfc3b9fd895808f5b4a0d6
311-read-seat-fixture-fields.log | shape_seat_catalog | 20:15  3 users, load averages: 3.16 3.69 3.22 | exit status 0 | time in uptime | a142f0cab40c2d579d7fdc034e700ab87bf9f24b39fe702933ff7c55053a019e
312-inspect-seat-state-storage.log | seat_state_contract | 20:15  3 users, load averages: 2.91 3.63 3.20 | exit status 2 | time in uptime | e948507e347c0da5cda0f3b018c3882af09942a6b2cf5833e62e59ba3f6eb398
313-draft-r5-local-controls.log | prepare_guard_draft | 20:16  3 users, load averages: 2.22 3.43 3.13 | exit status 0 | time in uptime | ece01d1a952bba8d2b4cdf85b8771ea79f381d9b7afd8f0056655f240790d202
314-draft-r5-guard-tests.log | r5_tests_draft | 20:16  3 users, load averages: 2.03 3.22 3.07 | exit status 0 | time in uptime | 96699d2774a1adfaae5d71515b72fa7967794b8ba229f56aeea309f733cd7a10
315-inspect-evidence-rendering-boundaries.log | read_finding6_to8_boundaries | 20:16  3 users, load averages: 2.11 3.21 3.07 | exit status 0 | time in uptime | 09adce0baa138693dd20afb935464863487062d9e613c7ae1528a63b8f34231b
316-r2-test.log | r2_test | 20:17  up 8 days, 11:44, 3 users, load averages: 1.71 3.07 3.02 | exit status 0 | Mon Nov 30 01:17:02 UTC 2026, Mon Nov 30 01:17:04 UTC 2026 | 84689ebb159445fed45c03ec6783571406f699beaf07a7aa688138ef56f545c4 | preceding wait 284-r1-completion-r2-wait.log
317-inspect-cli-and-fixture-boundaries.log | read_finding_input_types | 20:17  3 users, load averages: 1.71 3.07 3.02 | exit status 0 | time in uptime | cc14037bda907cb462917f0ca5ecec7b98f9cc11790e65e45e8a7d1cb55fbf2c
318-inspect-executable-fixture-boundary.log | fixture_and_status | 20:17  3 users, load averages: 1.67 3.02 3.00 | exit status 0 | time in uptime | 2d091b512dfb9e0c648bcb8e6a9511836d51419e529ccacc60d0b73e59a7a00d
319-r2-tsc.log | r2_typecheck | 20:20  up 8 days, 11:47, 3 users, load averages: 1.72 2.39 2.73 | exit status 0 | Mon Nov 30 01:20:04 UTC 2026, Mon Nov 30 01:20:07 UTC 2026 | 2c71d73f80686e50f95bd04309f347b30f16da481d53d0ca17ea9e6b1831b340
320-r2-stage.log | git -C tui add apps/madbridge/src/tui/live/session-control.ts test/phase3b/m4-results.tsx test/phase3b/m4-results.test.tsx | 20:20  3 users, load averages: 1.53 2.33 2.71 | exit status 0 | time in uptime | a7a2a312c1e6a8b3a5eebb0ed480114bd5ed6a12881f54b185d657551d412641
321-r2-staged-diff-check.log | git -C tui diff --cached --check | 20:20  3 users, load averages: 1.53 2.33 2.71 | exit status 0 | time in uptime | 76b7796c9f208707633447d43e2d534a89c07480ea3169dfb2ffa1a4e0029877
322-r2-commit.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/r2.txt | 20:20  3 users, load averages: 1.53 2.33 2.71 | exit status 0 | time in uptime | cdf0d970b4038126df1438c075440b93ff868d6485aa383a50d61ce0212f20fd
323-r2-commit-id.log | git -C tui log -1 '--format=%H %P %s' | 20:20  3 users, load averages: 1.53 2.33 2.71 | exit status 0 | time in uptime | b16392f2f432136907955adc2f59b19b34605e73c618a871aec85809e8511789
324-r2-break-assertion-lines.log | r2_target_lines | 20:20  3 users, load averages: 1.41 2.29 2.69 | exit status 0 | time in uptime | ee9f64beded272823546a09e099946cd4454c1f6a2cf1dfd3a26353ba4015fe5
325-2a-previous.log | cat logs/269-1l-assertion.log | 20:20  3 users, load averages: 1.46 2.19 2.64 | exit status 0 | time in uptime | 4af3068c183d154d2fdc63d68d23e78e0cc2fa4897f95af3af9da68e0cb9c54b
326-2a-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/broker/src/in-process-client.ts '        await broker.pause(commandId); ' '' 1 | 20:20  3 users, load averages: 1.46 2.19 2.64 | exit status 0 | time in uptime | a6be76cb1e1931aa24b90941865fbc275c20d2c904b3305e3452d3abf3e1edc5
327-2a-diff.log | git -C tui diff -- packages/broker/src/in-process-client.ts | 20:20  3 users, load averages: 1.46 2.19 2.64 | exit status 0 | time in uptime | cd2cb5599bcae6ce327d4c1eca1bce9ede61a06379c406e990034bdc4ebf6cac
328-2a-runtime.log | runtime_check | 20:39  up 8 days, 12:07, 3 users, load averages: 2.34 2.99 2.79 | exit status 0 | Mon Nov 30 01:39:55 UTC 2026, Mon Nov 30 01:39:55 UTC 2026 | f3766eda9f7964489c283a87a1cd87dd67891f89bb5af47bb0e6a42fc81b47b7
329-2a-wait.log | load_window | 20:39  up 8 days, 12:07, 3 users, load averages: 2.34 2.99 2.79 | exit status 0 | time in uptime | 7696ce2e04c6454500c32a13ecdc4422dcc195e43548267e11111f88451696a5
330-r6-r7-proof-inputs.log | specific_finding_inputs | 20:40  3 users, load averages: 2.50 3.01 2.80 | exit status 0 | time in uptime | a78e9776b833f6a8e2391f2154027fc636a558ff8d67c61e6683d27715e2cea9
331-inspect-fixture-snapshot-definitions.log | look_up_projection_and_fixture_exports | 20:40  1 user, load averages: 2.65 3.01 2.81 | exit status 0 | time in uptime | 1088656cfaa74cb33acc569a2d0e9c079c120521f5c11c8e10869f3e811de48a
332-draft-r6-parser-order-observer.log | add_monitor_order | 20:40  1 user, load averages: 2.48 2.96 2.79 | exit status 0 | time in uptime | 2b08e7c6f5be3ff545c511698d22655e37cd185d225fc94b75345ecd3f90ad3a
333-draft-r6-graph-and-serialization.log | r6_graph_and_serial | 20:41  1 user, load averages: 2.34 2.90 2.77 | exit status 0 | time in uptime | 12e6a94ac7120b98b624d6ac3629df05643b6ec416e7f9d7028b3ae1fef3445c
334-draft-version-record.log | accurate_capability_version | 20:41  1 user, load averages: 2.52 2.90 2.77 | exit status 0 | time in uptime | ea5aedd0cb608d10b4bfc5f529972230be0dbc8a94b1ee1a949bfed192b2c2f5
335-r6-ack-ordering-sources.log | read_ack_and_projection_status | 20:41  1 user, load averages: 2.69 2.91 2.78 | exit status 0 | time in uptime | 6295ec89b6392c81201d268c8922e46857f094386bd3077dc7ed0f5837881e72
336-r6-status-and-fixture-fields.log | read_shape_for_r6 | 20:41  1 user, load averages: 2.65 2.89 2.77 | exit status 1 | time in uptime | 3eea98a9ba730bfcf6a63402ea6c26fd806067f301be8dc00c8065ec0a347fcb
337-draft-r6-finding-tests.log | draft_findings_test | 20:42  1 user, load averages: 8.39 4.18 3.24 | exit status 0 | time in uptime | b084d7c1f3ac05e4621a2d54b95540d81596eeb35dc922ce515c42c13fe2a427
338-draft-r7-fixture-proof.log | draft_fixture_proof | 20:42  1 user, load averages: 12.36 5.40 3.70 | exit status 0 | time in uptime | 114562f7f4829250930130ed4094b2dd0977c1843782effe02039f312ce3c416
339-current-2a-load-window.log | status_r2_break | 20:43  1 user, load averages: 8.81 5.22 3.69 | exit status 0 | time in uptime | 7eb2470cc8c0e01687bc9ddcafdd4aced84961c8f77f4a850c96dc9a322996a5
340-read-evidence-packet-conventions.log | evidence_contracts | 20:43  1 user, load averages: 8.50 5.27 3.73 | exit status 0 | time in uptime | 619563c869153292fafad3268d7b1a44028aefd36f5fc444230aa14559643476
341-draft-r8-script.log | draft_evidence_script | 20:43  1 user, load averages: 6.58 5.04 3.68 | exit status 0 | time in uptime | b0a2122d5b4a83d7202ff5a9cadb2e4244329c75d3eb8b09a8b13cc31a933566
342-draft-later-commit-messages.log | draft_later_messages | 20:43  1 user, load averages: 5.30 4.86 3.66 | exit status 0 | time in uptime | 723a9d1e3142e70ebc9e2941c6c7a0f4543b5ad409751fa035f86269603be1b4
343-verify-callback-test-prerequisites.log | guard_callback_shape | 20:45  1 user, load averages: 3.00 4.26 3.55 | exit status 0 | time in uptime | 3e47696f0d5901e72fb12ee350eb33c496be02ba6c565f64abe8f3b071f6df2f
344-draft-r8-packet-format.log | draft_packet_program | 20:46  1 user, load averages: 3.45 4.22 3.56 | exit status 0 | time in uptime | 6243310b5b51b1e281dbe4628d60ff8ed43d1752d9339e9f49b52b07d4e3475c
345-r3-existing-approval-contracts.log | existing_approval_assertions | 20:47  1 user, load averages: 3.49 4.07 3.56 | exit status 0 | time in uptime | 85dcd3cb562b46dfce703599fee0c808904051cecae796048e7b79d833714ecb
346-read-suite-listing-conventions.log | listing_fields | 20:48  1 user, load averages: 2.70 3.63 3.44 | exit status 0 | Sun Nov 29 20:46:04 UTC 2026, Sun Nov 29 20:50:45 UTC 2026 | 280a668cc7223f6c2c10f3e676a2e1da3213127897e84e2ddd92f0ff0bc58a97 | preceding wait 329-2a-wait.log
347-draft-suite-list-comparison.log | write_suite_comparison | 20:49  1 user, load averages: 2.41 3.52 3.40 | exit status 0 | time in uptime | a0a81abf5b8a2409fc0ee2c19af0ada48de46b4f55f0bd783c6d136184a4755f
348-verify-suite-list-reader.log | validate_listing | 20:49  1 user, load averages: 2.43 3.49 3.39 | exit status 0 | time in uptime | 6a765320a66f96a21c59a2ae9b0bcd65f7fefd3763ff89f94906c1c7d7201f4d
349-2a-test.log | break_run | 20:50  up 8 days, 12:18, 1 user, load averages: 1.88 3.12 3.26 | exit status 1 | Mon Nov 30 01:50:27 UTC 2026, Mon Nov 30 01:50:29 UTC 2026 | 7ba2875711b002551b7dfe635c5f0db1d3b3d92fbff1ad5d50bd134791a8056c | preceding wait 329-2a-wait.log
350-2a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 2a test/phase3b/m4-results.test.tsx '21=Confirmed controls change broker phase and appear in the Event Log' | 20:50  1 user, load averages: 2.21 3.17 3.27 | exit status 0 | time in uptime | 54b4e247f85856347dba750f30a560ae72411ae3759dbf84e91f8405f4d60a21
351-2a-restore.log | restore_break packages/broker/src/in-process-client.ts | 20:50  1 user, load averages: 2.21 3.17 3.27 | exit status 0 | time in uptime | 044e9d5ca9b8df5fa284f0fdb94f4b83b6bb8872b0ff142c2810f8d0c99ff12c
352-2b-previous.log | cat logs/350-2a-assertion.log | 20:50  1 user, load averages: 2.21 3.17 3.27 | exit status 0 | time in uptime | 7f92770e9744825eeeb862c5566d74ee9e24a8ffd1a11ee1a109722dcb59c74c
353-2b-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/broker/src/in-process-client.ts '        await broker.resume(commandId); ' '' 1 | 20:50  1 user, load averages: 2.21 3.17 3.27 | exit status 0 | time in uptime | 831938957967688c104e16fc62425eb971d751b82d8a3db0bcba6a9dfceeb32c
354-2b-diff.log | git -C tui diff -- packages/broker/src/in-process-client.ts | 20:50  1 user, load averages: 2.21 3.17 3.27 | exit status 0 | time in uptime | 81f4de7c4359f2908758695034b0d6ea1daa75d11d003b992d4389d9528e2c96
355-read-import-scope-gate-shapes.log | scope_gate_inputs | 20:50  1 user, load averages: 2.21 3.13 3.25 | exit status 0 | time in uptime | 6e647d92e97866da018176e1d234ddb9a065ecc3134db20b73e256451d2b7636
356-2b-runtime.log | runtime_check | 20:58  up 8 days, 12:26, 1 user, load averages: 2.68 2.50 2.83 | exit status 0 | Mon Nov 30 01:58:29 UTC 2026, Mon Nov 30 01:58:29 UTC 2026 | 42f157540bb7936cc87337ace66b528de5cf9bb311e64609ae28df1679dbff9c
357-2b-wait.log | load_window | 20:58  up 8 days, 12:26, 1 user, load averages: 2.70 2.50 2.83 | exit status 0 | time in uptime | 79b74d666ab127760c0613ebe42e862548aab6e3426845798be09b4faa8e732f
358-draft-committed-scope-checks.log | make_import_gate | 20:59  1 user, load averages: 1.78 2.29 2.73 | exit status 0 | time in uptime | 624ca877541f1a48da6dde869a0cfe6dcb697f7333e7348d383eb32dba0c969e
359-2b-test.log | break_run | 20:59  up 8 days, 12:27, 1 user, load averages: 1.73 2.26 2.72 | exit status 1 | Mon Nov 30 01:59:30 UTC 2026, Mon Nov 30 01:59:33 UTC 2026 | 5365e3b3aabca0ca938537d11d6ee49ccaab600e500db5774f0d7890386a6f52 | preceding wait 357-2b-wait.log
360-2b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 2b test/phase3b/m4-results.test.tsx '21=Confirmed controls change broker phase and appear in the Event Log' | 20:59  1 user, load averages: 1.67 2.24 2.71 | exit status 0 | time in uptime | 93ecec5d5351bef0185ddc4a8b842cae4a70513bf173086f6c8aeb45a325693c
361-2b-restore.log | restore_break packages/broker/src/in-process-client.ts | 20:59  1 user, load averages: 1.67 2.24 2.71 | exit status 0 | time in uptime | 6a2a5b2de93b04ad94c80e92f1b4724862598e2a8ab0092d3ca95f2b8f2ff346
362-2c-previous.log | cat logs/360-2b-assertion.log | 20:59  1 user, load averages: 1.67 2.24 2.71 | exit status 0 | time in uptime | 19d96e3da643384d08c9ed59778c4de5509f279beb602193021e811cc2753a9c
363-2c-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/broker/src/in-process-client.ts '        await broker.founderClose(commandId); ' '' 1 | 20:59  1 user, load averages: 1.67 2.24 2.71 | exit status 0 | time in uptime | 3795d4f64b43fdb4e86207320f00988e7cf88a8f7e1e28609418d80d019e336d
364-2c-diff.log | git -C tui diff -- packages/broker/src/in-process-client.ts | 20:59  1 user, load averages: 1.67 2.24 2.71 | exit status 0 | time in uptime | 1c6558ac62174ec21bb08b0a3be82ce6fb43ad68fb55d6812b068c3e3d5cdd30
365-check-scripted-fixture-fields.log | verify_local_selector_display | 20:59  1 user, load averages: 1.58 2.20 2.68 | exit status 0 | time in uptime | b99d3617c7d73ec8998ed3340e43457c439a609d4e6274b0ed59226118a47921
366-2c-runtime.log | runtime_check | 21:06  up 8 days, 12:33, 1 user, load averages: 4.58 7.32 5.56 | exit status 0 | Mon Nov 30 02:06:10 UTC 2026, Mon Nov 30 02:06:10 UTC 2026 | 475b84bf75ab419ff554dfc97977a329aa82859cabaa6fa91132580bd2324f04
367-2c-wait.log | load_window | 21:06  up 8 days, 12:33, 1 user, load averages: 4.30 7.21 5.54 | exit status 0 | time in uptime | 964b42e110b614cf09fca67be63ef667240c941a5ec56a1049e9db3f342ba266
368-prepare-closing-receipt-reader.log | draft_log_reader | 21:06  1 user, load averages: 5.00 6.98 5.53 | exit status 0 | time in uptime | 52786920f326bfec0893afc7fbb11b660e8b8c9237afa85e3ac3ce0e036462e8
369-inspect-ack-delivery-order.log | inspect_ack_publish_order | 21:09  1 user, load averages: 2.05 5.01 5.00 | exit status 0 | time in uptime | cb609303ac3eda8f40c96202c2f78b159df994124609b3ce24933bcec4f2ccee
370-inspect-host-fact-observer.log | facts_iterator_order | 21:10  1 user, load averages: 1.89 4.93 4.97 | exit status 0 | time in uptime | 65e0e4883a334e369641a39683191a780cc317ecd3970739944c40aae1dd0678
371-2c-test.log | break_run | 21:10  up 8 days, 12:37, 1 user, load averages: 1.74 4.84 4.94 | exit status 1 | Mon Nov 30 02:10:12 UTC 2026, Mon Nov 30 02:10:14 UTC 2026 | 5dabbd3b7711625f8e264ca3d8558bc5a48e67f721aeea2d7496d166c79ad55e | preceding wait 367-2c-wait.log
372-2c-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 2c test/phase3b/m4-results.test.tsx '21=Confirmed controls change broker phase and appear in the Event Log' | 21:10  1 user, load averages: 2.00 4.85 4.94 | exit status 0 | time in uptime | 1386d75799bcd5cdf0fca4c769e5c2b326f644583d4e5fe97f46f34c298eeae1
373-2c-restore.log | restore_break packages/broker/src/in-process-client.ts | 21:10  1 user, load averages: 2.00 4.85 4.94 | exit status 0 | time in uptime | 6b492f667b8c2565bd50c061dc744b779268beabebc24ea84d53bbd176ec7ecd
374-2d-previous.log | cat logs/372-2c-assertion.log | 21:10  1 user, load averages: 2.00 4.85 4.94 | exit status 0 | time in uptime | 65c5d533bd76e92513b6b22a167a4b1ea0766f0159b124c44c9295f9d31517f5
375-2d-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/App.tsx '<EventLog entries={state?.eventLog ?? []} />' '<EventLog entries={[]} />' 2 | 21:10  1 user, load averages: 2.00 4.85 4.94 | exit status 0 | time in uptime | e8ebcf3a5dd1d3f3353b43db7dd1ea37cec80fc50e2747c563ed6c1558771fd8
376-2d-diff.log | git -C tui diff -- apps/madbridge/src/tui/App.tsx | 21:10  1 user, load averages: 2.00 4.85 4.94 | exit status 0 | time in uptime | 3640ae2ccc4782ad9c6c05f440ed74909f3e036f671cd77d0479186de5100d7e
377-refine-r6-assertion-evidence.log | refine_finding_observations | 21:10  1 user, load averages: 1.99 4.75 4.91 | exit status 0 | time in uptime | ed463aaa4fe53d276b3d02b5724bbe731231a904c0a74162e2ffc647a54d4b0a
378-2d-runtime.log | runtime_check | 21:17  up 8 days, 12:44, 1 user, load averages: 3.24 3.59 4.20 | exit status 0 | Mon Nov 30 02:17:19 UTC 2026, Mon Nov 30 02:17:19 UTC 2026 | 1fc3ac326e3b65b639ef4fec31a1d646c55afbd717eef2a94c230ab5c976558a
379-2d-wait.log | load_window | 21:17  up 8 days, 12:44, 1 user, load averages: 3.24 3.59 4.20 | exit status 0 | time in uptime | 6b1d9716cc4d6420be4a7e6d6f71c758130c6cb5ae6fe55e1340686e8cad226e
380-verify-r5-render-conditions.log | check_decision_use_and_app_snapshot | 21:17  1 user, load averages: 3.58 3.66 4.20 | exit status 0 | time in uptime | 83886bff6fb69a1536d6034847d59e9054712e2c1a1a2548c449c2cb9f4f20c7
381-draft-changed-path-gates.log | write_path_gates | 21:18  1 user, load averages: 3.01 3.52 4.13 | exit status 0 | time in uptime | 201594a646ff83ea463559fea905588bbe4268cd7a4b625c46e565489641b069
382-2d-test.log | break_run | 21:19  up 8 days, 12:46, 1 user, load averages: 1.73 3.07 3.92 | exit status 1 | Mon Nov 30 02:19:20 UTC 2026, Mon Nov 30 02:19:22 UTC 2026 | e75e28a703819bc40f9c661737bf28bb0484f34ea602088c334f8f83e860e1b4 | preceding wait 379-2d-wait.log
383-2d-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 2d test/phase3b/m4-results.test.tsx '25=Confirmed controls change broker phase and appear in the Event Log' | 21:19  1 user, load averages: 1.67 3.04 3.91 | exit status 0 | time in uptime | 19c2514c4b30729895586ce64691f519fc78507b399c3dacf2505f2a41dfd858
384-2d-restore.log | restore_break apps/madbridge/src/tui/App.tsx | 21:19  1 user, load averages: 1.67 3.04 3.91 | exit status 0 | time in uptime | 050db46ae05b75b6015dcc1ccfbbcd8f4cbc9eea235ed620736696f8e6dbee3c
385-1d-r2-previous.log | cat logs/383-2d-assertion.log | 21:19  1 user, load averages: 1.67 3.04 3.91 | exit status 0 | time in uptime | 2537a7a803d2aae54a4c02a5a9ea9d3070659ecce220751a806e1c427584dbf1
386-1d-r2-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts 'verb === "resume" ? { ...base, kind: "session_resume" }         : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };' 'verb === "pause" ? { ...base, kind: "session_resume" }         : { ...base, kind: verb === "resume" ? "session_pause" : "session_close", reason };' 1 | 21:19  1 user, load averages: 1.67 3.04 3.91 | exit status 0 | time in uptime | c147933d1afb611ae470ac085bce43120c2753375d7c88e78642ce27155680e0
387-1d-r2-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 21:19  1 user, load averages: 1.67 3.04 3.91 | exit status 0 | time in uptime | 6f2a7f09b97f1f6c04bc58c9229ec1eb1f2b66fbad9d0560f561b974b192bb53
388-1d-r2-runtime.log | runtime_check | 21:32  up 8 days, 12:59, 1 user, load averages: 2.55 2.62 3.04 | exit status 0 | Mon Nov 30 02:32:01 UTC 2026, Mon Nov 30 02:32:01 UTC 2026 | 9b985b5ce26cac223be87678d64c25ea815b80e9bdad762a683853f5a6a0aa23
389-1d-r2-wait.log | load_window | 21:32  up 8 days, 12:59, 1 user, load averages: 2.55 2.62 3.04 | exit status 0 | time in uptime | 4073c707445f38262b02d88be97cd80829ebad9972744e1f47e8a9bcbd30f26f
390-isolate-host-ack-observations.log | separate_command_ack_history | 21:32  1 user, load averages: 1.94 2.46 2.96 | exit status 0 | time in uptime | 50d61ecb9af931e1c2bbf190faf1e74a76948425f0933ddd85835f7d085d8caf
391-verify-catalog-screen-labels.log | view_label_set | 21:32  1 user, load averages: 1.72 2.39 2.93 | exit status 0 | time in uptime | 911985ce72fbb9a420dea6e800fac55b1f86a953665c945da82d9b8c4619cbdd
392-validate-planned-types.log | types_for_new_files | 21:32  1 user, load averages: 1.53 2.33 2.90 | exit status 0 | time in uptime | ecab21f83b22da887ea0b22d0913f43d01534e65aba3375e140156f8e1398697
393-1d-r2-test.log | break_run | 21:33  up 8 days, 13 hrs, 1 user, load averages: 1.53 2.33 2.90 | exit status 1 | Mon Nov 30 02:33:03 UTC 2026, Mon Nov 30 02:33:05 UTC 2026 | e115f9befeafbf584fd7aff61d05aa5c2811fbd3c0ee6efda51490c4729571fb | preceding wait 389-1d-r2-wait.log
394-1d-r2-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 1d-r2 test/phase3b/m4-results.test.tsx '20=Confirmed controls change broker phase and appear in the Event Log' | 21:33  1 user, load averages: 2.05 2.42 2.93 | exit status 0 | time in uptime | ff15b2b5b2292d81af4e36fe8fe9d0111715e5d04f1189d13a2810bba72c0b37
395-1d-r2-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 21:33  1 user, load averages: 2.05 2.42 2.93 | exit status 0 | time in uptime | fc0d7265bc2aa911972d7ab2c7d7ad6de8cfb2c215bdbc8073d47a507463f429
396-3a-previous.log | cat logs/394-1d-r2-assertion.log | 21:33  1 user, load averages: 2.05 2.42 2.93 | exit status 0 | time in uptime | e309624fa9e2a470fdb201d7eafe502a257ed5d75615453557469f39778c1ad8
397-3a-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts '      this.show(result.ok ? hint' '      if (!result.ok) await this.client.request(command);       this.show(result.ok ? hint' 1 | 21:33  1 user, load averages: 2.05 2.42 2.93 | exit status 0 | time in uptime | 4c2f04fa16f8c1197ed63c2c52da59e3234b30f3704073e0605cc693743facfa
398-3a-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 21:33  1 user, load averages: 2.05 2.42 2.93 | exit status 0 | time in uptime | a43b0bbe6545a0e0d5ab93ad523704b40c2baa0684775619e7563ae85c1232d6
399-3a-runtime.log | runtime_check | 21:37  up 8 days, 13:05, 1 user, load averages: 2.70 2.87 2.99 | exit status 0 | Mon Nov 30 02:37:35 UTC 2026, Mon Nov 30 02:37:36 UTC 2026 | e208a84642c754035adad2295bc2054d627299e67abea86c9a6e122807b684c9
400-3a-wait.log | load_window | 21:37  up 8 days, 13:05, 1 user, load averages: 2.70 2.87 2.99 | exit status 0 | time in uptime | 0eeed92ead3d59e406db951fc49d487a4a6548e05ef9ee35b5f84aadd65bbcf3
401-align-declined-break-assertions.log | align_founder_assertion_lines | 21:38  1 user, load averages: 2.24 2.75 2.94 | exit status 0 | time in uptime | bc3b045540d600eec439cbebe31cfc3158a74509a457d710782940ab4eff6868
402-check-test-boundary-types.log | show_target_type_declarations | 21:38  1 user, load averages: 2.44 2.77 2.95 | exit status 0 | time in uptime | 45964a4ba0392d26040f38ad984f403dcf0310e9c800c37719c06b93bb544cbb
403-3a-test.log | break_run | 21:39  up 8 days, 13:07, 1 user, load averages: 1.87 2.55 2.85 | exit status 1 | Mon Nov 30 02:39:37 UTC 2026, Mon Nov 30 02:39:39 UTC 2026 | a7e8774fb80c1d3437bcafd824ba8f7a82e24f0b229cc5993300283de585464a | preceding wait 400-3a-wait.log
404-3a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 3a test/phase3b/m4-results.test.tsx '59=Pending, refused and rejected controls show their outcomes without retry' | 21:39  1 user, load averages: 1.87 2.55 2.85 | exit status 0 | time in uptime | d98c6197263afab1a48e549799edf606dbbe8bc5035cba3878e0a6dbb5d8b324
405-3a-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 21:39  1 user, load averages: 1.87 2.55 2.85 | exit status 0 | time in uptime | 854e249ecbc318c0cd6b471c8600830ad7e1ce38f1c1a6bb83a519264224f72f
406-3b-previous.log | cat logs/404-3a-assertion.log | 21:39  1 user, load averages: 1.87 2.55 2.85 | exit status 0 | time in uptime | 9ce2989822386c858827a24b557af25d31737c307084f5d78aa61aadc84ebebc
407-3b-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts 'this.show(result.ok ? hint : result.error.replaceAll("_", " ").toUpperCase());' 'this.show(hint);' 1 | 21:39  1 user, load averages: 1.87 2.55 2.85 | exit status 0 | time in uptime | 4ff2e9f737a1cb61980b1e43174a78dd74938cf31c0bb3a81bf0b40195e66a90
408-3b-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 21:39  1 user, load averages: 1.87 2.55 2.85 | exit status 0 | time in uptime | 8d2688a8fbaa26f544a6713dab5d15cee599607cafdaa64792537659bcd86665
409-3b-runtime.log | runtime_check | 21:43  up 8 days, 13:10, 1 user, load averages: 2.86 2.83 2.90 | exit status 0 | Mon Nov 30 02:43:16 UTC 2026, Mon Nov 30 02:43:16 UTC 2026 | d81ee9f741bdfec6cbf6222e51a20aefe37acf52e23b536276855d6b3e3637ed
410-3b-wait.log | load_window | 21:43  up 8 days, 13:10, 1 user, load averages: 2.71 2.80 2.89 | exit status 0 | time in uptime | 59194d8c5a72e94a30a2f752b9a96836f6718027fada24fc5d1acff56e1597bc
411-inspect-immutable-record-shapes.log | version_and_catalog_shapes | 21:43  1 user, load averages: 2.68 2.79 2.89 | exit status 0 | time in uptime | 1d3b96944a831703115c9bbcb1ae7ef99c55eeeb37bdb07a9cd44450afe70291
412-inspect-envelope-list-type.log | git -C tui grep -nE 'readonly executions:|interface OmpModelInfo|readonly (selector|name|provider|id):' HEAD -- apps/madbridge/src/tui/omp-catalog.ts packages/protocol/src/task-envelope.ts | 21:43  1 user, load averages: 2.63 2.78 2.88 | exit status 0 | time in uptime | a6e7e465c8cd4582c504ad9b8e781b110ec4f5953fe84e0aeba3470e5d0d21d0
413-prepare-evidence-and-closing-messages.log | later_messages | 21:43  1 user, load averages: 2.78 2.80 2.89 | exit status 0 | time in uptime | 1e3eef39aee3d9e850767a1950b1d5d8116080e1085da558c4c8f32401e32efb
414-bind-writer-result-observer.log | adjust_writes | 21:45  1 user, load averages: 2.38 2.73 2.86 | exit status 0 | time in uptime | 37179b002e2c072f57858e40b5898936a684dbbe600892ce345f69d0309de00d
415-narrow-seam-gate-to-imports.log | refine_seam_gate | 21:47  1 user, load averages: 2.25 2.64 2.81 | exit status 0 | time in uptime | 5159acfd7cf9fd52647beb4eb32af31812d6f153aaf90c2905c43f79f75b05c1
416-active-r2-load-window.log | show_active_break_wait | 21:52  1 user, load averages: 3.03 4.76 3.88 | exit status 0 | time in uptime | 8f281c826474d6298559de4b31bf6c3b13beee5ac5859d0c004c07d7b8cde992
417-3b-test.log | break_run | 21:53  up 8 days, 13:21, 1 user, load averages: 1.95 4.15 3.71 | exit status 1 | Mon Nov 30 02:53:49 UTC 2026, Mon Nov 30 02:53:50 UTC 2026 | 2728392946cb3aa5343e51994a0a8e2e64285523a02709bb64ca271a2b9b1e3c | preceding wait 410-3b-wait.log
418-3b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 3b test/phase3b/m4-results.test.tsx '62=Pending, refused and rejected controls show their outcomes without retry' | 21:53  1 user, load averages: 1.95 4.15 3.71 | exit status 0 | time in uptime | dd163fc5b22b8420915100a82bff2eb454ece6da5ef005c3743172e719ba7bb3
419-3b-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 21:53  1 user, load averages: 1.95 4.15 3.71 | exit status 0 | time in uptime | 7a336b5524ddea2a3e885a841e00ecb7b19eee8a93fb84f7be1f3c55f2263da3
420-3c-previous.log | cat logs/418-3b-assertion.log | 21:53  1 user, load averages: 1.95 4.15 3.71 | exit status 0 | time in uptime | c325d5fd7d19b606be2b15fdc1101de7f41bf278e1670d9f198e81fc90bed904
421-3c-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts 'this.show(requested ? "NO RESULT" : "HOST UNAVAILABLE");' 'this.show(requested ? hint : "HOST UNAVAILABLE");' 1 | 21:53  1 user, load averages: 1.95 4.15 3.71 | exit status 0 | time in uptime | 2014a27a2c2d57b3d577942a93e0c1dfa5c770ae2c604872b67ae0b4c4ba9924
422-3c-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 21:53  1 user, load averages: 1.95 4.15 3.71 | exit status 0 | time in uptime | ff1868273627c73b9f3307410a8267218047ca576420f6a62555cfc0063b0919
423-3c-runtime.log | runtime_check | 21:53  up 8 days, 13:21, 1 user, load averages: 1.95 4.11 3.70 | exit status 0 | Mon Nov 30 02:53:55 UTC 2026, Mon Nov 30 02:53:56 UTC 2026 | dae9a2fb4b86a8e134fee4ad25df205a4cb80a99e61c810de4977d35d99c989c
424-3c-wait.log | load_window | 21:53  up 8 days, 13:21, 1 user, load averages: 1.95 4.11 3.70 | exit status 0 | time in uptime | d29ffd8c61fb96ec48b03142eef2bac40a3f17046b8e17dd138aa036c052edb5
425-3c-test.log | break_run | 21:53  up 8 days, 13:21, 1 user, load averages: 1.95 4.11 3.70 | exit status 1 | Mon Nov 30 02:53:57 UTC 2026, Mon Nov 30 02:53:58 UTC 2026 | a2a9ac168800b7d791cbd67a21608886dd1b67a3cbb82a18f4ecbf35b2c6d8c9 | preceding wait 424-3c-wait.log
426-3c-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 3c test/phase3b/m4-results.test.tsx '62=Pending, refused and rejected controls show their outcomes without retry' | 21:53  1 user, load averages: 1.96 4.07 3.69 | exit status 0 | time in uptime | 6fdfb7a92eed0025bc1fdfae0e921067d273f86f0f9d6c9cb4fdacbc6974024f
427-3c-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 21:53  1 user, load averages: 1.96 4.07 3.69 | exit status 0 | time in uptime | 8548519798d4529cd23562f28e3eb773695f477e7f3c27339dce7b02488e690b
428-3d-previous.log | cat logs/426-3c-assertion.log | 21:53  1 user, load averages: 1.96 4.07 3.69 | exit status 0 | time in uptime | a92abe1818ad6270a08de114f9886e06ebd48dae3fd17840bd43887284406af2
429-3d-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/session-control.ts '      this.show(verb.toUpperCase() + " SENT"); ' '' 1 | 21:53  1 user, load averages: 1.96 4.07 3.69 | exit status 0 | time in uptime | 280db5519906a1fcc41fef06a2d6513f6a9a7a3b31030ca9262fa93e5bef82b8
430-3d-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/session-control.ts | 21:53  1 user, load averages: 1.96 4.07 3.69 | exit status 0 | time in uptime | bad95d8d3baca423e293eeea2d58aaab4529bbc88a8d66deb8f40ef13e2b17c6
431-3d-runtime.log | runtime_check | 21:54  up 8 days, 13:21, 1 user, load averages: 1.96 4.07 3.69 | exit status 0 | Mon Nov 30 02:54:00 UTC 2026, Mon Nov 30 02:54:00 UTC 2026 | ab981b359d8a9d39baa04733ab1a33f6ec862c7df159df6846b720f1273c3c19
432-3d-wait.log | load_window | 21:54  up 8 days, 13:21, 1 user, load averages: 1.96 4.07 3.69 | exit status 0 | time in uptime | 8528c5ff1c1031faee56e2e38e99ac1d1419d4b8173ab3e1837ee82bd56ea6bc
433-3d-test.log | break_run | 21:54  up 8 days, 13:21, 1 user, load averages: 1.96 4.07 3.69 | exit status 1 | Mon Nov 30 02:54:01 UTC 2026, Mon Nov 30 02:54:02 UTC 2026 | 4e6eb74e04db54a9b077bddfcbdd13d14694f33c76ea8a385d5a95172160f94e | preceding wait 432-3d-wait.log
434-3d-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 3d test/phase3b/m4-results.test.tsx '51=Pending, refused and rejected controls show their outcomes without retry' | 21:54  1 user, load averages: 1.96 4.07 3.69 | exit status 0 | time in uptime | c2656e48b934a5a9084cbdbc510a1d5a545109d686b04b32019c63702fa1435e
435-3d-restore.log | restore_break apps/madbridge/src/tui/live/session-control.ts | 21:54  1 user, load averages: 1.96 4.07 3.69 | exit status 0 | time in uptime | 5904b41b234d27718e93b23237962be117f9f3874eb4d3bb7cbdb9303d777cc4
436-r3-approval-dispatch.log | r3_change | 21:54  1 user, load averages: 1.75 3.92 3.64 | exit status 0 | time in uptime | 851a9826d676bbe90905f9c321dd2465fc0d1782a00b15d95b228b642085735b
437-r3-message-check.log | check_message /private/tmp/m4-work.805uSqGK/r3.txt | 21:54  1 user, load averages: 1.75 3.92 3.64 | exit status 0 | time in uptime | 5776dcef2942ed3c10d1e885c87a3f687f2a0ba0efee71d2f9f60a7ea9c4cc5d
438-r3-runtime.log | r3_runtime | 21:54  up 8 days, 13:22, 1 user, load averages: 1.92 3.75 3.59 | exit status 0 | Mon Nov 30 02:54:45 UTC 2026, Mon Nov 30 02:54:46 UTC 2026 | 726d3b832e63ee89d40d1506f1a353e052bcd5aae092f54c745d80cdc2420ed4
439-r3-wait.log | load_window | 21:54  up 8 days, 13:22, 1 user, load averages: 1.92 3.75 3.59 | exit status 0 | time in uptime | 6080fbe33590397c5653c53281fda88663804e1d535bd870836740710ce36846
440-r3-test.log | r3_test | 21:54  up 8 days, 13:22, 1 user, load averages: 1.92 3.75 3.59 | exit status 0 | Mon Nov 30 02:54:47 UTC 2026, Mon Nov 30 02:54:47 UTC 2026 | 41373351c0925d04b2acea6e71a994af2682182efdee9493c3eeb632eefb5625 | preceding wait 439-r3-wait.log
441-r3-tsc.log | r3_typecheck | 21:54  up 8 days, 13:22, 1 user, load averages: 1.92 3.75 3.59 | exit status 0 | Mon Nov 30 02:54:48 UTC 2026, Mon Nov 30 02:54:52 UTC 2026 | 677fb7d902e43513cd6e7c30d9185b4e19ca5d84d3c68d5ce0a3f56e8cfd118e
442-prepare-r3-break-targets.log | verify_r4_draft_inventory | 21:54  1 user, load averages: 1.78 3.66 3.56 | exit status 0 | time in uptime | fc20b30fe945292cdb3188f1723e76d2edf91103916f3c5d327ef332bb340cc7
443-r3-stage.log | git -C tui add packages/broker/src/in-process-client.ts test/phase3b/m4-approval.ts test/phase3b/m4-approval.test.ts | 21:55  1 user, load averages: 1.69 3.55 3.52 | exit status 0 | time in uptime | e60dd076866843a590d2c42fd3cb314764461d6e8ab4943290b2d4f3d8726a67
444-r3-staged-diff-check.log | git -C tui diff --cached --check | 21:55  1 user, load averages: 1.69 3.55 3.52 | exit status 0 | time in uptime | 4bd11290bc3cbbba9a85108407391db03b81569e1adfc5a08767673da4c6ace8
445-r3-commit.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/r3.txt | 21:55  1 user, load averages: 1.69 3.55 3.52 | exit status 0 | time in uptime | 0bf5ff93ab69f5499b066ce87b01a21a815d75fc01b16710dc4d74b3a569ce8e
446-r3-head.log | git -C tui log -1 '--format=%H %P %s' | 21:55  1 user, load averages: 1.69 3.55 3.52 | exit status 0 | time in uptime | 5992a269a288d048ec42be5d68688a1598b7763a2aa9888fb8dc8c4ad49d9ee8
447-4a-previous.log | cat logs/434-3d-assertion.log | 21:55  1 user, load averages: 1.66 3.39 3.46 | exit status 0 | time in uptime | b6decac61f3813a00e1c953353cc33efdba2727438be95ad3a95b3c8299a2137
448-4a-change.log | change | 21:55  1 user, load averages: 1.66 3.39 3.46 | exit status 0 | time in uptime | 5b0d32025b5a225c95df9fce6221e74df322aa08f30695efba2d7d2922981dce
449-4a-diff.log | git -C tui diff -- packages/broker/src/in-process-client.ts | 21:55  1 user, load averages: 1.66 3.39 3.46 | exit status 0 | time in uptime | bf2a4683a8da8e534127a89bea1a64156e5abe3613165984d0c0abdbd2e65d6a
450-4a-runtime.log | runtime_check | 21:57  up 8 days, 13:25, 1 user, load averages: 1.61 2.73 3.18 | exit status 0 | Mon Nov 30 02:57:56 UTC 2026, Mon Nov 30 02:57:56 UTC 2026 | d09c72e601f1129293ae8555c985697be9545f2d0bebabf1a712b787bbe5654d
451-confirm-r4-test-prerequisites.log | confirm_r4_types | 21:58  1 user, load averages: 1.67 2.71 3.16 | exit status 0 | time in uptime | 445743866e8f5e1a52e893afb7caa1ac983cf859959d3ccc7942ee0f999d2795
452-4a-wait.log | load_window | 21:58  up 8 days, 13:25, 1 user, load averages: 1.61 2.68 3.15 | exit status 0 | time in uptime | ca5eca0a589c0b7a23cb15a26855c0815df83acf82de6048644f2106cd304fe9
453-4a-test.log | break_run | 21:58  up 8 days, 13:25, 1 user, load averages: 1.61 2.68 3.15 | exit status 1 | Mon Nov 30 02:58:11 UTC 2026, Mon Nov 30 02:58:12 UTC 2026 | 8f80448970890544317205cc5a14d2a804e7e5729d1b28307201cf67a607e071 | preceding wait 452-4a-wait.log
454-4a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 4a test/phase3b/m4-approval.test.ts '7=A legal missing approval writes no ledger row and earlier refusals keep their code' | 21:58  1 user, load averages: 1.61 2.68 3.15 | exit status 0 | time in uptime | a3077cde9197756eb7d805ed109ee73f8e8007d18269cc830a4d7aad86af5592
455-4a-restore.log | restore_break packages/broker/src/in-process-client.ts | 21:58  1 user, load averages: 1.61 2.68 3.15 | exit status 0 | time in uptime | f6ee476d891f515baba3e51c28f67f9293a7e3b9f807eea65d4fcd3be8d5fe04
456-4b-previous.log | cat logs/454-4a-assertion.log | 21:58  1 user, load averages: 1.61 2.68 3.15 | exit status 0 | time in uptime | 4fd9ec632f231fea9750560d3d06c28988bcf69659597c8b0855b7d46b5e3fff
457-4b-change.log | change | 21:58  1 user, load averages: 1.61 2.68 3.15 | exit status 0 | time in uptime | e2ebcca59353bd8cea42bb7728d9a0f02af472f4bce5feebed0fdb995efc91c2
458-4b-diff.log | git -C tui diff -- packages/broker/src/in-process-client.ts | 21:58  1 user, load averages: 1.61 2.68 3.15 | exit status 0 | time in uptime | 844587a1d8f60adcfe2d2c2dfaede973845bf5a5c585243381c02ed20bf561bb
459-4b-runtime.log | runtime_check | 21:58  up 8 days, 13:25, 1 user, load averages: 1.61 2.68 3.15 | exit status 0 | Mon Nov 30 02:58:13 UTC 2026, Mon Nov 30 02:58:14 UTC 2026 | f1454adec2cbcc6a4698d6d29762008b9fc7d5256bb4462db8f544eb1f51bcf2
460-4b-wait.log | load_window | 21:58  up 8 days, 13:25, 1 user, load averages: 1.61 2.68 3.15 | exit status 0 | time in uptime | ca5eca0a589c0b7a23cb15a26855c0815df83acf82de6048644f2106cd304fe9
461-4b-test.log | break_run | 21:58  up 8 days, 13:25, 1 user, load averages: 1.61 2.68 3.15 | exit status 1 | Mon Nov 30 02:58:15 UTC 2026, Mon Nov 30 02:58:15 UTC 2026 | 0d3d5c21327735a5da97d1ddeae3daff64e8cb9a6c13846ec7813dc3e566826b | preceding wait 460-4b-wait.log
462-4b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 4b test/phase3b/m4-approval.test.ts '9=A legal missing approval writes no ledger row and earlier refusals keep their code' | 21:58  1 user, load averages: 1.96 2.73 3.17 | exit status 0 | time in uptime | 67c4b425765a335f49e2ce5ac8e6a7abb26e20b4d6fa827623f7e118d1326a3f
463-4b-restore.log | restore_break packages/broker/src/in-process-client.ts | 21:58  1 user, load averages: 1.96 2.73 3.17 | exit status 0 | time in uptime | 77699a1a010be510138d1123e3ac3d75cb3e76b102b3123e6feaa88f5c5b7a3b
464-4c-previous.log | cat logs/462-4b-assertion.log | 21:58  1 user, load averages: 1.96 2.73 3.17 | exit status 0 | time in uptime | f110d8910e9138a13464dd4b70bf80e248c09cd9aed0d333b655942cfddf4f4e
465-4c-change.log | change | 21:58  1 user, load averages: 1.96 2.73 3.17 | exit status 0 | time in uptime | 9fba768443b86dd5bcc2c86b01006eaec4afb8c1a235427ec8e6f66d5c440f4c
466-4c-diff.log | git -C tui diff -- packages/broker/src/in-process-client.ts | 21:58  1 user, load averages: 1.96 2.73 3.17 | exit status 0 | time in uptime | 825278f5ec96b14ba46f0f96e7b6ebf604b40980377b0cfe1a126d777529bc02
467-4c-runtime.log | runtime_check | 21:58  up 8 days, 13:25, 1 user, load averages: 1.96 2.73 3.17 | exit status 0 | Mon Nov 30 02:58:17 UTC 2026, Mon Nov 30 02:58:17 UTC 2026 | 52c813ce7e263415bf1300029204ee0cbc099ea85885d57e55ce7dd35efcd5dc
468-4c-wait.log | load_window | 21:58  up 8 days, 13:25, 1 user, load averages: 1.96 2.73 3.17 | exit status 0 | time in uptime | 93f93e3b2421dbfd57084e9f563bbb70f94dc41de17a3fe5f44df552f238f8ad
469-4c-test.log | break_run | 21:58  up 8 days, 13:25, 1 user, load averages: 1.96 2.73 3.17 | exit status 1 | Mon Nov 30 02:58:18 UTC 2026, Mon Nov 30 02:58:19 UTC 2026 | fefc210aa9dd6f1aac9d69311fa7a4cdc65e2a15add9723a4dbb7341c3cd9197 | preceding wait 468-4c-wait.log
470-4c-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 4c test/phase3b/m4-approval.test.ts '8=A legal missing approval writes no ledger row and earlier refusals keep their code' | 21:58  1 user, load averages: 1.96 2.73 3.17 | exit status 0 | time in uptime | 72eebf425b3b044571570ae3d9cb8b81d4d2ccc3a9999b583d9a581854713712
471-4c-restore.log | restore_break packages/broker/src/in-process-client.ts | 21:58  1 user, load averages: 1.96 2.73 3.17 | exit status 0 | time in uptime | 77699a1a010be510138d1123e3ac3d75cb3e76b102b3123e6feaa88f5c5b7a3b
472-r4-runtime-observations.log | r4_files_into_tree | 21:58  1 user, load averages: 1.92 2.66 3.13 | exit status 0 | time in uptime | 1c7e557d873a556c58435e3a6016f40403e233a0c998d887c10d15be91751b13
473-r4-message-check.log | check_message /private/tmp/m4-work.805uSqGK/r4.txt | 21:58  1 user, load averages: 1.92 2.66 3.13 | exit status 0 | time in uptime | 2cb5389757b26670cd6c9ec3664f1e991ba844d285ad4ffbec5986d209db51b2
474-r4-runtime.log | runtime_check | 21:59  up 8 days, 13:26, 1 user, load averages: 1.66 2.55 3.08 | exit status 0 | Mon Nov 30 02:59:01 UTC 2026, Mon Nov 30 02:59:02 UTC 2026 | d6f786c2a2a2d4296ae2ffdf4d3ac90fabbb81368ffb6ee9f9a47f0d122094d3
475-r4-tsc.log | r4_typecheck | 21:59  up 8 days, 13:26, 1 user, load averages: 1.66 2.55 3.08 | exit status 0 | Mon Nov 30 02:59:03 UTC 2026, Mon Nov 30 02:59:07 UTC 2026 | f3c4dfbc5b47bda18479781c9cf845c9a12171c3f69df4c0d6649f2d39c454e3
476-r4-wait.log | load_window | 21:59  up 8 days, 13:26, 1 user, load averages: 1.93 2.59 3.09 | exit status 0 | time in uptime | e6c87f251851b5f1a4aed337b9db609213a6806f3966b75b0bcb3504fda8866d
477-r4-test.log | r4_test | 21:59  up 8 days, 13:26, 1 user, load averages: 1.93 2.59 3.09 | exit status 1 | Mon Nov 30 02:59:08 UTC 2026, Mon Nov 30 03:00:13 UTC 2026 | 40538ae1bddce19ba6c177efffc242629768e4668e7c5b03ce0ec94ba373a086 | preceding wait 476-r4-wait.log
478-r4-assertion-locations.log | read_r4_assertions | 21:59  1 user, load averages: 1.88 2.54 3.06 | exit status 0 | time in uptime | d11bfc11c59a2aac402b06b1f1ef4a53c1a143c4f2763642b2cf65b45edf0210
479-r4-test-progress.log | check_r4_progress | 21:59  1 user, load averages: 1.89 2.53 3.05 | exit status 0 | time in uptime | c741ffc8d225aa812309ea0562c50b61a21fe4ed864aba1880d61462e06cdf6c
480-r4-record-timestamp-cause.log | r4_issue | 21:59  1 user, load averages: 2.06 2.55 3.06 | exit status 0 | time in uptime | 658f67f6371857edc3e0618c2c668a959b5c0e64ba6b94cf7c215219ac1bdc18
481-r4-fix-record-horizon.log | r4_fix_fixture | 22:00  1 user, load averages: 2.00 2.44 2.98 | exit status 0 | time in uptime | 4599291692f3d799befaaa4aa9cf78008b8f12d338587e41aeeb87a138babc03
482-r4-corrected-wait.log | load_window | 22:00  up 8 days, 13:28, 1 user, load averages: 2.47 2.52 3.00 | exit status 0 | time in uptime | a181ba9d42accff9c6d751241fcbb6e16194609ca13f890e8e2339a8ce6ebd89
483-r4-guard-and-assertion-map.log | r4_remaining_sources | 22:02  1 user, load averages: 2.11 2.43 2.92 | exit status 0 | time in uptime | 58a5099db3cac89064c4a9abb0d21c1d9064f70837f61e8e67bd029e8a8be4cd
484-classify-eligibility-outcome.log | eligibility_downstream | 22:02  1 user, load averages: 2.25 2.45 2.91 | exit status 1 | time in uptime | 44da53f9bf21420cbbff2e66e124febd78cff1fd8f0dbc62254cf16a8605a550
485-r4-delivery-breaks.log | record_delivery_breaks | 22:02  1 user, load averages: 2.10 2.40 2.89 | exit status 0 | time in uptime | 071c9ddaf3172af42849a0059bee12eebf0de123c888fc2e28de19aeee3da36a
486-add-command-titles-to-run-receipts.log | prepare_named_log | 22:03  1 user, load averages: 2.05 2.34 2.83 | exit status 0 | time in uptime | 57295f338f767dd003625040f171062fc61e17f35d22c3bcd1a21044d098d9e2
487-r4-corrected-test.log | r4_corrected | 22:04  up 8 days, 13:31, 1 user, load averages: 1.95 2.29 2.80 | exit status 0 | Mon Nov 30 03:04:21 UTC 2026, Mon Nov 30 03:05:27 UTC 2026 | da9e0be9445b58cf5c689069ab48d53a8ceeb8a3a09905d12dbc6299c46dc51d | preceding wait 482-r4-corrected-wait.log
488-r4-stage.log | git -C tui add test/phase3b/m4-admission.ts test/phase3b/m4-admission.test.ts test/phase3b/m4-barrier.ts test/phase3b/m4-barrier.test.ts test/phase3b/m4-deadline.test.ts test/phase3b/m4-export.ts test/phase3b/m4-export-child.ts test/phase3b/m4-export.test.ts test/phase3b/m4-identity.test.ts test/phase3b/m4-runtime.ts test/phase3b/m4-stand-in.ts test/phase3b/m4-writer.ts test/phase3b/m4-writer.test.tsx | 22:05  1 user, load averages: 1.92 2.21 2.72 | exit status 0 | time in uptime | 5cbfe4bc526395389aca295699914e0b4457f74e895d5deb9184d4ebf9dec32e
489-r4-staged-diff-check.log | git -C tui diff --cached --check | 22:05  1 user, load averages: 1.92 2.21 2.72 | exit status 0 | time in uptime | 15164d1e0dcb4b97e38ac586fe99d41be1931c7ea2d932c6e92d0e1b476a8e9d
490-r4-commit.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/r4.txt | 22:05  1 user, load averages: 1.92 2.21 2.72 | exit status 0 | time in uptime | 2488ff54cb4a63e221bf0a0e458e1a9d6dce1415a5b76980f6d897f3ce6aa6f6
491-r4-head.log | git -C tui log -1 '--format=%H %P %s' | 22:05  1 user, load averages: 1.92 2.21 2.72 | exit status 0 | time in uptime | eef29297383334c5d05d28d36660c75b4f713f5204a6602992cee8ceeb2a8cde
492-6.4-previous.log | cat logs/470-4c-assertion.log | 22:06  1 user, load averages: 1.67 2.07 2.63 | exit status 0 | time in uptime | b8e8cbef5c0b48def5b8cf57bf8700c9c84e395b2abb9d9225ac8fe83ebd143d
493-6.4-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/composition.ts '      return failed(built.failedStep, built.detail);' '      return { exitCode: 0, close: async () => {} };' | 22:06  1 user, load averages: 1.67 2.07 2.63 | exit status 0 | time in uptime | 32fe4311160bd1bc06b47bbff30e1f398cc2c1e867b724c4cddd39437a702c2b
494-6.4-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/composition.ts | 22:06  1 user, load averages: 1.67 2.07 2.63 | exit status 0 | time in uptime | 50eb63433b19ebd40ce0502813d81e82f8c8d30af1fd4b0fc1266c5d43df1594
495-6.4-runtime.log | command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun -e 'process.stdout.write(Bun.revision)' | 22:06  up 8 days, 13:34, 1 user, load averages: 1.70 2.07 2.63 | exit status 0 | Mon Nov 30 03:06:45 UTC 2026, Mon Nov 30 03:06:46 UTC 2026 | 56ff8112dd0bbf7f4658c0eb70ba118698feb12258d282ece17fa1ea768d1563
496-6.4-wait.log | load_window | 22:08  up 8 days, 13:36, 1 user, load averages: 1.36 1.80 2.45 | exit status 0 | time in uptime | ce9d351187cbc39354fc4d64baa4b6bc65d5b47a54c92f4043861c7379f224d9
497-6.4-test.log | bun test test/phase3b/m4-barrier.test.ts | 22:08  up 8 days, 13:36, 1 user, load averages: 1.36 1.80 2.45 | exit status 1 | Mon Nov 30 03:08:42 UTC 2026, Mon Nov 30 03:08:43 UTC 2026 | ca685250a7be2a75fa8e4dff5683c44f8e44ef47817ad69584b8d0bc83f22541 | preceding wait 496-6.4-wait.log
498-6.4-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.4 test/phase3b/m4-barrier.test.ts '6=A failed build barrier names its component and presents no TUI' | 22:08  1 user, load averages: 1.36 1.80 2.45 | exit status 0 | time in uptime | 00ccdef35dfd3156051cc2546adcbe2a079f80ff1159d54bd8e38c27aff7f8d8
499-6.4-restore.log | restore_break apps/madbridge/src/tui/live/composition.ts | 22:08  1 user, load averages: 1.36 1.80 2.45 | exit status 0 | time in uptime | d3148e456559772b79e1839d7d4b341b1d93ca82a4985ea3de809ebdbc0968e7
500-6.7a-previous.log | cat logs/498-6.4-assertion.log | 22:08  1 user, load averages: 1.36 1.80 2.45 | exit status 0 | time in uptime | f0ff8df0ed7cc7a19b451725cfbbbc5e6f0df1ef12301128f5f7245d7a1c9ef9
501-6.7a-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/adapter-madv-surface/src/index.ts '      if (typeof value.response_model !== "string" || value.response_model.length === 0) { this.fail("identity_unavailable", "model_field_absent"); return; } ' '' | 22:08  1 user, load averages: 1.36 1.80 2.45 | exit status 0 | time in uptime | d35d1a51524637d406f4de36dde077fe66e1deaa90d913842c0eebbd2490b3f9
502-6.7a-diff.log | git -C tui diff -- packages/adapter-madv-surface/src/index.ts | 22:08  1 user, load averages: 1.36 1.80 2.45 | exit status 0 | time in uptime | 5eb0bf666b486fca5cdd4a79b81a4c9c4b61f8ab21510f4d87c3bd0fe373cb2b
503-6.7a-runtime.log | command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun -e 'process.stdout.write(Bun.revision)' | 22:08  up 8 days, 13:36, 1 user, load averages: 1.25 1.77 2.43 | exit status 0 | Mon Nov 30 03:08:44 UTC 2026, Mon Nov 30 03:08:45 UTC 2026 | bd54ad9f8bd96bd60c9e3e5a0286db1c832ee24b25a997c7d74fc60d88682d5f
504-6.7a-wait.log | load_window | 22:08  up 8 days, 13:36, 1 user, load averages: 1.25 1.77 2.43 | exit status 0 | time in uptime | 51afd2eaac976534b2636c4cf86dad54e77f9dd835831d0bc1df73a9e4350cc5
505-6.7a-test.log | bun test test/phase3b/m4-identity.test.ts | 22:08  up 8 days, 13:36, 1 user, load averages: 1.25 1.77 2.43 | exit status 1 | Mon Nov 30 03:08:46 UTC 2026, Mon Nov 30 03:08:49 UTC 2026 | b8781fc427cc859e5f8482676f4419e623c77fefb12e2c9e2c554273bd3d2594 | preceding wait 504-6.7a-wait.log
506-6.7a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.7a test/phase3b/m4-identity.test.ts '12=madv-surface interrupts before tools for missing model' | 22:08  1 user, load averages: 1.31 1.77 2.43 | exit status 0 | time in uptime | f841a4d9a3afd1f11082869ac5ba4d84261707cddbda6de538829677271e9dbf
507-6.7a-restore.log | restore_break packages/adapter-madv-surface/src/index.ts | 22:08  1 user, load averages: 1.31 1.77 2.43 | exit status 0 | time in uptime | 45858649515d07d2e333bed77bc17c13342d5edc38d7b8f157ba98c4a8d11b22
508-6.7b-previous.log | cat logs/506-6.7a-assertion.log | 22:08  1 user, load averages: 1.31 1.77 2.43 | exit status 0 | time in uptime | 98963dfeccdc73d3c08dbbc1c84dcbf0943ac4e40289509bb6c50e7c2b890092
509-6.7b-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/adapter-madv-surface/src/index.ts '      if (/claude|anthropic/i.test(value.response_model)) { this.fail("model_refused", "anthropic_model"); return; } ' '' | 22:08  1 user, load averages: 1.31 1.77 2.43 | exit status 0 | time in uptime | 91090dc362666971a767692c26a79580c6496c349ce4dd77fe0fdebc5d2926e7
510-6.7b-diff.log | git -C tui diff -- packages/adapter-madv-surface/src/index.ts | 22:08  1 user, load averages: 1.31 1.77 2.43 | exit status 0 | time in uptime | 63a0b27f7eef7f866237573f7cdd26766a978906480d78314aee0c66ed9d4038
511-6.7b-runtime.log | command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun -e 'process.stdout.write(Bun.revision)' | 22:08  up 8 days, 13:36, 1 user, load averages: 1.31 1.77 2.43 | exit status 0 | Mon Nov 30 03:08:50 UTC 2026, Mon Nov 30 03:08:51 UTC 2026 | aa336014ab86af26ca409b9e93473749585c9f97e79028e1fc5d28f0c5a8e2eb
512-resume-progress.log | m4_progress | 22:08  1 user, load averages: 1.31 1.77 2.43 | exit status 0 | time in uptime | 28946b5950aa2262ceb8e3aba3210f4279c95533e48352eb71593556601e293e
513-6.7b-wait.log | load_window | 22:08  up 8 days, 13:36, 1 user, load averages: 1.31 1.77 2.43 | exit status 0 | time in uptime | db0bd3656a38f8ad4e6d8bed3993a313cef56a3409d1428317fe108da744449a
514-6.7b-test.log | bun test test/phase3b/m4-identity.test.ts | 22:08  up 8 days, 13:36, 1 user, load averages: 1.31 1.77 2.43 | exit status 1 | Mon Nov 30 03:08:52 UTC 2026, Mon Nov 30 03:08:55 UTC 2026 | 6e9cd25fc8dffe2fabca026292059a49bb00fef4d1b80d59cc3486a6c52d6aeb | preceding wait 513-6.7b-wait.log
515-6.7b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.7b test/phase3b/m4-identity.test.ts '12=madv-surface interrupts before tools for Anthropic model' | 22:08  1 user, load averages: 1.60 1.82 2.44 | exit status 0 | time in uptime | 1518ec2bc2f2aaaa4619cd5438a3c6501dee2b515fb562d534e163c6ebe8edd4
516-6.7b-restore.log | restore_break packages/adapter-madv-surface/src/index.ts | 22:08  1 user, load averages: 1.60 1.82 2.44 | exit status 0 | time in uptime | 8b2ac9c18467923c91f44ba31c311ef27bbc0d7b5d46ae6ecb2d3110631d50c9
517-6.7c-previous.log | cat logs/515-6.7b-assertion.log | 22:08  1 user, load averages: 1.60 1.82 2.44 | exit status 0 | time in uptime | 4d546056251f8da22d36734e950ac8df384882fede810387a4b1cfb3344694a5
518-6.7c-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/adapter-madv-surface/src/index.ts '      if (!/^minimax[-_]/i.test(value.response_model)) { this.fail("domain_unresolved", "unknown_family"); return; } ' '' | 22:08  1 user, load averages: 1.60 1.82 2.44 | exit status 0 | time in uptime | d89567e6e51bb766ff88ddfd0ea5f25705d6066ecb79eeea3701db54256b85f1
519-6.7c-diff.log | git -C tui diff -- packages/adapter-madv-surface/src/index.ts | 22:08  1 user, load averages: 1.60 1.82 2.44 | exit status 0 | time in uptime | dfe4425dd55ece2d1dcf14484c2c2bb6c1530f63df2c146946115a5bf19e0080
520-6.7c-runtime.log | command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun -e 'process.stdout.write(Bun.revision)' | 22:08  up 8 days, 13:36, 1 user, load averages: 1.60 1.82 2.44 | exit status 0 | Mon Nov 30 03:08:57 UTC 2026, Mon Nov 30 03:08:57 UTC 2026 | c0824aac65a55d657a7261ff976dba7f99ed962840cc3a626a557f3001ddb76b
521-6.7c-wait.log | load_window | 22:08  up 8 days, 13:36, 1 user, load averages: 1.60 1.82 2.44 | exit status 0 | time in uptime | 2f3f47eee21f084f6de316a48c74089785e443509ee1685c67a7773eee98b570
522-6.7c-test.log | bun test test/phase3b/m4-identity.test.ts | 22:08  up 8 days, 13:36, 1 user, load averages: 1.60 1.82 2.44 | exit status 1 | Mon Nov 30 03:08:59 UTC 2026, Mon Nov 30 03:09:02 UTC 2026 | b1c372bfff97a3f4ce07a66b93e8a80ddd623875c960a0dd2fc07e21449e4a55 | preceding wait 521-6.7c-wait.log
523-review-next-controls.log | cat /private/tmp/m4-work.805uSqGK/m4-guard.tsx /private/tmp/m4-work.805uSqGK/m4-guard.test.tsx /private/tmp/m4-work.805uSqGK/r5.txt /private/tmp/m4-work.805uSqGK/verify-break.py | 22:08  1 user, load averages: 1.60 1.82 2.44 | exit status 0 | time in uptime | e1b21d6d7e8c1934bfd8339e36119d164e277fc7c96fbb727bdbe5d9f608cefc
524-6.7c-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.7c test/phase3b/m4-identity.test.ts '12=madv-surface interrupts before tools for unknown family' | 22:09  1 user, load averages: 1.63 1.83 2.44 | exit status 0 | time in uptime | e2fd4c1329be89d096771635c83c734daa0849f8936923cdf47801a3e96a1e35
525-6.7c-restore.log | restore_break packages/adapter-madv-surface/src/index.ts | 22:09  1 user, load averages: 1.63 1.83 2.44 | exit status 0 | time in uptime | fa2ab9994c98be55d72a69e6190c51416924297781f22ea14fa94e0ed21acecb
526-6.9b-previous.log | cat logs/524-6.7c-assertion.log | 22:09  1 user, load averages: 1.63 1.83 2.44 | exit status 0 | time in uptime | e88f4b5981d54865b0f788c0ab242888b7d1627593b94998d636670f17446954
527-6.9b-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/protocol/src/capability-record.ts '  if (record.cli_version !== observed.cli_version) return stale("cli_version_changed"); ' '' | 22:09  1 user, load averages: 1.63 1.83 2.44 | exit status 0 | time in uptime | 9a3d475d4f219c30121db80130f96fabfcd771f806b559e5657efb9cd7416c1a
528-6.9b-diff.log | git -C tui diff -- packages/protocol/src/capability-record.ts | 22:09  1 user, load averages: 1.63 1.83 2.44 | exit status 0 | time in uptime | 741562434f58ff169400b757de09c312bea34c69c0d2854bfcabbf520f180bae
529-6.9b-runtime.log | command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun -e 'process.stdout.write(Bun.revision)' | 22:09  up 8 days, 13:36, 1 user, load averages: 1.63 1.83 2.44 | exit status 0 | Mon Nov 30 03:09:03 UTC 2026, Mon Nov 30 03:09:04 UTC 2026 | aa33e6181f279eb729a888587982b2700abb8199c02b01db9e50553d2ab45960
530-6.9b-wait.log | load_window | 22:09  up 8 days, 13:36, 1 user, load averages: 1.66 1.83 2.44 | exit status 0 | time in uptime | ede2660791696e6a9abf156dc44cc6a9e829622a43e9e3fc988ff85da17e401f
531-6.9b-test.log | bun test test/phase3b/m4-admission.test.ts | 22:09  up 8 days, 13:36, 1 user, load averages: 1.66 1.83 2.44 | exit status 1 | Mon Nov 30 03:09:05 UTC 2026, Mon Nov 30 03:09:06 UTC 2026 | 16ae34ab771f793689dfb4db26573a09eb94dafb5a235ba7478596312014cb69 | preceding wait 530-6.9b-wait.log
532-6.9b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.9b test/phase3b/m4-admission.test.ts '8=A changed madv-surface version fails capability admission' | 22:09  1 user, load averages: 1.66 1.83 2.44 | exit status 0 | time in uptime | c112e3d797d38868246a16c5b1c3d38acacd585454134171c66f8ea577d334f4
533-6.9b-restore.log | restore_break packages/protocol/src/capability-record.ts | 22:09  1 user, load averages: 1.66 1.83 2.44 | exit status 0 | time in uptime | 69d2fcf019f469a5a297c53cbe4607ce50093af76f8448e3dea583f8a095a599
534-6.10a-previous.log | cat logs/532-6.9b-assertion.log | 22:09  1 user, load averages: 1.66 1.83 2.44 | exit status 0 | time in uptime | 513883dc2ef151935b0e21b5105eeceb0a441e1723bcd52083ae2aa395a667b9
535-6.10a-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/protocol/src/task-envelope.ts '  assertExecutionsSatisfyPairConstraints(     executions as readonly ExecutionIdentity[],     pairConstraints,   ); ' '' | 22:09  1 user, load averages: 1.66 1.83 2.44 | exit status 0 | time in uptime | efe81bdc8c7fc2e02f800d455f63349276e013f7c86a9114c3688c4bab22f598
536-6.10a-diff.log | git -C tui diff -- packages/protocol/src/task-envelope.ts | 22:09  1 user, load averages: 1.66 1.83 2.44 | exit status 0 | time in uptime | c8e00e8bc5d160da5d38c00cb4d8bd9fe7b3c9a6f33e2207d854acc43e0a0ca5
537-6.10a-runtime.log | command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun -e 'process.stdout.write(Bun.revision)' | 22:09  up 8 days, 13:36, 1 user, load averages: 1.66 1.83 2.44 | exit status 0 | Mon Nov 30 03:09:08 UTC 2026, Mon Nov 30 03:09:08 UTC 2026 | 82d7cbf752e42bb6db21adf39d3f32730c0224691a5718d803fe0be4021ba805
538-6.10a-wait.log | load_window | 22:09  up 8 days, 13:36, 1 user, load averages: 1.93 1.88 2.45 | exit status 0 | time in uptime | b0a4138a0b02047581ab16629881bf605d52e91fabf226b0a061ce6e8cfafa0b
539-6.10a-test.log | bun test test/phase3b/m4-admission.test.ts | 22:09  up 8 days, 13:36, 1 user, load averages: 1.93 1.88 2.45 | exit status 1 | Mon Nov 30 03:09:09 UTC 2026, Mon Nov 30 03:09:11 UTC 2026 | 7bc4ba34b8c44874dd14f7e29254cad1c69b20b5482a91e15f6b8fc9ce5d74d7 | preceding wait 538-6.10a-wait.log
540-6.10a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.10a test/phase3b/m4-admission.test.ts '15=A pair with shared provider fails envelope eligibility' '15=A pair with shared domain fails envelope eligibility' '15=A pair with one surface twice fails envelope eligibility' | 22:09  1 user, load averages: 1.93 1.88 2.45 | exit status 0 | time in uptime | 234bb080d88d6fbe06c4887fee4d55defdf4d3a487bd756bdfa75d72511c6b91
541-6.10a-restore.log | restore_break packages/protocol/src/task-envelope.ts | 22:09  1 user, load averages: 1.93 1.88 2.45 | exit status 0 | time in uptime | dd0ec9c978c10a9f290e792ef723b9491b4c93e96dc6d1ce9150db47ad72c258
542-6.10b-previous.log | cat logs/540-6.10a-assertion.log | 22:09  1 user, load averages: 1.93 1.88 2.45 | exit status 0 | time in uptime | b589abe244431cf4b92b221c458a30ac8d34549cb864cd5a3ec2d966be888eb9
543-6.10b-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py packages/supervisor/src/preflight.ts '    if (registration.identity_probe.parse !== "json" || registration.auth_readiness_probe === null) return fail("pair_ineligible"); ' '' | 22:09  1 user, load averages: 1.93 1.88 2.45 | exit status 0 | time in uptime | 75bf163f47a2bb03fdbf47a46fc4400013a39ea5391c69512c48e1b0bef6f1b8
544-6.10b-diff.log | git -C tui diff -- packages/supervisor/src/preflight.ts | 22:09  1 user, load averages: 1.93 1.88 2.45 | exit status 0 | time in uptime | c726bd4b1decd5c2dea8a61f604c41a4ff31f4ff99a69dcfc04770265f94dc89
545-review-report-tools.log | cat /private/tmp/m4-work.805uSqGK/build_receipts.py /private/tmp/m4-work.805uSqGK/session.zsh /private/tmp/m4-work.805uSqGK/named-log.zsh /private/tmp/m4-work.805uSqGK/restore.zsh | 22:09  1 user, load averages: 1.93 1.88 2.45 | exit status 0 | time in uptime | e639861b28f8617b4cbd345a926502cb611b2d72dbf8f4eccb0f572b77dbe256
546-6.10b-runtime.log | command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun -e 'process.stdout.write(Bun.revision)' | 22:09  up 8 days, 13:36, 1 user, load averages: 1.93 1.88 2.45 | exit status 0 | Mon Nov 30 03:09:12 UTC 2026, Mon Nov 30 03:09:13 UTC 2026 | e8c70aa3049936a6b7d083c9b77f4494ab6042b6f4cdb8f2a2a85960f0ecc6c7
547-6.10b-wait.log | load_window | 22:09  up 8 days, 13:36, 1 user, load averages: 1.86 1.87 2.44 | exit status 0 | time in uptime | c07c348c544378a97df995fa8816be482f5f0a351d72557ab07024041e00b5b0
548-6.10b-test.log | bun test test/phase3b/m4-admission.test.ts | 22:09  up 8 days, 13:36, 1 user, load averages: 1.86 1.87 2.44 | exit status 1 | Mon Nov 30 03:09:14 UTC 2026, Mon Nov 30 03:09:15 UTC 2026 | bc509ca15f20a4dfb2003b30e5772e9cc89bf095a1a4bc63e2199f67abe868ad | preceding wait 547-6.10b-wait.log
549-6.10b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.10b test/phase3b/m4-admission.test.ts '23=Antigravity second is ineligible after the Claude probes' | 22:09  1 user, load averages: 1.86 1.87 2.44 | exit status 0 | time in uptime | 2b9b44efd43a82ed87e3140e712923471d568119c3af97964a40a2550eaaeee3
550-6.10b-restore.log | restore_break packages/supervisor/src/preflight.ts | 22:09  1 user, load averages: 1.86 1.87 2.44 | exit status 0 | time in uptime | cbb5225b134928d151f9c03af4443e1cde0be752cb9a1c5433cf65a38507c2e1
551-r5-handlers-and-view.log | m4_review_r5 | 22:09  1 user, load averages: 1.87 1.87 2.44 | exit status 0 | time in uptime | 8e3339388e1355ff610372b37a2e03478dc3cb51db12e37981dd5119fff1e247
552-survey-report-sources.log | m4_current_records | 22:09  1 user, load averages: 1.81 1.85 2.43 | exit status 0 | time in uptime | cbb6c2843d21fb288476a93244b0e2ca78582c3ef512611aa67ed3e959ef270d
553-inspect-evidence-and-limits.log | cat /private/tmp/m4-work.805uSqGK/m4-evidence.tsx /private/tmp/m4-work.805uSqGK/packet.py /private/tmp/m4-work.805uSqGK/m4-finding-helpers.ts /private/tmp/m4-work.805uSqGK/m4-fixture.test.ts | 22:09  1 user, load averages: 1.81 1.85 2.43 | exit status 0 | time in uptime | 0361a718d79832166464eb8d45ecffa3406ac0349d50937860051c2097fc65ee
554-r4-break-status.log | m4_last_break | 22:09  1 user, load averages: 2.22 1.94 2.45 | exit status 0 | Mon Nov 30 03:08:55 UTC 2026 | b65e39b2bb60b4b5b0b7597eb2dc3f0d03bfd97c55a372fa543374a3beaa07bc
555-r5-work.log | m4_stage_work | 22:09  1 user, load averages: 2.19 1.94 2.44 | exit status 0 | time in uptime | 397d6bd8d6cf32a91b622460c3577bcb337743a35abc209dc1e35e91d97094d3
556-r5-runtime.log | command -v bun, command -v bunx, shasum -a 256, bun --version and bun -e 'process.stdout.write(Bun.revision)' | 22:10  up 8 days, 13:38, 1 user, load averages: 2.29 1.98 2.44 | exit status 0 | Mon Nov 30 03:10:27 UTC 2026, Mon Nov 30 03:10:28 UTC 2026 | 77f3c4522d0254e8b160490e530448cf1066e628396c573d1fb4027ee09be316
557-r5-tsc.log | bunx tsc --noEmit | 22:10  up 8 days, 13:38, 1 user, load averages: 2.29 1.98 2.44 | exit status 0 | Mon Nov 30 03:10:29 UTC 2026, Mon Nov 30 03:10:32 UTC 2026 | 473bb10abd58d7297e1be621a5099682941cf586f71fda2dee2afbe666abe7a2
558-verify-finding-and-fixture-assumptions.log | cat /private/tmp/m4-work.805uSqGK/m4-findings.test.tsx tui/apps/madbridge/src/tui/main.tsx tui/test/phase3b/pane-client.ts | 22:10  1 user, load averages: 2.59 2.05 2.46 | exit status 0 | time in uptime | fbeb2951cf45e7c93ef3093659ffbcef0209c3689de1c85626ebbaab2bfaefb6
559-r5-wait.log | load_window | 22:14  up 8 days, 13:41, 1 user, load averages: 2.99 2.28 2.43 | exit status 0 | time in uptime | aa75b82609bbd1ff4270297bd620124334c6b6873de60e17f57fc3ecdd2b5ff6
560-report-structure.log | m4_report_sections | 22:14  1 user, load averages: 2.30 2.16 2.38 | exit status 0 | time in uptime | 2387ca59da62809a0f6803b2118697116a04e7a954aaecb44019f8814eb586a8
561-review-observer-contracts.log | m4_fixture_observations | 22:14  1 user, load averages: 2.17 2.14 2.37 | exit status 0 | time in uptime | c541c1805bc5161d8f31baf4977fc7475aa1e39a93f6b1f9c22492591e468c86
562-report-receipt-format.log | m4_compare_report_format | 22:15  1 user, load averages: 1.73 2.03 2.33 | exit status 0 | time in uptime | 0ce51dfca538cb9550c8034fc6e3eaabceda070f903cc2c41e083b528b7baddf
563-r5-test.log | bun test test/phase3b/m4-guard.test.tsx | 22:15  up 8 days, 13:42, 1 user, load averages: 1.73 2.03 2.33 | exit status 0 | Mon Nov 30 03:15:22 UTC 2026, Mon Nov 30 03:15:25 UTC 2026 | d4cb19a907c2c08af1099926be8c6dfc6e7c15a453fc428439facceb653b2b51 | preceding wait 559-r5-wait.log
564-r5-message-check.log | check_message /private/tmp/m4-work.805uSqGK/r5.txt | 22:15  1 user, load averages: 1.80 2.03 2.32 | exit status 0 | time in uptime | c1ad4a09d7cf4a71d8e924cd9e1e2a681c00729950321d9fde094d4b1f916af9
565-r5-stage.log | git -C tui add test/phase3b/m4-guard.tsx test/phase3b/m4-guard.test.tsx | 22:15  1 user, load averages: 1.80 2.03 2.32 | exit status 0 | time in uptime | 68f4b19eaaec831349fb12595fd924f38b9533a8d5b129dc8b62d70e11f4f5f7
566-r5-diff-check.log | git -C tui diff --cached --check | 22:15  1 user, load averages: 1.80 2.03 2.32 | exit status 0 | time in uptime | e5af011d8c652c5ea4c962e0859c51a75f190cd5853a15fcc5d268ff5f9bfb25
567-r5-commit.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/r5.txt | 22:15  1 user, load averages: 1.73 2.01 2.31 | exit status 0 | time in uptime | 1fbee7f39277ca234ce3c4530435cf07c77182ec37b810df043e81a367573609
568-r5-head.log | git -C tui log -1 '--format=%H %P %s' | 22:15  1 user, load averages: 1.73 2.01 2.31 | exit status 0 | time in uptime | 3e1a7e8af6a3ced2646146dabb08f5806b02d34f23e0376de8c29e73dde5fdd2
569-approval-command-fields.log | sed -n 37,77p tui/packages/broker/src/client.ts | 22:15  1 user, load averages: 1.73 2.01 2.31 | exit status 0 | time in uptime | ca65411fbe765655115bfb66334fff3047ae48d7c9ee80dbaa5d380a87ca43f4
570-r5-delivery-assignments.log | record_r5_assignment | 22:15  1 user, load averages: 1.89 2.03 2.31 | exit status 0 | time in uptime | 26c8b950ff997cc9e73c242d601d82a3c8d0abf614b716fb01a42294e9ef5388
571-5a-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.10b test/phase3b/m4-admission.test.ts '23=Antigravity second is ineligible after the Claude probes' | 22:16  1 user, load averages: 1.95 2.03 2.30 | exit status 0 | time in uptime | 73330c1abfc15b5825561866a6764d15ab82f018bd24923f9eccb90ee78a9faf
572-5a-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/App.tsx '    onApprovalResolve?.(event);' '    if (client && uiRef.current.displayedApprovalId) {       const approvalId = uiRef.current.displayedApprovalId;       void client.getSnapshot().then(s => client.request({ kind: "approval_resolve", commandId: crypto.randomUUID(),         sessionId: s.sessionId, approvalId, decision: event.resolution }));     }     onApprovalResolve?.(event);' | 22:16  1 user, load averages: 1.95 2.03 2.30 | exit status 0 | time in uptime | c2f45e57480fd219c848ccef2c7506e22dfde61a897bf5c36d98daf1834138dc
573-5a-diff.log | git -C tui diff -- apps/madbridge/src/tui/App.tsx | 22:16  1 user, load averages: 1.95 2.03 2.30 | exit status 0 | time in uptime | 60242fb4d483fb713600f39ce3f48c341e4bd07bbb2dccdfad6334d51f45a731
574-5a-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:16  up 8 days, 13:43, 1 user, load averages: 1.95 2.03 2.30 | exit status 0 | Mon Nov 30 03:16:21 UTC 2026, Mon Nov 30 03:16:21 UTC 2026 | f5773bca52d9547af8024c914f2c41eb0cec1dc29c08c11a7a3e9c9c8638829b
575-5a-wait.log | load_window | 22:16  up 8 days, 13:43, 1 user, load averages: 1.95 2.03 2.30 | exit status 0 | time in uptime | f960d81799f1dd772b259cdea8e2be4b5c68d419d8b42089f7e28ada3afdb196
576-5a-test.log | bun test test/phase3b/m4-guard.test.tsx | 22:16  up 8 days, 13:43, 1 user, load averages: 1.95 2.03 2.30 | exit status 1 | Mon Nov 30 03:16:22 UTC 2026, Mon Nov 30 03:16:25 UTC 2026 | ac1bf39ff306e9b70b7f1c55ae7d42feb95dc70885238bfcfd7761ae98f70abd | preceding wait 575-5a-wait.log
577-5a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 5a test/phase3b/m4-guard.test.tsx '24=Approvals outside governance are inert and a bound approval uses only the callback' | 22:16  1 user, load averages: 1.87 2.01 2.30 | exit status 0 | time in uptime | 3ffde71b8681103108156ff2f5fa20d2f6069e2366ad14106a81afc4b01a41e2
578-5a-restore.log | restore_break apps/madbridge/src/tui/App.tsx | 22:16  1 user, load averages: 1.87 2.01 2.30 | exit status 0 | time in uptime | 3cb2055a545cef3492560814629089f1526f57f6386e6bc06f1ac79312d36494
579-6.6a-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 5a test/phase3b/m4-guard.test.tsx '24=Approvals outside governance are inert and a bound approval uses only the callback' | 22:16  1 user, load averages: 1.87 2.01 2.30 | exit status 0 | time in uptime | 3ffde71b8681103108156ff2f5fa20d2f6069e2366ad14106a81afc4b01a41e2
580-6.6a-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/App.tsx '    dispatchSync({ type: "seat", seat });' '    void client?.request({ kind: "session_resume", commandId: crypto.randomUUID(), sessionId: "unrelated-local-observation" });     dispatchSync({ type: "seat", seat });' | 22:16  1 user, load averages: 1.87 2.01 2.30 | exit status 0 | time in uptime | 91cbcf4965c6d8e16536bfc87b6c5a7fbb9312ee23acd37615edee376e155e90
581-6.6a-diff.log | git -C tui diff -- apps/madbridge/src/tui/App.tsx | 22:16  1 user, load averages: 1.87 2.01 2.30 | exit status 0 | time in uptime | 298e46ed02754d00b7e151445a70c80072432a1b6cae6eae46e63dcad3ead709
582-report-paths-attribution.log | m4_report_counts | 22:16  1 user, load averages: 1.87 2.01 2.30 | exit status 141 | time in uptime | 5208880849d422853ddd5144bd11fce6ca2386a4e35f3ad7d419d295aef6ecf5
583-6.6a-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:16  up 8 days, 13:44, 1 user, load averages: 1.96 2.03 2.30 | exit status 0 | Mon Nov 30 03:16:30 UTC 2026, Mon Nov 30 03:16:31 UTC 2026 | f1b0d80b8276d6bdcfecc614474bc743f79269efdf764f92c3e91a4ab6cc361e
584-6.6a-wait.log | load_window | 22:16  up 8 days, 13:44, 1 user, load averages: 1.96 2.03 2.30 | exit status 0 | time in uptime | f3e65c452700ea5762a503aaa65af15adb84511da9bcd1c3a29b1edf8951d2dd
585-6.6a-test.log | bun test test/phase3b/m4-guard.test.tsx | 22:16  up 8 days, 13:44, 1 user, load averages: 1.96 2.03 2.30 | exit status 1 | Mon Nov 30 03:16:32 UTC 2026, Mon Nov 30 03:16:34 UTC 2026 | 5b8d91adb6bd440061299dde1ce81abad6b24a3845368bfaeb256040962b63e8 | preceding wait 584-6.6a-wait.log
586-6.6a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.6a test/phase3b/m4-guard.test.tsx '7=Catalog and seat actions stay local with the test and founder clients' | 22:16  1 user, load averages: 1.88 2.01 2.29 | exit status 0 | time in uptime | 9f1b2133b1045368a789a3289268104fbfb375989d04684e9e308d63b14eefbc
587-6.6a-restore.log | restore_break apps/madbridge/src/tui/App.tsx | 22:16  1 user, load averages: 1.88 2.01 2.29 | exit status 0 | time in uptime | d4e767f53afcb949439faa5b4ded5a7660d45cab6ee6eca0adcc25b3ab4aaf20
588-6.6b-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.6a test/phase3b/m4-guard.test.tsx '7=Catalog and seat actions stay local with the test and founder clients' | 22:16  1 user, load averages: 1.88 2.01 2.29 | exit status 0 | time in uptime | 9f1b2133b1045368a789a3289268104fbfb375989d04684e9e308d63b14eefbc
589-6.6b-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/App.tsx '    seatStateRef.current.pinModel(uiRef.current.seat, model.selector);' '    void client?.request({ kind: "session_resume", commandId: crypto.randomUUID(), sessionId: "unrelated-local-observation" });     seatStateRef.current.pinModel(uiRef.current.seat, model.selector);' | 22:16  1 user, load averages: 1.88 2.01 2.29 | exit status 0 | time in uptime | 2d053b4053e5cedf0d7b2ec685cc5382cfb9c08a6b359d409278bbf9bb3a04e3
590-6.6b-diff.log | git -C tui diff -- apps/madbridge/src/tui/App.tsx | 22:16  1 user, load averages: 1.88 2.01 2.29 | exit status 0 | time in uptime | 73c53d4d325d33744a862521e3bbe4883aefe625a0618211254e27a59c2a1baa
591-6.6b-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:16  up 8 days, 13:44, 1 user, load averages: 2.21 2.08 2.31 | exit status 0 | Mon Nov 30 03:16:39 UTC 2026, Mon Nov 30 03:16:39 UTC 2026 | 9e5142a521091231679e3f634eb1ad4319f7fff5647b5a955a8d5ed760a6cc5e
592-6.6b-wait.log | load_window | 22:16  up 8 days, 13:44, 1 user, load averages: 2.21 2.08 2.31 | exit status 0 | time in uptime | 1ac1f1844e5efcebdbfa3597024678ea490da9c701a0fcce7a935cb18eef68db
593-check-attribution-invocation.log | rg -n 'prbody\)|Usage:.*prbody|PR_TITLE|PR_BODY' tui/.github/scripts/attribution-shape-check.sh | 22:16  1 user, load averages: 2.21 2.08 2.31 | exit status 0 | time in uptime | 0daf42940126656dcee8838da66a7a282b3c91b6684d4454eec1c4ce1eb45883
594-r6-alias-and-focus.log | rg -n 'paths|//|@madventures|focus-madv|focus-event|seat-' tui/tsconfig.json tui/apps/madbridge/src/tui/keybindings.ts | 22:16  1 user, load averages: 2.28 2.09 2.32 | exit status 0 | time in uptime | 0c05d9480de71f1a385e8fd2086ff9c004906d1dcbd6ddaee4b6860063bbe6e1
595-trace-cli-and-app.log | rg -n '^import|main\.tsx|\.\./tui/|supervisor|in-process' tui/apps/madbridge/src/cli.ts tui/apps/madbridge/src/commands/start.ts tui/apps/madbridge/src/tui/App.tsx | 22:16  1 user, load averages: 2.25 2.09 2.31 | exit status 0 | time in uptime | 98d1ce30f16f3e80e0130a4cbb300b781dcb9dfcda898ad22c193574b181c128
596-6.6b-test.log | bun test test/phase3b/m4-guard.test.tsx | 22:17  up 8 days, 13:44, 1 user, load averages: 1.61 1.95 2.26 | exit status 1 | Mon Nov 30 03:17:10 UTC 2026, Mon Nov 30 03:17:12 UTC 2026 | 67e251642ef92a4a1deed81130beb7beb27ad175afa63713965da148484c368d | preceding wait 592-6.6b-wait.log
597-6.6b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.6b test/phase3b/m4-guard.test.tsx '8=Catalog and seat actions stay local with the test and founder clients' | 22:17  1 user, load averages: 1.56 1.94 2.25 | exit status 0 | time in uptime | b19ca7ed45b5db61ab907fdb47d343a56f10a7f54aaf461db5e34341f56d91ae
598-6.6b-restore.log | restore_break apps/madbridge/src/tui/App.tsx | 22:17  1 user, load averages: 1.56 1.94 2.25 | exit status 0 | time in uptime | b9d83878ed3cda29ca555d81c1c4f735de45b6e66388c128e6c1fbaf5b93b317
599-prepare-closing-receipts.log | write_report_tools | 22:17  1 user, load averages: 1.74 1.94 2.24 | exit status 0 | time in uptime | 9aa5356ed6ad4fb56fd03cee074c230ed08f8597cc76e9846ee02f57d6a5ced4
600-r6-work.log | r6_files | 22:17  1 user, load averages: 1.67 1.91 2.23 | exit status 0 | time in uptime | a4cebaa3dd4f856357218c8b2ca1495fb45956cfccc3231e0992111e5c7c1d87
601-r6-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:18  up 8 days, 13:45, 1 user, load averages: 1.59 1.88 2.21 | exit status 0 | Mon Nov 30 03:18:14 UTC 2026, Mon Nov 30 03:18:15 UTC 2026 | 9b619f1535a3ed2dca46503f59661ccb245e57d3a6198d8d4129e5d3d61ee8d0
602-r6-tsc.log | bunx tsc --noEmit | 22:18  up 8 days, 13:45, 1 user, load averages: 1.59 1.88 2.21 | exit status 0 | Mon Nov 30 03:18:15 UTC 2026, Mon Nov 30 03:18:19 UTC 2026 | 2816bb2ec3ebf9a69150ce45c718fbb0396846d54771dfc9f05a64bc1a3ce6fa
603-r6-wait.log | load_window | 22:18  up 8 days, 13:45, 1 user, load averages: 1.94 1.95 2.23 | exit status 0 | time in uptime | e3190aaca37b46772ee2a2c15fc4538ec76be346d886fa97137f9383caaff9ab
604-r6-test.log | bun test test/phase3b/m4-findings.test.tsx | 22:18  up 8 days, 13:45, 1 user, load averages: 1.94 1.95 2.23 | exit status 1 | Mon Nov 30 03:18:20 UTC 2026, Mon Nov 30 03:18:22 UTC 2026 | 2d6e0705246bb77fad72ec95a6eda576647f0276397f664e92defd4ff2ca80cf | preceding wait 603-r6-wait.log
605-r6-target-assertions.log | r6_evidence_check | 22:18  1 user, load averages: 1.94 1.95 2.23 | exit status 0 | time in uptime | 7c509f1acabe5f39618e0182300f308734ef2ab6ba24a27f55150e5f327189a6
606-review-finding-order.log | m4_expected_order | 22:18  1 user, load averages: 1.95 1.95 2.23 | exit status 0 | time in uptime | a791ba738a7ec166b48cda5f632ecf5785b51e969a3da7e8ffa020720d15d357
607-r6-ack-cause.log | review_ack | 22:18  1 user, load averages: 1.66 1.89 2.20 | exit status 0 | time in uptime | 094f869abcd2dfe3fc08cbd155004073d3dd13c746cf02bf3e8d203bc8ff7f67
608-r6-read-ack-path.log | inspect_dispatch_order | 22:18  1 user, load averages: 1.76 1.91 2.21 | exit status 0 | time in uptime | b9ad8bd667d17cbaf9d5edf9af95aca4a1c36022a0f5fe8fac49ea2f243b154e
609-r6-bridge-interface.log | ack_observation_points | 22:18  1 user, load averages: 1.52 1.84 2.18 | exit status 0 | time in uptime | b1bc2d4c02cee7359cf3876e9bdb25a8c18d3ebe6424e3b5845f7d0cd3b18212
610-r6-before-observer.log | 20 serial runs of bun test test/phase3b/m4-findings.test.tsx | 22:19  up 8 days, 13:47, 1 user, load averages: 1.33 1.77 2.14 | exit status 0 | Mon Nov 30 03:19:28 UTC 2026, Mon Nov 30 03:19:30 UTC 2026, Mon Nov 30 03:19:30 UTC 2026, Mon Nov 30 03:19:32 UTC 2026, Mon Nov 30 03:19:32 UTC 2026, Mon Nov 30 03:19:34 UTC 2026, Mon Nov 30 03:19:34 UTC 2026, Mon Nov 30 03:19:36 UTC 2026, Mon Nov 30 03:19:36 UTC 2026, Mon Nov 30 03:19:38 UTC 2026, Mon Nov 30 03:19:38 UTC 2026, Mon Nov 30 03:19:40 UTC 2026, Mon Nov 30 03:19:40 UTC 2026, Mon Nov 30 03:19:42 UTC 2026, Mon Nov 30 03:19:42 UTC 2026, Mon Nov 30 03:19:45 UTC 2026, Mon Nov 30 03:20:15 UTC 2026, Mon Nov 30 03:20:17 UTC 2026, Mon Nov 30 03:20:17 UTC 2026, Mon Nov 30 03:20:19 UTC 2026, Mon Nov 30 03:20:19 UTC 2026, Mon Nov 30 03:20:21 UTC 2026, Mon Nov 30 03:20:21 UTC 2026, Mon Nov 30 03:20:23 UTC 2026, Mon Nov 30 03:20:23 UTC 2026, Mon Nov 30 03:20:25 UTC 2026, Mon Nov 30 03:20:25 UTC 2026, Mon Nov 30 03:20:27 UTC 2026, Mon Nov 30 03:20:27 UTC 2026, Mon Nov 30 03:20:29 UTC 2026, Mon Nov 30 03:20:29 UTC 2026, Mon Nov 30 03:20:31 UTC 2026, Mon Nov 30 03:20:31 UTC 2026, Mon Nov 30 03:20:33 UTC 2026, Mon Nov 30 03:20:33 UTC 2026, Mon Nov 30 03:20:35 UTC 2026, Mon Nov 30 03:20:36 UTC 2026, Mon Nov 30 03:20:38 UTC 2026, Mon Nov 30 03:20:38 UTC 2026, Mon Nov 30 03:20:40 UTC 2026 | 5d4b158149fd76907407e925c9be2025aa95ff0bea93b241ec53e1ccd8f2aaca
611-r6-pre-1-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 1.33 1.77 2.14 | exit status 0 | time in uptime | f676ba2d0f15570c5e2e62eacf69e908a61fd01cfe3c50d20932a16d4e2d161e
612-r6-pre-2-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 1.46 1.79 2.15 | exit status 0 | time in uptime | 44afa2b30bd28952ade64a9084ddece3ddc15124f0b6954eb99d193f1e88a9f7
613-r6-pre-3-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 1.46 1.79 2.15 | exit status 0 | time in uptime | 44afa2b30bd28952ade64a9084ddece3ddc15124f0b6954eb99d193f1e88a9f7
614-r6-pre-4-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 1.75 1.85 2.17 | exit status 0 | time in uptime | 04de5ae394bdbdd9eca7fec98edb75eb1bb97edca1fea92c448001fca02c5bc8
615-r6-pre-5-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 1.75 1.85 2.17 | exit status 0 | time in uptime | 04de5ae394bdbdd9eca7fec98edb75eb1bb97edca1fea92c448001fca02c5bc8
616-r6-public-bridge.log | r6_public_bridge | 22:19  1 user, load averages: 1.93 1.88 2.18 | exit status 1 | time in uptime | 35153601c7e6b8aff4440f07a15d24ae1b3337748283d38702d2ba4fb880093e
617-r6-pre-6-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 1.93 1.88 2.18 | exit status 0 | time in uptime | 82a85c85175feaa4ab2deb17b0e6ba281a5d277ba59bb725f865c00931db02af
618-r6-pre-7-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 1.93 1.88 2.18 | exit status 0 | time in uptime | 82a85c85175feaa4ab2deb17b0e6ba281a5d277ba59bb725f865c00931db02af
619-r6-pre-8-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 1.93 1.88 2.18 | exit status 0 | time in uptime | 82a85c85175feaa4ab2deb17b0e6ba281a5d277ba59bb725f865c00931db02af
620-r6-bridge-signatures.log | inspect_bridge_signatures | 22:19  1 user, load averages: 2.01 1.90 2.18 | exit status 0 | time in uptime | c39b6c2e7f4c22a33277000751d69413e6b609e58fd057e4bc216d751b1d07dd
621-r6-pre-9-wait.log | load_window | 22:19  up 8 days, 13:47, 1 user, load averages: 2.01 1.90 2.18 | exit status 0 | time in uptime | cda92a393dbf306e8b22d17eee5b6e75c6cee25ee4aebd41061b08c9cce08413
622-r6-fact-interface.log | observe_host_provenance | 22:19  1 user, load averages: 1.93 1.89 2.17 | exit status 2 | time in uptime | e4a9a5ddf3197184fdafffafa533bec24194d024846e0de53bf3b22d95c91214
623-finding-seven-authority.log | m4_b27_wording | 22:20  1 user, load averages: 1.73 1.84 2.15 | exit status 0 | time in uptime | cd308d11cc333821eda32fa7cc3405861c75ea91448d5dfbef2756cb962d800a
624-r6-pre-10-wait.log | load_window | 22:20  up 8 days, 13:47, 1 user, load averages: 1.54 1.80 2.13 | exit status 0 | time in uptime | 386b0ccc7c55098ba4dcc9e79ca54e7a1d4a1f80c93f011281b5e2b94eaa38a2
625-r6-diagnostic-progress.log | r6_diagnostic_progress | 22:20  1 user, load averages: 1.54 1.80 2.13 | exit status 0 | time in uptime | 6a8ff34f17c5e9c0e07a1f1af7db806895b412d09f92e0ceaec042f485589953
626-r6-pre-11-wait.log | load_window | 22:20  up 8 days, 13:47, 1 user, load averages: 1.57 1.80 2.13 | exit status 0 | time in uptime | bf7de5840b63dc1e202f27c276ed8bf89d6fadcf7a5592f8d9833439e410bdf9
627-r6-pre-12-wait.log | load_window | 22:20  up 8 days, 13:47, 1 user, load averages: 1.57 1.80 2.13 | exit status 0 | time in uptime | bf7de5840b63dc1e202f27c276ed8bf89d6fadcf7a5592f8d9833439e410bdf9
628-r6-pre-13-wait.log | load_window | 22:20  up 8 days, 13:47, 1 user, load averages: 1.57 1.80 2.13 | exit status 0 | time in uptime | bf7de5840b63dc1e202f27c276ed8bf89d6fadcf7a5592f8d9833439e410bdf9
629-r6-pre-14-wait.log | load_window | 22:20  up 8 days, 13:48, 1 user, load averages: 1.61 1.80 2.13 | exit status 0 | time in uptime | 4cf0e7a578179278b700b4e002efb78dfe5f4dbbb3d1d95501a18385384d7316
630-r6-pre-15-wait.log | load_window | 22:20  up 8 days, 13:48, 1 user, load averages: 1.61 1.80 2.13 | exit status 0 | time in uptime | 4cf0e7a578179278b700b4e002efb78dfe5f4dbbb3d1d95501a18385384d7316
631-r6-decoder-binding.log | m4_decoder_binding | 22:20  1 user, load averages: 1.88 1.86 2.15 | exit status 0 | time in uptime | 322b1cddf16a44fa2f0bdef73ba8a11fb9d4bcdfbe9bee6332e5ca3eeee2a687
632-r6-pre-16-wait.log | load_window | 22:20  up 8 days, 13:48, 1 user, load averages: 1.88 1.86 2.15 | exit status 0 | time in uptime | 1c0d1100b264631bb78674725f6b583c7c6cad71dafa8ec408a92048bb052620
633-r6-pre-17-wait.log | load_window | 22:20  up 8 days, 13:48, 1 user, load averages: 1.88 1.86 2.15 | exit status 0 | time in uptime | 1c0d1100b264631bb78674725f6b583c7c6cad71dafa8ec408a92048bb052620
634-r6-pre-18-wait.log | load_window | 22:20  up 8 days, 13:48, 1 user, load averages: 1.81 1.84 2.14 | exit status 0 | time in uptime | a31719e14d5e446549756d28d0a6579d942f2cbfb8d42872d64fa7c3a5ef8ce7
635-r6-pre-19-wait.log | load_window | 22:20  up 8 days, 13:48, 1 user, load averages: 1.81 1.84 2.14 | exit status 0 | time in uptime | a31719e14d5e446549756d28d0a6579d942f2cbfb8d42872d64fa7c3a5ef8ce7
636-r6-pre-20-wait.log | load_window | 22:20  up 8 days, 13:48, 1 user, load averages: 1.81 1.84 2.14 | exit status 0 | time in uptime | a31719e14d5e446549756d28d0a6579d942f2cbfb8d42872d64fa7c3a5ef8ce7
637-validate-scope-script.log | cat /private/tmp/m4-work.805uSqGK/scope.py | 22:20  1 user, load averages: 1.90 1.86 2.15 | exit status 0 | time in uptime | 81eda76d2ef83cb201b03ac83412d00ded6ebb6bc70b4dafe548bd40846e3d75
638-r6-before-count.log | rg 'failing runs out of' logs/610-r6-before-observer.log | 22:20  1 user, load averages: 1.72 1.82 2.12 | exit status 0 | time in uptime | fd671a9499d654584cf7f2e98db1eeee0d32e50e1d601bd28286d9f77f90966b
639-r6-correct-observer.log | correct_observer | 22:20  1 user, load averages: 1.72 1.82 2.12 | exit status 0 | time in uptime | 8d45170aa182dfa5d6cac5cbae9c62e2e26edb58495b25ce5c7874cd8d13eddd
640-r6-corrected-tsc.log | bunx tsc --noEmit | 22:21  up 8 days, 13:48, 1 user, load averages: 1.62 1.79 2.11 | exit status 0 | Mon Nov 30 03:21:16 UTC 2026, Mon Nov 30 03:21:20 UTC 2026 | d9e874ca0f1f60087111dccb4f31ba615c6d2768d8a741ff0e2bcd00123accc6
641-r6-after-observer.log | 50 serial runs of bun test test/phase3b/m4-findings.test.tsx | 22:21  up 8 days, 13:48, 1 user, load averages: 1.65 1.80 2.11 | exit status 0 | Mon Nov 30 03:21:21 UTC 2026, Mon Nov 30 03:21:23 UTC 2026, Mon Nov 30 03:21:23 UTC 2026, Mon Nov 30 03:21:25 UTC 2026, Mon Nov 30 03:21:25 UTC 2026, Mon Nov 30 03:21:27 UTC 2026, Mon Nov 30 03:21:27 UTC 2026, Mon Nov 30 03:21:29 UTC 2026, Mon Nov 30 03:21:29 UTC 2026, Mon Nov 30 03:21:31 UTC 2026, Mon Nov 30 03:21:31 UTC 2026, Mon Nov 30 03:21:33 UTC 2026, Mon Nov 30 03:21:33 UTC 2026, Mon Nov 30 03:21:35 UTC 2026, Mon Nov 30 03:21:35 UTC 2026, Mon Nov 30 03:21:37 UTC 2026, Mon Nov 30 03:21:38 UTC 2026, Mon Nov 30 03:21:40 UTC 2026, Mon Nov 30 03:21:40 UTC 2026, Mon Nov 30 03:21:42 UTC 2026, Mon Nov 30 03:21:42 UTC 2026, Mon Nov 30 03:21:44 UTC 2026, Mon Nov 30 03:21:44 UTC 2026, Mon Nov 30 03:21:46 UTC 2026, Mon Nov 30 03:21:46 UTC 2026, Mon Nov 30 03:21:48 UTC 2026, Mon Nov 30 03:21:48 UTC 2026, Mon Nov 30 03:21:50 UTC 2026, Mon Nov 30 03:22:20 UTC 2026, Mon Nov 30 03:22:22 UTC 2026, Mon Nov 30 03:22:22 UTC 2026, Mon Nov 30 03:22:24 UTC 2026, Mon Nov 30 03:22:24 UTC 2026, Mon Nov 30 03:22:26 UTC 2026, Mon Nov 30 03:22:26 UTC 2026, Mon Nov 30 03:22:28 UTC 2026, Mon Nov 30 03:22:28 UTC 2026, Mon Nov 30 03:22:30 UTC 2026, Mon Nov 30 03:22:30 UTC 2026, Mon Nov 30 03:22:32 UTC 2026, Mon Nov 30 03:22:32 UTC 2026, Mon Nov 30 03:22:34 UTC 2026, Mon Nov 30 03:22:35 UTC 2026, Mon Nov 30 03:22:37 UTC 2026, Mon Nov 30 03:22:37 UTC 2026, Mon Nov 30 03:22:39 UTC 2026, Mon Nov 30 03:22:39 UTC 2026, Mon Nov 30 03:22:41 UTC 2026, Mon Nov 30 03:22:41 UTC 2026, Mon Nov 30 03:22:43 UTC 2026, Mon Nov 30 03:22:43 UTC 2026, Mon Nov 30 03:22:45 UTC 2026, Mon Nov 30 03:22:45 UTC 2026, Mon Nov 30 03:22:47 UTC 2026, Mon Nov 30 03:22:47 UTC 2026, Mon Nov 30 03:22:49 UTC 2026, Mon Nov 30 03:22:49 UTC 2026, Mon Nov 30 03:22:51 UTC 2026, Mon Nov 30 03:22:51 UTC 2026, Mon Nov 30 03:22:53 UTC 2026, Mon Nov 30 03:22:53 UTC 2026, Mon Nov 30 03:22:55 UTC 2026, Mon Nov 30 03:24:56 UTC 2026, Mon Nov 30 03:24:58 UTC 2026, Mon Nov 30 03:24:58 UTC 2026, Mon Nov 30 03:25:00 UTC 2026, Mon Nov 30 03:25:00 UTC 2026, Mon Nov 30 03:25:02 UTC 2026, Mon Nov 30 03:25:02 UTC 2026, Mon Nov 30 03:25:04 UTC 2026, Mon Nov 30 03:25:04 UTC 2026, Mon Nov 30 03:25:06 UTC 2026, Mon Nov 30 03:25:06 UTC 2026, Mon Nov 30 03:25:08 UTC 2026, Mon Nov 30 03:25:08 UTC 2026, Mon Nov 30 03:25:10 UTC 2026, Mon Nov 30 03:25:10 UTC 2026, Mon Nov 30 03:25:12 UTC 2026, Mon Nov 30 03:25:12 UTC 2026, Mon Nov 30 03:25:14 UTC 2026, Mon Nov 30 03:25:15 UTC 2026, Mon Nov 30 03:25:17 UTC 2026, Mon Nov 30 03:25:17 UTC 2026, Mon Nov 30 03:25:19 UTC 2026, Mon Nov 30 03:25:19 UTC 2026, Mon Nov 30 03:25:21 UTC 2026, Mon Nov 30 03:25:21 UTC 2026, Mon Nov 30 03:25:23 UTC 2026, Mon Nov 30 03:25:23 UTC 2026, Mon Nov 30 03:25:25 UTC 2026, Mon Nov 30 03:25:25 UTC 2026, Mon Nov 30 03:25:27 UTC 2026, Mon Nov 30 03:25:27 UTC 2026, Mon Nov 30 03:25:29 UTC 2026, Mon Nov 30 03:25:29 UTC 2026, Mon Nov 30 03:25:31 UTC 2026, Mon Nov 30 03:25:31 UTC 2026, Mon Nov 30 03:25:33 UTC 2026, Mon Nov 30 03:25:34 UTC 2026, Mon Nov 30 03:25:36 UTC 2026 | db2a4be463aee745f24fafa99bf1de479939d2213c89b9c40d092a4b00aabbf4
642-r6-post-1-wait.log | load_window | 22:21  up 8 days, 13:48, 1 user, load averages: 1.65 1.80 2.11 | exit status 0 | time in uptime | 63729ad40bbd85a4e5958ffea477481bbe2f0e38acce83ae188abb0af0e8b274
643-r6-post-2-wait.log | load_window | 22:21  up 8 days, 13:48, 1 user, load averages: 1.65 1.80 2.11 | exit status 0 | time in uptime | 63729ad40bbd85a4e5958ffea477481bbe2f0e38acce83ae188abb0af0e8b274
644-r6-post-3-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.52 1.77 2.10 | exit status 0 | time in uptime | 7684f567f90321f76cc7e4cb1e61a4f68c89bcd61e48ee6e868f58393d768f10
645-r6-post-4-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.52 1.77 2.10 | exit status 0 | time in uptime | 7684f567f90321f76cc7e4cb1e61a4f68c89bcd61e48ee6e868f58393d768f10
646-r6-delivery-assignments.log | m4_record_r6_delivery | 22:21  1 user, load averages: 1.52 1.77 2.10 | exit status 0 | time in uptime | 408e9880a70cd1e68249b40604bbc771fad5481b371aa9c4f504dc9b0f121c72
647-r6-post-5-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.72 1.80 2.11 | exit status 0 | time in uptime | 9a9ac034fd8ce1a290437776b6d0f506e87954052d760ba989723add37979834
648-r6-post-6-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.72 1.80 2.11 | exit status 0 | time in uptime | 9a9ac034fd8ce1a290437776b6d0f506e87954052d760ba989723add37979834
649-r6-post-7-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.72 1.80 2.11 | exit status 0 | time in uptime | 9a9ac034fd8ce1a290437776b6d0f506e87954052d760ba989723add37979834
650-r7-streamed-actor-source.log | r7_stream | 22:21  1 user, load averages: 1.82 1.82 2.11 | exit status 0 | time in uptime | 86d1e7b538d69b2f2f5633025c6b3c02bd5fad33a62ecccba7b48756742d916a
651-r6-post-8-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.82 1.82 2.11 | exit status 0 | time in uptime | c35744abae1beca4320ba3dc071e5c2200f5588e000f3d3ff2e18e996b9edba4
652-r6-post-9-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.82 1.82 2.11 | exit status 0 | time in uptime | c35744abae1beca4320ba3dc071e5c2200f5588e000f3d3ff2e18e996b9edba4
653-r6-post-10-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.75 1.81 2.10 | exit status 0 | time in uptime | daea249a6a6c09965bad77c38f993ea34585cf9d602ddf93428f4241bf169f9a
654-r6-post-11-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.75 1.81 2.10 | exit status 0 | time in uptime | daea249a6a6c09965bad77c38f993ea34585cf9d602ddf93428f4241bf169f9a
655-r6-post-12-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.85 1.83 2.11 | exit status 0 | time in uptime | dedb5f62263d70e17273ad449db8310e13f43bc5a1112fb1a0e553a6b4a008db
656-check-closing-proof-names.log | r6_close_docs_inputs | 22:21  1 user, load averages: 1.85 1.83 2.11 | exit status 0 | time in uptime | 0ca3703b8af89bb89cd6f4fb1d55a16f22c4ac397be02cdc5a5f69c225075fc6
657-r6-post-13-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.85 1.83 2.11 | exit status 0 | time in uptime | dedb5f62263d70e17273ad449db8310e13f43bc5a1112fb1a0e553a6b4a008db
658-r6-post-14-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 1.85 1.83 2.11 | exit status 0 | time in uptime | dedb5f62263d70e17273ad449db8310e13f43bc5a1112fb1a0e553a6b4a008db
659-r6-post-15-wait.log | load_window | 22:21  up 8 days, 13:49, 1 user, load averages: 2.03 1.86 2.12 | exit status 0 | time in uptime | 45dc6aafa90dbe07d277166dc6825ddbee33ef962e41611aa4e4bf3447e84ff2
660-review-evidence-arguments.log | cat tui/test/phase3b/m4-export.ts tui/test/phase3b/m4-export-child.ts tui/test/phase3b/m4-results.tsx tui/test/phase3b/m4-approval.ts tui/test/phase3b/m4-admission.ts | 22:21  1 user, load averages: 2.03 1.86 2.12 | exit status 0 | time in uptime | 6a0176bfd2a9be955944936f2bb1cfca591b1dd64ff76685987c9a1a7dd9fc01
661-r6-post-16-wait.log | load_window | 22:22  up 8 days, 13:49, 1 user, load averages: 1.79 1.83 2.10 | exit status 0 | time in uptime | ec240db9338d6efa42163909f3d32b0874727f6f782773d9deb91f69421a6362
662-r6-post-17-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.80 1.83 2.10 | exit status 0 | time in uptime | 0495eceff7b91616ab13ab6be932de4a78ce299becd148cfce081b8235c0a22a
663-r6-post-18-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.80 1.83 2.10 | exit status 0 | time in uptime | 0495eceff7b91616ab13ab6be932de4a78ce299becd148cfce081b8235c0a22a
664-r6-post-19-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.80 1.83 2.10 | exit status 0 | time in uptime | 0495eceff7b91616ab13ab6be932de4a78ce299becd148cfce081b8235c0a22a
665-r6-post-20-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.74 1.82 2.09 | exit status 0 | time in uptime | 519d68ca52548b9598e760f7c6a9ba073d4cc1a2fae3669ba5f9b03d4ac053ca
666-r6-post-21-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.74 1.82 2.09 | exit status 0 | time in uptime | 519d68ca52548b9598e760f7c6a9ba073d4cc1a2fae3669ba5f9b03d4ac053ca
667-r6-post-22-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.68 1.80 2.08 | exit status 0 | time in uptime | 4d5deef8fe3517c56686afbd878c4b2a564231bd4ba1764a44e427ba61f50676
668-r6-post-23-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.68 1.80 2.08 | exit status 0 | time in uptime | 4d5deef8fe3517c56686afbd878c4b2a564231bd4ba1764a44e427ba61f50676
669-prepare-close-log-writer.log | prepare_delivery_writer | 22:22  1 user, load averages: 1.68 1.80 2.08 | exit status 0 | time in uptime | 44b85393d03083438cb5c1ac7a778627a5df54e8a83b7ada384907c187786edb
670-r6-post-24-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.68 1.80 2.08 | exit status 0 | time in uptime | 4d5deef8fe3517c56686afbd878c4b2a564231bd4ba1764a44e427ba61f50676
671-r6-post-25-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.62 1.79 2.08 | exit status 0 | time in uptime | ab23f534a3f33d14e7a625367f3b42a73d3732405f7a28dae21db14fced96721
672-r6-post-26-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.62 1.79 2.08 | exit status 0 | time in uptime | ab23f534a3f33d14e7a625367f3b42a73d3732405f7a28dae21db14fced96721
673-r6-post-27-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.57 1.77 2.07 | exit status 0 | time in uptime | 322e7a88e51db4bb914a17e0f138a9405bd1bf75a2619841f4f60fbb8816595f
674-r6-post-28-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.57 1.77 2.07 | exit status 0 | time in uptime | 322e7a88e51db4bb914a17e0f138a9405bd1bf75a2619841f4f60fbb8816595f
675-inspect-offline-limitations.log | inspect_runtime_report_inputs | 22:22  1 user, load averages: 1.57 1.77 2.07 | exit status 0 | time in uptime | 3a9a7f12231d0a0bfd2c1b33cb5dca3235ff01aa0dfa4c23830cbafc7e03ee7b
676-r6-post-29-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.69 1.79 2.07 | exit status 0 | time in uptime | 1f5c82c8c2879229a6a836a33356e42dad6224cb98e763a3c38790885e7ffa3a
677-r6-post-30-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.69 1.79 2.07 | exit status 0 | time in uptime | 1f5c82c8c2879229a6a836a33356e42dad6224cb98e763a3c38790885e7ffa3a
678-r6-post-31-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 1.69 1.79 2.07 | exit status 0 | time in uptime | 1f5c82c8c2879229a6a836a33356e42dad6224cb98e763a3c38790885e7ffa3a
679-r6-post-32-wait.log | load_window | 22:22  up 8 days, 13:50, 1 user, load averages: 2.27 1.91 2.12 | exit status 0 | time in uptime | 3ff112f599762d4459442eba7415c4eede2c1ecc31f0cbdf88de0690cb670e78
680-include-m3-import-list.log | correct_packet_reader | 22:22  1 user, load averages: 2.27 1.91 2.12 | exit status 0 | time in uptime | 4dc1e2b40e4f0e71ea79ab51681e2f6447d5e1a18ef2039d322b9a4554bf71de
681-prepare-delivery-documents.log | write_delivery_docs_tools | 22:23  1 user, load averages: 2.80 2.11 2.17 | exit status 0 | time in uptime | 42539bb311bc4d90100b4d3f83093aad3db003dfd8b50456b06682ed6c0589e1
682-r6-post-check.log | r6_post_check | 22:23  1 user, load averages: 2.73 2.12 2.18 | exit status 0 | time in uptime | 32229e789d28d4bfe594ccd298d481829ff27cab8f8781a091379f2b343ec0f8
683-r6-source-review.log | git -C tui diff --no-index -- /dev/null test/phase3b/m4-finding-helpers.ts | 22:24  1 user, load averages: 2.67 2.12 2.18 | exit status 1 | time in uptime | 496d478ae8429c4e13d0e36138ef146e595952f76980988757a3e4fd579f74f4
684-evidence-auth-scenarios.log | identify_evidence_cases | 22:24  1 user, load averages: 2.46 2.10 2.17 | exit status 0 | time in uptime | 47357cbded51d037abacdcbfd3de2dec0eb608dd7e95bc0a5e4d920527cf9240
685-evidence-transcript-fields.log | m4_evidence_shape | 22:24  1 user, load averages: 2.43 2.10 2.16 | exit status 0 | time in uptime | 03d93a2e35e1de72c5752ee1de0cb9b9388fc3e3787f68f518b86a81855b8a77
686-evidence-verdict-fields.log | m4_raw_evidence_fields | 22:24  1 user, load averages: 2.13 2.04 2.15 | exit status 0 | time in uptime | f1b8000101aa1233faaf945c29699270dccc59db990c05a79704f1cc14a52982
687-verify-cumulative-numbers.log | m4_number_check | 22:24  1 user, load averages: 1.89 1.99 2.12 | exit status 0 | time in uptime | 04ef3fe744b51379b63362f3b638bd7000f4b41eedae731c9dedfbd38490cdce
688-r6-post-33-wait.log | load_window | 22:24  up 8 days, 13:52, 1 user, load averages: 1.83 1.97 2.12 | exit status 0 | time in uptime | c51e87dd593b4e27ca69a4f06d5f494488db90cacc85239189ec51b6c1abe790
689-r6-post-34-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.76 1.96 2.11 | exit status 0 | time in uptime | 29c1ddeea50121d1029f3a88224ad4b824c0ed57a554c1c2d94a74e508bc949b
690-r6-post-35-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.76 1.96 2.11 | exit status 0 | time in uptime | 29c1ddeea50121d1029f3a88224ad4b824c0ed57a554c1c2d94a74e508bc949b
691-r6-post-36-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.76 1.96 2.11 | exit status 0 | time in uptime | 29c1ddeea50121d1029f3a88224ad4b824c0ed57a554c1c2d94a74e508bc949b
692-prepare-evidence-verification.log | write_evidence_check | 22:25  1 user, load averages: 1.76 1.96 2.11 | exit status 0 | time in uptime | 0546c2c8f7a4b4c3542bcd070beeeccf86f4f7bce994ea7610fab01e2a4d3327
693-r6-post-37-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.62 1.93 2.10 | exit status 0 | time in uptime | a0a19914002b901b0675b42f25ad777cf21fcfe5e992324d88afcedd462bc4b8
694-r6-post-38-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.62 1.93 2.10 | exit status 0 | time in uptime | a0a19914002b901b0675b42f25ad777cf21fcfe5e992324d88afcedd462bc4b8
695-r6-post-39-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.65 1.93 2.10 | exit status 0 | time in uptime | 7b563d54e60a817b5709dbc01329575763c06e8c906d153e4b6e98416fa2d286
696-r6-post-40-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.65 1.93 2.10 | exit status 0 | time in uptime | 7b563d54e60a817b5709dbc01329575763c06e8c906d153e4b6e98416fa2d286
697-r6-post-41-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.65 1.93 2.10 | exit status 0 | time in uptime | 7b563d54e60a817b5709dbc01329575763c06e8c906d153e4b6e98416fa2d286
698-r6-post-42-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.68 1.93 2.10 | exit status 0 | time in uptime | 2ab1ee1a5c37b29a028ecd7881c60741933b532afe193aa96b403a29bc3816ea
699-r6-post-43-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.68 1.93 2.10 | exit status 0 | time in uptime | 2ab1ee1a5c37b29a028ecd7881c60741933b532afe193aa96b403a29bc3816ea
700-review-r6-break-sites.log | review_break_edits | 22:25  1 user, load averages: 1.68 1.93 2.10 | exit status 0 | time in uptime | 76a7a3e90734765b2c4ed69aef05a85d1236a1ae9b05777ee83b6d029ca4a33b
701-r6-post-44-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.63 1.91 2.09 | exit status 0 | time in uptime | a69e720b97eaf472406510db83937b275db1b8c54cddd2177743a54c1f543b94
702-r6-post-45-wait.log | load_window | 22:25  up 8 days, 13:52, 1 user, load averages: 1.63 1.91 2.09 | exit status 0 | time in uptime | a69e720b97eaf472406510db83937b275db1b8c54cddd2177743a54c1f543b94
703-r6-post-46-wait.log | load_window | 22:25  up 8 days, 13:53, 1 user, load averages: 1.66 1.91 2.09 | exit status 0 | time in uptime | 30724af94d8ce898f494c483b75df193fbf8039705780aef9d339af76a50827f
704-r6-post-47-wait.log | load_window | 22:25  up 8 days, 13:53, 1 user, load averages: 1.66 1.91 2.09 | exit status 0 | time in uptime | 30724af94d8ce898f494c483b75df193fbf8039705780aef9d339af76a50827f
705-r6-post-48-wait.log | load_window | 22:25  up 8 days, 13:53, 1 user, load averages: 1.66 1.91 2.09 | exit status 0 | time in uptime | 30724af94d8ce898f494c483b75df193fbf8039705780aef9d339af76a50827f
706-r6-post-49-wait.log | load_window | 22:25  up 8 days, 13:53, 1 user, load averages: 1.76 1.93 2.09 | exit status 0 | time in uptime | 0c3355e318845d166cc1fe710c9971c9d451e65e91b27cfde3b3625b61bd5eea
707-r6-post-50-wait.log | load_window | 22:25  up 8 days, 13:53, 1 user, load averages: 1.76 1.93 2.09 | exit status 0 | time in uptime | 0c3355e318845d166cc1fe710c9971c9d451e65e91b27cfde3b3625b61bd5eea
708-document-r6-observation-choice.log | m4_seat_notes | 22:25  1 user, load averages: 1.79 1.93 2.09 | exit status 0 | time in uptime | 6cba319048f3971fd8ad61d2556d18dbfe19f6a03b834e0e5d04c761b2ad32f7
709-r6-after-count.log | rg 'passing runs out of' logs/641-r6-after-observer.log | 22:25  1 user, load averages: 1.69 1.90 2.08 | exit status 0 | time in uptime | d46996a9dfc657b0ef507689621f12d8b723debee70e24da1b5be5e5fcb1ffe0
710-r6-message-check.log | check_message /private/tmp/m4-work.805uSqGK/r6.txt | 22:25  1 user, load averages: 1.69 1.90 2.08 | exit status 0 | time in uptime | 855cd4839b4b45d2b3a130450f87f5a73489c6d4d8f2a9365cb39e34493dbcb4
711-r6-stage.log | git -C tui add test/phase3b/m4-finding-helpers.ts test/phase3b/m4-findings.test.tsx | 22:25  1 user, load averages: 1.69 1.90 2.08 | exit status 0 | time in uptime | c659a3abeea8b7853d39bffbbca942315bb63d3365465d561a9f510a5469aa5d
712-r6-diff-check.log | git -C tui diff --cached --check | 22:25  1 user, load averages: 1.69 1.90 2.08 | exit status 0 | time in uptime | 29351ab74c96be4b82894690495f7ea26b77f15a8b6d4bc25c9a97c90df8a1db
713-r6-commit.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/r6.txt | 22:26  1 user, load averages: 1.55 1.87 2.06 | exit status 0 | time in uptime | 391d73da05ee43945cdda10f8d869d338b8569212e9431b1af6795f8ff88257c
714-r6-head.log | git -C tui log -1 '--format=%H %P %s' | 22:26  1 user, load averages: 1.55 1.87 2.06 | exit status 0 | time in uptime | a7b5a3d84f22fcd9e13e8cc1a041463d3414b5e145541ad2c110462fd090fa32
715-7.2-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 6.6b test/phase3b/m4-guard.test.tsx '8=Catalog and seat actions stay local with the test and founder clients' | 22:26  1 user, load averages: 1.53 1.85 2.05 | exit status 0 | time in uptime | 077a41e1d0e309adf6d15a698a0b623fef6fb0454b1fcdd9dae5886f6d6d4bbb
716-7.2-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/cli.ts '// apps/madbridge/src/cli.ts' '// apps/madbridge/src/cli.ts import "./tui/live/line-buffer";' | 22:26  1 user, load averages: 1.53 1.85 2.05 | exit status 0 | time in uptime | cbb1faae9fb5357b59061f344c470222e18d5c3e5ea8960b589fc9d91482d595
717-7.2-diff.log | git -C tui diff -- apps/madbridge/src/cli.ts | 22:26  1 user, load averages: 1.53 1.85 2.05 | exit status 0 | time in uptime | c4cfee60ec66645ed18c208e83e40625057d46cc808d62f4a42e341a47f33674
718-7.2-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:26  up 8 days, 13:54, 1 user, load averages: 1.40 1.81 2.04 | exit status 0 | Mon Nov 30 03:26:28 UTC 2026, Mon Nov 30 03:26:29 UTC 2026 | 2855c91a7b334dbb65eb4ce5269d0766440ec35ec0d8625d2d81344ce7ad5556
719-7.2-wait.log | load_window | 22:26  up 8 days, 13:54, 1 user, load averages: 1.40 1.81 2.04 | exit status 0 | time in uptime | 4846fa6c9d7e804d867c3ea80eabdb6bf8a12e9ba186f7e83ab2364bd010ae1c
720-7.2-test.log | bun test test/phase3b/m4-findings.test.tsx | 22:26  up 8 days, 13:54, 1 user, load averages: 1.40 1.81 2.04 | exit status 1 | Mon Nov 30 03:26:30 UTC 2026, Mon Nov 30 03:26:32 UTC 2026 | 939537acadeb123d9af03d3b148135c4450a79b9289565ec917a8b6c15ef7064 | preceding wait 719-7.2-wait.log
721-7.2-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 7.2 test/phase3b/m4-findings.test.tsx '29=No live TUI module is reachable from the command entry point' | 22:26  1 user, load averages: 1.69 1.87 2.06 | exit status 0 | time in uptime | 8db24aa88c13fc6e2ded6a11b947dcceec098910d2387b365a07b4b60a97982a
722-7.2-restore.log | restore_break apps/madbridge/src/cli.ts | 22:26  1 user, load averages: 1.69 1.87 2.06 | exit status 0 | time in uptime | 1602e5a4b355f9d581cd4c410db37397c4260ef5e89940537051b05a80784dfd
723-7.2b-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 7.2 test/phase3b/m4-findings.test.tsx '29=No live TUI module is reachable from the command entry point' | 22:26  1 user, load averages: 1.69 1.87 2.06 | exit status 0 | time in uptime | 8db24aa88c13fc6e2ded6a11b947dcceec098910d2387b365a07b4b60a97982a
724-7.2b-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/cli.ts '// apps/madbridge/src/cli.ts' '// apps/madbridge/src/cli.ts import "./tui/live/session-control";' | 22:26  1 user, load averages: 1.69 1.87 2.06 | exit status 0 | time in uptime | 6fb463eeab6cfa38d6d2831277371b91df25b48be701922f456fc80bf55323e5
725-7.2b-diff.log | git -C tui diff -- apps/madbridge/src/cli.ts | 22:26  1 user, load averages: 1.69 1.87 2.06 | exit status 0 | time in uptime | a4a5392a78cdeff5486de3465965d5daffcbe01a925860773d72e2f9bd665048
726-7.2b-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:26  up 8 days, 13:54, 1 user, load averages: 1.69 1.87 2.06 | exit status 0 | Mon Nov 30 03:26:33 UTC 2026, Mon Nov 30 03:26:33 UTC 2026 | aed267b9a6afc1555f7a34045d031a668b8fb612825b997f2e4b9255444b154a
727-7.2b-wait.log | load_window | 22:26  up 8 days, 13:54, 1 user, load averages: 1.69 1.87 2.06 | exit status 0 | time in uptime | cfdeeba5490144ebf39d6cb50c0f32236a6cdde1aa32f1d4d0b725d8562d71a8
728-7.2b-test.log | bun test test/phase3b/m4-findings.test.tsx | 22:26  up 8 days, 13:54, 1 user, load averages: 1.69 1.87 2.06 | exit status 1 | Mon Nov 30 03:26:34 UTC 2026, Mon Nov 30 03:26:37 UTC 2026 | bb62f8f07a469bc90ee12bb915782fc95415d3a1e3ac6b9f190d15ae841a9264 | preceding wait 727-7.2b-wait.log
729-verify-expiry-evidence-paths.log | inspect_expiry | 22:26  1 user, load averages: 1.88 1.90 2.07 | exit status 0 | time in uptime | f7b052aa8b80e83ec9dff23c59a218e22fc2cd3c07ac3b5bffad7d54c4f3833c
730-7.2b-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 7.2b test/phase3b/m4-findings.test.tsx '29=No live TUI module is reachable from the command entry point' | 22:26  1 user, load averages: 1.88 1.90 2.07 | exit status 0 | time in uptime | dcd2ce047a3c438d64c93f22fb921b5cd3ec9cdeec78d7148b22781168221515
731-7.2b-restore.log | restore_break apps/madbridge/src/cli.ts | 22:26  1 user, load averages: 1.88 1.90 2.07 | exit status 0 | time in uptime | 69f20e2abbc582b531a3f895b617ab91f51c5b730ec006a665754575276516ef
732-7.5-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 7.2b test/phase3b/m4-findings.test.tsx '29=No live TUI module is reachable from the command entry point' | 22:26  1 user, load averages: 1.88 1.90 2.07 | exit status 0 | time in uptime | dcd2ce047a3c438d64c93f22fb921b5cd3ec9cdeec78d7148b22781168221515
733-7.5-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/live/retention.ts 'this.nextStartsLine = this.previousCR || byte === 10;' 'this.nextStartsLine = byte === 10;' | 22:26  1 user, load averages: 1.88 1.90 2.07 | exit status 0 | time in uptime | ac26ea90080714cf85845b2f499c2df5590961952634d6d8fe2b1e2c8e087284
734-7.5-diff.log | git -C tui diff -- apps/madbridge/src/tui/live/retention.ts | 22:26  1 user, load averages: 1.88 1.90 2.07 | exit status 0 | time in uptime | 0efc0d8c7c40601549283f78eb0673727d616df21a9c4482a8dea098f13a4586
735-7.5-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:26  up 8 days, 13:54, 1 user, load averages: 1.88 1.90 2.07 | exit status 0 | Mon Nov 30 03:26:39 UTC 2026, Mon Nov 30 03:26:40 UTC 2026 | a52b4973228687f5ccc915136d2ee8319228777213bb3993744fce2882c01acf
736-7.5-wait.log | load_window | 22:28  up 8 days, 13:56, 1 user, load averages: 2.26 1.92 2.04 | exit status 0 | time in uptime | cfa72a82fbc43201330de96fe5a3f1f302295af2782f47ff1c93f61e2f5e0c59
737-audit-break-receipt-reader.log | r6_assertion_coverage | 22:29  1 user, load averages: 2.32 1.97 2.05 | exit status 0 | time in uptime | 323ce948087734bd4a025fe864ca5132677bf832cb5769213f49c92bf68507ed
738-prepare-final-attribution.log | prepare_final_proof | 22:30  1 user, load averages: 1.89 1.91 2.02 | exit status 0 | time in uptime | 4fb87fc575a88ddcf4b0781c6060e4199ce0975dd6f680ceb888d9b7bd36d482
739-7.5-test.log | bun test test/phase3b/m4-findings.test.tsx | 22:30  up 8 days, 13:57, 1 user, load averages: 1.98 1.93 2.03 | exit status 1 | Mon Nov 30 03:30:14 UTC 2026, Mon Nov 30 03:30:16 UTC 2026 | f31726901a1729baacb5b865ccf470561eea342c5fd6a699ce46d98a8da22d9b | preceding wait 736-7.5-wait.log
740-7.5-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 7.5 test/phase3b/m4-findings.test.tsx '47=A lone carriage return separates retained lines across frames' | 22:30  1 user, load averages: 1.98 1.93 2.03 | exit status 0 | time in uptime | f1eafc7d5349af3515c9df63616ec4835013de0148ff020de6d927f712f94cd8
741-7.5-restore.log | restore_break apps/madbridge/src/tui/live/retention.ts | 22:30  1 user, load averages: 1.98 1.93 2.03 | exit status 0 | time in uptime | 4aedba73a337635a77235e9b7798b43719a2f1de602f124d1a3c68bf78e7d284
742-7.8-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 7.5 test/phase3b/m4-findings.test.tsx '47=A lone carriage return separates retained lines across frames' | 22:30  1 user, load averages: 1.98 1.93 2.03 | exit status 0 | time in uptime | f1eafc7d5349af3515c9df63616ec4835013de0148ff020de6d927f712f94cd8
743-7.8-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/components/StatusBar.tsx 'if (state.connected === false) return livenessWord(state);' 'if (state.connected === false && state.ownershipState === "owned") return livenessWord(state);' | 22:30  1 user, load averages: 1.98 1.93 2.03 | exit status 0 | time in uptime | 36a0a3ba76ed0bb52fda6f00d40a8d051db4e5e7708f60d5e4fa89637b3aa70b
744-7.8-diff.log | git -C tui diff -- apps/madbridge/src/tui/components/StatusBar.tsx | 22:30  1 user, load averages: 1.98 1.93 2.03 | exit status 0 | time in uptime | 38b3569de139725cfd46c983f7d9a6fb8a3b1333299ac50d0d6c64cd19b33ea6
745-latest-r6-break-wait.log | progress7 | 22:30  1 user, load averages: 1.90 1.91 2.02 | exit status 0 | time in uptime | da034e462d2747130a78282ee8978d74a11fedf0cef47c44d4d6de882da0eadb
746-7.8-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:30  up 8 days, 13:58, 1 user, load averages: 1.93 1.92 2.02 | exit status 0 | Mon Nov 30 03:30:33 UTC 2026, Mon Nov 30 03:30:33 UTC 2026 | 8b4403ef398ecc1c7d99c71ff4f243a274045b0271096d832416775566007435
747-7.8-wait.log | load_window | 22:30  up 8 days, 13:58, 1 user, load averages: 1.79 1.89 2.01 | exit status 0 | time in uptime | f28b2d5aee94c9cd63df2b9e6242d2a074787bc0931aedef6f1a95261c5523f1
748-7.8-test.log | bun test test/phase3b/m4-findings.test.tsx | 22:30  up 8 days, 13:58, 1 user, load averages: 1.79 1.89 2.01 | exit status 1 | Mon Nov 30 03:30:46 UTC 2026, Mon Nov 30 03:30:47 UTC 2026 | 2845ad262da4e64c7669acca35ea4cdb3cc1e517cb8ba41c1a41e241170aa734 | preceding wait 747-7.8-wait.log
749-7.8-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 7.8 test/phase3b/m4-findings.test.tsx '89=Ended non-owned projections show no current owner, writer or token' | 22:30  1 user, load averages: 1.80 1.89 2.01 | exit status 0 | time in uptime | 4eb05d55a32a9c36778d0d4d4751cc80823859693a3aa77b2c2b838d14a47512
750-7.8-restore.log | restore_break apps/madbridge/src/tui/components/StatusBar.tsx | 22:30  1 user, load averages: 1.80 1.89 2.01 | exit status 0 | time in uptime | d0c1afcb251cb835076aa5d9aed09cb6e5daa655fc3d82135add2ef6037924d0
751-r7-work.log | r7_work | 22:31  1 user, load averages: 1.61 1.84 1.99 | exit status 0 | time in uptime | cb8fc1379c35e31878c3e95c177f087e122cc2e7ecaf0c7e76eeb96aed0da611
752-r7-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:31  up 8 days, 13:59, 1 user, load averages: 1.52 1.78 1.96 | exit status 0 | Mon Nov 30 03:31:46 UTC 2026, Mon Nov 30 03:31:47 UTC 2026 | c76c46ad6f423646dca42b490574ec8f91d518a8845825ad8cbfd71fb014af72
753-r7-types.log | bunx tsc --noEmit | 22:31  up 8 days, 13:59, 1 user, load averages: 1.47 1.77 1.95 | exit status 2 | Mon Nov 30 03:31:48 UTC 2026, Mon Nov 30 03:31:51 UTC 2026 | 76f954fc4b25fe5002fbccd4d35f7683d37f23b2efb3221c2d1a77adf3baae6c
754-inspect-gate-lock-and-messages.log | check_lock_reference | 22:31  1 user, load averages: 1.36 1.74 1.94 | exit status 0 | time in uptime | 41a6a22666f100d2189cce068055085aeda46eac4e5421141ee3c9720e11cb8c
755-r7-correct-id-reader.log | r7_fix | 22:32  1 user, load averages: 0.94 1.60 1.88 | exit status 0 | time in uptime | 4576964efaecc57a98c10687a677b6796a4738859e48345e5ecb960e6f4bdae0
756-r7-corrected-types.log | bunx tsc --noEmit | 22:32  up 8 days, 14 hrs, 1 user, load averages: 1.11 1.59 1.87 | exit status 0 | Mon Nov 30 03:32:53 UTC 2026, Mon Nov 30 03:32:56 UTC 2026 | 824ad75c57c1b0080ecef8ae30e1b6fbd63b733606c26901125b0d7370282f02
757-r7-wait.log | load_window | 22:33  up 8 days, 14 hrs, 1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | cf4974a6416d3d5c6da519013ebd9b35d9fb541c2e6313f809dab1a413a30bef
758-r7-test.log | bun test test/phase3b/m4-fixture.test.ts | 22:33  up 8 days, 14 hrs, 1 user, load averages: 1.48 1.65 1.89 | exit status 0 | Mon Nov 30 03:33:01 UTC 2026, Mon Nov 30 03:33:02 UTC 2026 | 45825b6b860cb644feedd1a387f86ce0d23dcc54f9c9598ca850794aa814f125 | preceding wait 757-r7-wait.log
759-r7-message-check.log | check_message /private/tmp/m4-work.805uSqGK/r7.txt | 22:33  1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | 99514fafb06c887aab1895edd450252d3d9442570b2eaf9adc13c887aa5ce0a8
760-r7-stage.log | git -C tui add apps/madbridge/src/tui/main.tsx test/phase3b/m4-fixture.test.ts | 22:33  1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | 48fa805ec2ebbe2b4e54bbea02e2fa93ade4467882c59ca2c15924f0e56ecd63
761-r7-diff-check.log | git -C tui diff --cached --check | 22:33  1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | c124ebccda38e5b9d3a51488fd17cc8c12eb6684a4dc7dd20c4851021e35ba55
762-r7-commit.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/r7.txt | 22:33  1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | f11c6157c5ecb6a7d2d1f17ec8b8bad4779ebeb98bb585c50be3348e3325c462
763-r7-head.log | git -C tui log -1 '--format=%H %P %s' | 22:33  1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | a128b88d9e8074b209c7f2e37df59b222ac8439aefc7533782247e1917f42fb6
764-8a-previous.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 7.8 test/phase3b/m4-findings.test.tsx '89=Ended non-owned projections show no current owner, writer or token' | 22:33  1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | 818733fadc0b59f3b766b9402088622681aa9176f31032138acf019cf568b2a5
765-8a-change.log | python3 /private/tmp/m4-work.805uSqGK/replace.py apps/madbridge/src/tui/main.tsx 'execution_id: "exec-antigravity"' 'execution_id: "exec-madv-surface"' | 22:33  1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | 728272d83adb1a1fc85665adb1492f7064d38f7d3a36fb8aac125ee6c0f86b34
766-8a-diff.log | git -C tui diff -- apps/madbridge/src/tui/main.tsx | 22:33  1 user, load averages: 1.48 1.65 1.89 | exit status 0 | time in uptime | 0ae5ac821765ef08e1c32d5580261dbacfa4f83eb2379f2c80d4b3864bc3b21b
767-prepare-install-cleanliness.log | write_install_check | 22:33  1 user, load averages: 1.41 1.63 1.88 | exit status 0 | time in uptime | 22c1c9e96a7c29401f2f2b9d1022329239891bc9d72860cb42eb2dabde8b1256
768-8a-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:33  up 8 days, 14 hrs, 1 user, load averages: 1.41 1.63 1.88 | exit status 0 | Mon Nov 30 03:33:11 UTC 2026, Mon Nov 30 03:33:12 UTC 2026 | 97bd812e9ed6b2f612bb2421360a1f3fb7571479009bed6ad56e812c2d55d106
769-8a-wait.log | load_window | 22:33  up 8 days, 14 hrs, 1 user, load averages: 1.41 1.63 1.88 | exit status 0 | time in uptime | c6562d59817ca5aff036eab7471f02737889df90d28d2aecd863a097f17eb6d6
770-8a-test.log | bun test test/phase3b/m4-fixture.test.ts | 22:33  up 8 days, 14 hrs, 1 user, load averages: 1.41 1.63 1.88 | exit status 1 | Mon Nov 30 03:33:13 UTC 2026, Mon Nov 30 03:33:14 UTC 2026 | 266d2e655fcecbe9642ec2bc2e827d7fa293528e767e27963476a4d659bce5ac | preceding wait 769-8a-wait.log
771-8a-assertion.log | python3 /private/tmp/m4-work.805uSqGK/verify-break.py 8a test/phase3b/m4-fixture.test.ts '53=Both streamed fixture actors belong to the snapshot executions' | 22:33  1 user, load averages: 1.70 1.68 1.89 | exit status 0 | time in uptime | 376a5818a33554da8c03594b81e2d146fef08b6c3124b62b0f26cbb65e369ac0
772-8a-restore.log | restore_break apps/madbridge/src/tui/main.tsx | 22:33  1 user, load averages: 1.70 1.68 1.89 | exit status 0 | time in uptime | c1549d30c9c395bca7ec319cb45ab40ea41dbeed22edab6d416d274d5f55181e
773-r8-work.log | r8_work | 22:33  1 user, load averages: 1.64 1.67 1.89 | exit status 0 | time in uptime | d41640764a6ac4455aef04cebb6847a39cbe4e29374dc1bff7d04a9f3d0f5688
774-r8-types.log | bunx tsc --noEmit | 22:33  up 8 days, 14:01, 1 user, load averages: 1.48 1.64 1.87 | exit status 0 | Mon Nov 30 03:33:36 UTC 2026, Mon Nov 30 03:33:39 UTC 2026 | d3ae0c4e278f73785eaa2b147d06d3894f2139ddafb731c57108c732d2525e1b
775-r8-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:33  up 8 days, 14:01, 1 user, load averages: 1.76 1.69 1.89 | exit status 0 | Mon Nov 30 03:33:42 UTC 2026, Mon Nov 30 03:33:43 UTC 2026 | 39723da5273137b1278da8263b42beb3e3dfdc7b1cc82eb029ba77f69c04685b
776-r8-evidence-wait.log | load_window | 22:33  up 8 days, 14:01, 1 user, load averages: 2.10 1.77 1.92 | exit status 0 | time in uptime | 6734bc3253c9de23f516e5cc37e2dadb2e34cccc1d3deec707c0e4a644dea828
777-prepare-independent-suite-comparison.log | write_suite_arithmetic | 22:33  1 user, load averages: 1.93 1.74 1.90 | exit status 0 | time in uptime | f70e20a10ae38422f27bbcc98002ac638a6f10069386f859fe93133ca8546d3a
778-verify-local-assertion-register.log | m4_r8_crosschecks | 22:34  1 user, load averages: 1.87 1.73 1.90 | exit status 0 | time in uptime | 61ef37538bb9dd5b8bb795e2e48d5391b4f24f28df41e599f15940b9c502402a
779-r8-evidence-run.log | bun scripts/phase3b/m4-evidence.tsx /Users/michaeldaley/builds/m4-r1/evidence | 22:34  up 8 days, 14:01, 1 user, load averages: 1.80 1.72 1.89 | exit status 0 | Mon Nov 30 03:34:14 UTC 2026, Mon Nov 30 03:35:25 UTC 2026 | 2934b89944821d740b78fdcc6f54e1574be869b5977b8493f32cd3e725e71ed2 | preceding wait 776-r8-evidence-wait.log
780-r8-check-transcripts.log | python3 /private/tmp/m4-work.805uSqGK/check-source-transcripts.py | 22:35  1 user, load averages: 1.49 1.61 1.83 | exit status 0 | time in uptime | d70463c147ce864d01ec9bb7c39e3f7daf57c58337173a4697a1a532c96469e6
781-r8-manifest.log | create_manifest | 22:35  1 user, load averages: 1.49 1.61 1.83 | exit status 0 | time in uptime | 361966cd80d9416a0d383d8a45864579301d0b16c37f14182a48ffcc1b11373a
782-r8-verify-manifest.log | check_manifest | 22:35  1 user, load averages: 1.49 1.61 1.83 | exit status 0 | time in uptime | ab85893931ba327051f41e619fb6aeac3af3bbb902ee97190ba16b31f2211794
783-r8-packet.log | python3 /private/tmp/m4-work.805uSqGK/packet.py | 22:35  1 user, load averages: 1.49 1.61 1.83 | exit status 0 | time in uptime | 9037845146be33731534bac5ec215a4d5dda4edc91d1a806ad3a7d8ac8d7f9af
784-r8-check-packet.log | inspect_r8 | 22:35  1 user, load averages: 1.45 1.60 1.83 | exit status 0 | time in uptime | e9bf1df000cea92a683490f7aa3ea4ad8000d9cf22582069b4f95a0cd9b5933d
785-r8-message-check.log | check_message /private/tmp/m4-work.805uSqGK/r8.txt | 22:35  1 user, load averages: 1.45 1.60 1.83 | exit status 0 | time in uptime | f52ed21da9f85b87a95bce526047d6a41eb28b0efffea82744afb33de548d66e
786-r8-stage.log | git -C tui add scripts/phase3b/m4-evidence.tsx docs/verification/phase-3b-m4-evidence.md | 22:35  1 user, load averages: 1.45 1.60 1.83 | exit status 0 | time in uptime | e647b7ba51beb431db0bf9ba82047e086ab349facd115e88b85ecf67c2e7356e
787-r8-diff-check.log | git -C tui diff --cached --check | 22:35  1 user, load averages: 1.45 1.60 1.83 | exit status 0 | time in uptime | 1e91926cb27aaed4b107e48ad400ed5e6a854d4f21518ff1787c005a212302e1
788-r8-commit.log | git -C tui commit -F /private/tmp/m4-work.805uSqGK/r8.txt | 22:35  1 user, load averages: 1.57 1.62 1.83 | exit status 0 | time in uptime | 609d853c4cc01d063b464536a8c38b46eb5ca01a6b087543ff5204bfcbaa8667
789-r8-head.log | git -C tui log -1 '--format=%H %P %s' | 22:35  1 user, load averages: 1.57 1.62 1.83 | exit status 0 | time in uptime | d1a4eebc347252d410a2beb1a1bf883cd5b41a4af7629f7516d0e92546b8e440
790-full-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:36  up 8 days, 14:03, 1 user, load averages: 1.69 1.62 1.82 | exit status 0 | Mon Nov 30 03:36:23 UTC 2026, Mon Nov 30 03:36:24 UTC 2026 | 18aa3c69afd86813efbc5f4b512a1859048c67321e5820d8c977991c66a11c2f
791-full-lock-before.log | before_install | 22:36  1 user, load averages: 1.69 1.62 1.82 | exit status 0 | time in uptime | 2f0bdae53d0ad3c8f5bcee9836af25ce3ba5302fc71bfb69913a54d8cd508462
792-full-install.log | bun install --frozen-lockfile | 22:36  up 8 days, 14:04, 1 user, load averages: 2.03 1.70 1.85 | exit status 0 | Mon Nov 30 03:36:25 UTC 2026, Mon Nov 30 03:36:26 UTC 2026 | 64d97966a096a1bba29c7767495947dbf236d6ddad41d65e2dc9153b9219b594
793-full-lock-after.log | after_install | 22:36  1 user, load averages: 2.03 1.70 1.85 | exit status 0 | time in uptime | 90f721746ece7e930877410c9825269396ce14c223d066c12c5b20a27612a62b
794-full-types.log | bunx tsc --noEmit | 22:36  up 8 days, 14:04, 1 user, load averages: 2.03 1.70 1.85 | exit status 0 | Mon Nov 30 03:36:27 UTC 2026, Mon Nov 30 03:36:31 UTC 2026 | 608fb7a12855c6d90bbb1bae25012bcb74ba1e2b18aef6363080a3bf41af1551
795-full-suite-runtime.log | command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:36  up 8 days, 14:04, 1 user, load averages: 2.83 1.87 1.91 | exit status 0 | Mon Nov 30 03:36:32 UTC 2026, Mon Nov 30 03:36:32 UTC 2026 | 2b72c6c11dfdab6836963b56d86ee3dc955d3be68438790b532148e77c5ebaca | preceding wait 776-r8-evidence-wait.log
796-full-wait.log | load_window | 22:36  up 8 days, 14:04, 1 user, load averages: 2.83 1.87 1.91 | exit status 0 | time in uptime | 15f24a90f2cf49005ee9e718ebac274ef8a8be493d672a28d4e5c47e5be32d53
797-refine-delivery-receipts.log | polish_receipt_output | 22:36  1 user, load averages: 2.14 1.78 1.88 | exit status 0 | time in uptime | 93706f95295600fc0f7f671e91b6163dee2a933a06df779c4f3f87634f38e3eb
798-verify-final-evidence-obligations.log | m4_doc_requirements | 22:37  1 user, load averages: 2.47 1.90 1.91 | exit status 0 | time in uptime | fe83bef804f0a3312b3f2cd4a7630786c2fb591ffbab20a96bef9724e817ab5d
799-prepare-delivery-format-check.log | m4_verify_delivery_format | 22:37  1 user, load averages: 2.19 1.87 1.90 | exit status 0 | time in uptime | 35a305acad8d705b90bfc134a334a4e71d7ade6cefa9c59a15e256ba0692a59a
800-full-suite-progress.log | full_progress | 22:38  1 user, load averages: 1.76 1.82 1.88 | exit status 0 | time in uptime | 885e2bdbdb7046fe7195039e7c29da1610f9b78c4d74b7d806ddf907d873cef6
801-full-suite.log | bun test | 22:39  up 8 days, 14:06, 1 user, load averages: 1.94 1.85 1.89 | exit status 0 | Mon Nov 30 03:39:03 UTC 2026, Mon Nov 30 03:44:57 UTC 2026 | f7806a3949748863b03d30fbe25d0f1befacb599fcea668b3d5ecb31405f1479 | preceding wait 796-full-wait.log
802-document-frozen-install-receipts.log | close_gate_receipts | 22:40  1 user, load averages: 2.44 1.99 1.94 | exit status 0 | time in uptime | c3400eb57b31dd28673c183042dd5a25a03a2c023e21f5f228cceb71382aa50e
803-record-ui-and-install-diagnostics.log | note_observation_warnings | 22:40  1 user, load averages: 2.67 2.05 1.96 | exit status 0 | time in uptime | 03b14a10a4eca6958196c3e0a296cba193eb1aab4241761d4a93dc7270b062a9
804-full-progress-count.log | summarize_active_suite | 22:40  1 user, load averages: 2.62 2.05 1.96 | exit status 0 | time in uptime | 469898bbb24a3cde07b7d81de4d6da2f3e98803b48abe35f6e418547411502a5
805-full-run-progress.log | m4_full_counts | 22:41  1 user, load averages: 1.83 1.90 1.91 | exit status 0 | time in uptime | e9c51e95b65636f9153bb017f5b36034ded059ac63e2dea276dd13f36a7b36a5
806-full-suite-observation.log | full_run_progress | 22:43  1 user, load averages: 1.99 1.92 1.91 | exit status 0 | time in uptime | ca31b0ac8fa5c904a47e2d5fe33d6b53d9f84d0874113f15d225adaad7215aa0
807-full-test-list.log | python3 /private/tmp/m4-work.805uSqGK/suite-list.py list logs/801-full-suite.log | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | 895c0ef7527cda906590d40d4a834458b84723328348c20a7ae1e70179d80fe0
808-full-compare.log | python3 /private/tmp/m4-work.805uSqGK/suite-list.py compare logs/094-base-list.log logs/807-full-test-list.log | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | 00d6c52764536a572deb2b879e53bdc7f6364d2663813dd7b7a0f857cb0120aa
809-full-added-arithmetic.log | python3 /private/tmp/m4-work.805uSqGK/verify-additions.py full | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | 75f356c06579a2bf30e8cc985e0ea20662ea1701461398c731422a4b67702b38
810-full-diff-check.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --check 97b8b4c67a4170c942dc1c3db96379783f718773 HEAD | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | d37978a1d466af1889141b4a440ebc5617ff6aed3cd1ebe90509cb27c5ada5a7
811-full-paths.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --name-status 97b8b4c67a4170c942dc1c3db96379783f718773 HEAD | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | f7849d7ef0d7a6f7b5535954750327f7b99f711d2bf9d40d42ec56b5da4264e9
812-full-validate-paths.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 python3 /private/tmp/m4-work.805uSqGK/scope.py paths | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | a38da8ced75788a4a221059e6806bae3716bbda00ee5881c54aa587ccfb27cfb
813-full-protected-stat.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --stat --diff-filter=MDRT 97b8b4c67a4170c942dc1c3db96379783f718773 HEAD -- . ':(exclude)apps/madbridge/src/tui/App.tsx' ':(exclude)apps/madbridge/src/tui/panes/GovernancePane.tsx' ':(exclude)apps/madbridge/src/tui/main.tsx' ':(exclude)packages/broker/src/in-process-client.ts' ':(exclude)testdata/tui-chaos/goldens' | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | 5df430f63fe54655760adbea2863ac0439ceda2fb576b4510a1ab838fbe5b07e
814-full-manifest-stat.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --stat 97b8b4c67a4170c942dc1c3db96379783f718773 HEAD -- '*package.json' '*tsconfig*' bun.lock | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | 232ecb5e23047cc2c3a6b40a2aa46b7cc50174cb78b738d5a5414748e3140094
815-full-added-app.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --name-only --diff-filter=A 97b8b4c67a4170c942dc1c3db96379783f718773 HEAD -- apps/madbridge/src | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | 693a0ab3e611b41fb7f8cb3c141240c5ae1c24599fecf2e2b7d616a279e5c4cf
816-full-added-packages.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --name-only --diff-filter=A 97b8b4c67a4170c942dc1c3db96379783f718773 HEAD -- packages | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | e471f7c908cf3cf06fe2e488a067a03920d0ef9eef2fb5353f0d6b327a050ca4
817-full-existing-tests.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --name-only --diff-filter=M 97b8b4c67a4170c942dc1c3db96379783f718773 HEAD -- '*.test.ts' '*.test.tsx' | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | c0802fcf0321606503fddc64fb84aecf05ee1038f77def3dad220d3094071292
818-full-importers.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 python3 /private/tmp/m4-work.805uSqGK/scope.py imports | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | 6b9a8d0a32d76a4f729f11bcad0d0643c2352c61b91babd37647f9e08d0a989b
819-full-status.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui status -sb | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | ad00bfc7da13865a4192434d8b44377e69ea77dc33e68a859c9d7419cc20172e
820-full-untracked.log | env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui ls-files --others --exclude-standard | 22:44  1 user, load averages: 2.05 1.97 1.93 | exit status 0 | time in uptime | f1670bec299d0a4f4043182114b588ae81acb9c51337be506017a3d7fe8661b5
821-preclosing-inventory.log | m4_preclose | 22:45  1 user, load averages: 1.88 1.93 1.92 | exit status 0 | time in uptime | 265cc402c10e01b6098865032e6550b5d9af3f22bc842c9e93bb2306bec68ba4
