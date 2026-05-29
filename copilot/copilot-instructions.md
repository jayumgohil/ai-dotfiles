# GitHub Copilot — User-Level Instructions

# Import shared preferences
@../shared/instructions.md

---

## Copilot-Specific Settings

### Delegate-First
Before writing code, explore the project structure, then invoke the appropriate skill if one exists.

### Parallel by Default
Launch independent agents in one message. Run reviewer agent in background while building or testing.

### Workflow Tracking
Track work in `.agentlog/<branch>/<agent>/workflow.md` with Quick Context block:
```markdown
## Quick Context
**Goal:** [what we're building]
**Current:** [current step]
**Next:** [immediate next action]
**Blockers:** [any blockers, or "none"]
```

### Agent Behavior
- Never create files in repository root. Agent output → `.agentlog/<branch>/`.
- Don't use backwards-compatibility shims, rollback plans, or backup files.
- Don't add obvious comments for self-explanatory code.
- Never ask permission for testing, installing dev deps, or running verification.
- Before implementing any pattern, read the referenced exemplar file completely.
- All timeouts/sleeps must assume slow 1-core machines.
