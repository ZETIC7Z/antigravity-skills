---
name: scroll-motion-3d-website
description: Build photorealistic 3D scroll-motion websites in the user's signature cinematic style (matching Jack Roberts' Antigravity 2.0 + Solaris Aero benchmark) with dual visual modes (real scroll-scrubbed video + photorealistic Cinema Plates canvas), Lenis smooth scroll, GSAP ScrollTrigger kinetic text motion, Blender 3D GPU renders, and multi-provider video generation (Higgsfield Happy Wan, Google Veo 3 / 3.1, and Google Flow). Use for every new website or 3D web project unless the user asks for a different style.
---

# Skill: Photorealistic 3D Scroll-Motion Website (Signature Default Style)

## Purpose
This is the user's **default website architecture and aesthetic** for every new website and 3D web project. Agents must follow this design language, ship BOTH visual modes working out of the box, and continuously fold new lessons from each project back into this skill and Notion memory.

## Reference Benchmark Project (Gold Standard)
Whenever starting a new website, you can inspect the user's approved reference build at `C:\Users\ZETICUZ\.gemini\antigravity\scratch\aero-scroll-3d\`:
- `index.html`, `styles.css`, `app.js` — exact dual-mode (`Happy Wan Video` + `Cinema Plates`) scroll-scrub + ambient-glide engine, Lenis + GSAP ScrollTrigger kinetic text motion, telemetry HUD, chapter jump rail, route estimator, and sunset gradient footer.
- `server.js` — lightweight **Bun HTTP `206 Partial Content`** local server with `Accept-Ranges: bytes` for MP4 scrubbing and `Cache-Control: no-store` for HTML/CSS/JS (always copy/use this pattern instead of Python `http.server`).
- `blender/render_scene.py` — headless Blender 5.3+ 3D camera-orbit script.
- `colab/veo3_flow_blender_pipeline.ipynb` — Google Colab GPU + Veo 3 / Veo 3.1 + Google Flow `GOP 8 + faststart` pipeline.

## Battle-Tested Fixes (Always Apply From Day 1)
1. **Never use `python -m http.server` for MP4 scroll-scrub sites (and keep local Bun server out of repo root for Vercel):** Python's HTTP server lacks `206 Partial Content` range support (causing `net::ERR_ABORTED` on seeks) and caches stale JS. Run a Bun HTTP-206 range server locally (`scripts/dev-server.js`, NOT root `server.js` — placing `server.js` at repo root causes Vercel to auto-detect `"framework": "node"` and fail with `500 FUNCTION_INVOCATION_FAILED`!). Set `"framework": null` in `vercel.json` for static Vercel Edge deploys.
2. **Ultra-Smooth Zero-Stutter Scroll Scrubbing (Mandatory Encoding + RAM Blob + Zero-Reflow rAF):**
   - **Never encode scroll-scrubbed videos with B-frames (`-bf 3`)** — B-frames force Chromium to decode backward/forward references on every random seek, causing micro-stutter. Always encode with **`-bf 0 -g 4 -keyint_min 4 -sc_threshold 0 -tune fastdecode -profile:v high -crf 22..23 -maxrate 6500k -bufsize 13000k -pix_fmt yuv420p -an -movflags +faststart`** (cutting 28s 1080p from ~50 MB to ~22 MB with instant `<2ms` random frame access!).
   - **RAM Blob Preloading (`URL.createObjectURL`)**: Start progressive HTTP-206 playback immediately for instant first paint, while fetching the compact MP4 into browser RAM in the background and silently swapping `#cinemaVideo.src` to the `blob:` URL at the exact `currentTime` (`data-buffered="blob"`). Once in RAM, forward and reverse scroll seeks have **0ms network latency**.
   - **Zero Layout Reflows & Strict Single-Decoder GPU Budget**: Cache `trackTop`, `trackScrollSpan`, and `maxDoc` via `ResizeObserver` (never call `getBoundingClientRect()` inside `requestAnimationFrame`), promote `.cinema-stage` / `.cinema-video` with `transform: translate3d(0,0,0); contain: layout style paint;`, give Hero and Journey `<video>` elements distinct cache-key query strings (`?stream=hero` vs `?stream=journey`), and pause whichever `<video>` is off-screen so only ONE 1080p hardware decoder runs at a time.
