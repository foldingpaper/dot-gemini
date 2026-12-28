# Project Agent Guide (`AGENTS.md`)

## Layout
- **Code:** `src/`, `tests/`, `pyproject.toml`
- **Docs:** `docs/`, `README.md`

## Docs
- `README.md` — Overview, environment setup, and CLI usage.

## Build
- **Lint/Typecheck:** `ruff check .` (and `mypy` / `pyright` if configured)
- **Test:** `pytest -q`

## Invariants
- Keep I/O and framework glue at the edges; keep core logic pure and testable.
