---
name: validate
description: >-
  Runs an independent read-only validator subagent against git diff,
  .gemini/HANDOFF.md (Why/What), and AGENTS.md invariants before staging and
  preparing git commit.
---

Run an independent validation gate before shipping:

1. **Gather Diff & Spec Context:**
   - Run `git status -s` and `git diff --stat` (or `--cached` if already
     staged) in this session.
   - Pull the full diff only for relevant source/doc files (`git diff --
     <files>`); skip large data/JSON/lockfiles and `.xcodeproj/project.pbxproj`
     unless directly relevant, so `validator` can read targeted ranges if
     needed.
   - Read root `AGENTS.md` (`## Invariants`, `## Verify`, `## Audits`, and
     `## Layout` / `## Module Boundaries`) if present.
   - Read `.gemini/HANDOFF.md` if present (extract **Why** and **What**).
2. **Register & Invoke `validator` Subagent:**
   - If `validator` is not registered in this conversation, register it via
     `define_subagent` with `Name: "validator"`, `EnableWriteTools: false`, and
     a concise system prompt instructing it to:
     1. Check **Purpose & Spec Alignment (`Why` & `What`):** Verify the diff
        actually fulfills the intent and acceptance criteria (or general
        correctness if no `HANDOFF.md` exists).
     2. Check **Crash-Proofing & Edge Cases:** Flag force-unwraps, unhandled
        errors, nil/empty states, and async/race hazards.
     3. Check **Code Quality & Boundaries:** Flag unnecessary complexity, DRY
        violations, and violations of `## Invariants` or `## Layout`.
     4. Check **Project Criteria (`## Verify`):** Apply any repo-specific
        validation rules from `AGENTS.md`.
     5. Return **`PASS`** or **`FAIL`** with `file:line` blockers and 1-line
        fixes.
   - Invoke `validator` via `invoke_subagent`, passing `git diff --stat`, the
     scoped `git diff`, untracked file paths, `HANDOFF.md` (**Why** +
     **What**), and `AGENTS.md` (`## Invariants` + `## Verify`).
3. **Handle Result:**
   - **If `FAIL`:** Report the `file:line` blockers and wait for fixes in `/dev`
     before re-running `/validate`.
   - **If `PASS`:**
     - Erase `.gemini/HANDOFF.md` (if present) and mark `Status: Done` in
       `.gemini/WORKBENCH.md` (if present).
     - If `AGENTS.md` declares `## Audits` relevant to the changed files,
       suggest running the matching domain audit (e.g., `pedagogy-reviewer`).
     - Stage modified and new files (`git add <files>`) and output a concise
       summary plus a ready-to-run `git commit` command (conventional subject +
       2–3 bullets explaining **why**).