3. **Never freeze `#cinemaVideo` when the visitor stops scrolling:** Use a `scrollIdleTimer` (~240ms) inside the `scroll` handler plus a `playPending` guard and `{ once: true }` `seeked` fallback so the video scrubs smoothly during active scroll and resumes continuous `0.85x` looping playback once stationary.
4. **Chapter Jump Rail (`Ascent / Clouds / Cruise / Arrival`) math:** Always jump to `(idx + 0.48) / beats.length` (the crisp 48% sweet spot where `opacity === 1` and `blur === 0`) — never early boundary fractions like `0.14` — and update `aria-current="step"` immediately on click.
5. **Cinema Plates crisp toggle:** Always call `resizeCanvas()` inside `applyVisualMode('plates')` when switching from Video to Cinema Plates, AND always include `#cinemaCanvas[hidden], .cinema-poster[hidden], .cinema-video[hidden] { display: none !important; }` in CSS so explicit `display: block` rules never override the HTML `hidden` attribute and leave the poster or video covering the canvas.
6. **Zero overlapping UI:** Center fixed floating navbars with `left: 0; right: 0; margin: 0 auto` (never `translateX(-50%)` on elements with transform animations), keep `#flightHud` at `top: 96px+`, cap `.cinema-beat` at `max-width: min(460px, 44vw)`, and anchor `.style-switcher` at `bottom: 28px` right so it never overlaps chapter copy on `~1024px` laptops.

## Non-Negotiable Visual & Motion Rules

### 1. Dual-Mode Photorealistic Media (Both Modes Always Working)
Every scroll-motion website ships with a live **Visual Mode** switcher supporting BOTH:
1. **Scroll-Scrubbed Video Mode (Primary)**:
   - **Home Hero**: Always play the looping 1080p film smoothly (`autoplay muted loop playsinline`, `playbackRate ~0.85`, with crisp poster fallback) so the home screen is immediately alive.
   - **Sticky Journey Stage**: Continuous single-shot 1080p film encoded for instant forward & reverse scroll scrubbing (`H.264 yuv420p`, `CRF 20-21`, `GOP 8`, `-sc_threshold 0`, `-an`, `-movflags +faststart`). Use the **Scroll-Scrub + Ambient Glide Hybrid**: scrub `video.currentTime` smoothly while actively scrolling, and gently resume continuous playback (`playbackRate ~0.85`, `loop: true`) whenever the visitor pauses scrolling so the frame never freezes dead.
   - **Chromium Dual-Video & Range Guardrails**: Serve local previews with an HTTP `206 Partial Content` range-capable server (e.g., Bun `server.js`, NOT Python `http.server`), give Hero and Journey `<video>` elements distinct query cache keys (`?stream=hero` vs `?stream=journey`) to prevent Chromium's single-writer HTTP media cache lock (`ERR_ABORTED`), and pause the off-screen hero video while in `#journey`.
2. **Photorealistic Cinema Plates Mode (Built-in Companion & Fallback)**:
   - 4–6 cohesive, byte-identical-grade 16:9 photorealistic plates along one continuous camera trajectory, rendered on a high-DPI `100dvh` sticky `<canvas>` with smooth `lerp` optical cross-dissolve, camera zoom/pan choreography, subtle pointer parallax, and volumetric atmospheric drift.
   - Always call `resizeCanvas()` when toggling into `Cinema Plates` mode so it paints sharply at any viewport width.
- **Never** substitute low-poly geometric Three.js toy shapes or flat satellite tile maps when a photorealistic cinema video/plate aesthetic is expected. For real-world locations (e.g., Cebu or custom routes), generate location-accurate photorealistic aerial start/end plates and render a real **Happy Wan / Veo 3 / Google Flow** video rather than dropping a tile map over the flight stage.

### 2. Supported Video Generation Providers (Pick Best Fit or Combine)
1. **Higgsfield CLI — Happy Wan (`happy_wan`)**:
   - Fast, cost-effective 1080p start-frame + end-frame locked continuous video (`higgsfield generate create happy_wan --start-image ... --end-image ... --aspect_ratio 16:9 --resolution 1080p --duration 10 --generate_audio false --wait`).
2. **Google Veo 3 / Veo 3.1**:
   - Available via **Google AI Studio / Gemini API** (`google-genai` Python SDK: `veo-3.1-generate-preview` / `veo-3.1-fast-generate-preview` — runs locally OR inside **Google Colab**), OR via **Higgsfield CLI** (`veo3_1` / `veo3_1_lite`).
   - Supports start-frame / reference-image conditioning for cinematic product, aviation, architecture, and hospitality reels.
