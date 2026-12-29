---
name: build
description: >-
  Implements the current .gemini/HANDOFF.md slice, runs build and tests, and
  prepares changes for /validate.
---

Execute the implementation slice in `.gemini/HANDOFF.md`:

1. **Pre-Flight Git Check:**
   - Run `git status -s`. If uncommitted changes exist, pause and ask whether to
     commit or stash them before editing any files.
2. **Read Context:**
   - Read `.gemini/WORKBENCH.md` (if present) and `.gemini/HANDOFF.md`
     (**What** + **How** + **Piggybacked Quick Fixes**).
   - Read only the relevant specs listed in root `AGENTS.md` (`## Docs` or
     `## Document Index`) if needed.
   - Jump straight to targeted `read_file` calls padded by ~10 lines around the
     `Lstart–Lend` anchors listed in `HANDOFF.md`.
3. **Implement & Verify:**
   - Update `.gemini/WORKBENCH.md` (if present) to `Status: In Progress` as
     implementation starts (or `Blocked` if a build/test blocker stops it).
   - Implement the changes respecting `## Layout` / `## Module Boundaries` and
     `## Invariants` in root `AGENTS.md`.
   - Check root `AGENTS.md` (`## Build` or `## Testing Rule`) for how to build
     and test this project. If it specifies a test subagent (e.g.,
     `.agents/agents/<name>.md`), delegate verification to that subagent
     (registering via `define_subagent` if missing) and do not run those
     commands directly in the main session. Otherwise, run the declared build
     and test commands directly.
4. **Hand Off to `/validate`:**
   - Leave modified files **unstaged** and **keep `.gemini/HANDOFF.md`**
     intact so `/validate` can verify against **Why** and **What**.
   - Summarize what was built and the test results, then prompt:
     **"Ready for `/validate`?"**
