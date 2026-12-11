#!/usr/bin/env bash
set -euo pipefail

# Agentic SDLC Project Initializer
# Usage: ./init-project.sh /path/to/target-project-dir

TARGET_DIR="${1:-.}"

# Prevent target paths starting with '-' from being misinterpreted as CLI flags
case "$TARGET_DIR" in
  -*)
    echo "❌ Error: Target directory cannot start with '-': $TARGET_DIR" >&2
    exit 1
    ;;
esac

echo "🚀 Initializing Agentic SDLC Environment in: $TARGET_DIR"

mkdir -p -- "$TARGET_DIR/.agents/rules"
mkdir -p -- "$TARGET_DIR/docs/templates"
mkdir -p -- "$TARGET_DIR/skills/agentic-sdlc"

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

# Safe copy function: refuses symlinks and creates collision-safe backups if files differ
safe_copy() {
  local src="$1"
  local dest="$2"

  if [ -L "$dest" ]; then
    echo "  ❌ Refusing to overwrite symlink at $dest" >&2
    exit 1
  fi

  if [ -f "$dest" ]; then
    if cmp -s -- "$src" "$dest"; then
      echo "  ℹ️  $dest is already up to date."
      return 0
    else
      local base_backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
      local backup="$base_backup"
      local counter=1
      while [ -e "$backup" ] || [ -L "$backup" ]; do
        backup="${base_backup}.${counter}"
        counter=$((counter + 1))
      done
      echo "  ⚠️  $dest exists and differs. Backing up to $backup"
      cp -p -- "$dest" "$backup"
    fi
  fi

  cp -- "$src" "$dest"
}

# Copy AGENTS.md, CLAUDE.md, rules, docs dashboard, templates, and skills safely
safe_copy "$SCRIPT_DIR/AGENTS.md" "$TARGET_DIR/AGENTS.md"
safe_copy "$SCRIPT_DIR/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"

for rule in "$SCRIPT_DIR/.agents/rules/"*.md; do
  [ -f "$rule" ] && safe_copy "$rule" "$TARGET_DIR/.agents/rules/$(basename -- "$rule")"
done

safe_copy "$SCRIPT_DIR/docs/INITIATIVES.md" "$TARGET_DIR/docs/INITIATIVES.md"

for tmpl in "$SCRIPT_DIR/docs/templates/"*.md; do
  [ -f "$tmpl" ] && safe_copy "$tmpl" "$TARGET_DIR/docs/templates/$(basename -- "$tmpl")"
done

safe_copy "$SCRIPT_DIR/skills/agentic-sdlc/SKILL.md" "$TARGET_DIR/skills/agentic-sdlc/SKILL.md"

echo ""
echo "✅ Agentic SDLC files successfully installed!"
echo "📁 Structure:"
echo "   - $TARGET_DIR/AGENTS.md (Google Antigravity entrypoint)"
echo "   - $TARGET_DIR/CLAUDE.md (Claude Code entrypoint)"
echo "   - $TARGET_DIR/.agents/rules/ (3 universal SDLC rules)"
echo "   - $TARGET_DIR/docs/INITIATIVES.md"
echo "   - $TARGET_DIR/docs/templates/ (PRD & Execution Plan templates)"
echo "   - $TARGET_DIR/skills/agentic-sdlc/SKILL.md"
echo ""
echo "💡 Tip: Add a .github/CODEOWNERS file with your GitHub handle/team and enable Branch Protection on main."
echo "🎉 You can now start pair-programming with Antigravity or Claude Code!"
