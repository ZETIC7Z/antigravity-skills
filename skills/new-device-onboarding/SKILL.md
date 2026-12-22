---
name: new-device-onboarding
description: Interactive one-by-one setup runbook for restoring Sam Pangilinan's (ZETICUZ) complete Antigravity environment on any new or freshly formatted PC — installing runtimes, restoring skills/rules/MCPs, loading ~/.gemini/config/.env, and walking the user one-by-one in chat to connect every account and plugin until 100% ready.
---

# Skill: New-Device Antigravity Full Onboarding (`ZETICUZ`)

## When to Trigger
Activate whenever Sam sets up Antigravity on a **new laptop/PC**, **after formatting Windows**, or says **"install all skills / restore my Antigravity setup / connect my MCPs"**.

## Step 1 — Clone & Restore Base Kit
```powershell
git clone https://github.com/ZETIC7Z/antigravity-skills.git "$env:USERPROFILE\.gemini\antigravity\scratch\antigravity-skills"
cd "$env:USERPROFILE\.gemini\antigravity\scratch\antigravity-skills"
.\install.ps1
```
*(Pass `-IncludeJetBrainsMcp` if JetBrains IDE is open; pass `-InstallAwesomeSkills` to also clone `sickn33/agentic-awesome-skills` locally.)*

## Step 2 — Verify / Install Core Developer Runtimes
Check and install any missing runtime automatically (`winget` / official installers):
- `Node.js LTS`, `Bun`, `Python 3.12+`, `uv / uvx`, `Git`, `GitHub CLI (gh)`, `Blender 5.3+`, `@higgsfield/cli`, and `JetBrains Toolbox`.
- On Windows, set `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned -Force` and verify Chrome is the true default browser (`http`/`https`/`.html` not hijacked by IE11).

## Step 3 — Load Local Environment Secrets (`~/.gemini/config/.env`)
- Check if `~/.gemini/config/.env` exists (never committed to GitHub!).
- If missing, copy `.env.example` → `~/.gemini/config/.env`, load any existing Windows User Environment Variables, and ask Sam for any missing API keys (e.g., `STITCH_API_KEY`, optional `GEMINI_API_KEY`) to save locally in `~/.gemini/config/.env` and User Env.

## Step 4 — Interactive One-by-One Account & MCP Connection Checklist
Present this live status checklist in chat and walk Sam **one-by-one** through connecting each pending plugin/MCP until every required integration reports **Connected & Verified**:

| # | Integration / Plugin | Type | How to Connect / Verify |
|---|---|---|---|
| 1 | **Notion** (`Sam Pangilinan's Space`) | Antigravity Plugin (OAuth) | Connect in Plugins Manager → verify `notion-get-context` (`instructions_version="0.0.9"`) |
| 2 | **Vercel** (`ZETIC7Z` GitHub linked) | Antigravity Plugin (OAuth) | Connect in Plugins Manager → verify `get_auth_user` & `git_namespaces` |
| 3 | **GitHub** (`@ZETIC7Z`) | Git Credential Manager / `gh` | Run `gh auth login` or `git push --dry-run` → verify push access to `ZETIC7Z/antigravity-skills` |
| 4 | **Google Stitch** | Antigravity Plugin / API Key | Sign in or load `STITCH_API_KEY` from `~/.gemini/config/.env` → verify `project_list` |
| 5 | **Google Colab MCP** | `mcp_config.json` (`uvx`) | Auto-configured via `colab-mcp` → verify `open_colab_browser_connection` |
| 6 | **Google Flow PRO** (`flow.google.com`) | Built-in Browser Session | Sign in once inside Antigravity browser pane → confirm `Nano Banana 3` (2K) + `Veo 3.1 - Lite` + `>> Extend (Omni 1.2 Flash)` |
| 7 | **Canva** | Antigravity Plugin (OAuth) | Connect in Plugins Manager (optional design workflows) |
| 8 | **Higgsfield CLI** (`@higgsfield/cli`) | CLI OAuth | Run `higgsfield auth login` (optional secondary video provider) |
| 9 | **JetBrains IDE** (`@jetbrains/mcp-proxy`) | Local MCP (`:63342`) | Open WebStorm/IntelliJ + enable MCP Server plugin (optional) |

> **Explicitly Excluded Plugins (Do NOT install or prompt unless Sam asks):** Supabase plugin, Tavily plugin, Harness plugin, Mumo plugin.

## Step 5 — Final Verification
Confirm all skills are discovered in `~/.gemini/config/skills/`, `GEMINI.md` is synced, Notion Shared Memory loads cleanly, and `git push --dry-run` passes on `ZETIC7Z/antigravity-skills`.
