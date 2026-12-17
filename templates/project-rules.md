# MyApp Project Rules

## Architecture & Boundaries
- Keep domain logic separate from transport/UI layers.
- Validate all external inputs at API or form boundaries before processing.
- Do not introduce new dependencies without a clear need and justification.

## Data & Security
- Store secrets and environment-specific config in `.env` (never in source files).
- Use parameterized queries for all database operations.
- Redact tokens, passwords, and PII from application logs and error responses.

## UI & States
- Every async view must handle `loading`, `empty`, `error`, and `content` states.
- Use accessible semantic elements and keyboard-navigable controls.

## Verification
- Run `[lint command]`, `[typecheck command]`, and `[test command]` after every change.
- Include exact command results when summarizing completed work.
