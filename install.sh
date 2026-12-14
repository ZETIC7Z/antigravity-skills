#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.agent/skills" "$HOME/.agent/rules" "$HOME/.gemini/config/skills" "$HOME/.gemini/antigravity"
cp -R "$REPO_DIR/skills/." "$HOME/.agent/skills/"
cp -R "$REPO_DIR/skills/." "$HOME/.gemini/config/skills/"
cp -R "$REPO_DIR/rules/." "$HOME/.agent/rules/"
cp "$REPO_DIR/rules/workflow.md" "$HOME/.gemini/config/GEMINI.md"

if [[ "${1:-}" == "--local-jetbrains" ]]; then
  cp "$REPO_DIR/config/mcp_config.local-jetbrains.json" "$HOME/.gemini/config/mcp_config.json"
  cp "$REPO_DIR/config/mcp_config.local-jetbrains.json" "$HOME/.gemini/antigravity/mcp_config.json"
else
  cp "$REPO_DIR/config/mcp_config.json" "$HOME/.gemini/config/mcp_config.json"
  cp "$REPO_DIR/config/mcp_config.json" "$HOME/.gemini/antigravity/mcp_config.json"
fi

echo "Installed Antigravity skills, rules, and MCP config into $HOME/.agent and $HOME/.gemini"
