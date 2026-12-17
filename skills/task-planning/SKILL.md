---
name: task-planning
description: Create a concise, scoped implementation plan before editing multiple files or making architectural changes. Use for non-trivial features, migrations, or cross-module refactors.
---

# Task Planning

Before editing code on multi-file, risky, or architectural tasks, write a brief, concrete plan.

## Plan Structure (Keep Under 20 Lines)
1. **Goal**: One sentence stating the exact outcome.
2. **Affected Files**: List only the files to create, edit, or delete (verified on disk).
3. **Approach & Invariants**: Key design choices, data flow, and existing behaviors that must not break.
4. **Acceptance Checks**: Exact lint, typecheck, build, or test commands that will prove the change works.

## Rules
- Inspect relevant files and callers BEFORE writing the plan so paths and symbols are real.
- Flag ambiguities or missing requirements upfront instead of guessing.
- Keep scope locked to the plan; if a new requirement surfaces mid-task, update the plan before expanding edits.
