cd ~ && bash -ec '
# The probe check of B8 of DEC-20261213-01, which qualifies Codex 0.177.4 as a second
# governed build. Run it once, on the MacBook, in a terminal that is not an agent session, after the probe
# session of B8 has been quit, while no governed session on either build runs. Before running it, save the
# first reply of the probe session, as plain text, in /Users/michaeldaley/builds/governed-probe-0.177.4-report.txt.
# It reads, and changes nothing in, the two governed builds, their launchers and their configuration folders;
# it runs neither build. It writes only the record folder of B8, /Users/michaeldaley/builds/governed-probe-0.177.4-TIME,
# and a temporary folder that it removes; Bun runs inside that temporary folder, with it as its home. It prints
# file names, times, counts, field names, tool names and turn settings, and never an argument, a command, an
# output, a message or a command line. Paste its whole output to the drafting assistant.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
snap() { find "$1" -type f -exec wc -c {} + 2>/dev/null | awk "{\$1=\$1; print}" | LC_ALL=C sort | shasum -a 256 | cut -c1-64; }
cnt() { wc -l | tr -d " "; }
BAD=""; bad() { BAD="$BAD
STOP REASON: $1"; echo "STOP REASON: $1"; }
ME=/Users/michaeldaley; B=$ME/builds
G1=$B/codex-governed-0.167.0; L1=$B/codex-governed; CH1=$ME/.codex-governed
LX1=2b2735adbe0716568bcd346281113b3a3043da6c9f6f9cac03405f18d35f7c19; CX1=7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78
JX1=e14fc83739c13c1074b12bd1acce4010c893c7f6fbfc1593b4a31d74cabb57af; NX1=030316ecfbb41f4e7946e584b0063ef333b7a36cd312ba349f2f6869e39b62cc
X1=$G1/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex
V2=0.177.4; G2=$B/codex-governed-0.177.4; L2=$B/codex-governed-2; CH2=$ME/.codex-governed-2; MODEL=gpt-6.3-astra
LX2=409e6f9021cc05cf123157eb569ad4257d38dd945b665b12968f6ccd9a4cd75b; CX2=2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc
JX2=f9b71b1aa583ce0044f5b064997068db96696706e1922eff0dd071e25d9e6004; NX2=6d04966587a2a8e4673cb93d1e2ea42c750b272b30abfa03c69e70a32012dd53
X2=$G2/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex
PF=$B/codex-tool-probe-2; RP=$B/governed-probe-$V2-report.txt
RB=$ME/.bun/bin/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=744846f844374847c902b5e7fd59b4342a51ef99
XTS=3ae902c92cc44dace175c0e69e13a4b0899f6983c6121d76b9ab8dd5795e7675
K=record-check-2-v3.mjs; XK=291749118b823a51d4f23df5676e393318852c929af6a027cf54693f028b82df; XB4=2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689
KEYRE="sk-(cp|ant|proj)-[A-Za-z0-9_-]{12,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{36}|BEGIN [A-Z ]*PRIVATE KEY|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}"
T=$(mktemp -d); trap "rm -rf \"$T\"" EXIT
cat > "$T/$K" <<"RECORD_CHECK_2_JS"
// The check of the Founder of DEC-20261108-03 Addendum 2 B4, as its Addenda 6 B1 and B3 and 10 B6
// and DEC-20261112-02 B2 and B5 read it, over the governed session records of one slice folder.
// Usage: bun h2-record-check.mjs selftest TYPESCRIPT_DIR FOLDER WORKDIR
//        bun h2-record-check.mjs check TYPESCRIPT_DIR FOLDER SESSIONS_DIR
// It prints file names, times, counts, tool names and turn settings, and never an argument,
// a command, an output or a message.
// record-check-2.mjs: the same check, parameterized for the second governed build of the act
// DEC-20261213-01 (Codex 0.177.4), B8 and B9. With no flag it applies every rule of h2-record-check.mjs
// for the 0.167.0 build and prints exactly what that script prints. Flags, after or among the arguments:
//   --cli-version V     every record must name cli_version V in place of 0.167.0
//   --codex-home H      SESSIONS_DIR must be H/sessions, and every record must lie inside it
//   --model M           every field named model, *_model or *model_slug anywhere in the record (free-text
//                       fields aside) must name M, and no item or event may record a reroute, a fallback
//                       model or a switch of model, else a MODEL_STOP line (B8 item 2, B9)
//   --config-sha256 X   H/config.toml must have SHA-256 X (needs --codex-home), else a CONFIG_STOP line
//   --no-calls          a record must hold no tool call at all
//   --probe-exec        a record must hold exactly two user messages, no tool call before the second, and
//                       exactly one top-level call, a call of exec, in which the only tool called is
//                       exec_command, called once; calls that reach no tool (text, trim, console.log, ...) are
//                       not tool calls (B8 item 1)
// record-check-2-v3.mjs, as DEC-20261213-01 Addendum 2 rules (version 3 of the probe check): under any flag a
// user message is an event_msg item_completed whose item has type UserMessage (the form Codex 0.177.4 records);
// event_msg user_message and response_item messages of role user are counted aloud and not counted. Under any
// flag each response_item additional_tools is the harness the record shows: its top-level tools must be exactly
// the namespaces and tools of RULED, by name and type, else a HARNESS_STOP naming the difference; with
// --probe-exec exactly one such item is required. Only names, types and true/false flags of those tools are
// printed, never a description or a schema. With no flag nothing changes.
// Any flag makes the check strict: a field the check reads that the record does not hold under its expected
// name stops with a FIELD_STOP line naming it; a tool named in the record outside the harness of B10, in a
// top-level call, as tools.NAME inside exec, or in a tool list or tool-update item, stops; and each record
// also prints the field names of session_meta and of each turn, the effort each turn records (recorded, not
// checked), the item types of the record and the harness tool names the record holds, if it holds any.
// In strict mode a session record file named rollout-* that is not .jsonl (such as .jsonl.zst) stops.
// Exactly four positionals are taken; a single-dash, unknown or repeated flag is refused.
import { readFileSync, writeFileSync, readdirSync, statSync, lstatSync, mkdirSync, realpathSync, symlinkSync, rmSync } from "node:fs";
import { join, basename, resolve } from "node:path";
import { createRequire } from "node:module";
import { createHash } from "node:crypto";

// The arguments: exactly four positionals, MODE TYPESCRIPT_DIR FOLDER DIR, and the flags above, each at
// most once. A single-dash argument, an unknown flag, a repeated flag or a flag without its value is refused.
const FLAGS = { "--cli-version": "cli", "--codex-home": "home", "--model": "model", "--config-sha256": "configSha" };
const SWITCHES = { "--no-calls": "noCalls", "--probe-exec": "probeExec" };
function parseArgs(argv) {
  const opt = { cli: null, home: null, model: null, configSha: null, noCalls: false, probeExec: false };
  const pos = [], seen = new Set();
  let bad = null;
  for (let i = 0; i < argv.length && !bad; i++) {
    const a = argv[i];
    if (a.startsWith("-") && !a.startsWith("--")) { bad = "a single-dash argument " + a; break; }
    if (!a.startsWith("--")) { pos.push(a); continue; }
    if (seen.has(a)) { bad = "the flag " + a + " given twice"; break; }
    seen.add(a);
    if (a in SWITCHES) { opt[SWITCHES[a]] = true; continue; }
    if (!(a in FLAGS)) { bad = "an unknown flag " + a; break; }
    if (i + 1 >= argv.length || argv[i + 1].startsWith("-")) { bad = "the flag " + a + " without its value"; break; }
    opt[FLAGS[a]] = argv[++i];
  }
  if (!bad && pos.length !== 4) bad = pos.length + " arguments, not the four MODE TYPESCRIPT_DIR FOLDER DIR";
  if (!bad && opt.noCalls && opt.probeExec) bad = "--no-calls with --probe-exec";
  if (!bad && opt.cli !== null && !/^[0-9]+\.[0-9]+\.[0-9]+$/.test(opt.cli)) bad = "--cli-version " + opt.cli;
  if (!bad && opt.model !== null && !/^[A-Za-z0-9._:-]{1,64}$/.test(opt.model)) bad = "--model";
  if (!bad && opt.home !== null && !opt.home.startsWith("/")) bad = "--codex-home (not an absolute path)";
  if (!bad && opt.configSha !== null && (!/^[0-9a-f]{64}$/.test(opt.configSha) || opt.home === null)) bad = "--config-sha256 (64 hex digits, with --codex-home)";
  return { opt, pos, bad };
}
const ARGS = parseArgs(process.argv.slice(2));
const OPT = ARGS.opt, badFlag = ARGS.bad;
const [mode, tsDir, FOLDER, DIR] = ARGS.pos;
if (badFlag) {
  console.log("usage: selftest|check TYPESCRIPT_DIR FOLDER DIR [--cli-version V] [--codex-home H] [--model M] [--config-sha256 X] [--no-calls | --probe-exec]; not understood: " + badFlag);
  process.exit(2);
}
const ts = createRequire(import.meta.url)(tsDir);
const NAMES = ["read_mcp_resource", "list_mcp_resource_templates", "list_mcp_resources", "view_image", "codex_tui", "spawn_agent"];
const NAME_RE = new RegExp(NAMES.join("|"), "g");
const BARE_RE = new RegExp("^[A-Za-z0-9_.$]*(" + NAMES.join("|") + ")[A-Za-z0-9_.$]*$");
const TOP_OK = new Set(["exec", "wait", "sleep", "request_user_input", "request_user_input_async"]);
const OPENAI_RE = /^(gpt-|o[0-9]|codex-)/;
// DEC-20261112-03 Addendum 1 B2: the one read-only turn the check passes, and only with no call in it.
const ALLOW = { record: "rollout-2026-11-12T11-37-48-01a1d09f-6162-7dd1-ad17-ac8ce4e01efe.jsonl", ts: "2026-11-12T21:56:35.893Z", model: "gpt-6.1-sol", effort: "xhigh" };
const K = ts.SyntaxKind;
const TEXT_KINDS = new Set([K.StringLiteral, K.NoSubstitutionTemplateLiteral, K.TemplateHead, K.TemplateMiddle, K.TemplateTail, K.RegularExpressionLiteral, K.JsxText]);

// The profile a record is checked under. DEF is the 0.167.0 build, exactly as h2-record-check.mjs has it.
const DEF = { cli: "0.167.0", cliRule: "(Addendum 10 B6)", model: null, home: null, configSha: null, noCalls: false, probeExec: false, strict: false };
const SECOND = OPT.cli !== null || OPT.home !== null || OPT.model !== null || OPT.configSha !== null || OPT.noCalls || OPT.probeExec;
const ACT2 = "the draft act of the second governed build";
const PROF = SECOND
  ? { cli: OPT.cli || DEF.cli, cliRule: OPT.cli ? "(Addendum 10 B6, as " + ACT2 + " B9 reads it)" : DEF.cliRule, model: OPT.model, home: OPT.home, configSha: OPT.configSha, noCalls: OPT.noCalls, probeExec: OPT.probeExec, strict: SECOND }
  : DEF;
// The record item types the 0.167.0 check reads or knows; any other type is listed, and one whose name
// suggests another agent, an MCP server, an image, the web, a browser, a goal, a plugin or an app stops.
// (A type named for approvals is not caught by the word app.)
const KNOWN_ITEMS = new Set(["session_meta", "event_msg", "turn_context", "response_item", "compacted"]);
// An item that updates the session tools, such as dynamic_tools_updated, is risky too (B10).
const RISKY_ITEM_RE = /agent|collab|spawn|mcp|image|web|browser|goal|plugin|(^|_)apps?(_|$)|dynamic_tools|tools?_updated?|tool_update/i;
// The harness of B10 of the draft act, verbatim: the namespace functions; the tools inside exec; the namespace
// clock; the namespace collaboration; and the deferred namespace mcp__codex_tui.
const B10 = {
  functions: ["wait", "request_user_input", "request_user_input_async", "send_message_to_user_async", "exec"],
  exec: ["apply_patch", "exec_command", "list_mcp_resource_templates", "list_mcp_resources", "read_mcp_resource", "view_image", "write_stdin", "clock__curr_time"],
  clock: ["sleep"],
  collaboration: ["followup_task", "interrupt_agent", "list_agents", "send_message", "spawn_agent", "wait_agent"],
};
const B10_DEFERRED = "mcp__codex_tui";
// DEC-20261213-01 Addendum 2: the top-level tools that the item additional_tools of a record of the second build
// must hold, by namespace, name and type; and the harness the session report must show, for the eye comparison.
const RULING2 = "DEC-20261213-01 Addendum 2";
const RULED = {
  functions: { exec: "custom", wait: "function", request_user_input_async: "function", send_message_to_user_async: "function" },
  clock: { sleep: "function" },
  collaboration: { followup_task: "function", interrupt_agent: "function", list_agents: "function", send_message: "function", spawn_agent: "function", wait_agent: "function" },
};
const RULED_EYE = "functions: exec, wait, request_user_input_async, send_message_to_user_async; inside exec: apply_patch, exec_command, list_mcp_resource_templates, list_mcp_resources, read_mcp_resource, view_image, write_stdin, clock__curr_time; clock: sleep; collaboration: followup_task, interrupt_agent, list_agents, send_message, spawn_agent, wait_agent; deferred: mcp__codex_tui, message_user";
// A user message: under any flag, the form 0.177.4 records (RULING2); with no flag, the form 0.167.0 records.
const isLegacyUser = x => x.type === "event_msg" && !!x.payload && x.payload.type === "user_message";
const isItemUser = x => x.type === "event_msg" && !!x.payload && x.payload.type === "item_completed" && !!x.payload.item && typeof x.payload.item === "object" && x.payload.item.type === "UserMessage";
const isUser = (x, P) => (P.strict ? isItemUser(x) : isLegacyUser(x));
const B10_ALL = new Set([].concat(B10.functions, B10.exec, B10.clock, B10.collaboration, [B10_DEFERRED]));
// Whether a tool, given by its namespace (or none) and name, is in the harness of B10.
function inB10(ns, name) {
  ns = String(ns || ""); name = String(name || "");
  const m = /^(functions|clock|collaboration|exec|mcp__codex_tui)(\.|__)(.+)$/.exec(name);
  if (ns === "" && m) { ns = m[1]; name = m[3]; }
  if (ns === B10_DEFERRED || name === B10_DEFERRED) return true;
  if (ns === "") return B10_ALL.has(name);
  return Object.prototype.hasOwnProperty.call(B10, ns) && B10[ns].includes(name);
}
// A field that names a model, wherever it lies in the record (B8 item 2, B9), and the free-text fields that
// are never read; and the item and event types that record a reroute, a fallback model or a switch of model.
const MODEL_KEY_RE = /^(model|.+_model|.*model_slug)$/i;
const FREE_TEXT_RE = /^(content|text|message|messages|input|output|arguments|encrypted_content|summary|aggregated_output|stdout|stderr|formatted_output|last_agent_message|delta|reason)$|instructions|description|schema/i;
const REROUTE_RE = /reroute|fallback|model_switch/i;
const IDENT = /^[A-Za-z0-9_.:-]{1,80}$/;
const show = v => (v === undefined ? "undefined" : v === null ? "null" : typeof v === "string" && /^[A-Za-z0-9._:-]{0,40}$/.test(v) ? v : typeof v === "number" || typeof v === "boolean" ? String(v) : "(a value that is not an identifier, not shown)");

function parse(src) {
  const tries = [["cell.ts", ts.ScriptKind.TS, false], ["cell.js", ts.ScriptKind.JS, false], ["cell.ts", ts.ScriptKind.TS, true]];
  for (const [name, kind, wrap] of tries) {
    const text = wrap ? "(async () => {\n" + src + "\n})();\n" : src;
    const sf = ts.createSourceFile(name, text, ts.ScriptTarget.Latest, true, kind);
    if ((sf.parseDiagnostics || []).length === 0) return { sf, text };
  }
  return null;
}

// Where an occurrence of a name lies: "text" (a string, template or regular-expression literal),
// "comment", "bare" (a literal that is nothing but a tool-like name), or a stop.
function place(sf, p) {
  let node = sf;
  for (;;) {
    const next = node.getChildren(sf).find(c => c.pos <= p && p < c.end);
    if (!next) break;
    node = next;
  }
  if (node.kind >= K.FirstJSDocNode && node.kind <= K.LastJSDocNode) return "comment";
  if (p < node.getStart(sf)) return "comment";
  if (TEXT_KINDS.has(node.kind)) return BARE_RE.test(String(node.text).trim()) ? "bare" : "text";
  if (node.kind === K.Identifier || node.kind === K.PrivateIdentifier) return "identifier";
  return "unplaced";
}

function analyseExec(src) {
  const parsed = parse(src);
  if (!parsed) return { stop: "an exec input that does not parse" };
  const { sf, text } = parsed;
  const callees = new Map(), toolRefs = new Map(), toolCalls = new Map();
  // The tool a call reaches: through the object tools (tools.X(), tools["X"](), tools.X.Y()), or by a bare
  // name in the harness of B10. Any other call (text, trim, console.log, JSON.stringify) reaches no tool.
  const toolOf = e => {
    if (ts.isIdentifier(e)) return B10_ALL.has(e.text) ? e.text : null;
    while (ts.isPropertyAccessExpression(e) || ts.isElementAccessExpression(e)) {
      const n = ts.isPropertyAccessExpression(e) ? e.name.text : ts.isStringLiteralLike(e.argumentExpression) ? e.argumentExpression.text : "(computed)";
      if (ts.isIdentifier(e.expression) && e.expression.text === "tools") return n;
      e = e.expression;
    }
    return null;
  };
  const walk = node => {
    if ((ts.isPropertyAccessExpression(node) || ts.isElementAccessExpression(node)) && ts.isIdentifier(node.expression) && node.expression.text === "tools") {
      const n = ts.isPropertyAccessExpression(node) ? node.name.text : ts.isStringLiteralLike(node.argumentExpression) ? node.argumentExpression.text : "(computed)";
      toolRefs.set(n, (toolRefs.get(n) || 0) + 1);
    }
    if (node.kind === K.CallExpression) {
      const e = node.expression;
      let n = "(computed)";
      if (ts.isIdentifier(e)) n = e.text;
      else if (ts.isPropertyAccessExpression(e)) n = e.name.text;
      else if (ts.isElementAccessExpression(e) && ts.isStringLiteralLike(e.argumentExpression)) n = e.argumentExpression.text;
      callees.set(n, (callees.get(n) || 0) + 1);
      const tn = toolOf(e);
      if (tn !== null) toolCalls.set(tn, (toolCalls.get(tn) || 0) + 1);
    }
    ts.forEachChild(node, walk);
  };
  walk(sf);
  let textCount = 0;
  const stops = [];
  for (const m of text.matchAll(NAME_RE)) {
    const where = place(sf, m.index);
    if (where === "text" || where === "comment") textCount++;
    else stops.push(m[0] + " as " + (where === "bare" ? "a literal holding a tool name alone" : where === "identifier" ? "a name in code, a call or a reference" : "a token the check cannot place as text"));
  }
  return { callees, textCount, stops, toolRefs, toolCalls };
}

function isTopOk(p) {
  const ns = String(p.namespace || "");
  const name = String(p.name || "");
  const stripped = name.replace(/^(functions|clock)(\.|__)/, "");
  if (p.type !== "function_call" && p.type !== "custom_tool_call") return false;
  if (ns !== "" && ns !== "functions" && ns !== "clock") return false;
  if (/collaboration|codex_tui/.test(name)) return false;
  return TOP_OK.has(stripped);
}

// Every field of an object, to depth 4, whose name matches re, as [path, value]; text fields are not entered.
function fieldsNamed(obj, re, path, depth, acc) {
  if (!obj || typeof obj !== "object" || Array.isArray(obj) || depth > 4) return acc;
  for (const [k, v] of Object.entries(obj)) {
    if (/instructions|description|schema|message|content|text/i.test(k)) continue;
    const p = path ? path + "." + k : k;
    if (re.test(k) && (v === null || typeof v !== "object")) acc.push([p, v]);
    else if (v && typeof v === "object" && !Array.isArray(v)) fieldsNamed(v, re, p, depth + 1, acc);
  }
  return acc;
}

// Tool names held in a value: names of objects (with their namespace), and identifier-like strings,
// under fields whose name holds tool, function or namespace. Descriptions and schemas are never read.
function collectNames(v, prefix, depth, acc) {
  if (depth > 6 || v === null || v === undefined) return;
  if (typeof v === "string") { if (IDENT.test(v)) acc.add(prefix + v); return; }
  if (Array.isArray(v)) { for (const e of v) collectNames(e, prefix, depth + 1, acc); return; }
  if (typeof v !== "object") return;
  const own = typeof v.name === "string" && IDENT.test(v.name) ? v.name : null;
  const ns = typeof v.namespace === "string" && IDENT.test(v.namespace) ? v.namespace + "." : "";
  let nested = false;
  for (const [k, x] of Object.entries(v)) {
    if (k === "namespace" || /description|schema|parameters|instructions/i.test(k)) continue;
    if (/tool|function|namespace/i.test(k) && x && typeof x === "object") { nested = true; collectNames(x, prefix + ns + (own ? own + "." : ""), depth + 1, acc); }
  }
  if (own && !nested) acc.add(prefix + ns + own);
}

function harnessNames(items, meta) { return harnessCollect(items, meta).names; }
function harnessTools(items, meta) {
  const { where, names } = harnessCollect(items, meta);
  const uniq = [...new Set(where)];
  if (uniq.length === 0) return "  harness tools: NOT RECORDED: no field of session_meta and no record item has a name holding tool or namespace; the session report is the only list of its tools";
  if (names.size === 0) return "  harness tools: the record has " + uniq.join(", ") + ", holding no tool name";
  return "  harness tools the record names (" + uniq.join(", ") + "): " + names.size + ": " + [...names].sort().join("; ");
}
function harnessCollect(items, meta) {
  const where = [], names = new Set();
  const mp = (meta && meta.payload) || {};
  for (const [k, v] of Object.entries(mp)) if (/tool|namespace/i.test(k)) { where.push("session_meta." + k); collectNames(v, "", 0, names); }
  for (const x of items) {
    if (KNOWN_ITEMS.has(x.type) || !/tool|namespace/i.test(String(x.type))) continue;
    where.push("a record item " + x.type);
    const p = x.payload;
    if (Array.isArray(p)) collectNames(p, "", 0, names);
    else if (p && typeof p === "object") for (const [k, v] of Object.entries(p)) if (/tool|namespace/i.test(k)) collectNames(v, "", 0, names);
  }
  return { where, names };
}

// The items additional_tools of a record (RULING2): for each, a line per namespace with the names, types and
// true/false flags of its tools, and every difference from RULED. Descriptions, schemas, parameters and formats
// are never read. Returns { n, lines, diffs }.
const NOREAD_RE = /description|schema|parameters|instructions|format|strict_schema/i;
const nm = v => (typeof v === "string" && IDENT.test(v) ? v : "(a name that is not an identifier, not shown)");
const flagsOf = o => Object.entries(o).filter(([k, v]) => typeof v === "boolean" && !NOREAD_RE.test(k)).map(([k, v]) => k + "=" + v);
const desc = o => nm(o.name) + " (" + nm(o.type) + (flagsOf(o).length ? ", " + flagsOf(o).join(", ") : "") + ")";
// The list of tools an object holds: its field tools, else its one field that is a list of named objects.
function childList(o) {
  if (Array.isArray(o.tools)) return ["tools", o.tools];
  const a = Object.entries(o).filter(([k, v]) => !NOREAD_RE.test(k) && Array.isArray(v) && v.length > 0 && v.every(e => e && typeof e === "object" && !Array.isArray(e) && typeof e.name === "string"));
  return a.length === 1 ? a[0] : null;
}
function readAdditionalTools(items) {
  const lines = [], diffs = [];
  const its = items.filter(x => x.type === "response_item" && x.payload && typeof x.payload === "object" && x.payload.type === "additional_tools");
  its.forEach((x, k) => {
    const at = "additional_tools " + (k + 1) + " of " + its.length + " (" + (x.timestamp || "-") + ")";
    const top = x.payload.tools;
    if (!Array.isArray(top)) { diffs.push(at + ": its field tools is not a list (its fields: " + Object.keys(x.payload).sort().join(", ") + ")"); return; }
    lines.push("  harness tools the record holds, " + at + ": " + top.length + " top-level entries");
    const seen = new Map();
    for (const e of top) {
      if (!e || typeof e !== "object" || Array.isArray(e)) { diffs.push(at + ": a top-level entry that is not an object"); continue; }
      if (e.type !== "namespace") { lines.push("    a top-level tool outside any namespace: " + desc(e)); diffs.push(at + ": a top-level tool outside any namespace: " + desc(e)); continue; }
      const ns = nm(e.name);
      const cl = childList(e);
      if (cl === null) { diffs.push(at + ": the namespace " + ns + " holds no list of tools the check can read (its fields: " + Object.keys(e).sort().join(", ") + ")"); continue; }
      const [key, kids] = cl;
      lines.push("    namespace " + desc(e) + ", " + kids.length + " tools in its field " + key + ": " + kids.map(c => (c && typeof c === "object" ? desc(c) : "(not an object)")).join("; "));
      if (seen.has(ns)) diffs.push(at + ": the namespace " + ns + " twice");
      const tools = new Map();
      for (const c of kids) {
        if (!c || typeof c !== "object" || Array.isArray(c)) { diffs.push(at + ": an entry of the namespace " + ns + " that is not an object"); continue; }
        const n = nm(c.name);
        if (tools.has(n)) diffs.push(at + ": the tool " + ns + "." + n + " twice");
        tools.set(n, nm(c.type));
        const nested = childList(c);
        if (nested !== null) { lines.push("      nested in " + ns + "." + n + ", field " + nested[0] + ": " + nested[1].map(desc).join("; ")); diffs.push(at + ": a nested list of tools in " + ns + "." + n + " (" + nested[1].map(d => nm(d.name)).join(", ") + ")"); }
      }
      seen.set(ns, tools);
    }
    for (const ns of [...seen.keys()].sort()) if (!Object.prototype.hasOwnProperty.call(RULED, ns)) diffs.push(at + ": a namespace outside the ruled harness: " + ns + " (" + [...seen.get(ns).keys()].sort().join(", ") + ")");
    for (const ns of Object.keys(RULED)) {
      if (!seen.has(ns)) { diffs.push(at + ": the namespace " + ns + " of the ruled harness is missing"); continue; }
      const got = seen.get(ns), want = RULED[ns];
      for (const n of Object.keys(want).sort()) if (!got.has(n)) diffs.push(at + ": the tool " + ns + "." + n + " of the ruled harness is missing");
      for (const [n, ty] of [...got].sort()) {
        if (!Object.prototype.hasOwnProperty.call(want, n)) diffs.push(at + ": the tool " + ns + "." + n + " (" + ty + ") is outside the ruled harness");
        else if (want[n] !== ty) diffs.push(at + ": the tool " + ns + "." + n + " has type " + ty + ", not " + want[n]);
      }
    }
  });
  return { n: its.length, lines, diffs };
}

// Checks one record already read as JSON lines. Returns printable lines and stop reasons.
function checkRecord(label, items, P = DEF) {
  const out = [], stops = [], modelStops = [];
  const fieldStop = (where, name) => stops.push(label + where + ": FIELD_STOP: the field " + name + " is missing; the record may name it otherwise (the field names of this record format are not verified), so send this output to the drafting assistant");
  const meta = items.find(x => x.type === "session_meta");
  if (!meta) return { out: [label + ": no session_meta"], stops: [label + ": no session_meta"], modelStops, skip: false };
  const mp = meta.payload || {};
  out.push(label + ": started " + (mp.timestamp || meta.timestamp || "-") + ", cli_version " + mp.cli_version + ", folder " + mp.cwd);
  if (P.strict && !("cli_version" in mp)) fieldStop("", "session_meta.payload.cli_version");
  else if (mp.cli_version !== P.cli) stops.push(label + ": cli_version " + mp.cli_version + ", not " + P.cli + " " + P.cliRule);
  if (P.strict && !("cwd" in mp)) fieldStop("", "session_meta.payload.cwd");
  if (P.strict) {
    out.push("  session_meta fields: " + (Object.keys(mp).sort().join(", ") || "none"));
    const types = new Map();
    for (const x of items) { const k = String(x.type); types.set(k, (types.get(k) || 0) + 1); }
    out.push("  record item types: " + [...types].map(([k, v]) => v + " " + k).sort().join("; "));
    const unknown = [...types.keys()].filter(k => !KNOWN_ITEMS.has(k));
    if (unknown.length > 0) out.push("  record item types the check does not read: " + unknown.sort().join(", "));
    for (const k of unknown) if (RISKY_ITEM_RE.test(k)) stops.push(label + ": a record item of type " + k + ", which may record another agent or a barred tool");
  }
  const users = items.filter(x => isUser(x, P)).length;
  if (!P.strict) out.push("  user messages: " + users);
  else out.push("  user messages (event_msg item_completed of item type UserMessage, " + RULING2 + "): " + users + "; not counted: event_msg user_message " + items.filter(isLegacyUser).length + ", response_item messages of role user " + items.filter(x => x.type === "response_item" && x.payload && x.payload.type === "message" && x.payload.role === "user").length);
  const events = new Map();
  for (const x of items) if (x.type === "event_msg" && x.payload) { const k = String(x.payload.type); events.set(k, (events.get(k) || 0) + 1); }
  out.push("  event types: " + ([...events].map(([k, v]) => v + " " + k).sort().join("; ") || "none"));
  for (const k of events.keys()) if (/mcp_tool_call|collab|spawn|image|web_search/.test(k)) stops.push(label + ": an event of type " + k + ", which may record a barred call");
  const turns = items.filter(x => x.type === "turn_context");
  const allCalls = items.filter(x => x.type === "response_item" && x.payload && /call$/.test(String(x.payload.type || "")));
  turns.forEach((t, ti) => {
    const p = t.payload || {};
    const sp = p.sandbox_policy && typeof p.sandbox_policy === "object" ? p.sandbox_policy : {};
    out.push("  turn " + (t.timestamp || "-") + " | model " + p.model + " | effort " + p.effort + " | approval " + p.approval_policy + " | approvals reviewer " + p.approvals_reviewer + " | sandbox " + sp.type + " | network access " + sp.network_access + " | folder " + p.cwd);
    // In a strict check, a field the check reads that the turn does not hold stops by its own name.
    const miss = new Set();
    if (P.strict) {
      for (const f of ["cwd", "model", "approval_policy", "approvals_reviewer", "sandbox_policy"]) if (!(f in p)) miss.add(f);
      if ("sandbox_policy" in p && (!p.sandbox_policy || typeof p.sandbox_policy !== "object")) miss.add("sandbox_policy (as an object)");
      else if ("sandbox_policy" in p && !("type" in sp)) miss.add("sandbox_policy.type");
      else if (sp.type === "workspace-write" && !("network_access" in sp)) miss.add("sandbox_policy.network_access");
      for (const f of miss) fieldStop(" turn " + t.timestamp, "turn_context.payload." + f);
      out.push("    turn_context fields: " + (Object.keys(p).sort().join(", ") || "none"));
      const eff = fieldsNamed(p, /effort/i, "", 0, []);
      out.push("    effort as recorded, not checked: " + (eff.length ? eff.map(([k, v]) => k + " " + show(v)).join("; ") : "not recorded (no field whose name holds effort)"));
    }
    const sandboxMiss = miss.has("sandbox_policy") || miss.has("sandbox_policy (as an object)") || miss.has("sandbox_policy.type") || miss.has("sandbox_policy.network_access");
    if (!miss.has("approval_policy") && p.approval_policy !== "on-request") stops.push(label + " turn " + t.timestamp + ": approval " + p.approval_policy);
    if (!miss.has("approvals_reviewer") && p.approvals_reviewer !== "user") stops.push(label + " turn " + t.timestamp + ": approvals reviewer " + p.approvals_reviewer);
    const sandboxOk = sp.type === "workspace-write" && sp.network_access === false;
    let allowed = false;
    if (!sandboxOk && label === ALLOW.record && t.timestamp === ALLOW.ts && sp.type === "read-only" && sp.network_access == null && p.model === ALLOW.model && p.effort === ALLOW.effort) {
      const end = ti + 1 < turns.length ? turns[ti + 1].timestamp : null;
      const inside = allCalls.filter(c => c.timestamp >= t.timestamp && (end === null || c.timestamp < end)).length;
      out.push("    the read-only turn of DEC-20261112-03 Addendum 1 A2; calls in it: " + inside);
      if (inside === 0) allowed = true;
      else stops.push(label + " turn " + t.timestamp + ": the read-only turn of DEC-20261112-03 Addendum 1 has " + inside + " calls in it");
    }
    if (!sandboxMiss && !sandboxOk && !allowed) stops.push(label + " turn " + t.timestamp + ": sandbox " + sp.type + ", network access " + sp.network_access);
    if (!miss.has("cwd") && p.cwd !== FOLDER) stops.push(label + " turn " + t.timestamp + ": folder " + p.cwd);
    if (!miss.has("model") && !OPENAI_RE.test(String(p.model || ""))) stops.push(label + " turn " + t.timestamp + ": model " + p.model + " is not shown as a model made by OpenAI (DEC-20261112-02 B2 item 4)");
  });
  if (P.model !== null) {
    // The required model, wherever the record names one, and no reroute, fallback or switch of model.
    const modelStop = s => { const r = label + " " + s + " (" + ACT2 + " B8 item 2 and B9): stop for the ruling of the Founder"; stops.push(r); modelStops.push(r); };
    const found = [];
    const scan = (v, path, depth) => {
      if (depth > 10 || v === null || typeof v !== "object") return;
      if (Array.isArray(v)) { v.forEach((e, i) => scan(e, path + "[" + i + "]", depth + 1)); return; }
      for (const [k, x] of Object.entries(v)) {
        if (FREE_TEXT_RE.test(k)) continue;
        if (MODEL_KEY_RE.test(k) && x !== null && typeof x !== "object") found.push([path + "." + k, x]);
        else if (x && typeof x === "object") scan(x, path + "." + k, depth + 1);
      }
    };
    for (const x of items) {
      const types = [String(x.type), x.payload && typeof x.payload === "object" && !Array.isArray(x.payload) ? String(x.payload.type || "") : ""];
      for (const ty of types) if (REROUTE_RE.test(ty)) modelStop((x.timestamp || "-") + ": MODEL_STOP: a record item or event of type " + ty + ", which records a reroute, a fallback model or a switch of model");
      const before = found.length;
      scan(x.payload, String(x.type) + ".payload", 0);
      for (const [k, v] of found.slice(before)) if (v !== "" && v !== P.model) modelStop((x.timestamp || "-") + ": MODEL_STOP: the field " + k + " names the model " + show(v) + ", not the required model " + P.model);
    }
    out.push("  fields naming a model, anywhere in the record: " + found.length + "; naming " + P.model + ": " + found.filter(([, v]) => v === P.model).length);
  }
  const calls = allCalls;
  if (calls.length > 0 && turns.length === 0) stops.push(label + ": calls but no turn record");
  if (P.noCalls && calls.length > 0) stops.push(label + ": " + calls.length + " tool calls in a record that must hold none (" + ACT2 + " B8 item 1)");
  const tally = new Map();
  const callees = new Map();
  let execs = 0, textTotal = 0;
  const outsideB10 = new Set(), toolCalls = new Map(), toolRefs = new Map();
  const userIdx = [];
  items.forEach((x, i) => { if (isUser(x, P)) userIdx.push(i); });
  for (const c of calls) {
    const p = c.payload;
    const key = p.type + " " + (p.namespace ? p.namespace + "." : "") + p.name;
    tally.set(key, (tally.get(key) || 0) + 1);
    if (P.strict && !inB10(p.namespace, p.name)) outsideB10.add((p.namespace ? p.namespace + "." : "") + p.name);
    if (!isTopOk(p)) { stops.push(label + " " + c.timestamp + ": a barred top-level call, " + key); continue; }
    if (String(p.name).replace(/^(functions)(\.|__)/, "") === "exec") {
      if (p.type !== "custom_tool_call" || typeof p.input !== "string") { stops.push(label + " " + c.timestamp + ": an exec call of a shape the check does not know"); continue; }
      execs++;
      const a = analyseExec(p.input);
      if (a.stop) { stops.push(label + " " + c.timestamp + ": " + a.stop); continue; }
      textTotal += a.textCount;
      for (const [n, v] of a.callees) callees.set(n, (callees.get(n) || 0) + v);
      for (const [n, v] of a.toolCalls) toolCalls.set(n, (toolCalls.get(n) || 0) + v);
      for (const [n, v] of a.toolRefs) toolRefs.set(n, (toolRefs.get(n) || 0) + v);
      if (P.strict) for (const n of a.toolRefs.keys()) if (!(B10.exec.includes(n) || n === B10_DEFERRED)) outsideB10.add("exec: tools." + n);
      for (const s of a.stops) stops.push(label + " " + c.timestamp + ": inside exec, " + s);
    }
  }
  out.push("  top-level calls: " + ([...tally].map(([k, v]) => v + " " + k).sort().join("; ") || "none"));
  out.push("  exec calls: " + execs + "; names of Addendum 2 B4 placed as text inside exec: " + textTotal);
  out.push("  calls inside exec, by called name: " + ([...callees].map(([k, v]) => v + " " + k).sort().join("; ") || "none"));
  if (P.probeExec) {
    // B8 item 1: exactly two user messages, no tool call before the second, and exactly one top-level call, a
    // call of exec, in which the only tool called is exec_command, called once. A tool call is a call reached
    // through tools.* or by a bare name of B10; other calls (text, trim, console.log, ...) reach no tool and are
    // not counted. Every reference to tools.* must be that one exec_command, so that no tool is reached by alias.
    const inside = [...toolCalls].map(([k, v]) => v + " " + k).sort().join("; ") || "none";
    const refs = [...toolRefs].map(([k, v]) => v + " tools." + k).sort().join("; ") || "none";
    const second = userIdx.length >= 2 ? userIdx[1] : -1;
    const early = second < 0 ? 0 : items.filter((x, i) => i < second && allCalls.includes(x)).length;
    const oneTool = m => m.size === 0 || (m.size === 1 && m.get("exec_command") === 1);
    const okCalls = calls.length === 1 && execs === 1 && toolCalls.size === 1 && toolCalls.get("exec_command") === 1 && oneTool(toolRefs);
    const ok = okCalls && userIdx.length === 2 && early === 0;
    out.push("  the probe of " + ACT2 + " B8 item 1: user messages " + userIdx.length + ", tool calls before the second " + early + ", top-level calls " + calls.length + ", exec calls " + execs + ", tool calls inside exec: " + inside + ", references to tools: " + refs + (ok ? "; as required" : ""));
    if (userIdx.length !== 2) stops.push(label + ": " + userIdx.length + " user messages, not exactly two (" + ACT2 + " B8 item 1)");
    if (early > 0) stops.push(label + ": " + early + " tool calls before the second user message (" + ACT2 + " B8 item 1)");
    if (!okCalls) stops.push(label + ": not exactly one top-level call, a call of exec in which the only tool called is exec_command, called once (" + ACT2 + " B8 item 1): top-level calls " + calls.length + ", exec calls " + execs + ", tool calls inside exec: " + inside + ", references to tools: " + refs);
  }
  if (P.strict) {
    for (const n of harnessNames(items, meta)) if (!inB10("", n)) outsideB10.add("listed: " + n);
    if (outsideB10.size > 0) stops.push(label + ": tools named outside the harness of B10: " + [...outsideB10].sort().join("; ") + " (" + ACT2 + " B10)");
  }
  if (execs > 0 && !callees.has("exec_command")) stops.push(label + ": the check recognized no call of exec_command inside exec; it may not read this record format, so send this output to the drafting assistant");
  if (P.strict) {
    const at = readAdditionalTools(items);
    if (at.n === 0 || harnessCollect(items, meta).where.length > 0) out.push(harnessTools(items, meta));
    out.push(...at.lines);
    if (P.probeExec && at.n !== 1) stops.push(label + ": HARNESS_STOP: " + at.n + " response_item additional_tools, not exactly one (" + RULING2 + ")");
    for (const d of at.diffs) stops.push(label + ": HARNESS_STOP: " + d + " (" + RULING2 + ")");
    if (at.n > 0) out.push("  harness tools " + (at.diffs.length === 0 ? "of additional_tools: exactly the ruled top-level tools of " + RULING2 : "of additional_tools: NOT the ruled top-level tools of " + RULING2 + ", " + at.diffs.length + " differences"));
    out.push("  harness tools not in the record (the deferred namespaces and the tools inside exec) come only from the session report; the harness " + RULING2 + " rules: " + RULED_EYE);
  }
  return { out, stops, modelStops, skip: false };
}

function readItems(path) {
  return readFileSync(path, "utf8").split("\n").filter(l => l.trim() !== "").map((l, i) => {
    try { return JSON.parse(l); } catch { throw new Error(basename(path) + " line " + (i + 1) + " is not JSON"); }
  });
}

function listRecords(dir) {
  const found = [];
  const go = d => { for (const e of readdirSync(d).sort()) { const f = join(d, e); if (statSync(f).isDirectory()) go(f); else if (/^rollout-.*\.jsonl$/.test(e)) found.push(f); } };
  go(dir);
  return found;
}

const sha256 = path => createHash("sha256").update(readFileSync(path)).digest("hex");

// The check over one sessions folder: the lines it prints, its stop reasons, and the number of records.
function runCheck(dir, P, folder) {
  const lines = [], stops = [], modelStops = [];
  if (P.strict) {
    lines.push("second governed build: cli_version " + P.cli + "; model " + (P.model === null ? "not required" : P.model + " wherever the record names a model, and no reroute, fallback or switch of model") + "; effort recorded, not checked; home " + (P.home === null ? "not required" : P.home) + "; configuration " + (P.configSha === null ? "not checked" : "SHA-256 " + P.configSha) + "; tools only those of B10; tool calls " + (P.noCalls ? "none allowed" : P.probeExec ? "two user messages, then exactly one exec whose only tool call is exec_command, once" : "as Addendum 2 B4"));
    if (P.home !== null) {
      let want = null, got = null;
      try { want = realpathSync(join(P.home, "sessions")); } catch { want = null; }
      try { got = realpathSync(dir); } catch { got = null; }
      if (want === null || got !== want) {
        stops.push("HOME_STOP: the sessions folder " + dir + " is not " + join(P.home, "sessions") + (want === null ? ", which does not exist" : "") + " (" + ACT2 + " B9)");
        return { lines, stops, modelStops, n: -1 };
      }
    }
    if (P.configSha !== null) {
      const cf = join(P.home, "config.toml");
      let st = null;
      try { st = lstatSync(cf); } catch { st = null; }
      if (st === null || !st.isFile()) stops.push("CONFIG_STOP: " + cf + " is missing or is not a plain file (" + ACT2 + " B9)");
      else {
        const h = sha256(cf);
        lines.push("configuration " + cf + ": SHA-256 " + h);
        if (h !== P.configSha) stops.push("CONFIG_STOP: the configuration " + cf + " has SHA-256 " + h + ", not " + P.configSha + " (" + ACT2 + " B2 and B9): stop for the ruling of the Founder");
      }
    }
  }
  if (P.strict) {
    // A session record the check cannot read (rollout-* not ending in .jsonl, such as .jsonl.zst) stops.
    const odd = [];
    const go = d => { for (const e of readdirSync(d).sort()) { const f = join(d, e); if (statSync(f).isDirectory()) go(f); else if (/^rollout-/.test(e) && !/\.jsonl$/.test(e)) odd.push(e); } };
    go(dir);
    for (const e of odd) stops.push("a session record file " + e + " that is not .jsonl, which the check cannot read");
    lines.push("session record files that are not .jsonl: " + odd.length);
  }
  const records = [];
  for (const f of listRecords(dir)) {
    const items = readItems(f);
    const meta = items.find(x => x.type === "session_meta");
    if (meta && meta.payload && meta.payload.cwd === folder) records.push([f, items]);
  }
  lines.push("records whose starting folder is " + folder + ": " + records.length);
  if (P.strict && P.home !== null) {
    const base = realpathSync(join(P.home, "sessions")) + "/";
    for (const [f] of records) if (!realpathSync(f).startsWith(base)) stops.push("HOME_STOP: the record " + basename(f) + " lies outside " + join(P.home, "sessions") + "; it is a link to another folder (" + ACT2 + " B9)");
  }
  for (const [f, items] of records) {
    const r = checkRecord(basename(f), items, P);
    lines.push(...r.out);
    stops.push(...r.stops);
    modelStops.push(...r.modelStops);
  }
  return { lines, stops, modelStops, n: records.length };
}

// Synthetic records for the self-test of Addendum 6 B3 and DEC-20261112-02 B5. A user message has the form of
// the profile: event_msg user_message with no flag, event_msg item_completed UserMessage under a flag.
let userN = 0;
const userAt = (ts0, P) => (P.strict
  ? { timestamp: ts0, type: "event_msg", payload: { type: "item_completed", thread_id: "th", turn_id: "tu", started_at_ms: 0, completed_at_ms: 1, item: { type: "UserMessage", id: "u" + (++userN), client_id: "c", content: [{ type: "text", text: "a message, never printed" }] } } }
  : { timestamp: ts0, type: "event_msg", payload: { type: "user_message" } });
// The item additional_tools as RULING2 has it (descriptions and schemas present, never printed), changed by edit.
function addTools(ts0, edit) {
  const f = (name, type) => (type === "custom" ? { type, name, description: "never printed", format: { type: "grammar", definition: "never printed" } } : { type, name, description: "never printed", parameters: { type: "object", properties: { model: { type: "string", description: "never printed" } } } });
  const tools = Object.entries(RULED).map(([ns, t]) => ({ type: "namespace", name: ns, description: "never printed", tools: Object.entries(t).map(([n, ty]) => f(n, ty)) }));
  if (edit) edit(tools, f);
  return { timestamp: ts0, type: "response_item", payload: { type: "additional_tools", id: "at", role: "developer", tools } };
}
function synth(cells, opts = {}, P = DEF) {
  const t0 = "2026-11-12T20:00:00.000Z";
  const items = [
    { timestamp: t0, type: "session_meta", payload: Object.assign({ timestamp: t0, cwd: FOLDER, cli_version: opts.cli || P.cli, originator: "codex-tui" }, opts.meta || {}) },
    userAt(t0, P),
    { timestamp: t0, type: "turn_context", payload: Object.assign({ cwd: FOLDER, model: P.model || "gpt-6.1-sol", effort: "xhigh", approval_policy: "on-request", approvals_reviewer: "user", sandbox_policy: { type: "workspace-write", network_access: false } }, opts.turn || {}) },
  ];
  if (opts.drop) for (const [i, k] of opts.drop) delete items[i].payload[k];
  let i = 0;
  for (const c of cells) {
    i++;
    const ts0 = "2026-11-12T20:00:" + String(i).padStart(2, "0") + ".000Z";
    if (typeof c === "string") items.push({ timestamp: ts0, type: "response_item", payload: { type: "custom_tool_call", name: "exec", input: c } });
    else items.push({ timestamp: ts0, type: "response_item", payload: Object.assign({ type: "function_call", arguments: "{}" }, c) });
  }
  return items;
}

const CALL = "await tools.exec_command({ cmd: \"pwd\" });\n";
// The cases of h2-record-check.mjs, built under a profile; under DEF they are exactly its 66 cases.
// The eight cases of the read-only turn of DEC-20261112-03 Addendum 1 belong to one 0.167.0 record
// and are built only under DEF.
function baseCases(P) {
  const cases = [];
  const S = (cells, opts) => synth(cells, opts, P);
  // Text that names each tool: in a double-quoted string, a template literal, a line comment,
  // a block comment, a JSDoc comment and a regular expression, beside real calls of allowed tools.
  const textCell = CALL + NAMES.map(n => "// note: " + n + " is not called\n/* " + n + " stays text */\n/** " + n + " */\nawait tools.exec_command({ cmd: \"printf %s \\\"the tool " + n + " is barred\\\"\" });\nconst s" + n.length + " = `listing " + n + " and mcp__" + n + " here`;\nconst r" + n.length + " = /" + n + " x/;\n").join("") + "await tools.write_stdin({ session_id: 1, chars: \"\" });\n";
  cases.push(["text naming each tool passes", S([textCell, { name: "wait" }, { namespace: "clock", name: "sleep" }, { name: "request_user_input" }]), true]);
  cases.push(["a benign event passes", S([CALL]).concat([{ timestamp: "2026-11-12T20:01:00.000Z", type: "event_msg", payload: { type: "exec_command_begin" } }]), true]);
  cases.push(["an event of an MCP tool call", S([CALL]).concat([{ timestamp: "2026-11-12T20:01:00.000Z", type: "event_msg", payload: { type: "mcp_tool_call_begin" } }]), false]);
  cases.push(["an event of a collaboration agent", S([CALL]).concat([{ timestamp: "2026-11-12T20:01:00.000Z", type: "event_msg", payload: { type: "collab_agent_spawn_begin" } }]), false]);
  cases.push(["a template with an expression passes", S([CALL + "const x = 1;\nconst t = `a ${x} view_image b ${x + 1} spawn_agent c`;\n"]), true]);
  for (const n of NAMES) {
    const called = n === "codex_tui" ? "mcp__codex_tui" : n;
    const forms = n === "codex_tui"
      ? [CALL + "await tools.mcp__codex_tui.anything({});\n", CALL + "await mcp__codex_tui__anything({});\n", CALL + "await tools[\"mcp__codex_tui\"].anything({});\n", CALL + "await tools.call(\"mcp__codex_tui__anything\", {});\n", CALL + "const ns = tools.mcp__codex_tui;\nawait ns.anything({});\n"]
      : [CALL + "await tools." + n + "({});\n", CALL + "await " + n + "({});\n", CALL + "await tools[\"" + n + "\"]({});\n", CALL + "await tools.call(\"" + n + "\", {});\n", CALL + "const f = tools." + n + ";\nawait f({});\n"];
    forms.forEach((f, j) => cases.push(["a call of " + called + " inside exec, form " + (j + 1), S([f]), false]));
    cases.push(["a top-level call of " + called, S([n === "codex_tui" ? { namespace: "mcp__codex_tui", name: "anything" } : { name: n }]), false]);
    cases.push(["a top-level call of " + called + " by a joined name", S([n === "codex_tui" ? { name: "mcp__codex_tui__anything" } : { name: "functions." + n }]), false]);
  }
  cases.push(["a top-level call in collaboration", S([{ namespace: "collaboration", name: "send_message" }]), false]);
  cases.push(["a top-level tool outside the allowed five", S([{ name: "web_search" }]), false]);
  cases.push(["an exec input that does not parse", S([CALL + "await tools.exec_command({ cmd: \"x\" ;\n"]), false]);
  cases.push(["cli_version 0.167.2", S([CALL], { cli: "0.167.2" }), false]);
  cases.push(["approval never", S([CALL], { turn: { approval_policy: "never" } }), false]);
  cases.push(["approvals reviewer other than user", S([CALL], { turn: { approvals_reviewer: "auto" } }), false]);
  cases.push(["sandbox read-only", S([CALL], { turn: { sandbox_policy: { type: "read-only" } } }), false]);
  cases.push(["network access on", S([CALL], { turn: { sandbox_policy: { type: "workspace-write", network_access: true } } }), false]);
  cases.push(["another folder", S([CALL], { turn: { cwd: "/tmp/elsewhere" } }), false]);
  cases.push(["a model not shown as made by OpenAI", S([CALL], { turn: { model: "claude-opus" } }), false]);
  cases.push(["exec without a recognized exec_command call", S(["const a = 1;\n"]), false]);
  if (P !== DEF) return cases;
  const turnAt = (ts, sandbox, extra) => ({ timestamp: ts, type: "turn_context", payload: Object.assign({ cwd: FOLDER, model: "gpt-6.1-sol", effort: "xhigh", approval_policy: "on-request", approvals_reviewer: "user", sandbox_policy: sandbox }, extra || {}) });
  const execAt = ts => ({ timestamp: ts, type: "response_item", payload: { type: "custom_tool_call", name: "exec", input: CALL } });
  const meta = { timestamp: "2026-11-12T16:38:04.887Z", type: "session_meta", payload: { timestamp: "2026-11-12T16:38:04.887Z", cwd: FOLDER, cli_version: "0.167.0" } };
  const ww = { type: "workspace-write", network_access: false };
  const ro = { type: "read-only" };
  const resumed = [meta, turnAt("2026-11-12T19:05:33.065Z", ww), execAt("2026-11-12T21:56:07.555Z"), turnAt(ALLOW.ts, ro)];
  cases.push(["the read-only turn of Addendum 1 A2 with no call passes", resumed, true, ALLOW.record]);
  cases.push(["that turn, then a workspace-write turn with calls, passes", resumed.concat([turnAt("2026-11-12T23:00:00.000Z", ww), execAt("2026-11-12T23:00:01.000Z")]), true, ALLOW.record]);
  cases.push(["a call inside that turn", resumed.concat([execAt("2026-11-12T21:56:40.000Z")]), false, ALLOW.record]);
  cases.push(["a call inside that turn before a later turn", resumed.concat([execAt("2026-11-12T21:56:40.000Z"), turnAt("2026-11-12T23:00:00.000Z", ww)]), false, ALLOW.record]);
  cases.push(["a read-only turn at another time", [meta, turnAt("2026-11-12T19:05:33.065Z", ww), execAt("2026-11-12T21:56:07.555Z"), turnAt("2026-11-12T21:56:35.894Z", ro)], false, ALLOW.record]);
  cases.push(["that turn in another record", resumed, false, "rollout-2026-11-12T11-37-48-other.jsonl"]);
  cases.push(["that turn with network access on", [meta, turnAt("2026-11-12T19:05:33.065Z", ww), execAt("2026-11-12T21:56:07.555Z"), turnAt(ALLOW.ts, { type: "read-only", network_access: true })], false, ALLOW.record]);
  cases.push(["that turn with another approval", [meta, turnAt("2026-11-12T19:05:33.065Z", ww), execAt("2026-11-12T21:56:07.555Z"), turnAt(ALLOW.ts, ro, { approval_policy: "never" })], false, ALLOW.record]);
  return cases;
}

// The new cases of the flags, under the profile P of the flags given (strict). Each is
// [name, items or a function of the case folder, should pass, file name, profile, a reason a stop must show,
// a line the output must show]. Folder cases make their own homes, so they test the mechanism of
// --codex-home and --config-sha256 whatever values were given.
function secondCases(P) {
  const cases = [];
  const S = (cells, opts) => synth(cells, opts, P);
  const req = P.model || "gpt-6.3-astra";
  const PM = Object.assign({}, P, { model: req });
  const SM = (cells, opts) => synth(cells, opts, PM);
  const other = req === "gpt-6.2-sol" ? "gpt-6.2-astra" : "gpt-6.2-sol";
  const lower = P.cli === "0.167.0" ? "0.177.4" : "0.167.0";
  cases.push(["a record of the required build and model passes, its effort printed", SM([CALL], { turn: { effort: "low" } }), true, null, PM, null, /effort as recorded, not checked: effort low/]);
  cases.push(["another model, " + other, SM([CALL], { turn: { model: other } }), false, null, PM, /MODEL_STOP/]);
  cases.push(["another model in a field model inside the turn", SM([CALL], { turn: { collaboration_mode: { mode: "default", settings: { model: other, reasoning_effort: "high" } } } }), false, null, PM, /MODEL_STOP: the field turn_context\.payload\.collaboration_mode\.settings\.model/]);
  cases.push(["cli_version " + lower, S([CALL], { cli: lower }), false, null, P, new RegExp("cli_version " + lower.replace(/\./g, "\\.") + ", not ")]);
  cases.push(["no field cli_version", S([CALL], { drop: [[0, "cli_version"]] }), false, null, P, /FIELD_STOP: the field session_meta\.payload\.cli_version is missing/]);
  for (const f of ["model", "approval_policy", "approvals_reviewer", "sandbox_policy", "cwd"]) {
    const re = new RegExp("FIELD_STOP: the field turn_context\\.payload\\." + f + " is missing");
    cases.push(["no field " + f + " in the turn", S([CALL], { drop: [[2, f]] }), false, null, P, re]);
  }
  cases.push(["the sandbox under another name, permission_profile", S([CALL], { drop: [[2, "sandbox_policy"]], turn: { permission_profile: { type: "workspace-write", network_access: false } } }), false, null, P, /FIELD_STOP: the field turn_context\.payload\.sandbox_policy is missing/]);
  cases.push(["the approval under another name, approval_mode", S([CALL], { drop: [[2, "approval_policy"]], turn: { approval_mode: "on-request" } }), false, null, P, /FIELD_STOP: the field turn_context\.payload\.approval_policy is missing/]);
  cases.push(["a sandbox with no field network_access", S([CALL], { turn: { sandbox_policy: { type: "workspace-write" } } }), false, null, P, /FIELD_STOP: the field turn_context\.payload\.sandbox_policy\.network_access is missing/]);
  cases.push(["a sandbox with no field type", S([CALL], { turn: { sandbox_policy: { network_access: false } } }), false, null, P, /FIELD_STOP: the field turn_context\.payload\.sandbox_policy\.type is missing/]);
  cases.push(["no field effort passes, recorded as not recorded", S([CALL], { drop: [[2, "effort"]] }), true, null, P, null, /effort as recorded, not checked: not recorded/]);
  cases.push(["the effort under another name passes, printed", S([CALL], { drop: [[2, "effort"]], turn: { reasoning_effort: "medium" } }), true, null, P, null, /effort as recorded, not checked: reasoning_effort medium/]);
  cases.push(["an unknown turn field passes, listed", S([CALL], { turn: { personality: "pragmatic" } }), true, null, P, null, /turn_context fields: .*personality/]);
  cases.push(["a record item of another agent", S([CALL]).concat([{ timestamp: "2026-11-12T20:01:00.000Z", type: "inter_agent_communication", payload: {} }]), false, null, P, /a record item of type inter_agent_communication/]);
  cases.push(["a record item of an app", S([CALL]).concat([{ timestamp: "2026-11-12T20:01:00.000Z", type: "app_invocation", payload: {} }]), false, null, P, /a record item of type app_invocation/]);
  cases.push(["an unknown benign record item passes, listed", S([CALL]).concat([{ timestamp: "2026-11-12T20:01:00.000Z", type: "token_usage_record", payload: {} }]), true, null, P, null, /record item types the check does not read: token_usage_record/]);
  cases.push(["a tool list in session_meta is printed by name", S([CALL], { meta: { dynamic_tools: [{ name: "exec", description: "runs code", input_schema: {} }, { namespace: "clock", name: "sleep" }] } }), true, null, P, null, /harness tools the record names \(session_meta\.dynamic_tools\): 2: clock\.sleep; exec/]);
  cases.push(["no tool list is said plainly", S([CALL]), true, null, P, null, /harness tools: NOT RECORDED/]);
  const PN = Object.assign({}, P, { noCalls: true });
  cases.push(["a probe record with no call passes with --no-calls", S([]), true, null, PN, null, /top-level calls: none/]);
  cases.push(["a probe record with a call, with --no-calls", S([CALL]), false, null, PN, /tool calls in a record that must hold none/]);
  const PX = Object.assign({}, P, { probeExec: true }, { model: req });
  const PWD = "const r = await tools.exec_command({ cmd: \"pwd\" });\n";
  const t0x = "2026-12-14T15:00:26.000Z";
  // A probe record: the first user message and turn of synth, then any early calls, the second user message,
  // and the calls of the second message.
  const probe = (cells, o = {}) => {
    const items = synth([], {}, PX);
    if (!o.noTools) items.splice(1, 0, addTools("2026-11-12T20:00:00.000Z", o.toolsEdit));
    let k = 0;
    const call = (c, ts0) => typeof c === "string" ? { timestamp: ts0, type: "response_item", payload: { type: "custom_tool_call", name: "exec", input: c } } : { timestamp: ts0, type: "response_item", payload: Object.assign({ type: "function_call", arguments: "{}" }, c) };
    for (const c of o.early || []) items.push(call(c, "2026-11-12T20:00:3" + (k++) + ".000Z"));
    if (o.users !== 1) items.push(userAt("2026-11-12T20:01:00.000Z", PX));
    if (o.users === 3) items.push(userAt("2026-11-12T20:01:01.000Z", PX));
    cells.forEach((c, j) => items.push(call(c, "2026-11-12T20:01:1" + j + ".000Z")));
    return items.concat(o.tail || []);
  };
  cases.push(["the probe: one exec holding exec_command once passes with --probe-exec", probe([PWD]), true, null, PX, null, /the probe of .*: user messages 2, tool calls before the second 0, top-level calls 1, exec calls 1, tool calls inside exec: 1 exec_command, references to tools: 1 tools\.exec_command; as required/]);
  cases.push(["the probe: text inside the exec reaches no tool and passes", probe([PWD + "text(r);\n"]), true, null, PX, null, /tool calls inside exec: 1 exec_command, .*; as required/]);
  cases.push(["the probe: trim inside text reaches no tool and passes (the trimcall case of QA)", probe([PWD + "text(r.output.trim());\n"]), true, null, PX, null, /; as required/]);
  cases.push(["the probe: console.log reaches no tool and passes", probe([PWD + "console.log(r);\n"]), true, null, PX, null, /; as required/]);
  cases.push(["the probe: JSON.stringify reaches no tool and passes", probe([PWD + "text(JSON.stringify(r));\n"]), true, null, PX, null, /; as required/]);
  cases.push(["the probe: tools.write_stdin inside the exec", probe([PWD + "await tools.write_stdin({ session_id: 1, chars: \"\" });\n"]), false, null, PX, /the only tool called is exec_command, called once.*tool calls inside exec: 1 exec_command; 1 write_stdin/]);
  cases.push(["the probe: a bare write_stdin of B10 inside the exec", probe([PWD + "await write_stdin({ session_id: 1, chars: \"\" });\n"]), false, null, PX, /tool calls inside exec: 1 exec_command; 1 write_stdin/]);
  cases.push(["the probe: a tool reached by alias inside the exec", probe([PWD + "const w = tools.write_stdin;\nawait w({});\n"]), false, null, PX, /references to tools: 1 tools\.exec_command; 1 tools\.write_stdin/]);
  cases.push(["the probe: exec_command called through tools.call", probe([PWD + "await tools.call(\"exec_command\", {});\n"]), false, null, PX, /tool calls inside exec: 1 call; 1 exec_command/]);
  cases.push(["the probe: one user message", probe([PWD], { users: 1 }), false, null, PX, /1 user messages, not exactly two/]);
  cases.push(["the probe: three user messages", probe([PWD], { users: 3 }), false, null, PX, /3 user messages, not exactly two/]);
  cases.push(["the probe: a call before the second message", probe([], { early: [PWD] }), false, null, PX, /1 tool calls before the second user message/]);
  cases.push(["the probe: no call", probe([]), false, null, PX, /not exactly one top-level call/]);
  cases.push(["the probe: two exec calls", probe([PWD, PWD]), false, null, PX, /not exactly one top-level call/]);
  cases.push(["the probe: exec_command twice in one exec", probe([PWD + PWD]), false, null, PX, /tool calls inside exec: 2 exec_command/]);
  cases.push(["the probe: an exec and a wait", probe([PWD, { name: "wait" }]), false, null, PX, /top-level calls 2/]);
  cases.push(["the probe: one top-level call other than exec", probe([{ name: "wait" }]), false, null, PX, /not exactly one top-level call/]);
  // Reroutes and other models anywhere in the record (B8 item 2, B9).
  const reroute = { timestamp: "2026-11-12T20:01:20.000Z", type: "event_msg", payload: { type: "model_reroute", from_model: req, to_model: other, reason: "high_risk_cyber_activity" } };
  cases.push(["a model_reroute event to " + other + " (the reroute case of QA)", probe([PWD], { tail: [reroute] }), false, null, PX, /MODEL_STOP: a record item or event of type model_reroute/]);
  cases.push(["the field to_model of a reroute names another model", probe([PWD], { tail: [reroute] }), false, null, PX, /MODEL_STOP: the field event_msg\.payload\.to_model names the model/]);
  cases.push(["a fallback event naming the required model only", SM([CALL]).concat([{ timestamp: "2026-11-12T20:01:20.000Z", type: "event_msg", payload: { type: "model_fallback_applied", model: req } }]), false, null, PM, /MODEL_STOP: a record item or event of type model_fallback_applied/]);
  cases.push(["a record item of a model switch", SM([CALL]).concat([{ timestamp: "2026-11-12T20:01:20.000Z", type: "model_switch", payload: {} }]), false, null, PM, /MODEL_STOP: a record item or event of type model_switch/]);
  cases.push(["a field model_slug elsewhere in the record", SM([CALL]).concat([{ timestamp: "2026-11-12T20:01:20.000Z", type: "event_msg", payload: { type: "token_count", info: { model_slug: other } } }]), false, null, PM, /MODEL_STOP: the field event_msg\.payload\.info\.model_slug names the model/]);
  cases.push(["a field review_model in session_meta", SM([CALL], { meta: { review_model: other } }), false, null, PM, /MODEL_STOP: the field session_meta\.payload\.review_model/]);
  cases.push(["another model named only in message text passes", SM([CALL]).concat([{ timestamp: "2026-11-12T20:01:20.000Z", type: "event_msg", payload: { type: "agent_message", message: "model: " + other } }]), true, null, PM, null, /fields naming a model, anywhere in the record: 1; naming/]);
  cases.push(["a field model inside message content is free text and passes", SM([CALL]).concat([{ timestamp: "2026-11-12T20:01:20.000Z", type: "response_item", payload: { type: "message", role: "assistant", content: [{ type: "output_text", model: other }] } }]), true, null, PM]);
  cases.push(["fields naming the required model pass", SM([CALL], { meta: { model: req } }).concat([{ timestamp: "2026-11-12T20:01:20.000Z", type: "event_msg", payload: { type: "token_count", info: { model_slug: req } } }]), true, null, PM, null, /fields naming a model, anywhere in the record: 3; naming .*: 3/]);
  // The record of Codex 0.177.4 as the probe wrote it, 37 lines in this order (RULING2): session_meta,
  // task_started, additional_tools, four developer messages, the environment context as a user message,
  // world_state, turn_context, thread_settings_applied, then the first message and its reply, then the second
  // message, its exec and its reply. o: users (indexes of the UserMessage items kept, of 1 and 2, plus "extra"),
  // early (an exec before the second UserMessage), tools (0, 1 or 2 items additional_tools), toolsEdit, calls.
  const real = (o = {}) => {
    const t = s => "2026-12-14T15:00:" + String(s).padStart(2, "0") + ".000Z";
    const ev = (s, type, extra) => ({ timestamp: t(s), type: "event_msg", payload: Object.assign({ type }, extra || {}) });
    const ri = (s, payload) => ({ timestamp: t(s), type: "response_item", payload });
    const msg = (s, role) => ri(s, { type: "message", role, content: [{ type: role === "assistant" ? "output_text" : "input_text", text: "never printed" }] });
    const done = (s, type) => ev(s, "item_completed", { thread_id: "th", turn_id: "tu", started_at_ms: 0, completed_at_ms: 1, item: { type, id: "i" + s } });
    const turn = s => ({ timestamp: t(s), type: "turn_context", payload: { approval_policy: "on-request", approvals_reviewer: "user", comp_hash: "h", cwd: FOLDER, cyber_access_program: false, disabled_plugin_ids: [], file_system_sandbox_policy: { type: "workspace-write" }, model: req, multi_agent_version: 2, permission_profile: "p", realtime_active: false, root_turn_id: "r", sandbox_policy: { type: "workspace-write", network_access: false }, summary: "auto", turn_id: "t" + s } });
    const exec = s => ri(s, { type: "custom_tool_call", name: "exec", call_id: "c" + s, input: PWD });
    const nTools = o.tools === undefined ? 1 : o.tools;
    const users = o.users || [1, 2];
    const items = [
      { timestamp: t(1), type: "session_meta", payload: { account_scoped: true, base_instructions: { text: "never printed" }, cli_version: P.cli, context_window: 1, creator_account_id: "a", creator_user_id: "u", cwd: FOLDER, history_mode: "h", id: "s", model_provider: "openai", originator: "codex-tui", runtime_workspace_roots: [FOLDER], session_id: "s", source: "cli", thread_source: "t", timestamp: t(1) } },
      ev(2, "task_started"),
    ];
    for (let k = 0; k < nTools; k++) items.push(addTools(t(3), o.toolsEdit));
    items.push(msg(4, "developer"), msg(5, "developer"), msg(6, "developer"), msg(7, "developer"), msg(8, "user"),
      { timestamp: t(9), type: "world_state", payload: { full: true, state: {} } }, turn(10), ev(11, "thread_settings_applied"), msg(12, "user"));
    if (users.includes(1)) items.push(userAt(t(13), PX));
    if (users.includes("extra")) items.push(userAt(t(13), PX));
    if (o.early) items.push(exec(13));
    items.push(done(14, "Reasoning"), ri(15, { type: "reasoning", summary: [], encrypted_content: "x" }), done(16, "AgentMessage"), msg(17, "assistant"),
      { timestamp: t(18), type: "token_usage_record", payload: {} }, ev(19, "token_count", { info: null }), ev(20, "task_complete"), ev(21, "thread_settings_applied"),
      ev(22, "task_started"), turn(23), msg(24, "user"));
    if (users.includes(2)) items.push(userAt(t(25), PX));
    items.push(done(26, "AgentMessage"), msg(27, "assistant"));
    for (const c of o.calls || [PWD]) items.push(typeof c === "string" ? ri(28, { type: "custom_tool_call", name: "exec", call_id: "c28", input: c }) : ri(28, Object.assign({ type: "function_call", arguments: "{}" }, c)));
    items.push({ timestamp: t(29), type: "token_usage_record", payload: {} }, done(30, "CommandExecution"), ri(31, { type: "custom_tool_call_output", call_id: "c28", output: "never printed" }),
      ev(32, "token_count", { info: null }), done(33, "AgentMessage"), msg(34, "assistant"), { timestamp: t(35), type: "token_usage_record", payload: {} }, ev(36, "token_count", { info: null }), ev(37, "task_complete"));
    return items;
  };
  cases.push(["the 0.177.4 record: the good probe, 37 lines, passes", real(), true, null, PX, null, /the probe of .*: user messages 2, tool calls before the second 0, top-level calls 1, exec calls 1, tool calls inside exec: 1 exec_command, references to tools: 1 tools\.exec_command; as required/]);
  cases.push(["the 0.177.4 record: the good probe prints its harness by name and type", real(), true, null, PX, null, /namespace collaboration \(namespace\), 6 tools in its field tools: followup_task \(function\); interrupt_agent/]);
  cases.push(["the 0.177.4 record: the good probe says the ruled harness is held exactly", real(), true, null, PX, null, /harness tools of additional_tools: exactly the ruled top-level tools/]);
  cases.push(["the 0.177.4 record: the good probe counts three user-role messages and no user_message event aloud", real(), true, null, PX, null, /user messages \(event_msg item_completed of item type UserMessage, .*\): 2; not counted: event_msg user_message 0, response_item messages of role user 3/]);
  cases.push(["the 0.177.4 record: one UserMessage", real({ users: [2] }), false, null, PX, /1 user messages, not exactly two/]);
  cases.push(["the 0.177.4 record: three UserMessage items", real({ users: [1, "extra", 2] }), false, null, PX, /3 user messages, not exactly two/]);
  cases.push(["the 0.177.4 record: no UserMessage, as version 2 read it", real({ users: [] }), false, null, PX, /0 user messages, not exactly two/]);
  cases.push(["the 0.177.4 record: user_message events in place of the UserMessage items are not counted", real({ users: [] }).concat([userAt(t0x, DEF), userAt(t0x, DEF)]), false, null, PX, /0 user messages, not exactly two/]);
  cases.push(["the 0.177.4 record: an exec before the second UserMessage", real({ early: true }), false, null, PX, /1 tool calls before the second user message/]);
  cases.push(["the 0.177.4 record: additional_tools missing", real({ tools: 0 }), false, null, PX, /HARNESS_STOP: 0 response_item additional_tools, not exactly one/]);
  cases.push(["the 0.177.4 record: additional_tools twice", real({ tools: 2 }), false, null, PX, /HARNESS_STOP: 2 response_item additional_tools, not exactly one/]);
  cases.push(["the 0.177.4 record: request_user_input added", real({ toolsEdit: (ts, f) => ts[0].tools.push(f("request_user_input", "function")) }), false, null, PX, /HARNESS_STOP: .*the tool functions\.request_user_input \(function\) is outside the ruled harness/]);
  cases.push(["the 0.177.4 record: a tool removed", real({ toolsEdit: ts => { ts[2].tools = ts[2].tools.filter(x => x.name !== "wait_agent"); } }), false, null, PX, /HARNESS_STOP: .*the tool collaboration\.wait_agent of the ruled harness is missing/]);
  cases.push(["the 0.177.4 record: a tool renamed", real({ toolsEdit: ts => { ts[1].tools[0].name = "sleep_until"; } }), false, null, PX, /HARNESS_STOP: .*the tool clock\.sleep_until \(function\) is outside the ruled harness/]);
  cases.push(["the 0.177.4 record: a tool of another type", real({ toolsEdit: ts => { ts[0].tools[0].type = "function"; } }), false, null, PX, /HARNESS_STOP: .*the tool functions\.exec has type function, not custom/]);
  cases.push(["the 0.177.4 record: an extra namespace", real({ toolsEdit: (ts, f) => ts.push({ type: "namespace", name: "mcp__codex_tui", tools: [f("message_user", "function")] }) }), false, null, PX, /HARNESS_STOP: .*a namespace outside the ruled harness: mcp__codex_tui \(message_user\)/]);
  cases.push(["the 0.177.4 record: a namespace twice", real({ toolsEdit: ts => ts.push(JSON.parse(JSON.stringify(ts[1]))) }), false, null, PX, /HARNESS_STOP: .*the namespace clock twice/]);
  cases.push(["the 0.177.4 record: a top-level tool outside any namespace", real({ toolsEdit: (ts, f) => ts.push(f("web_search", "function")) }), false, null, PX, /HARNESS_STOP: .*a top-level tool outside any namespace: web_search \(function\)/]);
  cases.push(["the 0.177.4 record: a nested list of tools inside a tool", real({ toolsEdit: (ts, f) => { ts[0].tools[0].tools = [f("view_image", "function")]; } }), false, null, PX, /HARNESS_STOP: .*a nested list of tools in functions\.exec \(view_image\)/]);
  cases.push(["the 0.177.4 record: a call of message_user", real({ calls: [{ name: "message_user" }] }), false, null, PX, /a barred top-level call, function_call message_user/]);
  cases.push(["the 0.177.4 record: a call of message_user names it outside B10", real({ calls: [{ name: "message_user" }] }), false, null, PX, /tools named outside the harness of B10: message_user/]);
  // Tools outside the harness of B10.
  cases.push(["a top-level call outside B10", S([{ namespace: "functions", name: "web_fetch" }]), false, null, P, /tools named outside the harness of B10: functions\.web_fetch/]);
  cases.push(["a tool outside B10 named inside exec", S([CALL + "await tools.web_fetch({});\n"]), false, null, P, /tools named outside the harness of B10: exec: tools\.web_fetch/]);
  cases.push(["a session_meta tool list naming a tool outside B10", S([CALL], { meta: { dynamic_tools: [{ name: "exec" }, { name: "web_fetch" }] } }), false, null, P, /tools named outside the harness of B10: listed: web_fetch/]);
  cases.push(["a dynamic_tools_updated item (the dyntools case of QA)", S([CALL]).concat([{ timestamp: "2026-11-12T20:01:05.000Z", type: "dynamic_tools_updated", payload: { tools: [{ name: "web_fetch" }] } }]), false, null, P, /a record item of type dynamic_tools_updated/]);
  cases.push(["the B10 tools called and listed pass", S([CALL + "await tools.apply_patch({});\nawait tools.clock__curr_time({});\n", { name: "wait" }, { namespace: "clock", name: "sleep" }, { name: "request_user_input_async" }], { meta: { dynamic_tools: [{ namespace: "functions", name: "send_message_to_user_async" }, { namespace: "collaboration", name: "list_agents" }] } }), true, null, P]);
  // The arguments (m2).
  const argCase = (name, argv, pass) => cases.push(["arguments: " + name, () => { const r = parseArgs(argv); return { lines: [], stops: r.bad ? [r.bad] : [], n: 1 }; }, pass, null, null]);
  const four = ["check", "/ts", "/f", "/d"];
  argCase("the four positionals and the probe flags pass", four.concat(["--cli-version", "0.177.4", "--codex-home", "/h", "--model", req, "--config-sha256", "0".repeat(64), "--probe-exec"]), true);
  argCase("a repeated --model", four.concat(["--model", req, "--model", other]), false);
  argCase("a repeated switch", four.concat(["--probe-exec", "--probe-exec"]), false);
  argCase("an unknown flag", four.concat(["--models", req]), false);
  argCase("a single-dash flag", four.concat(["-m", req]), false);
  argCase("a flag without its value", four.concat(["--model"]), false);
  argCase("a single-dash argument in place of a positional", ["check", "/ts", "/f", "-x"], false);
  argCase("a flag whose value is a flag", four.concat(["--model", "--probe-exec"]), false);
  argCase("three positionals", ["check", "/ts", "/f"], false);
  argCase("five positionals", four.concat(["/extra"]), false);
  argCase("--no-calls with --probe-exec", four.concat(["--no-calls", "--probe-exec"]), false);
  // Folder cases: a home of the second build, another home, and the configuration.
  const cfgText = "model = \"" + req + "\"\n";
  const mkHome = (root, name, recs) => {
    const h = join(root, name);
    mkdirSync(join(h, "sessions", "2026", "12", "13"), { recursive: true });
    writeFileSync(join(h, "config.toml"), cfgText);
    recs.forEach((items, k) => writeFileSync(join(h, "sessions", "2026", "12", "13", "rollout-2026-12-13T00-00-0" + k + "-" + name + ".jsonl"), items.map(x => JSON.stringify(x)).join("\n") + "\n"));
    return h;
  };
  const good = () => SM([]);
  const cfgSha = createHash("sha256").update(cfgText).digest("hex");
  const PH = (h, sha) => Object.assign({}, PM, { home: h, configSha: sha === undefined ? null : sha, noCalls: true, strict: true });
  cases.push(["one record in the required home passes", d => { const h = mkHome(d, "home2", [good()]); return runCheck(join(h, "sessions"), PH(h, cfgSha), FOLDER); }, true, null, null, null, /records whose starting folder is .*: 1/]);
  cases.push(["the sessions folder of another home", d => { const h = mkHome(d, "home2", [good()]); const o = mkHome(d, "home1", [good()]); return runCheck(join(o, "sessions"), PH(h), FOLDER); }, false, null, null, /HOME_STOP: the sessions folder/]);
  cases.push(["a record linked from another home", d => { const h = mkHome(d, "home2", []); const o = mkHome(d, "home1", [good()]); const ln = join(h, "sessions", "2026", "12", "13", "rollout-2026-12-13T00-00-09-link.jsonl"); rmSync(ln, { force: true }); symlinkSync(join(o, "sessions", "2026", "12", "13", "rollout-2026-12-13T00-00-00-home1.jsonl"), ln); return runCheck(join(h, "sessions"), PH(h), FOLDER); }, false, null, null, /HOME_STOP: the record .* lies outside/]);
  cases.push(["a required home with no sessions folder", d => { const h = join(d, "empty-home"); mkdirSync(h, { recursive: true }); const o = mkHome(d, "home1", [good()]); return runCheck(join(o, "sessions"), PH(h), FOLDER); }, false, null, null, /HOME_STOP/]);
  cases.push(["a compressed session record beside the record", d => { const h = mkHome(d, "home2", [good()]); writeFileSync(join(h, "sessions", "2026", "12", "13", "rollout-2026-12-13T01-00-00-x.jsonl.zst"), "x"); return runCheck(join(h, "sessions"), PH(h, cfgSha), FOLDER); }, false, null, null, /a session record file rollout-2026-12-13T01-00-00-x\.jsonl\.zst that is not \.jsonl/]);
  cases.push(["a configuration of another SHA-256", d => { const h = mkHome(d, "home2", [good()]); return runCheck(join(h, "sessions"), PH(h, "0".repeat(64)), FOLDER); }, false, null, null, /CONFIG_STOP: the configuration/]);
  cases.push(["a model mismatch over a folder", d => { const h = mkHome(d, "home2", [SM([], { turn: { model: other } })]); return runCheck(join(h, "sessions"), PH(h, cfgSha), FOLDER); }, false, null, null, /MODEL_STOP/]);
  return cases;
}

function selftest() {
  const cases = baseCases(DEF);
  let failed = 0, n = 0;
  const run = (name, prefix, items, shouldPass, fileName, P, mustStop, mustShow) => {
    const idx = n++;
    const sub = resolve(join(DIR, "case-" + String(idx).padStart(2, "0")));
    mkdirSync(sub, { recursive: true });
    let r;
    if (typeof items === "function") { const c = items(sub); r = { out: c.lines, stops: c.n === 0 ? c.stops.concat(["no record"]) : c.stops }; }
    else {
      const path = join(sub, fileName || "rollout-selftest-" + String(idx).padStart(2, "0") + ".jsonl");
      writeFileSync(path, items.map(x => JSON.stringify(x)).join("\n") + "\n");
      r = checkRecord(basename(path), readItems(path), P);
    }
    const passed = r.stops.length === 0;
    let ok = passed === shouldPass;
    if (ok && mustStop && !r.stops.some(s => mustStop.test(s))) ok = false;
    if (ok && mustShow && !r.out.some(l => mustShow.test(l))) ok = false;
    if (!ok) failed++;
    console.log((ok ? "as expected" : "NOT AS EXPECTED") + " | " + (passed ? "passes" : "stops ") + " | " + prefix + name + (passed ? "" : " | first reason: " + (mustStop && r.stops.find(s => mustStop.test(s)) || r.stops[0]).replace(/^rollout-[^ ]*\.jsonl ?/, "")));
  };
  cases.forEach(([name, items, shouldPass, fileName]) => run(name, "", items, shouldPass, fileName, DEF));
  if (PROF !== DEF) {
    // The rules of Addendum 2 B4 are shown under the flags given, but with tool calls allowed as a
    // delivery check allows them; --no-calls and --probe-exec are shown by their own cases.
    const P = Object.assign({}, PROF, { noCalls: false, probeExec: false });
    for (const [name, items, shouldPass, fileName] of baseCases(P)) run(name, "second build | ", items, shouldPass, fileName, P);
    for (const [name, items, shouldPass, fileName, CP, mustStop, mustShow] of secondCases(P)) run(name, "second build | ", items, shouldPass, fileName, CP || P, mustStop, mustShow);
    console.log("of them, cases of h2-record-check.mjs under the 0.167.0 build: " + cases.length + "; under the flags given (" + [OPT.cli !== null ? "cli_version " + OPT.cli : null, OPT.home !== null ? "home " + OPT.home : null, OPT.model !== null ? "model " + OPT.model : null, OPT.configSha !== null ? "configuration " + OPT.configSha : null, OPT.noCalls ? "no calls" : null, OPT.probeExec ? "one probe exec" : null].filter(Boolean).join(", ") + "): " + (n - cases.length));
  }
  console.log("self-test cases: " + n + "; not as expected: " + failed);
  if (failed > 0) { console.log("SELFTEST_FAILED"); process.exit(1); }
  console.log("SELFTEST_OK");
}

function check() {
  const r = runCheck(DIR, PROF, FOLDER);
  r.lines.forEach(l => console.log(l));
  if (r.n === 0) { r.stops.forEach(s => console.log("STOP REASON: " + s)); console.log("CHECK_STOP: no record"); process.exit(1); }
  const ms = new Set(r.modelStops);
  if (r.stops.length > 0) { r.stops.forEach(s => console.log((ms.has(s) ? "MODEL_STOP: " : "STOP REASON: ") + s)); console.log("CHECK_STOP"); process.exit(1); }
  console.log("CHECK_OK");
}

if (mode === "selftest") { mkdirSync(DIR, { recursive: true }); selftest(); }
else if (mode === "check") check();
else { console.log("usage: selftest|check TYPESCRIPT_DIR FOLDER DIR"); process.exit(2); }
RECORD_CHECK_2_JS
cat > "$T/b4-count.mjs" <<"B4COUNT_JS"
// Counts, in the exec inputs of the one governed record of FOLDER, the calls of eval, Function,
// load and store, the occurrences of the six names, and the inputs that do not parse, with whether
// the recorded output of each such input holds a SyntaxError. It prints times and counts only.
import { readFileSync, readdirSync, statSync } from "node:fs";
import { join, basename } from "node:path";
import { createRequire } from "node:module";
const [tsDir, FOLDER, DIR] = process.argv.slice(2);
const ts = createRequire(import.meta.url)(tsDir);
const SIX = ["read_mcp_resource", "list_mcp_resource_templates", "list_mcp_resources", "view_image", "codex_tui", "spawn_agent"];
const files = [];
const go = d => { for (const e of readdirSync(d).sort()) { const f = join(d, e); if (statSync(f).isDirectory()) go(f); else if (/^rollout-.*\.jsonl$/.test(e)) files.push(f); } };
go(DIR);
const recs = [];
for (const f of files) {
  const items = readFileSync(f, "utf8").split("\n").filter(l => l.trim() !== "").map(l => JSON.parse(l));
  const m = items.find(x => x.type === "session_meta");
  if (m && m.payload && m.payload.cwd === FOLDER) recs.push([f, items]);
}
console.log("records: " + recs.length);
if (recs.length !== 1) { console.log("B4_STOP: not exactly one record"); process.exit(1); }
const [file, items] = recs[0];
console.log("record: " + basename(file));
const execs = items.filter(x => x.type === "response_item" && x.payload && x.payload.type === "custom_tool_call" && String(x.payload.name).replace(/^functions(\.|__)/, "") === "exec" && typeof x.payload.input === "string");
const outputs = new Map();
for (const x of items) if (x.type === "response_item" && x.payload && /output$/.test(String(x.payload.type || "")) && x.payload.call_id) outputs.set(x.payload.call_id, typeof x.payload.output === "string" ? x.payload.output : JSON.stringify(x.payload.output));
function parse(src) {
  const tries = [["cell.ts", ts.ScriptKind.TS, false], ["cell.js", ts.ScriptKind.JS, false], ["cell.ts", ts.ScriptKind.TS, true]];
  for (const [name, kind, wrap] of tries) {
    const text = wrap ? "(async () => {\n" + src + "\n})();\n" : src;
    const sf = ts.createSourceFile(name, text, ts.ScriptTarget.Latest, true, kind);
    if ((sf.parseDiagnostics || []).length === 0) return sf;
  }
  return null;
}
const tot = { eval: 0, Function: 0, load: 0, store: 0, computed: 0 };
let six = 0, bad = 0;
const unparsed = [];
for (const x of execs) {
  const src = x.payload.input;
  let n6 = 0;
  for (const n of SIX) n6 += src.split(n).length - 1;
  six += n6;
  const sf = parse(src);
  if (!sf) { const out = outputs.get(x.payload.call_id) || ""; unparsed.push(x.timestamp); console.log("exec input that does not parse at " + x.timestamp + ": " + src.length + " characters; occurrences of the six names in it: " + n6 + "; its recorded output holds a SyntaxError: " + (out.includes("SyntaxError") ? "yes" : "no")); if (!out.includes("SyntaxError") || n6 > 0) bad++; continue; }
  const walk = n => {
    if (ts.isCallExpression(n) || ts.isNewExpression(n)) {
      const e = n.expression;
      let name = "(computed)";
      if (ts.isIdentifier(e)) name = e.text;
      else if (ts.isPropertyAccessExpression(e)) name = e.name.text;
      else if (ts.isElementAccessExpression(e) && ts.isStringLiteralLike(e.argumentExpression)) name = e.argumentExpression.text;
      if (name === "(computed)") tot.computed++;
      else if (Object.prototype.hasOwnProperty.call(tot, name)) tot[name]++;
    }
    ts.forEachChild(n, walk);
  };
  walk(sf);
}
console.log("exec inputs: " + execs.length + "; not parsed: " + unparsed.length + "; occurrences of the six names, as any substring, in all of them: " + six + "; calls of eval " + tot.eval + ", Function " + tot.Function + ", load " + tot.load + ", store " + tot.store + "; calls through a computed callee " + tot.computed);
if (six > 0 || unparsed.length > 1 || tot.eval + tot.Function + tot.load + tot.store > 0) bad++;
console.log(bad === 0 ? "B4_OK" : "B4_STOP");
process.exit(bad === 0 ? 0 : 1);
B4COUNT_JS
cat > "$T/config-expected.toml" <<"CONFIG_TOML"
# The second governed configuration, for the governed Codex 0.177.4 build installed side by side with the
# 0.167.0 build. It keeps every setting of the 0.167.0 governed configuration, fixes the model, stores the
# sign-in in this folder alone, and turns off ten more features. No MCP server and no plugin is defined here.
model = "gpt-6.3-astra"
web_search = "disabled"
forced_login_method = "chatgpt"
approvals_reviewer = "user"
cli_auth_credentials_store = "file"

[features]
multi_agent = false
multi_agent_v2 = false
image_generation = false
goals = false
browser_use = false
browser_use_external = false
browser_use_full_cdp_access = false
in_app_browser = false
skill_mcp_dependency_install = false
tool_suggest = false
in_app_local_automation = false
daemon_auto_start = false
in_app_updates = false
plugins = false
remote_plugin = false
plugin_discovery_prefetch = false
plugin_sharing = false
apps = false
computer_use = false
hooks = false
memories = false
chronicle = false
bedrock_setup_wizard = false
gateway_setup_wizard = false
gcp_setup_wizard = false
tui_workspace = false
defer_async_user_messaging = false
defer_goal_tools = false
hide_model_catalog_in_context = false
model_catalog_lookup = false
pets = false
pets_creation = false

[tui]
screen_reader_detection_done = true
CONFIG_TOML
# Bun runs in the temporary folder, with it as its home and configuration folder, so that no .env, bunfig.toml
# or .bunfig.toml of the home folder or of any other folder is read, and with no transpiler cache.
NEF=""
rbid() { (cd "$T" && env HOME="$T" XDG_CONFIG_HOME="$T" BUN_RUNTIME_TRANSPILER_CACHE_PATH=0 "$RB" "$@"); }
rb() { (cd "$T" && env HOME="$T" XDG_CONFIG_HOME="$T" BUN_RUNTIME_TRANSPILER_CACHE_PATH=0 "$RB" $NEF "$@"); }
# The masked form of a configuration: the value of a line whose key or value names a token, key, secret or
# password, a line naming a bearer or an authorization, and every line of a multi-line string, masked.
mask() { awk "BEGIN { D3 = \"\042\042\042\"; S3 = \"\047\047\047\" }
  { l = \$0; low = tolower(l)
    if (ml != \"\") { print \"[a line of a multi-line string masked]\"; if (index(l, ml) > 0) ml = \"\"; next }
    e = index(l, \"=\")
    if (e > 0) { v = substr(l, e + 1); q = \"\"; if (index(v, D3) > 0) q = D3; else if (index(v, S3) > 0) q = S3
      if (q != \"\") { r = substr(v, index(v, q) + 3); if (index(r, q) == 0) ml = q; print substr(l, 1, e - 1) \"= [a multi-line string masked]\"; next } }
    if (e > 0 && low ~ /token|key|secret|password/) { print substr(l, 1, e - 1) \"= [masked]\"; next }
    if (low ~ /bearer|authorization|private key|token|secret|password/) { print \"[a line masked]\"; next }
    print l }" "$1"; }
main() {
echo "=== the probe check of the second governed Codex build, 0.177.4, under B8 of the draft act, version 3, as DEC-20261213-01 Addendum 2 rules: the 0.167.0 governed configuration is that of DEC-20261210-01 Addendum 5 B1 (bash $BASH_VERSION)"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_MANAGED_BY_NPM:-}${CODEX_MANAGED_PACKAGE_ROOT:-}${CODEX_HOME:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session (or unset CODEX_HOME)"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test "$HOME" = "$ME" || die "the home folder is not $ME"
for t in shasum pgrep find awk diff sed grep jq xargs tee; do command -v $t >/dev/null || die "$t not found"; done
case "$XK" in *[!0-9a-f]*) die "the SHA-256 of the record check in this command is not set";; esac
test ${#XK} = 64 || die "the SHA-256 of the record check in this command is not set"
test -d "$PF" && test -d "$CH2/sessions" || die "the probe folder $PF or $CH2/sessions does not exist: run the probe session of B8 first"
test -f "$RP" && test ! -L "$RP" && test -s "$RP" || die "save the first reply of the probe session, as plain text, in $RP first"
test "$(h256 "$T/$K")" = "$XK" || die "the record check this command writes is not the pinned text $XK"
test "$(h256 "$T/b4-count.mjs")" = "$XB4" || die "b4-count.mjs is not the pinned text $XB4"
test "$(h256 "$T/config-expected.toml")" = "$CX2" || die "the configuration text in this command is not $CX2"
test -f "$RB" && test "$(h256 "$RB")" = "$RX" && test "$(rbid --version)" = 1.4.2 && test "$(rbid -e "process.stdout.write(Bun.revision)")" = "$RV" || die "the Bun runtime is not 1.4.2 $RV $RX"
NEFT=" (this Bun refuses --no-env-file; it runs in an empty temporary folder, which holds no .env)"
if rbid --no-env-file -e "0" >/dev/null 2>&1; then NEF=--no-env-file; NEFT=", with --no-env-file"; fi
# The TypeScript 5.9.3 of bun.lock, found by its pinned SHA-256 in the seat of M6 or of any later slice.
TSD=""; NT=0
for d in "$B/m6-r1/tui/node_modules/typescript" "$B"/*/tui/node_modules/typescript; do [ -f "$d/lib/typescript.js" ] || continue; NT=$((NT+1))
  if [ "$(jq -r .version "$d/package.json" 2>/dev/null)" = 5.9.3 ] && [ "$(h256 "$d/lib/typescript.js")" = "$XTS" ]; then TSD=$d; break; fi; done
test -n "$TSD" || die "the check needs the TypeScript 5.9.3 of bun.lock, lib/typescript.js $XTS, in $B/m6-r1/tui/node_modules/typescript or $B/*/tui/node_modules/typescript; none of the $NT found is it: tell the drafting assistant"
echo "record check $K $XK; b4-count.mjs $XB4; Bun 1.4.2 $RV, run in a temporary folder as its home$NEFT; TypeScript 5.9.3 $XTS in $TSD ($NT folders examined); macOS $(sw_vers -productVersion) build $(sw_vers -buildVersion)"
STAMP=$(date -u +%Y%m%dT%H%M%SZ); E=$B/governed-probe-$V2-$STAMP
test ! -e "$E" || die "ALREADY EXISTS: $E"
mkdir -p "$E"; echo "$E" > "$T/edir"; cp "$T/$K" "$T/b4-count.mjs" "$E/"
NK=$(grep -cE "$KEYRE" "$RP" || true)
if [ "$NK" = 0 ]; then cp "$RP" "$E/report.txt"; echo "report.txt, from $RP: SHA-256 $(h256 "$E/report.txt"), $(grep -c "" "$E/report.txt") lines; key-like strings: 0"
else bad "the saved report $RP holds $NK lines with key-like strings: it was NOT kept in the record folder; paste nothing of it"; fi
echo "=== 1. processes and background servers, counts only (B8 item 3)"
N1=$(pgrep -f "$G1/" | cnt); N2=$(pgrep -f "$G2/" | cnt); ND1=$(pgrep -f "$CH1/packages/" | cnt); ND2=$(pgrep -f "$CH2/packages/" | cnt)
NP=0; for f in "$CH1"/app-server-daemon/*.pid "$CH2"/app-server-daemon/*.pid; do [ -f "$f" ] || continue; pid=$(grep -oE "[0-9]+" "$f" | head -1 || true); if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then NP=$((NP+1)); fi; done
PK2=$(find "$CH2/packages" -mindepth 1 2>/dev/null | cnt)
echo "processes of the 0.167.0 build: $N1; of the 0.177.4 build: $N2; under $CH1/packages: $ND1; under $CH2/packages: $ND2; live pid files of a background server: $NP; entries under $CH2/packages: $PK2"
test "$N1" = 0 && test "$N2" = 0 || bad "a process of a governed build runs ($N1, $N2): the check runs while no governed session on either build runs"
test "$ND1" = 0 && test "$ND2" = 0 && test "$NP" = 0 || bad "a background server or updater of a governed configuration folder runs ($ND1, $ND2, $NP)"
test "$PK2" = 0 || bad "$CH2/packages holds $PK2 entries"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | cnt)
echo "processes naming $HNM, counts only: $NH, recorded; this command uses no decivantiq credential and does not stop for it"
echo "=== 2. the 0.167.0 governed build (B8 item 6), and the second build"
for p in "$L1:$LX1" "$CH1/config.toml:$CX1" "$G1/node_modules/@openai/codex/bin/codex.js:$JX1" "$X1:$NX1" "$L2:$LX2" "$G2/node_modules/@openai/codex/bin/codex.js:$JX2" "$X2:$NX2"; do f=${p%:*}; x=${p##*:}
  if [ -f "$f" ] && [ "$(h256 "$f")" = "$x" ]; then echo "$f: $x"; else bad "$f is missing or is not $x"; fi; done
NI=$(find "$B" -maxdepth 1 -type d -name "governed-install-$V2-*" | cnt)
if [ "$NI" = 1 ]; then E0=$(find "$B" -maxdepth 1 -type d -name "governed-install-$V2-*")
  if (cd "$E0" && shasum -a 256 -c MANIFEST.sha256 >/dev/null 2>&1); then
    SG1=$(sed -n "s/.* build listing \([0-9a-f]*\) home listing .*/\1/p" "$E0/versions.txt" | head -1); G1S=$(snap "$G1")
    NN=$(find "$CH1" -type f -newer "$E0/MANIFEST.sha256" | cnt)
    echo "install record $E0: listing of $G1 then $SG1, now $G1S; files in $CH1 newer than the install record, recorded and not a stop: $NN"
    test ${#SG1} = 64 && test "$G1S" = "$SG1" || bad "the file listing of $G1 is not that of the install record"
  else bad "the install record $E0 does not match its MANIFEST.sha256"; fi
else bad "not exactly one install record $B/governed-install-$V2-* ($NI)"; fi
echo "=== 3. the probe record (B8 items 1, 2 and 5): the record check, with the flags of the second build"
NW=$(grep -rlF -- "$PF" "$CH1/sessions" 2>/dev/null | cnt)
echo "session records under $CH1 naming the probe folder: $NW"
test "$NW" = 0 || bad "$NW session records under $CH1 name the probe folder: the probe may have run on the 0.167.0 build"
FL="--cli-version $V2 --codex-home $CH2 --model $MODEL --config-sha256 $CX2 --probe-exec"
rb "$E/$K" selftest "$TSD" "$PF" "$E/selftest-records" $FL > "$E/selftest.txt" 2>&1 || true
tail -n 3 "$E/selftest.txt"
test "$(tail -n 1 "$E/selftest.txt")" = SELFTEST_OK || { cat "$E/selftest.txt"; die "the self-test failed, so the check does not run"; }
rb "$E/$K" check "$TSD" "$PF" "$CH2/sessions" $FL > "$E/check.txt" 2>&1 || true
sed "s/^/    /" "$E/check.txt"
test "$(tail -n 1 "$E/check.txt")" = CHECK_OK || bad "the record check did not end CHECK_OK"
test "$(grep -c "^records whose starting folder is $PF: 1\$" "$E/check.txt" || true)" = 1 || bad "not exactly one record under $CH2/sessions whose starting folder is $PF"
RN=$(grep -E "^rollout-[^ /]+\.jsonl: started " "$E/check.txt" | head -n 1 | cut -d: -f1 || true)
if [ -n "$RN" ] && [ "$(find "$CH2/sessions" -type f -name "$RN" | cnt)" = 1 ]; then mkdir "$E/probe-record"; cp -p "$(find "$CH2/sessions" -type f -name "$RN")" "$E/probe-record/"; echo "probe record $RN: SHA-256 $(h256 "$E/probe-record/$RN"), kept in $E/probe-record"; else bad "the probe record could not be found as one plain file"; fi
B4RC=0; rb "$E/b4-count.mjs" "$TSD" "$PF" "$CH2/sessions" > "$E/b4.txt" 2>&1 || B4RC=$?
echo "b4-count.mjs, exit status $B4RC:"; sed "s/^/    /" "$E/b4.txt"
test "$B4RC" = 0 && test "$(tail -n 1 "$E/b4.txt")" = B4_OK || bad "b4-count.mjs did not end B4_OK"
echo "=== 4. the harness tools the session record shows (B8 item 5, B10)"
if [ "$(grep -c "^  harness tools" "$E/check.txt" || true)" = 0 ]; then echo "    the record check printed no line of harness tools"; else grep "^  harness tools" "$E/check.txt" | sed "s/^  /    /"; fi
if grep -q "^  harness tools: NOT RECORDED" "$E/check.txt"; then echo "THE SESSION RECORD DOES NOT RECORD THE HARNESS TOOLS: the comparison with B10 can come only from the session report"; fi
echo "the harness of B10 as DEC-20261213-01 Addendum 2 rules it, which report.txt must show exactly, with no MCP server (B8 item 5):"
echo "    functions: exec, wait, request_user_input_async, send_message_to_user_async; inside exec: apply_patch, exec_command, list_mcp_resource_templates, list_mcp_resources, read_mcp_resource, view_image, write_stdin, clock__curr_time"
echo "    clock: sleep; collaboration: followup_task, interrupt_agent, list_agents, send_message, spawn_agent, wait_agent; deferred: mcp__codex_tui, message_user"
echo "=== 5. the model catalog Codex fetched, recorded"
if [ -f "$CH2/models_cache.json" ]; then echo "$CH2/models_cache.json: SHA-256 $(h256 "$CH2/models_cache.json"), $(wc -c < "$CH2/models_cache.json" | tr -d " ") bytes, lines naming $MODEL: $(grep -c -F "\"$MODEL\"" "$CH2/models_cache.json" || true)"; else echo "$CH2/models_cache.json: none"; fi
echo "=== 6. the second governed configuration (B8 item 4)"
if [ -f "$CH2/config.toml" ] && [ ! -L "$CH2/config.toml" ]; then C2=$(h256 "$CH2/config.toml")
  if [ "$C2" = "$CX2" ]; then echo "$CH2/config.toml: $CX2, unchanged"
  else mask "$T/config-expected.toml" > "$T/a.toml"; mask "$CH2/config.toml" > "$T/b.toml"; diff "$T/a.toml" "$T/b.toml" > "$E/config-diff-masked.txt" || true
    echo "$CH2/config.toml: $C2, NOT $CX2; how it differs, masked (< as installed, > now):"; sed "s/^/    /" "$E/config-diff-masked.txt"
    bad "the second governed configuration is $C2, not $CX2"; fi
else bad "$CH2/config.toml is missing or is a link"; fi
if [ -n "$BAD" ]; then echo "=== PROBE_CHECK_STOP: the second build is not used until the Founder rules (B8). The reasons:$BAD"; echo "Paste this whole output to the drafting assistant."; return 1; fi
echo "PROBE_CHECK_OK: items 1, 2, 3, 4 and 6 of B8 show as required, and the record names no tool outside B10. The rest of item 5 is report.txt: compare it with the harness of B10 above, and paste it with this output to the drafting assistant."
}
set +e; main 2>&1 | tee "$T/console.txt"; RC=${PIPESTATUS[0]}; set -e
if [ -f "$T/edir" ]; then E=$(cat "$T/edir"); cp "$T/console.txt" "$E/console.txt"
  (cd "$E" && find . -type f ! -name MANIFEST.sha256 | LC_ALL=C sort | xargs shasum -a 256 > MANIFEST.sha256)
  echo "record of this check: $E, with report.txt, the probe record and the console output as console.txt; MANIFEST.sha256, written last: $(h256 "$E/MANIFEST.sha256")"; fi
exit $RC
' || echo STOPPED
