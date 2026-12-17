---
name: cloudflare-workers
description: Cloudflare Workers and Pages best practices covering bindings, runtime limits, caching, observability, and security anti-patterns. Use when authoring or reviewing Workers code.
---

# Cloudflare Workers Best Practices

## Configuration & Bindings
- Keep `compatibility_date` current in `wrangler.toml`/`wrangler.jsonc` and generate `Env` types with `wrangler types` instead of hand-writing them.
- Use Worker bindings (KV, R2, D1, Queues, Durable Objects) directly rather than calling the Cloudflare REST API from inside a Worker.
- Place Workers near regional databases when making sequential queries.

## Observability & Reliability
- Enable both `observability.enabled` and `observability.traces.enabled` in Wrangler config; use structured JSON logging.
- Avoid `ctx.passThroughOnException()` as generic error handling; return explicit structured error responses.

## Runtime Limits & Anti-Patterns
- Never buffer unbounded request/response bodies (`await response.text()`) in memory; stream large payloads.
- Always `await`, return, or pass background promises to `ctx.waitUntil(...)` (calling `ctx.waitUntil`, never destructuring `const { waitUntil } = ctx`).
- Never store per-request mutable state at module scope; pass request context explicitly.
- Use `crypto.randomUUID()` / `crypto.getRandomValues()` (never `Math.random()`) for tokens/IDs, and constant-time Web Crypto comparison for secrets.
- Use the Cache API / `cf` cache headers deliberately for cacheable GET responses.
