# ISOLATION-ASSESSMENT: GitHub credentials and the governed processes, MacBook and Ubuntu PC

**What this is.** This is research for the Founder's drafting of `DEC-20261216-02` revision 4. It is not a ruling,
not a choice among the options, and not an independent review. One Claude Code research session wrote it on
2026-12-16 from:
- the acts and code in `S/tr`: `origin/main` = `def63a49c6fa25e0df9dea524a35238ff25f4296`, and the candidate head `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` on `build/3b-m6-r1`;
- `S/m7host/` (the signed revision 3 `04d3ea6a…`, `NOTES.md` and `inventory-output.txt`);
- public source code of `gh` and its keyring libraries, fetched read-only;
- general platform knowledge, labelled as such.

Nothing ran on either host. No account was created or changed, and no authentication was changed. No token, key or
environment value was read or printed.

`S` = `/tmp/claude-0/-home-user/eb6a7d23-9555-5b92-9612-a463bf10b09a/scratchpad`. Confidence: **[Certain]** read in the
named source; **[Likely]** strong inference, not observed on the host; **[Guessing]** weakly supported. Line numbers are
at `origin/main` unless marked `@cefbef52`. For `preflight.ts`, `environment.ts`, `storage-root.ts` and
`adapter-registry.ts`, the blob is identical at both refs (`2edb02c0`, `0bb41685`, `09181ca5`, `28effbcc`).
`apps/madbridge/src/commands/start.ts` differs, so it is cited at `@cefbef52`.

## 1. Summary

1. **B9 halts on configuration and presence alone, never on proven accessibility.** **[Certain]** Its stop list includes "a credential helper", "a keychain item", "a hosts file naming a host", "a `~/.git-credentials` file", "a private key" and "that file". None of these is a test that a secret can be obtained.
   - A system-level `credential.helper osxkeychain` stops B9 even if no credential is reachable.
   - A `~/.git-credentials` of 0 bytes stops it, and so does a passphrase-protected key.
2. **Option C alone very likely cannot pass B9 unchanged on the MacBook.** **[Likely]**
   - Apple's git from the Command Line Tools ships a system gitconfig that sets `credential.helper=osxkeychain`. [Likely, Apple's default; not verified on this host; check M3 in §7.]
   - That file applies to every user of the machine, including a new governed user, so B9's count of helpers is at least 1.
   - C passes only if one of three things holds:
     - the file holds no helper on this host;
     - the governed launcher also sets `GIT_CONFIG_NOSYSTEM=1`, a variable `claude-code-v1` does not list (see option A);
     - B9 is reworded to separate configuration from accessibility (§6).
