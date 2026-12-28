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
- **Tab Scope Discipline:** Keep brainstorming/docs (`/brainstorm`, `/distill`,
  `handoff`) read-only on code directories declared in the project's `AGENTS.md`
  (`## Layout` or `## Module Boundaries`; by default, source files are
  read-only and docs/markdown are writable). Execute code edits only during
  `go build`, `/build`, or explicit build requests.
- **Queue (`piggyback`):** Whenever the user starts a message with `piggyback`,
  append a crisp 1–2 line bullet tagged by area (using `## Tags` from the
  project's `AGENTS.md` if present, otherwise `[Code]`, `[UI]`, `[Docs]`,
  `[Tests]`) to `.gemini/HANDOFF_PIGGYBACK.md` (creating `.gemini/` if needed).
  Confirm in one line.
- **Inspect (`show piggyback`):** Display the currently queued bullets in
  `.gemini/HANDOFF_PIGGYBACK.md`.
- **Sending (`handoff`):** If `.gemini/HANDOFF.md` already exists and is
  non-empty, pause and ask whether to overwrite it or wait for Build to finish
  first. Whenever the user starts a message with `handoff` (with or without
  extra notes), overwrite `.gemini/HANDOFF.md` with a crisp, self-contained
  implementation prompt using three sections: **Goal**, **Files & Ranges**
  (exact `path`, `Lstart–Lend` ranges, and key symbols from inspected files so
  Build skips discovery), and **Acceptance Criteria**. Fold 1–3 matching items
  from `.gemini/HANDOFF_PIGGYBACK.md` into a **Piggybacked Quick Fixes** section
  and remove them from `HANDOFF_PIGGYBACK.md`. Update `.gemini/WORKBENCH.md`
  only if starting a new feature or logging a blocker/assumption. Confirm in
  one line once written.
- **Receiving (`go build`):** Whenever the user types `go build`, first run
  `git status -s`; if uncommitted changes exist, pause and ask whether to commit
  them before editing any files. Once clean (or confirmed), read
  `.gemini/WORKBENCH.md` (if present) and `.gemini/HANDOFF.md`, execute the
  slice using targeted `read_file` calls padded by ~10 lines around listed
  `Lstart–Lend` anchors, verify per `## Build` (or `## Testing Rule`) in the
  project's `AGENTS.md`, and **erase `.gemini/HANDOFF.md`**. Do NOT
  auto-commit—stage modified files (`git add <files>`) and end with a concise
  summary plus a ready-to-run `git commit` command (conventional subject + 2–3
  bullets explaining **why**).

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
