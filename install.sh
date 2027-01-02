#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$ROOT/skills/seo-audit-agents"
TARGET="${1:-all}"
SCOPE="${2:-project}"
PROJECT_ROOT="${3:-$PWD}"
if [[ ! -f "$SOURCE/SKILL.md" ]]; then echo "No se encontró SKILL.md" >&2; exit 1; fi
if [[ "$SCOPE" == "user" ]]; then BASE="$HOME"; elif [[ "$SCOPE" == "project" ]]; then BASE="$PROJECT_ROOT"; else echo "Scope: project|user" >&2; exit 2; fi
install_one() {
  local dest="$1"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" ]]; then echo "Ya existe, no se sobrescribe: $dest" >&2; return 0; fi
  cp -R "$SOURCE" "$dest"
  echo "Instalada: $dest"
}
case "$TARGET" in
 codex) install_one "$BASE/.agents/skills/seo-audit-agents" ;;
 claude) install_one "$BASE/.claude/skills/seo-audit-agents" ;;
 cursor) install_one "$BASE/.cursor/skills/seo-audit-agents" ;;
 gemini) install_one "$BASE/.gemini/skills/seo-audit-agents" ;;
 opencode) install_one "$BASE/.opencode/skills/seo-audit-agents" ;;
 all)
  install_one "$BASE/.agents/skills/seo-audit-agents"
  install_one "$BASE/.claude/skills/seo-audit-agents"
  install_one "$BASE/.cursor/skills/seo-audit-agents"
  install_one "$BASE/.gemini/skills/seo-audit-agents"
  install_one "$BASE/.opencode/skills/seo-audit-agents" ;;
 *) echo "Uso: ./install.sh [codex|claude|cursor|gemini|opencode|all] [project|user] [project-root]" >&2; exit 2 ;;
esac
