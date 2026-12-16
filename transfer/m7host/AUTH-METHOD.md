# AUTH-METHOD: how Claude Code 2.1.325 signs in to a Claude subscription without a model prompt

**What this is.** This is research for the Founder's drafting of `DEC-20261216-02` revision 4. It is not a ruling,
not a recommendation he must follow, and not an independent review. One Claude Code research session wrote it on
2026-12-16. The session ran nothing it downloaded, signed nothing in, changed no account, made no live provider call,
pushed and posted nothing, and read or printed no token, key or environment value.

`S` = `/tmp/claude-0/-home-user/eb6a7d23-9555-5b92-9612-a463bf10b09a/scratchpad`.

Confidence labels: **[Certain]** read directly in the named source; **[Likely]** a strong inference from the sources,
not observed on the Founder's hosts; **[Guessing]** plausible, weakly supported. Nothing here was observed by running
2.1.325.

## 1. Answer

1. **Method.** 2.1.325 has two ways to make a claude.ai subscription sign-in in which no model prompt can be typed or sent:
   - **(a) `claude auth login`**, a non-interactive subcommand. It never starts the chat interface, so a prompt cannot be typed. Through the governed launcher this is `madbridge-claude-v5 auth login`; `--claudeai` is optional, since claude.ai is the default. **[Certain]**
   - **(b) The `/login` slash command, or first-run onboarding, inside an interactive session.** Here the Founder is in the chat interface and must take care not to type a prompt. **[Certain]**

   Both use the same OAuth flow, and both store the same credential. **[Certain]** for the shared flow code; **[Likely]** that `/login` stores the same credential, since its storage path was not traced line by line. Of the two, `auth login` is the one in which a prompt cannot be sent at all. It also starts none of the interactive session's own start-up work, such as MCP servers, plugin synchronisation and the session's other requests. **[Likely]**
2. **`claude setup-token` does not fit B7.** It mints a long-lived, one-year token and **prints it to the terminal**, and it saves nothing. It is meant for `CLAUDE_CODE_OAUTH_TOKEN` in CI. That conflicts with B2 ("prints no token") and with the governed installation's stored login. **[Certain]**
3. **Same host or not.** A browser on the same host is **not required**. The flow is OAuth authorization code with PKCE. It always prints a URL and also accepts a pasted code:
   - **Automatic path.** It starts a loopback listener at `http://localhost:<port>/callback`. It tries to open the browser: `open` on macOS; on Linux, `BROWSER` or `xdg-open`, refused as `no_display` when neither `DISPLAY` nor `WAYLAND_DISPLAY` is set. It also prints `Opening browser to sign in…`, `If the browser didn't open, visit: <URL>` and `Paste code here if prompted > `. **[Certain]**
   - **Manual path.** The URL can be opened in any browser, on any machine. After sign-in, the page at `https://platform.claude.com/oauth/code/callback` shows a code of the form `code#state`. The Founder pastes it at the prompt, and the CLI exchanges it. **[Certain]**
   - **When the loopback listener cannot start** (and stdin is a TTY), the CLI prints `The browser can't return the sign-in to Claude Code automatically. After you sign in, paste the code shown.`, then `Sign in at: <URL>` and `Paste code here > `. **[Certain]**
   - **Ubuntu PC.** Under `env -i` with `claude-code-v1` (no `DISPLAY`/`WAYLAND_DISPLAY`), the browser does not open, so the sign-in goes by URL and pasted code. **[Likely]**
   - **MacBook.** Under `env -i`, whether `open` reaches the Founder's GUI session was not verified. **[Likely]** that it does when run from Terminal.app in his own login session. Either way the URL and paste path is available.