3. **On the MacBook, while governed processes run as `michaeldaley`, the GitHub token is effectively accessible.** **[Likely]**
   - gh stores its token in the login keychain through `/usr/bin/security`. [Certain, from gh and go-keyring source.]
   - An item that `security` creates trusts `security` itself. So any process of that user that runs `/usr/bin/security find-generic-password -s gh:github.com -w` gets the token without a prompt while the keychain is unlocked. [Likely, standard keychain behaviour; check M5.]
   - Claude Code itself keeps its own subscription login in the same keychain and reads it through `/usr/bin/security`. [Certain, from 2.1.325's text.] So the governed process cannot be cut off from the keychain without cutting off its own login.
   - Only an OS-user boundary (option C) or a change to where the Founder's own GitHub credential is stored removes this route. The latter is excluded by his direction (A3 in `NOTES.md`).
4. **On the Ubuntu PC, B9 will stop on the old token file**, which B4 item 2 stops loading but does not remove. **[Likely]**
   - The file is very probably `~/.secrets/mad-agent-env.sh`, which `AGENTS.md` L247 names as the file from which "the session launcher" exports the agent PAT. [Likely]
   - Whatever else is found, every option except C, or the retirement of that file (option F, below), leaves the stop in place.
   - Otherwise the Ubuntu PC was clean on 2026-11-04: gh logged out, no credential helper, no `~/.git-credentials` (`DEC-20261104-01` A10, L70). [Certain as of that date]
   - On Ubuntu, a gh login in gnome-keyring would be reachable even under `env -i`. gh's D-Bus library finds `/run/user/<uid>/bus` by uid alone. [Certain, from source]
5. **Option C moves many governed facts.** Preflight requires each of these to equal the running user's passwd entry: `installation_uid`, `passwd_home`, `HOME`, `SHELL`, `claude_config_dir`, the ownership of every `approved_path` entry, and the owner of `TMPDIR`.
   - So under C the whole `start` runs as the governed user, not just Claude Code. `PLAN-OPEN-2` L57-58: "Each governed adapter installation is per-user. There is no cross-user handoff."
   - Every path pinned under `/Users/michaeldaley` or `/home/michaeldaley` that the governed run reads or executes must move or become readable across users. That covers the launcher, the pinned copy, the configuration folder, the storage root, the key file, Bun, madv-surface's build and the clone.
   - Each such move is an amendment of the acts that pin those paths (§5, §8).

## 2. B9 of revision 3, read exactly (signed form L66-69)

B9 copies the governed launcher into the record folder, with the pinned copy's path replaced by a stand-in. It runs the copy under `env -i` with the `claude-code-v1` variables as the terminal holds them. Consequences:
- The stand-in **inherits whatever the launcher sets**, such as `CLAUDE_CONFIG_DIR`, or any `HOME`, `PATH` or `GIT_CONFIG_*` a changed launcher sets. So launcher-level options (A, B) are visible to B9. **[Certain]**
- The stand-in's `~` is the `HOME` it receives. **[Likely]** B9 does not say "`$HOME`" or "passwd home".
- B9 records, and stops on:

| B9 item 2 element | Kind | Stops? |
|---|---|---|
| `gh` resolves on `PATH` | presence of a program | recorded only, **not** a stop |
| gh's hosts file exists, size, number of hosts | presence | stop if it names a host |
| MacBook: "the keychain holds an item of gh or of git for `github.com`, by exit status alone" | presence (attributes only; a lookup without `-w`/`-g` decrypts nothing) | stop |
| "how many `credential.helper` entries git sees, and the files that set them" | **configuration** | stop on any helper |
| `~/.netrc` lines naming `github.com` | presence | stop |
| `~/.git-credentials` exists, size | presence (even 0 bytes) | stop |
| private keys under `~/.ssh` | presence (even passphrase-protected) | stop |
| the token file of B4 item 2 (and the same path under the MacBook home) | presence | stop |

**Gaps in B9 as written.** These are research observations, not proposals to weaken it:
1. **URL-scoped helpers.** gh's `gh auth setup-git` writes `credential.https://github.com.helper`, not `credential.helper`. A stand-in that runs `git config --get-all credential.helper` misses it. B9 needs "every `credential.*.helper` key" (`git config --get-regexp '^credential\..*helper$'`). **[Certain]** for git key syntax; **[Likely]** that gh's helper is configured on the MacBook, from `AGENTS.md` L248: "HTTPS remotes resolve through the `gh` credential helper".
2. **Not checked at all:**
   - `url.<base>.insteadOf` and `core.sshCommand` (can route https to ssh keys);
   - an ssh-agent reachable without `SSH_AUTH_SOCK` (macOS launchd socket; gnome-keyring or gcr `ssh` socket under `/run/user/<uid>`);
   - ssh keys held in the macOS keychain by `UseKeychain`;
   - gnome-keyring or Secret Service items;
   - the environments of other processes of the same user. Linux `/proc/<pid>/environ` is readable for same-uid processes. On the Ubuntu PC 6 Hermes processes ran at inventory time.
3. **Exit status reads as presence.** Under an OS sandbox (option E), a denied lookup also exits non-zero and would read as "absent". **[Likely]** B9 records no distinction between "absent" and "denied".

## 3. Credential routes by host: presence, configuration, effective accessibility

### 3.1 MacBook (macOS 27.2.1, Apple git from the Command Line Tools, gh signed in as `decivantiq`, login keychain)

| Route | (1) Presence | (2) Helper configuration | (3) Effective accessibility to a process running as `michaeldaley` under `env -i` + `claude-code-v1` |
|---|---|---|---|
| **gh token in the login keychain** (service `gh:github.com`, created by `/usr/bin/security add-generic-password -U`; gh `internal/config/config.go` L810-812; go-keyring v0.2.9 `keyring_darwin.go` L29, L110) | [Likely] present: gh signed in for `decivantiq` (`DEC-20261216-02` A7; `NOTES.md` L155). gh uses the keychain unless set up with `--insecure-storage`. | none needed | [Likely] **accessible without a prompt** while the login keychain is unlocked: the item's access list trusts `/usr/bin/security`, an Apple tool in the `apple-tool:` partition. `env -i` changes nothing, because the keychain belongs to the user (security session and uid), not to `HOME` or the environment. TCC does not govern keychain items. Not verifiable without decrypting; see M5 and M6. |
| **gh hosts file** `~/.config/gh/hosts.yml` | [Likely] present, naming `github.com` and the user. A token sits in it only with insecure storage. | none | [Certain] readable by the user (gh writes 0600). It holds a token only in the insecure case; count `oauth_token:` lines (M2). |
| **gh as git helper** (`credential.https://github.com.helper = !gh auth git-credential`, from `gh auth setup-git`) | n/a | [Likely] set in `~/.gitconfig` (`AGENTS.md` L248) | gh resolves by `PATH`. Under the `claude-code-v1` `PATH` it resolves only if gh's folder (`/opt/homebrew/bin`) is in the approved path. A process can run gh by absolute path anyway. |
| **Apple system helper** `credential.helper=osxkeychain` | n/a | [Likely] in `/Library/Developer/CommandLineTools/usr/share/git-core/gitconfig` (the CLT's system file). With Xcode selected, the corresponding file is under `/Applications/Xcode.app/Contents/Developer/usr/share/git-core/`. Applies to every user. | Reaches internet-password items for `github.com` that `git-credential-osxkeychain` created, without a prompt for that helper. [Likely] Whether any such item exists: M4. |
| **ssh key** for `decivantiq` | [Likely] present: `AGENTS.md` L248, "SSH remotes … push with the SSH key as `decivantiq`" | `~/.ssh/config` may set `UseKeychain`/`AddKeysToAgent` | `~/.ssh` is 0700 and owned by the user, so readable. A passphrase may be in the keychain. The launchd ssh-agent socket is reachable by the same user without `SSH_AUTH_SOCK` (`launchctl getenv SSH_AUTH_SOCK`). [Likely] |
| **Agent token file** (`~/.secrets/mad-agent-env.sh`, `AGENTS.md` L247) | [Guessing] On 2026-12-16, `~/.secrets` (mode 700) held 2 entries, and the M Plan key was not one of them (`key-question.md` L13; inventory L20-21). Whether one is this file is unknown. | none | Readable by the user if present. |
| `~/.netrc`, `~/.git-credentials` | unknown | `credential.helper=store` would use the latter | Readable by the user if present. |
| Environment (`GH_TOKEN` etc.) | The new launcher removes the four variables (B5 item 4). | — | B9 item 1 covers it. Other same-user processes' environments: macOS restricts `ps -E` and `KERN_PROCARGS2` for other processes less than for root. [Guessing] |
| Claude Code's own login (not GitHub) | After B7: keychain item `Claude Code-credentials-<hash>`, account `$USER` (AUTH-METHOD §1 item 7) | — | Needed by the governed process. Any isolation that denies the keychain as a whole breaks the governed sign-in. [Certain] for the code path; [Likely] for the consequence. |

### 3.2 Ubuntu PC (Ubuntu 26.04, kernel 7.0.0-48-generic)

| Route | (1) Presence | (2) Configuration | (3) Effective accessibility |
|---|---|---|---|
| **Old token file of the launcher** | [Certain] Today's launcher loads a GitHub token (7 lines naming `GH_TOKEN`, inventory L44). [Likely] the file is `~/.secrets/mad-agent-env.sh` (`AGENTS.md` L247). B4 item 2 records its path, existence and size and leaves it in place. | none | Readable by `michaeldaley`, mode unknown. B9 stops on its existence. |
| **gh** | [Certain as of 2026-11-04] logged out (`DEC-20261104-01` A10, L70). Present state unknown. | none then | If gh logs in on Linux with a Secret Service available, its token goes into gnome-keyring (go-keyring `keyring_unix.go` L18-46: attributes `service`=`gh:github.com`, `username`). Otherwise it goes into `hosts.yml`. |
| **gnome-keyring / Secret Service** | [Likely] installed (Ubuntu Desktop default); unknown what it holds | n/a | [Certain, source] godbus v5.2.2 finds the session bus at `/run/user/<uid>/bus` by uid when `DBUS_SESSION_BUS_ADDRESS` is unset (`conn.go` L77-88; `conn_other.go` L41-77). `env -i` does not isolate: any same-user process reaches the unlocked login collection while the desktop session is logged in. [Likely] |
| **git helper** | n/a | [Certain as of 2026-11-04] none. Ubuntu ships no `/etc/gitconfig` helper by default. [Likely] | — |
| `~/.git-credentials`, `~/.netrc` | [Certain as of 2026-11-04] no `~/.git-credentials`; `.netrc` unknown | — | Readable if present. |
| **ssh keys / agent** | unknown. The Founder's ssh into this PC used a password (inventory L39-40), which says nothing about keys stored on it. | — | gnome-keyring's or gcr's ssh-agent socket under `/run/user/<uid>/` is reachable by the same user without `SSH_AUTH_SOCK`. [Likely] |
| **Other processes' environments** | 6 Hermes processes at inventory time (L60). Whether any holds a GitHub token: unknown. | — | [Likely] same-uid `/proc/<pid>/environ` is readable (ptrace "read" mode, which Yama's default scope does not restrict). |
| Home directory mode | [Likely] 0750, Ubuntu's `HOME_MODE` default since 21.04 | — | Decides whether another OS user could read anything (option C). |

## 4. Isolation options against B9 (revision 3, unchanged) and their evidence

"Passes B9 unchanged" means that B9, run again exactly as signed, would find nothing, given the presences inferred in §3.

| Option | What it changes | MacBook: B9 unchanged? | Ubuntu: B9 unchanged? | Evidence it gives that no credential is accessible |
|---|---|---|---|---|
| **A.** Launcher sets a `PATH` without gh, plus `GIT_CONFIG_NOSYSTEM=1` and a governed `GIT_CONFIG_GLOBAL` with no helper (or a `GIT_CONFIG_COUNT` reset) | the launcher text, and so its SHA-256 and the records' `binary_sha256` | **No.** The keychain item, the hosts file, `~/.ssh` keys and a token file found at the B4 path stay present. Helper count 0 [Likely] if Apple's file is system scope. A `GIT_CONFIG_COUNT` reset (`credential.helper=` empty) still leaves the osxkeychain line among "entries git sees", so a literal count is ≥1. | **No** while the token file exists. Otherwise likely yes, if gh is still logged out and nothing else is present. | Only that default discovery by git is off. Nothing about the keychain, files or D-Bus. |
| **B.** Dedicated governed `HOME`, set by the launcher for the Claude Code child | the launcher; `HOME` as Claude Code sees it | **No.** The keychain item (per user) and Apple's system helper remain. B9's `~` checks pass. | **No.** B9 checks the token file by its absolute path, so the stop remains. | That default paths are empty. The same uid can still read `/Users/michaeldaley/...` and `/home/michaeldaley/...` by absolute path. |
| **C.** Separate OS user for the governed run (whole `start`, as preflight requires) | identity of the run: uid, passwd home, shell, keychain | **No, unless** Apple's system gitconfig sets no helper, or the launcher also sets `GIT_CONFIG_NOSYSTEM=1` (A's variable), or B9 is reworded (§6). The keychain, hosts file, keys and token-file checks would pass, since that user's own keychain, home and `~/.ssh` hold nothing. [Likely] | **Likely yes**, if the new home is empty and no system helper exists. | The strongest. A check run as that user can show the Founder's home, `~/.ssh`, keychain files and session bus **denied** (permission denied; no access to `/run/user/<founder-uid>/bus`). It cannot obtain the Founder's secret without his password. |
| **D.** Claude Code `permissions.deny` entries (`gh`, `git credential*`, `security`, reads of `~/.config/gh`, `~/.ssh`, `~/.netrc`) | governed `settings.json` (`0539ac87…` changes) | **No.** OS reach unchanged. | **No.** | Policy only. Bypassable by indirection (a script, an interpreter), and the CLI's own `security` calls are outside the rules. |
| **E.** OS sandbox around the launcher (macOS `sandbox-exec`; Linux bubblewrap, user namespaces, AppArmor) | the launcher; an extra profile | **No, as a practical matter.** It cannot deny the gh keychain item while allowing Claude Code's own: keychain access goes through one service, `com.apple.SecurityServer`. Denying it breaks the governed sign-in. Denying paths can make B9's checks exit non-zero, which reads as "absent" (§2, gap 3). | **Possible.** Bubblewrap can hide `/home/michaeldaley/.secrets`, `~/.ssh` and `/run/user/<uid>/bus` and pass `CLAUDE_CONFIG_DIR`. That needs unprivileged user namespaces, which Ubuntu restricts by AppArmor (`kernel.apparmor_restrict_unprivileged_userns`). [Likely] B9 would have to run inside the same sandbox. | An OS denial for the listed paths, if a check inside the sandbox records denial rather than absence. |
| **F (other). Retire the agent token file** on the host: delete it, or move it out of the user's reach, and have the agent PAT revoked by its owner | the file of B4 item 2 | Only that route. Needed if the file is present there. | **Removes the one certain stop.** With gh still logged out and nothing else present, B9 could pass unchanged with no other measure. | That the file is gone. Revocation (an account action, not done here) is what makes a copied token useless. `DEC-20261104-01` A10: "Logging out does not revoke the token." |
| **G (other, excluded).** Move the Founder's own gh/git credentials to a separate, normally locked keychain, or sign gh out | the Founder's GitHub authentication | Would pass with A. | — | Excluded by his direction (`NOTES.md` L138, L197; B9 "I do not change my own GitHub authentication for it"). |
| **H (other, not viable for certification).** A VM or container | the host facts | — | — | Changes `os_version`, `kernel_release`, `macos_build` and Bun facts, so it is no longer the certification host (`DEC-20261212-01` B6). |

