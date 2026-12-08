# Backend: shared originals, news and discover from search, level versions, rewrite

Status: built for review, nothing deployed, no Supabase writes. First built on branch
`claude/discover-agent` (8 December 2026); **adapted by FE-7 (wave 2)** to the owner's answers of
8 December 2026 ("News and discover both come from Perplexity search", "Guests", "The fact-check
judge", "Free and guest learners get shared level versions"). Decisions implemented: pass-3 notes
("News from any outlet", "Discover cards", "Shared originals on the server, personal versions at
delivery", "The discover agent", "Language scope", and the 8 December owner answers),
`docs/feed-engine-build-plan.md` §2.9, FE-7 and FE-14 (server side, in part).

**What FE-7 changed** (details below):
- **News comes from Perplexity search** (Sonar through OpenRouter, server key). There is no outlet
  catalogue, no RSS, no article fetching and no per-outlet `extraction_allowed` / `images_allowed`
  gating: `news_outlets`, `rss.ts` and `article_extract.ts` are gone. Every story keeps its cited
  source; its outlet is the domain its URL belongs to, recorded in `news_sources`. Following an
  outlet narrows searches to that domain (`search_domain_filter`, and the results are held to it).
  Images come from the search's own result images, credited to the outlet; otherwise a licensed
  stock photo by topic.
- **Discover** keeps its Perplexity research and now also uses the search's own result images
  (after freely licensed Wikimedia ones, before stock).
- **Free and guest learners get shared level versions**: one version per original per (target
  language, level), written once and stored (`original_level_versions`). The anonymous
  "8 rewrites per install per day" path is gone (no `x-install-id`, no `i:` subjects).
- **Per-learner rewrites are for paid accounts only**, verified on the server
  (`user_entitlements` / `entitlement_tier`); the request carries an optional `entitlement` flag
  that can only lower what the server grants.
- **The faithfulness judge stays on for every rewrite**, and every verdict is recorded in
  `judge_verdicts` (training data, and the pass rate that decides the switch to sampled audits).
- **Topic slugs map onto the FE-4 tree** (`CONFIG.newsTopicTree`); originals carry `topic_ids`.

## What it does

1. **Shared originals.** Source items are stored once and shared by every learner: news stories
   found by search (their sourced notes), discover research pieces and Okiri's own short stories.
   Each has text, images (lead + inline, each with credit and URL), topic slugs and FE-4 tree
   nodes, source language and freshness. **Per-learner rewrites are never stored as shared content.**
2. **News ingest** (`news_ingest`, hourly). Perplexity Sonar searches → cited stories only →
   result image or stock → dedupe → topic and country tags → one shared original per story.
3. **Discover agent** (`discover_agent`, every 6 h). Aggregated interest buckets → evergreen
   subjects → web research (Perplexity via OpenRouter) → Okiri's own credited piece (or an
   original story) → stored with provenance.
4. **Level versions** (`level_versions`, every 10 min, and on demand). One shared version of an
   original per (target language, level), for guests, free learners and the feed's news cards.
5. **Rewrite** (`rewrite`, at delivery). A paid learner gets a personal version from their
   tailoring; everyone else gets the shared level version. Never word for word.
6. **Cost controls.** Per-learner (paid) and global caps, a daily cap on level versions and news
   searches, a daily LLM budget, a user-free cache keyed by original + tailoring hash, every
   constant in `_shared/config.ts`.

## Schema (migrations `0011`, `0012`, `0014`, `0015`, FOR REVIEW ONLY)

| Table | Purpose |
|---|---|
| `originals` | One shared row per item: `kind` news / discover / story, `language`, headline, excerpt, `body` (news: the sourced notes), `images` jsonb, `topics` (slugs), **`topic_ids`** (FE-4 nodes, 0014), `countries`, `genre`, `provenance` jsonb, **`outlet_id` = the outlet's domain** (0014), `canonical_url` (unique), published / fetched / `expires_at` |
| `news_sources` (0014) | Outlets search results have cited: domain (`cnn.com`), name, story count, first / last seen. What learners follow; never a curated list |
| `news_demand` (0014) | Anonymous per-day counters of the countries, outlets and level-1 domains feed requests ask news for. No user id |
| `original_level_versions` (0014) | One shared version per (original, target language, level): status queued / ready / failed, headline, paragraphs, the wire `lex`, model, prompt version, whether judged, checks, request count, attempts |
| `judge_verdicts` (0014) | Every faithfulness verdict: task, original, language, level, models, supported, issues, sampled, the source and candidate text (≤ 12,000 characters each), the tailoring hash of a personal rewrite. No user id. `judge_pass_rate` view per day, task and language |
| `user_entitlements` (0014) | The tier the server believes (free / paid, expiry), written by the purchase flow; a learner may read their own row |
| `stock_cache` | Stock-photo search results per (provider, query), reused for 30 days |
| `interest_aggregates` | Buckets (topic, optional story genre, learner count, weight). No user id column |
| `rewrite_cache` | Finished personal rewrites for 24 h, key = original id + SHA-256 of the tailoring. No user id |
| `rewrite_usage`, `daily_counters`, `llm_ledger` | Caps and estimated spend. `rewrite_usage` accepts `u:` subjects only since 0014 |

`news_outlets` and `news_outlets_due` (0011) are dropped by 0014. Functions: `consume_rewrite_allowance`,
`refund_rewrite_allowance`, `consume_daily_counter`, `record_llm_usage`, `llm_spent_micro_usd`,
`originals_invoke` (0012, re-created by 0015 with `level_versions`), and from 0014
`record_news_source`, `record_news_demand`, `news_demand_top`, `queue_level_versions`,
`level_version_queue`, `entitlement_tier`, plus the feed's `feed_candidates_v2` and
`news_candidates_v2` (build plan, Appendix D). RLS is on for every table; only the service role
reads or writes them, except a learner's own `user_entitlements` row (read) and
`user_feed_profile` row. `backend/tools/pg-check/run_feed_v2_check.sh` checks 0014 on Postgres 17.

`images` entries: `{ url, lead, afterParagraph, credit, creditUrl, alt, width, height, origin
(search_result | stock | wikimedia | …), license }`. Credit is required. `provenance`: `{ origin
(web_search | web_research | okiri_story), outletId (the domain), outletName, url,
sources[{url,title,host,shareAlike}], model, params }`.

## Edge Functions

| Function | Caller | Notes |
|---|---|---|
| `news_ingest` | pg_cron (`x-okiri-cron-secret`) | `?wait=1` returns stats, `?dry=1` searches but writes nothing |
| `discover_agent` | pg_cron | same flags. A dry run still calls the LLM (it only skips writes) |
| `level_versions` | pg_cron (0015, every 10 min) | drains the queue of level versions feed requests asked for |
| `rewrite` | app | `POST {originalId, tailoring, entitlement?}`; signed-in bearer token optional (guests need none) |
| `originals` | app | `GET ?kind=&language=&topics=&topicIds=&countries=&outlets=&since=&limit=` returns body-free summaries. `?catalogue=1` lists the outlets results have cited (`news_sources`), most cited first |
| `feed` (v2) | app | news cards are the stories' level versions (build plan, Appendix D) |

Pure logic lives in `_shared/`: `news_ingest.ts`, `news_tagging.ts`, `stock_images.ts`,
`discover_agent.ts`, `rewrite_service.ts`, `rewrite_checks.ts`, `tailoring.ts`, `entitlements.ts`,
`prompts.ts`, `llm.ts`, `research.ts`, `metered_llm.ts`, ports in `originals_ports.ts`, Supabase
implementations in `originals_store.ts`, in-memory ones in `originals_memory.ts`.

### News ingest (from search)
Each run plans up to `CONFIG.newsSearch.maxSearchesPerRun` searches: international news
(`intlSearchesPerRun`, rotating angles), then the most requested countries, followed outlets
(batched `maxDomainsPerSearch` domains to a search, as Perplexity's `search_domain_filter`) and
level-1 domains, read from `news_demand` over `demandWindowDays`. Each search asks Sonar (recency
"day", result images on) for up to `storiesPerSearch` stories as JSON: headline, the article's own
URL, publication, time, countries, language, topic slugs from the closed list, and
`minFactsPerStory`–`maxFactsPerStory` short notes in its own words. A story is kept only when:
- its URL is one the search actually cited (citations, url_citation annotations or
  `search_results`): **never invented**;
- for an outlet search, its domain is one of the followed domains (the filter is enforced on the
  results, not trusted);
- it has enough notes and is within the 7-day news window.

The outlet is the URL's registrable domain (`outletDomain`: `edition.cnn.com` → `cnn.com`,
`news.bbc.co.uk` → `bbc.co.uk`), named as the search names it; it is recorded in `news_sources`.
Image: the search's result image on the story's page or host (≥ 600 px when the width is known),
credited "Image: <outlet>" and linked to the story; else stock by topic. Topics: the model's slugs
when valid, else the keyword and URL-section rules; mapped onto the tree (below). The original's
body is the sourced notes; it expires 7 days after publication. Capped by `dailySearchCap`
(`news_search` counter) and the LLM budget.

### Topic slugs on the FE-4 tree
`CONFIG.newsTopicTree.map`: world → 3601 World news, politics → 31, business → 34 Economy,
technology → 32, science → 30, sports → 12, entertainment → 15, culture → 21, travel → 51,
food → 44, environment → 33, education → 10, history → 22, animals → 45 Animals & nature,
music → 20, lifestyle → 40. **Leftovers** (no single node; for the owner): **health** (3005 Medicine
& health science, 3508 Public health or 4004 Health & wellness?) and **places** (51 Travel or 5101
City & country guides?). A news story left with no node carries 36 (the News domain); a discover
piece carries none. A test holds every slug to "mapped or a leftover".

### Discover agent
Buckets under `minLearnersPerBucket` (5) learners are ignored (k-anonymity), topics and genres
must come from the closed lists, and only topic, genre and the subject reach the model. Ideation
avoids titles from the last 30 days; research needs ≥ 2 real https sources; the piece must not
copy the research notes (trigram share ≤ 0.10, run ≤ 8) and a judge must confirm it is supported
by them (dropped on doubt; the verdict is recorded). Images: freely licensed research images
(Wikimedia upload host only, credit and licence required), else the search's own result image
(credited to its page's host), else stock. Wikipedia-family sources set `shareAlike`, so the
rewrite carries an attribution notice. Stories: genres sci-fi, mystery, fantasy, comedy,
slice-of-life, adventure, fable; images from a genre stock query. Originals are written in
English by default (`discover.defaultSourceLanguage`); level versions and rewrites then target any
language. Pieces carry `topic_ids` from the bucket's slug.

### Level versions and personal rewrites
**Level version** (every guest and free learner, and the feed's news cards for every tier): the
tailoring is the target language and level only, with no native language, target words, concepts
or style, so one version serves everyone at that level. It is read from `original_level_versions`;
when missing, the `rewrite` function writes it at once (global `level_version` cap,
`levelVersions.dailyCap`) and the feed queues it (`queue_level_versions`, at most
`maxQueuePerRequest` per request) for the `level_versions` job, most requested first, up to
`maxAttempts` tries. A version for a configured feed language with a loaded lexicon carries its
wire `lex` (FE-5), so the device can compute coverage on news like on video.

**Personal rewrite** (paid only): request tailoring `targetLanguage` (Latin-script list in
`CONFIG.originalsLanguages.targets`), `nativeLanguage`, `level`, `weakConceptIds`, `targetWords`,
`styleHints` (closed vocabulary). Everything is pattern-checked, so no free text reaches a prompt.
The tier is the server's (`entitlement_tier`); the request's `entitlement` can only lower it. A
"paid" claim the server cannot confirm gets the level version.

Response (both): `{rewrite, cached, version}` with `rewrite = {originalId, version, targetLanguage,
nativeLanguage (null for a level version), level, headline, paragraphs, images, credit {kind:
okiri_summary | okiri_piece | okiri_story, outletName, url, sources, shareAlikeNotice}, notes,
targetWordsUsed, generatedAt}`. **The app builds "Okiri summary · source: CNN" and the link from
`credit`; the generated text is checked to contain no label, "source:", ©, link or the outlet's
name** (`names_outlet`, FE-7).

Honesty checks (every level, strictest at C1/C2): word-trigram share against the source ≤ 0.10
(C1/C2 ≤ 0.06), longest copied run ≤ 8 words (C1/C2 ≤ 6), length ≤ 0.8 × the source, copied
quotes removed (news only), no outlet name, then the faithfulness judge (dropped on doubt). A
failed check retries once with a stronger "restructure" prompt, then the request is refused.

**The judge log.** `CONFIG.rewrite.judgeFaithfulness` stays on and `CONFIG.judgeLog.sampleRate` is
1: every level version, personal rewrite and discover piece is judged, and every verdict is stored
in `judge_verdicts` with the source and candidate text (training data for the rewriter and a
smaller judge) and no user id. `judge_pass_rate` gives the pass rate per day, task and language;
`readyForSampledAudits` says when it holds ≥ 0.9 over ≥ 500 verdicts, at which point the owner may
set `sampleRate` to `sampledRate` (0.05). The switch is never automatic.

Errors: 400, 404, 410 expired, 429 `user_cap` / `global_cap` (with `retry-after` to UTC midnight),
503 `budget`, 502 `too_close_to_source` / `unsupported` / `generation_failed`.

## Secrets (names only)

| Secret | Used by | Required |
|---|---|---|
| `OPENROUTER_API_KEY` | news_ingest, rewrite, level_versions, discover_agent | yes |
| `UNSPLASH_ACCESS_KEY`, `PEXELS_API_KEY` | stock images | either, both or none (none: no stock fallback) |
| `OKIRI_PUBLIC_URL` | OpenRouter referer | optional |
| `CLIP_POOL_CRON_SECRET` | scheduler (same secret as the clip pool; Vault secrets from 0005 are reused) | yes |
| `REWRITE_USER_DAILY_CAP`, `REWRITE_GLOBAL_DAILY_CAP`, `DISCOVER_DAILY_PIECE_CAP`, `LLM_DAILY_BUDGET_MICRO_USD` | optional numeric overrides | no |

`NEWS_BOT_CONTACT_URL` is no longer used (no outlet is fetched).

## Costs (estimates, inferred; replace with measured figures in beta)

Per-call estimates are in `CONFIG.llm.estimatedMicroUsd`: rewrite ≈ $0.0007, judge ≈ $0.00015,
piece ≈ $0.0009, story ≈ $0.0014, search ≈ $0.006, ideation ≈ $0.0002.
- **News searches:** ≤ 12 a run, hourly, capped at 240 a day ≈ $1.4 a day at most.
- **Level versions:** ≈ $0.00085 each with the judge; a story read at four levels in two
  languages is 8 versions ≈ $0.007, **shared by every learner** at those levels. The daily cap
  (2,000) bounds it at ≈ $1.7.
- **Personal rewrites (paid):** 30 a day per learner by default ≈ $0.025 worst case.
- Discover: ≤ 6 pieces per run × 4 runs ≈ $0.2 a day.

The daily worst case is bounded by the $5 LLM budget, not by learner count; free and guest
learners add no per-learner generation at all.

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
- **Search result images** (FE-7, owner decision: "images come from the search result's images
  where available") are hotlinked with the credit "Image: <outlet>" linked to the story; they are the
  outlet's images, so the owner should confirm this use per market before launch. Otherwise stock leads.
- **Not legal advice.** Stock images remain hotlinked, not copied, to stay inside both providers'
  rules.

## Owner decisions

1. **Search result images.** Decided (8 December 2026): the outlet's own photo is the default lead
   of a news card, credited "Image: <outlet>" (`newsSearch.returnImages` true); stock only when the
   search has no image for the story's page. Set it to false for stock only.
   Wave 5 (task #39): the search returned no images live, so the `news_quality` job now takes the
   article's own preview image (og:image, robots.txt obeyed, hotlinked, never stored) before stock;
   also the page-shape, tone, relevance and topic-variety rules and the owner's outlet switches.
   See `docs/news-quality.md`.
2. **Does the rewrite cache count as storing a per-learner version?** It holds a paid learner's
   result for 24 h keyed by original + tailoring hash, with no user id, so a retry is free. Decided
   (8 December 2026): the 24-hour cache stays (`rewrite.cacheTtlHours`).
3. **The verdict store keeps source and candidate text** (≤ 12,000 characters) as training
   data, for 180 days (owner decision, 8 December 2026: six months, not a year;
   `judgeLog.retentionDays`, and the housekeeping job in migration 0015).
4. **Entitlements.** `user_entitlements` is written by the purchase flow (not built yet); until
   then nobody is paid and everyone gets level versions. The owner can set a row by hand
   (`source = 'owner'`).
5. **Discover language.** Originals are written in English. Region-specific discover is a config
   change.
6. **Share-alike** handling of Wikipedia-derived pieces and the audit of 100 summaries from
   FE-14's acceptance test.
7. **Interest aggregation.** `interest_aggregates` is read by the agent, but nothing fills it yet
   (a later package writes buckets from `user_feed_profile`).
8. **Tuning the check limits** (`CONFIG.rewrite`, `CONFIG.discover`) and the search plan
   (`CONFIG.newsSearch`) against the owner's 100-sample audit.
9. **Topic leftovers:** health and places (above).

## Tests and limits

`backend/supabase/functions/tests`: news search (cited stories only, domain filters, demand
planning, dedupe, images, stale stories, caps, budget, dry runs, no learner data in prompts),
tagging and the tree map (every slug mapped or a leftover), stock providers, overlap, quote and
outlet-name checks, tailoring, the personal rewrite (caps, cache sharing, retries, refusal at every
level, judge, expiry, injection fencing, prompts free of learner identity, language pairs), level
versions (one per level shared, no native language in the prompt, the queue job, caps, budget,
verdicts recorded with no user id), entitlements, the discover agent, the OpenRouter client
(search parameters out, search results and images back). French and the synthetic `xx` where a
path is language-keyed. Run:
`node --experimental-strip-types --no-warnings backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests`,
and `deno check` / `deno test --allow-read tests/` in `backend/supabase/functions`.
`bash backend/tools/pg-check/run_feed_v2_check.sh` applies 0014 (twice) on Postgres 17.

Not verified: any live call (OpenRouter, Perplexity's pass-through of `search_domain_filter`,
`search_recency_filter`, `return_images` and `search_results` through OpenRouter, Unsplash,
Pexels), 0015 (needs pg_cron and Vault). The overlap check compares text in the same language;
against a source in another language it is near zero by construction, so a literal translation is
guarded by the prompt, the length ceiling and the judge, not by the overlap check.
