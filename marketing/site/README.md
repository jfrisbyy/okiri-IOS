# Okiri site generator

Plain Node (no framework, no dependencies beyond what `marketing/` already installs; Playwright is
optional and only used for PNG/PDF rendering and screenshots). Output is one static folder that deploys
as is to Cloudflare Pages or Vercel.

```
site/
  cli.mjs                  build | gate | quota | plan | generate | publish | approve | questions | pins | serve | shots
  lib/
    config.mjs             config section "site", languages/<code>.json, base URL (env OKIRI_SITE_BASE_URL)
    model.mjs              page model, text convention, per-type metrics, URLs, load/save
    tokens.mjs             tap-a-word (Intl.Segmenter, longest-match glossary)
    render/layout.mjs      head (canonical, OG, JSON-LD), header search, email form, "Learn <lang> on Okiri" footer
    render/components.mjs  sentences + bilingual line, audio slots, video facade, quiz, word list, placeholders
    render/types/*.mjs     one template per page type (11)
    render/hubs.mjs        root, language and section hubs, search page, /go/ redirects, 404
    seo.mjs                schema.org graph, sitemap, RSS, robots
    cards.mjs, raster.mjs  OG images (1200×630) and pins (1000×1500) as HTML → PNG via Playwright
    quality.mjs            substance per type, placeholders, duplicates, sensitive topics, traceability
    langgate.mjs           the checks package's two language reviewers through gate/language_bridge.py
    gate.mjs               quality + language → one report
    quota.mjs              ramp 8 → 20 pages/day/language and the plan §10 mix
    publish.mjs            daily publish run within the quota; owner approval for never-auto pages
    generate.mjs           day plan, prompts (prompts/), adapters mock | file | anthropic
    questions.mjs          "How do you say…?" log → state/site/questions.jsonl → tomorrow's topics
    pins.mjs               pins from pages and carousel decks + check items
    build.mjs              the whole site → out/site/ (+ manifest.json)
    serve.mjs, shots.mjs   local server with /api stubs; phone-width screenshots + console errors
  endpoints/worker.mjs     /api/search-log, /api/click, /api/subscribe, /go/<campaign> (edge fetch handler)
  static/                  site.css, site.js (+ search-core.js, game-core.js shared with tests), favicon
  prompts/                 _common.md + one per page type
  pages/<lang>/*.json      the pages (seeds are status "seed": examples, never auto-published)
  test/                    node --test site/test/*.test.mjs
```

Quick start: `node site/cli.mjs build && node site/cli.mjs serve` → http://127.0.0.1:8790/french/.
Daily operation: `.claude/skills/social-site/SKILL.md`. Contracts: `contracts/site.md`.

The French seed pages use only French that is already reviewed in `content/fr/*/` (the test
`seeds trace to reviewed French` enforces it); everything else is visible `[PLACEHOLDER]` text, so
every seed fails the gate until real, reviewed content replaces it.
