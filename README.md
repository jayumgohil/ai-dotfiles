# ai-dotfiles

Personal AI tool configuration — portable across machines and tools.

## Structure

```
ai-dotfiles/
├── shared/
│   └── instructions.md        # Universal preferences (all tools read from here)
├── copilot/
│   ├── copilot-instructions.md # GitHub Copilot CLI user-level config
│   └── AGENTS.md               # Copilot agent behavior defaults
├── cursor/
│   └── .cursorrules            # Cursor AI rules
├── claude/
│   └── CLAUDE.md               # Claude Code user-level config
├── scripts/
│   └── setup.sh                # One-command setup for new machines
└── README.md
```

## Quick Start

```bash
# Clone on any machine
git clone <your-repo-url> ~/ai-dotfiles

# Run setup (creates symlinks, sets env vars)
bash ~/ai-dotfiles/scripts/setup.sh

# Reload shell
source ~/.bashrc  # or ~/.zshrc
```

## What Gets Linked

| Tool | Source | Destination |
|------|--------|-------------|
| Copilot CLI | `copilot/copilot-instructions.md` | `~/.copilot/copilot-instructions.md` |
| Copilot CLI | `copilot/AGENTS.md` | `~/.copilot/AGENTS.md` |
| Cursor | `cursor/.cursorrules` | `~/.cursorrules` |
| Claude Code | `claude/CLAUDE.md` | `~/.claude/CLAUDE.md` |

## How It Works

- **`shared/instructions.md`** contains your universal preferences (workflow, quality, code style, git policy).
- Tool-specific files in `copilot/`, `cursor/`, `claude/` reference the shared file and add tool-specific settings.
- **`COPILOT_CUSTOM_INSTRUCTIONS_DIRS`** env var points Copilot CLI to `shared/` for additional context.
- Project-level configs (`.github/copilot-instructions.md`, `AGENTS.md`, `.github/skills/`) still apply on top — they're in each repo's git history.

## Customization

Edit `shared/instructions.md` for preferences that apply everywhere.
Edit tool-specific files for tool-only behavior.

## Adding a New Tool

1. Create a directory: `mkdir windsurf/`
2. Add its config file with a reference to `shared/instructions.md`
3. Add a symlink step in `scripts/setup.sh`
