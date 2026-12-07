# Backend: shared originals, news from any outlet, discover agent, rewrite

Status: built for review, nothing deployed, no Supabase writes (8 December 2026). Branch
`claude/discover-agent`. Decisions implemented: pass-3 notes ("News from any outlet", "Discover
cards", "Shared originals on the server, personal versions at delivery", "The discover agent",
"Language scope"), `docs/feed-engine-build-plan.md` §2.9 and FE-14.

## What it does

1. **Shared originals.** Source items are stored once and shared by every learner: news article
   text pulled from any outlet, discover research pieces and Okiri's own short stories. Each has
   text, images (lead + inline, each with credit and URL), topic tags, source language and
   freshness. **Per-learner rewrites are never stored as shared content.**
2. **News ingest** (`news_ingest`, hourly). Outlet RSS/Atom feeds for discovery, then the article
   page for full text (only where the owner allowed it), lead-image choice, stock fallback,
   dedupe, topic and country tags.
3. **Discover agent** (`discover_agent`, every 6 h). Aggregated interest buckets → evergreen
   subjects → web research (Perplexity via OpenRouter) → Okiri's own credited piece (or an
   original story) → stored with provenance.
4. **Rewrite** (`rewrite`, per learner, at delivery). Original + tailoring → a version in the
   target language, never word for word.
5. **Cost controls.** Per-user and global caps, a daily LLM budget, a user-free cache keyed by
   original + tailoring hash, every constant in `_shared/config.ts`.

## Schema (migrations `0011_originals_store.sql`, `0012_originals_schedules.sql`, FOR REVIEW ONLY)

| Table | Purpose |
|---|---|
| `news_outlets` | Catalogue: feed URLs, language, scope (international / country / topical), countries, topics, **`extraction_allowed`** and **`images_allowed`** (both default false; owner flips after reading the outlet's terms), `terms_note`, `enabled`, polling state |
| `originals` | One shared row per item: `kind` news / discover / story, `language`, headline, excerpt, `body` (empty when extraction not allowed), `images` jsonb, `topics`, `countries`, `genre`, `provenance` jsonb, `canonical_url` (unique), published / fetched / `expires_at` |
| `stock_cache` | Stock-photo search results per (provider, query), reused for 30 days |
| `interest_aggregates` | Buckets (topic, optional story genre, learner count, weight). No user id column |
| `rewrite_cache` | Finished rewrites for 24 h, key = original id + SHA-256 of the tailoring. No user id |
| `rewrite_usage`, `daily_counters`, `llm_ledger` | Caps and estimated spend |

Functions: `consume_rewrite_allowance`, `refund_rewrite_allowance`, `consume_daily_counter`,
`record_llm_usage`, `llm_spent_micro_usd`, `news_outlets_due`, `originals_invoke` (0012).
RLS is on for every table with **no client policy and no client grant**: article text is
third-party content and is never returned raw. 0011 also widens `ingest_runs.job` to allow the
two new jobs.

**Numbering.** Written as 0007 and 0008 when the highest migration was 0006; renumbered 0011 and
0012 when merged after feed-engine wave 1 (0007_languages, 0008_feed_measurement, 0009_topics,
0010_lexicon). None of 0007–0010 touches `ingest_runs.job`, so 0011's job list is 0002's plus the
two new jobs. Keep 0011 before 0012.

`images` entries: `{ url, lead, afterParagraph, credit, creditUrl, alt, width, height, origin
(article | feed | stock | wikimedia | source_page), license }`. Credit is required.
`provenance`: `{ origin (outlet_article | web_research | okiri_story), outletId, outletName, url,
sources[{url,title,host,shareAlike}], model, params }`.

## Edge Functions

| Function | Caller | Notes |
|---|---|---|
| `news_ingest` | pg_cron (`x-okiri-cron-secret`) | `?wait=1` returns stats, `?dry=1` fetches and parses but writes nothing |
| `discover_agent` | pg_cron | same flags. A dry run still calls the LLM (it only skips writes) |
| `rewrite` | app | `POST {originalId, tailoring}`; signed-in bearer token, or `x-install-id` for the anonymous first session |
| `originals` | app | `GET ?kind=&language=&topics=&countries=&outlets=&since=&limit=` returns body-free summaries (lead image with credit, topics, outlet, link). `?catalogue=1` lists enabled outlets for the picker |

Pure logic lives in `_shared/`: `rss.ts`, `article_extract.ts` (incl. robots.txt reader),
`news_tagging.ts`, `stock_images.ts`, `news_ingest.ts`, `discover_agent.ts`, `rewrite_service.ts`,
`rewrite_checks.ts`, `tailoring.ts`, `prompts.ts`, `llm.ts`, `research.ts`, `metered_llm.ts`,
ports in `originals_ports.ts`, Supabase implementations in `originals_store.ts`, in-memory ones in
`originals_memory.ts`.

### News ingest
Per outlet due: fetch feeds (polite User-Agent with a contact URL, per-host delay, byte caps) →
parse → drop known items (canonical URL, or ≥ 0.78 headline similarity within 3 days) and items
older than 7 days → if `extraction_allowed` **and** robots.txt permits, fetch the page and extract
paragraphs, `og:image` lead and inline images → lead image: the outlet's own (only when
`images_allowed` and ≥ 600 px wide, not a logo), else a **licensed stock photo by topic**
(Unsplash then Pexels, rotated by a stable seed so two stories do not share a picture) → tags
(section words, keywords, outlet scope, ccTLD; an LLM classifier constrained to the topic ids for
what is left, capped per day) → one shared original, expiring 7 days after publication. Topic ids
are provisional until the FE-4 topic tree lands.

