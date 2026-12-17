---
name: vercel-react
description: React and Next.js performance, bundle size, Server Component, and Vercel deployment best practices. Use when writing, reviewing, or optimizing React/Next.js apps.
---

# Vercel React & Next.js Best Practices

## 1. Eliminate Waterfalls (Critical)
- Start independent async operations in parallel (`Promise.all()`); defer `await` into the branch where the value is actually needed.
- In API routes and Server Components, kick off promises early and `await` late; wrap slow subtrees in `<Suspense>` to stream UI.

## 2. Bundle Size & Loading (Critical)
- Import modules directly; avoid barrel file re-exports (`index.ts`) that defeat tree-shaking.
- Use `next/dynamic` for heavy client components and load analytics/third-party scripts after hydration.

## 3. Server & Client Performance
- Keep Server Components (`RSC`) free of module-level mutable request state; minimize serialized props passed to Client Components.
- Deduplicate per-request server fetches with `React.cache()`, and authenticate Server Actions like API routes.
- Derive state during render instead of syncing via `useEffect`; keep effect dependencies primitive and use `startTransition` for non-urgent updates.
- Never define components inside components; use ternary (`? :`) instead of `&&` when rendering numbers/booleans conditionally.

## 4. Vercel Deployment Checks
- Keep environment variables scoped (`NEXT_PUBLIC_*` only for safe client values), validate `next build` locally before deploying, and avoid dynamic non-analyzable `fs` paths that bloat serverless function traces.
