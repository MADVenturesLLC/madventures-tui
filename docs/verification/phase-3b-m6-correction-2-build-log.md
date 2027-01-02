# Phase 3B M6 · second correction

## Opening record

DEC-20261228-01 B1–B4 commissions this change on build/3b-m6-r1 for draft PR 264. M6 remains the certification candidate. It has zero correction rounds. B3 counts the coming Tier-2 verdict under milestone 9. The change itself adds no round.

- Binding base 998bf121e7b83aeca6ed9c84618ccc632760dc82
- Candidate commit fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9
- Starting head cefbef52bdc17b7b10d2292dbf88ae91d7a8922d
- Starting tree 6d2acf7a734978b91fa8a0ff761a337b283eab9f
- Local origin/main at entry f590d2aebddf7cf73cd65fb79763a9ba144ec5ab

B5–B7 apply DEC-20261215-01 B5, B7–B9 and DEC-20261213-01 with its addenda to this seat, configuration and record. B8 carries the first act's B10, B12 and B13, including DEC-20261129-01 B11.1–5 as amended for builder fixes, unchanged goldens, logged load waits, restored breaks or Founder handoff, and record corrections. B14 of that November act and DEC-20261201-01 Addendum 1 B9 govern Hermes. No Hermes use or process inspection. H3 ruling 1 leaves the TUI untouched. B9 reserves delivery version 5 for the Founder. B12 carries the first act's B17 order. B13 carries B18 and DEC-20261210-01 B27. B15–B19 control scope, evidence, gates, review and stops. B20–B21 and Part D leave live work to a later act.

### Identity and FIRST

Codex, OpenAI GPT-6 family. The configured model is gpt-6.3-astra. Exact active ID and effort were not shown. The catalog also showed gpt-5.6-luna, gpt-6-astra, gpt-6-luna, gpt-6-sol and gpt-6.1-sol. B6.2 treats the catalog as informational. No switch, fallback or reroute appeared. Persistent mode, root agent /root, four slots, managed workspace-write, restricted filesystem and network, zsh, America/New_York. The launch specifies on-request. The harness offers per-command escalation and did not separately display the literal approval policy or reviewer. No MCP server shown or reported by the Founder's check.

The functions namespace showed wait, request_user_input_async, send_message_to_user_async and exec. Inside exec were apply_patch, exec_command, write_stdin and clock__curr_time plus the four resource and image entries included in the six names of Addendum 2 B4. Clock showed sleep. Collaboration showed followup_task, interrupt_agent, list_agents, send_message, wait_agent and the creation entry included in the six names of Addendum 2 B4. Deferred namespaces were message_user and the harness namespace included in the six names of Addendum 2 B4. No individual deferred names were displayed initially. The system skills folder of the second configuration showed imagegen, openai-docs, skill-creator and skill-installer, each in its own same-name subfolder. No skill used.

Role builder, actor session:codex/3b-m6-c2, surface codex. Working directory /Users/michaeldaley/builds/m6-c2. Git identity daley40-lab with 293512385+daley40-lab@users.noreply.github.com. CLI output follows. The alias warning is permitted.

~~~~text
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.177.4
~~~~

FIRST item 5 passed. Only the repository tree appeared. Its status was empty. All eleven missing paths were expected, as was either outcome for the user's agents folder.
logs/008-layers.log SHA-256 67f23c7713c4b0233bc140afa890681039b2cdebbc06827d48b878b70f7a1f33

~~~~text
/Users/michaeldaley/builds/m6-c2/tui/.agents
~~~~

logs/009-agents-tree.log SHA-256 10e9f8c3bc1669f661e0d5ada9270d5ad1112c4bbc245b480938d27ab59cc893

~~~~text
fc65afa33e4b8492a1489e8b46549ffec3bfe5c7
~~~~

logs/010-agents-status.log SHA-256 7bb588aa3b2058de8a91b45f416f6d0debf193c78b4d0aa04a7043fa6797ddce

~~~~text
(empty output)
~~~~

logs/011-ancestors.log SHA-256 df8f074e5ab0ee0c3e4672c2491adcd3365407f8aa52bcf6e1a10a533c75fc6e

~~~~text
ls: /.agents: No such file or directory
ls: /.codex: No such file or directory
ls: /.git: No such file or directory
ls: /Users/.agents: No such file or directory
ls: /Users/.codex: No such file or directory
ls: /Users/.git: No such file or directory
ls: /Users/michaeldaley/.git: No such file or directory
ls: /Users/michaeldaley/builds/.agents: No such file or directory
ls: /Users/michaeldaley/builds/.codex: No such file or directory
ls: /Users/michaeldaley/builds/.git: No such file or directory
ls: /Users/michaeldaley/builds/m6-c2/.git: No such file or directory
~~~~

logs/012-user-agents.log SHA-256 8bf482ed2fbf8598435c819544a4d1229171a81819685b2fb02df0cff1698aa1

~~~~text
/Users/michaeldaley/.agents
~~~~

The runtime matched, including the bunx symbolic link. The host is Darwin arm64, macOS 27.2.1 build 26B131, Node.js v26.15.1.

~~~~text
Mon Dec 28 22:20:17 UTC 2026
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Mon Dec 28 22:20:17 UTC 2026
~~~~

### Preconditions 1 and 2

The filing merge and its parents, then its exact delta against the first parent, follow. Both ancestry checks exited zero.

~~~~text
f590d2aebddf7cf73cd65fb79763a9ba144ec5ab 72ec411b535bde34b141dcfb9c4b79c2dadf63ea 158d702088728d41b7bd6274839666e03d7d9522
~~~~


~~~~text
docs/decisions/DEC-20261228-01-m6-correction-2.md
docs/verification/phase-3a-correction-rounds.md
~~~~

The branch tracked origin/build/3b-m6-r1 at the starting head. The fourteen commits follow in order, each with its sole parent. Status and stash were empty. This log was absent. Only entry and precondition logs existed, with pr empty. Both manifests and both exact inventories passed, fourteen and two entries.

~~~~text
4695d61c447ec64e278909dd4ba78fbc5f96649f 998bf121e7b83aeca6ed9c84618ccc632760dc82
ec243635dc7bbb28e57114c97e9abaa650f7277a 4695d61c447ec64e278909dd4ba78fbc5f96649f
5834978e82295eb4cb1359abbaab2b3356ef13ff ec243635dc7bbb28e57114c97e9abaa650f7277a
36010ac6bb46c16fe07f36d31f30945e8c034a88 5834978e82295eb4cb1359abbaab2b3356ef13ff
095abeb95427c3061763b39537314e3935016c03 36010ac6bb46c16fe07f36d31f30945e8c034a88
bb677d16afcd1a54065af43f17c884f17ddbaa0b 095abeb95427c3061763b39537314e3935016c03
1022986a0cd9035b2c7cbcaff5076116770de9cb bb677d16afcd1a54065af43f17c884f17ddbaa0b
fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 1022986a0cd9035b2c7cbcaff5076116770de9cb
769e86d3b66e3b939f7036d8c00a53c755448957 fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9
71576fb428c0d50fb0ca4b024adcc42c7f91331f 769e86d3b66e3b939f7036d8c00a53c755448957
427dc509b48679d90eb2062d1aaaedf2e6336359 71576fb428c0d50fb0ca4b024adcc42c7f91331f
d57b543058e29d98a19bec1715e9f0746c29bf34 427dc509b48679d90eb2062d1aaaedf2e6336359
94ff1145f930a4935bda58277c167b487ca45670 d57b543058e29d98a19bec1715e9f0746c29bf34
cefbef52bdc17b7b10d2292dbf88ae91d7a8922d 94ff1145f930a4935bda58277c167b487ca45670
~~~~

All thirteen texts at origin/main matched the setup copies byte for byte. The setup digest identifies the signed act. The full reads in log 035 cover the pinned texts below and both PR files. Log 037 covers DEC-20261212-01 row 9. Every DEC text showed ISSUED and Michael Daley's signature, including the inline signature of DEC-20261108-04. SHA-256 and reference follow.

~~~~text
49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4 origin/main:docs/decisions/DEC-20261228-01-m6-correction-2.md
5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d origin/main:docs/decisions/DEC-20261227-01-m7-certification.md
f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d origin/main:docs/decisions/DEC-20261216-01-m6-correction-verdict.md
8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a origin/main:docs/decisions/DEC-20261215-01-m6-correction.md
2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7 origin/main:docs/decisions/DEC-20261215-01-addendum-1-model-refused.md
f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c origin/main:docs/decisions/DEC-20261214-01-m6-records.md
b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df origin/main:docs/decisions/DEC-20261213-01-governed-codex-0.177.4.md
d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca origin/main:docs/decisions/DEC-20261213-01-addendum-1-first-configuration.md
ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a origin/main:docs/decisions/DEC-20261213-01-addendum-2-probe-findings.md
a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873 origin/main:docs/decisions/DEC-20261210-01-h3-records-and-m6.md
826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd origin/main:docs/decisions/DEC-20261210-01-addendum-2-governed-configuration.md
6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9 origin/main:docs/decisions/DEC-20261210-01-addendum-5-model-in-the-configuration.md
66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f origin/main:docs/decisions/DEC-20261201-01-addendum-1-reinstall.md
d95b96cb5d3952f9de058908a2dd13f88037206a4ae2014c0ef0bc70768ea3dc HEAD:docs/verification/phase-3b-m6-correction-build-log.md
fd6d9ad9cc014f2bead775929e3d133583113283b41b669099c18e17eba25d1d HEAD:docs/decisions/DEC-20261013-01-task45-execution-authorization.md
2f84abda77be4e15143a09c47e0b75f0a4693b856937f3a8079e39ff34425927 HEAD:docs/decisions/DEC-20261014-02-task45-async-preflight.md
b60676aa47b216c36d9080c884650943cdac93dd12109d2864ebcf0eb6887d8c HEAD:docs/decisions/PLAN-OPEN-2-environment-allowlists.md
314b3fc57e7f6d8ff2ebf281429760a7461729c01d3aa2e0e4465b513795431e HEAD:docs/decisions/DEC-20261013-05-claude-code-2-1-296.md
5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b HEAD:docs/decisions/DEC-20261115-02-phase-3b-m0.md
24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23 HEAD:docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md
c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4 HEAD:docs/decisions/DEC-20261129-01-m3-records-and-m4.md
80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4 HEAD:docs/decisions/DEC-20261201-01-m4-records-and-h3.md
78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97 HEAD:docs/decisions/DEC-20261127-01-m2-records-and-m3.md
3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac HEAD:docs/decisions/DEC-20261125-01-m1-records-and-m2.md
e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e HEAD:docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md
5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666 HEAD:docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md
b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7 HEAD:docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md
d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29 HEAD:docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md
90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17 HEAD:docs/decisions/DEC-20261108-04-addendum-1-corrections.md
319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738 HEAD:docs/decisions/DEC-20261108-01-phase-3b-approval.md
38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef HEAD:docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md
fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e HEAD:docs/decisions/DEC-20261024-01-separation-pin-rule.md
863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9 HEAD:docs/decisions/DEC-20261016-02-task46-correction.md
3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7 HEAD:docs/decisions/DEC-20261112-02-model-record.md
bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49 HEAD:docs/decisions/DEC-20261112-01-h1-records-and-merge.md
829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29 HEAD:docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md
41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5 HEAD:docs/decisions/DEC-20261113-01-h2-records-and-merge.md
e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1 HEAD:docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md
f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e HEAD:docs/decisions/DEC-20261108-03-addendum-3-image-tool.md
e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc HEAD:docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md
e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d HEAD:docs/decisions/DEC-20261108-03-addendum-5-own-work.md
24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9 HEAD:docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md
2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0 HEAD:docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md
d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0 HEAD:docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md
e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df HEAD:docs/decisions/DEC-20261108-03-addendum-11-governed-build.md
10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de HEAD:docs/decisions/DEC-20261108-03-phase-3b-h1.md
04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550 HEAD:docs/decisions/DEC-20261102-02-hardening-builds.md
6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04 HEAD:docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md
bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5 HEAD:docs/decisions/DEC-20261023-01-standing-build-rules.md
249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7 HEAD:docs/decisions/DEC-20261013-03-tests-4-6-ruling.md
011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5 HEAD:docs/decisions/DEC-20261104-02-hardening-f-and-task58.md
6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8 HEAD:docs/decisions/DEC-20261114-01-madv-surface-release.md
7cecc6c1d08a2a199bc12b1677e77641fd6b9757df2f17351602e58bebd19e43 HEAD:docs/decisions/DEC-20261015-05-phase-3a-process.md
e4148fde243d15508513fbf22b58584c519d1d842ca7fefb016d266bf6f08f61 HEAD:docs/decisions/DEC-20261015-03-m20-checkpoint-closure.md
e5299202a83ad37e11fd619231422b41fc43779308531b62ae6a5cf06ee3c6b7 HEAD:docs/decisions/DEC-20261020-01-phase-3a-order-and-records.md
86f1374492a833ce87ebdf81293c59e8805c547d8bc29e1aa682b17a769bcd8b HEAD:docs/decisions/DEC-20261027-01-m22-execution-authorization.md
ec9a92c73db9aeaf5264f64b4446904df62fce147ae7bfafcc829aeab15b8bdd HEAD:docs/decisions/DEC-20261031-01-agents-merge-rule.md
a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc HEAD:docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md
da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc HEAD:docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md
472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0 HEAD:docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md
400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2 HEAD:docs/superpowers/plans/2026-08-12-phase-3a-runtime-foundation.md
0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca HEAD:AGENTS.md
~~~~


~~~~text
0dee2309d95c108fb34256470f8d3796030ae4498e27c70d64b292aa932d2bff  m6/pr-title.txt
c04080466973371a6c94fc3bfde91ada0f15bdb51db874dd5a326ae09434aa16  m6/pr-body.md
~~~~

### Preconditions 3 through 5

All starting hashes matched. No cited text or line number differed. File labels govern the numbered lines below. The preflight excerpt marks both gaps. Blank source lines have their number alone.

~~~~text
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952 packages/supervisor/src/attestation.ts
770e54450c19d3376e78b1986e3ab5f1d70c1018366d33268e4b89555ce9ad18 packages/supervisor/test/attestation.test.ts
ebc3cab913445ed6956b95e2f094b7f919be9cf7a70e76e3218346597e356753 packages/supervisor/test/m6-identity.test.ts
8686ee176ee12bfade2e6a8175aa05b351450e5a15e52dd00c850661e8238a68 packages/supervisor/test/madv-probes.test.ts
7021477b7ba80671ef457892af84a69170f4ba36300e60568372b19c595851f5 packages/supervisor/src/preflight.ts
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f packages/supervisor/src/build.ts
2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01 apps/madbridge/test/pty-focus.test.tsx
6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4 packages/protocol/src/adapter-registry.ts
9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603 packages/protocol/src/lifecycle-events.ts
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830 bun.lock
0cc8e4c31e2e476049ebcedecc6d5ea8075bda4d37f00b1374bc5f65ef0eea30 test/phase3a/harness-separation.test.ts
~~~~


