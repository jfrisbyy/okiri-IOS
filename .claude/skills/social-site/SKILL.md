---
name: social-site
description: Okiri's per-language marketing website (a folder per language, e.g. /french/) and its Pinterest pins. It plans the day's pages from the quota and mix (graded discover articles with a level switch, ways to say it, word deep dives, scenarios, clip breakdowns, grammar in real speech, culture, the daily game, quizzes and tools, teacher worksheets, data stories), drafts them from prompts, gates every page (substance per type, no thin pages, duplicates, never-auto topics, two independent language reviews), publishes within the quota, builds the static site with structured data, sitemap, RSS, OG images and tracked /go/ links, runs the "How do you say…?" question loop, and makes 1000×1500 pins from pages and carousels. Use it for the daily 09:00 site run, to add a page or a page type, to rebuild or preview the site, or to make the day's pins.
---

# Okiri site and pins

Code: `marketing/site/` (map in `marketing/site/README.md`). Constants: `marketing/config/pipeline.json` → `site`. Contracts: `marketing/contracts/site.md`. Plan: `docs/marketing-automation-plan.md` sections 8–10. The site is separate from the app: it never feeds the app's lessons or feed.

**Defaults are safe.** Every command that writes pages or state is a dry run unless you add `--live`. Generation defaults to the `mock` adapter (placeholder skeletons that never pass). The language gate defaults to mock reviewers, and mock reviews never publish. Nothing here calls ElevenLabs or Higgsfield; audio slots stay empty until the voice step of `social-engine` records narration for pages that already passed.

## Rules that are not negotiable
- **Never write target-language text from memory into code or templates.** Page text comes from reviewed sources (`content/<lang>/…/REVIEW.md`, `script.json`) or from a draft that passes two independent language reviews. Anything not yet reviewed is `[PLACEHOLDER] …` text, which renders visibly and always fails the gate.
- **Everything is per language**, driven by `languages/<code>.json`. To add a language there is nothing to code: its folder (`/spanish/`) comes from the language name (or `site.slug`).
- **No thin pages.** Each type has a minimum substance in `site.quality.types`. Fix the page or drop it; never lower a threshold to pass a page.
- **Never-auto topics** (death, tragedy, politics, crime, war, violence; `checks.sensitivity`) go to status `review` and need `approve`. Blocked topics never publish.
- **Facts need two sources** (culture, data, discover); real people only through real, credited images; no AI likeness.
- Secrets only from the env vars named in config. Base URL is config (`site.base_url`, env `OKIRI_SITE_BASE_URL`, `--base-url`): the domain is not bought yet.

## Daily run (per active language, 09:00)

```bash
cd marketing
node site/cli.mjs questions import out/site-events/search.log.jsonl --live   # yesterday's "How do you say…?" log
node site/cli.mjs quota --lang fr --day 2026-12-09        # total and mix (ramp 8 → 20 over 28 days; plan §10 mix)
node site/cli.mjs plan --lang fr --day 2026-12-09         # orders with full prompts → out/site-orders/fr-<day>.json
```
1. **Draft each order.** Read the order's `prompt` (built from `site/prompts/_common.md` + `<type>.md`) and write `<dir>/<order id>.json` as `{"page": {...}, "review_md": "..."}`, where `review_md` is your accuracy table (like `REVIEW.md`: every target line and claim, where it comes from, verdict). Prefer topics from the language's own videos (`content/<lang>/`, same `group`), so one teaching moment feeds the video, carousel, page, pin and newsletter. Then:
   ```bash
   node site/cli.mjs generate --lang fr --day 2026-12-09 --adapter file --dir <dir> --live    # saves drafts to site/pages/fr/
   ```
   With `ANTHROPIC_API_KEY` set and `@anthropic-ai/sdk` installed, `--adapter anthropic` drafts them instead.
2. **Gate and publish.** `node site/cli.mjs publish --lang fr --day 2026-12-09 --mode live --live`. Each page runs the quality gate and the checks package's two language reviewers (`site/gate/language_bridge.py`). Passing pages flip to `published` within the day's quota; never-auto pages go to `review`; failures keep their reasons in `page.gate`. Read the failures and fix or drop the drafts; do not loosen gates. The output names the day's spot-check sample for the owner.
   - One page: `node site/cli.mjs gate <id> --mode live`.
   - Owner approval of a `review` page: `node site/cli.mjs approve <id> --lang fr`.
3. **Build and deploy.** `node site/cli.mjs build --mode production --base-url https://<domain>` writes `out/site/` (deploy that folder to Cloudflare Pages or Vercel; `_headers` is included, `site/endpoints/worker.mjs` serves `/api/*`). Use `--mode preview` (the default) to see drafts and seeds with a banner and noindex.
4. **Check it renders.** `node site/cli.mjs shots /french/ /french/how-to-say/<slug>/ /french/daily/<day>/` saves phone-width screenshots (390 px) and lists console errors and horizontal overflow. Look at them once.
5. **Pins.** `node site/cli.mjs pins --lang fr --day 2026-12-09 [--deck <carousel deck.json> ...]` writes up to 10 PNG pins (1000×1500) and their check items to `out/pins/fr/<day>/`. Run `python3 -I checks/cli.py check <pin>.item.json` on each; passing pins go to the review page and the publisher (`social-publish`).
6. **Newsletter.** Hand over to `social-newsletter`.

## Page types (`site/lib/render/types/`)
| Type | What makes it worth a visit |
|---|---|
| discover | Graded reader: one story at three or more levels (A1 → native) with a level switch, bilingual toggle, tap-a-word glossary, narration slot per level, the short video, word list, quiz |
| ways | One meaning, 5–10 real ways with register labels, audio slots, examples, common mistakes, FAQ (FAQPage) |
| word | Every use of a core word or one idiom (DefinedTerm), examples per sense, origin only with two sources |
| scenario | Dialogue with audio slots, key phrases, mini quiz |
| clip | Embedded video (YouTube, Dailymotion, TikTok) line by line with "play from here" |
| grammar | Textbook vs real speech, why, examples, quiz |
| culture | Sections with examples, a comparison table, sources |
| game | Wordle-style daily word, streak, spoiler-free share grid |
| quiz | personality (share card), cognates ("you already know N words"), accent guesser, name pronouncer |
| teacher | Printable worksheet with answer key, PDF rendered at build |
| data | Stats, accessible chart, method, two sources (Dataset) |

Every page has canonical URL, Open Graph image, schema.org JSON-LD (Article, FAQPage, DefinedTerm, Quiz, LearningResource, Dataset, BreadcrumbList as apt), sitemap and RSS entries, the email form and the "Learn <language> on Okiri" footer linking to `/go/<lang>-site/`.

## Adding a page type
Add the renderer in `site/lib/render/types/`, its metrics in `site/lib/model.mjs`, thresholds in `site.quality.types`, a prompt in `site/prompts/`, the URL folder in `site.page_types`, a seed page and a test. Keep the text convention (`t`/`term`/… target, `en`/`*_en` English).
