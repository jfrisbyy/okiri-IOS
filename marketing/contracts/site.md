# Contracts owned by marketing/site and marketing/newsletter

| File | Written by | Read by |
|---|---|---|
| `site-page.schema.json` | site generation (drafts), publish run, owner (approve) | site build, site gate, newsletter, pins, analytics (`out/site/manifest.json`) |
| `site-gate-report.schema.json` | site gate (`site/lib/gate.mjs`) | publish run, review page, monthly audit |
| `language-review-bundle.schema.json` | site and newsletter (documents the checks package's reviewer input) | `checks/judges.py` reviewers via `site/gate/language_bridge.py` |
| `newsletter-issue.schema.json` | newsletter (`newsletter/lib/issue.mjs`) | newsletter send, analytics |
| `site-event.schema.json` | site endpoints (`site/endpoints/worker.mjs`) | site questions loop, analytics (link clicks per campaign) |

Pins are check items (`check-item.schema.json`, format `pin`) written by `site/cli.mjs pins` to `out/pins/<lang>/<day>/<id>.item.json` beside the 1000×1500 PNG; marketing/checks gates them and the publisher posts them (`publish.platforms.pinterest`). Carousel decks (`carousel-deck.schema.json`) are an input to pins.

Shared names:
- Page types: `discover ways word scenario clip grammar culture game quiz teacher data` (config `site.page_types`, URL folders there too). Language folders are `languages/<code>.json` `site.slug`, else the English name lowercased (`/french/`).
- Tracked links: `/go/<lang>-<channel>/` for every channel in `site.channels` (`site`, `tiktok`, `instagram`, `youtube`, `pinterest`, `newsletter`, `reddit`, `quora`, `bio`). The campaign token is the App Store `ct` value (max 40 chars). Bio links and the publisher use `https://<base>/go/<lang>-<platform>/`.
- Sensitive topics: the checks section's lists (`checks.sensitivity`), read only.
- The base URL is config (`site.base_url`, env `OKIRI_SITE_BASE_URL`): the domain is not bought yet.

State (`site/lib/store.mjs`, the ideas FileStore under `state/site/` and `state/newsletter/`, so one Supabase adapter can serve every package):

| Store name | File | Kind |
|---|---|---|
| `published` | `state/site/published.jsonl` | one row per published page `{id, lang, type, slug, day, fp}` |
| `languages` | `state/site/languages.json` | `{<lang>: {first_day}}`, the quota ramp start |
| `questions` | `state/site/questions.jsonl` | "How do you say…?" queries `{id, lang, q, count, first_seen, last_seen, answered_by}` |
| `reports` | `state/site/reports.log.jsonl` | compact gate rows |
| `issues` | `state/newsletter/issues.jsonl` | sent issues (one per list per day) |

Dry runs (the default) read this state and write nothing.
