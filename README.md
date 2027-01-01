<p align="center">
  <img src="https://user-images.githubusercontent.com/29405483/138224247-544d09ea-9106-4cec-9ac2-08ccb4d19fe0.png" alt="Darkstar toolkit banner">
</p>

# toolkit

Personal setup scripts, Android device source/build helpers, and AI skills.

## Layout

```text
toolkit/
├── devices/
│   ├── avicii/   # OnePlus Nord (avicii) source and kernel scripts
│   ├── land/     # Xiaomi Redmi 3S (land) source script
│   └── whyred/   # Xiaomi Redmi Note 5 Pro (whyred) build, HAL, kernel, and source scripts
├── setup/        # Machine, shell, Git, SSH, and CLI setup scripts
├── skills/       # AI agent skills and reusable instructions
├── .gitignore
└── README.md
```

## Getting started

```bash
git clone https://github.com/Darkstar085/toolkit.git
```

For ROM device scripts, clone into the root of your ROM source tree (for example `~/lineage/toolkit`).

## Setup scripts

| Script | What it does |
|---|---|
| `setup/git.sh` | Sets global Git user details and adds workflow aliases. |
| `setup/ssh_bootstrap.sh` | Checks `git`/`gh` (installs dependencies on Termux), authenticates with GitHub, clones the private `Darkstar085/ssh-keys` repo into a temp directory, and runs its `setup.sh`. |
| `setup/environment_setup.sh` | Installs AOSP build dependencies, GitHub CLI (`gh`), `android-udev-rules`, and `repo` on Ubuntu/Debian/Mint. |
| `setup/bash_it.sh` | Installs Bash-it and switches the default theme from `bobby` to `zork`. |
| `setup/crowdin_setup.sh` | Installs Crowdin CLI (`crowdin3.deb`) and required Python packages. |
| `setup/ksau_index.sh` | Installs `rclone`, `jq`, and `global_index_source`, then runs `ksau setup`. |

Run any setup script from the repo root:

```bash
bash setup/git.sh
bash setup/ssh_bootstrap.sh
```

## Device scripts

Run device scripts from your ROM source directory:

```bash
bash toolkit/devices/<device>/<script>.sh
```

Example:

```bash
bash toolkit/devices/whyred/darkstar.sh
bash toolkit/devices/whyred/build.sh superior
```

Available folders:

- `devices/avicii/` (`avicii.sh`, `kernel.sh`)
- `devices/land/` (`darkstar.sh`)
- `devices/whyred/` (`build.sh`, `darkstar.sh`, `hals.sh`, `kernel.sh`)

## Git aliases

`setup/git.sh` configures the Git identity and adds these aliases:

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

## Skills

| Skill | Purpose |
|---|---|
| [`skills/git-standards`](skills/git-standards/SKILL.md) | Conventional Commits, pre-commit guardrails, `Signed-off-by`, GitHub metadata, and manual CI defaults. |
| [`skills/design`](skills/design/SKILL.md) | Mockup-first workflow, core visual craft, OKLCH color, web layouts, and Jetpack Compose patterns (Vitro Liquid Glass, concentric pills, sheets, sliders, accent picker, About & Settings). |
| [`skills/anti-slop`](skills/anti-slop/SKILL.md) | Combined humanizer and anti-AI-slop checklist for prose, commits, mobile apps, and web UIs. |

See [`skills/README.md`](skills/README.md) for install instructions and license notes.
