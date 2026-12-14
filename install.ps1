param(
  [switch]$IncludeJetBrainsMcp
)

$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$AgentDir = Join-Path $env:USERPROFILE ".agent"
$GeminiConfig = Join-Path $env:USERPROFILE ".gemini\config"
$GeminiAntigravity = Join-Path $env:USERPROFILE ".gemini\antigravity"

New-Item -ItemType Directory -Force -Path (Join-Path $AgentDir "skills"), (Join-Path $AgentDir "rules"), (Join-Path $GeminiConfig "skills"), $GeminiAntigravity | Out-Null

Copy-Item -Recurse -Force (Join-Path $RepoDir "skills\*") (Join-Path $AgentDir "skills")
Copy-Item -Recurse -Force (Join-Path $RepoDir "skills\*") (Join-Path $GeminiConfig "skills")
Copy-Item -Recurse -Force (Join-Path $RepoDir "rules\*") (Join-Path $AgentDir "rules")
Copy-Item -Force (Join-Path $RepoDir "rules\workflow.md") (Join-Path $GeminiConfig "GEMINI.md")

$McpSource = if ($IncludeJetBrainsMcp) { "mcp_config.local-jetbrains.json" } else { "mcp_config.json" }
Copy-Item -Force (Join-Path $RepoDir "config\$McpSource") (Join-Path $GeminiConfig "mcp_config.json")
Copy-Item -Force (Join-Path $RepoDir "config\$McpSource") (Join-Path $GeminiAntigravity "mcp_config.json")

Write-Host "Antigravity skills, rules, and MCP config restored to $AgentDir and $GeminiConfig"
