---
name: rust-systems
description: Safe, idiomatic Rust rules for ownership, explicit Result/Option error handling, async safety, minimal dependencies, and clippy hygiene. Use when writing or reviewing Rust crates.
---

# Rust Systems Rules

## Structure & Dependencies
- Keep crates focused by domain; library code in `src/lib.rs`, binaries in `src/main.rs` or `src/bin/`.
- Keep public APIs small and documented; avoid adding crates when `std` suffices.
- Commit `Cargo.lock` for applications; follow repo convention for libraries.

## Ownership, Types & Error Handling
- Prefer borrowing (`&T`, `&mut T`, `&str`, `&[T]`) over `.clone()` unless ownership is required.
- Model domain states with `enum` and `struct` rather than raw strings or booleans.
- Use `Option<T>` for absence and `Result<T, E>` for fallible paths; avoid `unwrap()`/`expect()` outside tests and startup invariants.
- Use `thiserror` for libraries and `anyhow` (with `.context(...)`) for applications; never discard errors silently with `let _ = ...`.

## Concurrency & Async Safety
- Do not hold `std::sync::Mutex` or blocking locks across `.await` points.
- Offload blocking CPU or sync IO to `tokio::task::spawn_blocking`.
- Propagate cancellation cleanly instead of leaving detached background tasks; avoid fighting the borrow checker with unnecessary `Arc<Mutex<_>>`.
- Never use `unsafe` unless the safety invariant is documented and tested.

## Verification
- Run `cargo fmt --check`, `cargo clippy -- -D warnings`, and `cargo test` before finishing.