~~~~text
packages/supervisor/src/attestation.ts
1 import type { AdapterRegistrationV1 } from "@madventures/protocol";
2 import { encodeUserInput, parseMadvIdentity, parseMadvAuthReadiness } from "@madventures/adapter-madv-surface";
3
4 // DEC-20261013-01 B3 and DEC-20261014-02 B2. Probe output is local to
5 // this invocation and never leaves the metadata-only result boundary.
6 export const IDENTITY_PROBE_INPUT = '{"type":"user","message":{"role":"user","content":"Report session initialization."}}\n';
7 export const MADV_IDENTITY_PROBE_INPUT = encodeUserInput("Reply with your model identifier and nothing else.");
8
9 export interface ProbeRequest {
10   executablePath: string;
11   arguments: readonly string[];
12   environment: Readonly<Record<string, string>>;
13   stdin: string;
14   signal: AbortSignal;
15   kind: "identity" | "auth";
16   model: string;
17   supportedVersions: readonly string[];
18   registration?: AdapterRegistrationV1;
19 }
20
21 export interface ProbeProcess {
22   readonly stdout: ReadableStream<Uint8Array>;
23   readonly stderr: ReadableStream<Uint8Array>;
24   readonly exited: Promise<number>;
25   readonly signalCode?: string | number | null;
26   kill(signal: "SIGTERM" | "SIGKILL"): void;
27 }
28
29 // Module-level dependency seam for deterministic tests. Not exposed by the
30 // package index, and never supplied by a preflight caller.
31 export interface ProbeRuntime {
32   spawn(request: ProbeRequest): ProbeProcess;
33   now(): number;
34   parseAuth(output: string): boolean;
35 }
36
37 export interface ProbeDiagnostic {
38   readonly result: "pass" | "auth_not_ready" | "identity_mismatch";
39   readonly primitive: "auth status" | "system/init" | "model_response";
40   readonly exitCode: number | null;
41   readonly signal: string | number | null;
42   readonly stdoutBytes: number;
43   readonly stderrBytes: number;
44 }
45 export interface ProbeResult { readonly ok: boolean; readonly diagnostic: ProbeDiagnostic }
46
47 const EXECUTION_MS = 5_000;
48 const CLEANUP_MS = 1_000;
49 const GRACE_MS = 500;
50 const STREAM_LIMIT = 65_536;
51
52 export function parseAuthReadiness(output: string): boolean {
53   try {
54     const v: unknown = JSON.parse(output);
55     if (v === null || typeof v !== "object" || Array.isArray(v)) return false;
56     const p = v as Record<string, unknown>;
57     return p.loggedIn === true && p.authMethod === "claude.ai"
58       && p.apiProvider === "firstParty" && p.subscriptionType === "max";
59   } catch { return false; }
60 }
61
62 function firstInit(output: string): Record<string, unknown> | undefined {
63   for (const line of output.split("\n")) {
64     if (line.trim() === "") continue;
65     try {
66       const event = JSON.parse(line);
67       if (event?.type === "system" && event?.subtype === "init") return event;
68     } catch { /* A non-init line is not identity evidence. */ }
69   }
70   return undefined;
71 }
72
73 export function parseIdentity(output: string, model: string, versions: readonly string[]): boolean {
74   const event = firstInit(output);
75   return event !== undefined && event.model === model
76     && typeof event.claude_code_version === "string"
77     && versions.includes(event.claude_code_version);
78 }
79
80 const runtime: ProbeRuntime = {
81   now: () => performance.now(),
82   parseAuth: parseAuthReadiness,
83   spawn: req => Bun.spawn([req.executablePath, ...req.arguments], {
84     env: req.environment, stdin: new Blob([req.stdin]), stdout: "pipe", stderr: "pipe",
85   }),
86 };
87
88 export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
89   const rt = { ...runtime, ...overrides };
90   const madv = request.registration?.surface === "madv-surface";
91   const executionMs = madv || request.kind === "identity" ? 30_000 : EXECUTION_MS;
92   const started = rt.now();
93   let stdoutBytes = 0, stderrBytes = 0;
94   let exitCode: number | null = null;
95   let signal: string | number | null = null;
96   let output = "";
97   let process: ProbeProcess | undefined;
98   let exitObserved = false;
99   let streamFailure = false;
100   let oversized = false;
101   const timers = new Set<ReturnType<typeof setTimeout>>();
102   const readers: { cancel(): Promise<void> }[] = [];
103   let wake!: (reason: "cancel" | "overflow") => void;
104   const interrupted = new Promise<"cancel" | "overflow">(resolve => { wake = resolve; });
105   const abort = () => wake("cancel");
106   function result(ok: boolean): ProbeResult {
107     return Object.freeze({ ok, diagnostic: Object.freeze({
108       result: ok ? "pass" : request.kind === "identity" ? "identity_mismatch" : "auth_not_ready",
109       primitive: request.kind === "identity" ? madv ? "model_response" : "system/init" : "auth status",
110       exitCode, signal, stdoutBytes, stderrBytes,
111     }) });
112   }
113   function deadline<T>(promise: Promise<T>, end: number): Promise<T | "deadline"> {
114     return new Promise(resolve => {
115       const timer = setTimeout(() => { timers.delete(timer); resolve("deadline"); }, Math.max(0, end - rt.now()));
116       timers.add(timer);
117       promise.then(value => { clearTimeout(timer); timers.delete(timer); resolve(value); }, () => {
118         clearTimeout(timer); timers.delete(timer); streamFailure = true; resolve("deadline");
119       });
120     });
121   }
122   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
123     const reader = stream.getReader(); readers.push(reader);
124     const decoder = new TextDecoder();
125     try {
126       while (true) {
127         const { value, done } = await reader.read();
128         if (done) break;
129         if (name === "stdout") stdoutBytes += value.byteLength; else stderrBytes += value.byteLength;
130         const count = name === "stdout" ? stdoutBytes : stderrBytes;
131         if (count > STREAM_LIMIT) { oversized = true; wake("overflow"); continue; }
132         if (name === "stdout") {
133           output += decoder.decode(value, { stream: true });
134         }
135       }
136       if (name === "stdout") output += decoder.decode();
137     } catch { streamFailure = true; wake("overflow"); }
138     finally { reader.releaseLock(); }
139   }
140   try {
141     if (request.signal.aborted) return result(false);
142     request.signal.addEventListener("abort", abort, { once: true });
143     if (request.signal.aborted) return result(false);
144     try { process = rt.spawn(request); } catch { return result(false); }
145     const observedExit = process.exited.then(code => {
146       exitObserved = true; exitCode = code; signal = process?.signalCode ?? null;
147     });
148     const reaped = Promise.all([observedExit, consume(process.stdout, "stdout"), consume(process.stderr, "stderr")]).then(() => "reaped" as const);
149     const reason = await deadline(Promise.race([reaped, interrupted]), started + executionMs);
150     const clean = reason === "reaped" && rt.now() - started <= executionMs;
151     if (reason !== "reaped") {
152       const cleanupStart = rt.now();
153       const end = Math.min(cleanupStart + CLEANUP_MS, started + executionMs + CLEANUP_MS);
154       if (!exitObserved) { try { process.kill("SIGTERM"); } catch { streamFailure = true; } }
155       const completion = await deadline(reaped, Math.min(cleanupStart + GRACE_MS, end));
156       if (completion !== "reaped") {
157         if (!exitObserved) { try { process.kill("SIGKILL"); } catch { streamFailure = true; } }
158         await deadline(reaped, end);
159       }
160     }
161     if (!clean || request.signal.aborted || streamFailure || oversized || !exitObserved || exitCode !== 0 || signal !== null) return result(false);
162     // No output parser is reached before the subprocess's exit promise and
163     // both stream drains have settled inside the relevant monotonic budget.
164     const accepted = madv
165       ? request.kind === "identity"
166         ? parseMadvIdentity(output, request.model, request.supportedVersions).ok
167         : parseMadvAuthReadiness(output).ok
168       : request.kind === "identity"
169         ? parseIdentity(output, request.model, request.supportedVersions)
170         : rt.parseAuth(output);
171     return result(accepted);
172   } catch { return result(false); }
173   finally {
174     request.signal.removeEventListener("abort", abort);
175     for (const timer of timers) clearTimeout(timer);
176     for (const reader of readers) { try { await reader.cancel(); } catch { /* released reader */ } }
177   }
178 }
packages/supervisor/test/attestation.test.ts
1 import { afterEach, expect, test } from "bun:test";
2 import { existsSync, mkdtempSync, rmSync, writeFileSync } from "node:fs";
3 import { tmpdir } from "node:os";
4 import { dirname, join } from "node:path";
5 import { IDENTITY_PROBE_INPUT, runBoundedProbe as executeProbe, type ProbeRequest, type ProbeRuntime, type ProbeResult, parseIdentity, parseAuthReadiness } from "../src/attestation";
6
7 const roots:string[]=[];
8 const children: Bun.Subprocess[]=[];
9 const readiness: Promise<void>[]=[];
10 afterEach(async()=>{try{await Promise.all(readiness.splice(0));}finally{for(const p of children.splice(0)){try{p.kill("SIGKILL");}catch{}await p.exited;}for(const root of roots.splice(0))rmSync(root,{recursive:true,force:true});}});
11 function afterHandlerReady(req: ProbeRequest, abort: () => void): void {
12   const pending = (async () => {
13     const marker = join(dirname(req.executablePath), "handler-ready");
14     const deadline = performance.now() + 1000;
15     try {
16       while (!existsSync(marker) && performance.now() < deadline) await Bun.sleep(1);
17       expect(existsSync(marker)).toBe(true);
18     } finally { abort(); }
19   })();
20   void pending.catch(() => {}); // afterEach reports readiness failures after cleanup.
21   readiness.push(pending);
22 }
23 async function runBoundedProbe(req: ProbeRequest, rt: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
24   const r=await executeProbe(req,{spawn:wrappedSpawn([]),...rt});
25   expect(Object.keys(r).sort()).toEqual(["diagnostic","ok"]);
26   expect(Object.keys(r.diagnostic).sort()).toEqual(["exitCode","primitive","result","signal","stderrBytes","stdoutBytes"]);
27   expect(JSON.stringify(r)).not.toContain("RAW-PRIVATE-CANARY");
28   return r;
29 }
30 const auth={loggedIn:true,authMethod:"claude.ai",apiProvider:"firstParty",subscriptionType:"max",email:"RAW-PRIVATE-CANARY",orgId:"RAW-PRIVATE-CANARY",orgName:"RAW-PRIVATE-CANARY"};
31 function request(source:string,kind:"identity"|"auth"="auth"):ProbeRequest {
32   const root=mkdtempSync(join(tmpdir(),"task45-probe-"));roots.push(root);
33   const executablePath=join(root,"fixture");writeFileSync(executablePath,`#!${process.execPath}\n${kind==="identity"?'process.on("SIGTERM",()=>process.exit(0));':""}${source}\n`,{mode:0o700});
34   return {executablePath,arguments:[],environment:Object.freeze({}),signal:new AbortController().signal,stdin:kind==="identity"?IDENTITY_PROBE_INPUT:"",kind,model:"exact",supportedVersions:["2.1.296"]};
35 }
36 const passSource=`console.log(${JSON.stringify(JSON.stringify(auth))});`;
37 const idle="process.on('SIGTERM',()=>{}); require('node:fs').writeFileSync(new URL('./handler-ready',import.meta.url),'ready'); console.log('READY'); setInterval(()=>{},100);";
38 function wrappedSpawn(record:string[],delay=0):ProbeRuntime["spawn"] {
39   return req=>{const p=Bun.spawn([req.executablePath,...req.arguments],{env:req.environment,stdin:new Blob([req.stdin]),stdout:"pipe",stderr:"pipe"});children.push(p);return {stdout:p.stdout,stderr:p.stderr,exited:p.exited.then(async code=>{if(delay)await Bun.sleep(delay);return code;}),kill:signal=>{record.push(signal);p.kill(signal as any);}};};
40 }
41 test("identity accepts an exact model and supported CLI version",async()=>{
42   const req=request("console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.296'}));","identity");
43   const r=await runBoundedProbe(req);expect(r.ok).toBe(true);
44 });
45 test("identity rejects a model mismatch",async()=>{expect((await runBoundedProbe(request("console.log(JSON.stringify({type:'system',subtype:'init',model:'exact-alias',claude_code_version:'2.1.296'}));","identity"))).ok).toBe(false);});
46 test("identity rejects a missing system/init event",async()=>{expect((await runBoundedProbe(request("console.log(JSON.stringify({type:'result',model:'exact'}));","identity"))).ok).toBe(false);});
47 test("identity rejects an unsupported CLI version",async()=>{expect((await runBoundedProbe(request("console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.233'}));","identity"))).ok).toBe(false);});
48 test("identity uses only the first system/init event and fixed stdin",async()=>{
49   expect(parseIdentity('{"type":"system","subtype":"init","model":"wrong","claude_code_version":"2.1.296"}\n{"type":"system","subtype":"init","model":"exact","claude_code_version":"2.1.296"}',"exact",["2.1.296"])).toBe(false);
50   const req=request(`const input=await Bun.stdin.text();if(input!==${JSON.stringify(IDENTITY_PROBE_INPUT)})process.exit(1);console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.296'}));`,"identity");expect((await runBoundedProbe(req)).ok).toBe(true);
51 });
52 test("identity waits for a continuing session to exit without signals",async()=>{
53   const signals:string[]=[];
54   const req=request("process.on('SIGTERM',()=>process.exit(0));console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.296'}));setTimeout(()=>process.exit(0),100);","identity");
55   expect((await runBoundedProbe(req,{spawn:wrappedSpawn(signals)})).ok).toBe(true);expect(signals).toEqual([]);
56 });
57 test("successful bounded execution",async()=>{expect((await runBoundedProbe(request(passSource))).ok).toBe(true);});
58 test("spawn failure is bounded and fail closed",async()=>{const req=request(passSource);rmSync(req.executablePath);expect((await runBoundedProbe(req)).ok).toBe(false);});
59 test("pre-spawn cancellation starts no child",async()=>{const req=request(passSource);const c=new AbortController();c.abort();req.signal=c.signal;let spawned=0;expect((await runBoundedProbe(req,{spawn:r=>{spawned++;return wrappedSpawn([])(r);}})).ok).toBe(false);expect(spawned).toBe(0);});
60 test("post-spawn cancellation reaps within the cleanup budget",async()=>{
61   const req=request(idle);const c=new AbortController();req.signal=c.signal;const signals:string[]=[];let ended=false;
62   const spawn:ProbeRuntime["spawn"]=r=>{const p=wrappedSpawn(signals)(r);afterHandlerReady(r,()=>c.abort());return {...p,exited:p.exited.then(code=>{ended=true;return code;})};};
63   expect((await runBoundedProbe(req,{spawn})).ok).toBe(false);expect(signals).toEqual(["SIGTERM","SIGKILL"]);expect(ended).toBe(true);
64 });
65 test("signal termination fails closed",async()=>{expect((await runBoundedProbe(request("process.kill(process.pid,'SIGTERM');"))).ok).toBe(false);});
66 test("stdout overflow fails closed",async()=>{expect((await runBoundedProbe(request("process.stdout.write('x'.repeat(65537));"))).ok).toBe(false);});
67 test("stderr overflow fails closed",async()=>{expect((await runBoundedProbe(request(passSource+"process.stderr.write('x'.repeat(65537));"))).ok).toBe(false);});
68 test("exactly 65,536 bytes on either stream is permitted",async()=>{
69   const output=JSON.stringify(auth);const source=`process.stdout.write(${JSON.stringify(output)}+' '.repeat(65536-${output.length}));process.stderr.write('x'.repeat(65536));`;
70   const r=await runBoundedProbe(request(source));expect(r.ok).toBe(true);expect(r.diagnostic.stdoutBytes).toBe(65536);expect(r.diagnostic.stderrBytes).toBe(65536);
71 });
72 test("execution deadline includes normal reaping",async()=>{
73   const req=request(passSource);let offset=0;
74   const spawn:ProbeRuntime["spawn"]=r=>{const p=wrappedSpawn([])(r);return {...p,exited:p.exited.then(code=>{offset=5001;return code;})};};
75   expect((await runBoundedProbe(req,{spawn,now:()=>performance.now()+offset})).ok).toBe(false);
76 });
77 test("timeout uses a monotonic clock and forced SIGKILL",async()=>{
78   const req=request(idle);const signals:string[]=[];const old=Date.now;Date.now=()=>{throw new Error("wall clock forbidden");};
79   try{const start=performance.now();expect((await runBoundedProbe(req,{spawn:wrappedSpawn(signals)})).ok).toBe(false);expect(performance.now()-start).toBeLessThan(6100);expect(signals).toEqual(["SIGTERM","SIGKILL"]);}finally{Date.now=old;}
80 },10000);
81 test("forced cleanup accounts for grace escalation and reaping",async()=>{
82   const req=request(idle);const c=new AbortController();req.signal=c.signal;const times:number[]=[];const signals:string[]=[];
83   const spawn:ProbeRuntime["spawn"]=r=>{const p=wrappedSpawn(signals)(r);afterHandlerReady(r,()=>c.abort());return {...p,kill:s=>{times.push(performance.now());p.kill(s);}};};
84   const start=performance.now();expect((await runBoundedProbe(req,{spawn})).ok).toBe(false);expect(signals).toEqual(["SIGTERM","SIGKILL"]);expect(times[1]!-times[0]!).toBeLessThan(550);expect(times[1]!-times[0]!).toBeGreaterThan(450);expect(performance.now()-start).toBeLessThan(1200);
85 });
86 test("cleanup budget exhaustion fails closed",async()=>{
87   const req=request(idle);const c=new AbortController();req.signal=c.signal;const signals:string[]=[];
88   let readyAtAbort=false,start=0;const abort=c.abort.bind(c);c.abort=()=>{readyAtAbort=existsSync(join(dirname(req.executablePath),"handler-ready"));start=performance.now();abort();};
89   const spawn:ProbeRuntime["spawn"]=r=>{const p=wrappedSpawn(signals,700)(r);afterHandlerReady(r,()=>c.abort());return p;};
90   expect((await runBoundedProbe(req,{spawn})).ok).toBe(false);expect(performance.now()-start).toBeLessThan(1150);expect(signals).toEqual(["SIGTERM","SIGKILL"]);
91   expect(readyAtAbort).toBe(true);
92 });
93 test("auth parsing occurs only after clean exit and reaping",async()=>{
94   let reaped=false,parsed=false;const req=request(passSource);
95   const spawn:ProbeRuntime["spawn"]=r=>{const p=wrappedSpawn([])(r);return {...p,exited:p.exited.then(async code=>{await Bun.sleep(30);reaped=true;return code;})};};
96   expect((await runBoundedProbe(req,{spawn,parseAuth:text=>{expect(reaped).toBe(true);parsed=true;return parseAuthReadiness(text);}})).ok).toBe(true);expect(parsed).toBe(true);
97   parsed=false;expect((await runBoundedProbe(request(passSource+"process.exit(1);"),{parseAuth:text=>{parsed=true;return parseAuthReadiness(text);}})).ok).toBe(false);expect(parsed).toBe(false);
98 });
99 test("malformed JSON and every incorrect auth predicate fail closed",async()=>{
100   const cases:unknown[]=["malformed",null,[],{},...Object.keys(auth).filter(k=>!['email','orgId','orgName'].includes(k)).flatMap(key=>{const missing={...auth} as Record<string,unknown>;delete missing[key];return [missing,{...auth,[key]:false},{...auth,[key]:"wrong"}];})];
101   for(const value of cases){const text=typeof value==="string"?value:JSON.stringify(value);expect((await runBoundedProbe(request(`console.log(${JSON.stringify(text)});`))).ok).toBe(false);}
102 },10000);
103 test("diagnostics contain only metadata on success and every failure",async()=>{
104   const cases=[passSource,"console.log('RAW-PRIVATE-CANARY');",passSource+"process.exit(1);","process.stderr.write('RAW-PRIVATE-CANARY');process.kill(process.pid,'SIGTERM');","process.stdout.write('RAW-PRIVATE-CANARY'.repeat(5000));","process.stderr.write('RAW-PRIVATE-CANARY'.repeat(5000));"];
105   for(const source of cases){const r=await runBoundedProbe(request(source));expect(Object.keys(r).sort()).toEqual(["diagnostic","ok"]);expect(Object.keys(r.diagnostic).sort()).toEqual(["exitCode","primitive","result","signal","stderrBytes","stdoutBytes"]);expect(JSON.stringify(r)).not.toContain("RAW-PRIVATE-CANARY");}
106   for(const mode of ["spawn","cancel","timeout","cleanup"]){const req=request(idle);const c=new AbortController();req.signal=c.signal;if(mode==="spawn")rmSync(req.executablePath);if(mode==="cancel")c.abort();let offset=0;const spawn:ProbeRuntime["spawn"]=r=>{const p=wrappedSpawn([],mode==="cleanup"?700:0)(r);afterHandlerReady(r,()=>{offset=5001;c.abort();});return p;};const r=await runBoundedProbe(req,{spawn,now:()=>performance.now()+offset});expect(Object.keys(r.diagnostic).sort()).toEqual(["exitCode","primitive","result","signal","stderrBytes","stdoutBytes"]);expect(JSON.stringify(r)).not.toContain("RAW-PRIVATE-CANARY");}
107 },10000);
packages/supervisor/test/madv-probes.test.ts
1 import { expect, test } from "bun:test";
2 import { ADAPTER_REGISTRY, parseSurfaceId, type AdapterRegistrationV1 } from "@madventures/protocol";
3 import { encodeUserInput } from "@madventures/adapter-madv-surface";
4 import { IDENTITY_PROBE_INPUT, runBoundedProbe, type ProbeRequest, type ProbeRuntime, type ProbeProcess } from "../src/attestation";
5
6 const model = "MiniMax-M3.1-Flash";
7 const auth = { loggedIn: true, authMethod: "plan_key", profile: "minimax", provider: "minimax", endpointHost: "api.minimax.io", verified: true, verifyMethod: "read_only_endpoint" };
8 const stamp = { session_id: "wire", ts: "2026-11-15T00:00:00.000Z" };
9 const init = { ...stamp, type: "system", subtype: "init", surface: "madv-surface", surface_version: "0.1.2", binary_sha256: "a".repeat(64), role: "reviewer", tools: [], profile: "minimax", provider: "minimax", endpoint_host: "api.minimax.io", requested_model: model };
10 const response = { ...stamp, type: "model_response", response_model: model, response_id: "synthetic-response", response_independence_domain: "minimax", tls_verified_host: "api.minimax.io", profile: "minimax", provider: "minimax", endpoint_host: "api.minimax.io" };
11 const wire = (...values: unknown[]) => values.map(value => JSON.stringify(value)).join("\n") + "\n";
12 function request(kind: "identity" | "auth" = "identity", surface = "madv-surface"): ProbeRequest {
13   const registration = ADAPTER_REGISTRY.get(parseSurfaceId(surface))!;
14   return { executablePath: "/controlled-not-run", arguments: kind === "identity" ? [...registration.identity_probe.argv, "--model", model] : registration.auth_readiness_probe!.argv,
15     environment: Object.freeze({}), stdin: kind === "auth" ? "" : surface === "madv-surface" ? encodeUserInput("Reply with your model identifier and nothing else.") : IDENTITY_PROBE_INPUT,
16     signal: new AbortController().signal, kind, model, supportedVersions: registration.supported_versions, registration };
17 }
18 function stream(text: string): ReadableStream<Uint8Array> {
19   return new ReadableStream({ start(controller) { if (text) controller.enqueue(new TextEncoder().encode(text)); controller.close(); } });
20 }
21 function complete(output: string, options: { elapsed?: number; exit?: number; signal?: string | null; stderr?: string } = {}): Partial<ProbeRuntime> {
22   let clock = 0;
23   return { now: () => clock, spawn: () => {
24     clock = options.elapsed ?? 0;
25     return { stdout: stream(output), stderr: stream(options.stderr ?? ""), exited: Promise.resolve(options.exit ?? 0), signalCode: options.signal ?? null, kill() {} };
26   } };
27 }
28 test("dispatch keeps Claude probes and input unchanged", async () => {
29   const req = request("identity", "claude-code");
30   expect(req.stdin).toBe(IDENTITY_PROBE_INPUT);
31   const good = wire({ type: "system", subtype: "init", model, claude_code_version: "2.1.325" });
32   const result = await runBoundedProbe(req, complete(good));
33   expect(result.ok).toBe(true); expect(result.diagnostic.primitive).toBe("system/init");
34   expect((await runBoundedProbe(request("auth", "claude-code"), complete(JSON.stringify(auth)))).ok).toBe(false);
35   expect((await runBoundedProbe(request("auth", "claude-code"), complete(JSON.stringify({ loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" })))).ok).toBe(true);
36 });
37 test("madv-surface identity continues beyond init to natural exit", async () => {
38   const killed: string[] = [];
39   const spawn: ProbeRuntime["spawn"] = () => {
40     let output!: ReadableStreamDefaultController<Uint8Array>;
41     let errors!: ReadableStreamDefaultController<Uint8Array>;
42     let resolve!: (exit: number) => void;
43     const exited = new Promise<number>(r => { resolve = r; });
44     const stdout = new ReadableStream<Uint8Array>({ start(c) { output = c; c.enqueue(new TextEncoder().encode(wire(init))); } });
45     const stderr = new ReadableStream<Uint8Array>({ start(c) { errors = c; } });
46     const timer = setTimeout(() => { output.enqueue(new TextEncoder().encode(wire(response))); output.close(); errors.close(); resolve(0); }, 10);
47     return { stdout, stderr, exited, kill(signal) { killed.push(signal); clearTimeout(timer); output.close(); errors.close(); resolve(0); } };
48   };
49   const result = await runBoundedProbe(request(), { spawn });
50   expect(result.ok).toBe(true); expect(killed).toEqual([]);
51   expect(result.diagnostic.primitive).toBe("model_response");
52 });
53 test("registration chooses 30 seconds beside Claude's 5 seconds", async () => {
54   const madv = wire(init, response);
55   // Claude identity and both madv probes get 30 seconds. Claude auth keeps 5.
56   const claude = JSON.stringify({ loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" });
57   expect((await runBoundedProbe(request(), complete(madv, { elapsed: 6_000 }))).ok).toBe(true);
58   expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 4_999 }))).ok).toBe(true);
59   expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 6_000 }))).ok).toBe(false);
60   expect((await runBoundedProbe(request(), complete(madv, { elapsed: 29_999 }))).ok).toBe(true);
61   expect((await runBoundedProbe(request(), complete(madv, { elapsed: 30_001 }))).ok).toBe(false);
62   expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { elapsed: 29_999 }))).ok).toBe(true);
63   expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { elapsed: 30_001 }))).ok).toBe(false);
64 });
65 test("madv-surface identity failures map to identity_mismatch", async () => {
66   const outputs = [wire(init), "not-json", wire(response), wire(init, response, init)];
67   for (const field of ["surface", "surface_version", "profile", "provider", "endpoint_host", "requested_model"]) outputs.push(wire({ ...init, [field]: "wrong" }, response));
68   for (const field of ["response_model", "response_independence_domain", "tls_verified_host"]) outputs.push(wire(init, { ...response, [field]: field === "response_model" ? "MiniMax-other" : "wrong" }));
69   for (const subtype of ["auth_failed", "endpoint_refused", "provider_error", "identity_unavailable", "model_refused", "domain_unresolved", "identity_mismatch"]) outputs.push(wire(init, response, { ...stamp, type: "system", subtype, exit_code: 1 }));
70   for (const output of outputs) {
71     const result = await runBoundedProbe(request(), complete(output));
72     expect(result.ok).toBe(false); expect(result.diagnostic.result).toBe("identity_mismatch");
73     expect(Object.keys(result.diagnostic).sort()).toEqual(["exitCode", "primitive", "result", "signal", "stderrBytes", "stdoutBytes"]);
74   }
75   for (const exit of [1, 3, 4, 5, 6, 7]) expect((await runBoundedProbe(request(), complete(wire(init, response), { exit }))).ok).toBe(false);
76   expect((await runBoundedProbe(request(), complete(wire(init, response), { signal: "SIGTERM" }))).ok).toBe(false);
77 });
78 test("madv-surface auth failures map to auth_not_ready", async () => {
79   const outputs = ["", "null", "[]", "{}", "bad-json"];
80   for (const field of Object.keys(auth)) outputs.push(JSON.stringify({ ...auth, [field]: "wrong" }));
81   for (const output of outputs) {
82     const result = await runBoundedProbe(request("auth"), { ...complete(output), parseAuth: () => true });
83     expect(result.ok).toBe(false); expect(result.diagnostic.result).toBe("auth_not_ready");
84   }
85   expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { exit: 1 }))).ok).toBe(false);
86   expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { signal: "SIGTERM" }))).ok).toBe(false);
87 });
88 test("madv-surface keeps both raw stream limits and metadata-only diagnostics", async () => {
89   const valid = wire(init, response);
90   for (const limit of [65_536, 65_537]) {
91     const stdout = valid + " ".repeat(limit - new TextEncoder().encode(valid).byteLength);
92     const result = await runBoundedProbe(request(), complete(stdout));
93     expect(result.ok).toBe(limit === 65_536); expect(result.diagnostic.stdoutBytes).toBe(limit);
94     const errorResult = await runBoundedProbe(request(), complete(valid, { stderr: "S".repeat(limit) }));
95     expect(errorResult.ok).toBe(limit === 65_536); expect(errorResult.diagnostic.stderrBytes).toBe(limit);
96     expect(JSON.stringify(errorResult)).not.toContain("SSSS");
97   }
98 });
99 test("madv-surface pre-spawn cancellation and spawn failure fail closed", async () => {
100   const req = request(); const controller = new AbortController(); controller.abort(); req.signal = controller.signal;
101   let spawned = false;
102   expect((await runBoundedProbe(req, { spawn() { spawned = true; throw new Error("not reached"); } })).ok).toBe(false);
103   expect(spawned).toBe(false);
104   expect((await runBoundedProbe(request(), { spawn() { throw new Error("synthetic spawn failure"); } })).ok).toBe(false);
105 });
106 test("madv-surface cancellation retains bounded cleanup and reaping", async () => {
107   const req = request(), controller = new AbortController(); req.signal = controller.signal;
108   const signals: string[] = [];
109   const spawn: ProbeRuntime["spawn"] = () => {
110     let out!: ReadableStreamDefaultController<Uint8Array>, err!: ReadableStreamDefaultController<Uint8Array>;
111     let resolve!: (code: number) => void;
112     const stdout = new ReadableStream<Uint8Array>({ start(c) { out = c; } });
113     const stderr = new ReadableStream<Uint8Array>({ start(c) { err = c; } });
114     const exited = new Promise<number>(r => { resolve = r; });
115     queueMicrotask(() => controller.abort());
116     return { stdout, stderr, exited, kill(signal) { signals.push(signal); if (signal === "SIGKILL") { out.close(); err.close(); resolve(0); } } } satisfies ProbeProcess;
117   };
118   const result = await runBoundedProbe(req, { spawn });
119   expect(result.ok).toBe(false); expect(result.diagnostic.result).toBe("identity_mismatch");
120   expect(signals).toEqual(["SIGTERM", "SIGKILL"]);
121 });
packages/supervisor/src/preflight.ts
194     if (registration.identity_probe.parse !== "json" || registration.auth_readiness_probe === null) return fail("pair_ineligible");
(lines omitted)
204       if (!(await d.probe({ ...request, arguments: [...registration.identity_probe.argv, "--model", execution.model], stdin: registration.surface === "madv-surface" ? MADV_IDENTITY_PROBE_INPUT : IDENTITY_PROBE_INPUT, kind: "identity" })).ok) return fail("identity_mismatch");
(lines omitted)
207       if (!(await d.probe({ ...request, arguments: registration.auth_readiness_probe.argv, stdin: "", kind: "auth" })).ok) return fail("auth_not_ready");
test/phase3a/harness-separation.test.ts
19 // Exact-byte exceptions approved in the Task 48 supplement (SHA-256 1a89df93b328362159825b3c3c8e1d578924763dc94c5e0d5791991096ed136d).
20 // Drift requires review; these are expression exceptions, never file exclusions.
21 const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> = {
22   [ROUTER_IMPORTER]: { sha256: "2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01" },
23   "packages/protocol/src/adapter-registry.ts": {
24     sha256: "6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4", call: "source[Symbol.iterator]()",
25   },
26   "packages/protocol/src/lifecycle-events.ts": {
27     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
28   },
29   "packages/supervisor/src/build.ts": {
30     sha256: "210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f", call: "host.handle.facts()[Symbol.asyncIterator]()",
31   },
32 };
~~~~

