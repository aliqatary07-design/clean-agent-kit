---
name: spec-and-tdd
description: Draft a brief mini-spec and follow Red-Green-Refactor TDD for new, ambiguous, or testable business/algorithmic features. Skip for small fixes, simple edits, or pure UI tweaks.
---

# Spec & TDD

## Lightweight Brainstorm & Mini-Spec
Use only for new, ambiguous, or non-trivial features. Skip for clear single-file edits, bug fixes, or pure UI tweaks.
1. If requirements have real gaps, ask at most 2-3 brief clarifying questions; otherwise go straight to a short spec.
2. Draft a 4-6 bullet mini-spec: goal, inputs/outputs, key edge cases, and out-of-scope items.
3. Pause for user confirmation before writing production code on large or ambiguous changes.

## TDD Cycle (Red-Green-Refactor)
Apply to testable logic (Go rules, Rust utilities, parsers, pure functions):
1. **Red**: Write the smallest failing test covering target behavior and primary edge case first; confirm it fails for the right reason.
2. **Green**: Write the minimal production code needed to make the test pass.
3. **Refactor**: Simplify only when needed while keeping tests passing.
- **Escape Hatch**: Skip strict TDD for pure UI layout, config/docs, or repos lacking a test harness; state this plainly instead of fabricating tests or installing an unrequested test framework.

## Delegation
Rely on `task-planning` for multi-file execution plans, `systematic-debugging` for bugs, and `verification-and-testing` for final build/lint/test runs.