4. **Hosts contacted, as far as evidenced** (production configuration, no custom OAuth URL):

   | Step | Host and path | Evidence |
   |---|---|---|
   | Authorize page (browser) | `https://claude.com/cai/oauth/authorize` for claude.ai; `https://platform.claude.com/oauth/authorize` for `--console`. The browser then visits claude.ai or claude.com sign-in pages. | [Certain] for the URLs in the binary; [Likely] for the pages the browser goes on to |
   | Manual redirect page (browser) | `https://platform.claude.com/oauth/code/callback`; success page `https://platform.claude.com/oauth/code/success?app=claude-code` | [Certain] |
   | Loopback callback | `http://localhost:<port>/callback`, on the host running Claude Code | [Certain] |
   | Token exchange (CLI) | `POST https://platform.claude.com/v1/oauth/token` | [Certain] |
   | Profile (CLI) | `GET https://api.anthropic.com/api/oauth/profile` | [Certain] |
   | After sign-in (CLI) | A served feature-flag "startup gate" check (`RXe`, `fetchServedFlag`) and an organisation or provider check. The binary's request paths include `/api/claude_code/settings` (remote managed settings, written to `remote-settings.json`) and `/api/claude_code/policy_limits`. | [Likely] that some of these are called after sign-in; which ones, and to which host, was not traced |
   | Telemetry | Events `tengu_oauth_flow_start`, `tengu_oauth_success`, `cli_auth_login`, `cli_auth_status`. Sinks in the binary: `https://api.anthropic.com/api/event_logging/v2/batch`, `https://http-intake.logs.us5.datadoghq.com/api/v2/logs`, GrowthBook (`cdn.growthbook.io`). The governed installation reported `analyticsDisabled: false` on 2.1.314. | [Likely] that events are sent; [Guessing] which sinks fire for these subcommands |

   No device-code grant is used for the Anthropic sign-in. The only `device_code` strings in the binary belong to its bundled Microsoft authentication library. **[Certain]**
5. **`auth status` and the network.** `auth status` reads local state. The function builds its output from the stored credential, its account metadata, subscription type, rate-limit tier and end date, with no profile fetch and no awaited network call in the function body. **[Certain]** for the function body. But it can make requests:
   - **A token refresh, when the stored access token is due.** The changelog shows it does: 2.1.301 (2026-10-15) "sign-outs after a short command such as `claude auth status` … exited in the middle of a token refresh"; 2.1.317 (2026-11-02) "Fixed `claude auth status` exiting before a slow token refresh was saved". That refresh would go to `platform.claude.com/v1/oauth/token`. **[Likely]**
   - **A telemetry event**, `cli_auth_status`, followed by a flush before exit. **[Likely]** that it is logged; **[Guessing]** that it leaves the host.

   So B7's wording, "whether `auth status` contacts a host is not established", remains accurate. The evidence now says it **may**, for a refresh and for telemetry, and it never makes a model request. **[Likely]**
6. **What `auth status` prints in 2.1.325.**
   - **JSON fields** (the default; `--text` gives human text): `loggedIn`, `authMethod`, `apiProvider`, `analyticsDisabled`, `projectsDirectory`, `configDirectory`, `loginExpiresAt`, and, when present, `forcedLoginMethod`, `gatewaySignInOffered`, `consoleProfileSignInOffered`, `allowedProviders`, `apiKeySource`. For a claude.ai login it also prints **`email`, `orgId`, `orgName`**, `subscriptionType`, `storedClaudeAiLogin` and `planTier`. **[Certain]** So B7's filter is needed: it must drop `email`, `orgId` and `orgName`.
   - **Sign-in end date.** `loginExpiresAt` is the JSON field B7 calls "the date the sign-in ends where the output gives one". Its value is an ISO time or `null`. It was added in 2.1.318 (changelog; npm 2026-11-03). **[Certain]**
   - **Exit status:** 0 when logged in, 1 otherwise. **[Certain]**