Combinations:
- **MacBook:** C + A's `GIT_CONFIG_NOSYSTEM=1`, or C + B9 rewording. Short of a change to the Founder's own GitHub storage (G), no option short of C removes the keychain route. **[Likely]**
- **Ubuntu:** F alone may suffice for B9 as written, subject to the read-only checks of §7.2. F + C gives the strongest evidence.

## 5. What each option affects among the governing paths, registrations, configuration and certification assumptions

| Assumption (source) | A | B | C | D | E | F |
|---|---|---|---|---|---|---|
| `claude-code-v1` allowlist: `HOME`, `PATH`, `SHELL`, `TERM`, `TMPDIR`, `CLAUDE_CONFIG_DIR` required; `LANG`, `LC_*`, `USER` optional (`packages/supervisor/src/environment.ts` L30-42). Launcher variables outside it were noted as such for `GH_TOKEN` (`DEC-20261115-02` A8 item 3, L40). | Adds `GIT_CONFIG_*`, which the allowlist does not list: needs a ruling. | Changes `HOME` inside the launcher, against `PLAN-OPEN-2` L130-133 and L85 (HOME = passwd home) in spirit, though preflight checks only the ambient `HOME` (`preflight.ts` L165). | Same names, new values: `HOME`, `PATH`, `SHELL`, `TMPDIR`, `CLAUDE_CONFIG_DIR`, `USER` of the new user. | none | Sandbox wrapper; the variables are as for A if any are added. | none |
| `madv-surface-v1`: `HOME`, `PATH`, `SHELL`, `TERM`, `TMPDIR`, `MINIMAX_API_KEY` (secret, required) (`environment.ts` L15-27) | none | none (Claude Code only) | New user's values; the key must reach that user's `start` (`DEC-20261114-02` B2 item 1, L34; carried by `DEC-20261216-02` B17) | none | none | none |
| Registrations: `claude-code` `executable_name` `madbridge-claude-v5`, `supported_versions` `["2.1.325"]`, auth probe `["auth","status"]`, allowlist `claude-code-v1`; `madv-surface` `madv-surface`, `0.1.2`, `madv-surface-v1` (`packages/protocol/src/adapter-registry.ts` L37-47, L79-89) | unchanged | unchanged | Unchanged, but files must resolve on the new user's approved `PATH` | unchanged | unchanged | unchanged |
| Installation profile: `installation_uid` = `os.userInfo().uid`, `passwd_home`, `approved_path`, `claude_config_dir` = `<passwd_home>/.claude-madventures-v5`; "no cross-user handoff" (`PLAN-OPEN-2` L57-85). `start` takes them from `userInfo()` (`start.ts` L90, L137 @cefbef52). Preflight compares uid, homedir and shell (`preflight.ts` L85). | unchanged | unchanged | **All change.** `start` must run as the new user. A `sudo -u` launcher for Claude Code alone would be the cross-user handoff `PLAN-OPEN-2` L57-58 excludes. | — | — | — |
| `approved_path` entries absolute, owned by root or `installation_uid`, not group or world writable; executables found only there (`preflight.ts` L86-91, L177-188; `PLAN-OPEN-2` L109-125) | `PATH` without gh: gh's folder leaves the approved path, so the value of `--approved-path` changes | unchanged | `/Users/michaeldaley/.local/bin` (owned by `michaeldaley`) **fails** for another uid. Launcher and madv-surface need a folder owned by root or the new user. | — | — | — |
| `TMPDIR` owned by `installation_uid`, mode 0700, outside `/tmp` and `/var/tmp` (`preflight.ts` L93-96; `PLAN-OPEN-2` L154-170). Ubuntu: `TMPDIR` = `XDG_RUNTIME_DIR`. | — | — | The new user needs its own. On Ubuntu `XDG_RUNTIME_DIR` exists only for a logind session (ssh login, `machinectl shell`, or a graphical login). [Likely] `su`/`sudo -iu` give none, and the launcher then "fails closed" (`PLAN-OPEN-2` L156-158). | — | — | — |
| Governed config folder `~/.claude-madventures-v5` = `<passwd_home>/.claude-madventures-v5` (`preflight.ts` L98; `DEC-20261216-02` B5 item 3, L54) | unchanged | unchanged | Moves to `/Users/<new>/.claude-madventures-v5`; `settings.json` (`0539ac87…`) copied there. B5 item 3's path and B19 of `DEC-20261123-01` (L136-143) are read against the new path. | `settings.json` changes, so its hash moves from `0539ac87…`. Preflight admits `permissions` with `defaultMode` `dontAsk` and any `deny` strings (`preflight.ts` L110-111), but **no `sandbox` key** (L125, `default: return false`). So Claude Code's built-in sandbox needs a code change, which makes a new head. | — | — |
| Storage root `<passwd home>/Library/Application Support/MADVentures/madventures-tui`, from `resolvePasswdHome()`, never `$HOME` (`packages/storage/src/storage-root.ts` L33; `home.ts`) | unchanged | **Unchanged**, since it is passwd-derived | Moves to the new user's home | — | — | — |
| Launcher path `/Users/michaeldaley/.local/bin/madbridge-claude-v5` and Ubuntu `/home/michaeldaley/.local/bin/madbridge-claude-v5` (`DEC-20261216-02` B4 item 2, B5 item 4, L48, L55; `DEC-20261115-02` A8 item 4, L41) | Launcher text changes (new SHA-256). The records follow (B12). | text changes | path moves; text changes | — | text changes | — |
| Pinned copy `/Users/michaeldaley/builds/claude-code-governed-2.1.325/claude` (B5 item 2, L53) and Ubuntu's (A8 item 4) | — | — | Must be executable by the new user: moves, or the Founder's home and `builds` stay traversable, which weakens C | — | — | — |
| madv-surface release build paths (`DEC-20261119-03` B7, L54; `DEC-20261216-02` B6, L57) | — | — | Path fixed by B7. The new user must execute it, so it moves or is linked from an approved folder; `realpath` follows links (`preflight.ts` L182). | — | — | — |
| Bun: MacBook `/Users/michaeldaley/.bun/bin/bun` (`DEC-20261114-01` A4, L22); Ubuntu custody `/home/michaeldaley/ubuntu-b7-custody/qrt/bun-linux-x64/bun` (`DEC-20261013-03` B4, L47) | — | — | `start` runs under Bun as the new user. Under a 0750 or 0700 Founder home the new user cannot execute it, so the custody path moves, which needs a ruling. On macOS the record facts `bun_path` and `bun_sha256` change with it. | — | — | — |
| Record host facts: macOS `arch`, `macos_version`, `macos_build`, `bun_version`, `bun_path`, `bun_sha256`, `term`, `shell`; Linux `os_name`, `os_version`, `kernel_release` (`packages/protocol/src/capability-record.ts` L133-149); `term` and `shell` from the terminal where `start` runs (`DEC-20261212-01` B6, L63); records matched by the launcher's `binary_sha256` (`start.ts` L113-121 @cefbef52; `DEC-20261123-01` B20 item 2, L147) | New launcher hash, so new records (already planned, B12) | same | Records are written by and for the new user. `shell` is the new user's passwd shell (`preflight.ts` L85). `bun_path` may move. | new settings hash, no record field | new launcher hash | — |
| M Plan key file path: `/Users/michaeldaley/.secrets/minimax-mplan.key` in the review setups (`DEC-20261216-02` A9, L34); B10 has the Founder state a path (L71) | — | — | Must be readable only by the user that runs `start`: moves to the new home, or the record states a new path | — | — | Same folder (`~/.secrets`) as the agent file: deleting one file must not touch the other |
| TUI runs in the Founder's own terminal, in the foreground (`DEC-20261114-02` B2 item 2, L35; `DEC-20261212-01` B6, L63) | — | — | Still his terminal, but in a session of the new user: ssh to localhost, `su -l`, or a fast-user-switch login. `TERM` and `SHELL` come from that session. On Ubuntu only an ssh or `machinectl` session gives `XDG_RUNTIME_DIR`. On macOS, `su`/ssh sessions do not unlock the new user's keychain, so the Claude Code login falls back to `.credentials.json` (AUTH-METHOD §1 item 7) and the browser may not open (paste-code path). | — | — | — |
| Preflight `installation_uid`, `passwd_home`, `HOME` = passwd home (`preflight.ts` L85, L165) | — | Preflight sees the ambient `HOME` only, so B is invisible to it. | New values, all consistent if `start` runs as the new user | — | — | — |
| Acts naming `/Users/michaeldaley` or `/home/michaeldaley` (121 files on `main` name the first; 29 decision files name the second) | — | — | Those still governing M7 need amendment or a reading for the new paths: `DEC-20261115-02` A8 (L37-42); `DEC-20261119-03` B7 (L54); `DEC-20261114-01` A4 (L22); `DEC-20261013-03` B4 (L47); `DEC-20261212-01` A4 and B6 (L25-27, L63); `DEC-20261216-02` A2, B4-B6, B9, B10 (L19-20, L46-57, L66-71); `PLAN-OPEN-2` (paths by rule, not by name). Historical acts need nothing. | — | — | — |
| uid: preflight's `installation_uid`; storage root owned by the process uid (`storage-root.ts` L72-74); no act names a numeric uid (`git grep`) | — | — | New uid throughout | — | — | — |

