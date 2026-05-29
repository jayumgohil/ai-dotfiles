#!/usr/bin/env bash
# Setup script for ai-dotfiles
# Run this on any new machine after cloning the repo.
#
# Usage:
#   git clone <your-repo> ~/ai-dotfiles
#   bash ~/ai-dotfiles/scripts/setup.sh

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "=== AI Dotfiles Setup ==="
echo "Source: $DOTFILES_DIR"
echo ""

# --- GitHub Copilot CLI ---
COPILOT_DIR="$HOME/.copilot"
mkdir -p "$COPILOT_DIR"

symlink() {
    local src="$1" dst="$2"
    if [ -L "$dst" ]; then
        echo "  ↻ Updating symlink: $dst"
        rm "$dst"
    elif [ -e "$dst" ]; then
        echo "  ⚠ Backing up existing: $dst → ${dst}.bak"
        mv "$dst" "${dst}.bak"
    else
        echo "  ✓ Creating symlink: $dst"
    fi
    ln -s "$src" "$dst"
}

echo "→ GitHub Copilot CLI"
symlink "$DOTFILES_DIR/copilot/copilot-instructions.md" "$COPILOT_DIR/copilot-instructions.md"
symlink "$DOTFILES_DIR/copilot/AGENTS.md" "$COPILOT_DIR/AGENTS.md"

# --- Claude Code ---
CLAUDE_DIR="$HOME/.claude"
if command -v claude &>/dev/null || [ -d "$CLAUDE_DIR" ]; then
    echo "→ Claude Code"
    mkdir -p "$CLAUDE_DIR"
    symlink "$DOTFILES_DIR/claude/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
else
    echo "→ Claude Code (skipped — not installed)"
fi

# --- Cursor ---
echo "→ Cursor (.cursorrules)"
symlink "$DOTFILES_DIR/cursor/.cursorrules" "$HOME/.cursorrules"

# --- Shell env var for custom instruction dirs ---
SHELL_RC=""
if [ -f "$HOME/.zshrc" ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -f "$HOME/.bashrc" ]; then
    SHELL_RC="$HOME/.bashrc"
fi

if [ -n "$SHELL_RC" ]; then
    MARKER="# ai-dotfiles"
    if ! grep -qF "$MARKER" "$SHELL_RC" 2>/dev/null; then
        echo "" >> "$SHELL_RC"
        echo "$MARKER" >> "$SHELL_RC"
        echo "export COPILOT_CUSTOM_INSTRUCTIONS_DIRS=\"$DOTFILES_DIR/shared\"" >> "$SHELL_RC"
        echo "  ✓ Added COPILOT_CUSTOM_INSTRUCTIONS_DIRS to $SHELL_RC"
    else
        echo "  ↻ COPILOT_CUSTOM_INSTRUCTIONS_DIRS already in $SHELL_RC"
    fi
fi

echo ""
echo "=== Done! ==="
echo ""
echo "Symlinks created:"
echo "  ~/.copilot/copilot-instructions.md → copilot/"
echo "  ~/.copilot/AGENTS.md               → copilot/"
echo "  ~/.cursorrules                     → cursor/"
[ -d "$CLAUDE_DIR" ] && echo "  ~/.claude/CLAUDE.md                → claude/"
echo ""
echo "To apply shell changes: source $SHELL_RC"
echo ""
echo "Next steps:"
echo "  1. Review and customize shared/instructions.md"
echo "  2. git init && git add -A && git commit -m 'Initial ai-dotfiles'"
echo "  3. Push to GitHub for cross-machine portability"
