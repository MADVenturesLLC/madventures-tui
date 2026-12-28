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