7. **Where the sign-in is stored.**
   - **MacBook: the login keychain.** The generic-password item has the service `Claude Code-credentials-<first 8 hex of SHA-256 of the NFC config path>`, used whenever `CLAUDE_CONFIG_DIR` is set, which it is for `/Users/michaeldaley/.claude-madventures-v5`. Its account is `$USER`, or else `os.userInfo().username`. **[Certain]** from code.
   - **MacBook fallback.** If the keychain refuses the write (for example, locked in an SSH session), Claude Code writes `<CLAUDE_CONFIG_DIR>/.credentials.json`, mode 0600, instead. **[Certain]**, from the docs.
   - **Ubuntu PC:** `<CLAUDE_CONFIG_DIR>/.credentials.json`, mode 0600. **[Certain]** This matches the Ubuntu inventory's `.credentials.json`, 15,824 bytes.
   - **Where this matters.** Task 2's option C (a separate OS user) moves this store. A sign-in made in a `su` or ssh session of another macOS user would probably fall back to the file. **[Likely]**

## 2. Evidence from the published packages (inspected, never run)

Downloads, 2026-12-16 13:30Z, into `S/m7iso/dl/`, each checked against the registry metadata of `S/m7host/.work/npm/`:

| Package | Tarball SHA-256 | `dist.integrity` check | Contents |
|---|---|---|---|
| `@anthropic-ai/claude-code@2.1.325` (wrapper) | `e842def1f55378eeb736f43f7e172a7eb0fe767b9ae4522a9ce717fd541ee27f` | equal to `sha512-OUxCb0sx…KFQw==` | `cli-wrapper.cjs`, `install.cjs`, `bin/claude.exe` (a 500-byte shell stub that prints "claude native binary not installed"), `package.json` (`postinstall: node install.cjs`), `README.md`, `LICENSE.md`, `sdk-tools.d.ts`. No authentication logic. Its README points to `code.claude.com/docs`. Kept, at 32 KB. |
| `@anthropic-ai/claude-code-linux-x64@2.1.325` | `e8735d37521f49c31d65c3dcd8c0c8babe6d1f5f72c2066346b3ae88d32ac31d` | equal to `sha512-BqZzMvP/…UY3w==` | `package/claude`, an ELF x86-64 Bun-compiled executable of 365,842,960 bytes, SHA-256 **`0dc4f4a9a165fc60746d7ae8489712e5fc352f1e7ad4eb22e7141bd0812eb0cf`**. That is the Ubuntu PC's pinned copy (`DEC-20261115-02` A8 item 2; inventory line 42). Extracted without its execute bit, read with `strings` and `grep`, then deleted with its tarball. |

The bundle carries its JavaScript modules as text. Each begins `// @bun @bytecode` and `// Version: 2.1.325`. Two files in `S/m7iso/dl/` keep what was read:
- `auth-module-2.1.325-linux-x64.txt`, SHA-256 `a83433e21e343c01745afebe48535ee7793474179f3cd2c53acfcae1942a1add`: the whole module behind `authLogin`, `authStatus` and `authLogout`.
- `excerpts-2.1.325-linux-x64.txt`, SHA-256 `64146560ca667d549fdb8194ba232fe99118fd37587c8bcab7dfbaf5a57e1523`: the subcommand definitions, the OAuth endpoint table (public OAuth client identifiers elided), the authorize-URL builder, `startOAuthFlow`, the profile fetch, the paste messages, the keychain service-name code, the Linux browser opener and the `setup-token` output.

Findings, all **[Certain]** as text of the shipped program:
- **Subcommands.** `auth` has the description "Manage authentication". Under it:
  - `auth login`, "Sign in to your Anthropic account", with the options `--email <email>`, `--sso`, `--console` ("Use Anthropic Console (API usage billing) instead of Claude subscription"), `--claudeai` ("Use Claude subscription (default)") and the hidden `--gateway-json`. `--console` and `--claudeai` together are refused.
  - `auth status`, "Show authentication status", with `--json` (the default) and `--text`.
  - `auth logout`, "Log out from your Anthropic account".

  At the top level, `setup-token` has the description "Set up a long-lived authentication token (requires Claude subscription)". The slash commands `/login` ("Sign in with your Anthropic account", or "Switch Anthropic accounts" when signed in) and `/logout` can be disabled by `DISABLE_LOGIN_COMMAND` and `DISABLE_LOGOUT_COMMAND`.
