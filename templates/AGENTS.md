# MyApp Agent Instructions

## Overview
- Project: `MyApp`
- Purpose: [Brief 1-line description of what MyApp does]
- Primary stack: [e.g., Next.js + Go API / Flutter + Supabase]

## Repository Map
- `apps/web/` — Frontend web application
- `services/api/` — Backend service(s)
- `packages/shared/` — Shared types, schemas, or utilities
- `docs/` — Architecture notes and API specs

## Development Commands
- Install dependencies: `[e.g., pnpm install]`
- Run dev server: `[e.g., pnpm dev]`
- Lint & typecheck: `[e.g., pnpm lint && pnpm typecheck]`
- Run tests: `[e.g., pnpm test]`
- Production build: `[e.g., pnpm build]`

## Project Conventions
- Keep changes scoped to the active task; avoid touching unrelated modules.
- Follow the project's existing state management, routing, and styling patterns.
- Never commit `.env` files, local credentials, or generated build artifacts.
- Verify all lint, typecheck, and test commands pass before reporting completion.
