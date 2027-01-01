#!/usr/bin/env bash
# Copyright (c) 2027 Sipun Ku Mahanta <sipunkumar85@gmail.com>
set -euo pipefail

TARGET="${1:-gemini}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
RULES_FILE="$REPO_ROOT/rules/AGENTS.md"
SKILLS_DIR="$REPO_ROOT/skills"

sync_target() {
    local name="$1"
    local rules_dest="$2"
    local skills_dest="$3"

    mkdir -p "$(dirname "$rules_dest")" "$skills_dest"
    cp "$RULES_FILE" "$rules_dest"

    for dir in "$SKILLS_DIR"/*/; do
        [ -d "$dir" ] || continue
        local skill_name
        skill_name="$(basename "$dir")"
        rm -rf "$skills_dest/$skill_name"
        cp -r "$dir" "$skills_dest/$skill_name"
    done

    echo "Synced [$name]:"
    echo "  rules  -> $rules_dest"
    echo "  skills -> $skills_dest"
}

run_one() {
    case "$1" in
        gemini) sync_target "gemini" "$HOME/.gemini/GEMINI.md" "$HOME/.gemini/config/skills" ;;
        claude) sync_target "claude" "$HOME/.claude/CLAUDE.md" "$HOME/.claude/skills" ;;
        codex)  sync_target "codex"  "$HOME/.codex/AGENTS.md"  "$HOME/.codex/skills" ;;
        *)
            echo "Usage: $0 [gemini|claude|codex|all]" >&2
            exit 1
            ;;
    esac
}

if [ "$TARGET" = "all" ]; then
    for t in gemini claude codex; do run_one "$t"; done
else
    run_one "$TARGET"
fi
