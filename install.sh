#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$ROOT/skills/seo-audit-agents"
TARGET="${1:-all}"
SCOPE="${2:-project}"
PROJECT_ROOT="${3:-$PWD}"

[[ -f "$SOURCE/SKILL.md" ]] || { echo "No se encontró SKILL.md" >&2; exit 1; }
if [[ "$SCOPE" == "user" ]]; then
  BASE="$HOME"
elif [[ "$SCOPE" == "project" ]]; then
  BASE="$PROJECT_ROOT"
else
  echo "Scope: project|user" >&2; exit 2
fi

install_skill() {
  local dest="$1"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" ]]; then
    echo "Skill existente, no se sobrescribe: $dest"
  else
    cp -R "$SOURCE" "$dest"
    echo "Skill instalada: $dest"
  fi
}

install_agents() {
  local platform="$1" source="$ROOT/$2" dest="$BASE/$3" file
  [[ -d "$source" ]] || { echo "No existe el origen de agentes: $source" >&2; return 1; }
  mkdir -p "$dest"
  for file in "$source"/*; do
    [[ -f "$file" ]] || continue
    if [[ -e "$dest/$(basename "$file")" ]]; then
      echo "Agente existente, no se sobrescribe: $dest/$(basename "$file")"
    else
      cp "$file" "$dest/"
      echo "Agente $platform instalado: $dest/$(basename "$file")"
    fi
  done
}

install_target() {
  case "$1" in
    codex)
      install_skill "$BASE/.agents/skills/seo-audit-agents"
      install_agents codex ".codex/agents" ".codex/agents"
      ;;
    antigravity)
      install_skill "$BASE/.agents/skills/seo-audit-agents"
      if [[ "$SCOPE" == "user" ]]; then
        install_agents Antigravity ".agents/agents" ".gemini/config/agents"
      else
        install_agents Antigravity ".agents/agents" ".agents/agents"
      fi
      ;;
    claude)
      install_skill "$BASE/.claude/skills/seo-audit-agents"
      install_agents Claude ".claude/agents" ".claude/agents"
      ;;
    cursor)
      install_skill "$BASE/.cursor/skills/seo-audit-agents"
      install_agents Cursor ".cursor/agents" ".cursor/agents"
      ;;
    gemini)
      install_skill "$BASE/.gemini/skills/seo-audit-agents"
      install_agents "Gemini CLI" ".gemini/agents" ".gemini/agents"
      ;;
    opencode)
      install_skill "$BASE/.opencode/skills/seo-audit-agents"
      if [[ "$SCOPE" == "user" ]]; then
        install_agents OpenCode ".opencode/agents" ".config/opencode/agents"
      else
        install_agents OpenCode ".opencode/agents" ".opencode/agents"
      fi
      ;;
    *) echo "Destino no válido: $1" >&2; return 2 ;;
  esac
}

case "$TARGET" in
  codex|antigravity|claude|cursor|gemini|opencode) install_target "$TARGET" ;;
  all)
    for target in codex antigravity claude cursor gemini opencode; do install_target "$target"; done
    ;;
  *)
    echo "Uso: ./install.sh [codex|antigravity|claude|cursor|gemini|opencode|all] [project|user] [project-root]" >&2
    exit 2
    ;;
esac
