---
name: go-backend
description: Idiomatic Go backend conventions covering explicit error handling, small interfaces, goroutine leak prevention, context-first concurrency, and SQL / distributed SQL query performance. Use when writing or reviewing Go services.
---

# Go Backend Rules

## Error Handling & Naming
- Always handle errors explicitly; never assign errors to `_` unless documented.
- Wrap errors with `fmt.Errorf("context: %w", err)` and inspect with `errors.Is()` / `errors.As()`.
- Keep names idiomatic: short for locals (`i`, `n`, `err`, `ok`), no package stuttering (`user.ID`, not `user.UserID`), proper acronyms (`userID`, `httpClient`).

## Interfaces & Structure
- Accept interfaces, return concrete structs; define small (preferably 1-method) interfaces at the call site.
- Avoid `init()` for business logic, global mutable state, and `any`/`interface{}` where generics fit.

## Concurrency & Goroutine Safety
- Pass `context.Context` as the first parameter of blocking/IO functions; always `defer cancel()` after creating derived contexts.
- Every goroutine must have an explicit termination path (`ctx.Done()`, closed channel, or `sync.WaitGroup`); never fire-and-forget unbounded goroutines.
- Use channels for coordination/ownership transfer and `sync.Mutex`/`sync.RWMutex` for shared state.

## SQL / Distributed SQL Query Performance
- Always use parameterized queries (`?` or `$1`); never concatenate user input into SQL.
- Select only needed columns (avoid `SELECT *` in hot paths), enforce `LIMIT`/keyset pagination, and avoid N+1 queries inside loops.
- Keep transactions short, pass `ctx` (`QueryContext`/`ExecContext`), and ensure `rows.Close()` + `rows.Err()` are checked.

## Testing
- Prefer table-driven tests (`t.Run(tc.name, ...)`) with interface-based mocks; run `go test -race ./...` and `go vet ./...`.