## 6. B9 wording that separates configuration from accessibility without weakening it (for the Founder; not drafted into any act)

**The aim.** A found credential or configured helper stays a stop unless the check proves, by an OS denial observed as the governed identity, that no secret behind it can be obtained. "Not proven" stays a stop.

Possible text (illustrative only):

> **B9 item 2 (presence and configuration), recorded:** gh on `PATH`; gh's hosts file and its host count; every `credential.*helper` key git sees (`git config --get-regexp '^credential\..*helper$'`), with its scope and file and a class (`osxkeychain`, `gh`, `store`, `cache`, `libsecret`, other); `url.*.insteadOf` count; `~/.netrc` lines naming `github.com`; `~/.git-credentials`; private keys under `~/.ssh`; the token file; on the MacBook, keychain items of gh or git for `github.com` **in the keychain search list of the identity that runs the check**; on the Ubuntu PC, Secret Service items for `gh:github.com` and the reachability of `/run/user/<uid>/bus`.
>
> **B9 item 3 (accessibility), recorded:** for each store named in item 2 that lies outside the governed identity's own home and keychain, whether the governed identity was **denied** access by the operating system (permission denied on the folder or file, or no access to the other user's keychain file or session bus), shown by exit status and error class alone and never by reading a secret.
>
> **Stop:** any variable of item 1; any credential of item 2 inside the governed identity's own home, keychain or Secret Service; any helper of item 2 whose store is not shown denied under item 3; any store whose denial cannot be shown. A helper configured at system level whose every store is shown denied under item 3 is recorded and does not stop.

