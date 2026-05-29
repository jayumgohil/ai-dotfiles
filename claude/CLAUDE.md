# Claude Code — User-Level Instructions
# Place at ~/.claude/CLAUDE.md or symlink there.

# See ../shared/instructions.md for full details. Key points:

## Communication
- Concise. Sacrifice grammar for brevity.
- State which repo/module findings belong to.

## Workflow
- Plan before code. Get approval on non-trivial changes.
- One concern per change. No refactoring mixed with features.
- Track work in docs/<branch>/ or .agentlog/<branch>/.
- Resume sessions by reading tracking files first.

## Quality
- No "done" without build/test evidence.
- Fix = complete fix. Reproduce first. Root cause, not symptom.
- Confidence ≥80% before acting. Security ≥90%.
- Try 5-10 approaches before asking for help.

## Code Style (C++ projects)
- snake_case, Allman braces, RAII, no exceptions, no lambdas.
- No magic numbers. No TODO in code. Comments explain "why".

## Git
- Read-only by default. Never push/commit without explicit request.

## Testing
- TDD: failing test → implement → verify → refactor.
- Deterministic. 10+ iterations for bug fixes.
- CI-aware timeouts (2-3x dev machine).
