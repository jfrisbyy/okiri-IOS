# Smart search

Built 8 December 2026 from the owner's decision of 7 December 2026
(docs/redesign-pass3-notes.md, "Decided: smart search"), with the engine side of
docs/feed-engine-build-plan.md §2.10 and FE-16 (search as a taste signal).

## What the learner sees

**Top bar.** The "For you" title is gone. The level ring (opens Learn) stays on the left
and the avatar (opens Profile) on the right. In the middle is a single, label-free glass
search icon. Tapping it opens the search screen without the system slide. The field starts
at the icon's size and position and widens into the search field (0.32 s). The page fades in
over the feed, and the feed's player pauses. Under Reduce Motion there is no width animation:
the field is already wide and the page cross-fades.

**With nothing typed:** the recent searches for the current target language. Each one can be
tapped to search again or removed. "Clear" empties the list, together with every topic those
searches raised in For you. Recent search history is stored on the phone.

**Web results** start off. Turning them on opens a disclosure that explains what OpenRouter
and Perplexity receive, the 72-hour shared cache and how to turn off the feature. Choosing
“Allow until Search closes” includes the current submitted search. Unsubmitted drafts and
classroom requests never go to the web provider. Turning off web results cancels the current
web task and removes web rows and their AI answer. Closing Search or changing the learner,
target, level or workspace clears permission. Other search sources work independently.

