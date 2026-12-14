---
name: jetbrains-ide-integration
description: >-
  Integrate JetBrains IDEs (Educational Pack: WebStorm, IntelliJ IDEA Ultimate, PyCharm Pro,
  GoLand, CLion, DataGrip, Rider, RustRover, PhpStorm, RubyMine) with Antigravity via the
  JetBrains MCP Server and Qodana static analysis to inspect types, run IDE configurations,
  and keep code quality synchronized between cloud and local desktop.
---

# JetBrains IDE & Educational Pack Integration

Reference workflow for leveraging the user's active **JetBrains Educational Pack** (`Sam Pangilinan`, valid through **December 13, 2027**) across WebStorm, IntelliJ IDEA Ultimate, PyCharm Pro, GoLand, Rider, CLion, RustRover, PhpStorm, DataGrip, and RubyMine.

## 1. Local JetBrains MCP Server Connection

When developing locally on desktop (Windows/macOS/Linux) with WebStorm or IntelliJ IDEA Ultimate open:

1. Ensure JetBrains IDE **2025.2+** (native MCP Server) or the **JetBrains MCP Server plugin** is enabled under **Settings → Tools → MCP Server**.
2. Add the JetBrains MCP client entry to your local `mcp_config.json`:

```json
{
  "mcpServers": {
    "jetbrains": {
      "command": "npx",
      "args": ["-y", "@jetbrains/mcp-proxy"],
      "env": {
        "IDE_PORT": "63342"
      }
    }
  }
}
```

- *Note for Antigravity Remote Cloud Sandbox*: Remote cloud sandboxes cannot connect to `127.0.0.1:63342` on a local Windows PC unless tunneled. Keep `mcp_config.json` in cloud mode lean (remote HTTP MCPs only: `framer` + `context7`), and enable the `jetbrains` stdio block in your local PC `~/.gemini/antigravity/mcp_config.json` via the backup installer.

## 2. IDE Project Hygiene & Inspection Workflows

- **WebStorm / IntelliJ IDEA Ultimate (Next.js, React, TypeScript, Framer)**:
  - Ensure `next-env.d.ts`, `tsconfig.json`, and `pnpm` strict workspace resolution pass WebStorm TypeScript Service checks (`pnpm exec tsc --noEmit`) with zero unresolved path aliases (`@/*`).
  - Keep `.idea/` gitignored in `.gitignore` while sharing standardized code style and `.editorconfig` cleanly across editors.
  - Exclude `.next/`, `node_modules/`, `output/.uncage-archive/`, and `dist/` from indexing to keep IDE indexing fast and memory usage low.
- **Static Quality Verification (Qodana / CLI Parity)**:
  - Before any commit or push, mirror JetBrains inspections in CLI:
    - TypeScript / JS: `pnpm exec tsc --noEmit` + `pnpm build`
    - Python (`PyCharm Pro` projects): `ruff check` / `pyright` or `pytest`
    - SQL / Database (`DataGrip` / Supabase): validate schema migrations & RLS policies before push
    - Optional CI/Local Qodana scan (with license): `qodana scan --linter jetbrains/qodana-js:latest`

## 3. Multi-IDE Product Cheat Sheet (Educational Pack)

| Stack | Recommended JetBrains IDE | Key Antigravity Sync Practice |
| :--- | :--- | :--- |
| **Next.js / Framer / TypeScript** | WebStorm / IntelliJ IDEA Ultimate | Verify `tsc --noEmit`, App Router SSR routes, and CSS breakpoints |
| **Python / FastAPI / AI Scripts** | PyCharm Pro | Pin `.venv` / Python 3.12, verify type hints & scripts |
| **Go / Rust Services** | GoLand / RustRover | Run `go test ./...` / `cargo check` before push |
| **Android / C++ / C#** | IntelliJ IDEA / CLion / Rider | Verify Gradle/CMake/.NET builds cleanly |
| **Supabase / PostgreSQL** | DataGrip | Review RLS policies, SQL RPCs, and schema constraints |
