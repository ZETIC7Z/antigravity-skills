#!/usr/bin/env bash
set -euo pipefail

INCLUDE_JETBRAINS=false
INSTALL_AWESOME=false
for arg in "$@"; do
  case "$arg" in
    --local-jetbrains) INCLUDE_JETBRAINS=true ;;
    --awesome-skills) INSTALL_AWESOME=true ;;
  esac
done

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AGENT_DIR="$HOME/.agent"
GEMINI_CONFIG="$HOME/.gemini/config"
GEMINI_AGY="$HOME/.gemini/antigravity"

mkdir -p "$AGENT_DIR/skills" "$AGENT_DIR/rules" "$GEMINI_CONFIG/skills" "$GEMINI_AGY"

cp -R "$REPO_DIR/skills/"* "$AGENT_DIR/skills/"
cp -R "$REPO_DIR/skills/"* "$GEMINI_CONFIG/skills/"
cp -R "$REPO_DIR/rules/"* "$AGENT_DIR/rules/"
cp "$REPO_DIR/GEMINI.md" "$GEMINI_CONFIG/GEMINI.md"

if [ "$INCLUDE_JETBRAINS" = true ]; then
  MCP_SRC="$REPO_DIR/config/mcp_config.local-jetbrains.json"
else
  MCP_SRC="$REPO_DIR/config/mcp_config.json"
fi
cp "$MCP_SRC" "$GEMINI_CONFIG/mcp_config.json"
cp "$MCP_SRC" "$GEMINI_AGY/mcp_config.json"

if [ ! -f "$GEMINI_CONFIG/.env" ]; then
  cp "$REPO_DIR/.env.example" "$GEMINI_CONFIG/.env"
  echo "[!] Created $GEMINI_CONFIG/.env from template — add your local tokens there (never commit to Git)."
fi

if [ "$INSTALL_AWESOME" = true ]; then
  CATALOG_DIR="$GEMINI_CONFIG/awesome-skills-catalog"
  if [ ! -d "$CATALOG_DIR" ]; then
    git clone --depth 1 https://github.com/sickn33/agentic-awesome-skills.git "$CATALOG_DIR"
  else
    git -C "$CATALOG_DIR" pull --ff-only
  fi
fi

echo "ZETICUZ Antigravity skills, rules, and MCP config restored to $AGENT_DIR and $GEMINI_CONFIG"
