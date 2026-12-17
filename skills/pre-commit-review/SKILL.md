---
name: pre-commit-review
description: Pre-commit diff audit to catch bugs, leftover debug logs, leaked secrets, and missing edge cases before committing. Use when the user asks to review changes, prepare a commit, or verify work before finishing.
---

# Pre-Commit Review Checklist

1. **Inspect the Diff**: Run `git status` and `git diff` (staged and unstaged) to verify only intended files are modified.
2. **No Secrets or Artifacts**: Ensure `.env`, API keys, tokens, credentials, and build/temp artifacts are not staged or hardcoded.
3. **No Debug Leftovers**: Check for leftover `console.log`, `print`, `debugPrint`, commented-out blocks, or unused imports.
4. **Edge Cases & Error Handling**: Verify null/empty/loading/error/offline paths and ensure no empty `catch` blocks exist.
5. **Scope & Cleanliness**: Confirm changes are minimal, unrelated code/comments are untouched, and linter/typecheck/tests pass.
6. **Commit Message**: Suggest or use a concise Conventional Commit (`feat:`, `fix:`, `refactor:`, `chore:`, `docs:`).