The grep below includes every reference, including the declaration and strict comparison of STREAM_LIMIT at attestation.ts 50 and 131. The local executeProbe alias is called at attestation.test.ts 24. Preflight dispatches through d.probe at 204 and 207. Log 042 checks output sizes and log 058 checks aliases and later-event cases.

- packages/supervisor/test/attestation.test.ts 66 concerns Claude auth stdout at 65,537. Invalid JSON means this is no limit proof. Line 67 proves rejection of auth stderr at 65,537. Lines 68–71 prove both streams pass at 65,536. Lines 103–106 check metadata including oversized canaries without asserting a boundary.
- packages/supervisor/test/madv-probes.test.ts 88–98 checks madv identity stdout and stderr separately at 65,536 and 65,537, assertions 93 and 95.
- packages/supervisor/test/m6-identity.test.ts 55 checks the length of all three Claude identity stdout events. Line 139 checks output beyond init on abnormal exit. Neither imposes a cap. No starting test rejects Claude identity stdout in the new range on account of size.

~~~~text
HEAD:packages/supervisor/src/attestation.ts:50:const STREAM_LIMIT = 65_536;
HEAD:packages/supervisor/src/attestation.ts:88:export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
HEAD:packages/supervisor/src/attestation.ts:131:        if (count > STREAM_LIMIT) { oversized = true; wake("overflow"); continue; }
HEAD:packages/supervisor/src/preflight.ts:13:import { IDENTITY_PROBE_INPUT, MADV_IDENTITY_PROBE_INPUT, runBoundedProbe } from "./attestation";
HEAD:packages/supervisor/src/preflight.ts:55:  probe: typeof runBoundedProbe;
HEAD:packages/supervisor/src/preflight.ts:60:  buildEnvironment: buildAllowlistedEnvironment, probe: runBoundedProbe, freshRecord: latestFreshRecord,
HEAD:packages/supervisor/test/attestation.test.ts:5:import { IDENTITY_PROBE_INPUT, runBoundedProbe as executeProbe, type ProbeRequest, type ProbeRuntime, type ProbeResult, parseIdentity, parseAuthReadiness } from "../src/attestation";
HEAD:packages/supervisor/test/attestation.test.ts:23:async function runBoundedProbe(req: ProbeRequest, rt: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
HEAD:packages/supervisor/test/attestation.test.ts:43:  const r=await runBoundedProbe(req);expect(r.ok).toBe(true);
HEAD:packages/supervisor/test/attestation.test.ts:45:test("identity rejects a model mismatch",async()=>{expect((await runBoundedProbe(request("console.log(JSON.stringify({type:'system',subtype:'init',model:'exact-alias',claude_code_version:'2.1.296'}));","identity"))).ok).toBe(false);});
HEAD:packages/supervisor/test/attestation.test.ts:46:test("identity rejects a missing system/init event",async()=>{expect((await runBoundedProbe(request("console.log(JSON.stringify({type:'result',model:'exact'}));","identity"))).ok).toBe(false);});
HEAD:packages/supervisor/test/attestation.test.ts:47:test("identity rejects an unsupported CLI version",async()=>{expect((await runBoundedProbe(request("console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.233'}));","identity"))).ok).toBe(false);});
HEAD:packages/supervisor/test/attestation.test.ts:50:  const req=request(`const input=await Bun.stdin.text();if(input!==${JSON.stringify(IDENTITY_PROBE_INPUT)})process.exit(1);console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.296'}));`,"identity");expect((await runBoundedProbe(req)).ok).toBe(true);
HEAD:packages/supervisor/test/attestation.test.ts:55:  expect((await runBoundedProbe(req,{spawn:wrappedSpawn(signals)})).ok).toBe(true);expect(signals).toEqual([]);
HEAD:packages/supervisor/test/attestation.test.ts:57:test("successful bounded execution",async()=>{expect((await runBoundedProbe(request(passSource))).ok).toBe(true);});
HEAD:packages/supervisor/test/attestation.test.ts:58:test("spawn failure is bounded and fail closed",async()=>{const req=request(passSource);rmSync(req.executablePath);expect((await runBoundedProbe(req)).ok).toBe(false);});
HEAD:packages/supervisor/test/attestation.test.ts:59:test("pre-spawn cancellation starts no child",async()=>{const req=request(passSource);const c=new AbortController();c.abort();req.signal=c.signal;let spawned=0;expect((await runBoundedProbe(req,{spawn:r=>{spawned++;return wrappedSpawn([])(r);}})).ok).toBe(false);expect(spawned).toBe(0);});
HEAD:packages/supervisor/test/attestation.test.ts:63:  expect((await runBoundedProbe(req,{spawn})).ok).toBe(false);expect(signals).toEqual(["SIGTERM","SIGKILL"]);expect(ended).toBe(true);
HEAD:packages/supervisor/test/attestation.test.ts:65:test("signal termination fails closed",async()=>{expect((await runBoundedProbe(request("process.kill(process.pid,'SIGTERM');"))).ok).toBe(false);});
HEAD:packages/supervisor/test/attestation.test.ts:66:test("stdout overflow fails closed",async()=>{expect((await runBoundedProbe(request("process.stdout.write('x'.repeat(65537));"))).ok).toBe(false);});
HEAD:packages/supervisor/test/attestation.test.ts:67:test("stderr overflow fails closed",async()=>{expect((await runBoundedProbe(request(passSource+"process.stderr.write('x'.repeat(65537));"))).ok).toBe(false);});
HEAD:packages/supervisor/test/attestation.test.ts:70:  const r=await runBoundedProbe(request(source));expect(r.ok).toBe(true);expect(r.diagnostic.stdoutBytes).toBe(65536);expect(r.diagnostic.stderrBytes).toBe(65536);
HEAD:packages/supervisor/test/attestation.test.ts:75:  expect((await runBoundedProbe(req,{spawn,now:()=>performance.now()+offset})).ok).toBe(false);
HEAD:packages/supervisor/test/attestation.test.ts:79:  try{const start=performance.now();expect((await runBoundedProbe(req,{spawn:wrappedSpawn(signals)})).ok).toBe(false);expect(performance.now()-start).toBeLessThan(6100);expect(signals).toEqual(["SIGTERM","SIGKILL"]);}finally{Date.now=old;}
HEAD:packages/supervisor/test/attestation.test.ts:84:  const start=performance.now();expect((await runBoundedProbe(req,{spawn})).ok).toBe(false);expect(signals).toEqual(["SIGTERM","SIGKILL"]);expect(times[1]!-times[0]!).toBeLessThan(550);expect(times[1]!-times[0]!).toBeGreaterThan(450);expect(performance.now()-start).toBeLessThan(1200);
HEAD:packages/supervisor/test/attestation.test.ts:90:  expect((await runBoundedProbe(req,{spawn})).ok).toBe(false);expect(performance.now()-start).toBeLessThan(1150);expect(signals).toEqual(["SIGTERM","SIGKILL"]);
HEAD:packages/supervisor/test/attestation.test.ts:96:  expect((await runBoundedProbe(req,{spawn,parseAuth:text=>{expect(reaped).toBe(true);parsed=true;return parseAuthReadiness(text);}})).ok).toBe(true);expect(parsed).toBe(true);
HEAD:packages/supervisor/test/attestation.test.ts:97:  parsed=false;expect((await runBoundedProbe(request(passSource+"process.exit(1);"),{parseAuth:text=>{parsed=true;return parseAuthReadiness(text);}})).ok).toBe(false);expect(parsed).toBe(false);
HEAD:packages/supervisor/test/attestation.test.ts:101:  for(const value of cases){const text=typeof value==="string"?value:JSON.stringify(value);expect((await runBoundedProbe(request(`console.log(${JSON.stringify(text)});`))).ok).toBe(false);}
HEAD:packages/supervisor/test/attestation.test.ts:105:  for(const source of cases){const r=await runBoundedProbe(request(source));expect(Object.keys(r).sort()).toEqual(["diagnostic","ok"]);expect(Object.keys(r.diagnostic).sort()).toEqual(["exitCode","primitive","result","signal","stderrBytes","stdoutBytes"]);expect(JSON.stringify(r)).not.toContain("RAW-PRIVATE-CANARY");}
HEAD:packages/supervisor/test/attestation.test.ts:106:  for(const mode of ["spawn","cancel","timeout","cleanup"]){const req=request(idle);const c=new AbortController();req.signal=c.signal;if(mode==="spawn")rmSync(req.executablePath);if(mode==="cancel")c.abort();let offset=0;const spawn:ProbeRuntime["spawn"]=r=>{const p=wrappedSpawn([],mode==="cleanup"?700:0)(r);afterHandlerReady(r,()=>{offset=5001;c.abort();});return p;};const r=await runBoundedProbe(req,{spawn,now:()=>performance.now()+offset});expect(Object.keys(r.diagnostic).sort()).toEqual(["exitCode","primitive","result","signal","stderrBytes","stdoutBytes"]);expect(JSON.stringify(r)).not.toContain("RAW-PRIVATE-CANARY");}
HEAD:packages/supervisor/test/m6-identity.test.ts:5:import { IDENTITY_PROBE_INPUT, runBoundedProbe, type ProbeRequest } from "../src/attestation";
HEAD:packages/supervisor/test/m6-identity.test.ts:31:    const result = await runBoundedProbe({ ...request(), executablePath, environment: fixture.env }, {
HEAD:packages/supervisor/test/m6-identity.test.ts:62:    const result = await runBoundedProbe(request(kind), {
HEAD:packages/supervisor/test/m6-identity.test.ts:93:      const probe = runBoundedProbe(request(), {
HEAD:packages/supervisor/test/madv-intervals.test.ts:3:import { runBoundedProbe } from "../src/attestation";
HEAD:packages/supervisor/test/madv-intervals.test.ts:18:      const probe = runBoundedProbe({
HEAD:packages/supervisor/test/madv-probes.test.ts:4:import { IDENTITY_PROBE_INPUT, runBoundedProbe, type ProbeRequest, type ProbeRuntime, type ProbeProcess } from "../src/attestation";
HEAD:packages/supervisor/test/madv-probes.test.ts:32:  const result = await runBoundedProbe(req, complete(good));
HEAD:packages/supervisor/test/madv-probes.test.ts:34:  expect((await runBoundedProbe(request("auth", "claude-code"), complete(JSON.stringify(auth)))).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:35:  expect((await runBoundedProbe(request("auth", "claude-code"), complete(JSON.stringify({ loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" })))).ok).toBe(true);
HEAD:packages/supervisor/test/madv-probes.test.ts:49:  const result = await runBoundedProbe(request(), { spawn });
HEAD:packages/supervisor/test/madv-probes.test.ts:57:  expect((await runBoundedProbe(request(), complete(madv, { elapsed: 6_000 }))).ok).toBe(true);
HEAD:packages/supervisor/test/madv-probes.test.ts:58:  expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 4_999 }))).ok).toBe(true);
HEAD:packages/supervisor/test/madv-probes.test.ts:59:  expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 6_000 }))).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:60:  expect((await runBoundedProbe(request(), complete(madv, { elapsed: 29_999 }))).ok).toBe(true);
HEAD:packages/supervisor/test/madv-probes.test.ts:61:  expect((await runBoundedProbe(request(), complete(madv, { elapsed: 30_001 }))).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:62:  expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { elapsed: 29_999 }))).ok).toBe(true);
HEAD:packages/supervisor/test/madv-probes.test.ts:63:  expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { elapsed: 30_001 }))).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:71:    const result = await runBoundedProbe(request(), complete(output));
HEAD:packages/supervisor/test/madv-probes.test.ts:75:  for (const exit of [1, 3, 4, 5, 6, 7]) expect((await runBoundedProbe(request(), complete(wire(init, response), { exit }))).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:76:  expect((await runBoundedProbe(request(), complete(wire(init, response), { signal: "SIGTERM" }))).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:82:    const result = await runBoundedProbe(request("auth"), { ...complete(output), parseAuth: () => true });
HEAD:packages/supervisor/test/madv-probes.test.ts:85:  expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { exit: 1 }))).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:86:  expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { signal: "SIGTERM" }))).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:92:    const result = await runBoundedProbe(request(), complete(stdout));
HEAD:packages/supervisor/test/madv-probes.test.ts:94:    const errorResult = await runBoundedProbe(request(), complete(valid, { stderr: "S".repeat(limit) }));
HEAD:packages/supervisor/test/madv-probes.test.ts:102:  expect((await runBoundedProbe(req, { spawn() { spawned = true; throw new Error("not reached"); } })).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:104:  expect((await runBoundedProbe(request(), { spawn() { throw new Error("synthetic spawn failure"); } })).ok).toBe(false);
HEAD:packages/supervisor/test/madv-probes.test.ts:118:  const result = await runBoundedProbe(req, { spawn });
HEAD:packages/supervisor/test/preflight.test.ts:8:import { runBoundedProbe } from "../src/attestation";
HEAD:packages/supervisor/test/preflight.test.ts:62:    probe: req => runBoundedProbe(req, {spawn: request => { const p=Bun.spawn([request.executablePath,...request.arguments], {env:request.environment,stdin:new Blob([request.stdin]),stdout:"pipe",stderr:"pipe"}); children.push(p as any); return p; }}),
HEAD:packages/supervisor/test/preflight.test.ts:317:  const r = await f.run({ buildEnvironment: (reg,env) => { builds++; return buildAllowlistedEnvironment(reg,env); }, probe: async req => { seen.push(req.environment); return runBoundedProbe(req); } });
HEAD:packages/supervisor/test/preflight.test.ts:321:test("a cached attestation is not reused across sessions", async () => { const f = fixture(); let count=0; const probe: PreflightDependencies["probe"] = async req => { count++; return runBoundedProbe(req); }; expect((await f.run({probe})).ok).toBe(true); const first=count; expect(first).toBe(4); expect((await f.run({probe})).ok).toBe(true); expect(count).toBe(first*2); });
HEAD:packages/supervisor/test/preflight.test.ts:322:test("a surface without an actual-session identity primitive is ineligible", async () => { const f = fixture(); let count=0; await failure(f,"pair_ineligible",{registration:s=>ADAPTER_REGISTRY.get(s),probe:async req=>{count++;return runBoundedProbe(req);}}); expect(count).toBe(2); expect((await runPurePreflight(f.input)).ok).toBe(false); });
HEAD:packages/supervisor/test/preflight.test.ts:329:test("the auth probe escalates SIGTERM to SIGKILL within the forced-cleanup budget", async () => {const f=fixture();hang(f);const signals:string[]=[];await failure(f,"auth_not_ready",{probe:req=>runBoundedProbe(req,{spawn:request=>{const p=Bun.spawn([request.executablePath,...request.arguments],{env:request.environment,stdin:new Blob([request.stdin]),stdout:"pipe",stderr:"pipe"});children.push(p as any);return {...p,stdout:p.stdout,stderr:p.stderr,exited:p.exited,kill:s=>{if(request.kind==="auth")signals.push(s);p.kill(s as any);}};}})});expect(signals).toEqual(["SIGTERM","SIGKILL"]);},10000);
HEAD:packages/supervisor/test/preflight.test.ts:330:test("the auth probe reaps the child successfully", async () => {const f=fixture();let reaped=0;const r=await f.run({probe:req=>runBoundedProbe(req,{spawn:request=>{const p=Bun.spawn([request.executablePath,...request.arguments],{env:request.environment,stdin:new Blob([request.stdin]),stdout:"pipe",stderr:"pipe"});children.push(p as any);return {stdout:p.stdout,stderr:p.stderr,exited:p.exited.then(code=>{reaped++;return code;}),kill:s=>p.kill(s as any)};}})});expect(r.ok).toBe(true);expect(reaped).toBe(4);});
HEAD:packages/supervisor/test/preflight.test.ts:331:test("cleanup-budget exhaustion fails closed as auth_not_ready", async () => {const f=fixture();hang(f);await failure(f,"auth_not_ready",{probe:req=>runBoundedProbe(req,{spawn:request=>{const p=Bun.spawn([request.executablePath,...request.arguments],{env:request.environment,stdin:new Blob([request.stdin]),stdout:"pipe",stderr:"pipe"});children.push(p as any);return {stdout:p.stdout,stderr:p.stderr,exited:request.arguments.includes("auth")?p.exited.then(async code=>{await Bun.sleep(700);return code;}):p.exited,kill:s=>p.kill(s as any)};}})});},10000);
HEAD:test/phase3a/evidence-pipeline.test.ts:888:    "./attestation": { IDENTITY_PROBE_INPUT: "synthetic input", runBoundedProbe: probe },
~~~~

### D1 baseline and evidence index

B17 floor met. The frozen install set only the executable bit on packages/founder-act/src/main.ts. Log 050 restored it. The lock digest in 047, 049 and 057 stayed identical. Status was clean. TypeScript was silent. Runtime 052 matched 007. Under B11.3 the wait and test shared one approved command with separate logs. The wait read 2.34, 2.23 and 1.95. The suite started at 1.95. React warnings remain in the raw log. Every test passed, with no skip or todo. No listing rerun was needed.

logs/054-baseline-test.log SHA-256 f2b6072b8c2743ee0ec03c9dcd049288051a351c0144b47f2b55012506ada369

~~~~text
 2274 pass
 0 fail
 29462 expect() calls
Ran 2274 tests across 206 files. [409.54s]
~~~~

Starting list of all 2,274 results across 206 files, without timings, in logs/056-starting-list.log SHA-256 06fd881c10b2c6e8db343c0efa9aba4a729f1f7781d3a8dee8e3960fd81c1b7f.

Each entry gives the command, uptime, UTC times where logged, exit and SHA-256. Other commands have local time in uptime. Waits precede their test logs.

~~~~text
logs/001-version.log 2a985a15239502743ca0e2f4ff969f33340eeca5407038a3cd128b06994123bb
/Users/michaeldaley/builds/codex-governed-0.177.4/node_modules/.bin/codex --version
17:19  18 users, load averages: 2.09 2.40 2.43
exit 0
logs/002-pwd.log e2f215aa029bb33e514887d4a4138be9ca6bd6d9ad7a7447d07f91c0c9530079
pwd
17:20  18 users, load averages: 1.92 2.36 2.42
exit 0
logs/003-branch.log 41167331dd043274e05fac405b01b287faccc84ca2c851fcdc38c322c8ded77c
git -C tui branch --show-current
17:20  18 users, load averages: 1.92 2.36 2.42
exit 0
logs/004-head.log acbcb10c51fcf4f414a7e3373e6071767d470ed341454835417940f30c50f0d8
git -C tui rev-parse HEAD
17:20  18 users, load averages: 1.92 2.36 2.42
exit 0
logs/005-name.log c44272e8c96fa6ff5dadd43c1121c4c4ca1fa55a2efbf1e8be4108a8a4e804a1
git -C tui config user.name
17:20  18 users, load averages: 1.92 2.36 2.42
exit 0
logs/006-email.log 79d3d5baeb31e0b36a3f85701e6143a0b7fc08a0996a7851993704cffa802770
git -C tui config user.email
17:20  18 users, load averages: 1.92 2.36 2.42
exit 0
logs/007-runtime.log 6890604fa3aebcd4f5c0befc1d254c85bc542f7c11226b487ce0f2f7adcab6db
export PATH="/Users/michaeldaley/.bun/bin:$PATH"; command -v bun; command -v bunx; readlink /Users/michaeldaley/.bun/bin/bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
17:20  up 8 days, 23:17, 18 users, load averages: 1.78 2.31 2.40
Mon Dec 28 22:20:17 UTC 2026 to Mon Dec 28 22:20:17 UTC 2026
exit 0
logs/008-layers.log 67f23c7713c4b0233bc140afa890681039b2cdebbc06827d48b878b70f7a1f33
find /Users/michaeldaley/builds/m6-c2 -path /Users/michaeldaley/builds/m6-c2/tui/.git -prune -o \( -name .codex -o -name .agents \) -print
17:20  18 users, load averages: 1.90 2.31 2.40
exit 0
logs/009-agents-tree.log 10e9f8c3bc1669f661e0d5ada9270d5ad1112c4bbc245b480938d27ab59cc893
git -C tui rev-parse HEAD:.agents
17:20  18 users, load averages: 1.90 2.31 2.40
exit 0
logs/010-agents-status.log 7bb588aa3b2058de8a91b45f416f6d0debf193c78b4d0aa04a7043fa6797ddce
git -C tui status --porcelain --ignored -- .agents
17:20  18 users, load averages: 1.90 2.31 2.40
exit 0
logs/011-ancestors.log df8f074e5ab0ee0c3e4672c2491adcd3365407f8aa52bcf6e1a10a533c75fc6e
ls -d /Users/michaeldaley/builds/m6-c2/.git /Users/michaeldaley/builds/.git /Users/michaeldaley/builds/.codex /Users/michaeldaley/builds/.agents /Users/michaeldaley/.git /Users/.git /Users/.codex /Users/.agents /.git /.codex /.agents
17:20  18 users, load averages: 1.90 2.31 2.40
exit 1
logs/012-user-agents.log 8bf482ed2fbf8598435c819544a4d1229171a81819685b2fb02df0cff1698aa1
ls -d /Users/michaeldaley/.agents
17:20  18 users, load averages: 1.90 2.31 2.40
exit 0
logs/013-manifest.log c5b51f0bfa7110ee949de34920f1e77d89356883f93c8c97206afa7788cd2f5a
cat prompt/SHA256.txt
17:20  18 users, load averages: 1.91 2.31 2.40
exit 0
logs/014-main.log 3f29f8fb9b1a22c7049c1da04579b0fe2c6c5bd4f5327f6feb17d1a51f94ab31
git -C tui rev-parse origin/main
17:20  18 users, load averages: 1.91 2.31 2.40
exit 0
logs/015-act.log e8b67ae072e272c8b136209a530b4bc43968753c3ba822e9e91c9cc8224b88f5
git -C tui show origin/main:docs/decisions/DEC-20261228-01-m6-correction-2.md
17:20  18 users, load averages: 1.91 2.31 2.40
exit 0
logs/016-act-middle.log fff3a6a1e8b713148119a4f05a7b5696690c55b28c55942fc380f980b9ee0ade
sed -n '64,111p' logs/015-act.log
17:20  18 users, load averages: 1.91 2.31 2.40
exit 0
logs/017-act-opening.log 65267c5d17acdfd1c94c1b0c967cc4a1d1bb087c1e473f87db181e00a841e1a8
sed -n 59,63p logs/015-act.log
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/018-parents.log b4c922a5832f9fb4321053b8565ca1bc2625475e21931078156d7c0920146f8f
git -C tui rev-list --parents -1 origin/main
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/019-filing.log 163fff272f8195eb98c1f94f147c582681e73b35e2f9a4a3b6fe3c50f0dbae68
git -C tui diff --name-only origin/main\^1 origin/main
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/020-base.log b74e2a3b7bbf403c325652b317a837e04fe3bcf2de6a2fbfe8f45fc49d3949a0
git -C tui merge-base --is-ancestor 998bf121e7b83aeca6ed9c84618ccc632760dc82 origin/main
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/021-draft.log bc1a657d19e6660b97930bec64e28f16b7967a7affcb0aba3b6548b7e9a757f9
git -C tui merge-base --is-ancestor 72ec411b535bde34b141dcfb9c4b79c2dadf63ea origin/main
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/022-upstream.log 51e430c75d712c53825531ed91f5878bd5d35507851f5a5639272b7777839a21
git -C tui rev-parse --abbrev-ref @\{upstream\}
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/023-trees.log 38c5957935f8dc60c59242ef065dd3d6f98f15c4daad5f64c7ec636ea2c69267
git -C tui rev-parse @\{upstream\} HEAD\^\{tree\}
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/024-commits.log 2f7495825816d2c7c8c100f1b2bf6d724878d6dee220e62acc208aa3ee2c0c51
git -C tui rev-list --reverse --parents 998bf121e7b83aeca6ed9c84618ccc632760dc82..HEAD
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/025-status.log 8b74a08fa8b1783f05a2fd891e9014907e3ad992a945de537da3d901f6cb90df
git -C tui status --porcelain --untracked-files=all
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/026-stash.log a8de3f948c02730d882c19b2faec9ac6af070047d1d02156574334b4ac1aafb5
git -C tui stash list
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/027-absent.log 30e65ebb8845a232062c5528b0d5f5411fbdbd4300bcd3da9da43866fd71557c
test ! -e tui/docs/verification/phase-3b-m6-correction-2-build-log.md
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/028-folders.log 89015d18a6d99c5473c8c3c72f41c13cefb355a196114f88101b2d0de592ee9c
ls -A logs pr
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/029-prompt-check.log 88f81cadb9656a9848a7e9db2d9f0dfe9f4c12b1e2d04d86706bf044c52a7ef8
shasum -a 256 -c SHA256.txt
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/030-prompt-list.log 0bb77fe6f264e2166716ba41bffa9f36333f02aa469ce7a96a291982a300c5ed
ls -A prompt
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/031-m6-check.log 759561147e959427ac49459bf314b90eb3d27b61bf6fba943b9bf6c98f3af174
shasum -a 256 -c SHA256.txt
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/032-m6-list.log f0d6a7e74ebac2b92ff341ee1e25b565681ef12d2696e446fb08f15a3c270fed
ls -A m6
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/033-m6-hashes.log ad2f1cf377c72f17b9c8b0d513752d0689477dc31de97c94a8668820cbd8db84
shasum -a 256 m6/pr-title.txt m6/pr-body.md
17:20  18 users, load averages: 1.92 2.30 2.39
exit 0
logs/034-pins.log 395cb8ba12d1607d260c3bc90fae7e7256d6a81ef80ca4b5fb962a84714edb61
Read AUTHORITY pins from prompt and manifest, git -C tui show REF:PATH | shasum -a 256, compare main copies with cmp, inspect status and signatures
17:20  18 users, load averages: 1.72 2.23 2.37
exit 0
logs/035-authority.log 33a1e4461254e8ec99007e4098dce4a058b4f7bc2d9151032be5206e20c265da
For every verified ref in 034, git -C tui show REF, then cat m6/pr-title.txt m6/pr-body.md
17:21  18 users, load averages: 1.74 2.23 2.37
exit 0
logs/036-clauses.log 552d14267c717d2c3fe783a8d295de32357e1ed4260e90245f295fcf7c40dc52
Inspect B7, B9, B10 of first act, B11 standing rulings, B21, H1 evidence, AGENTS closing, PR opening and DEC-20261212-01 filenames
17:21  18 users, load averages: 2.66 2.42 2.43
exit 0
logs/037-host-act.log 31a04faadc25747a8f2f1d0b6a1b4638b6bb525f69d8e339b2664fe532508e3a
git -C tui show origin/main:docs/decisions/DEC-20261212-01-host-facts-branch.md
17:21  18 users, load averages: 2.52 2.39 2.42
exit 0
logs/038-code-hashes.log 616046f3eac1d06395fa37488da8239df71f84e6a8e97b5295388b1bedfbe683
git -C tui show HEAD:PATH | shasum -a 256 for precondition 3 and harness separation
17:21  18 users, load averages: 2.52 2.39 2.42
exit 0
logs/039-code.log c14625c7f63b4332f83a962de21b7b7e60ab6c0cf99c1bbd5aad5147479a2bd6
git -C tui show HEAD:PATH | awk with line numbers, precondition 3
17:21  18 users, load averages: 2.52 2.39 2.42
exit 0
logs/040-helper.log 25ff717799efa383a80d6e6a5d0f9d161cd8824c633c76586acd5585f0d59ec3
sed -n 172,229p logs/039-code.log
17:21  18 users, load averages: 2.29 2.35 2.41
exit 0
logs/041-probes.log c02a0e44925a58f6507f597a72ea3a8715581bcc4eab6f25d3e8b69b049ab5f8
git -C tui grep -nE runBoundedProbe\|STREAM_LIMIT HEAD -- \*.ts \*.tsx
17:21  18 users, load averages: 2.29 2.35 2.41
exit 0
logs/042-bytes.log 18a65814faba15f77c7b9735bc798e708f00eabe2cc962270a922ef97dc290c6
git -C tui grep -nE 65\[_,\]\?53\[67\]\|1\[_,\]\?048\[_,\]\?57\[67\]\|stdoutBytes\|stderrBytes\|\[Ss\]tream\ limits\|\[Ss\]td\(out\|err\)\ overflow HEAD -- \*.ts \*.tsx
17:21  18 users, load averages: 2.29 2.35 2.41
exit 0
logs/043-host.log 3effe36693fe0beae79721e6ceddb4c9eb7ce80a6cb4f1c3cce2fc05e4eb4521
uname -sm
17:21  18 users, load averages: 2.29 2.35 2.41
exit 0
logs/044-product.log bf0fe92f62ddc0b10de888e5063333111135abecdaf3619bcdc922521cba5af9
sw_vers -productVersion
17:21  18 users, load averages: 2.29 2.35 2.41
exit 0
logs/045-build.log a2547bcb54ffada7b86bcfcba624b4e1a944b3e3c9767fd2e6f51f247d03e44d
sw_vers -buildVersion
17:21  18 users, load averages: 2.29 2.35 2.41
exit 0
logs/046-node.log c8b5bbc777426b74f25954bb08c0d86daab9e75dabc61c050da62efe55aa8fb3
node --version
17:21  18 users, load averages: 2.29 2.35 2.41
exit 0
logs/047-lock.log 0aa04e6d341daa7e051c9b79649c38b1091452e3ebd9033d570672342d094ba4
shasum -a 256 tui/bun.lock
17:21  18 users, load averages: 2.29 2.35 2.41
exit 0
logs/048-baseline-install.log ae84140bbcd5c1d74a565f08cced6e60a4d10c8a657557abe555cb86629c5663
cd tui && bun install --frozen-lockfile (checked Bun PATH, link and SHA-256)
17:21  up 8 days, 23:18, 18 users, load averages: 2.08 2.30 2.39
Mon Dec 28 22:21:36 UTC 2026 to Mon Dec 28 22:21:37 UTC 2026
exit 0
logs/049-baseline-state.log bc9931324614348af11679ff95d0f5fdca40c0d48f65e2736b48c99fa6072bc3
shasum -a 256 tui/bun.lock && git -C tui status --porcelain --untracked-files=all && git -C tui diff --summary && git -C tui diff --numstat
17:21  18 users, load averages: 2.08 2.30 2.39
exit 0
logs/050-baseline-mode.log 034de68ed3f23255b0f1a0b11f43c1c12a7e14d4370e807fc96796a401cf4d68
git -C tui checkout -- packages/founder-act/src/main.ts && git -C tui status --porcelain --untracked-files=all
17:21  18 users, load averages: 2.08 2.30 2.39
exit 0
logs/051-baseline-types.log cb6d85968847e41005950c9870eb227852ed5ea40d57d9de720464e033d5e313
cd tui && bunx tsc --noEmit (checked Bun PATH, link and SHA-256)
17:24  up 8 days, 23:22, 18 users, load averages: 1.61 1.95 2.21
Mon Dec 28 22:24:55 UTC 2026 to Mon Dec 28 22:24:58 UTC 2026
exit 0
logs/052-baseline-runtime.log d7cf22b038e67d86f7f79f79d3632afa6cfb7755bdbfea6272a176a1af0c3962
Checked PATH, command -v bun, command -v bunx, readlink bunx, shasum -a 256 bun, bun --version, bun -e 'process.stdout.write(Bun.revision)'
17:25  up 8 days, 23:22, 18 users, load averages: 1.85 1.98 2.22
Mon Dec 28 22:25:09 UTC 2026 to Mon Dec 28 22:25:10 UTC 2026
exit 0
logs/053-baseline-wait.log e1c5a9ae9881805fe046d587077e53a476b9ff3848dfe1c2a0ce991dea0aba20
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
17:27  up 8 days, 23:24, 18 users, load averages: 2.34 2.98 2.66
exit 0
logs/054-baseline-test.log f2b6072b8c2743ee0ec03c9dcd049288051a351c0144b47f2b55012506ada369
cd tui && bun test (checked Bun PATH, link and SHA-256)
17:28  up 8 days, 23:25, 18 users, load averages: 1.95 2.76 2.60
Mon Dec 28 22:28:37 UTC 2026 to Mon Dec 28 22:35:26 UTC 2026
exit 0
logs/055-progress.log a4c78d2964faa38ccfb04d25386ea9be6873698aa2dcd3dba4952ef9a5190248
Count baseline result lines by status and report last file while running
17:34  18 users, load averages: 3.62 3.09 2.77
exit 0
logs/056-starting-list.log 06fd881c10b2c6e8db343c0efa9aba4a729f1f7781d3a8dee8e3960fd81c1b7f
List every Bun result with file and full name without timings from logs/054-baseline-test.log
17:35  18 users, load averages: 3.39 3.12 2.80
exit 0
logs/057-baseline-end.log 69cacc3054a13c10e1fc59261e0e026100cb0dadab13c6db971832250b53fea9
git -C tui status --porcelain --untracked-files=all && shasum -a 256 tui/bun.lock && mktemp -d /private/tmp/m6-c2.XXXXXXXX
17:35  18 users, load averages: 3.39 3.12 2.80
exit 0
logs/058-design.log 54d447e7dcbbe02c9d470ea8303bb25242bb08cca71f99e4c926748420d5222c
Review stand-in rules, fixture and byte assertions, PR section boundaries and baseline summary
17:35  18 users, load averages: 3.20 3.08 2.79
exit 0
logs/059-fixture.log a27f8d1248ff110dd1d66df84525d7f6bab09469ff2731abf16fe9d8671829fd
git -C tui show HEAD:test/phase3b/h3-fixture.ts and inspect attribution modes and madv parser
17:35  18 users, load averages: 3.10 3.06 2.79
exit 0
~~~~

### Task detail before C1

In packages/supervisor/src/attestation.ts retain line 50 as the default and add a named 1,048,576-byte constant beside it. Inside consume, before the read loop, select that constant only for stdout, identity and a false madv flag from line 90. The default stays 65,536 for all other combinations. At 131 compare count strictly above that per-stream limit. Keep the raw byte increment at 129, overflow flag and wake, cleanup and clean-result predicate unchanged. This implements B10.1–3 and B11.1–5 without touching the inputs, deadlines, parser, diagnostics, preflight, registry or harness exceptions.

Append to packages/supervisor/test/attestation.test.ts after 107. All five tests use the file's local runBoundedProbe and its six-field and canary checks for B14.7. Use disposable stand-ins and synthetic JSON. Keep the real parsers. For T1 use the existing private fixture with its isolated working directory, environment and executable folder. For T2–T5 inject spawn and now with in-memory byte streams and zero exit. Include multibyte padding to distinguish raw bytes from character counts. Keep passing payloads valid on the extra byte so overflow alone decides rejection.

| Item | Test name | Stand-in and proof | Break |
| --- | --- | --- | --- |
| T1 · B14.1 | Claude identity accepts 91,900 bytes through natural exit | A Bun executable emits four JSON lines, matching init, commands_changed, assistant and result. Include newlines in the sizes 8,955, 75,965, 6,900 and 80. Record no kills, exit zero, no signal, primitive and bytes. | L1 |
| T2 · B14.2 | Claude identity stdout accepts 1,048,576 bytes and rejects one more | Matching init then padded valid output at the cap and one more byte. Check counts and identity_mismatch. | L1, L2 |
| T3 · B14.3 | Claude identity stderr accepts 65,536 bytes and rejects one more | Valid init and independent error bytes on both sides. Check identity_mismatch. | L3 |
| T4 · B14.4 | Claude auth rejects 65,537 bytes of valid padded stdout | Pad the starting auth object with spaces. Check auth_not_ready. | L4, L6 |
| T5 · B14.5 | madv-surface auth enforces 65,536 bytes on each stream | Registry entry and valid synthetic auth JSON at both caps, then each stream separately one byte over. Check auth_not_ready. | L6 |

Preserve the existing Claude auth proofs “exactly 65,536 bytes on either stream is permitted” and “stderr overflow fails closed”. B14.6 relies on “madv-surface keeps both raw stream limits and metadata-only diagnostics” in packages/supervisor/test/madv-probes.test.ts 88–98.

Each break changes only attestation.ts in the working tree. L1 restores 65,536 for Claude identity stdout. L2 raises its cap by one. L3 extends the raised limit to its stderr. L4 extends it to all non-madv stdout. L5 extends it to every identity stdout and must fail the existing B14.6 test at line 93. L6 extends it to all stdout and must fail T5, T4 and line 93. Run each affected file alone after a runtime check and logged wait. Confirm target assertions and verify each restore against C1 before continuing. Then compare the full run with D1, close this log alone and run B17 at that head.

## Closing record

### Implementation and checks

The opening commit was 461fe63de0db63c2a6fdd3a64475d9afbbea95a8. Its child 1da14cd842320e2e1b51ad2c62e41e97720431f5 implements C1. B12 reserves the next commit for this closing record. The gates at that commit belong in the report and PR body.

In packages/supervisor/src/attestation.ts, new line 51 supplies 1,048,576. Lines 124–125 select it once per stream when the stream is stdout, the request is identity and the registration is not madv-surface. Line 134 compares the accumulated byte count strictly above the selected limit. At equality decoding continues. Overflow sets oversized and wakes cleanup, so even a valid first init cannot turn overflow into success. Claude identity stderr, both Claude auth streams and both streams of both madv probes keep 65,536. The fixed input, deadlines, clean exit, reaping, parse order, metadata and failure mapping are unchanged. No computed call, dependency, production seam or registry change.

The test file gained 114 lines after line 107 and lost zero. All cases call the local wrapper at lines 23–29. It checks the result keys and all six diagnostic keys and excludes the raw canary. The executable uses Bun.write and natural exit. The other tests use Blob streams, a synthetic clock and an already settled exit. In T2 the non-ASCII character is in the result event before the space padding. In T3 each repeated character takes two bytes.

| Test and starting line in packages/supervisor/test/attestation.test.ts | B14 | Guarded lines |
| --- | --- | --- |
| 124 · Claude identity accepts 91,900 bytes through natural exit | 1, 7 | 151–155 |
| 169 · Claude identity stdout accepts 1,048,576 bytes and rejects one more | 2, 7 | 174–179 |
| 182 · Claude identity stderr accepts 65,536 bytes and rejects one more | 3, 7 | 186–191 |
| 194 · Claude auth rejects 65,537 bytes of valid padded stdout | 4, 7 | 196–200 |
| 203 · madv-surface auth enforces 65,536 bytes on each stream | 5, 7 | 210–220 |

The unmodified B14.6 test in packages/supervisor/test/madv-probes.test.ts at 88, “madv-surface keeps both raw stream limits and metadata-only diagnostics”, passed in the full run, as did both existing Claude auth proofs. See the comparison below. The first targeted run used runtime 077 and wait 078 under DEC-20261129-01 B11.3. TypeScript in 080 was silent.
logs/079-work-test.log SHA-256 a62d10f79342bbb0c0449966b291c26d62b9d8d214ff76be015f236b2a9f0d4b

~~~~text
 26 pass
 0 fail
 277 expect() calls
Ran 26 tests across 1 file. [12.46s]
~~~~

The following diffs and all break diffs have trailing whitespace removed from each line. Log 155 verified both full diffs against the staged pair.

logs/148-full-source.log SHA-256 3e7b8cfd895ebd2a68d21d3a6445c36e5eaa0ce86febb052495445433a091e1d

~~~~text
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f629aec6386448f5aaf15f9f9a71ccaba8..d4c0f4f817c5af4906f860d3d807a90de55e6640 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -48,6 +48,7 @@ const EXECUTION_MS = 5_000;
 const CLEANUP_MS = 1_000;
 const GRACE_MS = 500;
 const STREAM_LIMIT = 65_536;
+const CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_576;

 export function parseAuthReadiness(output: string): boolean {
   try {
@@ -120,6 +121,8 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
+    const limit = name === "stdout" && request.kind === "identity" && !madv
+      ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
     try {
@@ -128,7 +131,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         if (done) break;
         if (name === "stdout") stdoutBytes += value.byteLength; else stderrBytes += value.byteLength;
         const count = name === "stdout" ? stdoutBytes : stderrBytes;
-        if (count > STREAM_LIMIT) { oversized = true; wake("overflow"); continue; }
+        if (count > limit) { oversized = true; wake("overflow"); continue; }
         if (name === "stdout") {
           output += decoder.decode(value, { stream: true });
         }
~~~~

logs/149-full-tests.log SHA-256 27b7f18aa108a7ba805ade0a2b2251b2d4f2b7f38598e35885e90af351fb32dc

~~~~text
diff --git a/packages/supervisor/test/attestation.test.ts b/packages/supervisor/test/attestation.test.ts
index dfa0fc8ceb50e6ae5d2abb4ca546869dbfbf1ac9..5623a1ca7cfbfb96b16107fba4b85167415e3271 100644
--- a/packages/supervisor/test/attestation.test.ts
+++ b/packages/supervisor/test/attestation.test.ts
@@ -105,3 +105,117 @@ test("diagnostics contain only metadata on success and every failure",async()=>{
   for(const source of cases){const r=await runBoundedProbe(request(source));expect(Object.keys(r).sort()).toEqual(["diagnostic","ok"]);expect(Object.keys(r.diagnostic).sort()).toEqual(["exitCode","primitive","result","signal","stderrBytes","stdoutBytes"]);expect(JSON.stringify(r)).not.toContain("RAW-PRIVATE-CANARY");}
   for(const mode of ["spawn","cancel","timeout","cleanup"]){const req=request(idle);const c=new AbortController();req.signal=c.signal;if(mode==="spawn")rmSync(req.executablePath);if(mode==="cancel")c.abort();let offset=0;const spawn:ProbeRuntime["spawn"]=r=>{const p=wrappedSpawn([],mode==="cleanup"?700:0)(r);afterHandlerReady(r,()=>{offset=5001;c.abort();});return p;};const r=await runBoundedProbe(req,{spawn,now:()=>performance.now()+offset});expect(Object.keys(r.diagnostic).sort()).toEqual(["exitCode","primitive","result","signal","stderrBytes","stdoutBytes"]);expect(JSON.stringify(r)).not.toContain("RAW-PRIVATE-CANARY");}
 },10000);
+
+import { ADAPTER_REGISTRY, parseSurfaceId } from "@madventures/protocol";
+import { privateFixture } from "../../../test/phase3b/h3-fixture";
+
+const matchingInit = { type: "system", subtype: "init", model: "exact", claude_code_version: "2.1.325" };
+
+function probeRequest(kind: ProbeRequest["kind"], surface = "claude-code"): ProbeRequest {
+  const registration = ADAPTER_REGISTRY.get(parseSurfaceId(surface))!;
+  return {
+    registration, kind, executablePath: "/synthetic/probe", environment: {},
+    arguments: kind === "auth" ? registration.auth_readiness_probe!.argv : registration.identity_probe.argv,
+    signal: new AbortController().signal, stdin: kind === "auth" ? "" : IDENTITY_PROBE_INPUT,
+    model: matchingInit.model, supportedVersions: registration.supported_versions,
+  };
+}
+
+test("Claude identity accepts 91,900 bytes through natural exit", async () => {
+  function line(event: object, bytes: number) {
+    const empty = JSON.stringify({ ...event, padding: "" }) + "\n";
+    const padding = "x".repeat(bytes - Buffer.byteLength(empty));
+    return JSON.stringify({ ...event, padding }) + "\n";
+  }
+  const output = line(matchingInit, 8_955)
+    + line({ type: "system", subtype: "commands_changed" }, 75_965)
+    + line({ type: "assistant" }, 6_900)
+    + line({ type: "result" }, 80);
+  const fixture = privateFixture();
+  const signals: string[] = [];
+  try {
+    const executablePath = join(fixture.env.PATH, "probe");
+    writeFileSync(executablePath, `#!${process.execPath}\nawait Bun.write(Bun.stdout, ${JSON.stringify(output)});\n`, { mode: 0o700 });
+    const result = await runBoundedProbe({ ...probeRequest("identity"), executablePath, environment: fixture.env }, {
+      spawn(req) {
+        const child = Bun.spawn([req.executablePath], {
+          cwd: fixture.work, env: req.environment, stdin: new Blob([req.stdin]), stdout: "pipe", stderr: "pipe",
+        });
+        return {
+          stdout: child.stdout, stderr: child.stderr, exited: child.exited,
+          get signalCode() { return child.signalCode; },
+          kill(signal) { signals.push(signal); child.kill(signal); },
+        };
+      },
+    });
+    expect(result.ok).toBe(true);
+    expect(signals).toEqual([]);
+    expect(result.diagnostic).toEqual({
+      result: "pass", primitive: "system/init", exitCode: 0, signal: null, stdoutBytes: 91_900, stderrBytes: 0,
+    });
+  } finally { fixture.dispose(); }
+});
+
+function probeOutput(req: ProbeRequest, stdout: string, stderr = "") {
+  return runBoundedProbe(req, {
+    now: () => 0,
+    spawn: () => ({
+      stdout: new Blob([stdout]).stream(), stderr: new Blob([stderr]).stream(),
+      exited: Promise.resolve(0), signalCode: null, kill() {},
+    }),
+  });
+}
+
+test("Claude identity stdout accepts 1,048,576 bytes and rejects one more", async () => {
+  const init = JSON.stringify(matchingInit) + "\n";
+  const prefix = init + '{"type":"result","text":"é"}\n';
+  const output = prefix + " ".repeat(1_048_576 - Buffer.byteLength(prefix));
+  const exact = await probeOutput(probeRequest("identity"), output);
+  expect(exact.ok).toBe(true);
+  expect(exact.diagnostic.stdoutBytes).toBe(1_048_576);
+  const over = await probeOutput(probeRequest("identity"), output + " ");
+  expect(over.ok).toBe(false);
+  expect(over.diagnostic.result).toBe("identity_mismatch");
+  expect(over.diagnostic.stdoutBytes).toBe(1_048_577);
+});
+
+test("Claude identity stderr accepts 65,536 bytes and rejects one more", async () => {
+  const output = JSON.stringify(matchingInit) + "\n";
+  const errors = "é".repeat(32_768);
+  const exact = await probeOutput(probeRequest("identity"), output, errors);
+  expect(exact.ok).toBe(true);
+  expect(exact.diagnostic.stderrBytes).toBe(65_536);
+  const over = await probeOutput(probeRequest("identity"), output, errors + "x");
+  expect(over.ok).toBe(false);
+  expect(over.diagnostic.result).toBe("identity_mismatch");
+  expect(over.diagnostic.stderrBytes).toBe(65_537);
+});
+
+test("Claude auth rejects 65,537 bytes of valid padded stdout", async () => {
+  const output = JSON.stringify(auth).padEnd(65_537);
+  expect(parseAuthReadiness(output)).toBe(true);
+  const over = await probeOutput(probeRequest("auth"), output);
+  expect(over.ok).toBe(false);
+  expect(over.diagnostic.result).toBe("auth_not_ready");
+  expect(over.diagnostic.stdoutBytes).toBe(65_537);
+});
+
+test("madv-surface auth enforces 65,536 bytes on each stream", async () => {
+  const output = JSON.stringify({
+    loggedIn: true, authMethod: "plan_key", profile: "minimax", provider: "minimax",
+    endpointHost: "api.minimax.io", verified: true, verifyMethod: "read_only_endpoint",
+  }).padEnd(65_536);
+  const errors = "x".repeat(65_536);
+  const exact = await probeOutput(probeRequest("auth", "madv-surface"), output, errors);
+  expect(exact.ok).toBe(true);
+  expect(exact.diagnostic.stdoutBytes).toBe(65_536);
+  expect(exact.diagnostic.stderrBytes).toBe(65_536);
+  const stdoutOver = await probeOutput(probeRequest("auth", "madv-surface"), output + " ", errors);
+  expect(stdoutOver.ok).toBe(false);
+  expect(stdoutOver.diagnostic.result).toBe("auth_not_ready");
+  expect(stdoutOver.diagnostic.stdoutBytes).toBe(65_537);
+  const stderrOver = await probeOutput(probeRequest("auth", "madv-surface"), output, errors + "x");
+  expect(stderrOver.ok).toBe(false);
+  expect(stderrOver.diagnostic.result).toBe("auth_not_ready");
+  expect(stderrOver.diagnostic.stderrBytes).toBe(65_537);
+});
~~~~

### Deliberate breaks

DEC-20261129-01 B11.3 and B11.4 as carried by B8 apply to each entry. Each test command included its own separately logged load wait. Each diff starts from C1. Runs below include the other results of each file. Bun sometimes repeats failures in its summary. Each restore checked empty status and diff for the file, compared bytes with HEAD and printed both SHA-256 values. Confirmation logs check the assertion locations before proceeding.

#### L1

The old cap rejects both the 91,900-byte output and the valid upper bound. T1 and T2 failed at 151 and 174.

logs/090-L1-diff.log SHA-256 1752b7266c299898c32625f0abb8825128bd7bc14ca80fe3af86b8bdeab23882

~~~~text
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f817c5af4906f860d3d807a90de55e6640..3e4cbb3c1c707da662bd493ab5a7f3288aadc5b2 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -48,7 +48,7 @@ const EXECUTION_MS = 5_000;
 const CLEANUP_MS = 1_000;
 const GRACE_MS = 500;
 const STREAM_LIMIT = 65_536;
-const CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_576;
+const CLAUDE_IDENTITY_STDOUT_LIMIT = 65_536;

 export function parseAuthReadiness(output: string): boolean {
   try {
~~~~

Runtime logs/091-L1-runtime.log SHA-256 f58f9c27f302997ba180eabda5a20b2644fb6b4e9d994b9f210999c71cb9f6d3.

Wait logs/092-L1-wait.log SHA-256 6ab61ea7c11509868dc6d338f27251253aa73a48b0ea15acd60ebe317eeb8264

~~~~text
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
17:47  up 8 days, 23:44, 18 users, load averages: 2.12 2.04 2.26
17:47  up 8 days, 23:45, 18 users, load averages: 2.34 2.11 2.28
17:48  up 8 days, 23:45, 18 users, load averages: 2.56 2.18 2.30
17:48  up 8 days, 23:46, 18 users, load averages: 2.09 2.10 2.26
17:49  up 8 days, 23:46, 18 users, load averages: 1.80 2.04 2.24
exit 0
~~~~

Test logs/093-L1-test.log SHA-256 a263941b15bc8363276bd5aa009765af468d2f93e48f0931d87b3aa833d4d118

~~~~text
Mon Dec 28 22:49:23 UTC 2026
bun test v1.4.2 (744846f84)

packages/supervisor/test/attestation.test.ts:
(pass) identity accepts an exact model and supported CLI version [136.33ms]
(pass) identity rejects a model mismatch [60.23ms]
(pass) identity rejects a missing system/init event [67.39ms]
(pass) identity rejects an unsupported CLI version [149.78ms]
(pass) identity uses only the first system/init event and fixed stdin [68.85ms]
(pass) identity waits for a continuing session to exit without signals [178.67ms]
(pass) successful bounded execution [74.16ms]
(pass) spawn failure is bounded and fail closed [1.52ms]
(pass) pre-spawn cancellation starts no child [0.81ms]
(pass) post-spawn cancellation reaps within the cleanup budget [571.28ms]
(pass) signal termination fails closed [145.80ms]
(pass) stdout overflow fails closed [81.89ms]
(pass) stderr overflow fails closed [78.11ms]
(pass) exactly 65,536 bytes on either stream is permitted [81.09ms]
(pass) execution deadline includes normal reaping [44.01ms]
(pass) timeout uses a monotonic clock and forced SIGKILL [5504.85ms]
(pass) forced cleanup accounts for grace escalation and reaping [554.45ms]
(pass) cleanup budget exhaustion fails closed [1053.08ms]
(pass) auth parsing occurs only after clean exit and reaping [146.24ms]
(pass) malformed JSON and every incorrect auth predicate fail closed [1421.67ms]
(pass) diagnostics contain only metadata on success and every failure [2024.10ms]
146 |           get signalCode() { return child.signalCode; },
147 |           kill(signal) { signals.push(signal); child.kill(signal); },
148 |         };
149 |       },
150 |     });
151 |     expect(result.ok).toBe(true);
                            ^
error: expect(received).toBe(expected)

Expected: true
Received: false

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/attestation.test.ts:151:23)
(fail) Claude identity accepts 91,900 bytes through natural exit [75.85ms]
169 | test("Claude identity stdout accepts 1,048,576 bytes and rejects one more", async () => {
170 |   const init = JSON.stringify(matchingInit) + "\n";
171 |   const prefix = init + '{"type":"result","text":"é"}\n';
172 |   const output = prefix + " ".repeat(1_048_576 - Buffer.byteLength(prefix));
173 |   const exact = await probeOutput(probeRequest("identity"), output);
174 |   expect(exact.ok).toBe(true);
                         ^
error: expect(received).toBe(expected)

Expected: true
Received: false

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/attestation.test.ts:174:20)
(fail) Claude identity stdout accepts 1,048,576 bytes and rejects one more [1.35ms]
(pass) Claude identity stderr accepts 65,536 bytes and rejects one more [0.42ms]
(pass) Claude auth rejects 65,537 bytes of valid padded stdout [0.21ms]
(pass) madv-surface auth enforces 65,536 bytes on each stream [0.61ms]

2 tests failed:
(fail) Claude identity accepts 91,900 bytes through natural exit [75.85ms]
(fail) Claude identity stdout accepts 1,048,576 bytes and rejects one more [1.35ms]

 24 pass
 2 fail
 268 expect() calls
Ran 26 tests across 1 file. [12.53s]
Mon Dec 28 22:49:36 UTC 2026
exit 1
~~~~

Restore logs/094-L1-restore.log SHA-256 c6ecc552b22a33a6a18dc9cba275c291bbc40f1338f9a2d46d3d686b6c70e195

~~~~text
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  -
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  tui/packages/supervisor/src/attestation.ts
~~~~

Confirmed in logs/095-L1-confirm.log SHA-256 97455b6c815547dd8a42893584ab4cbefabdb40b2e4d0877c8b6659e3664a84c.

#### L2

One more allowed byte admits oversized identity stdout. T2 failed at 177.

logs/096-L2-diff.log SHA-256 9aaf19e820cbebcb88dbdce63286c150fbd8e7d12af9d99ba0fe0a41aa001ca2

~~~~text
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f817c5af4906f860d3d807a90de55e6640..a6e81f48ce937eb7234a0dc19161b1d06a1296c7 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -48,7 +48,7 @@ const EXECUTION_MS = 5_000;
 const CLEANUP_MS = 1_000;
 const GRACE_MS = 500;
 const STREAM_LIMIT = 65_536;
-const CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_576;
+const CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_577;

 export function parseAuthReadiness(output: string): boolean {
   try {
~~~~

Runtime logs/097-L2-runtime.log SHA-256 6c1e106cbb3a48b0d1687c0d78b6bfe3aa39f8cfff72fe2dcfa263d9ba834d52.

Wait logs/098-L2-wait.log SHA-256 ee8aad1ddfb7d105c6dac2402b7c74358100518dd0b3dce4314fff4830ac55aa

~~~~text
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
17:50  up 8 days, 23:47, 18 users, load averages: 1.73 2.00 2.21
exit 0
~~~~

Test logs/099-L2-test.log SHA-256 cee79783574c5ca3021ef8bf7555cf1bbea370f23c83795ea7f419e2a3ec16ca

~~~~text
Mon Dec 28 22:50:13 UTC 2026
bun test v1.4.2 (744846f84)

packages/supervisor/test/attestation.test.ts:
(pass) identity accepts an exact model and supported CLI version [57.90ms]
(pass) identity rejects a model mismatch [47.64ms]
(pass) identity rejects a missing system/init event [42.12ms]
(pass) identity rejects an unsupported CLI version [39.24ms]
(pass) identity uses only the first system/init event and fixed stdin [41.02ms]
(pass) identity waits for a continuing session to exit without signals [143.35ms]
(pass) successful bounded execution [45.83ms]
(pass) spawn failure is bounded and fail closed [0.99ms]
(pass) pre-spawn cancellation starts no child [0.65ms]
(pass) post-spawn cancellation reaps within the cleanup budget [550.89ms]
(pass) signal termination fails closed [133.54ms]
(pass) stdout overflow fails closed [56.14ms]
(pass) stderr overflow fails closed [57.36ms]
(pass) exactly 65,536 bytes on either stream is permitted [52.80ms]
(pass) execution deadline includes normal reaping [42.52ms]
(pass) timeout uses a monotonic clock and forced SIGKILL [5507.57ms]
(pass) forced cleanup accounts for grace escalation and reaping [580.92ms]
(pass) cleanup budget exhaustion fails closed [1060.49ms]
(pass) auth parsing occurs only after clean exit and reaping [148.94ms]
(pass) malformed JSON and every incorrect auth predicate fail closed [766.35ms]
(pass) diagnostics contain only metadata on success and every failure [1934.07ms]
(pass) Claude identity accepts 91,900 bytes through natural exit [58.76ms]
172 |   const output = prefix + " ".repeat(1_048_576 - Buffer.byteLength(prefix));
173 |   const exact = await probeOutput(probeRequest("identity"), output);
174 |   expect(exact.ok).toBe(true);
175 |   expect(exact.diagnostic.stdoutBytes).toBe(1_048_576);
176 |   const over = await probeOutput(probeRequest("identity"), output + " ");
177 |   expect(over.ok).toBe(false);
                        ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/attestation.test.ts:177:19)
(fail) Claude identity stdout accepts 1,048,576 bytes and rejects one more [5.51ms]
(pass) Claude identity stderr accepts 65,536 bytes and rejects one more [0.70ms]
(pass) Claude auth rejects 65,537 bytes of valid padded stdout [0.25ms]
(pass) madv-surface auth enforces 65,536 bytes on each stream [0.70ms]

1 tests failed:
(fail) Claude identity stdout accepts 1,048,576 bytes and rejects one more [5.51ms]

 25 pass
 1 fail
 275 expect() calls
Ran 26 tests across 1 file. [11.39s]
Mon Dec 28 22:50:24 UTC 2026
exit 1
~~~~

Restore logs/100-L2-restore.log SHA-256 9215e596ea6005264ec227a8398e4a4bf126a0cdb899cf41ab6bed5b68439aaa

~~~~text
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  -
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  tui/packages/supervisor/src/attestation.ts
~~~~

Confirmed in logs/101-L2-confirm.log SHA-256 f3fc054e0484de9a7bde2d3cba0ec07aa5cb7e7443dff10c56c7b31c19eebca0.

#### L3

Extending the cap to identity stderr admits 65,537 bytes. T3 failed at 189.

logs/102-L3-diff.log SHA-256 504bfd92a43caffbca07875747eca347c1e948018fe59ed47668ec67760139e4

~~~~text
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f817c5af4906f860d3d807a90de55e6640..7bf77737d34ce5e717654344400c3a0363b934bd 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = request.kind === "identity" && !madv
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
~~~~

Runtime logs/103-L3-runtime.log SHA-256 8991e973b15e6929eab90050db876c4904fe552665c6c5573aba653ca31273e8.

Wait logs/104-L3-wait.log SHA-256 3c3c5f81661fdb40728e81b022ab3dade38fdf5311a59fdc0423b6c7a46c47de

~~~~text
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:20  up 9 days, 17 mins, 18 users, load averages: 1.88 2.32 2.19
exit 0
~~~~

Test logs/105-L3-test.log SHA-256 3a8244884e9ceb94f029dbe56af8988762ed9fb4ea7f1049c1e1f8d684f93ade

~~~~text
Mon Dec 28 23:20:08 UTC 2026
bun test v1.4.2 (744846f84)

packages/supervisor/test/attestation.test.ts:
(pass) identity accepts an exact model and supported CLI version [122.90ms]
(pass) identity rejects a model mismatch [159.59ms]
(pass) identity rejects a missing system/init event [78.18ms]
(pass) identity rejects an unsupported CLI version [60.23ms]
(pass) identity uses only the first system/init event and fixed stdin [66.96ms]
(pass) identity waits for a continuing session to exit without signals [172.87ms]
(pass) successful bounded execution [134.84ms]
(pass) spawn failure is bounded and fail closed [1.10ms]
(pass) pre-spawn cancellation starts no child [1.55ms]
(pass) post-spawn cancellation reaps within the cleanup budget [654.54ms]
(pass) signal termination fails closed [67.49ms]
(pass) stdout overflow fails closed [73.19ms]
(pass) stderr overflow fails closed [80.91ms]
(pass) exactly 65,536 bytes on either stream is permitted [202.90ms]
(pass) execution deadline includes normal reaping [55.23ms]
(pass) timeout uses a monotonic clock and forced SIGKILL [5505.87ms]
(pass) forced cleanup accounts for grace escalation and reaping [653.95ms]
(pass) cleanup budget exhaustion fails closed [1059.05ms]
(pass) auth parsing occurs only after clean exit and reaping [138.55ms]
(pass) malformed JSON and every incorrect auth predicate fail closed [1274.14ms]
(pass) diagnostics contain only metadata on success and every failure [1998.74ms]
(pass) Claude identity accepts 91,900 bytes through natural exit [72.63ms]
(pass) Claude identity stdout accepts 1,048,576 bytes and rejects one more [3.71ms]
184 |   const errors = "é".repeat(32_768);
185 |   const exact = await probeOutput(probeRequest("identity"), output, errors);
186 |   expect(exact.ok).toBe(true);
187 |   expect(exact.diagnostic.stderrBytes).toBe(65_536);
188 |   const over = await probeOutput(probeRequest("identity"), output, errors + "x");
189 |   expect(over.ok).toBe(false);
                        ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/attestation.test.ts:189:19)
(fail) Claude identity stderr accepts 65,536 bytes and rejects one more [1.17ms]
(pass) Claude auth rejects 65,537 bytes of valid padded stdout [0.18ms]
(pass) madv-surface auth enforces 65,536 bytes on each stream [1.60ms]

1 tests failed:
(fail) Claude identity stderr accepts 65,536 bytes and rejects one more [1.17ms]

 25 pass
 1 fail
 275 expect() calls
Ran 26 tests across 1 file. [12.66s]
Mon Dec 28 23:20:20 UTC 2026
exit 1
~~~~

Restore logs/106-L3-restore.log SHA-256 e6af2d16a19f2aa0612873e737708ee62da8254454f363fc8d097d0657425892

~~~~text
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  -
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  tui/packages/supervisor/src/attestation.ts
~~~~

Confirmed in logs/107-L3-confirm.log SHA-256 fed612c4ecaf2a63c6f0b71e4d6913f600d7121e75935fa3fa0089ed79832f51.

#### L4

Removing the kind check admits valid padded Claude auth stdout. T4 failed at 198. The invalid JSON test still passed.

logs/108-L4-diff.log SHA-256 2c39bf53a47f8beb9e3f6b99421ef457516d9fcb05ea42f22db9d12b852cc0b3

~~~~text
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f817c5af4906f860d3d807a90de55e6640..9200a56977914ce9ef6f39aad2192810e005de84 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = name === "stdout" && !madv
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
~~~~

Runtime logs/109-L4-runtime.log SHA-256 6a7489e898922d68522976bcf776d3add690441d5e5b2986c38483d4a37136e3.

Wait logs/110-L4-wait.log SHA-256 24cea56498be9478fdcd91c6ff4c483b0df1f27607fe398cb8b31d1446bcf9e2

~~~~text
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:23  up 9 days, 20 mins, 18 users, load averages: 2.02 2.29 2.21
18:23  up 9 days, 21 mins, 18 users, load averages: 1.87 2.23 2.19
exit 0
~~~~

Test logs/111-L4-test.log SHA-256 236ab7f1acc05c6a42dfaf3e0af48bac97b038b506d3250a4cf631531e696eb0

~~~~text
Mon Dec 28 23:23:55 UTC 2026
bun test v1.4.2 (744846f84)

packages/supervisor/test/attestation.test.ts:
(pass) identity accepts an exact model and supported CLI version [106.51ms]
(pass) identity rejects a model mismatch [37.82ms]
(pass) identity rejects a missing system/init event [46.35ms]
(pass) identity rejects an unsupported CLI version [119.97ms]
(pass) identity uses only the first system/init event and fixed stdin [42.63ms]
(pass) identity waits for a continuing session to exit without signals [151.78ms]
(pass) successful bounded execution [54.97ms]
(pass) spawn failure is bounded and fail closed [1.99ms]
(pass) pre-spawn cancellation starts no child [1.12ms]
(pass) post-spawn cancellation reaps within the cleanup budget [562.56ms]
(pass) signal termination fails closed [57.38ms]
(pass) stdout overflow fails closed [48.77ms]
(pass) stderr overflow fails closed [137.86ms]
(pass) exactly 65,536 bytes on either stream is permitted [43.52ms]
(pass) execution deadline includes normal reaping [39.48ms]
(pass) timeout uses a monotonic clock and forced SIGKILL [5505.33ms]
(pass) forced cleanup accounts for grace escalation and reaping [564.01ms]
(pass) cleanup budget exhaustion fails closed [1140.86ms]
(pass) auth parsing occurs only after clean exit and reaping [135.26ms]
(pass) malformed JSON and every incorrect auth predicate fail closed [948.28ms]
(pass) diagnostics contain only metadata on success and every failure [1828.59ms]
(pass) Claude identity accepts 91,900 bytes through natural exit [65.84ms]
(pass) Claude identity stdout accepts 1,048,576 bytes and rejects one more [2.18ms]
(pass) Claude identity stderr accepts 65,536 bytes and rejects one more [0.34ms]
193 |
194 | test("Claude auth rejects 65,537 bytes of valid padded stdout", async () => {
195 |   const output = JSON.stringify(auth).padEnd(65_537);
196 |   expect(parseAuthReadiness(output)).toBe(true);
197 |   const over = await probeOutput(probeRequest("auth"), output);
198 |   expect(over.ok).toBe(false);
                        ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/attestation.test.ts:198:19)
(fail) Claude auth rejects 65,537 bytes of valid padded stdout [0.44ms]
(pass) madv-surface auth enforces 65,536 bytes on each stream [1.28ms]

1 tests failed:
(fail) Claude auth rejects 65,537 bytes of valid padded stdout [0.44ms]

 25 pass
 1 fail
 275 expect() calls
Ran 26 tests across 1 file. [11.65s]
Mon Dec 28 23:24:07 UTC 2026
exit 1
~~~~

Restore logs/112-L4-restore.log SHA-256 4dbcba3107153b0ffe89affd5a68960618520cdefff251fca8376ec94f052f38

~~~~text
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  -
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  tui/packages/supervisor/src/attestation.ts
~~~~

Confirmed in logs/113-L4-confirm.log SHA-256 75ce267a0a83636fd83a00c9aa50954f68540a5d01c30ecbdf9f6f68282b771c.

#### L5

Removing the registration check admits oversized madv identity stdout. The existing B14.6 proof failed at 93.

logs/114-L5-diff.log SHA-256 5ec899113ef3e18371ff8945d7798a6bf28ddd856ba7c7948864db9b1e6358b6

~~~~text
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f817c5af4906f860d3d807a90de55e6640..7e4a83e71293db641657c41434e069e3eea0b6bf 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = name === "stdout" && request.kind === "identity"
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
~~~~

Runtime logs/115-L5-runtime.log SHA-256 efd662884f259e5f27fc67e59ac812918fe8268be4eb3d2b06b0fe1a75f99e39.

Wait logs/116-L5-wait.log SHA-256 78f1180d435a98a8b69325cd8eb29418e2fef66a1a74b8f8560d70878cc888ea

~~~~text
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:31  up 9 days, 28 mins, 18 users, load averages: 1.37 1.81 2.00
exit 0
~~~~

Test logs/117-L5-test.log SHA-256 f7f4d59daf8cd562f90138c9fce3ddabca1f99810f43f85eb443612dd8004828

~~~~text
Mon Dec 28 23:31:04 UTC 2026
bun test v1.4.2 (744846f84)

packages/supervisor/test/madv-probes.test.ts:
(pass) dispatch keeps Claude probes and input unchanged [2.29ms]
(pass) madv-surface identity continues beyond init to natural exit [11.96ms]
(pass) registration chooses 30 seconds beside Claude's 5 seconds [0.46ms]
(pass) madv-surface identity failures map to identity_mismatch [1.45ms]
(pass) madv-surface auth failures map to auth_not_ready [0.43ms]
88 | test("madv-surface keeps both raw stream limits and metadata-only diagnostics", async () => {
89 |   const valid = wire(init, response);
90 |   for (const limit of [65_536, 65_537]) {
91 |     const stdout = valid + " ".repeat(limit - new TextEncoder().encode(valid).byteLength);
92 |     const result = await runBoundedProbe(request(), complete(stdout));
93 |     expect(result.ok).toBe(limit === 65_536); expect(result.diagnostic.stdoutBytes).toBe(limit);
                           ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/madv-probes.test.ts:93:23)
(fail) madv-surface keeps both raw stream limits and metadata-only diagnostics [1.77ms]
(pass) madv-surface pre-spawn cancellation and spawn failure fail closed [0.31ms]
(pass) madv-surface cancellation retains bounded cleanup and reaping [500.94ms]

 7 pass
 1 fail
 120 expect() calls
Ran 8 tests across 1 file. [531.00ms]
Mon Dec 28 23:31:04 UTC 2026
exit 1
~~~~

Restore logs/118-L5-restore.log SHA-256 93b167ae968f3a3b741d1816544c54dc5b9e4614a4f7f84aebffdd237fe46316

~~~~text
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  -
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  tui/packages/supervisor/src/attestation.ts
~~~~

Confirmed in logs/119-L5-confirm.log SHA-256 b64aa494829e77b5e5037bf049618b3ac6fc427d2bd2eb16cb173c9984d27ce4.

#### L6

Raising every stdout cap admits oversized auth on both registrations and madv identity. T4 and T5 failed at 198 and 214. The B14.6 proof failed at 93 in its separate file.

logs/120-L6-diff.log SHA-256 8cbfc45da36eeffcbf8ea5278defb11162976253acfdb4b27bdb7b42e9816409

~~~~text
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f817c5af4906f860d3d807a90de55e6640..bcabf025978c6aba24892fbf6624a2e8a14a4a1b 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = name === "stdout"
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
~~~~

Runtime logs/121-L6-runtime.log SHA-256 a32339376589b1eeee4d645d02ced75ffec161f320b525cd06736700ebbf17f1.

Wait logs/122-L6-wait.log SHA-256 3d5632f71cad159a10a00174e33b6c8ead6279a898f7045aeb4772a627f3600b

~~~~text
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:31  up 9 days, 28 mins, 18 users, load averages: 1.75 1.87 2.01
exit 0
~~~~

Test logs/123-L6-test.log SHA-256 76e24f146620b245ab68ac274d1a59de1f4e884c04c9c08b4df03191444fe8bb

~~~~text
Mon Dec 28 23:31:29 UTC 2026
bun test v1.4.2 (744846f84)

packages/supervisor/test/attestation.test.ts:
(pass) identity accepts an exact model and supported CLI version [137.56ms]
(pass) identity rejects a model mismatch [69.43ms]
(pass) identity rejects a missing system/init event [138.66ms]
(pass) identity rejects an unsupported CLI version [66.23ms]
(pass) identity uses only the first system/init event and fixed stdin [76.01ms]
(pass) identity waits for a continuing session to exit without signals [163.52ms]
(pass) successful bounded execution [79.89ms]
(pass) spawn failure is bounded and fail closed [1.17ms]
(pass) pre-spawn cancellation starts no child [0.68ms]
(pass) post-spawn cancellation reaps within the cleanup budget [662.60ms]
(pass) signal termination fails closed [60.10ms]
(pass) stdout overflow fails closed [86.75ms]
(pass) stderr overflow fails closed [88.45ms]
(pass) exactly 65,536 bytes on either stream is permitted [88.04ms]
(pass) execution deadline includes normal reaping [38.33ms]
(pass) timeout uses a monotonic clock and forced SIGKILL [5505.84ms]
(pass) forced cleanup accounts for grace escalation and reaping [551.84ms]
(pass) cleanup budget exhaustion fails closed [1049.02ms]
(pass) auth parsing occurs only after clean exit and reaping [149.63ms]
(pass) malformed JSON and every incorrect auth predicate fail closed [1333.09ms]
(pass) diagnostics contain only metadata on success and every failure [2111.66ms]
(pass) Claude identity accepts 91,900 bytes through natural exit [81.06ms]
(pass) Claude identity stdout accepts 1,048,576 bytes and rejects one more [3.42ms]
(pass) Claude identity stderr accepts 65,536 bytes and rejects one more [0.55ms]
193 |
194 | test("Claude auth rejects 65,537 bytes of valid padded stdout", async () => {
195 |   const output = JSON.stringify(auth).padEnd(65_537);
196 |   expect(parseAuthReadiness(output)).toBe(true);
197 |   const over = await probeOutput(probeRequest("auth"), output);
198 |   expect(over.ok).toBe(false);
                        ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/attestation.test.ts:198:19)
(fail) Claude auth rejects 65,537 bytes of valid padded stdout [1.40ms]
209 |   const exact = await probeOutput(probeRequest("auth", "madv-surface"), output, errors);
210 |   expect(exact.ok).toBe(true);
211 |   expect(exact.diagnostic.stdoutBytes).toBe(65_536);
212 |   expect(exact.diagnostic.stderrBytes).toBe(65_536);
213 |   const stdoutOver = await probeOutput(probeRequest("auth", "madv-surface"), output + " ", errors);
214 |   expect(stdoutOver.ok).toBe(false);
                              ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/attestation.test.ts:214:25)
(fail) madv-surface auth enforces 65,536 bytes on each stream [0.94ms]

2 tests failed:
(fail) Claude auth rejects 65,537 bytes of valid padded stdout [1.40ms]
(fail) madv-surface auth enforces 65,536 bytes on each stream [0.94ms]

 24 pass
 2 fail
 267 expect() calls
Ran 26 tests across 1 file. [12.56s]
Mon Dec 28 23:31:41 UTC 2026
exit 1
~~~~

Wait logs/124-L6-madv-wait.log SHA-256 6721742fb320a821f998fb73a12e84c7d07d6336f8334091efbf1ffe6fccd7f9

~~~~text
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:31  up 9 days, 29 mins, 18 users, load averages: 1.72 1.85 2.00
exit 0
~~~~

Test logs/125-L6-madv-test.log SHA-256 bad436072b8e862553a6c4a9fec6e1ac5e2243908cbf3efecaf11540f44b53fc

~~~~text
Mon Dec 28 23:31:51 UTC 2026
bun test v1.4.2 (744846f84)

packages/supervisor/test/madv-probes.test.ts:
(pass) dispatch keeps Claude probes and input unchanged [1.15ms]
(pass) madv-surface identity continues beyond init to natural exit [10.96ms]
(pass) registration chooses 30 seconds beside Claude's 5 seconds [0.42ms]
(pass) madv-surface identity failures map to identity_mismatch [0.89ms]
(pass) madv-surface auth failures map to auth_not_ready [0.40ms]
88 | test("madv-surface keeps both raw stream limits and metadata-only diagnostics", async () => {
89 |   const valid = wire(init, response);
90 |   for (const limit of [65_536, 65_537]) {
91 |     const stdout = valid + " ".repeat(limit - new TextEncoder().encode(valid).byteLength);
92 |     const result = await runBoundedProbe(request(), complete(stdout));
93 |     expect(result.ok).toBe(limit === 65_536); expect(result.diagnostic.stdoutBytes).toBe(limit);
                           ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c2/tui/packages/supervisor/test/madv-probes.test.ts:93:23)
(fail) madv-surface keeps both raw stream limits and metadata-only diagnostics [0.62ms]
(pass) madv-surface pre-spawn cancellation and spawn failure fail closed [0.12ms]
(pass) madv-surface cancellation retains bounded cleanup and reaping [500.53ms]

 7 pass
 1 fail
 120 expect() calls
Ran 8 tests across 1 file. [525.00ms]
Mon Dec 28 23:31:52 UTC 2026
exit 1
~~~~

Restore logs/126-L6-restore.log SHA-256 3374ad1e0ca9a0d535f3cf1bc3407bf2538a2f83b0b8ca59d20a8197261f0349

~~~~text
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  -
80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6  tui/packages/supervisor/src/attestation.ts
~~~~

Confirmed in logs/127-L6-confirm.log SHA-256 c8ad892c6fa5433c7d620aad9de2474e85905da80bbeb286d8c311f1b4a711b5 and logs/128-L6-madv-confirm.log SHA-256 ccbbd991f90d0a7edf9cfbc159033e6aa3a1b5bc0b08834c9ff2aa833130543d.

### Full run at C1

Logs 130–140 cover the lock digest, matching runtime, frozen install, unchanged lock digest, mode-only diff, checkout of packages/founder-act/src/main.ts, clean status, silent typecheck and matching runtime again. Wait 141 under B11.3 reached 1.74. The one bare run met the baseline and the B17 floor. Log 143 lists the results without timings. The comparison matches file, name, result and multiplicity, including all three existing proofs.
logs/142-full-test.log SHA-256 79452c7ce8c0c225ab1848f3da64a1e8c4055cae600fede1e3e6b47dc612d579

~~~~text
 2279 pass
 0 fail
 29491 expect() calls
Ran 2279 tests across 206 files. [427.67s]
~~~~

logs/144-full-compare.log SHA-256 b7910e26476c8bc6a25fd876dc6ad470de97229405817ca6df3a8843e032f434

~~~~text
Added packages/supervisor/test/attestation.test.ts	(pass) Claude identity accepts 91,900 bytes through natural exit
Added packages/supervisor/test/attestation.test.ts	(pass) Claude identity stdout accepts 1,048,576 bytes and rejects one more
Added packages/supervisor/test/attestation.test.ts	(pass) Claude identity stderr accepts 65,536 bytes and rejects one more
Added packages/supervisor/test/attestation.test.ts	(pass) Claude auth rejects 65,537 bytes of valid padded stdout
Added packages/supervisor/test/attestation.test.ts	(pass) madv-surface auth enforces 65,536 bytes on each stream
Retained 2274 of 2274 passes by file and full name including multiplicity.
2274 + 5 = 2279 passes across 206 files.
Proof packages/supervisor/test/attestation.test.ts	(pass) exactly 65,536 bytes on either stream is permitted
Proof packages/supervisor/test/attestation.test.ts	(pass) stderr overflow fails closed
Proof packages/supervisor/test/madv-probes.test.ts	(pass) madv-surface keeps both raw stream limits and metadata-only diagnostics
No missing, skipped, todo or failed result.
~~~~

For the following checks record_git means git -C tui with GIT_CONFIG_GLOBAL=/dev/null and GIT_CONFIG_NOSYSTEM=1 set for that invocation. The pin check uses the same settings. The whitespace check and untracked list were empty.

logs/146-full-paths.log SHA-256 6cf11de1757bfdd8820a24ca4b2cba09a1885b2a5b45f4ce3bb912b2d95e97a9

~~~~text
A	docs/verification/phase-3b-m6-correction-2-build-log.md
M	packages/supervisor/src/attestation.ts
M	packages/supervisor/test/attestation.test.ts
~~~~

logs/147-full-count.log SHA-256 5d80d6071dd26650120cac6538ef45d89738d15a717ef06386eab29feacdbaa6

~~~~text
114	0	packages/supervisor/test/attestation.test.ts
~~~~

logs/150-full-opening.log SHA-256 091adbcc3efd7b706a2c88f6d49ead37be39fe5b3c2ed5caab6c3e18f548a9cb

~~~~text
461fe63de0db63c2a6fdd3a64475d9afbbea95a8 cefbef52bdc17b7b10d2292dbf88ae91d7a8922d docs(verification): open the second M6 correction build log

 .../phase-3b-m6-correction-2-build-log.md          | 995 +++++++++++++++++++++
 1 file changed, 995 insertions(+)
~~~~

logs/151-full-c1.log SHA-256 4e876fde5aefd5c25f0600f2d3d7c0a2fc5deff003d26fe4278b979a55f73ba0

~~~~text
1da14cd842320e2e1b51ad2c62e41e97720431f5 461fe63de0db63c2a6fdd3a64475d9afbbea95a8 fix(supervisor): allow 1 MiB on Claude identity probe stdout

 packages/supervisor/src/attestation.ts       |   5 +-
 packages/supervisor/test/attestation.test.ts | 114 +++++++++++++++++++++++++++
 2 files changed, 118 insertions(+), 1 deletion(-)
~~~~

logs/152-full-status.log SHA-256 987684d5406dba25e7cca23c4c39f7b86ce06e7197b7e1e86629ba0112ad9cd8

~~~~text
## build/3b-m6-r1...origin/build/3b-m6-r1 [ahead 2]
~~~~

logs/154-full-pins.log SHA-256 dbae33f48e9eeda9f79877513fd3f6a3f8f3f2fdfd29a90c658a34efc10005ce

~~~~text
7021477b7ba80671ef457892af84a69170f4ba36300e60568372b19c595851f5 packages/supervisor/src/preflight.ts
ebc3cab913445ed6956b95e2f094b7f919be9cf7a70e76e3218346597e356753 packages/supervisor/test/m6-identity.test.ts
8686ee176ee12bfade2e6a8175aa05b351450e5a15e52dd00c850661e8238a68 packages/supervisor/test/madv-probes.test.ts
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f packages/supervisor/src/build.ts
2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01 apps/madbridge/test/pty-focus.test.tsx
6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4 packages/protocol/src/adapter-registry.ts
9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603 packages/protocol/src/lifecycle-events.ts
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830 bun.lock
0cc8e4c31e2e476049ebcedecc6d5ea8075bda4d37f00b1374bc5f65ef0eea30 test/phase3a/harness-separation.test.ts
~~~~

### Limits, declarations and deviations

No real Claude Code has run through the changed probe here. The sizes in A4 item 2 and replay in A5 item 2 are the Founder's statements about captures I have not seen. M7's runs first show whether real Claude Code passes this probe and then the live session's attestation.

No live call or production start ran. Only starting-head tests ran start, as B13 permits, without reaching runPurePreflight. No real surface was run or probed, no real key or capture used, no Founder configuration folder read, no process listed and no approval source added. No request left the host except any downloads by the frozen install. I sent no process signal. Test code only forwards signals to its own stand-in child. Under C1 the T1 signal list was empty. Under L1 the runner's overflow path can send SIGTERM if exit is still unobserved, then SIGKILL if necessary. T1's first failed assertion under L1 establishes refusal, without reporting which signal, if any, was sent. T2–T5 use no OS process. Existing cancellation and cleanup tests exercise the runner's SIGTERM and SIGKILL paths.

No change to the task detail, self-fix, halt, inconclusive attempt or declined break. Standing rulings applied under B8 were B11.2 for unchanged goldens, B11.3 for the combined wait and test commands with separate logs, and B11.4 for restored breaks and confirmation before the next. B11.5 record note follows. Several early command headings describe compound checks in words. Log 029 ran inside prompt and 031 inside m6. Log 034 read every listed object through shasum and compared all thirteen main objects with cmp. Log 035 read all objects in full and both m6 texts. The display of long outputs was bounded, with full logs retained. Log 058 includes a quoted baseline end time, not a new Bun run. The first draft of the closing excerpts left the first wait readings in the index alone. Log 166 identified this and the complete waits now appear with each break. The raw logs stand. Install mode restores were prescribed. No other deviations.

The Founder retains B9 version 5 record checks, any delegated break, fast-forward push, setting the title and body of draft PR 264, both certification-host runs and transfer copies. B18 review is pending. M7 owns live runs under a new act. There is no merge in this correction.

### Remaining command record through preparation of the closing commit

Logs 001–159 run consecutively with no gap or reuse. The opening indexes 001–059. The remaining entries below follow in order. The final report accounts for closing, gate and delivery-file checks after this record.

Each entry gives the command, uptime, UTC times where logged, exit and SHA-256. Other commands have local time in uptime. Waits precede their test logs.

~~~~text
logs/060-plan.log 0bbc3c392a4322ca5449e93f49abc91065ba95e7fd1069a720458f569109b4fb
sed -i '' -e s/6,972\ and\ 8\\./6,900\ and\ 80./ -e s/For\ T1\ the\ last\ two\ sizes\ above\ describe\ the\ intended\ combined\ 6,980\ remaining\ bytes.\ Use\ two\ complete\ valid\ JSON\ events\ within\ that\ total.\ // /private/tmp/m6-c2.GYUgLSJs/open.pl
17:36  18 users, load averages: 2.19 2.82 2.71
Mon Dec 28 22:36:55 UTC 2026 to Mon Dec 28 22:36:55 UTC 2026
exit 0
logs/061-open.log f4ab641dbdea6e2118e1e227790460e96512bf4245e09f57b0ad32e1317ca776
perl /private/tmp/m6-c2.GYUgLSJs/open.pl
17:36  18 users, load averages: 2.19 2.82 2.71
Mon Dec 28 22:36:55 UTC 2026 to Mon Dec 28 22:36:56 UTC 2026
exit 0
logs/062-opening-message.log ebc287cca7d5815279993e380e24c16d6ffb3a34802fe449d1b9806a461d630b
zsh /private/tmp/m6-c2.GYUgLSJs/check /private/tmp/m6-c2.GYUgLSJs/open.txt
17:36  18 users, load averages: 2.19 2.82 2.71
Mon Dec 28 22:36:56 UTC 2026 to Mon Dec 28 22:36:56 UTC 2026
exit 0
logs/063-scan-opening.log 4b6fd9043a4a9c2031aee4284f839c843afdce48d79a710d45621db3a54f49aa
zsh /private/tmp/m6-c2.GYUgLSJs/scan tui/docs/verification/phase-3b-m6-correction-2-build-log.md /private/tmp/m6-c2.GYUgLSJs/open.txt
17:36  18 users, load averages: 2.19 2.82 2.71
Mon Dec 28 22:36:56 UTC 2026 to Mon Dec 28 22:36:56 UTC 2026
exit 0
logs/064-opening-review.log 6a10056aac7ca143e9260338f784f5df1fd8760da8a63f43a1744e4083b7cb52
tail -25 tui/docs/verification/phase-3b-m6-correction-2-build-log.md
17:36  18 users, load averages: 2.19 2.82 2.71
Mon Dec 28 22:36:56 UTC 2026 to Mon Dec 28 22:36:56 UTC 2026
exit 0
logs/065-ledger.log 2eb80568ac9f7cf5dd14b8da0fdc8347a206c3419ef080d58a678b7efb768e32
sed -i '' s/\ \}\ @l\;\$/\ \}\ @l\[2,-2\]\;/ /private/tmp/m6-c2.GYUgLSJs/evidence.pl
17:37  18 users, load averages: 1.92 2.74 2.69
Mon Dec 28 22:37:02 UTC 2026 to Mon Dec 28 22:37:02 UTC 2026
exit 0
logs/066-render.log b583338dd2dcca9f9a435119690e79f1b36d3759f57977ba2f75c83f98cf07cd
perl /private/tmp/m6-c2.GYUgLSJs/open.pl
17:37  18 users, load averages: 1.92 2.74 2.69
Mon Dec 28 22:37:02 UTC 2026 to Mon Dec 28 22:37:03 UTC 2026
exit 0
logs/067-stage.log f2cc826c399836a0c1d5988b6d5475db41631e402ccebfbc5de456a685516664
git -C tui add -- docs/verification/phase-3b-m6-correction-2-build-log.md
17:37  18 users, load averages: 1.92 2.74 2.69
Mon Dec 28 22:37:03 UTC 2026 to Mon Dec 28 22:37:03 UTC 2026
exit 0
logs/068-staged.log ed2701b07da52273bb4fdb4fcc920d9723aac6aeae545cdb35486961f619fdee
git -C tui diff --cached --check
17:37  18 users, load averages: 1.92 2.74 2.69
Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026
exit 0
logs/069-scan.log 9f9b61ebf5ab7e9613835a47437fa992563fbbdd5e89552b3e48a977c31428a1
zsh /private/tmp/m6-c2.GYUgLSJs/scan tui/docs/verification/phase-3b-m6-correction-2-build-log.md
17:37  18 users, load averages: 1.92 2.74 2.69
Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026
exit 0
logs/070-stat.log 107a63f75c750ad542af18db1f2339a44e021db1ea2df1f05fd1864ee1584365
git -C tui diff --cached --stat
17:37  18 users, load averages: 1.92 2.74 2.69
Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026
exit 0
logs/071-commit.log c1ccec3b1d89e94c6f9c4aa7bfe27dc640b1c08a75fc4151da0383387fca6a0c
git -C tui commit -F /private/tmp/m6-c2.GYUgLSJs/open.txt
17:37  18 users, load averages: 1.92 2.74 2.69
Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026
exit 0
logs/072-opening.log 46d1be4d2395d97559a81fcaa6882f05a0b24fe9a8e6205fff5208ede2af2f34
git -C tui show --stat --format=fuller --no-abbrev-commit HEAD
17:37  18 users, load averages: 1.92 2.74 2.69
Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026
exit 0
logs/073-registry.log de6516f94b52d0dd99cc09ff481343fe09fd81a9ba84bbcaec8670fcb8cfbb26
git -C tui grep -nE supported_versions\|2.1.325\|identity_probe\|auth_readiness_probe HEAD -- packages/protocol/src/adapter-registry.ts
17:37  18 users, load averages: 1.81 2.63 2.65
Mon Dec 28 22:37:38 UTC 2026 to Mon Dec 28 22:37:38 UTC 2026
exit 0
logs/074-working.log 8f652d17d4b08b8f444759b8162652d2c279217d3cdfc1e84fcbb4d83751d7b9
git -C tui diff --check
17:37  18 users, load averages: 1.81 2.63 2.65
Mon Dec 28 22:37:38 UTC 2026 to Mon Dec 28 22:37:38 UTC 2026
exit 0
logs/075-numstat.log 5825662e0efb74f58b7dd7f8d1669e9aac531fed31a4cc6e914cad4608c33775
git -C tui diff --numstat
17:37  18 users, load averages: 1.81 2.63 2.65
Mon Dec 28 22:37:38 UTC 2026 to Mon Dec 28 22:37:38 UTC 2026
exit 0
logs/076-lines.log 4bdb9b154780af8e00679bd592e17711cd958c4bee3c462285642748d1f0b5ca
grep -nE expect\\\(.\*\\.ok\\\)\|\^test\\\( tui/packages/supervisor/test/attestation.test.ts
17:37  18 users, load averages: 1.81 2.63 2.65
Mon Dec 28 22:37:38 UTC 2026 to Mon Dec 28 22:37:38 UTC 2026
exit 0
logs/077-work-runtime.log eb322e8dd4f60424e9292b60a884abdc0158a19a72be356437296c62966b390c
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
17:41  up 8 days, 23:39, 18 users, load averages: 1.35 2.10 2.40
Mon Dec 28 22:41:49 UTC 2026 to Mon Dec 28 22:41:49 UTC 2026
exit 0
logs/078-work-wait.log 5de9bd44eb855d5314de435c52ce4bae5088f5fe6bc048464ef0dc725d444efc
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
17:42  up 8 days, 23:40, 18 users, load averages: 1.65 2.08 2.38
exit 0
logs/079-work-test.log a62d10f79342bbb0c0449966b291c26d62b9d8d214ff76be015f236b2a9f0d4b
cd tui && bun test packages/supervisor/test/attestation.test.ts
17:42  up 8 days, 23:40, 18 users, load averages: 1.65 2.08 2.38
Mon Dec 28 22:42:54 UTC 2026 to Mon Dec 28 22:43:06 UTC 2026
exit 0
logs/080-work-types.log fa40b8018c5a2a349c665cd466f3d3d7a364a2b26d7b2f54d7ed4424ad832545
cd tui && bunx tsc --noEmit
17:43  up 8 days, 23:41, 18 users, load averages: 1.40 1.94 2.31
Mon Dec 28 22:43:43 UTC 2026 to Mon Dec 28 22:43:46 UTC 2026
exit 0
logs/081-message.log 5a8ba4da4eb2da93d3d25452c208f443932919a8780d99711e273d7957c8749c
zsh /private/tmp/m6-c2.GYUgLSJs/check /private/tmp/m6-c2.GYUgLSJs/c1.txt
17:43  18 users, load averages: 1.36 1.92 2.30
Mon Dec 28 22:43:50 UTC 2026 to Mon Dec 28 22:43:50 UTC 2026
exit 0
logs/082-stage.log 5db866ec33ff329c16298a3e9a69e4c5acd688dc6430970eb67b886a83f5f592
git -C tui add -- packages/supervisor/src/attestation.ts packages/supervisor/test/attestation.test.ts
17:43  18 users, load averages: 1.36 1.92 2.30
Mon Dec 28 22:43:50 UTC 2026 to Mon Dec 28 22:43:50 UTC 2026
exit 0
logs/083-scan.log 41db608a141e8d1a33eea9e085d18b15642e601e58dcb1512634d87e5ee1ae6b
zsh /private/tmp/m6-c2.GYUgLSJs/scan tui/packages/supervisor/src/attestation.ts tui/packages/supervisor/test/attestation.test.ts /private/tmp/m6-c2.GYUgLSJs/c1.txt
17:43  18 users, load averages: 1.36 1.92 2.30
Mon Dec 28 22:43:50 UTC 2026 to Mon Dec 28 22:43:50 UTC 2026
exit 0
logs/084-check.log 34645161e702bba229eddd335c7d7aeca6aa78f0e366a74478b49922f99c1e39
git -C tui diff --cached --check
17:43  18 users, load averages: 1.36 1.92 2.30
Mon Dec 28 22:43:50 UTC 2026 to Mon Dec 28 22:43:50 UTC 2026
exit 0
logs/085-diff.log 5f8cb0cb42ac967e583444b6f52d2636a7368fb5d8d6fe793886b8a8c56dfef8
git -C tui diff --cached --full-index
17:43  18 users, load averages: 1.36 1.92 2.30
Mon Dec 28 22:43:51 UTC 2026 to Mon Dec 28 22:43:51 UTC 2026
exit 0
logs/086-commit.log d23efd5d50dec3d49f058d3102465598b575f96a4fba5bf8cc75b5c7f679c12d
git -C tui commit -F /private/tmp/m6-c2.GYUgLSJs/c1.txt
17:43  18 users, load averages: 1.66 1.98 2.31
Mon Dec 28 22:43:55 UTC 2026 to Mon Dec 28 22:43:55 UTC 2026
exit 0
logs/087-c1.log 8bf7588469185c493625cf741eca12dfa840409a99606e9464fcad7178c9372e
git -C tui show --stat --format=fuller --no-abbrev-commit HEAD
17:43  18 users, load averages: 1.66 1.98 2.31
Mon Dec 28 22:43:55 UTC 2026 to Mon Dec 28 22:43:55 UTC 2026
exit 0
logs/088-hashes.log 26b15605ee1339044b429176ec5c827f55ac23fdfca8943f19d44055c04f3897
shasum -a 256 tui/packages/supervisor/src/attestation.ts tui/packages/supervisor/test/attestation.test.ts
17:43  18 users, load averages: 1.66 1.98 2.31
Mon Dec 28 22:43:55 UTC 2026 to Mon Dec 28 22:43:55 UTC 2026
exit 0
logs/089-clean.log ad6a9705038c71e2d6ba092abb87ffd99e1c75924f32311ef84b021c030311ee
git -C tui status --porcelain --untracked-files=all
17:43  18 users, load averages: 1.66 1.98 2.31
Mon Dec 28 22:43:55 UTC 2026 to Mon Dec 28 22:43:55 UTC 2026
exit 0
logs/090-L1-diff.log 1752b7266c299898c32625f0abb8825128bd7bc14ca80fe3af86b8bdeab23882
zsh /private/tmp/m6-c2.GYUgLSJs/breaks L1
17:44  18 users, load averages: 1.53 1.93 2.29
Mon Dec 28 22:44:08 UTC 2026 to Mon Dec 28 22:44:09 UTC 2026
exit 0
logs/091-L1-runtime.log f58f9c27f302997ba180eabda5a20b2644fb6b4e9d994b9f210999c71cb9f6d3
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
17:45  up 8 days, 23:42, 18 users, load averages: 2.24 2.10 2.32
Mon Dec 28 22:45:34 UTC 2026 to Mon Dec 28 22:45:34 UTC 2026
exit 0
logs/092-L1-wait.log 6ab61ea7c11509868dc6d338f27251253aa73a48b0ea15acd60ebe317eeb8264
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
17:47  up 8 days, 23:44, 18 users, load averages: 2.12 2.04 2.26
exit 0
logs/093-L1-test.log a263941b15bc8363276bd5aa009765af468d2f93e48f0931d87b3aa833d4d118
cd tui && bun test packages/supervisor/test/attestation.test.ts
17:49  up 8 days, 23:46, 18 users, load averages: 1.80 2.04 2.24
Mon Dec 28 22:49:23 UTC 2026 to Mon Dec 28 22:49:36 UTC 2026
exit 1
logs/094-L1-restore.log c6ecc552b22a33a6a18dc9cba275c291bbc40f1338f9a2d46d3d686b6c70e195
zsh /private/tmp/m6-c2.GYUgLSJs/breaks restore
17:49  18 users, load averages: 1.79 2.02 2.23
Mon Dec 28 22:49:43 UTC 2026 to Mon Dec 28 22:49:43 UTC 2026
exit 0
logs/095-L1-confirm.log 97455b6c815547dd8a42893584ab4cbefabdb40b2e4d0877c8b6659e3664a84c
zsh /private/tmp/m6-c2.GYUgLSJs/breaks confirm logs/093-L1-test.log 151 174
17:49  18 users, load averages: 2.04 2.07 2.24
Mon Dec 28 22:49:43 UTC 2026 to Mon Dec 28 22:49:43 UTC 2026
exit 0
logs/096-L2-diff.log 9aaf19e820cbebcb88dbdce63286c150fbd8e7d12af9d99ba0fe0a41aa001ca2
zsh /private/tmp/m6-c2.GYUgLSJs/breaks L2
17:49  18 users, load averages: 2.04 2.07 2.24
Mon Dec 28 22:49:43 UTC 2026 to Mon Dec 28 22:49:43 UTC 2026
exit 0
logs/097-L2-runtime.log 6c1e106cbb3a48b0d1687c0d78b6bfe3aa39f8cfff72fe2dcfa263d9ba834d52
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
17:50  up 8 days, 23:47, 18 users, load averages: 1.80 2.01 2.22
Mon Dec 28 22:50:04 UTC 2026 to Mon Dec 28 22:50:04 UTC 2026
exit 0
logs/098-L2-wait.log ee8aad1ddfb7d105c6dac2402b7c74358100518dd0b3dce4314fff4830ac55aa
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
17:50  up 8 days, 23:47, 18 users, load averages: 1.73 2.00 2.21
exit 0
logs/099-L2-test.log cee79783574c5ca3021ef8bf7555cf1bbea370f23c83795ea7f419e2a3ec16ca
cd tui && bun test packages/supervisor/test/attestation.test.ts
17:50  up 8 days, 23:47, 18 users, load averages: 1.73 2.00 2.21
Mon Dec 28 22:50:13 UTC 2026 to Mon Dec 28 22:50:24 UTC 2026
exit 1
logs/100-L2-restore.log 9215e596ea6005264ec227a8398e4a4bf126a0cdb899cf41ab6bed5b68439aaa
zsh /private/tmp/m6-c2.GYUgLSJs/breaks restore
17:50  18 users, load averages: 1.85 2.01 2.21
Mon Dec 28 22:50:27 UTC 2026 to Mon Dec 28 22:50:27 UTC 2026
exit 0
logs/101-L2-confirm.log f3fc054e0484de9a7bde2d3cba0ec07aa5cb7e7443dff10c56c7b31c19eebca0
zsh /private/tmp/m6-c2.GYUgLSJs/breaks confirm logs/099-L2-test.log 177
17:50  18 users, load averages: 1.85 2.01 2.21
Mon Dec 28 22:50:27 UTC 2026 to Mon Dec 28 22:50:27 UTC 2026
exit 0
logs/102-L3-diff.log 504bfd92a43caffbca07875747eca347c1e948018fe59ed47668ec67760139e4
zsh /private/tmp/m6-c2.GYUgLSJs/breaks L3
17:50  18 users, load averages: 1.85 2.01 2.21
Mon Dec 28 22:50:27 UTC 2026 to Mon Dec 28 22:50:28 UTC 2026
exit 0
logs/103-L3-runtime.log 8991e973b15e6929eab90050db876c4904fe552665c6c5573aba653ca31273e8
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
18:20  up 9 days, 17 mins, 18 users, load averages: 1.88 2.32 2.19
Mon Dec 28 23:20:06 UTC 2026 to Mon Dec 28 23:20:06 UTC 2026
exit 0
logs/104-L3-wait.log 3c3c5f81661fdb40728e81b022ab3dade38fdf5311a59fdc0423b6c7a46c47de
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:20  up 9 days, 17 mins, 18 users, load averages: 1.88 2.32 2.19
exit 0
logs/105-L3-test.log 3a8244884e9ceb94f029dbe56af8988762ed9fb4ea7f1049c1e1f8d684f93ade
cd tui && bun test packages/supervisor/test/attestation.test.ts
18:20  up 9 days, 17 mins, 18 users, load averages: 1.88 2.32 2.19
Mon Dec 28 23:20:08 UTC 2026 to Mon Dec 28 23:20:20 UTC 2026
exit 1
logs/106-L3-restore.log e6af2d16a19f2aa0612873e737708ee62da8254454f363fc8d097d0657425892
zsh /private/tmp/m6-c2.GYUgLSJs/breaks restore
18:20  18 users, load averages: 2.71 2.49 2.25
Mon Dec 28 23:20:24 UTC 2026 to Mon Dec 28 23:20:24 UTC 2026
exit 0
logs/107-L3-confirm.log fed612c4ecaf2a63c6f0b71e4d6913f600d7121e75935fa3fa0089ed79832f51
zsh /private/tmp/m6-c2.GYUgLSJs/breaks confirm logs/105-L3-test.log 189
18:20  18 users, load averages: 2.71 2.49 2.25
Mon Dec 28 23:20:24 UTC 2026 to Mon Dec 28 23:20:24 UTC 2026
exit 0
logs/108-L4-diff.log 2c39bf53a47f8beb9e3f6b99421ef457516d9fcb05ea42f22db9d12b852cc0b3
zsh /private/tmp/m6-c2.GYUgLSJs/breaks L4
18:20  18 users, load averages: 2.71 2.49 2.25
Mon Dec 28 23:20:24 UTC 2026 to Mon Dec 28 23:20:24 UTC 2026
exit 0
logs/109-L4-runtime.log 6a7489e898922d68522976bcf776d3add690441d5e5b2986c38483d4a37136e3
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
18:23  up 9 days, 20 mins, 18 users, load averages: 2.02 2.31 2.21
Mon Dec 28 23:23:12 UTC 2026 to Mon Dec 28 23:23:12 UTC 2026
exit 0
logs/110-L4-wait.log 24cea56498be9478fdcd91c6ff4c483b0df1f27607fe398cb8b31d1446bcf9e2
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:23  up 9 days, 20 mins, 18 users, load averages: 2.02 2.29 2.21
exit 0
logs/111-L4-test.log 236ab7f1acc05c6a42dfaf3e0af48bac97b038b506d3250a4cf631531e696eb0
cd tui && bun test packages/supervisor/test/attestation.test.ts
18:23  up 9 days, 21 mins, 18 users, load averages: 1.87 2.23 2.19
Mon Dec 28 23:23:55 UTC 2026 to Mon Dec 28 23:24:07 UTC 2026
exit 1
logs/112-L4-restore.log 4dbcba3107153b0ffe89affd5a68960618520cdefff251fca8376ec94f052f38
zsh /private/tmp/m6-c2.GYUgLSJs/breaks restore
18:24  18 users, load averages: 1.91 2.22 2.18
Mon Dec 28 23:24:11 UTC 2026 to Mon Dec 28 23:24:11 UTC 2026
exit 0
logs/113-L4-confirm.log 75ce267a0a83636fd83a00c9aa50954f68540a5d01c30ecbdf9f6f68282b771c
zsh /private/tmp/m6-c2.GYUgLSJs/breaks confirm logs/111-L4-test.log 198
18:24  18 users, load averages: 1.91 2.22 2.18
Mon Dec 28 23:24:11 UTC 2026 to Mon Dec 28 23:24:11 UTC 2026
exit 0
logs/114-L5-diff.log 5ec899113ef3e18371ff8945d7798a6bf28ddd856ba7c7948864db9b1e6358b6
zsh /private/tmp/m6-c2.GYUgLSJs/breaks L5
18:24  18 users, load averages: 1.91 2.22 2.18
Mon Dec 28 23:24:11 UTC 2026 to Mon Dec 28 23:24:11 UTC 2026
exit 0
logs/115-L5-runtime.log efd662884f259e5f27fc67e59ac812918fe8268be4eb3d2b06b0fe1a75f99e39
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
18:30  up 9 days, 28 mins, 18 users, load averages: 1.49 1.84 2.01
Mon Dec 28 23:30:57 UTC 2026 to Mon Dec 28 23:30:57 UTC 2026
exit 0
logs/116-L5-wait.log 78f1180d435a98a8b69325cd8eb29418e2fef66a1a74b8f8560d70878cc888ea
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:31  up 9 days, 28 mins, 18 users, load averages: 1.37 1.81 2.00
exit 0
logs/117-L5-test.log f7f4d59daf8cd562f90138c9fce3ddabca1f99810f43f85eb443612dd8004828
cd tui && bun test packages/supervisor/test/madv-probes.test.ts
18:31  up 9 days, 28 mins, 18 users, load averages: 1.37 1.81 2.00
Mon Dec 28 23:31:04 UTC 2026 to Mon Dec 28 23:31:04 UTC 2026
exit 1
logs/118-L5-restore.log 93b167ae968f3a3b741d1816544c54dc5b9e4614a4f7f84aebffdd237fe46316
zsh /private/tmp/m6-c2.GYUgLSJs/breaks restore
18:31  18 users, load averages: 1.74 1.88 2.02
Mon Dec 28 23:31:08 UTC 2026 to Mon Dec 28 23:31:08 UTC 2026
exit 0
logs/119-L5-confirm.log b64aa494829e77b5e5037bf049618b3ac6fc427d2bd2eb16cb173c9984d27ce4
zsh /private/tmp/m6-c2.GYUgLSJs/breaks confirm logs/117-L5-test.log 93
18:31  18 users, load averages: 1.74 1.88 2.02
Mon Dec 28 23:31:08 UTC 2026 to Mon Dec 28 23:31:08 UTC 2026
exit 0
logs/120-L6-diff.log 8cbfc45da36eeffcbf8ea5278defb11162976253acfdb4b27bdb7b42e9816409
zsh /private/tmp/m6-c2.GYUgLSJs/breaks L6
18:31  18 users, load averages: 1.74 1.88 2.02
Mon Dec 28 23:31:08 UTC 2026 to Mon Dec 28 23:31:08 UTC 2026
exit 0
logs/121-L6-runtime.log a32339376589b1eeee4d645d02ced75ffec161f320b525cd06736700ebbf17f1
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
18:31  up 9 days, 28 mins, 18 users, load averages: 1.75 1.87 2.01
Mon Dec 28 23:31:27 UTC 2026 to Mon Dec 28 23:31:27 UTC 2026
exit 0
logs/122-L6-wait.log 3d5632f71cad159a10a00174e33b6c8ead6279a898f7045aeb4772a627f3600b
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:31  up 9 days, 28 mins, 18 users, load averages: 1.75 1.87 2.01
exit 0
logs/123-L6-test.log 76e24f146620b245ab68ac274d1a59de1f4e884c04c9c08b4df03191444fe8bb
cd tui && bun test packages/supervisor/test/attestation.test.ts
18:31  up 9 days, 28 mins, 18 users, load averages: 1.75 1.87 2.01
Mon Dec 28 23:31:29 UTC 2026 to Mon Dec 28 23:31:41 UTC 2026
exit 1
logs/124-L6-madv-wait.log 6721742fb320a821f998fb73a12e84c7d07d6336f8334091efbf1ffe6fccd7f9
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:31  up 9 days, 29 mins, 18 users, load averages: 1.72 1.85 2.00
exit 0
logs/125-L6-madv-test.log bad436072b8e862553a6c4a9fec6e1ac5e2243908cbf3efecaf11540f44b53fc
cd tui && bun test packages/supervisor/test/madv-probes.test.ts
18:31  up 9 days, 29 mins, 18 users, load averages: 1.72 1.85 2.00
Mon Dec 28 23:31:51 UTC 2026 to Mon Dec 28 23:31:52 UTC 2026
exit 1
logs/126-L6-restore.log 3374ad1e0ca9a0d535f3cf1bc3407bf2538a2f83b0b8ca59d20a8197261f0349
zsh /private/tmp/m6-c2.GYUgLSJs/breaks restore
18:31  18 users, load averages: 1.58 1.82 1.99
Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026
exit 0
logs/127-L6-confirm.log c8ad892c6fa5433c7d620aad9de2474e85905da80bbeb286d8c311f1b4a711b5
zsh /private/tmp/m6-c2.GYUgLSJs/breaks confirm logs/123-L6-test.log 198 214
18:31  18 users, load averages: 1.58 1.82 1.99
Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026
exit 0
logs/128-L6-madv-confirm.log ccbbd991f90d0a7edf9cfbc159033e6aa3a1b5bc0b08834c9ff2aa833130543d
zsh /private/tmp/m6-c2.GYUgLSJs/breaks confirm logs/125-L6-madv-test.log 93
18:31  18 users, load averages: 1.58 1.82 1.99
Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026
exit 0
logs/129-clean.log 63103616441c0bf37fcdfa9cb6935ed671eae01391ac646f5b20f427a38b0083
git -C tui status --porcelain --untracked-files=all
18:31  18 users, load averages: 1.58 1.82 1.99
Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026
exit 0
logs/130-full-lock.log 985909bce66606c752b2150ded4176311ff5f49084010f470e42da469fd2989b
shasum -a 256 tui/bun.lock
18:31  18 users, load averages: 1.58 1.82 1.99
Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026
exit 0
logs/131-full-runtime.log 7e1d96f08a9e9247f1695117c471965202eff097a9af09c038d18596242e51ef
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
18:32  up 9 days, 30 mins, 18 users, load averages: 1.69 1.80 1.97
Mon Dec 28 23:32:47 UTC 2026 to Mon Dec 28 23:32:47 UTC 2026
exit 0
logs/132-full-install.log 3d976b546522c4a2a2563d33d5ccef01d8b10a2f6a45d83bff9771fc6c7e18d3
cd tui && bun install --frozen-lockfile
18:32  up 9 days, 30 mins, 18 users, load averages: 1.69 1.80 1.97
Mon Dec 28 23:32:49 UTC 2026 to Mon Dec 28 23:32:49 UTC 2026
exit 0
logs/133-full-lock-after.log 48c3c949f40725750d6de51b623856e7db2a70104e1f66bf81f81bad20f1ef0e
shasum -a 256 tui/bun.lock
18:32  18 users, load averages: 1.56 1.77 1.96
Mon Dec 28 23:32:53 UTC 2026 to Mon Dec 28 23:32:53 UTC 2026
exit 0
logs/134-full-state.log fb908e3dbc87a6b4b17666e7c6f878e8f3ffca8b3871ef1a8e275ebaec004465
git -C tui status --porcelain --untracked-files=all
18:32  18 users, load averages: 1.56 1.77 1.96
Mon Dec 28 23:32:53 UTC 2026 to Mon Dec 28 23:32:53 UTC 2026
exit 0
logs/135-full-mode.log 80564d03e9127f6c24ecf41a8d6513af7e85f32c2a465c580c72d5377f67afa1
git -C tui diff --summary
18:32  18 users, load averages: 1.56 1.77 1.96
Mon Dec 28 23:32:53 UTC 2026 to Mon Dec 28 23:32:53 UTC 2026
exit 0
logs/136-full-numstat.log 4e835097c00cc895423e0fb9fc0b26aa12defe72c9b44a0c7828cdfc3b08471e
git -C tui diff --numstat
18:32  18 users, load averages: 1.56 1.77 1.96
Mon Dec 28 23:32:53 UTC 2026 to Mon Dec 28 23:32:53 UTC 2026
exit 0
logs/137-full-restore.log f259eece0b49ba88f5e6b5b11a08c34d2e46e61e5637f1c7ff041fcb43d335e0
git -C tui checkout -- packages/founder-act/src/main.ts
18:32  18 users, load averages: 1.83 1.82 1.97
Mon Dec 28 23:32:57 UTC 2026 to Mon Dec 28 23:32:57 UTC 2026
exit 0
logs/138-full-clean.log 4a1742c7a92d7db95c0a97c5582c95315fc172981a0c02d79fd06764620f6eb4
git -C tui status --porcelain --untracked-files=all
18:32  18 users, load averages: 1.83 1.82 1.97
Mon Dec 28 23:32:57 UTC 2026 to Mon Dec 28 23:32:57 UTC 2026
exit 0
logs/139-full-types.log 0965df7c0d0e67c1433ebc466e9d268a55ef61071b9cef7d838897d9b660eced
cd tui && bunx tsc --noEmit
18:35  up 9 days, 33 mins, 18 users, load averages: 1.50 1.78 1.93
Mon Dec 28 23:35:54 UTC 2026 to Mon Dec 28 23:35:57 UTC 2026
exit 0
logs/140-full-runtime.log a47058f97da5fc806e8efaf9f909614d6beb222933b0e12b8fefb9e463846000
command -v bun; command -v bunx; readlink bunx; shasum -a 256 bun; bun --version; bun -e 'process.stdout.write(Bun.revision)'
18:38  up 9 days, 35 mins, 18 users, load averages: 2.99 2.39 2.16
Mon Dec 28 23:38:23 UTC 2026 to Mon Dec 28 23:38:23 UTC 2026
exit 0
logs/141-full-wait.log c1403eb4cb73e9d145907d082ec1ef0784f0255f98166773d447c5ab57dffa6c
uptime every 30 seconds for up to 20 minutes until one-minute load < 2.0
18:38  up 9 days, 35 mins, 18 users, load averages: 2.92 2.41 2.17
exit 0
logs/142-full-test.log 79452c7ce8c0c225ab1848f3da64a1e8c4055cae600fede1e3e6b47dc612d579
cd tui && bun test
18:40  up 9 days, 37 mins, 18 users, load averages: 1.74 2.20 2.11
Mon Dec 28 23:40:10 UTC 2026 to Mon Dec 28 23:47:18 UTC 2026
exit 0
logs/143-full-list.log e31de54c80be50602237efa3ca83d2afe3ec75836f91e40b629869eb6d6dcf50
zsh /private/tmp/m6-c2.GYUgLSJs/list logs/142-full-test.log
18:47  18 users, load averages: 2.25 2.24 2.16
Mon Dec 28 23:47:22 UTC 2026 to Mon Dec 28 23:47:22 UTC 2026
exit 0
logs/144-full-compare.log b7910e26476c8bc6a25fd876dc6ad470de97229405817ca6df3a8843e032f434
perl /private/tmp/m6-c2.GYUgLSJs/compare.pl logs/056-starting-list.log logs/143-full-list.log 142
18:47  18 users, load averages: 2.25 2.24 2.16
Mon Dec 28 23:47:22 UTC 2026 to Mon Dec 28 23:47:22 UTC 2026
exit 0
logs/145-full-check.log 11137bbd582def350979538fe0117eddcb9b8b450207b7c29758daf55e54e192
record_git diff --check cefbef52bdc17b7b10d2292dbf88ae91d7a8922d HEAD
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:30 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/146-full-paths.log 6cf11de1757bfdd8820a24ca4b2cba09a1885b2a5b45f4ce3bb912b2d95e97a9
record_git diff --name-status cefbef52bdc17b7b10d2292dbf88ae91d7a8922d HEAD
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/147-full-count.log 5d80d6071dd26650120cac6538ef45d89738d15a717ef06386eab29feacdbaa6
record_git diff --numstat cefbef52bdc17b7b10d2292dbf88ae91d7a8922d HEAD -- packages/supervisor/test/attestation.test.ts
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/148-full-source.log 3e7b8cfd895ebd2a68d21d3a6445c36e5eaa0ce86febb052495445433a091e1d
record_git diff --full-index cefbef52bdc17b7b10d2292dbf88ae91d7a8922d HEAD -- packages/supervisor/src/attestation.ts
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/149-full-tests.log 27b7f18aa108a7ba805ade0a2b2251b2d4f2b7f38598e35885e90af351fb32dc
record_git diff --full-index cefbef52bdc17b7b10d2292dbf88ae91d7a8922d HEAD -- packages/supervisor/test/attestation.test.ts
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/150-full-opening.log 091adbcc3efd7b706a2c88f6d49ead37be39fe5b3c2ed5caab6c3e18f548a9cb
record_git show --stat --format=%H\ %P\ %s 461fe63de0db63c2a6fdd3a64475d9afbbea95a8
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/151-full-c1.log 4e876fde5aefd5c25f0600f2d3d7c0a2fc5deff003d26fe4278b979a55f73ba0
record_git show --stat --format=%H\ %P\ %s 1da14cd842320e2e1b51ad2c62e41e97720431f5
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/152-full-status.log 987684d5406dba25e7cca23c4c39f7b86ce06e7197b7e1e86629ba0112ad9cd8
record_git status -sb
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/153-full-others.log 3b4f82b233861c53133ea88f37fe8bed15e065c1eb3bf22a26ec44c3333c6840
record_git ls-files --others --exclude-standard
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/154-full-pins.log dbae33f48e9eeda9f79877513fd3f6a3f8f3f2fdfd29a90c658a34efc10005ce
zsh /private/tmp/m6-c2.GYUgLSJs/pins
18:47  18 users, load averages: 2.07 2.21 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/155-full-diff-check.log 24ef955e9be68fbbb397b6180fe702b12515570a25e278ae5d8dd665129581f9
perl -e sub\ content\ \{open\ my\ \$f,\"\<\",shift\ or\ die\;\ my\ @l=\<\$f\>\;return\ join\(\"\",@l\[3..\$\#l-2\]\)\}\ die\ unless\ content\(\$ARGV\[0\]\)\ eq\ content\(\$ARGV\[1\]\).content\(\$ARGV\[2\]\)\;print\ \"Both\ full\ diffs\ equal\ the\ staged\ C1\ diff.\\n\" logs/085-diff.log logs/148-full-source.log logs/149-full-tests.log
18:47  18 users, load averages: 1.99 2.19 2.15
Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026
exit 0
logs/156-pr-context.log 6abc943284488aa609ede20b2210243cd39cdb6e564d86d389de14856cd9b06b
sed -n 590,618p m6/pr-body.md
18:47  18 users, load averages: 1.83 2.15 2.13
Mon Dec 28 23:47:36 UTC 2026 to Mon Dec 28 23:47:36 UTC 2026
exit 0
logs/157-evidence-review.log e231ecbe6d468918266207b2d2ba2240a1418f68aff923d42e5fbe4d39eb1f31
cat /private/tmp/m6-c2.GYUgLSJs/evidence.pl
18:47  18 users, load averages: 1.83 2.15 2.13
Mon Dec 28 23:47:36 UTC 2026 to Mon Dec 28 23:47:36 UTC 2026
exit 0
logs/158-gates-context.log 683788306e3f2aa649a1588adb5323a6e397e85370d758f41d343090d1de3852
grep -nE \^\(\#\#\ \|\#\#\#\ \)\|logs/05\[4-9\]- tui/docs/verification/phase-3b-m6-correction-2-build-log.md
18:47  18 users, load averages: 1.83 2.15 2.13
Mon Dec 28 23:47:36 UTC 2026 to Mon Dec 28 23:47:36 UTC 2026
exit 0
logs/159-close-context.log 84f042479cb726bafa72d554293d37ffeea31ed9daf2641b00526c292d3974e4
record_git diff --stat 998bf121e7b83aeca6ed9c84618ccc632760dc82 HEAD
18:47  18 users, load averages: 1.83 2.15 2.13
Mon Dec 28 23:47:36 UTC 2026 to Mon Dec 28 23:47:36 UTC 2026
exit 0
~~~~

End of the offline C1 record.
