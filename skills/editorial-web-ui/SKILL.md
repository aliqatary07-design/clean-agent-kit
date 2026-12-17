---
name: editorial-web-ui
description: Practical playbook for distinctive, editorial-grade Web/React UI design, typography hierarchy, layout, accessibility, and UI copywriting. Use when creating or restyling web pages, components, landing pages, or dashboards (unless the project defines its own design tokens).
---

# Editorial Web UI Playbook

## 1. Ground in Subject & Existing Tokens
- If the project defines design tokens, Tailwind theme extensions, or CSS variables, treat them as the source of truth.
- Otherwise, design specifically for the product's domain, audience, and primary job rather than reaching for generic SaaS defaults.

## 2. Anti-Patterns to Avoid
- Do NOT use default centered SaaS hero + 3-column icon-card grids, generic blue/purple gradients, glassmorphism blobs, or heavy `shadow-lg`/`shadow-xl` cards.
- Do NOT use AI template chrome: tracked ALL-CAPS eyebrow labels above every heading, `A · B · C` meta strings, spaced em-dash labels, or `->` appended to every link/button.
- Do NOT use numbered markers (`01`, `02`, `03`) unless the content is genuinely sequential.

## 3. Typography & Hierarchy
- Pair an expressive editorial display/serif font (e.g., `Playfair Display`, `Instrument Serif`, `Newsreader`, `Fraunces`) with a crisp sans-serif (`Inter`, `Plus Jakarta Sans`, `IBM Plex Sans`; for Arabic: `Amiri` or `IBM Plex Sans Arabic` / `Cairo`).
- Use strong scale contrast (`clamp()` display titles, `-0.02em` to `-0.03em` tracking on large headings, `1.6`–`1.75` body line-height, and `<80ch` / `60ch`–`72ch` line measure).
- Avoid highlighting a single random word in a headline with italics or accent color.

## 4. Layout, Color & Motion
- Favor asymmetric 12-column grids (4/8, 5/7), sticky sidebars, generous whitespace, and `1px` hairline borders instead of card elevation.
- Light surface: warm paper (`#FAF8F5`/`#F6F4EF`), deep ink (`#141413`), muted (`#5C5A55`), hairline (`#E2DFD7`). Dark surface: deep charcoal (`#111110`), warm off-white (`#F2EFE9`), muted (`#9E9A91`), hairline (`#262523`).
- Use **one** purposeful accent color sparingly; keep `border-radius` restrained (`0`–`6px`).
- Use motion sparingly (one orchestrated reveal or purposeful state feedback); respect `prefers-reduced-motion`, visible keyboard focus, and mobile responsiveness.

## 5. UI Copywriting
- Write from the user's perspective in plain active verbs ("Save changes", not "Submit"); keep action names consistent across buttons and toasts.
- Treat empty and error states as clear next steps, never vague apologies.