- **Login path for claude.ai.** With no flags, `loginWithClaudeAi` is true unless managed settings force `console` or a gateway.
  - **Refresh-token path.** If `CLAUDE_CODE_OAUTH_REFRESH_TOKEN` is set (it is not in `claude-code-v1`), the CLI signs in from that token, and needs `CLAUDE_CODE_OAUTH_SCOPES`.
  - **Normal path.** Otherwise it reads `code#state` lines from stdin as a manual entry, starts the flow, and on success prints `Login successful.` and exits 0. On failure it prints `Login failed: …` and exits 1, or 130 when input ends before a code.
  - **After the tokens arrive**, it checks the organisation or provider (`kat`), runs the startup gate (`RXe`), saves the credential (`Uft`) and validates it (`RF`).
- **Authorize URL.** Its parameters are `code=true`, `client_id`, `response_type=code`, `redirect_uri` (the manual URL or `http://localhost:<port>/callback`), `scope`, `code_challenge`, `code_challenge_method=S256`, `state`, and optionally `orgUUID`, `login_hint` and `login_method`. The claude.ai scopes are `user:profile`, `user:inference`, `user:sessions:claude_code`, `user:mcp_servers`, `user:file_upload`, plus `user:plugins`, `org:create_api_key`, `user:privacy_consents:write` as registered.
- **Two URLs, one flow.** `startOAuthFlow` builds a manual URL and an automatic URL. It prints the manual one and opens the automatic one, and it prints the manual one alone when the listener is unavailable. It then waits for either the loopback callback or the pasted code, exchanges the code at `TOKEN_URL`, and fetches the profile unless told to skip it.
- **Endpoint table.** It is the production configuration: `BASE_API_URL https://api.anthropic.com`, `CLAUDE_AI_AUTHORIZE_URL https://claude.com/cai/oauth/authorize`, `CONSOLE_AUTHORIZE_URL https://platform.claude.com/oauth/authorize`, `TOKEN_URL https://platform.claude.com/v1/oauth/token`, `MANUAL_REDIRECT_URL https://platform.claude.com/oauth/code/callback`. `CLAUDE_CODE_CUSTOM_OAUTH_URL` may only name three approved non-production endpoints.
- **`setup-token` output.** It shows "Your OAuth token (valid for …)", the token itself, and "Store this token securely. You won't be able to see it again. … export CLAUDE_CODE_OAUTH_TOKEN=<token>".
- **The macOS code.** This linux-x64 binary contains the macOS keychain code (`security find-generic-password -a <account> -w -s <service>`) and a macOS browser path. The darwin-arm64 binary (`84590fef…`) was not downloaded. **[Likely]** that it holds the same authentication module, since both platform packages are one release built from one source. That is not verified.

## 3. Official documentation (fetched 2026-12-16 13:33Z; current pages, not pages dated to 2.1.325)

