# User-Level AGENTS.md

This file is loaded by Copilot CLI from `~/.copilot/AGENTS.md`.
It provides baseline agent behavior across all projects.

## Behavior

@../shared/instructions.md

## Delegate-First

Check for project-level `.github/skills/` before writing code.
Agent decides based on context.

## Parallel Execution

- Launch independent agents in one message.
- Run reviewer in background while building or testing.
- Assign each parallel agent a specific scope to avoid overlap.
