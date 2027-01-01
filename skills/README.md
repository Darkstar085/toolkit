# Skills

Personal AI agent skills maintained by Sipun Ku Mahanta (`Darkstar085`).

| Skill | Category | What it covers | License |
|---|---|---|---|
| [`git-standards`](git-standards/SKILL.md) | Git & GitHub | Conventional Commits, pre-commit guardrails, `Signed-off-by`, GitHub description/topics, and manual CI defaults. | MIT |
| [`design`](design/SKILL.md) | UI & Visual Design | Mockup-first workflow, core visual craft, OKLCH palettes, web layouts, motion, and Jetpack Compose patterns (Vitro Liquid Glass, concentric pills, bouncy sheets, lens-lift sliders, accent picker, About page, Settings icon consistency). | MIT |
| [`anti-slop`](anti-slop/SKILL.md) | Copy & UI Polish | Combined humanizer + mobile/web anti-AI-slop pass for prose, docs, commits, Jetpack Compose apps, and web UIs. | CC-BY-4.0 |

## Using locally

Copy or symlink any skill folder into your agent's skills directory (for example `~/.gemini/config/skills/`):

```powershell
Copy-Item -Recurse skills\git-standards, skills\design, skills\anti-slop "$HOME\.gemini\config\skills\"
```

Copyright (c) 2027 Sipun Ku Mahanta `<sipunkumar85@gmail.com>`. See individual skill files for third-party credits.
