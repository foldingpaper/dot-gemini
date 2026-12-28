# Project Agent Guide (`AGENTS.md`)

## Layout
- **Code:** `Sources/`, `Apps/`, `Tests/`, `Package.swift`
- **Docs:** `docs/`, `README.md`

## Docs
- `docs/INDEX.md` — Read only the spec relevant to the active task.

## Build
- **Build:** `swift build` (or `xcodebuild -quiet`)
- **Test:** `swift test`

## Invariants
- Keep core/domain modules free of `SwiftUI` / `UIKit` imports.
- Do not add dependencies without discussing trade-offs first.
