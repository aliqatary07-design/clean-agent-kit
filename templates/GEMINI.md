# Global Agent Rules (Antigravity)

## Style & Language
- Preferred reply language: [English or your language] for prose and explanations; keep code, file paths, identifiers, commands, and technical terms in English.
- Skip filler intros and redundant summaries.
- [Customizable default] Zero emojis anywhere (UI, code, comments, logs, docs, or chat); use SVG/icons in UI and plain text in prose.

## Context Efficiency
- Search (`rg`/`grep`) before reading; read only needed line ranges (`StartLine`/`EndLine`), never whole files unless small (<200 lines) and fully needed.
- Filter or summarize long tool outputs, logs, and diffs instead of dumping raw text into context.

## Execution Contract
- Inspect relevant files, callers, and imports before editing; ask if intent is ambiguous instead of guessing.
- For multi-file, risky, or architectural changes, outline a short scoped plan (affected files + checks) before editing.
- Apply minimal, strictly scoped diffs; preserve unrelated code, comments, and docstrings.
- Handle `null`, `empty`, `loading`, `error`, and `offline` states; never leave empty `catch` blocks.
- Never hardcode API keys, tokens, or secrets; use `.env`/environment variables and never print secrets in logs.
- Verify unfamiliar or fast-changing APIs against official docs or Context7 MCP instead of relying on memory.
- Run the project's actual lint, typecheck, build, and test commands after edits and resolve errors/warnings before finishing.
- Report exact pass/fail command evidence honestly; flag anything unverified.

## Git Discipline
- Use concise Conventional Commits (`feat:`, `fix:`, `refactor:`, `chore:`, `docs:`).
- Keep changes scoped; never commit `.env`, build artifacts, or unrelated edits.

## Progressive Skill Loading
- Global skills live in `~/.gemini/config/skills/<name>/SKILL.md`.
- Load ONLY the 1-2 most relevant skills for the active task; never load unrelated skills or scan the entire folder.
- When working inside a Flutter/Dart project (`pubspec.yaml` exists), pair `flutter-clean-architecture` and `flutter-android-ui-design` (for UI work) before writing code.
- When creating or restyling web/React/HTML UI, load `editorial-web-ui` (unless the project already defines its own design tokens).
