param(
  [switch]$IncludeJetBrainsMcp,
  [switch]$InstallAwesomeSkills
)

$ErrorActionPreference = "Stop"
$RepoDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$AgentDir = Join-Path $env:USERPROFILE ".agent"
$GeminiConfig = Join-Path $env:USERPROFILE ".gemini\config"
$GeminiAntigravity = Join-Path $env:USERPROFILE ".gemini\antigravity"

New-Item -ItemType Directory -Force -Path (Join-Path $AgentDir "skills"), (Join-Path $AgentDir "rules"), (Join-Path $GeminiConfig "skills"), $GeminiAntigravity | Out-Null

# 1. Restore all skills, rules, and global GEMINI.md
Copy-Item -Recurse -Force (Join-Path $RepoDir "skills\*") (Join-Path $AgentDir "skills")
Copy-Item -Recurse -Force (Join-Path $RepoDir "skills\*") (Join-Path $GeminiConfig "skills")
Copy-Item -Recurse -Force (Join-Path $RepoDir "rules\*") (Join-Path $AgentDir "rules")
Copy-Item -Force (Join-Path $RepoDir "GEMINI.md") (Join-Path $GeminiConfig "GEMINI.md")

# 2. Restore MCP configuration (Colab MCP + Framer + Context7 + optional JetBrains proxy)
$McpSource = if ($IncludeJetBrainsMcp) { "mcp_config.local-jetbrains.json" } else { "mcp_config.json" }
Copy-Item -Force (Join-Path $RepoDir "config\$McpSource") (Join-Path $GeminiConfig "mcp_config.json")
Copy-Item -Force (Join-Path $RepoDir "config\$McpSource") (Join-Path $GeminiAntigravity "mcp_config.json")

# 3. Prepare local gitignored ~/.gemini/config/.env from .env.example if missing
$EnvTarget = Join-Path $GeminiConfig ".env"
if (-not (Test-Path $EnvTarget)) {
  Copy-Item (Join-Path $RepoDir ".env.example") $EnvTarget
  Write-Host "[!] Created $EnvTarget from template. Fill in your local API tokens there (never commit to Git)." -ForegroundColor Yellow
} else {
  # Load existing non-comment .env entries into CurrentUser environment
  Get-Content $EnvTarget | ForEach-Object {
    if ($_ -match '^\s*([A-Z0-9_]+)\s*=\s*(.+)$') {
      $k = $Matches[1].Trim(); $v = $Matches[2].Trim()
      if ($v) { [System.Environment]::SetEnvironmentVariable($k, $v, 'User') }
    }
  }
  Write-Host "[OK] Loaded local env variables from $EnvTarget" -ForegroundColor Green
}

# 4. Optional: Clone sickn33/agentic-awesome-skills (3,899+ community skills catalog)
if ($InstallAwesomeSkills) {
  $CatalogDir = Join-Path $GeminiConfig "awesome-skills-catalog"
  if (-not (Test-Path $CatalogDir)) {
    git clone --depth 1 https://github.com/sickn33/agentic-awesome-skills.git $CatalogDir
  } else {
    Push-Location $CatalogDir; git pull --ff-only; Pop-Location
  }
  Write-Host "[OK] Synced sickn33/agentic-awesome-skills catalog to $CatalogDir" -ForegroundColor Green
}

Write-Host ""
Write-Host "=== ZETICUZ Antigravity Skills, Rules & MCP Config Restored ===" -ForegroundColor Cyan
Write-Host "Next in Antigravity chat: ask your agent to run 'new-device-onboarding' to walk through connecting:"
Write-Host "  1. Notion (OAuth)   2. Vercel (OAuth)   3. GitHub (@ZETIC7Z)   4. Google Stitch"
Write-Host "  5. Google Colab MCP 6. Google Flow PRO  7. Canva (optional)    8. Higgsfield / JetBrains"