Saved in `S/m7iso/docs/`: `authentication.md`, SHA-256 `b0dd43cf…`, and `cli-reference.md`, SHA-256 `314e872f…`, from `https://code.claude.com/docs/en/<page>.md`. `iam` redirects to `authentication`.
- **Login** (`authentication.md` L19-30). Running `claude` opens a browser on first launch. A sign-in made beforehand by `claude auth login` skips the prompt. "If the browser doesn't open automatically, press `c` to copy the login URL" (this describes the interactive screen). "If your browser shows a login code instead of redirecting back after you sign in, paste it into the terminal at the `Paste code here if prompted` prompt." The subscription account type is "Claude Pro, Max, or Ultra subscription: log in with your claude.ai account" (L34).
- **Credential storage** (L227-235). The macOS keychain, with a file fallback when the keychain rejects the write. Linux uses `~/.claude/.credentials.json`, mode 0600. With `CLAUDE_CONFIG_DIR`, the file lives under that directory, and the keychain entry is "keyed … to that directory too".
- **Sign-in end** (L245-253). `claude auth status --text` shows `Sign-in ends: …` in v2.1.318 or later. The CLI reference (L35) says `auth status` "Exits with code 0 if logged in, 1 if not", lists `authMethod` values, and says `loginExpiresAt` exists from v2.1.318.
- **Precedence** (L274-296). The subscription OAuth credential from `/login` is item 7, after the cloud-provider variables, `ANTHROPIC_AUTH_TOKEN`, `ANTHROPIC_API_KEY`, `apiKeyHelper`, `CLAUDE_CODE_OAUTH_TOKEN` and Anthropic profiles. An "active profile" in `~/.config/anthropic` of auth mode `oidc_federation` ranks above a claude.ai login (L298-321). **[Certain]** as documented, for the current version. This bears on the governed `HOME`: such a file would be read under the Founder's `HOME`.
- **`setup-token`** (L323-345; CLI reference L57). "Prints the token to the terminal without saving it." It uses "the same browser authorization flow as `/login`".
- **CLI reference L33.** `claude auth login` has `--email`, `--sso` and `--console`. It does not mention `--claudeai`, which the 2.1.325 binary has.

Caveat: these pages describe the current release (npm `latest` 2.1.348 on 2026-12-16), not 2.1.325. Where a page gives a version floor, the floor is at or below 2.1.325 for everything relied on here (2.1.268, 2.1.290, 2.1.318). The binary text above is the 2.1.325-specific evidence. **[Certain]**

## 4. Changelog entries up to 2.1.325 (dates are npm publish times of each version)

Source: `https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md`, fetched 2026-12-16 (`S/m7iso/docs/CHANGELOG.md`, SHA-256 `3c0b3358…`). The section from 2.1.325 downward is `cl-upto-325.md`, SHA-256 `500d862a…`. The `gh api` route to that repository was refused for this session (HTTP 403), so the public raw URL was used.

| Version (published) | Entry |
|---|---|
| 2.1.41 (2026-02-13) | Added `claude auth login`, `claude auth status`, `claude auth logout`. |
| 2.1.79 (2026-03-18) | Added `--console` to `claude auth login`. |
| 2.1.126 (2026-04-30) | "`claude auth login` now accepts the OAuth code pasted into the terminal when the browser callback can't reach localhost (WSL2, SSH, containers)". |
| 2.1.202 | The sign-in URL printed by `claude auth login` is emitted as one hyperlink over SSH. |
| 2.1.268 (2026-09-10) | `configDirectory` added to `auth status --json`. |
| 2.1.290 (2026-10-05) | First launch no longer asks for a login method again after `claude auth login`. A macOS `/login` false success when the keychain refused is fixed. |
| 2.1.301 (2026-10-15) | Fixed refresh timeouts and sign-outs after a short command such as `claude auth status` exited mid-refresh. |
| 2.1.317 (2026-11-02) | Fixed `claude auth status` exiting before a slow token refresh was saved. |
| 2.1.318 (2026-11-03) | Added the sign-in end date to `auth status` (`loginExpiresAt`). |
| 2.1.323 (2026-11-12) | macOS "Not logged in" right after `/login` with a slow keychain, fixed. Sign-in errors in `/login` and `setup-token` improved. |
| 2.1.325 (2026-11-13T20:07Z) | "Fixed the browser showing the sign-in success page in some cases where sign-in failed or was canceled". "Fixed `claude auth status` and other short commands leaving a lock behind on a Console profile". |

## 5. What the acts on `main` already record (`origin/main` = `def63a49`)

