---
name: seo-geo
description: Technical SEO, metadata, canonicals, sitemaps, JSON-LD structured data, and GEO/AEO answer-engine readiness for Google, ChatGPT, and Perplexity. Use when optimizing public web pages for search and AI citations.
---

# SEO & GEO Optimization

## Technical SEO
- Set unique `<title>` (50–60 chars), `<meta name="description">` (140–160 chars), self-referencing `<link rel="canonical">`, and Open Graph/Twitter tags per page.
- Maintain valid `robots.txt` (do not accidentally block `OAI-SearchBot`, `PerplexityBot`, or `Google-Extended` unless intended) and an up-to-date `sitemap.xml`.
- Configure `hreflang` for multi-language/regional routes and ensure key content is SSR/SSG-rendered with healthy Core Web Vitals (LCP, INP, CLS).

## GEO / AEO (AI Search Extractability)
- Lead priority sections with a direct, self-contained answer or definition in the first paragraph.
- Use natural-language question headings (H2/H3), clean comparison tables (`X vs Y`), concrete sourced numbers, and visible "last updated" dates.
- Keep pricing, limits, and product facts identical across landing pages, docs, and FAQs.

## Structured Data (JSON-LD)
- Emit valid JSON-LD matching visible page content (`Organization`, `Product`, `Article`, `FAQPage`, `BreadcrumbList`); never mark up hidden or fabricated content.
