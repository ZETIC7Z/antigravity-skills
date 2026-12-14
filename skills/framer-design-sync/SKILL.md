---
name: framer-design-sync
description: >-
  Match Framer typography presets, responsive breakpoints, sticky hero white-sheet scroll overlay,
  appear curves, and onScroll transforms cleanly while preventing initial-load hydration flashes.
---

# Framer Design Sync

Sync code-built pages (Next.js App Router) with the source Framer site (`https://fenwick.framer.website/` / node `LBYO8cBud`) while preserving branded SSR HTML.

## Breakpoints

- **Desktop**: `(min-width: 1200px)`
- **Tablet**: `(min-width: 810px) and (max-width: 1199.98px)`
- **Phone**: `(max-width: 809.98px)`

## Typography Presets (`Geist` & `Geist Mono`)

- `py8kuo` (Hero `h1`): `Geist`, `700` weight, `-0.06em` letter-spacing, `0.9em` line-height, `200px` Desktop / `160px` Tablet / `88px` Phone, color `rgb(245, 245, 242)`.
- `tqslg0` (Hero byline & `Books` subheading): `Geist`, `700` weight, `0em` letter-spacing, `1.2em` line-height, `24px`.
- `1tx5keh` (Author bio lead): `Geist`, `600` weight, `0em` letter-spacing, `1.2em` line-height, `35px`, color `#201c18`.
- `19368oz` (Section `h2`): `Geist`, `700` weight, `-0.02em` letter-spacing, `1.1em` line-height, `48px`.
- `m1ke2f` (Section label `AUTHOR BIO`): `Geist`, `700` weight, `0.04em` letter-spacing, `1.2em` line-height, `14px`, `uppercase`.

## Hero Sticky + Floating White Sheet Scroll Architecture

- Hero wrapper (`.home-hero-sticky`, Framer `.framer-1klxv05-container`): `position: sticky; top: 0; z-index: 1; width: 100%; height: 100vh` on Desktop (`>= 1200px`), `height: 80vh` on Tablet & Phone (`<= 1199.98px`).
- Content sheet wrapper (`.home-content-sheet`, Framer `.framer-1dr2j7w`): `position: relative; z-index: 2; width: 100%; background-color: #ffffff;`.

## Motion Curves & Scroll Transforms

- **Hero Title Line Appear**: from `opacity: 0.001, translate3d(0, 40px, 0)` to `opacity: 1, translate3d(0, 0, 0)`, `duration: 1000ms`, `cubic-bezier(0.12, 0.23, 0, 0.96)`, `200ms` start delay + `80ms` per line.
- **Hero Title `onScroll` Transform**: interpolates across page scroll progress `p` in `[0, 1]` from `translate3d(0, 0, 0) scale(1)` to:
  - Desktop (`>= 1200px`): `translate3d(-276px, -74px, 0) scale(0.5)`
  - Tablet (`810px..1199.98px`): `translate3d(-100px, -74px, 0) scale(0.5)`
  - Phone (`<= 809.98px`): `translate3d(-30px, 0px, 0) scale(0.5)`
- **Hero Byline Appear**: inside `overflow: hidden`, tokens slide up from `translate3d(0, 70px, 0)` to `translate3d(0, 0, 0)`, `duration: 1000ms`, `cubic-bezier(0.25, 1, 0.5, 1)`, delays `400ms` (Phone) / `500ms` (Desktop/Tablet) and `600ms`.
- **Hero Scroll-Cue Arrow**: `16px` tall mask with two stacked `↓` glyphs in `Geist Mono` `18px`, cycling every `900ms` with a `1000ms` `cubic-bezier(0.16, 1, 0.3, 1)` slide.

## No Hydration Flash

- Render final branded copy, links, and metadata in SSR HTML from Server Components.
- Never use `useEffect`, `MutationObserver`, or client scripts to swap template placeholders after hydration.
