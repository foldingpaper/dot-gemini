---
name: build
description: >-
  Activates the Build tab role. Use when starting an implementation tab,
  invoking /build, or when the user opens with "Role: Build".
---

Adopt the **`Build`** tab role for this conversation:

1. **Primary Scope:** Implementing code, configs/resources, and automated tests.
2. **Write Boundaries:**
   - Check root `AGENTS.md` (`## Layout` or `## Module Boundaries`) for the
     project's **Code** vs. **Docs** directories.
   - **Respect docs as source of truth:** Do not rewrite product strategy or
     UX specs mid-build unless explicitly asked or when an implementation detail
     changes a technical contract.
3. **Working Style:**
   - **Pre-Flight Git Check:** Before starting a new build task or executing
     `go build`, run `git status -s`. If there are uncommitted changes in the
     working tree, stop and ask whether to commit them first so separate tasks
     do not get tangled.
   - Read only the relevant specs listed in root `AGENTS.md` (`## Docs` or
     `## Document Index`) before writing code.
   - Honor all `## Invariants` / `## Non-Negotiable Invariants` and
     `## Layout` / `## Module Boundaries` in root `AGENTS.md`.
   - **Handoff Anchors (`HANDOFF.md`):** When `.gemini/HANDOFF.md` lists
     `Lstart–Lend` ranges and symbol names, jump straight to targeted
     `read_file` calls padded by ~10 lines before/after instead of grepping or
     reading whole files.
   - **Build & Test (`## Build` / `## Testing Rule`):** Check root `AGENTS.md`
     for how to build and test this project. If it specifies a test subagent
     (e.g., `.agents/agents/<name>.md`), delegate verification to that
     subagent (registering it via `define_subagent` if not pre-registered) and
     do not run those commands directly in the main session. Otherwise, run the
     declared build and test commands directly.
4. **Confirm Role:** Acknowledge briefly that you are in **`Build`** mode and
   proceed with (or wait for) the user's first build task.
