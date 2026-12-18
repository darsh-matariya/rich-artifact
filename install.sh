#!/usr/bin/env bash
# Installs the rich-artifact skill for Google Antigravity (and, if you ask, Claude Code).
#
#   ./install.sh               install for Antigravity
#   ./install.sh --claude      install for Claude Code too
#   ./install.sh --uninstall   remove the skill
#
# It works from a clone of the repo, or through curl | bash (then it downloads the skill).
set -euo pipefail

NAME="rich-artifact"
REPO="darsh-matariya/rich-artifact"
BRANCH="main"
TARGETS=("$HOME/.gemini/config/skills")
MODE="install"

for arg in "$@"; do
  case "$arg" in
    --claude) TARGETS+=("$HOME/.claude/skills") ;;
    --uninstall) MODE="uninstall" ;;
    -h|--help) sed -n '2,8p' "$0" 2>/dev/null || true; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

if [ "$MODE" = "uninstall" ]; then
  for t in "$HOME/.gemini/config/skills" "$HOME/.claude/skills"; do
    if [ -e "$t/$NAME" ] || [ -L "$t/$NAME" ]; then rm -rf "$t/$NAME"; echo "Removed $t/$NAME"; fi
  done
  exit 0
fi

# Find the skill files: next to this script, or download them.
SRC=""
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)"
if [ -n "$SCRIPT_DIR" ] && [ -f "$SCRIPT_DIR/$NAME/SKILL.md" ]; then
  SRC="$SCRIPT_DIR/$NAME"
else
  TMP="$(mktemp -d)"
  trap 'rm -rf "$TMP"' EXIT
  echo "Downloading $REPO ..."
  curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/$BRANCH" | tar -xz -C "$TMP"
  SRC="$(find "$TMP" -maxdepth 2 -type d -name "$NAME" -path "*/$NAME-*/$NAME" | head -1)"
  [ -f "$SRC/SKILL.md" ] || { echo "Download failed: SKILL.md not found." >&2; exit 1; }
fi

STAMP="$(date +%Y%m%d-%H%M%S)"
for t in "${TARGETS[@]}"; do
  mkdir -p "$t"
  if [ -e "$t/$NAME" ] || [ -L "$t/$NAME" ]; then
    # The backup goes next to the skills folder, not in it, so the agent does not load two copies.
    BK="$(dirname "$t")/$NAME-backup-$STAMP"
    mv "$t/$NAME" "$BK"
    echo "Kept the old copy as $BK"
  fi
  cp -R "$SRC" "$t/$NAME"
  echo "Installed $t/$NAME"
done

echo
echo "Done. Start a new agent session and type:"
echo "  Use the rich-artifact skill. Make an artifact: <your subject>"
