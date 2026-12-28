---
name: review
description: >-
  Audits staged/recent code changes for Zen-inspired simplicity, DRY reuse, and
  project module boundaries.
---

Perform a focused, token-efficient code review on the current working changes
(`git diff --cached` and `git status -s`).

1. **Discover Context & Scope:**
   - Read root `AGENTS.md` (if present) to check the project's `## Layout` /
     `## Module Boundaries`, `## Invariants`, and any `## Audits`.
   - Inspect ONLY modified and newly added files (do not scan unrelated
     directories).
2. **Audit Criteria:**
   - **Simplicity & Readability:** Favor simple, explicit, flat code (early
     returns/guards over deep nesting) and clear naming over clever
     abstractions.
   - **Pragmatic DRY & Reuse:** Flag duplicated logic or repeated patterns
     that belong in shared modules—while avoiding premature abstraction for
     one-off code.
   - **Module Boundaries & Invariants:** Verify changes respect the
     architecture, separation of concerns, and invariants defined in
     `AGENTS.md`.
   - **Project Audits:** If `AGENTS.md` declares `## Audits` (e.g., domain
     reviewers), remind the user or invoke them if applicable.
3. **Output Format:**
   - Return a concise bulleted list of concrete, high-impact improvements
     (`file:line` + 1-line fix).
   - If the changes are solid, respond with **"Looks clean—ready to commit."**
   - Wait for user approval before applying any edits.
