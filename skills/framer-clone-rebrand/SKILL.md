---
name: framer-clone-rebrand
description: >-
  Clone published Framer websites cleanly with Nightteye/uncage, run locally, rebrand into
  Next.js + v0-cms with full Framer animations, mobile-safe sliders, 3D book covers, desktop
  intro splash video, dash-free advance SEO, anti-copy protection, and standardized ZETICUZ
  GitHub README + MIT LICENSE on push.
---

# Framer Clone & Rebrand Workflow (`Nightteye/uncage` + ZETICUZ Standard)

Follow this end-to-end runbook whenever cloning a Framer template or site and rebranding it into a production Next.js author/brand platform.

## 1. Clone Source Framer Site with `Nightteye/uncage`

Use [`Nightteye/uncage`](https://github.com/Nightteye/uncage) to download the complete rendered HTML, Framer runtime bundles, CSS, fonts, and media cleanly:

```bash
# Quick CLI export of a Framer site into ./output/<site-slug>/
npx @nightteye/uncage https://<source-site>.framer.website/ -o <site-slug>

# Include all subpages (avoid missing nested /blog/* or /books/* routes)
npx @nightteye/uncage https://<source-site>.framer.website/ -o <site-slug> --max-pages 100

# Preview the raw static export locally right away
cd output/<site-slug> && npx serve . -l 8787
```

- Keep `--purge-css` OFF (default) so Framer's dynamic React/Motion selectors remain intact.
- Verify `output/<site-slug>/export-report.json` has zero missing CSS/JS chunks before integrating into Next.js.

## 2. Integrate Into Next.js + `v0-cms` Architecture

Choose the integration pattern matching the project:
- **Hybrid Framer Runtime (`/framer` route + `/[slug]`, `/books`, `/blog`)**: Place `output/<slug>/index.html` in `public/framer/index.html` and static assets in `public/assets/`. Serve `/` via Next.js rewrite to `app/framer/route.ts`, strip editorbar scripts, inject `window.__SITE_CONTENT__` from `.v0-cms/*.md`, and hydrate cleanly without breaking Framer Motion animations.
- **Native Next.js App Router Rebuild (`framer-design-sync`)**: Replicate exact Framer breakpoints (`1200px+` Desktop, `810–1199.98px` Tablet, `<=809.98px` Phone), typography presets (`Geist`, `Geist Mono`), sticky hero + rising white content sheet (`z-index: 1` sticky hero -> `z-index: 2` sheet), and exact cubic-bezier appear/scroll curves.

## 3. Standard Rebrand & UX Checklist

1. **Zero Template Leaks & Clean Typography**:
   - Strip Framer badge (`#__framer-badge-container`, `#__framer-editorbar-container`) and replace all template author names, placeholder book titles, dummy emails (`mailto:`), and dummy phone numbers (`tel:`).
   - Run `scripts/verify-ssr.mjs` (or `rg`) on built HTML to verify zero leftover template names.
2. **Header Monogram / Logo Placement Without Nav Shift**:
   - Mount custom header logo using `position: fixed; top: ...; left: ...; z-index: 120` in a dark pill badge so centered `<nav>` stays in the exact same position and contrast remains crisp over both dark and light sections.
   - Respect device visibility rules when specified (e.g., `.header-logo-desktop-only` with `@media (max-width: 809.98px) { display: none !important; }`).
3. **Mobile Book Slider — Full Uncropped Cover**:
   - Inside `@media (max-width: 809.98px)`, ensure hero/header book switchers use `object-fit: contain !important` and `background-size: contain !important` with `background-position: center center !important` so tall portrait book covers display in full without vertical/horizontal cropping.
4. **Optional Edge-to-Edge Desktop Intro Splash Video**:
   - When an intro video (`public/video/introsplash.mp4`) is provided for desktop only, gate it strictly with `@media (min-width: 810px)` (hidden on mobile `<=809.98px`), play edge-to-edge (`object-fit: cover; 100vw × 100vh`) with `autoplay muted playsinline`, provide an accessible `Skip Intro` button, and fade out smoothly on completion (`ended`) before revealing the page without resetting Framer hero animations.
5. **Interactive 3D Book Covers & Review Source Badges**:
   - Where 3D book covers are used, implement perspective 3D hover/click-open (`rotateY(-12deg)` + subtle `700ms` open before navigation).
   - Match customer review badges to the actual platform logo (`Amazon`, `OnlineBookClub`, `Facebook`) and normalize review spacing/capitalization while preserving authentic wording.
6. **Working Contact Forms (`mailto:` or Serverless API)**:
   - Wire contact forms directly to the author's verified email (either `<form>` -> `mailto:<author.email>` with prefilled subject/body or validated API route). On multi-step Framer forms, override template submit handlers to open `mailto:` cleanly and display the confirmation state reliably.
7. **Advance Dash-Free SEO, Social Cards & Favicons**:
   - Supply crisp `favicon.ico` (`16/32/48px`), `icon.png`, and `apple-icon.png` in `public/`.
   - Serve custom `1200×630` or `1024×576` `/og-image.jpg` with `og:image`, `twitter:card="summary_large_image"`, `sitemap.ts`, `robots.ts`, and Schema.org `@graph` JSON-LD (`WebSite`, `Person`, `Book`).
   - Write clean, professional SEO descriptions without hyphens (`-`) or em-dashes (`—`).
8. **Site & Asset Protection**:
   - Add `SiteProtection` client guard + CSS rules (`user-select: none` outside `input`/`textarea`, `-webkit-user-drag: none` on `img`/`video`), block `contextmenu`, image `dragstart`, `copy`/`cut` outside inputs, and DevTools/view-source shortcuts (`F12`, `Ctrl/Cmd+Shift+I/J/C/K`, `Ctrl/Cmd+U/S`), plus `X-Frame-Options: SAMEORIGIN` in `next.config.mjs`.

## 4. Local Preview & GitHub Push Standards

- Bind local server to `0.0.0.0:3000`, expose via HTTPS tunnel (`localhost.run` / `untun` / `cloudflared`), test Desktop (`1280×800`) and Mobile (`390×844`) in Chrome DevTools MCP before sharing or pushing.
- **Every project pushed to GitHub MUST include**:
  1. `LICENSE` — MIT License (`Copyright (c) 2026 Sam Pangilinan (ZETICUZ)`).
  2. `README.md` — matching `ZETIC7Z/el-farm-cafe-and-restaurant`, ending with `## 📁 Project Structure`, `## 👨‍💻 Developer & Attribution`, and `## ⭐ Star History` pointing to the repository's GitHub slug.
