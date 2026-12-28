# dot-gemini

Personal global Antigravity configuration for working across multiple projects
with a consistent, low-friction 2-tab workflow.

## Purpose & Motivation

Most agent setups either repeat the same workflow prompts in every repo or leak
project-specific paths and build commands into global rules. `dot-gemini` splits
the system into two orthogonal layers:

- **Layer 1 (Global — `dot-gemini`):** Owns *how* you work across every repo:
  the `Brainstorm` ↔ `Build` 2-tab loop, `WORKBENCH.md` / `TODO.md` session
  state, `spark`, `park`, `piggyback`, `handoff`, `go build`, `distill`, and
  `review`.
- **Layer 2 (Per-Repo — `<project>/AGENTS.md` & `.agents/`):** Acts like a
  repo's `Makefile`, declaring *what* the project is: code vs. docs layout,
  document index, build/test commands or subagents, and project invariants.
- **Per-Repo State (`.gemini/`):** Ephemeral and session-scoped (`WORKBENCH.md`,
  `TODO.md`, `HANDOFF.md`, `HANDOFF_PIGGYBACK.md`) so state stays isolated per
  project.

### Layer 1 ↔ Layer 2 Contract

Layer 1 skills look for these sections in `<project>/AGENTS.md` (and fall back
to sensible defaults if omitted):

| Layer 1 Action | `AGENTS.md` Section | Purpose |
| :--- | :--- | :--- |
| `/brainstorm` | `## Layout` (or `## Module Boundaries`) | Code (read-only) vs. Docs paths |
| `/brainstorm`, `/distill` | `## Docs` (or `## Document Index`) | Doc roots & progressive-disclosure index |
| `/build`, `go build` | `## Build` (or `## Testing Rule`) | Build & test command or test subagent |
| `/build`, `/review` | `## Invariants` | Non-negotiable rules & boundaries |
| `/review` | `## Audits` *(optional)* | Project-specific audit subagents/skills |
| `piggyback` | `## Tags` *(optional)* | Area tags (defaults: `[Code]`, `[UI]`, `[Docs]`, `[Tests]`) |

### Workspace Override Semantics

Antigravity loads workspace customizations (`.agents/`) with higher priority
than global customizations (`~/.gemini/config/`). That means:

- Generic skills like `/brainstorm`, `/build`, `/distill`, and `/review` live
  here once and work in every repo.
- If a specific project needs custom behavior (for example, a specialized
  `distill` or `review` rule), placing a `SKILL.md` in that repo's
  `.agents/skills/<name>/` automatically overrides the global version without
  touching `dot-gemini`.

## Layout

- `AGENTS.md`: Global Layer 1 rules (symlinked to `~/.gemini/AGENTS.md`).
- `skills/`: Global Layer 1 skills (`brainstorm`, `build`, `distill`, `review`),
  symlinked individually into `~/.gemini/config/skills/`.
- `bin/gp-init`: CLI to bootstrap `AGENTS.md`, `.gemini/`, and `.gitignore` in
  any project (analogous to `git init`).
- `templates/`: Lean `AGENTS.md` starter templates (`minimal`, `ios`, `python`,
  `rust`, `web`).
- `install.sh`: Idempotent installer that symlinks global config and `gp-init`.

## Setup on a New Machine

```sh
git clone <your-private-repo-url> ~/projects/dot-gemini
cd ~/projects/dot-gemini
./install.sh
```

`install.sh` symlinks `AGENTS.md` into `~/.gemini/`, each skill into
`~/.gemini/config/skills/`, and `bin/gp-init` into `~/.local/bin/`, backing up
any existing non-symlink files with a `.bak.<timestamp>` suffix. Machine-local
runtime state (`~/.gemini/antigravity-cli/`, `hooks.json`, credentials) is
never touched.

## Bootstrapping a Project (`gp-init`)

```sh
cd ~/projects/my-new-app
gp-init           # auto-detects stack or uses minimal template
gp-init python    # or: minimal | ios | python | rust | web
gp-init --with-docs
```
