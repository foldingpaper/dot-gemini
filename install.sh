#!/usr/bin/env zsh
set -euo pipefail

DOT_DIR="${0:A:h}"
GEMINI_DIR="$HOME/.gemini"
SKILLS_DIR="$GEMINI_DIR/config/skills"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$GEMINI_DIR" "$SKILLS_DIR" "$BIN_DIR"

link_item() {
  local src="$1"
  local dest="$2"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    mv "$dest" "${dest}.bak.$(date +%Y%m%d%H%M%S)"
  fi
  ln -sfn "$src" "$dest"
  echo "Linked $dest -> $src"
}

# 1. Global Layer 1 rules
link_item "$DOT_DIR/AGENTS.md" "$GEMINI_DIR/AGENTS.md"

# 2. Global Layer 1 skills (individual symlinks preserve machine-local skills)
for existing in "$SKILLS_DIR"/*(N@); do
  target="${existing:A}"
  if [[ "$target" == "$DOT_DIR"/skills/* && ! -d "$target" ]]; then
    rm "$existing"
    echo "Removed stale symlink $existing"
  fi
done
for skill in "$DOT_DIR"/skills/*(N/); do
  link_item "$skill" "$SKILLS_DIR/${skill:t}"
done

# 3. gp-init CLI + stack aliases
link_item "$DOT_DIR/bin/gp-init" "$BIN_DIR/gp-init"
for stack in ios python rust web; do
  link_item "$DOT_DIR/bin/gp-init" "$BIN_DIR/gp-init-$stack"
done

if [[ ":$PATH:" != *":$BIN_DIR:"* ]]; then
  echo "Note: add $BIN_DIR to your PATH to run gp-init from anywhere."
fi