**After a search: one combined page, not tabs.**
1. **Top answer, by intent** (`SmartSearchIntentClassifier`, on the device and instant):

   | Typed | Top answer |
   |---|---|
   | "how do you say …", "… in French", "translate …" | **Translation card**: the existing translation service (English → target), then its gloss for the register and one similar phrase ("Also said"). Audio (device voice), "Say it" (the existing shadowing sheet), Save to Library (the existing capture sheet). |
   | "what does X mean", "meaning of X", a word the learner's deck holds, or a short query with letters outside basic Latin | **Meaning card**: the existing gloss lookup (meaning, part of speech, register, explanation, example), audio, Say it, Save, and "Clips where it's used" (video rows on the page whose titles contain the term). |
   | A grammar concept's name ("subjunctive", "compound past") | **Concept card**: name, level, summary, the learner's mastery and status, "Micro lesson" (a lesson scoped to the concept's cards) and "Full lesson" (the next lesson on the path). |
   | Something the learner saved | **Library matches**. |
   | Anything else (a topic) | **AI answer**: the web source's short answer in the target language at the learner's level. It is labelled AI and always shows its sources; without sources it is not shown. |

2. **One large "Best match"**: the highest-ranked content row with a picture. It is decided once
   the videos have answered, so web rows arriving later never replace it.
3. **One list of identically styled rows**: thumbnail, coloured type label, title and detail.
   Videos, web pages, news, posts, lessons and Library items are mixed by relevance
   (`SmartSearchRanking`). A small "All results ▾" menu narrows the list to one kind.

**Speed.** A shimmer shows for at least 0.35 s and until there is something to show; then the
rows animate in with a 50 ms stagger. The Library, lessons and top answer are instant, videos
arrive next, and web rows stream in last, with two skeleton rows while they load. If the web
source cannot answer (a cap, offline, no key), one quiet line says so and everything else still
works.

**Opening a row.**
- Video → the Watch player, at a clip's start.
- Web page → the page is fetched on the device and its text extracted (`WebPageExtractor`). If
  it can be read, it opens in the app's own reader (tap-to-translate, Key Vocabulary). The level
  is estimated, and the credit shows the site and links back. Pages that block extraction (paywall,
  app shell, under 400 characters of paragraph text) open in the in-app browser (SFSafariViewController).
- News or post → its shared level version from `rewrite` (guests included) in the reader. If that
  fails, the original page opens in the in-app browser.
- Lesson → the concept card in a sheet.
- Library word → the existing word sheet. Saved clip → as the Profile grid opens it.
- An AI answer's source → the same as a web page.

**Accessibility.** All text uses `scaledFont` (Dynamic Type), and thumbnails grow up to 1.4×.
Rows, the Best match and sources read as one element with a label and a hint. The filter
announces its value. The shimmer reads "Searching" and the web skeleton "Searching the web".
Every control is at least 44 pt. Under Reduce Motion there is no width animation, no moving
shimmer and no rise on the stagger (fade only). Everything uses the theme tokens, so it follows
the app's dark look and any light-mode token change.

## Sources

| Source | Where | Signed out? | Cost control |
|---|---|---|---|
| Library, lessons | On the device (`SmartSearchLocal`) | yes | none needed |
| Videos | Backend `search` (pool first, then live YouTube) | **yes, new**: live YouTube for a signed-out install within 3 searches per install per day and 10 per IP per day, inside the existing app-wide `user_search` unit reserve | Pool and shared cache first. Signed-in learners keep the per-user cap (10 per day). `SMART_SEARCH_ANON_VIDEO_LIVE=0` turns signed-out live search off. |
| Web | **New** backend `web-search`: Perplexity `perplexity/sonar` through OpenRouter (the existing server key) | with explicit web consent | 72 h shared cache (hits are free and uncounted); 5 per minute and 25 per day per install; 15 per minute and 80 per day per IP; **500 per day globally**; also metered against the LLM day budget (`LLM_DAILY_BUDGET_MICRO_USD`) |
| News and posts | Backend `originals` list, by the topic nodes the query's words name on the topic tree (e.g. "basketball" → Basketball) | yes | public metadata, cached by the CDN for 120 s |
| Books | **Not built** (see follow-ups) | — | — |

NewsService (NewsAPI, retired) is not used.

### Typed catalogue discovery

`typed-search` serves public catalogue metadata to guests and members. The wire scope
`personal` identifies the app workspace and grants no access to private records. The server
returns `forbidden` for class requests and `unsupported` for tags without a reviewed catalogue.
Neither path falls back to another provider.

The provisional limits in `CONFIG.typedSearch` count each query, preview and open in both a
minute and a UTC day window. Guests send the project key and a UUID in `x-okiri-install`.
The gateway must supply the client IP through trusted forwarding headers and strip spoofed values.
Only a salted hash of the IP reaches the limiter. Members send their session bearer, which the
backend verifies before counting against their user ID. Invalid sessions receive HTTP 401.

| Caller | Per minute | Per day |
|---|---:|---:|
| Guest install | 15 | 150 |
| Guest IP | 90 | 1,500 |
| Verified member | 30 | 500 |

HTTP 429 includes `Retry-After`. The endpoint refuses unmetered reads if the limiter fails or
a guest IP is missing. The app keeps results from other providers and shows a notice. Submitting
the same query again retries just the failed catalogue.

`POST /functions/v1/typed-search` accepts `{v: 1, language: "fr", scope: {kind: "personal"}, query: {kind: "hashtag", value: "#example"}}`. A whole authored tag uses Unicode NFC and lowercase while preserving accents and script. `C#` is a text query. `lookup` remains delegated to the existing lesson and language lookup surfaces.

A response echoes the query kind, target language and scope. `matched` carries typed hits, `empty` means the selected catalogue had no eligible match, and `unsupported` means the selected catalogue or query kind is unavailable in this configuration. A reviewed tag can return a numeric topic route and eligible video, publisher, story and source hits. The tag’s personal Follow handle uses `kind: "topic"` and the topic ID as a decimal string. Preview and deep open send `target` and `purpose` (`preview` or `open`) in place of `query`, and resolve the target against the current eligible catalogue.

The public adapter reads eligible pool videos and their channels, plus current, quality-approved news from owner-approved publishers. News uses the original target-language headline or a ready shared headline in the target language. Publisher provenance supplies the outlet credit and HTTPS article URL. It rechecks video, channel and publisher restrictions for preview and open. Publisher items use the original UUID. Publisher sources use the canonical outlet domain and require an eligible article. A typed match confirms catalogue eligibility. The source page loads a ready summary at the learner’s current CEFR or queues that level when missing. Reviewed tag mappings, story series identities and classroom discovery depend on their backing catalogues. The paired fixture uses synthetic approvals, rights and scope IDs. Classroom requests require a matching server-verified scope and target language, recheck membership before returning, and have no public or provider fallback. Responses use `Cache-Control: private, no-store`.

### `web-search` contract

```
POST /functions/v1/web-search
headers: apikey + Authorization: Bearer <anon/publishable key, or the session>, x-okiri-install: <install uuid>
{ "q": "recette poulet", "language": "fr", "level": "A2", "answer": true, "webConsent": true }

200 { query, language, level,
      results: [{ title, site, url, date|null, imageUrl|null }],      // cited pages, in the search's order
      answer: { label: "AI", text, language, level, sources: [{ title, site, url }] } | null,
      cached }
400 bad request (including no install id) · 413 body too large
403 { error: "web_consent_required" }
429 { error: "install_cap" | "ip_cap" | "global_cap" } + retry-after
503 { error: "no_key" | "budget" | "limiter_unavailable" | "route_unavailable" } · 502 { error: "search_failed" }
```

The updated `web-search` function requires the app’s explicit `webConsent: true` assertion
on each request before reading the cache or contacting a provider. This includes searches
without an AI answer. Older builds that omit this field receive HTTP 403. The flag is a
client assertion and does not create a server-side permission record.

After validation and consent, the function checks the shared cache. Keys in the `web-v2`
namespace use the normalized query with accents intact, language, level and answer setting.
The old accent-folded entries are ignored. A live search requires a key, the exact approved
model, a trusted gateway IP and successful per-install, per-IP and global limit checks.
A missing IP or failed limiter returns 503. Verify the gateway overwrites client forwarding
headers. OpenRouter is restricted to Perplexity Sonar with a single allowed host,
`allow_fallbacks: false`, `data_collection: "deny"` and `zdr: true`. A standby key can
retry the same service. Verify a compatible endpoint exists before enabling the route.
The model is asked for pages
written in the target language and, for topic searches, for an answer in that language at the
learner's level, at most 3 short sentences, citing results with [n] markers. The answer is kept
only if at least one marker points at a cited page. The markers, markdown and links are stripped
and the sources travel as structured fields. Nothing reaches the model but the normalised query
and the language name and level. The cache contains no user ID, install ID or IP.

## Feed signal (FE-16)

When the learner searches again or closes the screen, the search becomes a taste signal
(`SearchTaste`):
- **Topics** come from the rows the learner opened. If none was opened, they come from the top 3
  shown rows. Each row is weighted by position (1/(1+i)), at most 4 nodes, and the weights sum to
  1. Video rows carry their level-1 topic, news and posts their tree nodes.
- **Long-term affinity** gets +`feedSearchTasteDelta` (0.25) × weight on each node with the parent
  rule (`FeedTaste.learnSearch`). The level-1 view moves too, so the current ranker and the "What
  it learned" bars react.
- **`searchTopics`**: the nodes are kept on the device for 7 days (`SearchHistory`). Every pool
  feed request now sends them (`PoolFeedInputs.searchTopics`, up to 20, ids only). The server
  already reads `searchTopics`.
- **Telemetry**: `search_submit {intent, resultCount, topicIds}`. It never carries the query (the
  event allowlist already refuses it).

**Not done here:** the +0.5 session-affinity delta (`feedSearchSessionDelta`). The session layer
lives in `FeedModel` (`tasteSession`) and is only reachable through FeedView, which another
workstream owns. See the follow-ups.

## Privacy

- Search history and search topics stay on the device in UserDefaults (`ff.searchHistory.v1`),
  beside the feed taste. "Clear" removes both.
- Legacy `search` and `web-search` keep queries only in their shared caches, without a user, install
  or IP. Typed catalogue queries are uncached.
- The rate limiter stores `i:<install uuid>` and `ip:<salted sha-256, 40 hex>`, never an address,
  in `anon_usage`, and prunes the rows daily.

## Files

**iOS. Engine side** (view-free, in the Linux harness, `ios/tools/linuxbuild/engine-files.txt`):
- `Models/SmartSearchModels.swift`: row kinds, open targets, the top answer, the three sources'
  wire shapes and their conversion into rows, text helpers.
- `Services/SmartSearchIntent.swift`: the intent classifier.
- `Services/SmartSearchRanking.swift`: scoring, merging, Best match, filter, `SmartSearchPage`,
  and the on-device Library and lesson rows.
- `Services/SearchHistory.swift`: on-device history and search topics, plus the UserDefaults
  store.
- `Services/SearchTaste.swift`: FE-16 topics, apply and event.
- `Services/WebPageExtractor.swift`: a page's text for the reader, or `.blocked`.
- `Services/SmartSearchService.swift`: signed-out requests to `search`, `web-search` and
  `originals`; the page loader; opening an original as its level version.
- `Services/SmartSearchModel.swift`: the screen's state and order of work.

**iOS. Views:**
- `Views/SmartSearchLauncher.swift`: the glass icon and the cover without the slide.
- `Views/SmartSearchView.swift`: the screen, field, history, results, rows, Best match,
  shimmer and stagger.
- `Views/SmartSearchCards.swift`: the top-answer cards.
- `Views/SmartSearchOpeners.swift`: the web page and original openers, and the in-app browser.

**iOS. Small edits to existing files:**
- `Views/FeedView.swift`: the top-bar edit, given exactly below.
- `Models/FeedTaste.swift`: `learnSearch(_:delta:tree:now:)`, an additive method.
- `Services/PoolFeedService.swift`: `PoolFeedInputs.searchTopics`, sent in `searchTopics` and
  filled from `SearchHistoryStore` in `poolFeedInputs`.
- `Services/Tuning.swift`: one block at the end, `MARK: - Smart search`.
- `ios/tools/language_lint.py`: the new engine files added to the scan.

**Tests:** `ios/OkiriTests/SmartSearchTests.swift` (44 tests).

**Backend:**
- `functions/_shared/web_search.ts`: the handler and its pure pieces.
- `functions/_shared/anon_limits.ts`: per-install and per-IP limits (pure).
- `functions/_shared/anon_limits_runtime.ts`: the Supabase limiter and the salt.
- `functions/web-search/index.ts`: Deno glue (cache, limiter, counter, metered LLM).
- `functions/search/index.ts`: signed-out installs may go live within caps.
- `functions/_shared/config.ts`: one `smartSearch` block after `search`, plus five
  `CONFIG_OVERRIDES` entries.
- `migrations/0027_smart_search.sql`: `anon_usage`, `consume_anon_allowance`, `web_search_cache`,
  prune functions and two daily pg_cron jobs. It re-applies cleanly.
- `functions/deno.json`: `web-search` added to `check`.
- `supabase/config.toml`: `verify_jwt = false` for `web-search`.
- `functions/tests/web_search_test.ts`: 25 tests.

### The top-bar edit (FeedView.swift, `FeedScreen`)

If it conflicts, re-apply these three changes by hand.

1. In the `@State` list, after `liveToday`:
   ```swift
   /// Smart search is open over the feed (SmartSearchLauncher.swift).
   @State private var searchOpen = false
   ```
2. In `isOverlayPresented`, add `|| searchOpen` to the end of the expression, so the feed pauses
   and tells the home that an overlay is up.
3. In `topChrome`, replace the title
   ```swift
   Text("For you")
       .scaledFont(18, weight: .bold)
       .foregroundStyle(.white)
       .shadow(color: .black.opacity(0.5), radius: 6)
       .accessibilityAddTraits(.isHeader)
   ```
   with
   ```swift
   SmartSearchTopButton(isOpen: $searchOpen)
   ```
   It stays first in the same `ZStack`, under `homeButtons(home)` / `feedButtons`.

## Deploy steps

1. **Migration.** Apply `backend/migrations/0027_smart_search.sql` (SQL editor or `supabase db push`).
   It needs 0011 (`consume_daily_counter`) and is safe to re-run. It was written as 0020 and
   renumbered 0027 when it merged after wave 4 (whose 0020 is the security hardening). Smoke test:
   `select public.consume_anon_allowance('i:00000000-0000-4000-8000-000000000001','web_search',date_trunc('day',now()),86400,2);`
   returns true, true, then false.
2. **Secrets.**
   - `OPENROUTER_API_KEY` already exists. Confirm that `perplexity/sonar` is enabled on the
     OpenRouter account.
   - Set `ANON_LIMIT_SALT` to a long random string (recommended; without it a fixed fallback salt
     is used).
   - Optional overrides:
     - `WEB_SEARCH_GLOBAL_DAILY_CAP` (default 500);
     - `WEB_SEARCH_INSTALL_DAILY_CAP` (25);
     - `WEB_SEARCH_IP_DAILY_CAP` (80);
     - `SMART_SEARCH_ANON_VIDEO_DAILY_CAP` (3);
     - `SMART_SEARCH_ANON_VIDEO_LIVE` (1; set 0 to keep signed-out video search on pool and cache).
3. **Functions.** Deploy with `--workdir backend` so `config.toml`'s `verify_jwt = false` applies:
   `supabase functions deploy web-search` and `supabase functions deploy search`.
4. **Smoke test** (signed out):
   ```
   curl -s -X POST "$URL/functions/v1/web-search" -H "apikey: $ANON" -H "Authorization: Bearer $ANON" \
     -H "x-okiri-install: 00000000-0000-4000-8000-000000000001" -H "content-type: application/json" \
     -d '{"q":"recette poulet","language":"fr","level":"A2","webConsent":true}'
   ```
   Expect `results` with titles, sites and URLs, and, usually, an `answer` labelled AI with
   `sources`. Repeat the call and expect `"cached": true`.
5. **Cost watch.** At the research estimate of 6,000 µ$ per call, 500 searches a day is about $3 a
   day at most. The calls are also counted in `llm_ledger` (task `research`) and stop at the LLM
   day budget. Check `daily_counters` (kind `web_search`) after the first days.
6. **YouTube quota.** Signed-out live searches share the existing `user_search` unit reserve
   (about 100 searches a day app-wide on the free tier). Apply for the quota increase before launch,
   as the decision says.

## Follow-ups

- **Books:** public-domain Gutenberg and Wikisource search opening in the reader. The app has no
  reader path for books (no book model, chapter navigation or long-text paging), so this was not
  built. It needs a book reader first; then add a `books` source (Gutendex and the Wikisource API
  through a small function with a cache) and rows of kind `book`, which already exists in
  `SmartSearchKind`.
- **Session affinity:** apply +`feedSearchSessionDelta` (0.5) to `FeedModel.tasteSession` when the
  search closes. This needs a small FeedView/FeedModel hook, for example exposing
  `FeedModel.applySearch(topics:)` and calling it from the cover's dismissal.
- **Signed-out translation and meaning cards:** they use the existing translation and gloss
  services, which go through `llm-proxy` and need a signed-in session (only cached lookups work
  signed out). For a signed-out learner the card shows the service's honest "not available"
  message, and the rest of the page works. They will work signed out once the proxy accepts the
  anon key with limits; the ProxyClient workstream may already be on this.
- **News full-text search:** news and posts are found by the topic nodes the query names on the
  topic tree, because `originals` has no text search. A `q` parameter on `originals` (headline and
  level-version text) would find stories by any word.
- **Language filter:** Perplexity is asked for target-language pages in the prompt. When OpenRouter
  passes Perplexity's language or `user_location` filters through, add them in `web_search.ts`
  (this needs a small `llm.ts` change, which was left alone here).
- **Audio:** the cards use the device voice (`FrenchSpeech.speakAny` with the language's
  `ttsLocale`). Switch to the natural voice (`ElevenLabsTTS`) when the cards should match the rest
  of the app.
- **The FeedView header comment** still says the top bar holds "For you". It was left as is to keep
  the FeedView edit minimal.
- **A device test of the layout** is still needed: these views were only parsed on Linux. Check
  the icon-to-field match against the ring and avatar sizes on a real device in both text sizes.


## Catalogue validation

For the coordinated catalogue rollout, verify the member and guest counters from 0013 and
0027 and the source-page prerequisites in 0023, 0026, 0029–0031 and 0034. Apply the reviewed
`0036_source_catalogue_paging.sql` before enabling the updated `source` and `typed-search`
functions. The v2 `source` handler needs the four `source_*_catalogue(p jsonb)` functions.
The public typed adapter uses `feed_v2_eligible` and publisher tables directly. A missing
catalogue RPC fails with HTTP 503, including on exact opens, to avoid bypassing current
visibility checks. After deployment, verify a guest and a member can open the same public
source, fetch its next page, and revalidate an item. Also verify a withdrawn item cannot open.

Run `ios/tools/linuxbuild/run.sh --filter 'SmartSearch|SourcePage'` for request scope, source paging,
exact item identity and query submission. Run `PG_IMAGE=postgres:17 bash backend/tools/pg-check/run_source_pages_check.sh`
for the catalogue SQL. In `backend/supabase/functions` run
`deno test --allow-read tests/typed_search_test.ts tests/search_cache_test.ts tests/source_page_test.ts tests/web_search_test.ts`.
The Node test shim skips the production handler tests.

The iOS selectors `OkiriUITests/OkiriUITests/testSmartSearchOpensCreatorProfilePlaysItemAndReturns`
and `OkiriUITests/OkiriUITests/testSearchSourceArticleAndBack` exercise the Search button with
injected public catalogue fixtures. They check accepted keyboard submission, a clip offset,
and scroll and query restoration on Back. The creator fixture suppresses the media provider.
