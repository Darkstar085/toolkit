<!-- Copyright (c) 2027 Sipun Ku Mahanta <sipunkumar85@gmail.com> -->

# Global AI Agent Rules

Universal working rules for coding agents (Gemini CLI, Antigravity, Claude Code, Codex, Cursor, Copilot). Copy this file via `setup/ai_sync.ps1` or `setup/ai_sync.sh` into each tool's global instructions path.

---

## Android & Testing

### Device Verification Cleanup
- Whenever creating temporary files on a connected Android device via `adb` for testing or inspection (for example `/sdcard/*.png`, `/sdcard/*.xml`, screenshots, UI dumps, or test data), delete them from the device right after the check.

### Post-Change Device Testing
- After UI or functional changes in an Android app, build, install on an **emulator** (never on the user's Samsung phone unless explicitly asked), and test every affected screen, dialog, bottom sheet, and interactive flow. Capture screenshots, inspect them, tap controls, and check `logcat` for crashes before reporting completion.

### Physical Device (Samsung Phone) & Release Installs
- Never run tests, UI checks, or debug installs on the user's Samsung phone unless the user explicitly asks. Use an Android emulator instead.
- Never uninstall any already-installed app on a physical device for testing.
- When asked to install on the user's phone, build and install the **release build** (`installRelease` or signed release APK), not a debug build.

### Unit & Instrumented Tests
- Whenever adding a feature, fixing a bug, or changing app behavior, add or update debug unit tests (`src/test`) and Android instrumented/Compose UI tests (`src/androidTest`) covering the affected logic, state/preferences, repositories, network/downloaders, viewmodels, dialogs, navigation, and UI flows.
- Add needed test dependencies and small fixture files without waiting to be asked:
  - Include `ui-test-junit4` (`androidTestImplementation`) and `ui-test-manifest` (`debugImplementation`) when changing Compose UI. Prefer non-deprecated `v2` APIs (for example `androidx.compose.ui.test.junit4.v2.createComposeRule`).
  - Keep small real fixture files (audio, images, `.lrc`, JSON) under `src/androidTest/assets/` or `src/test/resources/` so release APKs stay lean.
  - Snapshot and restore real `SharedPreferences` or app state in `@Before`/`@After` (or use isolated temp dirs) so tests leave no leftover data.
  - Run Media3/Android classes that register `Looper`-bound listeners on the main thread (`runOnMainSync`).
- Run both `testDebugUnitTest` and `connectedDebugAndroidTest` on an **emulator** before reporting completion.
- Report exact pass/fail counts from the XML reports (`build/test-results/` and `build/outputs/androidTest-results/`), not just `BUILD SUCCESSFUL`.

---

## Code & Docs

### Minimal Code Comments
- Skip code comments, KDoc, and docstrings unless they explain a non-obvious workaround or constraint the code itself cannot show.

### Incremental Builds
- Rely on incremental builds instead of running `./gradlew clean` or `cargo clean` unless a clean build is actually needed (stale cache or explicit request).

### Keep README Updated
- Whenever adding a feature, changing user-facing behavior, updating setup/requirements, or changing credits, check `README.md` in the same task and update it if anything is outdated or missing. Run `anti-slop` (Prose & Copy mode) on the wording.
- For app READMEs, add one plain, literal emoji on major `##` section headings where it helps scannability (for example `🖼️ Features`, `📸 Screenshots`, `🛠️ Tech Stack`, `📦 Releases`, `📄 License`). Keep bullets, tables, prose, and UI labels free of emoji clutter and avoid cliché hype emojis (such as `✨`, `🚀`, `🔥`).
- Skip `README.md` edits for internal refactors or bug fixes that do not affect documented behavior.

### Toolkit Sync
- Whenever updating any personal skill or global config/rule, mirror the change into `toolkit` (`C:\Users\darkstar\StudioProjects\toolkit`), commit following `git-standards`, and push.

---

## Default Skills & Routing

- **`design`**: Use on every UI build, edit, redesign, or review across web and native mobile. Present 2 to 4 mockup variations first before implementing new designs or redesigns.
- **`anti-slop`**: Use on all prose, READMEs, commit messages, UI copy, mobile apps (Compose/Android), and web UIs to remove AI tells and keep wording plain.
- **`git-standards`**: Use on every commit, amend, rebase, push, PR, GitHub description/topics, and workflow task.
- **`m3-expressive`** *(when installed)*: Pair with `design` for exact Material 3 / Jetpack Compose tokens (shapes, typography, springs, color roles).
- **`hallmark`** *(when installed)*: Use only when building new web pages/sites from scratch. Never on existing designs or mobile native apps.
- **`ponytail` & `gravitas`** *(when installed)*: Keep changes minimal and direct; ground before editing, stay in scope, and verify with fresh checks before reporting completion.

---

## Git & Pre-Commit

- Do not create git commits unless the user explicitly asks to commit.
- Never split related tests or `README.md` updates into standalone `test(...)` or `docs(readme)` commits. Keep them in the same commit as the related code change.
- When refining the previous unpushed commit, amend it (`git commit --amend`) unless the user asks for a new commit.
- Before every commit or push:
  - Check whether `README.md` needs updates.
  - Run the `anti-slop` check and `git-standards` AI Wording Check on staged changes and commit text (no em-dashes, buzzwords, filler, or stray temp/IDE/cache files).
  - Format commits as `<type>(<scope>): <lowercase imperative description>` with contiguous `-` bullets and exact footer `Signed-off-by: S I P U N <sipunkumar85@gmail.com>`.
- Immediately after committing, verify with `git show --stat --format=%B HEAD` and fix/amend right away if anything fails.
- Keep GitHub Actions workflows manual (`workflow_dispatch`) by default unless explicitly requested otherwise.
