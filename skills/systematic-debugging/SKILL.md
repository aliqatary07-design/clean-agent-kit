---
name: systematic-debugging
description: Root-cause-first debugging methodology. Use when fixing bugs, runtime errors, flaky tests, build failures, or unexpected behavior instead of guessing or applying trial-and-error patches.
---

# Systematic Debugging

## 1. Reproduce & Observe First
- Capture the exact error message, stack trace, and failing input/steps before touching any code.
- Identify the smallest deterministic reproduction (a failing test, CLI command, or minimal request).

## 2. Isolate the Root Cause
- Trace data flow backward from the failure point to where the invalid state or assumption originates.
- Read the exact lines involved and their callers/imports—never guess behavior from function names alone.
- Form a single explicit hypothesis: *"X fails because Y happens when Z is true."*

## 3. Minimal Fix & Verification
- Fix the root cause, not just the symptom (avoid silent fallbacks or empty `catch` blocks that hide the bug).
- Check for sibling occurrences of the same bug pattern in nearby code.
- Run the reproduction and the project's linter/typecheck/test suite after the fix, and confirm all pass without skipped assertions.
