---
name: git-standards
description: >-
  Personal Git commit message, pre-commit audit, GitHub repository metadata,
  and workflow standards (Conventional Commits with scope, Signed-off-by:
  S I P U N <sipunkumar85@gmail.com>, diff-grounded analysis, and plain
  wording). Use on every git commit, amend, rebase, push, PR, workflow, or
  GitHub description/topics task.
license: MIT
metadata:
  author: Sipun Ku Mahanta (Darkstar085)
  copyright: Copyright (c) 2027 Sipun Ku Mahanta <sipunkumar85@gmail.com>
  version: "2.0.0"
---

<!-- Copyright (c) 2027 Sipun Ku Mahanta <sipunkumar85@gmail.com> -->

# Git & GitHub Standards

Consistent commit messages, safe pre-commit habits, and accurate GitHub metadata grounded in the actual diff. Always run the `anti-slop` skill (Prose & Copy mode) on commit text, descriptions, and README edits so wording stays plain and natural.

## Quick Routing

| Task | Section |
|---|---|
| Before committing, amending, or pushing | [A. Guardrails](#a-guardrails) |
| Picking type and scope | [B. Format, Types & Scopes](#b-format-types--scopes) |
| Writing title, body, and sign-off | [C. Title, Body & Sign-off](#c-title-body--sign-off) |
| Inspecting changes and checking result | [D. Diff Analysis & Verification](#d-diff-analysis--verification) |
| Catching AI slop in commit text and docs | [E. AI Wording Check](#e-ai-wording-check) |
| Writing repo description and topics | [F. GitHub Repository Metadata](#f-github-repository-metadata) |
| Adding or editing GitHub Actions | [G. Workflows & CI](#g-workflows--ci) |

---

## A. Guardrails

- Do not create git commits unless the user explicitly asks to commit.
- Never split related tests or `README.md` updates into standalone `test(...)` or `docs(readme)` commits. Always stage them with the feature, fix, or UI change they belong to.
- When fixing or refining the previous unpushed commit, amend it (`git commit --amend`) instead of stacking a new commit.
- Before every commit or push, check whether `README.md` needs updates for changed features, usage, setup, or credits.
- Never stage temporary, binary, cache, or IDE files (such as `.idea/`, `__pycache__/`, `*.pyc`, `*.deb`, screenshots, or logs).
- Do not include external repository references that do not belong in the repo history.

---

## B. Format, Types & Scopes

Always use Conventional Commits:

```text
<type>(<scope>): <lowercase imperative description>
```

Use an unscoped format (`<type>: <description>`) only when no single scope fits.

### Allowed Types

| Type | Use when |
|---|---|
| `feat` | Adding new functionality or user-facing features |
| `fix` | Fixing bugs, wrong behavior, or regressions |
| `ui` | Improving visual design, layout, or interface polish |
| `docs` | Documentation-only changes |
| `build` | Build setup, dependencies, release builds, or packaging |
| `ci` | CI/CD pipelines and automation |
| `chore` | Maintenance that does not fit another type |
| `refactor` | Restructuring code without changing intended behavior |
| `perf` | Speed or resource efficiency improvements |
| `test` | Test-only changes |
| `style` | Formatting or style-only changes |
| `remove` | Removing obsolete features, files, or dependencies |

Do not invent new types. Choose one primary type based on the overall purpose of the commit, not just which file changed.

### Scope Rules

- Use one short, lowercase, meaningful scope naming the affected area (for example: `settings`, `player`, `files`, `theme`, `update`, `release`, `repo`, `setup`, `skills`, `ci`).
- Never use issue numbers or random IDs as scopes.

---

## C. Title, Body & Sign-off

### Title

1. Imperative, present-tense wording (`add`, `fix`, `move`, not `added` or `fixes`).
2. Lowercase description with no trailing period.
3. Describe the main change instead of listing every file.
4. Avoid vague words (`update`, `improve`, `changes`, `overhaul`) unless the scope makes the meaning specific.

Good:
- `feat(settings): add appearance and update controls`
- `fix(files): open documents from other apps`
- `chore(repo): reorganize scripts into toolkit layout`

Avoid:
- `Updated settings screen`
- `feat: some improvements`
- `fix(files): fixed some bugs.`

### Body

Use a body when the commit covers multiple meaningful changes or the title alone leaves out key context.

```text
- Describe what changed and why
- Group related updates into one bullet
- Keep wording plain from a user's point of view
```

- Use `-` bullets only, with no blank lines between consecutive bullets.
- Leave out granular coordinates, magic numbers, parameter dumps, and internal code jargon (method names, lifecycle callbacks, intent constants, raw config keys) unless needed to understand a fix.
- Do not mention added or updated tests inside a non-`test` commit body.
- Do not repeat the title or add filler sentences.

### Mandatory Sign-off

Every commit message must end with this exact footer after one blank line:

```text
Signed-off-by: S I P U N <sipunkumar85@gmail.com>
```

---

## D. Diff Analysis & Verification

### Before Committing

Never write a commit message from filenames or memory alone. Inspect:

1. Full staged diff against parent commit (`HEAD~1` when amending, not the old draft).
2. Added, modified, renamed, and deleted files.
3. Whether `README.md` or tests belong in the same commit.
4. Anti-slop pass on the message wording (no em-dashes, no hype words, no filler).

### After Committing

Immediately verify the commit with:

```bash
git show --stat --format=%B HEAD
```

Confirm atomic scope, no stray files, clean formatting, exact `Signed-off-by`, and zero AI slop. Amend right away if anything is off.

---

## E. AI Wording Check

Run this check on every commit title, body, README edit, and GitHub description before finalizing (full rules live in `skills/anti-slop`).

### Words to Catch and Replace

| Flagged in commits / docs | Use instead |
|---|---|
| `consolidate` | `combine` or `merge` |
| `utilize`, `leverage`, `harness` | `use` |
| `streamline`, `optimize` (with no metric) | say what got faster or simpler |
| `enhance`, `elevate`, `empower`, `bolster`, `foster` | `improve` (only if specific), `add`, `fix`, `support` |
| `revamp`, `overhaul`, `comprehensively` | say what changed |
| `delve`, `underscore`, `highlight`, `showcase`, `facilitate`, `align` | state the actual action |
| `robust`, `seamless`, `comprehensive`, `holistic`, `meticulous`, `pivotal`, `crucial`, `cutting-edge`, `tailored` | drop it or name the real trait (for example `matched`, `offline`) |
| `ensure` / `ensuring ...`, `highlighting ...` tails | delete the tail or state the real effect |
| `address edge cases effectively`, `improve code quality`, `enhance overall stability` | name the exact edge case or fix |

### Structural Slop in Commits

- Avoid em-dashes (`—`) in titles, bodies, and descriptions.
- Avoid forced 3-item lists when there are really 2 or 4 changes.
- Avoid negative parallelisms (`not just X, but Y`).
- Avoid repeating the diff line by line (`updated variables, refactored functions`). Explain what changed and why.
- Avoid fluffy README intros. Lead with what the project does and how to run or install it.

---

## F. GitHub Repository Metadata

### Description

Format:

```text
[Project purpose] for [platform], powered by [important technology or key trait].
```

Rules:
- One concise sentence in plain English.
- State the real platform and core functionality.
- Highlight distinctive traits (for example offline-first or privacy-friendly) only when implemented.
- No marketing hype, no feature checklists, no emojis, no hashtags, and no repeating the repo name unnecessarily.

### Topics

- Aim for 10 to 20 lowercase, hyphenated, searchable keywords.
- Include only technologies, platforms, and features actually present in the repo.
- Avoid duplicates and unrelated trending tags.

---

## G. Workflows & CI

- Keep GitHub Actions workflows manual (`workflow_dispatch`) by default unless the user explicitly asks for push, PR, or scheduled triggers.

---

## H. Final Checklist

- [ ] Conventional Commit type and meaningful lowercase scope
- [ ] Concise imperative title, lowercase, no trailing period
- [ ] Contiguous `-` bullet body in plain English (no blank lines, no jargon dumps)
- [ ] Passed the AI Wording Check (no buzzwords, vague commit tails, em-dashes, forced triads, or filler)
- [ ] Exact `Signed-off-by: S I P U N <sipunkumar85@gmail.com>` footer
- [ ] Related tests and `README.md` edits included in the same commit
- [ ] No stray IDE, cache, binary, or temporary files staged
- [ ] Verified with `git show --stat --format=%B HEAD`
