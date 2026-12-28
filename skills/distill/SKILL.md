---
name: distill
description: >-
  Summarizes finalized decisions from a brainstorming session into the
  project's documentation structure using root AGENTS.md and per-folder
  AGENTS.md conventions.
---

Review our conversation and extract only concrete decisions, design principles,
technical choices, or finalized copy.

1. **Discover Doc Roots & Taxonomy:**
   - Check root `AGENTS.md` (`## Docs`, `## Document Index`, or `## Layout`) to
     identify all declared documentation roots (default: `docs/` if present,
     otherwise `README.md` or `DECISIONS.md`).
   - Read `<doc_root>/AGENTS.md` (if present) for each relevant doc root to
     follow its exact folder taxonomy, file naming rules, and constraints.
2. **Route & Merge Cleanly:**
   - Route each decision to the matching doc root and topic file (creating the
     folder/file only if needed and permitted by `<doc_root>/AGENTS.md`).
   - Merge updates cleanly in place—resolve contradictions rather than
     appending raw chat notes.
   - Follow global markdown wrapping rules (80 chars for prose/bullets; keep
     headings, tables, links, and code blocks unwrapped).
3. **Sync Doc Index:**
   - If you created a brand-new permanent doc, add it (with a concise
     `Read when` trigger) to the project's doc index (`docs/INDEX.md` or root
     `AGENTS.md`).
4. **Summary:**
   - Output a brief bulleted summary of which files were created or updated.
