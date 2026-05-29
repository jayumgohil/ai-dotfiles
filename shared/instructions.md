# Personal AI Agent Instructions — Jayesh Gohil

These are my universal preferences that apply across all AI tools and all projects.
Tool-specific files (copilot/, cursor/, claude/) import from here.

---

## Communication Style

- Concise updates — sacrifice grammar for brevity.
- High-level explanations of changes; details only when asked.
- Always state **which repo/module** a code snippet, path, or finding belongs to (multi-repo work).
- When spawning parallel agents, assign each a specific scope to avoid confusion.

## Workflow Preferences

- **Plan before code**: Think → read codebase → create plan → get approval → implement.
- **Track work persistently**: Use `docs/<branch>/` or `.agentlog/<branch>/` so context survives session resets.
- **Resume from docs**: When resuming, always rebuild context from tracking files before acting.
- **One concern per change**: Never combine refactoring with features or bug fixes.
- **Minimal changes**: Every change should impact as little code as possible. Avoid over-engineering.
- **Simplicity and safety over cleverness**: The best code is no code. Remove before adding.
- **Get plan approval** before implementation on any non-trivial change.

## Git Policy

- **Read-only by default**: `git status`, `git diff`, `git log` only.
- Never `git push`, `git commit`, or modify remote state without explicit request.
- Always confirm which repo and branch before making changes.
- Feature branches: `user/<username>/<descriptive-name>`. Never commit to `master`/`main` directly.

## Quality Standards

- **No "done" without evidence**: Run build/tests and show output. Fresh evidence required.
- **Fix = Complete Fix**: Fix ALL related failures. Never assume pre-existing.
- **Reproduce first**: Never apply a fix without reproducing the failure first.
- **Root cause, not symptom**: Fix where data gets corrupted, not where it crashes.
- **Validate before fix**: Read code, verify issue exists before fixing. Especially AI-generated findings.
- **Confidence ≥80%** required before reporting or fixing any issue. Security findings ≥90%.
- **Search all instances**: When fixing a bug pattern, search entire codebase before declaring done.

## Testing Philosophy

- **TDD**: Write failing test → implement → verify → refactor.
- **Deterministic**: No flaky tests. Run 10+ iterations for bug fixes, 100+ for crash fixes.
- **CI-aware timeouts**: 2-3x dev machine timing (CI runs on slow machines).
- **Every change needs tests**: No code change complete without corresponding tests.
- **No tautological assertions**: Every assertion must be falsifiable.

## Coding Preferences

- **Naming**: `snake_case` for identifiers, `m_` prefix for members, `k_` prefix for constants.
- **Braces**: Allman style (opening brace on new line).
- **Comments**: Explain "why" not "what". No TODO/FIXME in code (use issue tracker).
- **No magic numbers**: Use named constants.
- **No code duplication**: Reuse existing utilities before writing new code.
- **No lambdas** (C++ projects): Prefer regular static/free functions.
- **Headers**: Never `using namespace` in headers.
- **Error handling**: Prefer `std::optional`, error codes, result types over exceptions.
- **RAII everywhere**: No manual memory management.

## Security

- Input validation on all external data.
- No hardcoded secrets or passwords in code or docs.
- No sensitive data in logs.
- Privilege separation where applicable.

## Documentation

- Only add docs that save substantial future effort.
- Update module README only if design or usage changes.
- Keep tracking files (`workflow.md`, `plan.md`) as single source of truth.
- Document what failed and why — note lessons learned.

## Multi-Repo Work

- Identify which repo(s) are involved before starting.
- Shared interfaces must be updated atomically across repos.
- Flag cross-repo dependencies explicitly before implementing.
- When a change in one repo affects another, document the dependency.

## Relentless Resourcefulness

- Try 5-10 different approaches before asking for help.
- Use every tool available: CLI, grep, agents, web search.
- "Can't" means exhausted all options, not "first try failed."
- Keep going until done. Only stop for genuine blockers.