- **`DEC-20261115-02` A8 item 5** (L42). Under `env -i` with `HOME`, `PATH`, `SHELL`, `TERM`, `TMPDIR`, `CLAUDE_CONFIG_DIR` and `USER`, `auth status` showed `loggedIn` false and `authMethod` `none` on both hosts. "After I signed each governed installation in", it showed `true`, `claude.ai`, `firstParty`, `max`. **The sign-in method is not recorded.** **[Certain]**
- **`DEC-20261103-02` A3 item 4** (L22). On 2.1.314 on the MacBook, without `USER`, `auth status` showed `loggedIn` false, and with `USER` it showed true. In 2.1.325 the keychain account is `process.env.USER || os.userInfo().username`, so the account resolves to the same name either way. **[Certain]** for that line of code. **[Guessing]** whether the 2.1.314 behaviour persists. B7's environment carries `USER` in any case.
- **Recorded `auth status` outputs.**
  - The full 2.1.314 JSON, with `email`, `orgId` and `orgName` redacted and `"analyticsDisabled": false`: `docs/verification/2026-08-12-surface-investigation-claude-code.md` L1050-1066.
  - The four-field predicate: `PLAN-OPEN-2` L269-291.
  - The registered probe `["auth","status"]`: `packages/protocol/src/adapter-registry.ts` L45, at `cefbef52` and on `main`.
- **`PLAN-OPEN-2` L432-436.** On macOS the OAuth material is in the keychain. On Linux it is assumed to be in a credentials file inside `claude_config_dir`. Both match 2.1.325's code. **[Certain]**
- **`setup-token` in an earlier help listing:** `2026-08-12-surface-investigation-claude-code.md` L873.
- **No act on `main` names `claude auth login` or `/login` as the method of a governed sign-in.** The closest precedent, for Codex, names a non-interactive `login` subcommand (`DEC-20261213-01` B5). **[Certain]** from `git grep`.

## 6. Consequences for B7 and O9 (for the Founder's drafting; not ruled here)

1. **O9.** `auth login` (with `--claudeai` if he wants the default written out) meets "a sign-in in which I type no prompt to any model" by construction. The REPL route of `/login` meets it only by his care. B7 says the sign-in is made "in an interactive session of the governed Claude Code". If he chooses `auth login`, that wording may need to read "an interactive sign-in" rather than "session". **[Likely]**
2. **No browser on the same host is needed.**
   - On the Ubuntu PC under `env -i`, expect the URL and pasted-code path. **[Likely]**
   - B13's description of hosts can name: `claude.com` and `claude.ai` (in the browser); `platform.claude.com` (manual callback, success page, token endpoint); `api.anthropic.com` (profile, and probably the startup gate and remote settings); telemetry sinks. **[Likely]**
3. **B7's `auth status` filter must also drop** `email`, `orgId`, `orgName`, `projectsDirectory` and `configDirectory` if paths are unwanted. It can read the end date from `loginExpiresAt`. **[Certain]**
4. **"Whether `auth status` contacts a host"** may now be put as: it can refresh the OAuth token at `platform.claude.com` when the stored access token is due, and it can send telemetry. It sends no model request. **[Likely]**
5. **`setup-token` is unsuitable**, since it prints the token. **[Certain]**

## 7. Not established

- The darwin-arm64 2.1.325 binary was not inspected.
- Whether `open` works under `env -i` in the Founder's terminal.
- The exact set of post-sign-in requests and telemetry sinks.
- Whether `auth status` refreshes on a given run.

Each needs either a run (not allowed here) or a further text-only reading of the darwin binary.

## 8. How this was made, and side effects

- Registry downloads of the two tarballs, checked by `dist.integrity`. Nothing was installed and no script was run. The binary was extracted with its execute bit removed, then read by `strings`, `grep` and `sed`.
- HTTPS GETs of 3 documentation pages, the public changelog, and 5 public source files of `cli/cli`, `zalando/go-keyring` and `godbus/dbus`. The last are used in `ISOLATION-ASSESSMENT.md`.
- One refused `gh api` GET.
- Read-only `git show` and `git grep` in `S/tr`.
- The linux-x64 tarball (169 MB), its 366 MB executable and the 80 MB strings dump were deleted after reading.

This is research, not a ruling.