What this keeps:
- Every found credential the governed identity can read stays a stop.
- "Unknown" stays a stop.
- It adds the routes of §2's gaps.
- It lets C pass on the MacBook despite Apple's system helper, but only when the governed user's own keychain holds nothing and the Founder's keychain file is denied.

## 7. Read-only checks for the Founder (names, exit status and metadata only; never a value)

Each is run in a plain terminal on the named host. None makes a network call or decrypts a secret, except the one marked **DECRYPTS**, which the Founder would have to authorize expressly and which prints nothing. Paths are written for `michaeldaley`.

### 7.1 MacBook

```sh
# M1 git helpers, every scope, classified (prints scope, file, key, class; never the helper's text)
/usr/bin/git config --show-scope --show-origin --get-regexp '^credential\..*helper$' 2>/dev/null |
  awk '{v=$0; sub(/^[^ \t]+[ \t]+[^ \t]+[ \t]+[^ \t]+[ \t]*/,"",v);
        c=(v~/osxkeychain/)?"osxkeychain":(v~/gh auth git-credential/)?"gh":(v~/^store/)?"store":(v~/^cache/)?"cache":(v=="")?"empty-reset":"other";
        print $1, $2, $3, c}'; echo "exit=$?"
/usr/bin/git config --get-regexp '^url\..*insteadof$' 2>/dev/null | wc -l
/usr/bin/git config --get-regexp '^url\..*insteadof$' 2>/dev/null | awk '{print $1}' | grep -c '@'   # URLs carrying a userinfo part
xcode-select -p
ls -l /Library/Developer/CommandLineTools/usr/share/git-core/gitconfig /etc/gitconfig 2>&1 | awk '{print $1, $3, $5, $NF}'
GIT_CONFIG_NOSYSTEM=1 /usr/bin/git config --get-regexp '^credential\..*helper$' 2>/dev/null | wc -l   # M3: does NOSYSTEM remove Apple's helper?
/usr/bin/git config --system --get-regexp '^credential\..*helper$' 2>/dev/null | wc -l

# M2 gh presence (no gh command that contacts GitHub; no `gh auth status`, which calls the API)
command -v gh; F="$HOME/.config/gh/hosts.yml"
test -f "$F" && stat -f '%z bytes %Sp %Su' "$F" && grep -c '^[^ #][^:]*:' "$F" && grep -c 'oauth_token:' "$F"

# M4 keychain items by exit status alone (attributes lookup; decrypts nothing; 0 = present, 44 = absent)
security find-generic-password -s 'gh:github.com' >/dev/null 2>&1; echo "gh item: $?"
security find-internet-password -s github.com >/dev/null 2>&1; echo "git internet item: $?"
security show-keychain-info "$HOME/Library/Keychains/login.keychain-db" >/dev/null 2>&1; echo "login keychain unlocked check: $?"

# M5 who the gh item trusts (ACL and partition list; prints application paths and partition IDs only, never account or secret)
security dump-keychain -a "$HOME/Library/Keychains/login.keychain-db" 2>/dev/null |
  awk 'BEGIN{RS="keychain: "} /"svce"<blob>="gh:github.com"/' |
  grep -E 'applications|partition_id|/usr/bin/security|apple-tool|teamid' | grep -vE '"acct"|"svce"|"labl"' |
  sed 's/[[:space:]]\+/ /g' | sort -u

# M6 DECRYPTS (only if the Founder authorizes it): does a same-user process get the gh token with no prompt? Prints only the exit status.
#   security find-generic-password -s 'gh:github.com' -w >/dev/null 2>&1; echo "obtained without prompt: $?"
#   Under option C, run as the governed user: expect 44 (not in its keychain) and, for
#   security find-generic-password -s 'gh:github.com' /Users/michaeldaley/Library/Keychains/login.keychain-db, a permission error.

# M7 ssh: counts and modes only (the `file` command reads only the header bytes)
stat -f '%Sp %Su' "$HOME/.ssh" 2>&1
for f in "$HOME"/.ssh/*; do case "$f" in *.pub|*/known_hosts*|*/config|*/authorized_keys) ;; *) file -b "$f" | grep -qi 'private key' && echo key;; esac; done | wc -l
grep -ciE '^[[:space:]]*(UseKeychain|AddKeysToAgent)[[:space:]]+yes' "$HOME/.ssh/config" 2>/dev/null
launchctl getenv SSH_AUTH_SOCK >/dev/null 2>&1; echo "launchd agent socket advertised: $?"

# M8 files: existence, size, mode, owner only
for p in "$HOME/.netrc" "$HOME/.git-credentials" "$HOME/.secrets/mad-agent-env.sh"; do
  test -e "$p" && stat -f "%N %z bytes %Sp %Su" "$p" || echo "absent: $p"; done
grep -c 'github\.com' "$HOME/.netrc" 2>/dev/null
ls -1 "$HOME/.secrets" 2>/dev/null | wc -l

# M9 for option C: modes of the Founder's home and the folders a governed user would need
stat -f '%Sp %Su %N' /Users/michaeldaley /Users/michaeldaley/.local /Users/michaeldaley/.local/bin /Users/michaeldaley/builds /Users/michaeldaley/.bun /Users/michaeldaley/.bun/bin /Users/michaeldaley/.config /Users/michaeldaley/Library 2>&1
dscl . -list /Users UniqueID | awk '$2>=500' | wc -l     # how many ordinary accounts exist (count only)
```

