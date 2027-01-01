<h1 align="center">toolkit</h1>

<p align="center">Setup scripts, Android device scripts, and personal AI agent skills.</p>

<p align="center">
  <img src="https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white" alt="Bash">
  <img src="https://img.shields.io/badge/Git-F05032?style=for-the-badge&logo=git&logoColor=white" alt="Git">
  <img src="https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=black" alt="Android">
  <img src="https://img.shields.io/badge/Skills-3-2196F3?style=for-the-badge" alt="Skills">
  <img src="https://img.shields.io/github/last-commit/Darkstar085/toolkit/darkstar?style=for-the-badge&logo=github&logoColor=white&label=Updated&labelColor=24292f&color=0D9488" alt="Last commit">
</p>

<p align="center">
  <a href="#contents">Contents</a> ·
  <a href="#setup-scripts">Setup</a> ·
  <a href="#rules">Rules</a> ·
  <a href="#skills">Skills</a> ·
  <a href="#device-scripts">Devices</a> ·
  <a href="#git-aliases">Git Aliases</a>
</p>

---

## Contents

| Folder | What is inside |
|---|---|
| `setup/` | Git config, SSH bootstrap, AI rules/skills sync, AOSP build environment, Bash-it, Crowdin CLI, and `ksau` index scripts. |
| `rules/` | Universal AI agent rules (`AGENTS.md`) for Gemini, Antigravity, Claude Code, Codex, and other tools. |
| `skills/` | Personal AI agent skills for Git standards, UI design, and anti-slop review. |
| `devices/` | Source, kernel, HAL, and build scripts for `avicii`, `land`, and `whyred`. |

## Setup scripts

Clone the repo and run any setup script from the root:

```bash
git clone https://github.com/Darkstar085/toolkit.git
bash toolkit/setup/git.sh
```

| Script | Purpose |
|---|---|
| `setup/ai_sync.ps1` | Syncs `rules/AGENTS.md` and `skills/` into Gemini, Claude, or Codex on Windows (`-Target gemini\|claude\|codex\|all`). |
| `setup/ai_sync.sh` | Syncs `rules/AGENTS.md` and `skills/` into Gemini, Claude, or Codex on Linux, macOS, or Termux. |
| `setup/git.sh` | Sets global Git user details and adds 20 workflow aliases. |
| `setup/ssh_bootstrap.sh` | Checks `git`/`gh` (installs dependencies on Termux), authenticates with GitHub, clones private `Darkstar085/ssh-keys` into a temp directory, and runs its `setup.sh`. |
| `setup/environment_setup.sh` | Installs AOSP build packages, GitHub CLI (`gh`), `android-udev-rules`, and `repo` on Ubuntu, Debian, or Mint. |
| `setup/bash_it.sh` | Installs Bash-it and switches the default theme from `bobby` to `zork`. |
| `setup/crowdin_setup.sh` | Installs Crowdin CLI (`crowdin3.deb`) and required Python packages. |
| `setup/ksau_index.sh` | Installs `rclone`, `jq`, and `global_index_source`, then runs `ksau setup`. |

## Rules

[`rules/AGENTS.md`](rules/AGENTS.md) holds the global rules for Android testing, code and doc habits, default skill routing, and Git/pre-commit checks. Sync it along with `skills/` in one command:

```powershell
# Windows (gemini, claude, codex, or all)
.\toolkit\setup\ai_sync.ps1 -Target all
```

```bash
# Linux, macOS, or Termux
bash toolkit/setup/ai_sync.sh all
```

See [`rules/README.md`](rules/README.md) for the exact target path used by each tool.

## Skills

| Skill | Category | What it covers | License |
|---|---|---|---|
| [`skills/git-standards`](skills/git-standards/SKILL.md) | Git & GitHub | Conventional Commits, pre-commit guardrails, AI wording check, `Signed-off-by`, metadata, and manual CI defaults. | MIT |
| [`skills/design`](skills/design/SKILL.md) | UI & Compose Design | Mockup-first workflow, core visual craft, OKLCH color, web layouts, and Jetpack Compose patterns (Vitro Liquid Glass, concentric pills, sheets, sliders, accent picker, About, Settings). | MIT |
| [`skills/anti-slop`](skills/anti-slop/SKILL.md) | Copy & UI Polish | Combined humanizer and mobile/web anti-slop rules with a `WP:AISIGNS` word watchlist. | CC-BY-4.0 |

See [`skills/README.md`](skills/README.md) for local install commands and credits.

## Device scripts

<details>
<summary>Show device scripts (avicii, land, whyred)</summary>

Clone into the root of your ROM source tree (for example `~/lineage/toolkit`), then run:

```bash
bash toolkit/devices/<device>/<script>.sh
```

| Device | Codename | Folder | Scripts |
|---|---|---|---|
| OnePlus Nord | `avicii` | `devices/avicii/` | `avicii.sh`, `kernel.sh` |
| Xiaomi Redmi 3S | `land` | `devices/land/` | `darkstar.sh` |
| Xiaomi Redmi Note 5 Pro | `whyred` | `devices/whyred/` | `build.sh`, `darkstar.sh`, `hals.sh`, `kernel.sh` |

Examples:

```bash
bash toolkit/devices/whyred/darkstar.sh
bash toolkit/devices/whyred/build.sh superior
```

</details>

## Git aliases

<details>
<summary>Show all 20 aliases from setup/git.sh</summary>

| Alias | Command | Use case |
|---|---|---|
| `git c` | `commit` | Create a normal commit. |
| `git cp` | `cherry-pick` | Cherry-pick a commit without adding a sign-off. |
| `git cs` | `commit -s` | Create a signed-off commit. |
| `git cps` | `cherry-pick -s` | Cherry-pick a commit with a sign-off. |
| `git ra` | `commit --amend --reset-author --no-edit --quiet` | Amend the last commit with the current author and timestamp without editing the message. |
| `git s` | `status` | Check the full working tree status. |
| `git ss` | `status --short --branch` | Quickly see changed files and branch tracking. |
| `git br` | `branch --show-current` | Show the current branch name. |
| `git bv` | `branch -vv` | List branches with upstream tracking information. |
| `git rh` | `fetch origin && reset --hard origin/<branch>` | Reset the current branch to its remote state. Discards local uncommitted changes. |
| `git fp` | `fetch --prune origin` | Fetch remote updates and remove stale remote-tracking branches. |
| `git up` | `pull --rebase` | Update the current branch with rebase. |
| `git sync` | `fetch origin && status -sb` | Refresh remote state and show branch status. |
| `git d` | `diff` | View unstaged changes. |
| `git ds` | `diff --cached` | View staged changes. |
| `git stat` | `diff HEAD --stat` | Show the current diff summary. |
| `git lg` | `log --oneline --decorate --graph --all` | View compact graphical history. |
| `git last` | `log -1 --stat` | Inspect the latest commit and changed files. |
| `git show` | `show --stat --oneline HEAD` | Show the latest commit summary. |
| `git undo` | `reset --soft HEAD~1` | Undo the latest commit while keeping its changes staged. |

</details>
