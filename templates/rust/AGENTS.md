# Project Agent Guide (`AGENTS.md`)

## Layout
- **Code:** `src/`, `tests/`, `Cargo.toml`
- **Docs:** `docs/`, `README.md`

## Docs
- `README.md` — Crate overview and usage.

## Build
- **Build:** `cargo build` (and `cargo clippy --all-targets`)
- **Test:** `cargo test`

## Invariants
- Prefer explicit error propagation (`Result`) over `.unwrap()` in library code.