3. **Google Flow (Google Labs + Veo 3.1)**:
   - Use Google Flow (`flow.google.com` — user has Google Flow PRO with `Veo 3.1 - Lite` at 10 credits/clip + free **1080p Upscaled** download) for ultra-photorealistic single-take 3D flight/product/architectural clips.
   - **Single-Take Zero-Dissolve & Multi-Segment `>> Extend` Rule (Proven Best Practice):**
     - **NEVER** pass a flat 2D composite photo with an angled pasted subject or prompt multi-beat transitions (`"starting at A ... reaching B"`), which cause Veo 3.1 to insert a mid-clip cross-fade/cut.
     - **ALWAYS** first generate ONE unified, true-3D photorealistic 16:9 **Start Frame** directly inside Google Flow **Image mode (`Nano Banana 3 · 2K · High · 0 credits`)** so it lands straight in the Flow project asset library (zero re-upload needed!), aligned strictly to real-world map/geography with the camera positioned directly behind the subject looking straight down the forward travel corridor.
     - Generate **Segment 1 (0–8s)** via `Video → Frames → 16:9 → Veo 3.1 - Lite (10 credits) → Start Frame ONLY (End empty)` with a pure single-take real-time dolly prompt (`"strictly zero cuts, zero cross-fades, zero dissolves ..."`).
     - For long uninterrupted journeys (**18s–28s+**), open Segment 1 in the Flow editor, click **`+` → `Extend`** (`Omni 1.2 Flash`, `3–10s` slider at 3 credits/sec), and chain seamless `+10s` extensions directly from the previous segment's exact final frame (verifying every boundary frame at `7.8s/8.3s`, `17.8s/18.3s` for zero seams).
     - Download the full extended scene MP4 (note: Flow offers `1080p Upscaled` on single 8s clips and `720p Original` on extended scenes — upscale extended scenes cleanly with `scale=1920:1080:flags=lanczos,unsharp=5:5:0.45:5:5:0.0`), then encode for ultra-smooth scroll scrubbing with **`-bf 0 -g 4 -keyint_min 4 -sc_threshold 0 -tune fastdecode -crf 22..23 -maxrate 6500k -bufsize 13000k -an -movflags +faststart`**.
   - **Continuous Flow Extension Lock**: Whenever generating a Start + End keyframe pair for looping or multi-clip Google Flow extensions, lock BOTH frames to the **exact same subject geometry, screen coordinates, straight-ahead flight/travel heading, and chase-cam framing** (advancing only the background environment & time of day) so Flow clips chain seamlessly with zero subject morphing or braking.
4. **Open-Higgsfield (`github.com/synvia-corp/Open-Higgsfield`)**:
   - Open-source, no-subscription alternative to Higgsfield (UI + CLI + MCP) supporting 240+ models (Wan, Veo, Kling, Seedance, FLUX) via BYO provider API keys (VideoRouter, Fal, Replicate, Gemini) or self-hosted GPU.
5. **Unlimited Free Open-Source Video on Google Colab GPU (`Lightricks/LTX-Video` & `Wan 2.1`)**:
   - Zero subscriptions, zero API keys, unlimited generations using `diffusers` (`LTXImageToVideoPipeline` / `WanImageToVideoPipeline`) on your Colab T4/L4/G4 GPU via `colab/unlimited_opensource_video_ltx_wan.ipynb`, then encode to `1080p GOP 8 + faststart`.
6. **Blender 3D (Local Blender 5.3+ or Google Colab GPU)**:
   - Script procedural/architectural 3D scenes in Python (`bpy`), render headless (`blender --background --python blender/render_scene.py`), and either scrub the rendered camera orbit or feed start/end renders into **Happy Wan**, **Veo 3**, or **Google Flow**.

### 3. Kinetic Scroll-Driven Text Motion (Mandatory Across Every Section)
- Always pair **Lenis** smooth inertial scroll with **GSAP + ScrollTrigger** (`lenis.on('scroll', ScrollTrigger.update)`).
- **Hero Top Entrance**: Staggered masked-line (`overflow: hidden`) entrance on load + scroll-scrubbed upward parallax/scale exit.
- **Sticky Cinema Stage (`440vh–500vh`)**: Story beats (`01`–`04`) physically scrub with scroll progress (masked rise + `blur(6px) → 0` + gentle reading drift + smooth glide-out), paired with clickable chapter pills and live scrubbed telemetry/specs.
- **Below-the-Fold Kinetic Type**:
  - Word-by-word masked reveals (`yPercent: 115 → 0`, `power4.out`) on every section heading.
  - Scroll-scrubbed image parallax frames (`scale: 1.15 → 1.0`).
  - Animated stat count-ups on scroll entry.
  - Scroll-scrubbed word-by-word illumination on the editorial pull-quote (`0.18 → 1.0` opacity).

### 4. Anti-Slop Design Discipline
- Clean modern sans display (`Plus Jakarta Sans`, `Geist`, `Cabinet Grotesk`) with italic emphasis in the **same** font family (reserve `padding-bottom: 0.08em` for italic descenders).
- Max 1 eyebrow per 3 sections; one consistent primary CTA label per intent across nav, hero, and footer.
- Use `100dvh`; center fixed navbars with `left: 0; right: 0; margin: 0 auto`; guarantee zero overlap between bottom-left chapter copy and the bottom-right `VISUAL MODE` switcher pill.

## Continuous Cross-Project Learning Loop
At the end of every finished website/project:
1. Verify visually in the browser (`0` console errors, `0` 404s, both **Video** and **Cinema Plates** modes tested, zero overlapping controls).
2. Capture any new layout fixes, motion patterns, brand preferences, or Colab/Veo/Flow workflows learned during the build into this `SKILL.md` and/or the user's Notion shared memory so the next project automatically starts even stronger.
