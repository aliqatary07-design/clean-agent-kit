---
name: anti-overengineering
description: Prevent AI over-engineering by enforcing YAGNI, minimal scoped diffs, and rejecting unrequested abstractions, refactors, or dependencies. Use on any feature or bugfix to keep solutions simple.
---

# Anti-Over-Engineering

## Core Rules
- Implement the simplest solution that satisfies the explicit request.
- Do NOT modify unrequested files, rewrite whole files for small edits, or refactor adjacent working code.
- Do NOT introduce abstractions, factories, wrappers, or config layers for single-use logic.
- Do NOT add new dependencies when standard library or existing project utilities suffice.
- Do NOT add defensive branches or error handling for impossible/unreachable internal states.

## Pre-Delivery Check
1. Every changed line maps directly to the user's request.
2. No speculative future-proofing or unused parameters/exports were added.
3. No simpler alternative was skipped without a concrete technical reason.
