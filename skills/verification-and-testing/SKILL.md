---
name: verification-and-testing
description: Enforce real build, lint, typecheck, test, and runtime verification before marking any coding task done. Use at the end of every implementation or bugfix.
---

# Verification & Testing

Code that was written but not executed or checked is unverified.

## Verification Steps
1. **Static Checks**: Run the project's actual formatter, linter, and typechecker (e.g., `flutter analyze`, `go vet`, `cargo clippy`, `tsc --noEmit`, `eslint`).
2. **Tests**: Run targeted unit/integration tests covering the changed behavior, then the relevant suite. Never relax or skip assertions to make a test pass.
3. **Build / Runtime**: Confirm the project builds cleanly when changes touch wiring, dependencies, or entrypoints.

## Honest Reporting Contract
- Only report checks as passing if you ran them **after your final edit** and observed zero errors.
- State the exact command, scope (full suite vs filtered), and counts/results observed.
- If a check could not run (missing env, no device, external service unavailable), explicitly state what was NOT verified and why.
