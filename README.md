# Antigravity Skills, Framer Clone Workflows & IDE Rules (`ZETIC7Z`)

> **Portable cloud-synced library of Antigravity skills, rules, Framer [`Nightteye/uncage`](https://github.com/Nightteye/uncage) rebranding runbooks, JetBrains Educational Pack IDE workflows, and lean remote MCP configurations.**  
> Built so formatted PCs and new remote cloud sandboxes restore the complete development stack in one command.

---

## ✨ What Is Included

- **Framer Clone & Rebrand (`framer-clone-rebrand` & `framer-design-sync`)**: Complete runbooks for cloning any Framer site via `npx @nightteye/uncage <url> -o <slug>`, running locally, preserving full Framer animations & sticky/sheet motion, rendering uncropped mobile book covers, adding desktop intro splash videos, 3D book covers, review source logos, `mailto:` contact forms, dash-free advance SEO + custom `og-image.jpg` + JSON-LD + `sitemap.xml`/`robots.txt`, and `SiteProtection` anti-copy guards.
- **JetBrains IDE Integration (`jetbrains-ide-integration`)**: Setup and inspection workflows for **JetBrains Educational Pack** IDEs (WebStorm, IntelliJ IDEA Ultimate, PyCharm Pro, GoLand, Rider, CLion, RustRover, DataGrip, PhpStorm, RubyMine) including the `@jetbrains/mcp-proxy` MCP server (`IDE_PORT=63342`) and Qodana CLI checks.
- **Spec, Plan & Verification Core (`brainstorming`, `writing-plans`, `systematic-debugging`, `verification-before-completion`, `caveman`)**: Structured planning, root-cause debugging, strict completion verification, and low-token responses.
- **Global Workflow Rules (`rules/workflow.md` / `GEMINI.md`)**: Automatically enforces lightweight `.agent/memory/PROJECT_STATE.md`, `Nightteye/uncage` Framer cloning, standardized `README.md` + `MIT License` on every GitHub push, and mobile tunnel verification.

---

## ⚡ Quick Restore After PC Format

### Windows (PowerShell)
```powershell
git clone https://github.com/ZETIC7Z/antigravity-skills.git
cd antigravity-skills
.\install.ps1
# Or include the local JetBrains IDE MCP server bridge (WebStorm / IntelliJ IDEA open):
.\install.ps1 -IncludeJetBrainsMcp
```

### Linux / macOS / Antigravity Cloud
```bash
git clone https://github.com/ZETIC7Z/antigravity-skills.git
cd antigravity-skills
bash ./install.sh
# Or with local JetBrains MCP proxy:
bash ./install.sh --local-jetbrains
```

---

## 📁 Project Structure

```text
antigravity-skills/
├── config/
│   ├── mcp_config.json                  # Lean cloud MCP endpoints (Framer + Context7)
│   └── mcp_config.local-jetbrains.json  # Desktop MCP config (+ JetBrains IDE proxy :63342)
├── rules/
│   └── workflow.md                      # Global workflow, Uncage & GitHub push rules
├── skills/
│   ├── brainstorming/
│   ├── caveman/
│   ├── framer-clone-rebrand/
│   ├── framer-design-sync/
│   ├── jetbrains-ide-integration/
│   ├── systematic-debugging/
│   ├── verification-before-completion/
│   └── writing-plans/
├── GEMINI.md                            # Mirror of workflow.md for hierarchical discovery
├── install.sh                           # Linux/macOS/Cloud restore script
├── install.ps1                          # Windows PowerShell restore script
├── LICENSE                              # MIT License
└── README.md
```

---

## 👨‍💻 Developer & Attribution

```text
SITE DEVELOPED BY: Sam Pangilinan · © 2026
```

- **Portfolio**: [https://www.zeticuz.xyz/](https://www.zeticuz.xyz/)
- **GitHub**: [@ZETIC7Z](https://github.com/ZETIC7Z)

---

## ⭐ Star History

<a href="https://star-history.com/#ZETIC7Z/antigravity-skills&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=ZETIC7Z/antigravity-skills&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=ZETIC7Z/antigravity-skills&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=ZETIC7Z/antigravity-skills&type=Date" />
 </picture>
</a>