### Discover agent
Buckets under `minLearnersPerBucket` (5) learners are ignored (k-anonymity), topics and genres
must come from the closed lists, and only topic, genre and the subject reach the model. Ideation
avoids titles from the last 30 days; research needs ≥ 2 real https sources; the piece must not
copy the research notes (trigram share ≤ 0.10, run ≤ 8) and a judge must confirm it is supported
by them (dropped on doubt). Images: freely licensed research images (Wikimedia upload host only,
credit and licence required), else stock. Wikipedia-family sources set `shareAlike`, so the
rewrite carries an attribution notice. Stories: genres sci-fi, mystery, fantasy, comedy,
slice-of-life, adventure, fable; images from a genre stock query. Originals are written in
English by default (`discover.defaultSourceLanguage`); the rewrite then targets any language.

### Rewrite
Request tailoring: `targetLanguage` (Latin-script list in `CONFIG.originalsLanguages.targets`, which is
wider than the configured feed languages in `CONFIG.languages`), `nativeLanguage` (launch 15),
`level`, `weakConceptIds`, `targetWords`, `styleHints` (closed vocabulary). Everything is
pattern-checked, so no free text reaches a prompt. Any target × any native pair works (Hindi →
Swahili is tested); templates name languages from config and never branch on a language.

Response: `headline`, `paragraphs`, `images` (lead + inline, positions remapped, credit and link
kept), `credit {kind: okiri_summary | okiri_piece | okiri_story, outletName, url, sources,
shareAlikeNotice}`, `notes` (`simplified_for_level` at A1–B1; the app localises it),
`targetWordsUsed`. **The app builds "Okiri summary · source: CNN" and the link from `credit`; the
generated text is checked to contain no label, "source:", © or link.**

Honesty checks (every level, strictest at C1/C2): word-trigram share against the source ≤ 0.10
(C1/C2 ≤ 0.06), longest copied run ≤ 8 words (C1/C2 ≤ 6), length ≤ 0.8 × the source, copied
outlet quotes removed (news only), then a faithfulness judge (dropped on doubt). A failed check
retries once with a stronger "restructure" prompt, then the request is refused (HTTP 502,
allowance refunded). Outlets that do not allow extraction are rewritten from headline + excerpt
only.

Errors: 400, 401, 404, 410 expired, 429 `user_cap` / `global_cap` (with `retry-after` to UTC
midnight), 503 `budget`, 502 `too_close_to_source` / `unsupported` / `generation_failed`.

## Secrets (names only)

| Secret | Used by | Required |
|---|---|---|
| `OPENROUTER_API_KEY` | rewrite, discover_agent, classifier | yes for generation |
| `NEWS_BOT_CONTACT_URL` | news_ingest (User-Agent contact URL) | yes |
| `UNSPLASH_ACCESS_KEY`, `PEXELS_API_KEY` | stock images | either, both or none (none: no stock fallback) |
| `OKIRI_PUBLIC_URL` | OpenRouter referer | optional |
| `CLIP_POOL_CRON_SECRET` | scheduler (same secret as the clip pool; Vault secrets from 0005 are reused) | yes |
| `REWRITE_USER_DAILY_CAP`, `REWRITE_GLOBAL_DAILY_CAP`, `DISCOVER_DAILY_PIECE_CAP`, `LLM_DAILY_BUDGET_MICRO_USD` | optional numeric overrides | no |

## Costs (estimates, inferred; replace with measured figures in beta)