### 7.2 Ubuntu PC (over ssh from the MacBook, or locally)

```sh
# U1 git helpers (as M1, with /usr/bin/git); /etc/gitconfig
ls -l /etc/gitconfig 2>&1 | awk '{print $1,$3,$5,$NF}'
# U2 gh presence and hosts file (as M2); package states only
dpkg-query -W -f='${Package} ${Status}\n' gh git gnome-keyring libsecret-1-0 libsecret-tools 2>/dev/null
# U3 the old token file: the path B4 item 2 records (stat only)
P="$HOME/.secrets/mad-agent-env.sh"; test -e "$P" && stat -c '%n %s bytes %a %U' "$P" || echo "absent: $P"
grep -c 'GH_TOKEN' "$HOME/.local/bin/madbridge-claude-v5"                      # count only, as the inventory did
grep -E '^[[:space:]]*(source|\.)[[:space:]]' "$HOME/.local/bin/madbridge-claude-v5" | awk '{print $2}' | sed 's/.*\///'   # basenames of sourced files only
# U4 Secret Service: is the bus reachable without the variable, and how many gh items (object paths counted, not read)
U=$(id -u); test -S /run/user/$U/bus && echo "bus socket present"
pgrep -u "$U" -c gnome-keyring-d
env -i DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/$U/bus gdbus call --session --dest org.freedesktop.secrets \
  --object-path /org/freedesktop/secrets --method org.freedesktop.Secret.Service.SearchItems "{'service': <'gh:github.com'>}" 2>&1 |
  awk -F'\\], ' '{u=gsub(/\047\/org\/freedesktop\/secrets\/collection/,"&",$1); l=gsub(/\047\/org\/freedesktop\/secrets\/collection/,"&",$2); print "unlocked items:", u, "locked items:", l}'
# U5 ssh: as M7, with stat -c; agent sockets under the runtime dir
ls -1 /run/user/$U/keyring/ssh /run/user/$U/gcr/ssh /run/user/$U/openssh_agent 2>/dev/null | wc -l
# U6 other processes of the user whose environment NAMES a GitHub variable (reads environ, prints a count only)
for e in /proc/[0-9]*/environ; do tr '\0' '\n' < "$e" 2>/dev/null | cut -d= -f1 | grep -qE '^(GH_|GITHUB_)' && echo 1; done | wc -l
# U7 for options C and E
stat -c '%a %U %n' /home/michaeldaley /home/michaeldaley/.local/bin /home/michaeldaley/builds /home/michaeldaley/ubuntu-b7-custody 2>&1
grep -E '^HOME_MODE' /etc/login.defs; sysctl -n kernel.apparmor_restrict_unprivileged_userns kernel.yama.ptrace_scope 2>&1
```

