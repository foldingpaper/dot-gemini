---
name: handoff
description: >-
  Writes a self-contained implementation spec and plan to .gemini/HANDOFF.md
  (Why, What, How, and Piggybacked Quick Fixes) for the Dev tab.
---

Prepare `.gemini/HANDOFF.md` for `/build` and `/validate`:

1. **Overwrite Guard:**
   - If `.gemini/HANDOFF.md` already exists and is non-empty, pause and ask the
     user whether to overwrite it or wait for `/build` + `/validate` to finish
     first.
2. **Write `.gemini/HANDOFF.md`:**
   - Use three main sections:
     - **Why:** The user problem, intent, and purpose (used by `/validate`).
     - **What (Acceptance Criteria):** Observable behavior, constraints, and
       done criteria (used by `/build` and `/validate`).
     - **How (Files & Ranges):** Exact `path`, `Lstart–Lend` ranges, and key
       symbols from inspected files so `/build` skips discovery.
   - Fold 1–3 matching items from `.gemini/HANDOFF_PIGGYBACK.md` (if present)
     into a **Piggybacked Quick Fixes** section and remove them from
     `.gemini/HANDOFF_PIGGYBACK.md`.
3. **Sync Workbench:**
   - Update `.gemini/WORKBENCH.md` only if starting a new feature or logging a
     blocker/assumption (keep it ≤ 20 lines).
4. **Confirm:** Confirm in one line once `.gemini/HANDOFF.md` is written.
