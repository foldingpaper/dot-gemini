# dot-gemini

Personal global Antigravity configuration for working across multiple projects
with a consistent, low-friction 2-tab workflow.

## Purpose & Motivation

Most agent setups either repeat the same workflow prompts in every repo or leak
project-specific paths and build commands into global rules. `dot-gemini` splits
the system into two orthogonal layers:

- **Layer 1 (Global — `dot-gemini`):** Owns *how* you work across every repo:
  the `Brainstorm` ↔ `Dev` 2-tab loop, `WORKBENCH.md` / `TODO.md` session state,
  the 4-step `Spec → Build → Validate → Ship` cycle, and lightweight capture
  triggers (`pickup`, `spark`, `park`, `piggyback`, `wrap up`).
- **Layer 2 (Per-Repo — `<project>/AGENTS.md` & `.agents/`):** Acts like a
  repo's `Makefile`, declaring *what* the project is: code vs. docs layout,
  document index, build/test commands or subagents, and project invariants.
- **Per-Repo State (`.gemini/`):** Ephemeral and session-scoped (`WORKBENCH.md`,
  `TODO.md`, `HANDOFF.md`, `HANDOFF_PIGGYBACK.md`) so state stays isolated per
  project.

### The 4-Step Cycle (`Spec → Build → Validate → Ship`)

Asking the same context that just wrote code to self-certify it invites purpose
drift and missed edge cases. `dot-gemini` separates **defining** the work,
**implementing** it, and **validating** it with fresh eyes before you ship:

| Step | Tab Mode | Skills / Triggers | What Happens |
| :--- | :--- | :--- | :--- |
| **1. Spec** | `/brainstorm` | `/distill`, `/handoff` | Discuss trade-offs (read-only on code). Capture decisions in docs (`/distill`) and write `.gemini/HANDOFF.md` with **Why**, **What**, and **How** (`/handoff`). |
| **2. Build** | `/dev` | `/build` | Implement **What** + **How** from `HANDOFF.md`, run `## Build` tests (or test subagent), leave changes unstaged, keep `HANDOFF.md`, and prompt for `/validate`. |
| **3. Validate** | `/dev` | `/validate` (+ `## Audits`) | Spawn a read-only `validator` subagent to check `git diff` against `HANDOFF.md` (**Why** + **What**), crash-proofing, code quality, and `## Invariants` / `## Verify`. On `PASS`, erase `HANDOFF.md`, suggest `## Audits`, and `git add`. |
| **4. Ship** | Terminal | `git commit` | You review and run the generated `git commit` command outside the agent. |

### Layer 1 ↔ Layer 2 Contract

Layer 1 skills look for these sections in `<project>/AGENTS.md` (and fall back
to sensible defaults if omitted):

| Layer 1 Action | `AGENTS.md` Section | Purpose |
| :--- | :--- | :--- |
| `/brainstorm` | `## Layout` (or `## Module Boundaries`) | Code (read-only) vs. Docs paths |
| `/brainstorm`, `/distill` | `## Docs` (or `## Document Index`) | Doc roots & progressive-disclosure index |
| `/dev`, `/build` | `## Build` (or `## Testing Rule`) | Build & test command or test subagent |
| `/dev`, `/build`, `/validate` | `## Invariants` | Non-negotiable rules & boundaries |
| `/validate` | `## Verify` *(optional)* | Project-specific validation criteria (UX, crash, etc.) |
| `/validate` | `## Audits` *(optional)* | Domain audit subagents/skills (e.g., `pedagogy-reviewer`) |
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
- `skills/`: Global Layer 1 skills (`brainstorm`, `dev`, `distill`, `handoff`,
  `build`, `validate`), symlinked individually into `~/.gemini/config/skills/`.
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