Notes on the checks:
- M5's output form depends on the `security` version, so **[Guessing]** that the awk filter is right as written. It prints only application paths and partition identifiers.
- U6 reads other processes' environments into a pipe and prints only a count. Like M6, it obtains values without printing them, so the Founder decides whether it is acceptable.
- U4's `env -i` reproduces the governed condition. It shows that `DBUS_SESSION_BUS_ADDRESS` is not needed: the socket path is fixed by uid.

## 8. What this does not establish

- Whether Apple's CLT system gitconfig sets `osxkeychain` on this MacBook (M1, M3).
- Whether gh uses keychain or insecure storage (M2, M4).
- The ACL of the gh item (M5).
- Whether `GIT_CONFIG_NOSYSTEM` removes Apple's helper (M3).
- The Ubuntu token file's path and mode (U3).
- The Ubuntu gnome-keyring contents (U4).
- Whether Hermes holds a GitHub token (U6).
- Home modes (M9, U7).
- Every claim marked [Likely] on keychain ACL behaviour, which follows Apple's documented model of access lists and partition IDs and was not observed on macOS 27.2.1.
- That `DEC-20261216-02` itself is read correctly as the signed revision 3 (`04d3ea6a…`). The line numbers above refer to that file.

## 9. Sources and side effects

Repository sources:
- `S/tr`, `git show` and `git grep` at `origin/main` `def63a49` and `cefbef52`;
- `S/m7host/DEC-20261216-02-host-reestablishment.signed.md`, `NOTES.md`, `inventory-output.txt` and `key-question.md`.

Public source code fetched read-only on 2026-12-16 into `S/m7iso/docs/ext/`:

| File | Upstream | SHA-256 |
|---|---|---|
| `gh-config.go` | `cli/cli` trunk `internal/config/config.go` | `fcd10c2f…` |
| `gh-go.mod` | `cli/cli` trunk `go.mod`: `zalando/go-keyring v0.2.9`, `godbus/dbus/v5 v5.2.2` | `44205fbf…` |
| `keyring_darwin.go` | `zalando/go-keyring` v0.2.9 | `562ba96d…` |
| `keyring_unix.go` | `zalando/go-keyring` v0.2.9 | `2b50a4bc…` |
| `dbus-conn_other.go` | `godbus/dbus` v5.2.2 `conn_other.go` | `b93f86d7…` |

godbus `conn.go` L77-88 was read from the network only and not saved.

Claude Code 2.1.325 facts are from `AUTH-METHOD.md` and its excerpt files.

Side effects: none on any host. No push, post, sign-in or live provider call.

This is research, not a ruling.
