# Project Workflow, Framer Clone & GitHub Push Standards

1. **Session Memory**: Read `.agent/memory/PROJECT_STATE.md` at the start of every session before scanning files.
2. **Low-Token Reading**: Before reading large files, search by symbol or targeted line range first (`rg` / `view_file` with `StartLine` and `EndLine`) to minimize token consumption.
3. **Plan -> Implement -> Verify**: Follow Plan -> Implement -> Verify for every task. Never claim completion without fresh verification evidence.
4. **Update Project Memory**: After completing any milestone or fix, overwrite/update `.agent/memory/PROJECT_STATE.md` (under 60 lines) with architecture & live URLs, completed fixes, active task & next step, and known gotchas.
5. **Framer Cloning (`Nightteye/uncage`)**: Whenever cloning/rebranding a Framer site, download/export with [`Nightteye/uncage`](https://github.com/Nightteye/uncage) (`npx @nightteye/uncage <url> -o <slug>`) and follow `.agent/skills/framer-clone-rebrand/SKILL.md` and `.agent/skills/framer-design-sync/SKILL.md`.
6. **Mandatory GitHub Push Deliverables (`README.md` + `LICENSE`)**:
   - Every repository pushed to GitHub MUST include an `MIT License` file (`LICENSE`) reading `Copyright (c) 2026 Sam Pangilinan (ZETICUZ)`.
   - Every `README.md` MUST include:
     - `## 📁 Project Structure`
     - `## 👨‍💻 Developer & Attribution` (`SITE DEVELOPED BY: Sam Pangilinan · © 2026`, Portfolio `https://www.zeticuz.xyz/`, GitHub `@ZETIC7Z`)
     - `## ⭐ Star History` pointing to `https://star-history.com/#ZETIC7Z/<repo>&Date` matching [`ZETIC7Z/el-farm-cafe-and-restaurant`](https://github.com/ZETIC7Z/el-farm-cafe-and-restaurant).
7. **GitHub Skills Backup**: When creating or updating any reusable skill or rule in `.agent/`, sync it to `~/.gemini/config/` and update `ZETIC7Z/antigravity-skills` on GitHub so a formatted PC restores all skills automatically.
8. **Mobile Preview Tunnel**: When exposing the dev server for Android mobile viewing, bind to `0.0.0.0`, expose via HTTPS tunnel (`localhost.run`, `untun`, or `cloudflared`), and verify HTTP 200 and console/hydration cleanliness in Chrome DevTools MCP before sharing.
