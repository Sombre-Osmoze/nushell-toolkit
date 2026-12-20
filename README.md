# nushell-toolkit

A personal Nushell configuration toolkit: custom commands, completions, environment
modules, prompt widgets, and scripts — tuned for a **Void Linux / KDE Plasma**
workstation (aarch64, Snapdragon X Elite) with `micro` as the default editor.

The toolkit is a collection of small, self-contained `.nu` files that you source
into your Nushell setup. Nothing is installed globally; pick what you want.

---

## Installation

Add the sources to your `~/.config/nushell/config.nu` (or `env.nu`):

```nu
use /path/to/nushell-toolkit/commands.nu
source /path/to/nushell-toolkit/completions.nu
source /path/to/nushell-toolkit/modules.nu
source /path/to/nushell-toolkit/terminal/configuration.nu
```

Or source individual pieces as needed:

```nu
source /path/to/nushell-toolkit/commands/opencode.nu   # only the opencode commands
source /path/to/nushell-toolkit/completions/git.nu      # only git completions
```

The `nu_scripts/` directory is a git **submodule** (upstream
[nushell/nu_scripts](https://github.com/nushell/nu_scripts)). Initialize it with:

```bash
git submodule update --init --recursive
```

---

## Structure

```
nushell-toolkit/
├── commands.nu               # sources commands/*.nu
├── commands/                 # custom commands
│   ├── gti.nu                # git helpers (typo-proof `gti`)
│   ├── kube.nu               # kubernetes helpers
│   ├── github-billing.nu     # Copilot billing report analysis
│   ├── opencode.nu           # OpenCode agent one-liners (`automations …`)
│   └── gh.nu                 # GitHub org cloning
├── completions.nu            # sources completions/*.nu
├── completions/              # custom tab-completions
│   ├── git.nu                # git branches, commits, tags, remotes…
│   ├── npm.nu
│   ├── docker-compose.nu
│   ├── bottom.nu / tealdeer.nu / zellij.nu
│   └── opencode.nu           # session (id + title) completion
├── modules.nu                # sources nu_scripts modules
├── modules/                  # environment modules
│   ├── swift/mod.nu          # SwiftPM root detection + build path
│   ├── android/mod.nu        # Android SDK environment
│   └── docker/               # (from nu_scripts)
├── library/                  # reusable functions
│   ├── paths.nu              # `directory tree`
│   └── environments.nu       # `.env` loader
├── terminal/                 # prompt & shell configuration
│   ├── configuration.nu      # editor, prompt, zoxide, table/ls/rm settings
│   ├── shell.nu              # left-prompt dashboard
│   ├── widgets/              # prompt widgets (git, path, swift, android, userhost)
│   ├── colors.nu             # theme
│   ├── aliases.nu            # `raw`
│   ├── void.nu               # Void Linux clipboard aliases
│   ├── windows.nu            # Windows clipboard aliases
│   └── hooks.nu              # reserved for future hooks
├── scripts/                  # standalone scripts
│   ├── GitHub/billing.nu
│   └── Node.js/cleaner.nu
├── keybindings/              # cross-editor keybinding reference (VSCode/micro/Kate)
└── nu_scripts/               # git submodule (upstream nu_scripts)
```

---

## Commands

### `gti` — git helpers

Typo-proof git shortcuts (run `gti` instead of `git`).

```nu
gti status                    # porcelain status parsed into a table
gti branch base my-feature    # new branch from the remote default (or --base/--remote)
```

- `status` — `git status --porcelain` parsed as `{status, file}`.
- `branch base <branch>` — create a branch from a base reference, with
  `--base(-b)` and `--remote(-r)` (remote completes via `remote list`).
- `remote list` — list remotes.

### `kube` — kubernetes helpers

On sourcing, auto-detects a `*kubeconfig` file in the current directory and sets
`$env.KUBECONFIG`.

```nu
kube pods       # kubectl get pods      | from ssv
kube deploy     # kubectl get deployment | from ssv
kube ingress    # kubectl get ingress    | from ssv
kube secrets    # kubectl get secrets    | from ssv
```

### `github-billing` — Copilot usage reports

Parse GitHub Copilot usage-report CSVs (from GitHub billing) into tables.

```nu
github-billing summary report.csv            # gross/discount/net per user
github-billing detail  report.csv            # every user × SKU combination
github-billing user    report.csv <username> # SKU breakdown for one user
```

### `automations` — OpenCode agent one-liners

Wrap `opencode run` for the commit / test / review agents, with optional session
continuation.

```nu
automations commit                        # commit message for staged changes
automations write-tests "parseEmail"      # tests via junior-dev agent
automations review                        # critical review of the diff
```

All three accept `--session(-s) <id>` (tab-completes id + title) or
`--continue(-c)` (continue the last session). `automations commit` also takes
`--prompt(-p)` to override the default prompt.

### `gh` — GitHub org cloning

```nu
CloneOrganizationRepositories <org> [limit]
```

Clones all repositories of an organization (parallel, `gh repo list`).

---

## Completions

Custom tab-completions registered for external commands:

| Command | What it completes |
|---------|-------------------|
| `git` | branches, commits, tags, remotes, subcommands |
| `npm` | npm subcommands/scripts |
| `docker-compose` | services |
| `bottom` / `tealdeer` / `zellij` | their subcommands/flags |
| `opencode run` | `--session` → session id + title (via `opencode api`) |

---

## Environment modules

### Swift (`modules/swift/mod.nu`)

On sourcing, walks up from `$PWD` to find the nearest `Package.swift` and sets
`$env.SWIFT_PROJECT_ROOT`. Derives a unique, stable per-worktree build cache path
(`$XDG_CACHE_HOME/swift-build/<name>-<hash>`) so two worktrees with the same
basename don't collide.

### Android (`modules/android/mod.nu`)

Sets `$env.ANDROID_SDK_ROOT` / `ANDROID_HOME`, prepends `cmdline-tools/latest/bin`
to `$PATH`, and detects the nearest Android project (`build.gradle(.kts)`) as
`$env.ANDROID_PROJECT_ROOT`.

```nu
android verify-sdk   # checks platform-tools / cmdline-tools / build-tools / platforms
```

### Docker (`modules/docker/`)

Re-exported from the `nu_scripts` submodule.

---

## Library

- **`directory tree [of?]`** (`library/paths.nu`) — returns the ancestor-path
  chain of a directory as `{name, path}` rows (used by the prompt widgets).
- **`get-env [file]`** (`library/environments.nu`) — load a `.env` file into a
  record, skipping comments and empty lines.

---

## Terminal

### Prompt (`terminal/configuration.nu` + `shell.nu`)

- Editor: `micro` (`$env.EDITOR` / `$env.VISUAL`).
- `$env.PROMPT_COMMAND` = `dashboard create_left_prompt` — a multi-line prompt
  assembled from conditionally-shown **widgets**:
  - `userhost_widget` — user@host
  - `git_widget` — branch/status inside a git repo
  - `swift_widget` — Swift project indicator
  - `android_widget` — Android project indicator
  - `path_widget` — current directory
- Config: banner off, clickable `ls`, `rm` always-trash, dotted table mode,
  compact datetime (`%d %b %H:%M`).

### Clipboard aliases

- **Void Linux** (`terminal/void.nu`): `paste` = `wl-paste`, `copy` = `wl-copy`.
- **macOS** (`terminal/macos.nu`): `paste` = `pbpaste`, `copy` = `pbcopy`.
- **Windows** (`terminal/windows.nu`): `paste` = `powershell Get-Clipboard`,
  `copy` = `xcopy.exe`.

### Misc

- `raw` = `open -r` (`terminal/aliases.nu`).
- `terminal/hooks.nu` is reserved for future environment hooks.

---

## Scripts

Standalone, not auto-sourced:

- **`scripts/GitHub/billing.nu`** — fetch/process GitHub billing data.
- **`scripts/Node.js/cleaner.nu`** — clean up Node.js projects.

---

## Keybindings

`keybindings/` is a **cross-editor keybinding reference** (source of truth:
VSCode), mapping navigation/editing keys across VSCode, `micro`, and Kate:

- `Alt` = line-level navigation (line start/end, select-to-line).
- `Ctrl` = action-level (go to line/definition, move line).
- `Ctrl+Shift` = panel/visibility toggles.
- `micro` bindings live in `keybindings/micro.json`.

---

## Dependencies

- **Nushell** ≥ 0.117
- External tools, per module:
  - `git` (gti, completions)
  - `kubectl` (kube)
  - `gh` (gh, github-billing)
  - `opencode` (automations, opencode completions)
  - `zoxide` (prompt, sourced from `~/.zoxide.nu`)
  - `wl-clipboard` (Void clipboard aliases)

---

## Platform notes

- Primary target: **Void Linux (aarch64)** + KDE Plasma.
- `terminal/void.nu` and `terminal/windows.nu` swap clipboard aliases per platform.
- The Android module assumes the SDK at
  `~/Developer/Toolchains/Android` (edit `sdk_root` in `modules/android/mod.nu` to
  change it).