Per-call estimates are in `CONFIG.llm.estimatedMicroUsd` and drive the daily budget ledger:
rewrite ≈ $0.0007, judge ≈ $0.00015, piece ≈ $0.0009, story ≈ $0.0014, research (Perplexity) ≈
$0.006, ideation ≈ $0.0002. A fresh rewrite with judge ≈ $0.00085, so 30 a day for one learner ≈
$0.025 worst case. Defaults: 30 fresh rewrites per signed-in learner per UTC day, 8 per anonymous
install, 5,000 global, 40 discover pieces, 80 research calls, **$5 estimated LLM budget per day**.
Cache hits are free and do not count. The daily worst case is therefore bounded by the budget, not
by learner count. Discover: ≤ 6 pieces per run × 4 runs ≈ 24 pieces ≈ $0.2 a day.

## Licence notes (read before launch; from provider pages seen 8 December 2026, verify the current text)

- **Unsplash API** ([guidelines](https://help.unsplash.com/api-guidelines)). Free for commercial
  use under the Unsplash licence. API rules: hotlink the URLs from `photo.urls` (the code does),
  credit the photographer **and** Unsplash with links (the code stores `credit` + `creditUrl`; the
  app must render both links and the photographer profile link), and call the photo's
  `download_location` when a photo is used (the code does, once, on attach). Demo keys: 50
  requests/hour; 5,000 after production approval, which needs a screenshot of the attribution.
  Stock results are cached 30 days, so the budget goes far.
- **Pexels API** ([guidelines](https://help.pexels.com/hc/en-us/articles/900005852323)). Free
  commercial use. The API guidelines ask for a **prominent link to Pexels** wherever its photos
  are shown and credit to the photographer is encouraged; do not copy Pexels' core functionality;
  200 requests/hour and 20,000/month by default, raisable free. The code stores
  "Photo: Name / Pexels" and the photo page URL.
- **Wikimedia Commons** research images are only used from `upload.wikimedia.org`, with credit and
  licence recorded; most are CC BY or CC BY-SA, so the credit line is mandatory. **Wikipedia text**
  is CC BY-SA: the piece is Okiri's own wording, but a share-alike source sets the attribution
  notice, and the owner should confirm whether share-alike reaches Okiri's derived text.
- **Outlet images** are hotlinked only where the owner sets `images_allowed`; otherwise stock leads.
- **Not legal advice.** Stock images remain hotlinked, not copied, to stay inside both providers'
  rules.

## Owner decisions

1. **Outlet catalogue and terms.** No outlets are seeded. For each outlet the owner supplies feed
   URLs and reads its terms, then sets `extraction_allowed` and `images_allowed` (default false:
   headline + excerpt only, stock lead). "Local papers" are catalogue rows too; learner-suggested
   outlets are a follow-up.
2. **Does the rewrite cache count as storing a per-learner version?** It holds the result for 24 h
   keyed by original + tailoring hash, with no user id, so a retry is free. If the owner wants zero
   storage, set `rewrite.cacheTtlHours` to 0 and accept the cost.
3. **Anonymous rewrites.** Allowed via `x-install-id` (8 a day) because first open has no
   account. An install id is spoofable; the global cap and budget are the backstop. Alternatively,
   require sign-in.
4. **Faithfulness judge on every rewrite** (`rewrite.judgeFaithfulness`): about +20% cost, drops on
   doubt. Recommended on for beta.
5. **Discover language.** Originals are written in English. Region-specific discover (for example
   writing a French original for French-source learners) is a config change.
6. **Share-alike** handling of Wikipedia-derived pieces (above) and the audit of 100 summaries from
   FE-14's acceptance test.
7. **Interest aggregation.** `interest_aggregates` is read by the agent, but nothing fills it yet;
   a job from the feed profile tables (a later work package) must write buckets. Until then the
   agent does nothing (it never invents interests).
8. **Tuning the check limits** (`CONFIG.rewrite`, `CONFIG.discover`) against the owner's 100-sample
   audit. The limits are uncalibrated.
9. **Topic ids** are provisional; map them onto the FE-4 topic tree.

## Tests and limits

`backend/supabase/functions/tests`: RSS (RSS, Atom, RDF, bad dates, HTML in summaries), article
extraction and robots.txt, tagging and dedupe, stock providers (Unsplash and Pexels against fake
fetch), overlap and quote checks, tailoring validation and hashing, the rewrite service (caps,
cache sharing, retries, refusal at every level, judge, expiry, injection fencing, prompts free of
learner identity, language pairs), news ingest, the discover agent, the OpenRouter client.
Run: `node --experimental-strip-types --no-warnings backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests`.

Not verified: `deno test` / `deno check` (Deno is not installed here; a `tsc --strict` pass over
the new files was clean apart from errors already in `youtube.ts` and `difficulty_test.ts`), any
live call (OpenRouter, Unsplash, Pexels, outlets), and the SQL (never run). The overlap check
compares text in the same language; against a source in another language it is near zero by
construction, so a literal translation is guarded by the prompt, the length ceiling and the
judge, not by the overlap check. CORS allows no `x-install-id` header (fine for the native app).
