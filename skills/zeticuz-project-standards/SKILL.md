---
name: zeticuz-project-standards
description: Enforces Sam Pangilinan's (ZETICUZ / @ZETIC7Z) mandatory GitHub repository standards, MIT License, README format with Vercel Live Preview URL & Star History chart, Vercel production deployment, and automatic backup sync to ZETIC7Z/antigravity-skills after every finished project or skill update.
---

# Skill: ZETICUZ Project, GitHub, Vercel & Auto-Backup Standards

## 1. Mandatory Deliverables on EVERY GitHub Repository (`ZETIC7Z`)
Every project pushed to GitHub under `@ZETIC7Z` MUST include:

### A. `LICENSE` (MIT License — Exact Format)
```text
MIT License

Copyright (c) 2026 Sam Pangilinan (ZETICUZ)

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
```

### B. `README.md` (Standard ZETICUZ Structure)
Every repository `README.md` MUST contain:
1. Project title, badges (Live Demo, License: MIT, Stack), and **Live Preview URL** (Vercel production URL when deployed).
2. Clean feature summary & hero preview image (if visual web project).
3. `## 📁 Project Structure` — clean ASCII directory tree.
4. `## 🚀 Run Locally` — exact single-command run steps (e.g. `bun server.js` or `npm run dev`).
5. `## 👨‍💻 Developer & Attribution`:
   ```text
   SITE DEVELOPED BY: Sam Pangilinan · © 2026
   ```
   - **Portfolio**: [https://www.zeticuz.xyz/](https://www.zeticuz.xyz/)
   - **GitHub**: [@ZETIC7Z](https://github.com/ZETIC7Z)
   - **YouTube**: [@ZETICUZ](https://www.youtube.com/@ZETICUZ)
6. `## ⭐ Star History` (exact dark/light theme picture block):
   ```markdown
   ## ⭐ Star History

   <a href="https://star-history.com/#ZETIC7Z/<REPO_NAME>&Date">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=ZETIC7Z/<REPO_NAME>&type=Date&theme=dark" />
      <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=ZETIC7Z/<REPO_NAME>&type=Date" />
      <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=ZETIC7Z/<REPO_NAME>&type=Date" />
    </picture>
   </a>
   ```

## 2. Vercel Live Showcase Deployment
- Create a dedicated Vercel project for each public showcase / work sample (via Vercel MCP `create_git_project` linked to `ZETIC7Z/<repo>` or `vercel --prod`).
- For static 3D scroll-motion video sites, include `vercel.json` with `Accept-Ranges: bytes` and long-term `Cache-Control` on `/assets/` (`public, max-age=31536000, immutable`) plus `no-store` on `index.html`.
- Always verify the **live production HTTPS Vercel URL** in the browser (`0` console errors, `0` 404s, RAM-Blob playback verified) and embed that exact live URL at the top of `README.md`.

## 3. Mandatory Auto-Backup to `ZETIC7Z/antigravity-skills`
Whenever you **finish a new project**, **learn a new optimization/fix**, or **create/update any skill or rule**:
1. Update the relevant skill(s) in `~/.gemini/config/skills/` and global rules in `~/.gemini/config/GEMINI.md`.
2. Sync all updated skills, rules, and `GEMINI.md` into the local clone of `ZETIC7Z/antigravity-skills`, regenerate/update its `README.md` if new skills were added, and **`git commit && git push`** to `https://github.com/ZETIC7Z/antigravity-skills`.
3. Never commit raw secrets or `.env` files to GitHub — update `.env.example` with variable names only, and keep real tokens strictly in local `~/.gemini/config/.env` and Windows User Environment Variables.
4. Sync lasting project URLs, preferences, and learnings into Sam's private **Notion Shared Memory** (`notion-get-context` with `instructions_version="0.0.9"` first).
