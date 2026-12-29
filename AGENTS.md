## Global Formatting Preferences
- **Markdown Line Wrapping:** Hard-wrap prose and bullet text in `.md` files at
  80 characters for readability in narrow terminal windows. Keep headings,
  table rows, inline link syntax (`[text](url)`), and fenced code blocks
  unwrapped.

## Workbench & Session State (Per-Repo `.gemini/`)
- **State Files:** `.gemini/WORKBENCH.md` (active task only, ≤ 20 lines),
  `.gemini/TODO.md` (`## Up Next` and `## Parking Lot`), `.gemini/HANDOFF.md`
  (ephemeral build slice), and `.gemini/HANDOFF_PIGGYBACK.md` (ephemeral
  papercuts).
- **Auto-Pickup (Session Start / `pickup`):** Read `.gemini/WORKBENCH.md`
  immediately on startup (if present). If a task is `In Progress` or `Blocked`,
  summarize its status and next step in 2 lines without asking what to work on.
  If `Done` or empty, read `.gemini/TODO.md` and propose promoting item `#1`.
- **Park (`park`):** Whenever the user starts a message with `park`, append a
  crisp 1–2 line bullet to `.gemini/TODO.md` under `## Parking Lot` (creating
  `.gemini/TODO.md` if needed) so out-of-scope ideas do not derail the active
  slice. Confirm in one line.
- **Spark (`spark`):** Whenever the user starts a message with `spark` (or asks
  to catalog lightbulb ideas), append a crisp 1–2 line dated bullet
  (`YYYY-MM-DD`) to `docs/IDEAS.md` if `docs/` exists (otherwise `IDEAS.md`),
  creating the file if needed. Non-actionable inspiration only—never add to
  `TODO.md`. Confirm in one line.
- **Wrap Up (`wrap up`):** Confirm `.gemini/WORKBENCH.md` accurately reflects
  current `Status`, `Assumptions`, and `Blockers` (≤ 20 lines), warn if
  `.gemini/HANDOFF.md` still has an unbuilt slice or `git status -s` is dirty,
  and confirm in one line.

## Tab-to-Tab Handoff & Piggyback Queue
- **Tab Scope Discipline:** Keep `/brainstorm`, `/distill`, and `/handoff`
  read-only on code directories declared in the project's `AGENTS.md`
  (`## Layout` or `## Module Boundaries`; by default, source files are
  read-only and docs/markdown are writable). Execute code edits only during
  `/dev`, `/build`, or explicit implementation requests. If `/distill` or
  `/handoff` is invoked in `/dev` mode—or `/build` or `/validate` in
  `/brainstorm` mode—warn in one line and confirm before proceeding.
- **Queue (`piggyback`):** Whenever the user starts a message with `piggyback`,
  append a crisp 1–2 line bullet tagged by area (using `## Tags` from the
  project's `AGENTS.md` if present, otherwise `[Code]`, `[UI]`, `[Docs]`,
  `[Tests]`) to `.gemini/HANDOFF_PIGGYBACK.md` (creating `.gemini/` if needed).
  Confirm in one line.
- **Inspect (`show piggyback`):** Display the currently queued bullets in
  `.gemini/HANDOFF_PIGGYBACK.md`.
- **Workflow Skills:** Use `/handoff` (Spec), `/build` (Build), and `/validate`
  (Validate) for the 4-step `Spec → Build → Validate → Ship` cycle.

## Token & Tool Efficiency
- **Targeted Reads:** Search for symbols first (`rg -n` or `grep -rn`), then
  read only the relevant line range rather than reading entire files over 250
  lines.
- **Compact Shell Output:** Always use concise flags (`git status -s`,
  `git diff --stat`, `git log -n 5 --oneline`, quiet build/test flags) and pipe
  potentially long outputs through `| head -n 50`.
- **Parallel Tool Calls:** Batch independent file reads and searches into a
  single turn whenever possible.
- **Skip Static Assets:** Never read binary assets, image catalogs, or large
  static data files unless explicitly instructed.

## Customization Health (Fail Loudly)
- If a rule or skill references a named subagent, skill, or tool that is not
  present in your active context, NEVER silently skip it—immediately warn the
  user which customization is missing (and use `define_subagent` if a local
  `.agents/agents/<name>.md` file exists).
