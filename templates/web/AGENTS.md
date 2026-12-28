# Project Agent Guide (`AGENTS.md`)

## Layout
- **Code:** `src/`, `app/`, `tests/`, `package.json`
- **Docs:** `docs/`, `README.md`

## Docs
- `README.md` — Local dev setup, scripts, and architecture notes.

## Build
- **Build:** `npm run build` (or `npx tsc --noEmit`)
- **Test:** `npm test`

## Invariants
- Keep UI components thin; isolate state and API logic in dedicated modules.
