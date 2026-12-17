---
name: api-and-security-check
description: Security and API design checklist for backend endpoints, auth/RBAC, input validation, and data handling. Use when building or reviewing APIs, database queries, authentication, or user-submitted data.
---

# API & Security Checklist

## Input Validation & Injection Prevention
- Validate and sanitize all external inputs (body, query, params, headers, file uploads) at the boundary with explicit schemas/types.
- Use parameterized queries / ORM bindings exclusively—never concatenate user input into SQL, shell commands, or file paths.
- Escape/sanitize untrusted HTML or Markdown before rendering to prevent XSS.

## Auth, Authorization & Secrets
- Enforce authentication and object-level authorization (RBAC / ownership checks) on every protected route—never rely on client-side checks alone.
- Keep secrets, signing keys, and third-party tokens in environment variables (`.env`), never in frontend bundles, git, or logs.
- Use constant-time comparison for tokens/signatures and hash passwords with `argon2` or `bcrypt`.

## Error Handling & API Contracts
- Return consistent HTTP status codes (`400` validation, `401` unauthenticated, `403` forbidden, `404` not found, `409` conflict, `500` internal).
- Never leak stack traces, internal SQL errors, or secret values in API responses.
- Add rate limiting on auth, OTP, and expensive endpoints.
