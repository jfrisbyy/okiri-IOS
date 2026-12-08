# For you engine: audit and build plan

**Status: build plan, 7 December 2026.** Nothing in this document is built. It audits the
recommendation engine as it stands in the repository and sets out the exact work that finishes
it before beta. That work covers the device ranker, the clip-pool backend, measurement and an
offline evaluation harness.

**Why now.** The owner's decision of 7 December 2026 (evening) says the recommendation engine
*is* the product and must be complete before beta. It has to balance five things:
- **taste:** topics, creators and formats;
- **comprehensibility:** known-word coverage and difficulty;
- **mastery:** concepts close to mastery, concepts being learned, weak concepts and missing
  kinds of evidence;
- **vocabulary:** core words not yet proven;
- **profile:** level, goals, news preferences and Kiri's memory.

The feed, the backend and measurement are built and tested together.

**Reads with:**
- [`redesign-pass3-notes.md`](redesign-pass3-notes.md): the owner decisions;
- [`feed-recommender-design.md`](feed-recommender-design.md): the target design;
- [`feed-algorithm-research.md`](feed-algorithm-research.md): the evidence behind it;
- [`vocabulary-frequency-plan.md`](vocabulary-frequency-plan.md): core words and the word-knowledge
  estimate;
- [`backend-clip-pool.md`](backend-clip-pool.md): the pool, search and events as built for review;
- [`curriculum-map.md`](curriculum-map.md) §6–8 and §10: concepts, proving content and clip
  difficulty;
- [`redesign-pass2-spec.md`](redesign-pass2-spec.md): feed-first, micro lessons and "mostly
  media".

**Where this plan overrides earlier documents.** It follows the owner's latest decisions:
- **The word-rank list stays off the app** (pass 3, evening). This replaces the vocabulary
  plan's recommendation to bundle `FrenchFrequency.tsv` (§3.1 there). The device gets only lemma
  ids and frequency *bands*.
- **The feed is a full path to level-up**, mastery must be proven, and vocabulary is part of
  level-up. This replaces the pass-2 "full lessons only" rule that `LevelProgress` still
  implements.
- **Micro lessons include word, phrase and scenario packs.**
- **News comes from any outlet the learner picks** (CNN, ESPN, local papers), in any language.
  Okiri rewrites each story into the target language at the learner's level. The result is
  labelled "Okiri summary · source: X" and links to the original. It is never a translation and
  never attributed to the outlet. This replaces "target-language outlets only" in the evening
  decision and in the recommender design.
- **Follows.** Learners can follow a YouTube channel, an outlet or a topic. This is Okiri's own
  list, never a YouTube subscription. Follows are the strongest taste signal and get a
  guaranteed share of the feed. This replaces the design's "no follows" rule (design §11).
- **Curation comes in phases.** There are no questions at first open, and an account is created
  at the first save. Light, optional asks come at natural moments over the first week, so the
  feed is fully tailored by about day 7. Everything stays editable in Settings. The
  progressive-profiling prompts are part of the engine (§2.14).
- **Okiri is multi-language.** Every piece of this plan is language-agnostic: per-language
  configuration for sources, frequency data, the concept map, ASR and TTS. French is the first
  language (§2.15).

**Concurrent work.** Another agent is changing `FeedPractice`, `FeedRanker` and `LevelProgress`
in a separate worktree to add concept-tagged proving cards. This plan reads the files as they
are today and is designed so that work slots in:
- FE-11 keeps `FeedRanker.compose`'s current signature working, adding parameters only.
- FE-12 consumes their cards through an adapter (`LearningCardCandidate`) and starts after their
  branch merges.
- FE-18 changes `LevelProgress` only after their branch merges.

**Labels.** **Verified** means read in the code or docs in this session. **Inferred** means my
own reasoning, including arithmetic on `Tuning` values that the simulation harness (FE-1) must
confirm.

---

## 0. Summary

**The honest state.**
- **Today's engine is a good composition layer with a thin scorer.** It has no comprehensibility
  model, no vocabulary model and no concept targeting beyond what the lesson selector already
  ranks. It cannot adapt within a session, and it sends no signal anywhere.
- **The backend pool is real code, but nothing is deployed.** The app does not call it. The phone
  still calls YouTube and NewsAPI directly with client keys.
- **Taste is one flat number per 18 topics,** learned from YouTube's uploader-chosen category.
- **Learning cards appear at a fixed share at every level,** about 29% of cards, and are not
  aimed at evidence gaps. Quick checks write no evidence at all.

**The target (v1, for beta).**
- **The server** nominates about 150 candidates from several sources, each with a quota:
  interest, adjacent, trending in the learner's band, fresh, exploration, search-derived,
  vocabulary reinforcement, starter, news and packs. Each candidate carries topic-tree tags, a
  lexical profile (lemma ids and frequency bands only) and smoothed engagement priors.
- **The device** scores every candidate with a named value model: taste, comprehensibility,
  learning value, core-word value, freshness and slot-based exploration. It composes the feed
  under hard re-rank rules and recomposes the unshown cards **after every swipe**.
- **A learning-slot planner** chooses each learning card from concept targets, evidence gaps and
  core-word needs. Its share depends on level and on the session.
- **Follows** (channels, outlets, topics) hold a guaranteed share of the feed.
- **News** comes from any outlet the learner picks, rewritten by Okiri into the target language
  at the learner's level.
- **A progressive-profiling scheduler** asks a few optional questions at natural moments, so the
  feed is fully tailored by about day 7 without a single question at first open.
- **Everything is keyed by target language,** with French as the first configuration.
- **Everything is logged** with request, source, score and propensity. The device counts known
  words, but the words themselves never leave it.
- **An offline simulation harness** with synthetic learners measures media share,
  comprehensibility, mastery and vocabulary progress, and diversity. Every package must pass it
  before it merges.

**The work.** 24 packages, FE-0 to FE-23. They total about **115 engineer-days**, or about 7–8
weeks across three parallel lanes (backend, device, evaluation). The critical path is about 37
days:

FE-0 → FE-5 → FE-7 → FE-8 → FE-10 → FE-11 → FE-15.

Content work runs alongside and is not counted: packs, proving content, the starter set, the
topic taxonomy review and the outlet catalogue.

**Owner decisions needed:** 20, listed in §5.2. The five that block work soonest:
1. lexical data shipped to the device (lemma ids, bands, per-clip form maps);
2. server-side transcript storage;
3. learning-card share by level and the learning weight `w_L`;
4. the free-tier learning-card policy after the trial (YouTube rules);
5. how news stories are sourced for rewriting (feeds vs article extraction, per outlet).

---

## 1. Current state, honestly

### 1.1 What the device engine does today (verified)

| Stage | Code | What it actually does |
|---|---|---|
| Candidates | `FeedSourceService.fetch` | Every page calls the YouTube charts for FR (9 categories × 20, 1 unit each). It also runs up to 1 Shorts `search.list` per load and 3 per session (100 units each), over the 6 `WatchCatalog` queries. It fetches one NewsAPI category per page (`newsapi.org/v2/everything?language=fr`). The YouTube and NewsAPI keys are **client keys in the app binary** (`Config`). With no key, curated fallbacks answer. |
| Item model | `FeedItem` | Has one flat `FeedTopic` (18 cases, from YouTube `categoryId` or the news category). `level` is **nil for every YouTube item**, and news gets an on-device estimate (`ReadingLevelEstimator`). There is no lemma data, no topic tree, no engagement prior and no source tag. `FeedItem` is not `Codable`, so pool JSON cannot be decoded today. |
| User model | `FeedTaste` | Holds `topicAffinity[FeedTopic]` in −1…1, moved by fixed deltas. It also holds hidden kinds, `stretch`, seen ids (≤ 400), liked ids, and muted topics and creators. It has no hierarchy, no session/long-term split, no decay, no bandit, no difficulty tolerance and no creator affinity (only blocks). It is **local only**: not in the cloud snapshot, and lost on a new device. |
| Signals | `FeedSignal` | `watched(fraction)`, `skippedFast` (under 2 s, any content card), like/unlike, save/unsave, `notInterested`, `openedFull` and `lookedUpWord`. A word lookup *raises* topic affinity, so difficulty and interest are conflated. Share is not recorded, although `FeedSheets` has a `ShareLink`. There are no rewatch, too-hard/too-easy, subtitle-toggle or impression signals. |
| Scoring | `FeedRanker.baseScore` + `score` | `affinity×1.0 + levelFit×0.8 (×1.5 before the old Watching unlock) + freshness×0.4 + 0.3 if French audio + jitter×0.05`. In addition, **each candidate independently** has a 15% chance of a +0.6 "exploring" bonus, and its "why" line then becomes "Something new". There is no completion prior, no learning value and no coverage. |
| Composition | `FeedRanker.compose` | Good, and kept: Today pinned first, creator spacing 4, kind run ≤ 3, and seen cards return only to fill a page below 6. Inserts follow cadences (quick check every 5 content cards, speak prompt every 8, micro lesson every 6, progress every 10), at most one per content card, and never more than `feedMaxInsertShare` = 0.4 × content cards. |
| Session adaptation | `FeedModel.loadMoreIfNeeded` | **None within a page.** A page of 12 content cards is composed at once. Signals change `FeedTaste` immediately, but they reach the order only when the next page is composed, when the learner is within 4 cards of the end. Latency is about 8–12 cards. The cached first page (`FeedCache`, ≤ 16 cards, ≤ 48 h) was ranked in an earlier session. |
| Learning cards | `FeedInserts`, `FeedPractice` | **Quick checks:** saved words then met lesson words, shuffled. Answers are "casual": no FSRS write, no concept evidence, and only the streak counts. **Micro lessons:** the top 3 concepts from `LessonPipeline.preview(.smart)`, asked in tap formats only (recognition), recorded through `recordAnswer`. **Speak prompts:** the bundled `SpeakingData`, not concept-tagged and not graded. **Progress and Today** cards. There are no Talk or Text scenes, no packs and no reviews in the feed. |
| Level | `LevelProgress` | Still the pass-2 rule: the level rises when every authored concept of the band has a passed full lesson. There is no proven-mastery rule, no feed path and no vocabulary part. This is being changed concurrently. |
| Learning share | Tuning arithmetic *(inferred)* | The cadences add up to about 0.59 inserts per content card, so the 0.4 cap always binds. Learning cards are therefore about 0.4 / 1.4 ≈ **29% of all cards at every level**, beginners and C1 alike. The pass-3 decision says early levels lean on packs and every level stays a minority, so the share should vary with level. |

**A likely defect, from the `Tuning` values (inferred; FE-1 must confirm it).**

For a B1 or B2 learner, news can crowd out video:
- **A news article** is level-estimated. At the learner's level it scores 0.8 (level fit) +
  about 0.36 (freshness, hours old) ≈ **1.16**.
- **A French-audio YouTube chart video** has no level. It scores 0.4 (unknown fit 0.5 × 0.8) +
  0.3 (audio) + about 0.2 (freshness, days old) ≈ **0.9**.

Only the kind-run limit of 3 stops the news. With 20 articles fetched per page, the pattern
news-news-news-video can fill up to **9 of 12 content cards** with news. That breaks the spirit
of "For you is always mostly media" for intermediate learners. For A1 learners the opposite
happens: news estimated at B1 gets a fit of 0, so it disappears.

**Residue.** `FeedGate` and `watchingUnlocked` still shape `levelFit` and the level weight, but
pass 2 removed time-based unlocks. This should be cleaned up in FE-10.

### 1.2 What the backend does today (verified; built for review, nothing deployed)

| Piece | Status | What it does |
|---|---|---|
| `ingest` | Built | Pulls charts, approved channels' uploads and query-bank searches. Applies the admission rules, discovers channels as pending, and keeps a quota ledger. |
| `enrich` | Built | Fetches native French captions from Supadata, finds a clip window (a port of `ClipFinder`), and computes difficulty (speech rate, sentence length, and rarity from a long-word proxy until `word_frequency` is loaded). The band (`estimated_band`) is **uncalibrated**. It **stores no transcript and no lemma ids.** |
| `refresh` | Built | Re-fetches metadata at 27 days, deletes anything older than 30 days, and drops gone or rejected videos. |
| `feed` + `feed_candidates()` | Built | The SQL keeps eligible ready rows within a band window (unknown bands always pass), minus excluded ids and muted flat topics. It takes **half by recency and half at random**, from a pool of 300. `feed_select.ts` then **re-scores with the device's own formula** (affinity × 1.0 + level fit × 0.8 + freshness × 0.4 + jitter), keeps at most N per channel, and returns 30 items. The items are FeedItem-shaped, with `level` (estimate), `levelIsEstimate` and `difficulty`. |
| `search` | Built | Searches the pool, then the shared cache, then live YouTube (signed-in users only, 10 a day per user, from a 2,500-unit reserve). Results join the pool. No query text is stored with a user. |
| `events` | Built | Validated batch insert into the generic `events` table (an 18-name catalogue, jsonb properties). There are 4 dashboard views: first-session completion, d1/d7 return, cards per session and learning-card engagement. |
| Pool schema | 0002–0005 | `videos` has flat `topic`, `topic_categories` (Wikipedia URLs, stored but unused), the difficulty features, the window and a French full-text search vector. `channels.levels` and `channels.topics` are owner tags, stored but unused. `word_frequency` is keyed by form and empty. |
| Embeddings | 0006 (optional) | `video_embeddings` with `vector(1536)`. The design (§2.4) chose a 384-dimension multilingual model. **The two disagree.** |

### 1.3 Where the device and backend disagree or duplicate

| # | Duplication or disagreement | Consequence | Resolution in this plan |
|---|---|---|---|
| D1 | **The phone calls YouTube for the feed** (charts plus Shorts searches) while the backend pool was built to replace it. | Quota is spent from the app's key, the key can be extracted from the binary, and every learner sees the same chart. | FE-8 makes the pool the primary source. The direct path survives only behind a flag, as an outage fallback. FE-20 removes it and the client key. |
| D2 | **Scoring runs twice with the same formula** (`feed_select.ts` mirrors `Tuning`). | Taste is applied on the server, then again on the device. The server's top 30 out of 300 already narrows toward known tastes, which starves exploration, and the two copies drift. | The server ranks only *within each source* by `source_score`. The device is the single value model (design §5.4). |
| D3 | **Admission rules and `ClipFinder` exist in Swift and TypeScript.** | They can drift. The device still runs `ClipFinder` on direct-YouTube items. | Keep the TS copy authoritative for pool items. The Swift copy serves only the fallback path, and both stay tested against the same 7 synthetic transcripts (already shared). It is deleted with FE-20. |
| D4 | **Transcripts are fetched twice**: the server reads them for the window and difficulty, then discards them; the device fetches them again for subtitles with its own Supadata key. | Double credit spend. Lexical data cannot be recomputed without re-fetching. | Owner decision 4: store transcript text server-side. Until then the server stores lemma ids and a per-window form map (derived numbers), and the device keeps fetching subtitles. |
| D5 | **The level means different things in three places**: the pool's uncalibrated `estimated_band`; news estimated on the device; `learnerLevel` (θ band) for ranking and `certifiedLevel` for display. | Level fit compares uncalibrated estimates with the engine's θ. | Comprehensibility from lemma coverage (FE-6) replaces band-based level fit wherever a lexical profile exists. The band remains a prior and a server filter. |
| D6 | **Topic vocabulary**: 18 flat `FeedTopic` values on both sides, with uploader categories ("People & Blogs" maps to lifestyle). | No "basketball" grain, and no generalisation. | FE-4 adds the topic tree. Level 1 keeps the `FeedTopic` raw values for back-compatibility. |
| D7 | **The events catalogue vs the design's event list.** The built catalogue (`feed_card_view`, `feed_card_skip`, …) carries `{kind, itemId, position}`. The design needs `request_id`, `source`, `source_score`, `value_score`, `explore`, `propensity`, `coverage`, `completion`, `loops` and reasons. | The built events cannot train or debug a ranker. | FE-2 and FE-3 extend the catalogue and its properties, keeping the 4 existing views working. They keep the single generic `events` table rather than the design's partitioned `feed_events`, until volume demands it. |
| D8 | **"Seen" lives only on the device** (≤ 400 ids, sent as `exclude`). | It is lost on a new device, and requests are large. | FE-7 adds a server `user_seen` table, written from impression events. `exclude` shrinks to unsynced recent ids. |
| D9 | **News**: NewsAPI on the device with a client key, French-language articles only, rotating one fixed category per page, with no region, no learner preferences and nothing in the pool. | It does not meet the "tailored news from any outlet" decision. NewsAPI's terms for production use need checking *(inferred)*. | FE-14 adds a server story pool from the outlets learners pick, in any language. Stories are tagged by topic and country, and rewritten into Okiri summaries in the target language at each requested level. |
| D10 | **Vocabulary plan vs the evening decision**: the plan recommends bundling the rank file, but the owner now keeps rank data on the server. | Anything that needs ranks on the device must be redesigned. | FE-5 and FE-6 ship lemma ids, bands and per-item form maps only (§2.3). |

### 1.4 Signals logged today

- **Nothing leaves the device.** There is no telemetry service in `ios/`, and the backend
  `events` function is not deployed.
- **On the device,** `FeedTaste` keeps affinities, seen ids, liked ids and mutes.
  `EngineMetrics` logs lesson-engine diagnostics only. Watching time is credited to activity.
- **Not captured at all:** impressions with position, completion per card, share, rewatch,
  subtitle toggles, too hard / too easy, learning-card skip vs answer, search-as-taste, and the
  "why" shown.

### 1.5 What is missing, pillar by pillar

| Pillar | Exists | Missing for beta |
|---|---|---|
| **Taste** (topics, creators, formats) | Flat topic affinity, creator blocks, kind toggles, creator spacing | **Follows** (channel, outlet, topic) with a guaranteed share; topic tree with propagation and back-off; long-term vs session affinity with decay; a per-domain bandit for exploration; positive creator affinity; format affinity (Short vs clip vs news); topic-run and domain-share rules; slot-based exploration; multi-source candidates; item quality priors; taste sync across devices |
| **Comprehensibility** (coverage, difficulty) | Server difficulty band (uncalibrated); news level estimate; `stretch` toggle | Per-item lemma profile; on-device known-word set and size estimate; coverage `c` and the `f(c)` window by support level; difficulty tolerance learned from skips, taps, toggles and chips; level-mix rule (comfort / easy / stretch); "too hard / too easy" controls (pass-3 proposal); separating "boring" from "too hard" |
| **Mastery and concepts** | Micro lessons on the selector's top concepts (recognition only); `recordAnswer` evidence from micro lessons | Concept targets by class (near mastery, learning, weak or lapsed, new); evidence-kind gaps (recognition, recall, production, second day); proving cards (**concurrent work**); Talk and Text scenes (not built); a planner that matches the card kind to the missing evidence; quick checks that write graded evidence |
| **Vocabulary and core words** | Saved and met words as quick checks | Server lexicon and core-words track; word, phrase and scenario packs (no engine, no content); `VocabularyModel` (proven words, size estimate); core-word value in clip ranking; vocabulary reinforcement source; lemma stamping on gaps and taps; vocabulary in level-up |
| **Profile** (level, goals, follows, news, Kiri) | `learnerLevel` / `certifiedLevel`; `UserPreferences` (modalities, time budget) | Goals and declared interests; follows; chosen news outlets and mix (international / own country / interests) and country; Kiri memory (Kiri is only a mascot view today); search history as a taste source (smart search not built); a first-session design; the progressive-profiling asks of the first week; holdout and experiment arms |

**Language (verified).** The device already routes feed source parameters through `FeedLanguage`
(code, region, relevance language, chart categories, queries), with `.french` as its only
value. That is the right seam. French is hard-coded elsewhere, though:
- `NewsCategory.query` holds French query terms;
- `FeedLanguage.french` takes its Shorts queries from `WatchCatalog`;
- the backend has one `CONFIG.language.code`;
- `difficulty.ts` and the planned lemmatiser assume French tokenisation (elision);
- the concept taxonomy, `FoundationContent.json` and the vocabulary targets are French;
- D12 ("standard European French only") is a French-specific rule.

The pool tables already carry `language` columns (`videos`, `channels`, `query_bank`), which
helps.

---

## 2. Target architecture, v1 (beta)

### 2.1 Shape

```
                    ┌──────────────── SERVER (Supabase) ─────────────────────────────┐
 ingest/enrich ───► │ videos + item_topics + lexical profile + item_stats (hourly)  │
 news_ingest   ───► │ stories (any outlet, any language) → Okiri summaries per       │
                    │   (target language, level), + topics, countries, lex profile  │
 core track    ───► │ lemmas per language (rank, band: server only) → pack order    │
                    │                                                                │
 app request ─────► │ feed_candidates_v2(params):  ~150 rows, each source on a quota │
 (language, top     │  follows · interest · adjacent · trending-in-band · fresh ·    │
  topics, follows,  │  explore · search · vocab-reinforce · starter · news · packs   │
  bandit samples,   │                                                                │
  news mix, ≤20     │  eligibility in SQL; ranked WITHIN source only                 │
  learning lemmas)  └───────────────┬────────────────────────────────────────────────┘
                                    ▼ items + topics + lex{ids,counts,bands,forms} + priors + origin
                    ┌──────────────── DEVICE (iOS) ──────────────────────────────────┐
                    │ FeedScorer: V = engagement P̂s + w_L·Learning + freshness + explore│
                    │   Learning uses the known-word set (device only)              │
                    │ LearningSlotPlanner: concept targets · evidence gaps · core   │
                    │   words · packs · scenes · reviews                            │
                    │ FeedComposer: Today · follow share · media majority ·         │
                    │   learning share by level                                     │
                    │   · creator/topic/domain/kind spacing · exploration slots ·   │
                    │   level mix · news share                                      │
                    │ After every swipe: update session state → re-score → recompose│
                    │   everything after the 2 prepared cards                        │
                    └───────────────┬────────────────────────────────────────────────┘
                                    ▼ events (impression, exit, actions, answers, request)
                    events → item_stats, user_seen, user_feed_profile, dashboard views
```

### 2.2 Candidate generation (server)

**When the device asks.**
- On launch, behind the cached page;
- when unseen usable candidates drop below `feedCandidateRefetchBelow` (30);
- on pull to refresh;
- after a "not interested" that empties a domain.

**Request (v2).** `POST /functions/v1/feed` with `"v": 2`. The v1 parameters stay accepted until
FE-20.

```json
{ "v": 2, "requestId": "uuid", "language": "fr", "nativeLanguage": "en",
  "level": "A2", "stretch": false,
  "kinds": ["short", "clip", "news"],
  "follows": {"channels": ["UC…"], "outlets": ["espn"], "topics": [1203]},
  "topics": [{"id": 1203, "a": 0.82}, {"id": 12, "a": 0.4}],
  "domainSamples": {"sports": 0.71, "food": 0.55},
  "blocked": {"topics": [31], "creators": ["UC…"]},
  "searchTopics": [1203], "profileTopics": [{"id": 4410, "w": 0.5}],
  "learningLemmaIds": [512, 1877],
  "news": {"intl": 0.4, "country": 0.3, "interests": 0.3, "countryCode": "US",
           "outlets": ["cnn", "espn", "local:…"]},
  "starter": false, "exclude": ["yt:…"], "limit": 150, "seed": 42,
  "arms": {"holdout": false} }
```

- `language` selects every per-language table and config (§2.15). Nothing on the server
  assumes French.
- `follows` is the learner's follow list (§2.13). It is also mirrored in `user_follows`, so
  this field covers follows not yet synced.
- `topics` holds at most 20 nodes, merging long-term and session affinity.
- `learningLemmaIds` holds at most 20 ids: words currently being learned, not the known set
  (design §11).

**Sources and quotas.** Quotas are server config (`CONFIG.feed.sources`) and can be overridden
per request arm. Any unfilled quota flows to the interest source.

| Source | v1 share | Query |
|---|---|---|
| `follows` | `feedFollowShare` (0.30) when the learner follows anything; its unused share flows to `interest` | Unseen items from followed channels (newest first, then their best evergreen), followed topic nodes (and their children), and the summaries of followed outlets. The server ingests a followed channel's uploads even if the owner has not approved it (§2.13). |
| `interest` | 35% (scaled down pro rata when `follows` is active) | Items tagged with the request's top nodes or their children, sampled in proportion to affinity. Ordered by smoothed completion × freshness decay. |
| `adjacent` | 10% | Siblings and children of the top level-2 nodes that the learner has not engaged with. |
| `trending` | 10% | Highest smoothed (completion + 2·share + 1.5·save) over 48 h, **within the learner's band**. |
| `fresh` | 10% | Published in the last 72 h from approved channels, within the band window. |
| `explore` | 10% | Domains whose bandit sample is high and whose evidence is low (α + β < 20), restricted to items above the domain's median completion, plus trial items (fewer than 50 impressions in the band). |
| `search` | 5% (0 when there are no `searchTopics`) | Nodes from the device's recent searches (7 days). |
| `vocab` | 5% | `lemma_ids && learningLemmaIds` (GIN index), within the band window. |
| `starter` | 100% when `starter: true`, else 0 | Items tagged with `starter_band` for the requested band (§2.5). |
| `news` | up to `feedNewsShareMax`, split by the `news` mix | Okiri summaries in the request's language and level, of stories from the learner's chosen outlets (any source language): international, `countryCode` coverage, and interest topics (§2.9). |
| `packs` | not media; listed separately | The next pack ids in the core-track order for the band, plus scenario packs matching the top nodes (§2.7). |

**Eligibility in SQL.** These rules come before any source:
- ready;
- metadata refreshed within 30 days;
- in the request's `language`;
- embeddable, not age-restricted;
- target-language audio, or native target-language captions;
- band within `[level−2, level+1]` (+1 with stretch), with null bands allowed;
- not in `user_seen` within 30 days, and never if it was completed;
- creator and topics not blocked;
- kind allowed;
- a variety in the language's `allowedVarieties` (for French: standard European French only,
  D12, once `variety` is tagged).

**Response.**
- Every item carries `origin {source, score, propensity}`.
- `propensity` is the share of the request's slots that the source held. This supports unbiased
  replay later (design §8).
- The server never re-scores across sources (D2).

### 2.3 What each candidate carries

Each candidate is FeedItem-shaped JSON, `"v": 2`, decoded by FE-8:

| Field | Meaning | Privacy and licence |
|---|---|---|
| `topic` | Level-1 node as the `FeedTopic` raw value (back-compatibility) | — |
| `topics` | `[{id, w}]`: up to 3 nodes, weights summing to 1 | — |
| `level`, `levelIsEstimate` | Band estimate (a prior; labelled "≈" if shown) | — |
| `lex.lemmaIds`, `lex.counts`, `lex.bands` | Unique lemmas in the **played window** (clips), the whole Short, or the article, with token counts and frequency bands (1 = ranks 1–500, 2 = 501–1k, 3 = 1–2k, 4 = 2–3k, 5 = 3–5k, 6 = 5–8k, 7 = 8–12k, 8 = 12k+) | Opaque server ids and bands only, **no ranks** (evening decision). Owner decision 1. |
| `lex.forms` | Surface form → lemma id for this window's tokens (about 60–150 entries) | Lets a subtitle tap resolve to a lemma **on the device, with no request**. Owner decision 1. |
| `lex.wps`, `lex.sps` | Words and syllables per second (once syllables are available) | — |
| `priors` | Smoothed rates for the learner's band: complete, like, save, share, fast skip, not interested, and the evidence count `n` | Aggregates across learners only, never per user |
| `origin` | `source`, `score`, `propensity` | — |
| `starterBand`, `sensitive`, `channelId`, `learnerFriendly` | Flags | — |

**Size** *(inferred)*: 150 candidates × about 100 lemma entries × (id + count + band) plus forms
comes to about 60–120 KB gzip-compressed. That is acceptable on launch. Fetch it in the
background behind the cached page.

### 2.4 The scoring function (device, `FeedScorer`)

For learner `u` and content candidate `i` (Short, clip or news), evaluated on every recompose:

```
V(u,i) =  w_c·P̂c + w_l·P̂l + w_s·P̂s + w_sh·P̂sh − w_k·P̂k − w_n·P̂n     (engagement value)
        + w_L · Learning(u,i)                                             (learning value)
        + w_f · Fresh(i)                                                  (freshness)
        + w_x · 1[slot is an exploration slot and i is an explore candidate]
```

Every term is named, with its `Tuning` constant.

**1. Taste affinity with topic-tree spread, `Taste(u,i)`.**
- Back-off per node:
  `A(t) = a_long[t] + spreadParent · a_long[parent(t)] + spreadGrand · a_long[grandparent(t)]`,
  where `spreadParent` = `feedTasteParentShare` (0.5) and `spreadGrand` = `feedTasteGrandShare`
  (0.25).
- Session layer: `S(t)` is the same back-off over `a_sess`, weighted by `feedSessionAffinityWeight`
  (0.6).
- Profile layer: `P(t)` sums declared interests, Kiri facts, news-preference interests and
  search-derived topics. Each entry has its own weight and expiry. It is weighted by
  `feedProfileAffinityWeight` (0.4).
- Combined: `Taste = clamp(Σ_t w_i,t · (A(t) + 0.6·S(t) + 0.4·P(t)), −1, 1)`.
- **Write rule:** a signal's delta δ on node `t` adds δ to `t` and `0.5·δ` to its parent.
  Siblings are never written. "Generalise up quickly, go sideways only by exploration"
  (research §6.3).
- **Decay:** long-term values halve every `feedTasteHalfLifeDays` (30), applied lazily from a
  per-node timestamp. Session values halve every `feedSessionHalfLifeCards` (10) content cards and
  reset after `feedSessionIdleResetMinutes` (30).
- **Creator affinity** `Cr(u,i)` in −1…1 is learned like a topic, with the
  `feedCreatorDelta*` deltas.
- **Format affinity** `Fm(u,kind)` is a small learned bias per kind (Short, clip, news), from
  completions vs skips.
- **Follows are the strongest signal.**
  - A followed creator or outlet has `Cr = 1`, with no decay while the follow lasts.
  - A followed topic node has a floor `a_long[t] ≥ feedFollowAffinityFloor` (0.8), which also
    spreads to its parent by the normal back-off.
  - Items from a follow carry `origin.source = follows` and fill the guaranteed follow slots
    (§2.5).
  - Skips on followed items still teach the engine *which* of that creator's items to show,
    but they never lower the follow itself. Only unfollow or "not interested" does that.

**2. Comprehensibility, `f(c)`.**
- **Coverage:** `c = Σ_ℓ count_ℓ · known(ℓ) / Σ_ℓ count_ℓ` over the item's lexical profile.
- **`known(ℓ)` = 1** when either:
  - the lemma is **tracked-known** (proven, or in review with retrievability ≥
    `vocabKnownRetrievability` = 0.7, with no negative evidence since); or
  - it is **assumed known**: `band(ℓ) ≤ assumedKnownBand(u)` and there is no negative evidence.
    `assumedKnownBand` is the highest band whose estimated P(known) is ≥
    `vocabAssumedKnownBandP` (0.8), from `VocabularyModel`.

  Proper nouns and band-8 tokens that are also in the clip title count as known (names).
- **Window by support level.** This is the design's §5.3 table, shifted by the learner's
  **difficulty tolerance** τ (−0.05…+0.05, learned):

  | Support | Plateau f = 1 | f = 0 at | Above plateau |
  |---|---|---|---|
  | Day one, or A1 (dual subtitles, 0.75×) | [0.80, 0.95] | ≤ 0.65 | Falls to 0.7 at c = 1 |
  | A2 (target-language subtitles, native language on tap) | [0.88, 0.97] | ≤ 0.75 | Falls to 0.6 |
  | B1+ (target language only) | [0.92, 0.98] | ≤ 0.82 | Falls to 0.5 |

- **No lexical profile yet** (an item still being prepared, a fallback item): `f =
  feedNoLexFitDiscount (0.8) × levelFit(band)`. Unknown band: `f = feedUnknownLevelFit` (0.5),
  as today.
- **Coverage class** for the level-mix rule (§2.5):
  - **comfort**: c inside the plateau;
  - **easy**: c above the plateau;
  - **stretch**: c below the plateau, with f ≥ `feedStretchMinFit` (0.3);
  - **ineligible**: f < 0.3, never shown except through "Stretch me".

**3. Learning value, `Learning(u,i)`.**

```
Learning = f(c) · (0.6 + 0.4·u_new) + 0.3·u_learning + w_core·u_core
```

- `u_new` = min(5, unknown lemmas with band ≤ assumedKnownBand + 1) / 5: the "next words" the
  clip exposes.
- `u_learning` = 1 if the clip contains at least 2 lemmas currently being learned, else 0
  (reinforcement).
- **Core-word value `u_core`** = min(1, unproven core-track lemmas of the learner's current core
  band in the clip / 3). The weight is `w_core` = `feedCoreWordWeight` (0.3). The core track's
  current band is what the server's pack order is on.
- **Concept value for media** is 0 in v1: clips carry no concept tags. In v2, Say-it lines tagged
  to concepts make a clip a production opportunity.

**4. Engagement predictions** (heuristic logistic models, in the shape v3 will learn):

```
P̂c  = σ( logit(prior.complete) + β_aff·Taste + β_cre·Cr + β_fmt·Fm + β_fit·(2f−1) + β_src[source] )
P̂k  = σ( logit(prior.skip)     − β_aff·Taste − β_fit·(2f−1) )
P̂n  = σ( logit(prior.ni)       − β_aff·Taste + β_near·nearBlocked(i) )
P̂l, P̂s, P̂sh = σ( logit(prior.x) + β_aff·Taste + β_cre·Cr )
```

- `prior.x` is the server's smoothed rate in the learner's band. With no server prior, the
  device default `feedPrior*` for the kind is used (for example complete 0.35 for clips).
- `nearBlocked` = 1 when the item shares a level-2 node or a creator with something the learner
  marked "not interested" in the last 30 days.

**5. Freshness, `Fresh(i)`.**
- News: `exp(−age / feedNewsFreshHalfLifeHours)` (24 h).
- Videos: `max(0, 1 − ageDays / feedVideoFreshHorizonDays)` (14 days, matching the server).
- Unknown date: `feedUnknownFreshness` (0.25).

**6. Exploration.** Exploration moves from the current per-candidate 15% coin flip to **slots**.
- The composer reserves `feedExplorationShare` (0.15) of content slots, at most
  `feedExplorationPerPage` (2) per 12 and never in the first 2 content cards of a session (the
  starter session is the exception).
- An exploration slot is filled by the highest V among candidates whose `origin.source ∈
  {explore, adjacent}` or whose level-1 domain has bandit evidence below `feedBanditLowEvidence`
  (20), plus `w_x` = `feedExplorationBonus` (0.6).
- The "why" line says so honestly, and only on those slots.

**Starting weights.** All are in `Tuning`, in a new `MARK: Feed engine v1 — value model` block;
the server's `ranker_config` can override them by version.

| Term | Weight | Term | Weight |
|---|---|---|---|
| `w_c` completion | 1.0 | `w_n` not interested | 6.0 |
| `w_l` like | 0.5 | `w_L` learning | 1.0 (owner decision 3) |
| `w_s` save | 1.5 | `w_f` freshness | 0.3 |
| `w_sh` share | 2.0 | `w_x` exploration slot | 0.6 |
| `w_k` fast skip | 0.8 | `β_aff`, `β_cre`, `β_fmt`, `β_fit`, `β_near` | 2.0, 0.8, 0.5, 1.5, 2.0 |

**"Why you're seeing this"** is the term that contributed most, among:
- topic ("Because you watch basketball");
- adjacent ("More sports, since you like basketball");
- comprehensibility ("Easy win at your level", for the easy class);
- vocabulary ("Uses words you're learning", or "Has 3 of the most common words you haven't
  proven yet");
- trending ("Popular with A2 learners this week");
- fresh;
- news preference ("News about the US, in French");
- exploration.

These become new `FeedReason` cases.

### 2.5 Re-rank and composition rules (device, `FeedComposer`)

The existing rules are kept. The new ones carry a `Tuning` name.

| Rule | Value | Notes |
|---|---|---|
| Today card pinned first, once per feed | existing | — |
| **Follow share**: at least this share of content cards come from follows while unseen follow items exist, spread across the followed entities (round-robin by freshness) | `feedFollowShare` 0.30, `feedFollowShareMax` 0.6 | **New** (owner decision: guaranteed share). Creator spacing still applies, and followed items count toward the domain cap at half weight (`feedFollowDomainWeight` 0.5), so a sports follower can still get a sports-heavy feed. |
| **Media majority**: learning cards ≤ `feedMaxInsertShare` × content | 0.4 (hard cap ≈ 29% of cards) | existing, kept as the ceiling |
| **Learning-card target share by level** | `feedLearningShareA1` 0.25 · `A2` 0.22 · `B1` 0.20 · `B2` 0.18 · `C1`/`C2` 0.15 (share of all cards, Today excluded) | **New.** Owner decision 3. Packs lean early, because the planner's core-word need is highest at A1 (§2.7). |
| **Session dose** | Multiply the target by `feedLearningDoseDown` (0.7) after `feedLearningSkipsToBackOff` (2) consecutive learning cards scrolled past unanswered; by `feedLearningDoseUp` (1.15) after 3 answered in a row; floor 0.08, cap at the hard cap | **New.** Respects mood without ever reaching zero. |
| No two learning cards adjacent; no same learning kind twice in a row | — | existing, plus the kind rule |
| Creator spacing | `feedCreatorSpacing` 4 | existing |
| Kind run | `feedMaxKindRun` 3 | existing |
| **Topic run**: at most N in a row from one level-2 node | `feedTopicRunMax` 2 | new |
| **Domain share**: no level-1 domain above this share of any 12-card window, unless fewer than 3 domains have positive affinity | `feedDomainWindowShareMax` 0.4 | new |
| **News share** of content cards, split by the learner's mix | `feedNewsShareMax` 0.25 at every level (summaries are written at the learner's level) | new; fixes the news-crowding defect |
| **Level mix** per 12 content cards, by coverage class | comfort 70% · easy 20% · stretch 10% (`stretch` on: 50 · 10 · 40) | new; replaces the single level-fit term |
| **Exploration slots** | 15%, at most 2 per 12, not in the first 2 cards, never adjacent | changed (slot-based) |
| **Sensitive themes**: items whose topic node is flagged `sensitive` | `feedSensitivePerWindow` 1 per 12 | new |
| Seen items return only to avoid an empty feed | existing (`feedMinimumContentCards` 6) | existing; the server's `user_seen` is added |

**Algorithm.** Greedy: for each slot, take the highest-V candidate that satisfies every rule.
When nothing qualifies, relax the rules in a fixed order:
1. level mix;
2. domain share;
3. topic run;
4. kind run;
5. creator spacing, never.

This is today's relaxation pattern, extended.

### 2.6 Session-level adaptation after every swipe

When a content card leaves the screen (`FeedModel.cardDidDisappear`):

1. **Derive signals.** Completion fraction, fast skip, loops, subtitle toggles, word taps and
   speed. Disentangle a skip:
   - a fast skip on a card in the **stretch or ineligible** class counts for taste at
     `feedSkipBelowWindowTasteFactor` (0.3), and adds a difficulty signal (τ −0.01);
   - a fast skip on a **comfort or easy** card counts fully;
   - two word taps or more on a comfort-class card are a difficulty signal (τ −0.005 per tap
     beyond 2), **not** a taste signal. This changes today's `lookedUpWord` rule.
2. **Update** long-term and session affinity, creator and format affinity, the domain bandit
   (the design's §7.1 table), τ, and the learning-dose state.
3. **Recompose** every card after the first `feedLockedAhead` (2) upcoming cards. Those are kept
   because they are prepared and playing; everything beyond them is re-scored and re-composed
   from the unshown pool.
4. **Detect session states.**
   - **Bored:** `feedBoredSkipRun` (3) fast skips in a row. The next slot becomes an
     exploration slot drawn from the domain with the highest bandit sample, in the easy or
     comfort class.
   - **Struggling:** 2 too-hard signals within 5 cards. Prefer the easy class for the next
     `feedStruggleEasyCards` (4) cards, and raise the dual-subtitle default for the session.
5. **Refetch** candidates when fewer than 30 usable unseen remain.

**Budget.** A recompose of 200 candidates must take ≤ `feedRecomposeBudgetMs` (8 ms) on an
iPhone 12 class device. FE-11 checks a Linux proxy: ≤ 5 ms in the harness's release build. Swipe
animations are never blocked, because the recompose runs on the model, off the view.

### 2.7 Learning cards: the slot planner (mastery and vocabulary)

When the composer opens a learning slot (§2.5), `LearningSlotPlanner` picks one card from every
available learning candidate.

**The candidates:**
- micro lessons;
- proving cards from the concurrent work (recall quick checks, Say-it lines);
- word, phrase and scenario packs;
- Talk and Text scenes (once built);
- speak prompts;
- a swipe-review stack when reviews are due;
- progress cards (outside the planner: they keep their own cadence, at most one per
  `feedProgressEvery`).

**Concept targets** come from the store, computed once per recompose by
`ConceptTargets.build(store:now:)`. For each concept the engine can teach, they record:
- **class:**
  - `nearMastery`: mastery ≥ `feedNearMasteryThreshold` (0.7), but some certification
    requirement unmet;
  - `lapsed`: `Concept.lapsedAt` set;
  - `weak`: mastery < `feedWeakThreshold` (0.4) after at least `Tuning.minObservations`;
  - `learning`;
  - `frontier`: new, prerequisites met, at the learner's band;
- **missing evidence kinds:** recognition, recall, production (grammar only), and a second
  distinct day. These are read from the mastery rule the concurrent work implements. The
  planner must not re-implement the rule; it calls it.
- **last evidence day,** so recall is offered on a later day than recognition.

**Value of a learning candidate `k`** (each term in `Tuning`, `MARK: Feed engine v1 — learning
planner`):

```
LV(k) =  1.0 · [concept nearMastery AND k provides a missing evidence kind]      certNeed
       + 0.8 · [concept lapsed]  + 0.6 · [concept weak]                          repair
       + 0.5 · [concept learning]                                               progress
       + 0.4 · frontierFit · [k teaches (micro lesson)]                         teach
       + coreNeed(level) · unprovenShare(k)                                     core words
       + 0.5 · min(1, dueReviews / 10) · [k is the review stack]                reviews
       + 0.3 · A(topic(k)) · [k is a scenario pack or scene]                    taste
       + 0.3 · goalMatch(k)                                                     profile and Kiri
       + 0.2 · [k relates to the card just watched: same level-2 topic, or its words were in the clip]   context
       − 0.5 · [k's concept already got a card this session]                    novelty
       − 0.3 · [same learning kind as the previous learning card]
       − 0.3 · productionFatigue · [k is Say it or a scene]
```

**Rules:**
- **`coreNeed(level)`** is A1 1.0, A2 0.8, B1 0.6, B2 0.4 and C1/C2 0.3 (`feedCoreNeed*`).
  Because of this, packs dominate early learning slots without any separate "pack quota".
- **Evidence-kind matching:**
  - a missing recognition is filled by a micro lesson or a tap quick check;
  - a missing recall by a typed or choose-the-form recall check, on a day after the recognition;
  - a missing production by Say it, a typed answer, or a Talk or Text scene.
- A candidate that would add only evidence the concept already has scores no certNeed.
- **Quick checks become graded evidence** wherever the concurrent work makes them
  concept-tagged. The current casual word quick checks stay casual unless they come from a pack's
  words (FE-13).
- **Answer recording** keeps using `AppStore.recordAnswer` and the evidence-integrity rules
  (`workplan.md`). The planner decides only *which* card to show; it never weights evidence.

**Packs** (FE-13):

| Pack | Content | How it is chosen |
|---|---|---|
| **Word pack** | 4–6 core words with meaning, audio, an example and a 3-item drill | The server's core-track order for the learner's band (rank stays on the server), skipping packs whose words are all proven. Value comes from `coreNeed × unprovenShare`. Context bonus if the last clip contained 2 or more of its words. |
| **Phrase pack** | 3–5 set phrases, tied to a phrasing or register concept where one exists | Same order rule. Also gets certNeed when it proves a phrasing concept. |
| **Scenario pack** | "At the doctor's", "A day at the beach": words, phrases and one short practice | Taste and profile: `A(topic)` (beach → travel/outdoors), `goalMatch` (travel goal, a Kiri fact "trip to Lyon in May"), and season or freshness from the server. |

- Pack content is authored through the pipeline (`workplan.md`). The engine never generates
  French.
- A pack's answers produce graded evidence per lemma (`VocabularyModel`) and per concept where
  tagged.

### 2.8 Cold start and the first session

**The first session is designed, not emergent.** The owner decided it needs designing.

1. **Level is unknown, and no question is asked at first open** (owner decision: curation comes
   in phases).
   - The engine starts at the **beginner starter band**, with day-one support (dual subtitles,
     0.75×), and infers the band from behaviour:
     - fast skips on comfort-class clips;
     - word taps per minute;
     - subtitle toggles;
     - the first pack's answers.
   - Evidence that the learner is well above beginner moves them up one starter band within the
     session (`firstSessionBandUpSignals`, 3). Examples are completing a clip with English
     subtitles off, or acing the first pack.
   - The explicit "How much <language> do you know?" ask, and placement, come later at a natural
     moment (§2.14).
2. **Starter set.** About 36 items per starter band (beginner, A2, B1+): 3 per domain across 12
   domains. Each is ≤ 45 s, has a proven or curated completion record, and is learner-friendly or
   high-coverage. They are tagged `starter_band` in the pool (owner curation, decision 15).
3. **Order.**
   - Today card in its first-day form;
   - 3 broad-appeal openers (music, animals, food or comedy);
   - then one card per remaining domain, interleaved, never two from one domain in a row;
   - **a word pack after content card 3** for the beginner band (it teaches words before clips);
   - a micro lesson at the normal cadence;
   - for beginners only, a pre-teach card of up to `preTeachWordsPerClip` (3) words before each
     clip (vocabulary plan §3.4).
4. **Learning from every swipe** (design §7.1): the bandit and affinity updates,
   with skips on below-window clips down-weighted. By card 4 or 5 the session re-score is in
   effect. By cards 12–15 the interest source takes over the next request. A learner who taps
   Follow during the first session gets that follow's share from the next recompose.
5. **Bandit priors:** `Beta(1 + 5·p_d, 1 + 5·(1 − p_d))` from the population completion of domain
   `d` at the band (from `item_stats`, or a flat 0.5 before data exists). The device region is a
   weak prior only at level 3 (NBA vs Premier League) and for news "own country".
6. **"First session complete"** (for the dashboard): 8 content cards **and** 1 learning card
   answered. The current views count `first_session_complete` but nothing defines it yet.
7. **Speed:** card 1 appears within 1 s, from `FeedCache` when a cache exists. On a fresh install
   the starter request races a 1 s budget, with Okiri-authored cards (Today, a word pack) shown
   first if it loses. **No YouTube metadata may be bundled** in the app: it would be stored API
   data older than 30 days (§5.1).

**Returning learner on a new device.** `user_feed_profile` is pulled at sign-in: long-term
node affinity, creator affinity, bandit, blocks, τ and news preferences. A guest's taste uploads
at account creation, alongside the existing progress migration.

### 2.9 Tailored news from any outlet

**Owner decision** (pass-3 notes, "News from any outlet").
- The learner picks outlets from anywhere (CNN, ESPN, a local paper), in any language, plus
  international news, their own country's news and their topics.
- Okiri rewrites each story into the target language at the learner's level ("A1 CNN, B2
  ESPN").
- The text is **Okiri's own summary of the facts**, never a translation. It is labelled
  **"Okiri summary · source: CNN"**, links to the original, and is never attributed to the
  outlet.

**Preferences** (set through the phased asks, §2.14, and editable in Settings → Feed preferences
→ News):
- **outlets:** chosen from a server-side outlet catalogue (searchable, any language). An outlet
  can also be followed (§2.13);
- **the mix:** **International**, **My country** and **My interests**, normalised to sum to 1;
- **country:** defaults to the device region, and can be overridden (owner decision 8);
- **on or off:** the existing kind toggle.

**Server pipeline (FE-14).** Stories and summaries are language-agnostic, keyed by target
language and level.

1. **Ingest** (`news_ingest`, hourly) reads catalogued outlets' RSS/Atom feeds (any source
   language) into `news_stories`. It stores:
   - outlet, URL, source language, headline, the feed's own excerpt and publication time;
   - topic nodes and country tags (from the section mapping, else a constrained classifier);
   - **source text for summarising**, only where the outlet's terms allow server-side
     extraction (owner decision 5). Otherwise the summary is written from the headline and
     excerpt only, and is shorter.
2. **Rewrite on demand, then cache.** The first request for a `(story, target language, level)`
   triple that will actually be shown generates an Okiri summary, through the existing
   OpenRouter key with a server prompt. The result is cached in `news_summaries` and shared by
   every learner at that language and level. No user data goes into the prompt.
3. **Checks before the summary may be served.** Each is a pure function plus one LLM judge call:
   - **Not a translation:** low n-gram overlap with a machine back-translation of the source
     sentences (`newsMaxSourceOverlap`), a length ≤ `newsSummaryMaxShareOfSource` of the
     source, and its own structure (headline + 3–6 short sentences at the level).
   - **Lexical ceiling for the level:** the share of tokens above the level's band target ≤
     `newsLexicalCeilingShare`, using the server lexicon for that language. Regenerate once,
     then drop the summary.
   - **Faithfulness:** a judge checks that every claim is supported by the source. If unsure, the
     summary is dropped, never shown.
   - **Attribution:** the label "Okiri summary · source: <outlet>" and the link are added by the
     app from structured fields, never by the generated text. Quotes from the outlet are
     removed.
4. **Expiry:** stories expire after `newsMaxAgeDays` (7) and summaries with them. No YouTube data
   is involved.
5. **The card** shows the Okiri summary in the target language, at the level, with tap-to-learn
   from its `lex.forms` and an audio read-out through the language's TTS. It carries the
   "Okiri summary · source: X" label and an "Open original" link, plus the outlet's headline in
   its own language if the owner wants it.

**Candidate split.** The `news` source fills its quota by the mix, from the learner's outlets
first, then catalogue outlets in the same bucket:
- `intl`: international desks, or stories with no single-country tag;
- `country`: stories tagged with `countryCode` (for example US news, summarised in French);
- `interests`: stories on the learner's top nodes and followed topics.

Because summaries are written *at* the level, comprehensibility is high by construction. The
engine still computes `f(c)` on the summary's lexical profile with the reading windows (98%
coverage target, research §6.6), which catches drift. A1 news is on by default, now that
summaries can be written at A1.

**Cost control** (inferred; FE-1 and beta measure it):
- generation happens only for stories that were selected into a request's `news` quota and
  appear in the top half of the composed tail;
- summaries are shared across learners at the same language and level;
- there is a daily server cap (`CONFIG.news.summaryDailyCap`).

**Feedback.** Opening, reading time and "not interested" update taste on the story's nodes and
outlet (as a creator), and on the learner's news-mix estimate. Persistent avoidance of the
country bucket lowers its share, within ±0.15 of the stated mix.

### 2.10 Search as a taste signal

The smart search UI is separate pass-3 work. The engine side:
- **Derive topics.** The search result items carry topic nodes (pool and news). The device
  derives the query's topics from the **results the learner opened**, or, if none were opened,
  the top 3 results. Each is weighted by position.
- **Apply them:**
  - add `feedSearchTasteDelta` (0.25) to long-term affinity, with the parent rule;
  - add 0.5 to session affinity;
  - add the nodes to `searchTopics` for 7 days.
- **What leaves the device:** the query text goes only to the `search` function, which needs it
  for live YouTube. It is stored only in the shared cache, without a user id (as built). The
  event `search_submit` carries `{intent, resultCount, topicIds}`, **never the text**.
- **Search history** stays on the device in a clearable list (`SearchHistory`, persisted beside
  `FeedTaste`), as decided.

### 2.11 Profile and Kiri memory

**`LearnerProfile`** (device, mirrored in `user_feed_profile`). It holds:
- level and level confidence;
- goals (travel, work, studies, family, culture, exams), all optional and set by a phased ask,
  in Settings or by Kiri;
- follows (§2.13);
- news outlets, mix and country;
- declared interests (topic nodes);
- **Kiri facts.**

**Kiri facts** are the only form in which Kiri's memory reaches the engine:
`{topicIds, scenarioPackIds, weight, expiresAt, source: kiri}`. For example: "trip to Lyon in
May" gives travel/France and the scenario packs hotel and train, expiring 31 May. The engine
treats them as a decaying profile prior `P(t)` (§2.4) and as `goalMatch` (§2.7). It never reads
the conversation.

Where the memory itself lives (device or server, and how it is extracted) belongs to the Kiri
build: owner decision 9. This plan only fixes the interface, so the engine is complete before
Kiri is.

### 2.12 Privacy split

| Data | Stays on the device | Goes to the server |
|---|---|---|
| Known-word set and per-lemma evidence | ✔ | Never. Only the ≤ 20 currently-learning lemma ids in a candidate request (design §11), and coverage *numbers* per impression |
| Vocabulary size estimate | ✔ | Optional: the band-level estimate in a daily `vocab_estimate` event (owner decision 6) |
| Word taps | ✔ (as evidence) | `word_tap` with the item id, the band and `knownBefore`; the lemma id only if the owner allows (decision 6) |
| Search text and history | ✔ | The query text, transiently, to `search` (needed for live results; not stored with a user). Events carry derived topic ids only |
| Topic, creator and format affinity; bandit; τ | Working copy | Mirrored to `user_feed_profile` (RLS: own row) for cross-device continuity; cleared by "Reset what it learned" |
| Seen items | Working copy | `user_seen` (own rows), written from impressions |
| Follows | Working copy | `user_follows` (own rows; needed for candidates). Private: never shown to anyone, never sent to YouTube |
| News outlets, mix and country | Working copy | Sent in feed requests; mirrored in `user_feed_profile`. Summaries are generated per (story, language, level), never per user |
| Answers to profiling asks | ✔ | Only the resulting profile fields (goals, level band, outlets), never free text |
| Kiri facts | Depends on decision 9 | Only `{topicIds, packIds, expiry}` if mirrored |
| Concept mastery and evidence | ✔ (existing store and cloud snapshot) | Existing progress sync only; never in feed requests |
| Frequency ranks | Never on the device | ✔ server-only (`lemmas`) |

### 2.13 Follows

**What can be followed.**
- **A YouTube channel**, from the ⋯ sheet on any video card or from search.
- **An outlet**, from a news card, search or Settings.
- **A topic node**, from the "why" line ("Because you watch basketball · Follow"), search,
  a phased ask, or Settings.

Follows are **Okiri's own list**. Nothing is subscribed on YouTube, no YouTube account is
connected, and nothing is required to watch (YouTube rules, §5.1). Follows are private.

**Engine effect.**
- **The strongest taste signal** (§2.4): `Cr = 1` for a followed creator or outlet, and an
  affinity floor for a followed topic.
- **A guaranteed share** (§2.5): `feedFollowShare` of content cards while unseen follow items
  exist. It is filled round-robin across follows, newest first. A follow with nothing new left
  falls back to its best unseen evergreen items, then yields its share to `interest`.
- **"More like this"**: following a channel also adds its topic nodes to the profile prior at
  `profileDeclaredInterestWeight`, so similar creators get explored.
- **"Not interested" on a followed creator** asks "Unfollow?" and never silently overrides the
  follow.

**Channels outside the approved pool.**
- A learner may follow any channel. The server then:
  - polls its uploads (1 unit per 50; `channels.followers > 0`);
  - applies every admission rule: embeddable, not age-restricted, target-language audio or
    native target-language captions, safe search;
  - serves its items **only to its followers** until the owner approves the channel
    (`videos.visibility = 'followers'`).
- Discovery still queues the channel as `pending` for owner review (owner decision 19).
- **A channel in another language** (an English creator followed by a French learner) cannot be
  served as target-language content. The follow sheet offers the creator's target-language
  channel when the catalogue maps one (`channel_language_links`). Otherwise it explains that
  the channel has no <language> videos, and offers to follow its topics instead.

**Server.** `user_follows (user_id, kind: channel|outlet|topic, ref, language, created_at)`,
with own-row RLS and a `channels.follower_count` rollup used for curation priority. Follows are
keyed by `language`: a learner of two languages has separate follow lists, except for topics,
which can be shared.

### 2.14 Progressive profiling over the first week

**Rule** (owner decision, "Curation comes in phases"):
- first open: straight into For you, no questions;
- first save: create an account;
- over the first week: light, optional asks, each at a natural moment;
- fully tailored by about day 7, with every answer editable in Settings.

The asks are part of the engine because *when* to ask, and *what* each answer changes, are
ranking decisions.

**`ProfilingAsks`** (pure, FE-23) holds a catalogue of asks. Each ask has:
- an id;
- the profile field it fills;
- a trigger condition;
- the surface (an end-of-card chip, its own small card between content cards, or a Kiri message);
- a value of information;
- a cooldown.

| Ask | Trigger (the natural moment) | Surface | Fills |
|---|---|---|---|
| "More like this?" (Yes · Follow <creator> · Not really) | A content card completed ≥ 80% (or looped) in a domain with low bandit evidence, or the 2nd completed item from one creator | End-of-card chip, after playback ends | Follow, or a topic or creator boost |
| "What news do you want?" (international / my country / topics, plus outlet picks) | The first news card the learner opens or reads ≥ 15 s | Chip on the news card, opening a sheet | News outlets, mix, country |
| "What do you want <language> for?" (travel, work, studies, family, culture, exams) | A Kiri message on day 2–4 (or a small card if Kiri is not built yet) | Kiri thread / card | Goals → scenario packs, priors |
| "How much <language> do you already know?" (none / some / a lot; or "Take a placement test") | After the first word pack, or after 2 easy-class completions with English subtitles off, or after 2 too-hard signals | Small card between content cards | Level band (replaces the first-session chip) |
| "Follow <topic>?" | The same level-2 node completed 3 times in a session | "Why" line action | Topic follow |
| "Your country for news?" | First news-mix answer without a country | Inside the news sheet | Country |

**Scheduler rules:**
- At most `profilingMaxAsksPerSession` (1) per session and `profilingMaxAsksPerDay` (2) per day,
  only in days 1–`profilingWindowDays` (7). After that only "More like this?" stays, at
  `profilingLateAskEvery` (1 per 3 days).
- **Never over a playing video and never before playback.** Asks appear after a card ends, or
  as their own card (YouTube rules).
- **Never in the first `profilingQuietCards` (6) content cards of the first session.**
- Each ask can be skipped. A skipped ask returns at most once (`profilingRetryAfterDays`, 2),
  then never.
- **Choosing among due asks:** highest value of information first, where value = the expected
  change in the feed if answered. Examples: news asks are worth more when the news share is
  above 0; the level ask is worth more when the band estimate's uncertainty is wide.
- An ask counts as a card for the learning-share and media-majority accounting (it is not
  media).

**"Fully tailored by day 7"** is measured, not asserted. `profileCompleteness` combines:
- the follow count or ≥ 3 domains with evidence;
- news preferences set or news switched off;
- a level band with narrow uncertainty;
- goals set or skipped.

The dashboard tracks the share of learners at ≥ 0.75 by day 7 (§4.2).

### 2.15 Language-agnostic by construction

Okiri is multi-language, and French is the first configuration. No engine code may name a
language.

**Per-language configuration.**
- **Device:** the existing `FeedLanguage` seam grows into a `TargetLanguageConfig`. It holds:
  - code, display name and allowed varieties (French: standard European, D12);
  - chart region and relevance language (the fallback path only);
  - support defaults per level (dual subtitles, speed);
  - ASR and TTS locales (Say it, scenes, news read-out);
  - the tokeniser id;
  - the band edges and vocabulary targets per level;
  - the coverage windows (defaulting to the shared table);
  - whether a concept map and packs exist yet.
- **Server:** a `languages` table (or `CONFIG.languages[code]`) holds the same server-side facts:
  - query bank, chart regions, outlet catalogue scope and lexicon version;
  - the tokeniser/lemmatiser plug-in, the summary prompt template and the band targets.

**Keyed by language** (columns, or the key of a map):
- `videos`, `channels`, `query_bank` (already);
- `lemmas` and `lemma_forms`;
- `news_summaries`;
- `pack_lemmas` and `MicroPacks.json`;
- the starter tags;
- `user_follows`, `user_seen`, `user_feed_profile` (the taste profile per target language;
  topic affinities may seed a new language's profile at half weight);
- `item_stats` (stats per language and band);
- `VocabularyModel` (per language, by lemma id);
- the events (`targetLanguage` property).

**Language-neutral:**
- the topic tree (English labels for the UI's own language, localised later);
- the scorer, composer, planner and simulation;
- the event schema.

**Not available in a new language until its data exists.** When a language lacks any of these,
the engine degrades gracefully:
- a frequency list and lexicon: coverage falls back to `levelFit` of the band;
- a concept map and proving content: the planner offers only packs and media;
- packs;
- a starter set;
- ASR and TTS: production cards are skipped.

A language is "feed-ready" when its config passes `LanguageReadiness.check`: a lexicon, a starter
set per band, an outlet catalogue scope and ≥ N approved channels.

**Native language.** The learner's own language (English only today, per pass 2) is a separate
parameter. It is used for glosses, the support subtitles and the UI, never for ranking.

---

## 3. Work packages

**Migration numbers** in this section are placeholders. They are assigned in merge order: FE-21's
languages migration, for example, merges first.

**Sizes:** **S** is 1–2 engineer-days, **M** 3–5 and **L** 6–10. Every package follows
`workplan.md`:
- every constant goes in `Tuning.swift` (device) or `_shared/config.ts` (backend), in its own
  `MARK` block;
- view-free logic;
- the Linux harness passes with zero warnings;
- new product files are added to `ios/tools/linuxbuild/engine-files.txt`;
- backend tests run under `backend/tools/node-test-shim`;
- every migration is "FOR REVIEW ONLY" until the owner approves it;
- each package's simulation gate in FE-1 must pass before it merges.

**Lanes.**
- **Backend:** FE-3, FE-4, FE-5, FE-7, FE-14 (server side), FE-19 (server side), FE-21 (server
  side), FE-22 (server side).
- **Device:** FE-2, FE-6, FE-8 to FE-13, FE-15 to FE-18, FE-21 to FE-23.
- **Evaluation:** FE-0 and FE-1 first, then a gate for every package.

**Language rule for every package.**
- Every new table, cache, resource and persisted store is keyed by target language.
- Every test suite runs once with the French config and once with a **synthetic second language
  `xx`** (FE-21) to prove nothing is hard-coded.

**Dependency graph** (→ means "needs"):

```
FE-0 contracts ─┬─► FE-21 language plumbing (with FE-0, before the schema work lands)
                ├─► FE-1 simulation harness (baseline first)
                ├─► FE-2 device telemetry ──► FE-3 events v2 + stats + dashboard
                ├─► FE-4 topic tree ─────────────┐
                ├─► FE-5 server lexicon ──► FE-6 vocabulary model + comprehensibility
                │                          │
                └─► FE-7 candidates v2 ◄───┴─ (FE-3 stats, FE-4 topics, FE-5 lex)
                        │
                        ▼
                    FE-8 pool client + FeedItem v2 ──► FE-9 taste v2 ──► FE-10 scorer ──► FE-11 composer + per-swipe re-rank
                                                                                         │
   concurrent proving-cards branch (merged) ──► FE-12 learning slot planner ◄────────────┤
                                                FE-13 packs ◄─ FE-5, FE-6, FE-12          │
                                                FE-14 tailored news ◄─ FE-4, FE-5, FE-7   │
                                                FE-15 first session ◄─ FE-7, FE-11, FE-13 │
                                                FE-16 search as taste ◄─ FE-9 (+ smart search UI)
                                                FE-17 profile + Kiri interface ◄─ FE-9
                                                FE-18 vocabulary in level-up ◄─ FE-6 + merged LevelProgress
                                                FE-19 experiments + remote config ◄─ FE-3, FE-10
                                                FE-22 follows ◄─ FE-7, FE-9, FE-11
                                                FE-23 progressive profiling ◄─ FE-11, FE-14, FE-17, FE-22
                                                FE-20 legacy removal ◄─ beta soak
```

**Critical path:** FE-0 (2) → FE-5 (8) → FE-7 (8) → FE-8 (3) → FE-10 (4) → FE-11 (7) → FE-15 (5),
about 37 days.

---

### FE-0. Contracts and shared fixtures (S, 2 days)

**Goal.** Freeze the wire formats before three lanes start, so that Swift and TypeScript test
against the same bytes.

**Files:**
- `backend/supabase/functions/tests/fixtures/feed_v2_request.json` and `feed_v2_response.json`;
- `backend/supabase/functions/tests/fixtures/events_v2.json`;
- copies under `ios/OkiriTests/Fixtures/`, plus a check that they match (a small test
  that compares hashes written in a manifest);
- `docs/feed-engine-build-plan.md` §2.2–2.3 is the reference, with an appendix of the exact
  schema added here when the package lands.

The fixtures include `language`, `follows`, the news fields (summary, `sourceOutlet`,
`originalUrl`, `summaryLevel`) and a second-language (`xx`) variant.

**Tests.** The TS parser and the Swift decoder each round-trip the fixtures, in FE-7 and FE-8.

**Acceptance.** Both lanes import the same fixtures. Any change to them needs a fixture version
bump (`"v": 2`).

---

### FE-1. Offline simulation and evaluation harness (M, 5 days; it then grows with each package)

**Goal.** Measure engine quality instead of guessing. It runs the **real** `FeedModel`,
`FeedRanker` (later `FeedScorer`/`FeedComposer`) and `LearningSlotPlanner` on Linux against
synthetic learners and a synthetic catalogue. **Build it first, against today's engine**, so the
baseline exists before anything changes.

**Files** (test target; the product code is untouched):
- `ios/OkiriTests/FeedSim/SyntheticCatalogue.swift`:
  - generates N items (default 5,000) over a synthetic topic tree (12 domains × 6 level-2
    nodes), 400 creators, kinds (55% Short, 35% clip, 10% news), bands A1–C1, and durations;
  - lexical profiles: lemma ids drawn from a Zipf distribution over a synthetic 12,000-lemma
    vocabulary with the real band edges, with harder bands using higher ranks;
  - a hidden "quality" per item;
  - **no French strings**: ids and numbers only.
- `ios/OkiriTests/FeedSim/SyntheticViewer.swift`, which extends the existing
  `SyntheticLearner` (`HeadlessDriver.swift`) with:
  - a hidden **true taste** over level-2 nodes (1–3 strong interests plus 1 hidden interest that
    exploration should find), a true creator taste and a format preference;
  - a hidden **true vocabulary**: P(known) per band by archetype, plus a learned set that grows
    with tapped and practised words;
  - the existing true concept mastery;
  - **behaviour model:**
    - `P(complete) = σ(a·trueTaste + b·g(trueCoverage) + q·quality − d·durationPenalty)`;
    - `P(fast skip)` is the complement, shaped by coverage (incomprehensible clips get skipped
      whatever the taste);
    - like, save and share as fractions of completions;
    - not-interested on strongly negative taste;
    - word taps ∝ unknown tokens in the comfort window;
    - learning-card answer correctness from true mastery and true vocabulary (the existing
      guess floor);
    - skipping learning cards with a per-archetype "patience";
    - **follow behaviour:** taps Follow on a "More like this?" ask with probability ∝ true
      taste;
    - **answering phased asks** truthfully with a per-archetype response rate.
- `ios/OkiriTests/FeedSim/SimCandidateSource.swift`: a `FeedSources` stub that serves
  the catalogue. It implements the v2 source quotas in Swift (a test double of FE-7, kept in step
  by the FE-0 fixtures), and has a "v1 compatibility" mode for the baseline.
- `ios/OkiriTests/FeedSim/FeedSimulationRun.swift`:
  - runs K sessions × C cards per archetype with seeded generators;
  - advances days through the existing `HeadlessDriver.advance(days:)`, so FSRS and the mastery
    rule apply;
  - prints a report table, as `SimulatedRun` does.
- `ios/OkiriTests/FeedSimulationTests.swift`:
  - **gates**: a fast suite of about 20 s, run on every harness run;
  - a long suite (`run.sh --filter FeedSimulationLong`, 60 sim days) before every merge of
    FE-6 to FE-15.

**Archetypes:**
1. a true beginner who loves sport;
2. A2, music + food;
3. B1, a news junkie;
4. B2, eclectic, with a hidden interest;
5. a picky single-interest learner;
6. an impatient skipper;
7. a forgetful learner who does feed only (no lessons);
8. a learner who does lessons and feed;
9. a heavy follower (5 follows by day 2);
10. a never-answers-asks learner.

Each archetype also runs under the synthetic second language `xx` (a different band size and
tokeniser id, no concept map), to check graceful degradation.

**Metrics** (per session and per archetype):

| Metric | Definition |
|---|---|
| Media share | Content cards ÷ all cards (Today excluded) |
| Learning share vs target | Learning cards ÷ all cards, minus the level target |
| Comprehensibility | Share of video impressions with **true** coverage in the comfort window; share below the floor |
| Comprehensible minutes | Watched minutes on clips with true f ≥ 0.8 |
| Taste recall | Share of content in the true top-3 level-2 nodes, by card index (time to personalise) |
| Exploration hit | Sessions until the hidden interest reaches ≥ 10% of content |
| Diversity | Distinct level-2 nodes per 20 content cards; creator Gini over 100; longest same-domain run |
| Mastery progress | Evidence events by kind per session; concepts newly certified per 14 sim days (feed-only vs lessons and feed); certNeed slots filled ÷ opened |
| Vocabulary progress | Core lemmas proven per sim week; error of the estimate vs true size |
| Negative experience | Too-hard rate; fast-skip rate; not-interested rate |
| Cost | Mean recompose time; candidate requests per session; news summaries generated per session |
| Follows | Share of content from follows vs `feedFollowShare`; followed-item completion |
| Tailoring | `profileCompleteness` by sim day; asks shown per day; asks shown in the first 6 cards (must be 0) |

**Beta gates** (FE-1 holds them; values in `FeedSimulationTests`, not `Tuning`, because they are
test thresholds):
- media share ≥ 0.70 in **every** simulated session of every archetype;
- learning share within ±0.05 of the level target;
- A1–B1 archetypes: ≥ 75% of video impressions in the comfort window, ≤ 5% below the floor;
- taste recall ≥ 0.5 by content card 15 of session 1, and ≥ 0.6 from session 3;
- exploration hit within 3 sessions for ≥ 70% of eclectic learners;
- ≥ 6 distinct level-2 nodes per 20 content cards, never a creator twice within 4, creator Gini
  ≤ 0.5;
- a feed-only learner produces certification-valid evidence for every evidence kind of a
  near-mastery concept within 3 sim days, once proving content exists for that concept;
- core lemmas proven per week ≥ 0.6 × `vocabNewWordsPerDay` × 7 for A1/A2 archetypes;
- **v1 beats the baseline** on taste recall and comfort-window share without losing media share;
- the follow share is delivered within ±0.05 whenever unseen follow items exist;
- zero asks at first open, ≤ 1 per session, and `profileCompleteness` ≥ 0.75 by day 7 for ≥ 70%
  of answering archetypes;
- the `xx` language run passes every gate that does not need French-only data, and degrades
  (no crash, no empty feed) for those that do;
- recompose ≤ 5 ms for 200 candidates.

**Acceptance.**
- The baseline report for today's engine is committed in the PR description, including the news
  share for B1/B2 archetypes, which confirms or refutes §1.1.
- The gates are encoded. Gates that later packages make reachable are marked
  `expectedToFailUntil: FE-n`, and the test fails if one *passes* early without its marker being
  removed.

---

### FE-2. Device telemetry (M, 4 days)

**Files:**
- **New `Services/Telemetry.swift`**, pure and Linux-tested:
  - an install id (generated once, kept across launches) and a session id (new after
    `telemetrySessionIdleMinutes` of idle);
  - an event struct;
  - a persisted queue (`UserDefaults`, capped at `telemetryQueueCap`);
  - a flush policy: every `telemetryFlushEvery` events, every `telemetryFlushSeconds`, on
    background and at session end;
  - idempotent `eventId` values;
  - dropping events older than 30 days (the server rejects them).
- **New `Services/TelemetryTransport.swift`**: `SupabaseManager.client.functions.invoke("events")`.
  It has no logic; an injectable closure keeps tests offline.
- `Services/FeedModel.swift` instrumentation:
  - an **impression** (the card ≥ 50% visible for ≥ `feedImpressionMinMs` = 300 ms, reported by
    the view as a visibility event; the decision is made in the model);
  - **exit** (dwell, watched, window, completion, max progress, loops, speed, subtitle mode);
  - like, save, **share** (from the `ShareLink` completion in `FeedSheets`; the view reports and
    the model records), open full, not interested (with a reason), difficulty chip, word tap,
    subtitle toggle, Say it;
  - learning-card view, answer and skip;
  - follow and unfollow; profiling ask shown, answered and skipped;
  - `feed_request` (request id, counts per source, ranker version, arms).

  Every event carries `targetLanguage`.
- `State/AppStore.swift`: a new `MARK: Telemetry` block holding the queue persistence.

**Tuning** (`MARK: Telemetry`): `telemetryQueueCap` (2,000), `telemetryFlushEvery` (20),
`telemetryFlushSeconds` (30), `telemetrySessionIdleMinutes` (30), `feedImpressionMinMs` (300),
`feedImpressionMinVisibleShare` (0.5).

**Tests:**
- queue persistence and caps;
- flush triggers;
- an id is never sent twice after a failed flush (retry with the same ids);
- the session boundary at idle;
- impression debouncing;
- the exit event computes completion from the window;
- **no event property contains search text** (a property-name allowlist test);
- the event names are a subset of the FE-0 fixture catalogue.

**Acceptance.** A stubbed transport receives correctly shaped batches for a scripted session in
`FeedModel` tests.

---

### FE-3. Events v2, item stats and dashboard (backend, M, 4 days)

**Files:**
- `_shared/config.ts` `events.catalog`: add
  - `feed_request`, `feed_card_exit`, `feed_card_action` (like, unlike, save, unsave, share,
    open full, not interested);
  - `feed_difficulty`, `subtitle_toggle`, `say_it_attempt`, `learning_card_skip`, `pack_answer`;
  - `vocab_estimate` (if decision 6 allows), `feed_reset`, `news_open`;
  - `follow`, `unfollow`, `profile_ask_shown`, `profile_ask_answered`, `profile_ask_skipped`.

  `feed_card_view` is **kept as the impression event**, so the existing
  `measurement_cards_per_session` view keeps working. Its properties are extended.
- `_shared/events_validation.ts`: per-event property allowlists and types. **Reject** any
  property named `query`, `q` or `text` on `search_submit`.
- **`backend/migrations/0007_feed_measurement.sql`:**
  - `user_seen (user_id, item_id, first_seen, last_seen, times, completed)` with own-row RLS,
    filled by the `events` function from `feed_card_view` and `feed_card_exit` for signed-in
    users;
  - `item_stats (item_id, level_band, impressions, completions, fast_skips, likes, saves, shares,
    not_interested, word_taps, completion_sum, updated_at)`;
  - `channel_stats` (the same, per channel and band);
  - the `rollup_item_stats()` SQL function on a pg_cron hourly job (added to 0005's pattern,
    applied last);
  - the dashboard views listed in §4.2;
  - a retention job for raw events (`purge_events`, owner decision 12).
- **New `_shared/smoothing.ts`**, pure: empirical-Bayes rates
  `(s + k·prior)/(n + k)`, with the prior from the channel, else the kind-and-band default.

**Config** (`CONFIG.stats`): `smoothingK` (20), `trendingWindowHours` (48), `completionThreshold`
(0.8), `rawEventRetentionDays` (180, pending the owner).

**Tests (node shim):**
- smoothing math, including no data → the prior and lots of data → the observed rate;
- validation of every new event and property;
- refusal of search text;
- the rollup SQL against a local Postgres, as was done for 0002–0005 (documented in the PR).

**Acceptance.** The fixtures from FE-0 validate. The 4 existing views return the same numbers on
a fixture dataset. The new views return the expected aggregates.

---

### FE-4. Topic hierarchy (backend + device, L, 7 days, plus owner review)

**As landed:** Appendix B (the migration is `0009_topics.sql`; the proposed tree awaits owner
review).

**Backend files:**
- **`backend/migrations/0008_topics.sql`:**
  - `topics (id, parent_id, depth, slug, label_en, wikipedia_urls, description_en, sensitive)`;
  - `item_topics (item_id, topic_id, weight, source)`;
  - `channels.topic_ids smallint[]`;
  - a backfill of level-1 nodes from the current `videos.topic`.
- **`backend/seed/topics_v1.sql`:**
  - about 25 level-1 and 150–250 level-2 nodes, **English labels only** (no French authored);
  - the 18 existing `FeedTopic` raw values kept as level-1 slugs;
  - new level-1 nodes food, beauty & fashion, animals & nature, history and learning the language (one language-neutral node)
    (owner decision 10).
- `_shared/topics.ts`, pure:
  - the Wikipedia URL → node map;
  - channel defaults;
  - constrained-classifier output validation: only existing ids, at most 3, weights normalised;
  - merging sources with the trust order channel > YouTube topics > LLM > `categoryId`.
- `enrich/index.ts`:
  - a tagging step for shortlisted items. It sends title, description, tags and the first ~150
    transcript words to the classifier through OpenRouter (a new secret,
    `OPENROUTER_API_KEY`, server-side);
  - capped by `CONFIG.topics.classifierDailyCap`;
  - the result written to `item_topics`.

**Device files:**
- **New `Models/FeedTopicTree.swift`:** the node table and parent lookups. It is bundled as
  `Resources/FeedTopicTree.json` (English labels and ids only) and refreshed from the server.
  Unknown ids are ignored safely.
- `FeedTopic` stays as the level-1 enum (UI bars, saved items).

**Tuning** (`MARK: Feed engine v1 — topics`): `feedTasteParentShare` (0.5),
`feedTasteGrandShare` (0.25), `feedTopicsMaxPerItem` (3).

**Tests:**
- tree integrity: no cycles, every level-2 node has a level-1 parent, every level-1 slug maps to
  a `FeedTopic`;
- the Wikipedia mapping;
- classifier output validation, including refusing invented ids;
- source merge order;
- the device decodes the tree fixture and falls back to level 1 for an unknown node.

**Acceptance.**
- 100% of ready pool items have at least a level-1 node.
- On a sample of 200 items the owner checks, ≥ 85% of level-2 tags are judged right (a manual
  audit, recorded in the PR).

---

### FE-5. Server lexicon and per-item lexical profile (backend, L, 8 days)

**Goal.** The vocabulary plan's frequency pipeline, **kept on the server** (the evening
decision), and **per language**: every lexicon table has a `language` column, and
tokenisation goes through a per-language plug-in (`_shared/lang/<code>.ts`; French first, with
elision rules). Other languages add a plug-in and a frequency source of their own, with their
own licence check.

**Files:**
- `ios/tools/build_frequency_resource.py` (new, per vocabulary plan §3.8):
  - writes `backend/seed/lexicon/` load files (`lemmas.tsv`, `forms.tsv`, provenance and
    licence), **not** an app resource;
  - applies the Lexique repair (§2.6 there) and the reviewed flag lists;
  - runs the sanity checks.
- **`backend/migrations/0009_lexicon.sql`:**
  - `lemmas (id, lemma, rank, teaching_rank, band, book_rank, pos, flags, syllables)`;
  - `lemma_forms (language, form, lemma_id, share)`;
  - service-role only, with no client grants;
  - `word_frequency` folded in (it replaces the plan's 0007);
  - `videos` gains `lemma_ids int[]`, `lemma_counts smallint[]`, `lemma_bands smallint[]`,
    `form_map jsonb`, `freq_profile real[]`, `syllables_per_second real` and
    `lexicon_version smallint`;
  - a GIN index on `lemma_ids`.
- **New `_shared/lemmatise.ts`**, pure:
  - French tokenisation with elision (`l'`, `d'`, `qu'`, `j'`), hyphen compounds and numbers;
  - form → lemma using the most frequent `share` with determiner and pronoun preference (plan
    §2.1);
  - name detection;
  - the window profile: ids, counts, bands, form map and band shares.
- `_shared/difficulty.ts`:
  - rarity reads lemma bands (`rareRankThreshold` now means lemmas);
  - syllable rate is added once syllables exist.
- `enrich/index.ts`: computes the lexical profile **for the played window** (clips) or the whole
  item, in the same pass as the window.
- **New `lexicon` Edge Function:** `POST {forms[]}` → `[{form, lemmaId, band}]`, used only for:
  - stamping captured words (tap-to-learn outside a clip, translator, search);
  - stamping foundation items at build time.

  It stores nothing and logs no forms.
- `ios/tools/stamp_foundation_lemmas.py` (new) writes `Resources/FoundationLemmaBands.json`
  (`gapId → {lemmaId, band}`) for Okiri's own items. This ships bands only (owner decision 1).

**Config** (`CONFIG.lexicon`): `bandEdges` [500, 1,000, 2,000, 3,000, 5,000, 8,000, 12,000],
`formMapMaxEntries` (200), `lexiconVersion` (1).

**Tests:**
- lemmatiser cases from the vocabulary plan's §3.8 list (elided and hyphenated forms, names);
- band assignment at the edges;
- the window profile on the synthetic transcripts already used for `ClipFinder`;
- the build tool's sanity checks (la, le, de and ma in the top 200; coverage at 1,000 between
  0.85 and 0.92);
- **no client role can read `lemmas`** (an RLS test on a local Postgres).

**Acceptance.**
- Every newly enriched item with native captions has a lexical profile.
- A re-enrich job backfills ready items (`transcript_status = 'pending'` for items with no
  profile, within the Supadata cap).
- Payload size per item ≤ 2 KB gzip on the sample.

---

### FE-6. Vocabulary model and comprehensibility (device, L, 7 days)

**Files:**
- **New `Services/VocabularyModel.swift`**, pure:
  - tracked lemmas keyed by **lemma id**, each with a Beta record and the last graded day;
  - the evidence sources from vocabulary plan §3.2: graded answers on gaps with a lemma id
    (lessons, reviews, packs, concept quick checks), a tap = one "unknown" observation, and
    "I knew it" at the swipe weight;
  - a band-sampled size estimate with an 80% interval;
  - `assumedKnownBand`;
  - `isProven(lemma)` (graded evidence only, at least 2 distinct days, recognition and recall,
    mirroring the mastery rule for words);
  - `learningLemmaIds(limit:)`.
- **New `Services/Comprehensibility.swift`**, pure:
  - `coverage(lex:known:)` and `f(c, support:, tolerance:)`;
  - `coverageClass`;
  - `u_new`, `u_learning` and `u_core`;
  - `Learning(u,i)`;
  - the pre-teach pick (beginners).
- `Models/Models.swift` `GapItem`: optional `lemmaId: Int?` and `frequencyBand: Int?`, tolerant on
  decode, stamped:
  - at capture, from the clip's `lex.forms` or the `lexicon` function;
  - at seed, from `FoundationLemmaBands.json`.
- `State/AppStore.swift`: a new `MARK: Vocabulary model` block for persistence (local, and in the
  cloud snapshot as the progress sync does, since it is learner progress). `CloudSync` and
  `SnapshotReconciler` must also be checked.
- `Services/FeedModel.swift`:
  - tap-to-learn resolves the lemma locally from `lex.forms`;
  - the tap records "unknown" evidence and a difficulty signal.

**Tuning** (`MARK: Vocabulary model`, from vocabulary plan §3.9, adjusted to bands):
`vocabKnownRetrievability` (0.7), `vocabAssumedKnownBandP` (0.8), `vocabEstimateMinChecks` (20),
`vocabEstimateMaxIntervalShare` (0.15), `vocabTargetLemmas` per level (1k, 2k, 3k, 5k, 8k, 12k),
`feedCoverageWindows` (the support table, §2.4), `feedNoLexFitDiscount` (0.8),
`feedStretchMinFit` (0.3), `feedCoreWordWeight` (0.3), `preTeachWordsPerClip` (3),
`preTeachMaxLevel` (A1).

**Tests:**
- the estimate converges on a simulated learner within the interval in 90% of seeds;
- **the vocabulary gate never opens on ungraded evidence** (taps, watching, assumed known);
- coverage math on fixtures;
- the f window shape at the edges and with tolerance shifts;
- `u_core` counts only unproven lemmas of the current core band;
- lemma stamping is tolerant of a missing map.

**Acceptance.** In FE-1, the comprehensibility gates for A1–B1 archetypes pass against
`SimCandidateSource` with lexical profiles.

---

### FE-7. Candidate generation v2 (backend, L, 8 days)

**Files:**
- **`backend/migrations/0010_feed_candidates_v2.sql`:**
  - `feed_candidates_v2(params jsonb)`: one CTE per source (§2.2), each with an over-fetch
    factor, then `union all` and `distinct on (id)`, keeping the best `source_score`;
  - the eligibility conditions as a shared SQL function;
  - `user_feed_profile` (§2.12, own-row RLS) with its `upsert` RPC;
  - `videos.starter_band`, `videos.learner_friendly` and `videos.variety`;
  - indexes on `item_topics (topic_id, weight desc)` and on `item_stats (level_band, …)` for
    trending.
- **`_shared/feed_select.ts`, rewritten:**
  - `parseFeedRequestV2`;
  - `allocateQuotas(request, cfg)`: a pure function with fill-forward of unfilled quota to
    interest;
  - `sampleTopics(affinities, seed)`;
  - `banditExploreDomains(samples, evidence)`;
  - `assemble(rowsBySource, quotas)`: dedupe, propensity, and a per-channel cap within the
    response;
  - `toFeedItemV2`, which emits `topics`, `lex`, `priors` and `origin`.

  It **removes the duplicated scoring** (D2). v1 parsing stays behind `v` absent until FE-20.
- `feed/index.ts`: v2 path; when `user_seen` exists for a signed-in user, it is used instead of
  long `exclude` lists.

**Config** (`CONFIG.feed.sources`): `interest` 0.35, `adjacent` 0.10, `trending` 0.10, `fresh`
0.10, `explore` 0.10, `search` 0.05, `vocab` 0.05, plus the news share passed through;
`overFetchFactor` 3, `maxPerChannelInResponse` 3, `seenWindowDays` 30, `trialImpressions` 50.

**Tests (node shim):**
- quota allocation sums to the limit, and fill-forward works when a source is empty;
- the search source is zero without `searchTopics`;
- exploration picks only low-evidence domains;
- propensities sum to 1 over the slots;
- the request parser clamps every field and rejects text fields it does not know;
- `toFeedItemV2` matches the FE-0 fixture;
- eligibility SQL on a local Postgres: blocked creators and topics excluded, seen excluded,
  band window respected, null bands allowed.

**Acceptance.**
- On a pool of 5,000 synthetic rows (a seed script), p95 latency ≤ 300 ms.
- Every returned item carries `origin`.

---

### FE-8. iOS pool client and FeedItem v2 (device, M, 3 days)

**Files:**
- **New `Services/PoolFeedService.swift`:**
  - builds the v2 request from `FeedTaste`, `LearnerProfile`, `VocabularyModel` and arms;
  - decodes the response.

  Decoding lives in a pure `PoolFeedDecoding` enum so the harness tests it.
- `Models/FeedItem.swift` gains:
  - `topics: [FeedTopicWeight]`;
  - `lex: FeedLexProfile?`;
  - `priors: FeedItemPriors?`;
  - `origin: FeedOrigin?`;
  - `levelIsEstimate`, `starterBand`, `sensitive`, `channelId`.

  All are optional, so direct-YouTube and curated items still work.
- `Services/FeedCache.swift`: caches the new fields, all optional on decode.
- `Services/FeedSourceService.swift`: `FeedSources.live` tries the pool first. The
  direct-YouTube path runs only when the pool fails **and** `feedDirectYouTubeFallback` is true.
  Curated items come last.
- `Services/FeedModel.swift`:
  - when a pool item has a window, `prepareClip` skips `ClipFinder` but still fetches subtitles
    (D4);
  - refetch below `feedCandidateRefetchBelow`.

**Tuning** (`MARK: Feed backend`): `feedPoolEnabled` (true), `feedDirectYouTubeFallback` (true
until FE-20), `feedPoolRequestTimeoutSeconds` (4), `feedPoolCandidateLimit` (150),
`feedCandidateRefetchBelow` (30).

**Tests:**
- decoding the FE-0 fixture, including unknown kinds, topics and extra fields ignored;
- fallback order with stub sources;
- the cache round trip with the new fields;
- `prepareClip` keeps the server window.

**Acceptance.** With `SimCandidateSource` speaking the fixture format, FE-1 runs through the real
decoder.

---

### FE-9. Taste v2 (device, M, 4 days)

**Files:**
- `Models/FeedTaste.swift`:
  - `nodeAffinity: [Int: AffinityEntry]` (value plus last update, for lazy decay), with the
    parent write rule and back-off read;
  - `creatorAffinity`;
  - `formatAffinity`;
  - `domainBandit: [FeedTopic: BetaState]`;
  - `difficultyTolerance`;
  - migration from the old `topicAffinity` (each `FeedTopic` value moves to its level-1 node);
  - `learnedTopics` derived from level 1, so the UI bars are unchanged.
- **New `Models/FeedSession.swift`:** session affinity, recent-signal history, bored and
  struggle detectors, learning-dose state, and the idle reset. It is not persisted beyond
  `feedSessionIdleResetMinutes`.
- `FeedSignal` gains:
  - `shared`;
  - `rewatched(loops)`;
  - `tooHard` and `tooEasy`;
  - `translateToggled(on)`;
  - `wordTapped(lemmaId, knownBefore)`;
  - `learningCardSkipped(kind)` and `learningCardAnswered(kind, correct)`.

  `lookedUpWord` becomes `wordTapped` (difficulty, not taste), and the skip disentangling of §2.6
  is applied.
- `user_feed_profile` sync: push on background (debounced), pull at sign-in, merge by the newest
  entry per node.

**Tuning** (`MARK: Feed engine v1 — taste`): `feedTasteHalfLifeDays` (30),
`feedSessionHalfLifeCards` (10), `feedSessionIdleResetMinutes` (30), `feedSessionAffinityWeight`
(0.6), `feedProfileAffinityWeight` (0.4), `feedCreatorDeltaWatched` (0.15),
`feedCreatorDeltaSkip` (−0.05), `feedFormatDelta` (0.05), `feedSkipBelowWindowTasteFactor`
(0.3), `feedToleranceStep` (0.01), `feedToleranceRange` (−0.05…0.05), `feedBanditPriorStrength`
(5), `feedBoredSkipRun` (3), `feedStruggleEasyCards` (4), `feedTasteShareDelta` (0.5),
`feedTasteRewatchDelta` (0.3).

**Tests:**
- parent propagation writes the parent and never the siblings;
- the back-off read;
- decay halves at the half-life;
- the session reset after idle;
- bandit updates follow the design §7.1 table;
- a skip on a below-window clip is down-weighted;
- a word tap does not raise taste;
- the old save migrates;
- decoding an unknown node is tolerated;
- "Reset what it learned" clears everything but the settings.

**Acceptance.** FE-1 taste-recall gate: time to personalise improves over the baseline.

---

### FE-10. Value-model scorer (device, M, 4 days)

**Files:**
- **New `Services/FeedScorer.swift`**, pure:
  - `predict(item, ctx) → FeedPredictions` (P̂c, P̂l, P̂s, P̂sh, P̂k, P̂n);
  - `value(item, ctx) → FeedValue` (total plus each named term, for logging and "why");
  - `reason(for:)`.
- `Services/FeedRanker.swift`: `baseScore` delegates to `FeedScorer`. The per-candidate
  exploration coin flip is removed (slots move to FE-11). The `watchingUnlocked` residue is
  removed (`FeedGate` stays only if a view still reads it).
- `FeedReason` gains `adjacent(topic)`, `easyWin`, `wordsYoureLearning`, `coreWords(count)`,
  `trendingAtLevel(level)`, `newsPreference(bucket)` and `exploring` (slots only).
- **New `Services/RankerConfig.swift`:** a decoded override of the coefficients from the server
  `ranker_config` (FE-19), validated and clamped, defaulting to `Tuning`.

**Tuning** (`MARK: Feed engine v1 — value model`): every weight in the §2.4 table, plus
`feedPriorComplete`, `feedPriorLike`, `feedPriorSave`, `feedPriorShare`, `feedPriorSkip` and
`feedPriorNotInterested` per kind; `feedNewsFreshHalfLifeHours` (24) and
`feedVideoFreshHorizonDays` (14).

**Tests (property tests over seeded random items):**
- V is monotonic in Taste, in prior completion and in share prior;
- V peaks inside the comfort plateau and falls outside it;
- not-interested proximity lowers V more than one skip raises it;
- learning value is 0 when f = 0;
- the reason picks the largest term;
- the remote config clamps out-of-range values;
- `w_L` = 0 reduces V to engagement only.

**Acceptance.** FE-1: comfort-window share ≥ the baseline + 20 points for A1–B1 archetypes, with
media share unchanged.

---

### FE-11. Composer v2 and per-swipe re-rank (device, L, 7 days)

**Files:**
- **New `Services/FeedComposer.swift`**, pure. It implements every rule in §2.5, with
  `next(state, pool, learningPlanner) → FeedItem?` and `recompose(locked:, …)`.
- `FeedRanker.compose(…)` becomes a thin wrapper over `FeedComposer`. **Its existing parameters
  keep working**, so the concurrent branch's calls still compile; new parameters are added with
  defaults.
- `FeedCadence` gains:
  - recent level-2 nodes and domains (for the window rules);
  - the exploration slot count;
  - the learning-share accumulator;
  - the news count;
  - level-mix counters;
  - the sensitive count.
- `Services/FeedModel.swift`:
  - a rolling queue: `items` is shown and locked plus the projected tail;
  - `cardDidDisappear` → signals → `FeedSession` update → `recompose(after: currentIndex +
    feedLockedAhead)`;
  - pages disappear as a concept (load more = refetch candidates when the pool runs low);
  - `prepareAhead` reads the tail;
  - `FeedCache` saves the projected tail.

**Tuning** (`MARK: Feed engine v1 — composition`): `feedLockedAhead` (2), `feedTopicRunMax` (2),
`feedDomainWindowShareMax` (0.4), `feedDomainWindowCards` (12), `feedNewsShareMax` (0.25),
`feedLevelMixComfort` / `Easy` / `Stretch` (0.7 / 0.2 / 0.1), `feedLevelMixStretchMode` (0.5 /
0.1 / 0.4), `feedExplorationPerPage` (2), `feedExplorationNoEarlyCards` (2),
`feedSensitivePerWindow` (1), `feedLearningShareA1` … `C2` (§2.5), `feedLearningDoseDown` (0.7),
`feedLearningDoseUp` (1.15), `feedLearningSkipsToBackOff` (2), `feedLearningShareFloor` (0.08),
`feedRecomposeBudgetMs` (8).

**Tests:**
- each rule holds over 1,000 seeded random pools, or is relaxed only in the documented order;
- the media share is never below 1 − the hard cap;
- the learning share converges to the level target within ±0.05 over 60 cards;
- the dose falls after 2 skipped learning cards and recovers;
- locked cards never change on recompose;
- a "not interested" removes matching cards from the tail at once;
- the news share is capped (the regression test for §1.1);
- recompose of 200 candidates ≤ 5 ms in a release-mode harness test (`measure`, with a
  generous CI margin).

**Acceptance.** Every FE-1 gate except the mastery and vocabulary gates passes. Those need FE-12
and FE-13.

---

### FE-12. Learning slot planner and concept targets (device, L, 7 days; starts after the proving-cards branch merges)

**Files:**
- **New `Services/ConceptTargets.swift`**, pure over plain values:
  - the class per concept;
  - the missing evidence kinds and last evidence day, **read from the mastery rule the concurrent
    branch implements** (adapter only);
  - teachability (`AppStore.isTeachable`).
- **New `Services/LearningSlotPlanner.swift`**, pure:
  - `LearningCardCandidate { id, kind, conceptId?, lemmaIds, evidenceKinds, level, topicIds,
    packId?, sceneId? }`;
  - `value(candidate, targets, vocab, session, profile)` as in §2.7;
  - `pick(…)`.
- **Adapters:**
  - `FeedPractice` builders → candidates: micro lessons, the concurrent branch's proving cards,
    speak prompts, the review stack and progress;
  - scenes, once built, adapt the same way.
- `FeedComposer` asks the planner when a learning slot opens. The old per-kind cadences
  (`feedQuickCheckEvery`, `feedSpeakPromptEvery`, `feedMicroLessonEvery`) are retired, after
  being kept one release as fallbacks if the planner returns nothing.

**Tuning** (`MARK: Feed engine v1 — learning planner`): `feedNearMasteryThreshold` (0.7),
`feedWeakThreshold` (0.4), `feedLVCertNeed` (1.0), `feedLVLapsed` (0.8), `feedLVWeak` (0.6),
`feedLVLearning` (0.5), `feedLVTeach` (0.4), `feedCoreNeedA1` … `C2` (1.0 / 0.8 / 0.6 / 0.4 /
0.3 / 0.3), `feedLVReviews` (0.5), `feedLVReviewsFull` (10), `feedLVTaste` (0.3), `feedLVGoal`
(0.3), `feedLVContext` (0.2), `feedLVRepeatConcept` (−0.5), `feedLVRepeatKind` (−0.3),
`feedLVProductionFatigue` (−0.3).

**Tests:**
- a near-mastery grammar concept missing production gets Say it or a scene, not another micro
  lesson;
- recall is offered only on a later day than recognition;
- a concept with no material is never chosen (the workplan's evidence-integrity rule);
- beginners get a word pack as the first learning card;
- the same concept is never shown twice in a session unless nothing else exists;
- the planner never writes evidence;
- the integration test through `FeedModel` uses the existing `recordAnswer` path.

**Acceptance.** In FE-1:
- the mastery gate passes for concepts that have proving content;
- a feed-only archetype reaches certification evidence on both paths in the long suite.

The report lists the concepts blocked by missing content (`curriculum-map.md` gap 3), not by the
engine.

---

### FE-13. Micro packs: engine and server order (device and backend, M, 5 days; content separately)

**Files:**
- **New `Models/MicroPack.swift`:** `MicroPack { id, kind: word|phrase|scenario, level,
  topicIds, conceptIds, items: [PackItem { lemmaId?, gapSeedId, … }] }`, with tolerant decode.
- **`Resources/MicroPacks.json`:** pipeline-authored content, **unordered**, keyed by pack id.
  It carries no ranks.
- **New `Services/MicroPackFlow.swift`**, pure: intro → items (recognition first, then a
  recall item) → sign-off. Answers go through `recordAnswer` with lemma and concept evidence,
  and seed the words into reviews (pass 3: "the word joins Learning automatically").
- Backend:
  - `packs` in the v2 response: the next `packPageSize` pack ids for the band, in core-track
    order (`teaching_rank` of the pack's lemmas, computed server-side from a
    `pack_lemmas (pack_id, lemma_id)` table loaded alongside `MicroPacks.json`);
  - scenario packs sorted by the request's top nodes.
- The validator (`ios/tools/validate_foundation_content.py` or a sibling) checks pack schema and
  pipeline provenance.

**Tuning** (`MARK: Feed engine v1 — packs`): `packMinItems` (3), `packMaxItems` (6),
`packPageSize` (6), `vocabNewWordsPerDay` (10, from the vocabulary plan).

**Tests:**
- flow phases;
- evidence recorded per item with the right format;
- a pack whose words are all proven is skipped;
- the server order is consumed as given, and the device never sorts by rank;
- the validator rejects a pack with no provenance.

**Acceptance.** The FE-1 vocabulary gate passes for A1/A2 archetypes, using synthetic packs in
the simulation.

**Content dependency.** At least 40 A1 and 40 A2 word packs, plus 10 scenario packs, must go
through the pipeline before beta. This is a content track; the owner approves the volume.

---

### FE-14. Tailored news from any outlet, rewritten at level (backend and device, L, 10 days)

**Backend:**
- *(Superseded by the owner's 8 December answer and FE-7: news comes from Perplexity search with no
  outlet catalogue or extraction gating; stories are `originals`, summaries are shared level versions.
  See Appendix D and `docs/backend-news-discover.md`.)*
- **`backend/migrations/0011_news_pool.sql`:**
  - `news_outlets`: the catalogue, with id, name, home URL, feed URLs, source language, scope
    (international, country, topical), countries, and `extraction_allowed` (owner decision 5);
  - `news_stories`: outlet, URL, source language, headline, excerpt, source text where
    allowed, topics, `country_codes`, published, `expires_at`;
  - `news_summaries`: story id, target language, level, summary text, lexical profile, checks
    passed, model, created, expiry;
  - RLS: clients read served summaries only, and never source text.
- **New `news_ingest` Edge Function** (pg_cron hourly): RSS/Atom fetch with conditional GET,
  parse, dedupe by URL, section → node and country mapping, the classifier for the remainder,
  and extraction only where allowed.
- **New `news_summarise` step**, called by `feed` for selected stories with no cached summary at
  the requested (language, level), within the daily cap. It writes `news_summaries`.
- **New `_shared/rss.ts`**: pure parsing.
- **New `_shared/news_tagging.ts`**: section maps, country rules, classifier output validation.
- **New `_shared/news_checks.ts`**, pure:
  - the not-a-translation overlap and length checks;
  - the lexical ceiling for the level, through the language plug-in;
  - stripping quotes and outlet self-references;
  - validation of the judge's verdict.
- **Prompt templates per target language** (`_shared/lang/<code>.ts`).
- `feed_candidates_v2` news CTEs: `intl`, `country` and `interests` (learner outlets first), split
  by the request mix.

**Device:**
- `Services/FeedSourceService.swift`: news comes from the pool as summary items. `NewsService`
  stays for Read and search until FE-20.
- **New `Models/NewsPreferences.swift`:** outlets, the mix, the country (default
  `Locale.current.region`) and on/off. The settings sheet and outlet picker are view work,
  logic-free.
- The news card shows the summary, the **"Okiri summary · source: <outlet>"** label (built from
  structured fields), "Open original", tap-to-learn and read-aloud.

**Tuning and config.**
- **Device:** `feedNewsMixDefault` (0.4 / 0.3 / 0.3), `feedNewsMixDrift` (0.15),
  `feedReadingCoverageWindows` (the reading variant of the §2.4 table: plateau [0.95, 0.99] at
  B1+).
- **Server:** `CONFIG.news.maxAgeDays` (7), `pollMinutes` (60), `classifierDailyCap`,
  `summaryDailyCap`, `newsMaxSourceOverlap` (0.15 trigram share), `newsSummaryMaxShareOfSource`
  (0.35), `newsLexicalCeilingShare` (0.05), `summarySentences` per level (A1 3 … C1 6).

**Tests:**
- RSS and Atom parsing fixtures, including bad dates, missing images and HTML in summaries;
- country tagging rules;
- mix allocation with learner outlets first;
- expiry;
- **news checks:**
  - a near-verbatim translation is rejected;
  - a summary over the ceiling is rejected;
  - quotes are stripped;
  - a judge "unsupported" verdict drops the summary;
- **the label is never inside generated text** (a property test);
- the cache is shared across learners at the same (language, level);
- no user identifier reaches the prompt builder;
- the device decodes summary items;
- the news share respects `feedNewsShareMax`.

**Acceptance.**
- In FE-1 with a stubbed generator, a B1 archetype with mix 0.2 / 0.6 / 0.2 sees about 60% of
  its news from its country bucket (±10 points).
- On a live sample of 100 summaries (English source outlets → French, A1 and B2), the owner
  judges ≥ 95% faithful and none a translation.
- Summary cost per active learner-day is within the owner's budget.
- The live NewsAPI calls leave the feed path.

---

### FE-15. Cold start and the first session (device and backend, M, 5 days; plus owner curation)

**Files:**
- **New `Services/FirstSession.swift`**, pure:
  - the first-session script (§2.8), with **no questions**;
  - the behavioural band-up rule (`firstSessionBandUpSignals`);
  - starter interleaving (per language and band);
  - "first session complete";
  - bandit priors from the population.
- `FeedModel`: on a first launch, `starter: true` for the first request, a 1 s race, and
  Okiri-authored cards first if the race is lost.
- **New `Services/PreTeach.swift`**, pure: builds the pre-teach card for beginners from
  `lex.forms`, the gloss service and the clip's own line as the example.
- Backend: the `starter_band` tag management view for the owner (`starter_review_queue`).
  Starter items must pass the refresh like any other item.
- Telemetry: `first_session_start` and `first_session_complete` (with the definition).

**Tuning** (`MARK: Feed engine v1 — first session`): `firstSessionOpeners` (3),
`firstSessionPackAfterCard` (3), `firstSessionCompleteContent` (8),
`firstSessionCompleteLearning` (1), `firstSessionCardBudgetMs` (1,000), `starterItemsPerDomain`
(3), `firstSessionBandUpSignals` (3).

**Tests:**
- deterministic first-session order for a seed;
- **no ask or question card appears in the first session's first 6 content cards**;
- the behavioural band-up moves at most one band per session;
- a lost race shows Okiri cards and then the starter set;
- completion fires exactly once;
- no YouTube metadata is in any bundled resource (a resource lint).

**Acceptance.** FE-1: taste recall ≥ 0.5 by card 15 of session 1 for the single-interest
archetypes. The first-session completion definition is in the dashboard.

---

### FE-16. Search as a taste signal (device, S, 2 days; needs the smart-search UI)

**Files:**
- **New `Services/SearchTaste.swift`**, pure: result topics → deltas and `searchTopics` with
  expiry.
- **New `Models/SearchHistory.swift`:** on the device, capped, clearable.
- Telemetry `search_submit {intent, resultCount, topicIds}`.

**Tuning:** `feedSearchTasteDelta` (0.25), `feedSearchSessionDelta` (0.5), `feedSearchTopicDays`
(7), `searchHistoryCap` (100).

**Tests:**
- opened results outweigh merely shown ones;
- expiry;
- clearing history clears `searchTopics`;
- no query text in events (shared with FE-2's allowlist test).

**Acceptance.** FE-1 scripted case: a learner who searches "basketball" sees the interest share
for that node rise within the next 5 content cards.

---

### FE-17. Profile priors and the Kiri memory interface (device, M, 3 days)

**Files:**
- **New `Models/LearnerProfile.swift`:** goals, declared interests, news preferences (from
  FE-14), country and `KiriFact` entries with expiry.
- **New `Services/ProfilePriors.swift`**, pure: profile → `P(t)` priors and `goalMatch` for
  packs and scenes.
- A persistence block in `AppStore` (`MARK: Learner profile`), mirrored in `user_feed_profile`
  (no free text, ids only).

**Tuning:** `profileGoalWeight` (0.3), `profileDeclaredInterestWeight` (0.5),
`kiriFactDefaultDays` (30).

**Tests:**
- an expired fact contributes nothing;
- goals map to scenario packs;
- the priors never exceed the affinity clamp;
- decoding is tolerant.

**Acceptance.** A synthetic Kiri fact "travel, 14 days" raises travel scenario packs and travel
content in FE-1 for 14 sim days, then stops.

---

### FE-18. Vocabulary in level-up (device, S, 2 days; after the concurrent `LevelProgress` change merges)

**Files:**
- `Services/LevelProgress.swift`: adds the vocabulary requirement. A band also needs
  `vocabLevelGateShare` of its cumulative target **proven or estimated known from graded
  evidence**. It is behind `levelUpVocabularyEnabled`, which switches on only when
  `VocabularyModel.isEstimateReliable` holds (evening decision).
- Profile and ring copy for "not yet measured" is UI work.

**Tuning:** `vocabLevelGateShare` (0.8), `levelUpVocabularyEnabled` (false until calibrated).

**Tests:**
- the gate never opens on ungraded evidence;
- an unreliable estimate never blocks (decision: show "not yet measured");
- a feed-only path can satisfy it.

**Acceptance.** The FE-1 long suite: a feed-only A1 archetype levels up in simulation once the
A1 proving content and packs exist.

---

### FE-19. Experiments, remote config and holdout (backend and device, M, 3 days)

**Files:**
- **`backend/migrations/0012_ranker_config.sql`:**
  - `ranker_config (version, config jsonb, active)`;
  - `experiments (id, arms jsonb, start, end)`.
- The `feed` response carries `rankerConfigVersion` and arms.
- Device:
  - `RankerConfig` fetch and cache (FE-10);
  - arm assignment by `hash(install_id, experiment) mod 100`, mirrored server-side;
  - a **permanent 5% holdout** on "popular at your level": V uses priors only, with no taste and
    no learning value. Composition rules still apply.

**Tests:**
- deterministic arm assignment;
- config validation and clamping;
- the holdout path produces a valid feed with the same composition rules.

**Acceptance.** The dashboard's personalisation-lift view splits by arm.

---

### FE-20. Legacy removal and hardening (S, 2 days; after the beta soak)

- Remove the direct-YouTube feed path, `FeedSourceService` chart and search code, and the
  `EXPO_PUBLIC_YOUTUBE_API_KEY` client key.
- Remove NewsAPI from the feed (keep it in Read only if the owner keeps that key).
- Remove the v1 `feed` request parsing and the Swift `ClipFinder` on pool items.
- Retire the old per-kind insert cadences.
- **Acceptance:** the harness passes, and `grep` finds no YouTube key in the app.

---

### FE-21. Language plumbing (device and backend, M, 4 days; runs with FE-0)

**Goal.** Make "French is just the first configuration" true before the schema work lands, so
that no later package hard-codes it.

**Device:**
- **New `Models/TargetLanguageConfig.swift`** (§2.15), which absorbs `FeedLanguage`'s fields.
  `.french` is the first instance; a test-only `.synthetic("xx")` is the second.
- `NewsCategory.query` (French terms) moves into the French config, or is retired with
  NewsAPI (FE-14/FE-20).
- `AppStore`'s feed taste, seen list, cache, follows, `VocabularyModel` and profile are keyed
  by target language. Existing saves migrate to `fr`.
- A **language-literal lint** (`ios/tools/language_lint.py`) flags `"fr"`, `.french` and
  French-specific constants in `Services/Feed*`, `Models/Feed*` and the new engine files,
  outside the config files.

**Backend:**
- `_shared/config.ts`: `languages: { fr: {...} }` replaces the single `language` block.
- `_shared/lang/fr.ts` is the first plug-in (tokeniser, elision, summary prompt, D12
  varieties).
- **`backend/migrations/0013_languages.sql`:** a `languages` table, and `language` columns
  where they are still missing.

**Tuning:** none new; per-language values live in the config objects.

**Tests:**
- the `xx` config runs through `FeedModel` with stub sources;
- migration of a French-only save to keyed stores;
- the lint passes on the tree;
- the backend parses `language` and refuses a language with no config.

**Acceptance.**
- The FE-1 `xx` run works end to end on today's engine.
- The lint is wired into the verification steps (`workplan.md` §Verification, by the owner's
  approval).

---

### FE-22. Follows (backend and device, M, 5 days)

**Backend:**
- **`backend/migrations/0014_follows.sql`:**
  - `user_follows` (own-row RLS);
  - `channels.follower_count`;
  - `videos.visibility` (`all` | `followers`);
  - `channel_language_links` (creator → target-language channel, owner-curated).
- `ingest`: polls followed channels like approved ones (from a `followed_channels` view), and
  admits items as `visibility = 'followers'` until the channel is approved.
- `feed_candidates_v2`: the `follows` source (§2.2), round-robin across followed entities,
  newest first.

**Device:**
- **New `Models/FollowList.swift`**, pure: add, remove, kinds, per-language keys, sync merge
  (union by `created_at`, with removals recorded as tombstones).
- `FeedTaste` and `FeedScorer`: the follow floor and `Cr = 1` (§2.4).
- `FeedComposer`: the follow-share rule (§2.5).
- `FeedModel`: follow and unfollow actions; "not interested" on a followed creator asks
  "Unfollow?" (the view shows it, the model decides).
- The follow sheet logic for other-language channels: offer the linked target-language
  channel, else offer its topics.

**Tuning** (`MARK: Feed engine v1 — follows`): `feedFollowShare` (0.30), `feedFollowShareMax`
(0.6), `feedFollowAffinityFloor` (0.8), `feedFollowDomainWeight` (0.5),
`followMaxPerLanguage` (200).

**Tests:**
- the share is delivered and spread across follows;
- creator spacing still holds with a single follow;
- unfollow removes the floor at once;
- a follower-only item is never served to a non-follower (SQL test);
- the other-language channel flow;
- sync merge with tombstones.

**Acceptance.** FE-1 follow gate. A followed channel's new upload appears within
`feedFollowShare`'s next slots after ingest.

---

### FE-23. Progressive profiling (device, M, 4 days; Kiri surface later)

**Files:**
- **New `Services/ProfilingAsks.swift`**, pure:
  - the ask catalogue (§2.14), triggers, cooldowns and the value-of-information ordering;
  - `profileCompleteness`;
  - `nextAsk(state, session, profile, feedState) → ProfilingAsk?`.
- `FeedComposer`: places an ask as an end-of-card chip, or as its own card between content
  cards, counted in the non-media share.
- Answers write to `LearnerProfile`, `FollowList`, `NewsPreferences` and the level band, through
  their own APIs. Settings shows every answer for editing (view work).
- The Kiri surface for the goals ask comes with the Kiri build. Until then the ask uses its
  card form.

**Tuning** (`MARK: Feed engine v1 — progressive profiling`): `profilingWindowDays` (7),
`profilingMaxAsksPerSession` (1), `profilingMaxAsksPerDay` (2), `profilingQuietCards` (6),
`profilingRetryAfterDays` (2), `profilingLateAskEvery` (3 days),
`profilingLongWatchFraction` (0.8), `profilingNewsReadSeconds` (15),
`profilingCompletenessTarget` (0.75).

**Tests:**
- no ask at first open or in the first 6 cards;
- caps per session and per day;
- a skipped ask returns at most once;
- no ask is ever placed before or over a playing video card;
- the value ordering prefers the news ask once the news share is above 0;
- completeness math;
- every answer is reversible from Settings (store-level round trip).

**Acceptance.** FE-1 tailoring gate (`profileCompleteness` ≥ 0.75 by day 7 for ≥ 70% of
answering archetypes, with zero asks at first open).

---

### Content and operations tracks (not engineering days; they gate beta)

| Track | Owner | Needed for |
|---|---|---|
| Topic taxonomy review (~200 English node labels, sensitive flags) | Owner | FE-4 |
| Channel approvals (≥ 300 approved channels across levels and domains) and level/topic tags | Owner, ~10 min a week | FE-7 quality |
| Starter set: ~36 items × 3 bands | Owner | FE-15 |
| Query bank (1,000+ queries through the pipeline) | Pipeline | Pool breadth |
| Word, phrase and scenario packs (A1/A2 first) | Pipeline | FE-13 |
| Proving content for A1/A2 concepts (Say-it lines, recall checks, scene prompts) | Pipeline (concurrent work) | FE-12 mastery gates |
| Outlet catalogue (any language: international, per-country, sports and other topical outlets), feed URLs, and the terms for each (extraction allowed or not) | Owner | FE-14 |
| Creator → target-language channel links (for follows of other-language creators) | Owner | FE-22 |
| Per-language config for each new language: frequency source and licence, starter set, query bank, outlets, ASR and TTS locales | Owner + pipeline | FE-21; each new language |
| Difficulty calibration: 100–200 clips rated by hand | Owner | Band priors (`backend-clip-pool.md`) |
| Lexique build, flag review (`teaching_hold`), licence note | Specialist + owner | FE-5 |

---

## 4. Measurement: events and dashboard for tuning in beta

### 4.1 Events

All go through the `events` function. Common fields are the existing ones (install id, user id
from the token, session id, client timestamp, app version), plus `requestId` and `arms` where
relevant.

| Event | When | Properties (new ones in bold) |
|---|---|---|
| `feed_request` | Candidates fetched | **requestId, countsBySource, rankerConfigVersion, arms, latencyMs, fallback (pool/direct/curated)** |
| `feed_card_view` (impression) | ≥ 50% visible for ≥ 300 ms | kind, itemId, position, **requestId, source, sourceScore, propensity, value, valueTerms (taste, fit, learning, core, fresh, explore), coverage, coverageClass, explore, reason, topicL1, topicL2, slotType (content/learning/explore), support (dual/fr/none), speed** |
| `feed_card_exit` | Leaves the screen | **itemId, dwellMs, watchedMs, windowMs, completion, maxProgress, loops, fastSkip** |
| `feed_card_action` | Like, unlike, save, unsave, share, open full, not interested | **action, itemId, reason (content/creator/too_hard/too_easy)** |
| `feed_difficulty` | "Too hard? Easier / Fine" chip, ⋯ sheet | **answer, itemId, coverage** |
| `subtitle_toggle` | English on or off | **on, itemId** |
| `word_tap` | A subtitle word tapped | itemId, **band, knownBefore, tMs** (lemma id only if decision 6 allows) |
| `say_it_attempt` | Copy the subtitle | **itemId, score band, conceptId?** |
| `learning_card_view` | A learning card shown | kind, **cardId, conceptId?, packId?, evidenceKinds, plannerValue, plannerTerms, slotIndex** |
| `learning_card_answer` | Each graded answer | kind, correct, **conceptId?, lemmaBand?, evidenceKind, latencyMs, firstTry** |
| `learning_card_skip` | Scrolled past unanswered | **kind, cardId, dwellMs** |
| `pack_answer` | A pack item answered | **packId, itemIndex, correct, band** |
| `news_open` | News summary read, or original opened | **itemId, outlet, bucket (intl/country/interests), summaryLevel, readMs, openedOriginal** |
| `follow` / `unfollow` | A follow changes | **kind (channel/outlet/topic), ref, surface (card/ask/search/settings)** |
| `profile_ask_shown` / `_answered` / `_skipped` | A phased ask | **askId, trigger, dayIndex, answer (an enumerated value, never free text)** |
| `search_submit` | A search | **intent, resultCount, topicIds** (never text) |
| `vocab_estimate` | Daily, if allowed | **bandEstimates, reliable** (no lemma ids) |
| `feed_reset` | "Reset what it learned" | — |
| `first_session_start` / `first_session_complete` | §2.8 definition | **starterBand, bandAtEnd** |
| `level_up` | Existing | **path (lessons/feed/mixed), vocabularyGate (on/off)** |

### 4.2 Dashboard views

These are added in 0007, all `security_invoker` and service-only, as built. Each is split by
level band, arm and app version.

| Group | View | Metric | Use in tuning |
|---|---|---|---|
| North stars | existing `measurement_retention` | Day-1 and day-7 return | Guard every change |
| | existing `measurement_first_session_completion` | With the §2.8 definition | First-session script, starter set |
| Engine health | `measurement_media_share` | Content ÷ all cards per session; learning share vs target by level | `feedLearningShare*`, dose |
| | `measurement_feed_quality` | Completion rate, fast-skip rate, save/share per 100, not interested per 1,000, by source and kind | Source quotas, `β` coefficients |
| | `measurement_source_performance` | Per source: impressions, completion, likes, propensity-weighted lift | Quotas (`CONFIG.feed.sources`) |
| | `measurement_exploration` | Exploration impressions → completion and → later affinity (the "hit" rate) | `feedExplorationShare`, bandit priors |
| Comprehensibility | `measurement_comprehensible_minutes` | Minutes watched with coverage class comfort or easy (from impression coverage + exit) | Headline learning metric |
| | `measurement_difficulty` | Too-hard rate; fast skips by coverage class; word taps per minute by class; subtitle toggles | Coverage windows, τ step |
| Mastery | `measurement_learning_engagement` (extends the existing view) | Answered ÷ shown and skip rate by kind and planner term | Planner weights |
| | `measurement_evidence_progress` | Evidence events by kind per active day; concepts certified per active week by path (lessons/feed) | certNeed weight; content gaps |
| Vocabulary | `measurement_core_words` | Pack completion; words proven per active week; share of learners with a reliable estimate | `vocabNewWordsPerDay`, `coreNeed` |
| Taste and diversity | `measurement_diversity` | Distinct level-2 nodes per 20 cards; creator Gini; longest domain run | `feedTopicRunMax`, domain cap |
| | `measurement_personalisation_lift` | Completion and day-7 return, personalised vs the 5% holdout | Proof that the engine works |
| News | `measurement_news` | News share, read rate and read time by bucket and level; original-open rate; summaries generated, dropped by checks, and cost per learner-day | News mix drift, share cap, summary checks and cap |
| Follows | `measurement_follows` | Learners with ≥ 1 follow; follows per learner by day; delivered follow share; followed-item completion vs non-followed | `feedFollowShare` |
| Tailoring | `measurement_profiling` | Asks shown, answered and skipped by ask and day; `profileCompleteness` distribution at day 7; day-7 return by completeness | Ask triggers, caps |
| Languages | every view | Split by `targetLanguage` | Per-language tuning |
| Pool | `measurement_pool_health` | Ready items by band and domain; catalogue coverage (share shown in 7 days); time for a new item to reach 50 impressions; refresh lag; quota spend | Curation, ingest priorities |

**Tuning loop in beta.**
- **Weekly:** read the views by band and change `ranker_config`, not app builds: coefficients,
  quotas and shares are remote.
- **Run the FE-1 simulation on any change before it ships.** Keep the holdout permanent.
- **With a few hundred daily learners, only large effects are visible** (design §9.3). Prefer
  before/after comparisons with the holdout as control, and use the simulation for direction.

---

## 5. Risks and owner decisions

### 5.1 Risks

| Risk | Detail | Mitigation |
|---|---|---|
| **YouTube: no gating of videos** (Developer Policies III.F.3, III.G, per pass-3 notes) | After the trial, free learners must still watch the whole For you feed, YouTube included. Nothing may be charged for, gated or required beyond pressing play. YouTube's own captions stay free. | The engine ranks media identically for free and paid learners. The paywall appears only when a learner taps a paid learning feature (tap-to-learn, scenes, lessons, reviews, translations, level checks), never before or over a video, and never as a card that blocks the next video. Subtitle overlays from captions stay free. Owner decision 4 sets what learning cards a free learner sees. |
| **YouTube: overlays on the player** | The owner overlays Okiri's controls and subtitles. The policy allows overlays for playback controls that don't conflict with the player's own UI. | Keep the YouTube logo and attribution visible, and never cover YouTube's controls (pass 3). Note it in the compliance audit. |
| **YouTube: derived data and storage** | III.E.4.h forbids creating "new or derived data or metrics" from API data. Topic tags (FE-4, from titles and descriptions), difficulty, lemma profiles (from captions read through Supadata) and embeddings may fall under it. Stored API data must be refreshed or deleted within 30 days. | Legal review before launch (design §11; `backend-clip-pool.md`). Keep derived data separable (`item_topics`, lexical columns) so it can be dropped. Never bundle YouTube metadata in the app (FE-15 lint). The 27-day refresh is already built. |
| **YouTube: quota and audit** | Free tier: 10,000 units a day. The quota increase needs the API Compliance Audit, which must describe the paid tier honestly. | Apply now (already decided). The pool removes per-learner quota use. Live search stays capped. |
| **Transcripts through a third party** | Supadata reads YouTube captions; its terms and YouTube's both apply. The device and server both fetch (D4). | Owner decision 4 (server storage), plus a terms review. The engine degrades gracefully without lex (`feedNoLexFitDiscount`). |
| **Lexique share-alike** | The evening decision keeps ranks server-side. Per-item lemma ids, bands and form maps, `FoundationLemmaBands.json` and the server pack order are each derived from Lexique. | Owner decision 1, plus a lawyer (vocabulary plan §1.5). If necessary, drop `forms` from the payload and resolve taps through the `lexicon` function, which is less private and slower. |
| **Content, not code, limits mastery** | B1 is 89% unauthored, and no concept has feed proving content yet (`curriculum-map.md` §2). The planner can only target concepts with material. | The FE-1 report separates "blocked by content" from "blocked by engine". Beta scope may be A1/A2 for level-ups through the feed. |
| **Cold-start quality depends on curation** | A thin pool or unapproved channels produce weak personalisation, whatever the algorithm. | Channel approvals, the starter set and a pool health view gate the beta (§3, content tracks). |
| **Uncalibrated difficulty** | Bands are placeholders, and the lexical coverage depends on the lemmatiser's quality. | Coverage supersedes bands where lex exists. Hand-rate 100–200 clips (owner). Learn τ per learner. |
| **The simulation encodes our assumptions** | Synthetic behaviour can make a bad engine look good. | Use FE-1 for regressions and direction, not truth. Refit the viewer's behaviour model from beta logs once there are about 50k impressions, and check that the simulated rates match the real ones by band. |
| **Device performance** | Recomposing after every swipe on older phones. | The 8 ms budget; a candidate cap of 200; the recompose runs off the view's main work. FE-11 measures it. |
| **Concurrent branch drift** | `FeedRanker`, `FeedPractice` and `LevelProgress` are being changed now. | FE-11 is additive to `compose`. FE-12 and FE-18 start after the merge and use adapters. Agree the `LearningCardCandidate` shape with that branch first. |
| **News terms and copyright** | NewsAPI's free plan may not allow production use *(inferred; verify)*. RSS and extraction terms vary by outlet. Rewriting the facts of an article in another language is not reproduction, but a summary too close to the source could be a translation. | Per-outlet `extraction_allowed` (owner decision 5). Summaries come from facts only, behind the not-a-translation check (§2.9). The label "Okiri summary · source: X" and the link come from structured fields. Nothing is attributed to the outlet (`workplan.md` honesty rules). |
| **Generated news quality** | Runtime-generated target-language text at a level: hallucinated facts, a wrong level, register errors. The workplan's "do not invent French" governs *authored* content; these summaries are a separate, owner-decided runtime feature, like scenes. | Faithfulness judge, lexical ceiling and drop-on-doubt (§2.9); an owner audit of 100 summaries before beta (FE-14); a "Report a problem" action on the card; per-language prompt templates reviewed through the pipeline. |
| **Follows of unapproved channels** | A learner follows a channel the owner has not reviewed. | Every admission and safety rule still applies, items are served only to its followers, and the channel is queued for review with `follower_count` as priority (owner decision 19). |
| **Multi-language data gaps** | A new language may lack a commercially licensable frequency list, a concept map, an ASR/TTS voice or enough channels. | Graceful degradation (§2.15), `LanguageReadiness.check`, and the `xx` simulation run on every package. Each language's frequency source needs its own licence review. |
| **Asking too much, too early** | Phased asks could feel like onboarding by stealth. | No asks at first open, caps per session and day, a 7-day window, skip-once, never over video (§2.14). The dashboard tracks skip rates and day-7 return by completeness. |
| **Privacy and minors** | Profiling, Kiri memory, retention, GDPR export. | The §2.12 split; decisions 9, 12 and 13. Declare "Product Interaction" on the App Store privacy label. |

### 5.2 Owner decisions

The five blocking ones come first, because they gate FE-5, FE-6, FE-11 and FE-12. The
recommendation is in parentheses.

1. **Lexical data on the device.** Ship per-item lemma ids, bands and per-window form maps, and
   the foundation gap → band map? (Recommended: yes, bands only, never ranks. A lawyer confirms
   it under share-alike. The alternative is server lookups for every tap.)
2. **Server-side transcript storage.** (Recommended: yes, after a terms review. It removes double
   Supadata spend, enables re-lemmatising and gives meaning cards "clips where it's used".)
3. **Learning weight and share.** `w_L` = 1.0, and learning-card share A1 25%, A2 22%, B1 20%, B2
   18%, C1+ 15%, under the 29% hard cap? (Recommended as listed.)
4. **The free tier after the trial.** Which learning cards a non-paying learner sees in For you.
   (Recommended: micro lessons and quick checks stay visible as a taste, with the paywall only on
   tap of a paid feature such as tap-to-learn, scenes or reviews. The media ranking is identical,
   and nothing is ever placed over or before a video.)
5. **How stories are sourced for rewriting.** For each catalogue outlet: feed headline and
   excerpt only, or server-side article extraction where its terms allow. Plus the size of the
   initial outlet catalogue, and retiring NewsAPI from the feed. (Recommended: extraction only
   where allowed, a catalogue of about 50 outlets across the international, US/UK/CA/AU and
   sports and topical buckets at launch, and NewsAPI retired.)
6. **Telemetry granularity.** `word_tap` with the band only, or the lemma id? A daily
   `vocab_estimate` (band sizes, no words)? (Recommended: band only, and estimate yes.)
7. **News summary budget and checks.** The daily generation cap, the cost per active
   learner-day, and the drop-on-doubt policy (a summary the judge is unsure of is never shown).
   (The summaries themselves are decided: "Okiri summary · source: X".) (Recommended: drop on
   doubt, and set the cap from the FE-14 cost measurement.)
8. **Country.** Default from the device region, with an override, sent to the server as an ISO
   code in feed requests? (Recommended: yes.)
9. **Kiri memory.** Where it lives (device or server) and whether only `{topicIds, packIds,
   expiry}` facts may reach the engine. (Recommended: facts only, as in §2.11.)
10. **New level-1 topics:** food, beauty & fashion, animals & nature, history and learning the language (one language-neutral node)
    (design §13.4). (Recommended: yes.)
11. **LLM topic classifier** on the server (OpenRouter), subject to the derived-data review.
    (Recommended: yes, shortlisted items only, capped daily.)
12. **Raw event retention:** 180 days. (Recommended.)
13. **Minimum age** for personalised ranking. (A legal decision; it affects the profile sync.)
14. **The phased asks catalogue and caps** (§2.14): the six asks, at most 1 per session and 2 a
    day, over 7 days. The level ask moves from the first session to a natural moment.
    (Recommended as listed.)
15. **Starter set curation:** who curates about 36 items × 3 bands, and how often it is refreshed.
16. **Exploration share** 15%, slot-based. (Recommended: keep.)
17. **Direct-YouTube fallback.** Keep it behind a flag during the beta soak, then remove it with
    the client key (FE-20). (Recommended.)
18. **Beginner support** (dual subtitles, 0.75×, pre-taught words, English-audio "shows you
    like"). The coverage windows assume the pass-3 beginner proposal. Confirm it, except "shows
    you like", which this plan does not include.
19. **Follows of unapproved channels.** Serve them to their followers only, under every safety
    rule, while queued for review? (Recommended: yes.) Also: the guaranteed follow share
    (recommended 30%, up to 60% for heavy followers).
20. **Second language.** Which language follows French, so FE-21's config and the content
    tracks can be planned against a real second case, not only the synthetic `xx`.

### 5.3 What "complete before beta" means

The engine is complete for beta when:
- FE-0 to FE-17, FE-19 and FE-21 to FE-23 are merged;
- every FE-1 gate passes, in French and in the synthetic `xx` run;
- the new migrations are approved and deployed with the 0002–0006 base;
- the content tracks marked as gating have shipped their A1/A2 minimum;
- the dashboard views return data from an internal test cohort.

FE-18 waits on a reliable vocabulary estimate, by the owner's own rule. FE-20 follows the beta
soak.

---

## Appendix A. The frozen contracts (FE-0 and FE-21, as landed)

This appendix is the reference the other packages build on. Where it and §2.2–2.3 or §4.1
differ, this appendix describes what is in the tree.

### A.1 Where the contract lives

| What | Backend | Device |
|---|---|---|
| Fixtures (the bytes both sides test) | `backend/supabase/functions/tests/fixtures/` (source of truth) | `ios/OkiriTests/Fixtures/` (byte-identical copies) |
| Fixture files | `feed_v2_request.json`, `feed_v2_request_xx.json`, `feed_v2_response.json`, `feed_v2_response_xx.json`, `events_v2.json`, plus `MANIFEST.json` (contract version and SHA-256 per file) | same |
| Keeping them in step | `python3 ios/tools/sync_feed_fixtures.py` (copy and rewrite both manifests), `--check` to verify | — |
| Wire types | `_shared/feed_v2_contract.ts` (types, `FEED_CONTRACT_VERSION`, `CANDIDATE_SOURCES`, checkers `feedV2RequestProblems`, `feedV2ItemProblems`, `feedV2ResponseProblems`, `lexProblems`) | `Models/FeedWireV2.swift` (`FeedV2Request`, `FeedV2Response`, `FeedV2Item`, `FeedV2Pack`, `FeedV2NewsSummary`, and the shared value types `FeedTopicWeight`, `FeedNodeAffinity`, `FeedLexProfile`, `FeedItemPriors`, `FeedOrigin`, `FeedCandidateSource`) |
| Event contract | `_shared/events_v2_contract.ts` (types, `matchesType`, `eventV2Problems`, `catalogProblems`); the catalogue itself is data in `events_v2.json` | `FeedContractFixtures.eventsContract()` (test helper) |
| Tests | `tests/feed_v2_contract_test.ts`, `tests/events_v2_contract_test.ts` (hashes, iOS copies byte-identical, every fixture conforms, negative cases) | `FeedContractTests.swift` (manifest hashes with a pure-Swift SHA-256, decode and re-encode, client rules) |

**Rules.** Any change to a shape bumps the version (`"v": 2` today) in every fixture and in the
manifest. Adding an optional field is the only change without a bump, and clients ignore fields
they do not know. A client skips an item whose `kind` it does not know (`FeedV2Item.contentKind
== nil`), ignores unknown topic ids, and drops an item that fails to decode without dropping the
page (`FeedV2Response.undecodableItemCount`). Fixture text is placeholder: no target-language
prose is authored in any fixture.

### A.2 Request (`POST /functions/v1/feed`, `"v": 2`)

As §2.2, with these exact types: `requestId` UUID; `language` and `nativeLanguage` ISO 639 codes
(must differ); `level` a CEFR band; `kinds` a non-empty subset of `short`, `clip`, `news`;
`follows {channels: string[], outlets: string[], topics: int[]}`; `topics [{id: int, a: −1…1}]`
(≤ 20); `domainSamples {slug: 0…1}`; `blocked {topics: int[], creators: string[]}`;
`searchTopics int[]`; `profileTopics [{id, w: 0…1}]`; `learningLemmaIds int[]` (≤ 20);
`news {intl, country, interests}` (each 0…1, summing to 1 ± 0.01) with `countryCode`
(ISO 3166 alpha-2 **or null, never omitted**) and `outlets string[]`; `starter bool`;
`exclude string[]`; `limit` ≥ 1; `seed` int; `arms` a flat object of scalars.

### A.3 Response

`{v, requestId, language, level, seed, rankerConfigVersion, lexiconVersion | null,
countsBySource {source: count}, items [...], packs [...]}`. `countsBySource` counts every item by
`origin.source` (unknown kinds included), and every item's `language` equals the response's.

**Item** (FeedItem-shaped): `v`, `id` (`yt:<videoId>` for videos,
`news:<storyId>:<language>:<level>` for summaries), `kind`, `language`, `topic` (level-1
`FeedTopic` raw value), `topics [{id, w}]` (≤ 3, weights sum to 1, may be empty), `level` and
`levelIsEstimate`, `title`, `source {creator, platform: youtube|news|okiri, url | null}`,
`publishedAt` (ISO 8601 or null), `video` (videos: as v1, with `clipStart`/`clipEnd` both null or
both set, none on a Short), `news` (summaries), `difficulty | null`, `lex | null`,
`priors | null`, `origin {source, score, propensity 0…1}`, `starterBand | null`, `sensitive`,
`channelId | null`, `learnerFriendly`.

**`lex`**: parallel `lemmaIds`, `counts` (> 0) and `bands` (1…8; no duplicate ids); `forms`
(lower-cased surface form → a lemma id present in `lemmaIds`); `wps` and `sps` (number or
null). **No rank field may appear** (the checker rejects `rank`, `ranks`, `frequencyRanks`).

**`priors`**: `complete`, `like`, `save`, `share`, `fastSkip`, `notInterested` (each 0…1) and
`n` (count).

**`news`** (an Okiri summary): `storyId`, `summary`, `summaryLevel`, `sourceOutlet {id, name}`,
`originalUrl`, `sourceLanguage`, `sourceHeadline | null`, `bucket` (`intl|country|interests`),
`countryCodes`. The item's `source` is `{creator: "Okiri", platform: "okiri", url:
originalUrl}`: a summary is never attributed to the outlet, and the summary text never names it.
The app builds "Okiri summary · source: <sourceOutlet.name>" from the structured field.

**Pack**: `{packId, kind: word|phrase|scenario, band, topics, origin}` with
`origin.source = "packs"`.

### A.4 Events (`events_v2.json`)

- **Common fields:** `eventId` (UUID, for idempotent retries), `name`, `installId` (UUID),
  `sessionId`, `clientTs`, `properties`; optional `appVersion`, `platform`.
- **Common properties:** `targetLanguage` is **required on every event**; `requestId`,
  `arms` and `learnerBand` (the learner's CEFR band, added by FE-3 as an optional field so
  every dashboard view can split by band) are optional everywhere.
- **Type grammar:** `string`, `token`, `id`, `uuid`, `language`, `band`, `integer`, `number`,
  `boolean`, `integer[]`, `number[]`, `string[]`, `map<number>`, `map<scalar>` and `enum:a|b`.
- **Catalogue:** every §4.1 event with closed required and optional properties, plus the v1
  names kept open (`status: v1`) or superseded (`feed_card_engage` by `feed_card_action`,
  `feed_card_skip` by `feed_card_exit`). `search_submit` forbids `query`, `q` and `text`.
  `word_tap.lemmaId` and `vocab_estimate` are marked as gated on owner decision 6.
- **Departures from §4.1:**
  - `support` is `dual|target|none` (not `fr`), because the contract names no language;
  - `say_it_attempt` reports `scoreBand: match|close|miss`;
  - `feed_difficulty.answer` is `too_hard|too_easy|easier|fine`.
- **Two things FE-3 must add to the v1 validator:** flat-object values (`map<number>`,
  `map<scalar>`: `countsBySource`, `valueTerms`, `plannerTerms`, `arms`) and the top-level
  `eventId`. Fixture timestamps are fixed (7 December 2026), so validation tests pass a fixed
  `now`.

### A.5 Language plumbing (FE-21)

**Device.**
- `Models/TargetLanguageConfig.swift` holds `TargetLanguageConfig`, which absorbs `FeedLanguage`
  (kept as a `typealias`). Its fields are:
  - identity: code, display name, allowed varieties;
  - the fallback-path sources: region, relevance language, charts, Shorts queries, news
    categories, NewsAPI terms (moved from `NewsCategory.query`) and the NewsAPI language;
  - speech: ASR and TTS locales;
  - lexicon: `tokenizerId`, `bandEdges` and `vocabularyTargets`;
  - support: `supportByLevel` and `coverageWindows` (nil means FE-6's shared table);
  - data: `capabilities`.
- The registry is `TargetLanguageConfig.shipped` (French only), `config(code:)`,
  `config(for: AppLanguage)`, `.default` and `legacySaveLanguageCode` ("fr").
- `LanguageReadiness.check(_:)` (`offersConceptCards`, `offersProduction`,
  `usesLexicalCoverage`, `isFeedReady`) drives graceful degradation. `FeedModel` offers no
  concept cards without `.conceptMap`, no Say-it lines without `.speechRecognition`, and no
  speak prompts without `.speakingPrompts`.
- `LanguagePair.availableTarget` is derived from the shipped configs. `AppLanguage.code` gives
  the ISO code.
- `AppStore.currentTargetLanguage` is what `FeedModel(store:)` uses when no language is passed.
- `Models/LanguageKeyed.swift` provides `LanguageKeyed<Value>` and `LanguageScopedKey`. Follows
  (FE-22), `VocabularyModel` (FE-6) and the profile (FE-17) must use them.
- The feed taste (with its seen list) is persisted keyed under `ff.feedTaste.v2`. A v1 blob
  migrates under "fr" and its key is retired. The feed cache was already tagged by language
  code.
- The test-only synthetic language is `TargetLanguageConfig.synthetic(_:capabilities:)` in
  `OkiriTests/SyntheticLanguage.swift`. It has no data at all; `testRuns` is
  `[.french, .synthetic()]`.

**Backend.**
- `CONFIG.defaultLanguage` and `CONFIG.languages[code]` (type `LanguageConfig`: region,
  relevance language, charts, text-search configuration, tokeniser id, allowed varieties, band
  edges, lexicon version) replace the single `CONFIG.language` block.
- `_shared/languages.ts` provides `resolveLanguage`, `resolveJobLanguage`, `jobLanguageOrThrow`,
  `languageConfig` and `configuredLanguages`:
  - `feed` and `search` accept `language` (body or query);
  - absent means the default (v1 requests are unchanged);
  - an unconfigured language gets a 400;
  - the scheduled jobs take `?language=` and default without it.
- Plug-ins live in `_shared/lang/`: `plugin.ts` (the `LanguagePlugin` interface), `fr.ts`
  (elision tokeniser), `neutral.ts` (the fallback) and `index.ts` (`languagePlugin(code)`).
- The test-only `xx` config is in `tests/support/synthetic_language.ts` (`configWithXx`,
  `languageRuns`).
- **Migration `0007_languages.sql`** (for review):
  - adds the `languages` table, seeded with `fr` (enabled, not yet feed-ready);
  - adds language foreign keys on `videos`, `channels`, `query_bank`, `search_cache` and
    `word_frequency`;
  - re-keys `chart_state` to `(chart_key, region_code)`;
  - adds `ingest_runs.language`;
  - adds `events.target_language`, a stored generated column from `targetLanguage`, with an
    index.
  - It was applied, and re-applied, on a local Postgres 17 over 0002–0004.

**Lint.** `ios/tools/language_lint.py` flags language-code literals, `.french`, French-only
catalogues and copy naming the language. It scans `Services/Feed*`, `Models/Feed*` and the
planned engine files. Known debt is listed with reasons in
`ios/tools/language_lint_baseline.txt`, which may only shrink. It is meant for the verification
steps once the owner approves.

**Known French-only seams left for later packages:**
- `TranscriptService` and `TranscriptLanguage` (two cases) fetch French captions;
- `enrich_queue` and `search_pool` are not filtered or stemmed per language in SQL;
- the curated fallback videos (`WatchCatalog`) remain until FE-20;
- the feed card copy "… in French" is baselined;
- the concept taxonomy and `FoundationContent.json` are the French concept map.

### A.6 Telemetry and measurement (FE-2 and FE-3, as landed)

**Device (FE-2).**
- `Services/Telemetry.swift` (pure, Linux-tested): `TelemetryEvent` and `TelemetryBatch` (the
  wire shape), `TelemetryState` (install id, session, queue, back-off, first session; persisted
  under `ff.telemetry.v1` in the store's defaults domain), `TelemetryFlushPolicy`,
  `TelemetryCatalog` (the per-event property allowlist: no search text, no known words, owner
  decision 6 gates `word_tap.lemmaId` and `vocab_estimate`), `TelemetryEvents` (typed builders,
  one per event), `FeedImpressionTracker` (≥ 50% visible for ≥ 300 ms) and
  `FirstSessionTracker` (§2.8). The recorder is `AppStore.telemetry` (`MARK: FE-2 Telemetry`).
- `Services/TelemetryTransport.swift`: one `functions.invoke("events")`; a non-2xx maps to
  retry (408, 429, 5xx, network) or discard (other 4xx).
- `FeedModel` records `feed_request`, `feed_card_view`, one `feed_card_exit` per impressed
  content card, `feed_card_action` (like, save, share, open full, not interested and undos),
  `learning_card_view` / `_answer` / `_skip`, `say_it_attempt`, `feed_reset`, and offers
  `cardVisibilityChanged`, `subtitlesToggled`, `difficultyAnswered` and
  `lookedUpWord(on:band:knownBefore:atSeconds:)` for the views and FE-6 to call.
- Every event names the feed's target language; `learnerBand` is the store's ranking level.

**Backend (FE-3).**
- `_shared/events_v2_catalog.ts` is the runtime copy of `events_v2.json` (a test fails on
  drift). `events_validation.ts` validates an event with `eventId` against it (closed, typed
  properties; a configured target language; search text and owner-gated data refused) and keeps
  the v1 path for events without one. The function inserts ON CONFLICT (`event_id`) DO NOTHING
  and, for a signed-in caller, updates `user_seen` from the rows actually inserted.
- `_shared/smoothing.ts`: `(s + k·prior)/(n + k)`, item → channel → kind default, and the
  trending score. `_shared/user_seen.ts`: the seen updates.
- `CONFIG.eventsV2` (owner gates) and `CONFIG.stats` (k, trending window, completion threshold,
  retention, kind priors).
- **Migration `0008_feed_measurement.sql`** (for review): `events.event_id`; `user_seen`
  (own-row RLS); `item_stats`, `item_stats_hourly`, `channel_stats` per (language, learner band)
  and the incremental `rollup_item_stats()`; `purge_events()` and `purge_feed_measurement()`;
  the §4.2 views; pg_cron jobs, guarded. Checked on Postgres 17 by
  `backend/tools/pg-check/run_measurement_check.sh`.

## Appendix B. The topic tree (FE-4, as landed; labels await owner review)

**Status:** proposed. The tree's structure, its English labels and the mappings below need the
owner's review (owner decision 10, plus the open points at the end of this appendix). Nothing
here is target-language text, and the tree is language-neutral: every target language shares it.

### B.1 Where it lives

- **Source of truth:** `backend/supabase/functions/_shared/topic_tree_v1.json`, one node per line
  (`id`, `parent`, `slug`, `label`; plus `feedTopic` on domains, and optional `taste`,
  `sensitive`, `wikipedia` and `description`). It also holds `youtubeCategories` (a
  `videoCategoryId` → node) and `newsCategories` (the app's `NewsCategory` → node).
- **Copies:** `backend/seed/topics_v1.sql` (the `topics` rows) and
  `ios/Okiri/Resources/FeedTopicTree.json` (byte-identical). Run
  `node --experimental-strip-types --no-warnings backend/tools/topics/sync_topic_tree.ts`
  after editing the JSON; `--check` only verifies. `tests/topics_test.ts` fails when either copy
  is stale.
- **Ids are stable forever.** Domains have 2-digit ids, topics `domain·100 + n`, niches
  `topic·10 + n`, but code never derives a parent from an id: `parent` is the truth. A node is
  retired (`topics.retired_at`), never renumbered or reused.
- **Domains and `FeedTopic`.** The 18 `FeedTopic` raw values are kept as domain slugs. The five
  new domains (food, beauty & fashion, animals & nature, history, learning the language) show as
  an existing `FeedTopic` until the owner decides whether to add enum cases: food, beauty &
  fashion and animals & nature show as `lifestyle`, history as `culture`, learning the language
  as `education`. The wire field `topic` carries that value. `learning` (90) is Okiri's practice
  cards: a domain, never a taste, never a tag on media.

### B.2 Backend (FE-4)

- **`_shared/topics.ts`** (pure): the tree and its integrity check (`topicTreeProblems`: unique
  ids and slugs, known parents, no cycles, depth ≤ 3, a `FeedTopic` on every domain, every
  `FeedTopic` a domain, each Wikipedia URL on one node, the maps point at taste nodes); lookups
  (ancestors, level 1, siblings, sensitive, `feedTopicOf`); the sources (YouTube
  `topicDetails` Wikipedia URLs, category ids, news categories, channel defaults and
  `deriveChannelDefaults`); `parseClassifierOutput` (only existing taste ids, at most 3,
  weights normalised, invented ids refused); `mergeTopicSources`; and the spread
  (`spreadDelta`, `backOffAffinity`).
- **The merge.** Owner tags, when present, are the answer. Otherwise each source's normalised
  weights count at its trust (`CONFIG.topics.trust`: channel 1, YouTube topics 0.7, LLM 0.5,
  category 0.3, legacy 0.2). A node's support flows down to the more specific nodes below it that
  some source named (the channel's "sports" and the classifier's "basketball" give
  "basketball"). The 3 strongest are kept, any under `minWeight` (0.15) dropped, the weights
  normalised. Each tag records the most trusted source that named that exact node.
- **`_shared/topic_classifier.ts`:** the `TopicClassifier` interface, `StubTopicClassifier`, the
  input (title, description, YouTube tags, the first 150 transcript words; public metadata only)
  and the constrained prompt. **No live model is wired:** `configuredTopicClassifier` returns
  null until owner decision 11 and the derived-data review; the OpenRouter implementation plugs
  in there.
- **`_shared/topic_tagging.ts`** tags one item; **`_shared/topic_store.ts`** runs a batch. The
  **enrich hook** runs it at the end of every enrich run (its own 15 s budget, with or without a
  Supadata key, never failing the run): items below `CONFIG.topics.taggerVersion`, the ones
  enriched this run first (their transcript heads go to the classifier). An item no source tags
  keeps the domain of its legacy `videos.topic`. Classifier calls are counted in `quota_ledger`
  (`openrouter` / `topic_classifier`) against `classifierDailyCap`.
- **`CONFIG.topics`** (`MARK: Topics (FE-4)`): `maxPerItem` 3, `minWeight`, `trust`,
  `parentShare` 0.5, `grandShare` 0.25, channel-default thresholds, `taggerVersion`,
  `tagBatchPerRun`, `tagTimeBudgetMs`, `classifierDailyCap` 500 and the classifier's input
  limits.
- **Migration `0009_topics.sql`** (for review): `topics` (clients may read live rows),
  `item_topics (item_id, topic_id, weight, source, language, tagger_version, tagged_at)`
  (service role only, separable derived data), `channels.topic_ids integer[]` (ids are
  `integer`, not the plan's `smallint`: niche ids pass 32,767), `videos.topic_tagger_version`, a
  trigger giving every new video its domain at once and one removing a deleted video's tags,
  `quota_ledger` provider `openrouter`, and the functions `topic_tag_queue`, `set_item_topics`
  (owner-corrected items untouched; an unknown node fails the call) and
  `topics_backfill_level1` (items and channel defaults from the legacy `FeedTopic` tags; the
  seed calls it). Checked on Postgres 17 by `backend/tools/pg-check/run_topics_check.sh`
  (0009 and the seed each applied twice; fr and xx).

### B.3 Device (FE-4)

- **`Models/FeedTopicTree.swift`:** `FeedTopicTree` (decoded from the bundled JSON or a newer
  server copy; a malformed node is skipped, and a node with an unknown parent, a cycle, depth
  over 3 or a domain without a known `FeedTopic` is dropped with its subtree); lookups;
  `resolve(_:fallback:)` (unknown ids dropped, and an item with no known node falls back to its
  `FeedTopic`'s domain); `FeedTopicSpread` (the write rule and the back-off read, mirroring the
  backend); and `FeedTopicAffinityMap` (apply with the spread, item affinity, the top 20 for a
  request, the per-`FeedTopic` bars, migration from the old per-`FeedTopic` taste, and seeding a
  new language at half weight). Taste v2 (FE-9) keeps one map per language in `LanguageKeyed`.
- **Tuning** (`MARK: Feed engine v1 — topics (FE-4)`): `feedTasteParentShare` 0.5,
  `feedTasteGrandShare` 0.25, `feedTopicsMaxPerItem` 3, `feedTopicSeedShare` 0.5.

### B.4 The proposed tree

23 domains, 248 topics and 39 niches. ⚑ marks a sensitive theme (it also covers the node's
descendants; at most `feedSensitivePerWindow` per 12 cards, §2.5).

- **Education** (10, `education`): Study skills & exams 1001; Explainers 1002; Mathematics 1003; Languages & linguistics 1004; Philosophy 1005; How-to & tutorials 1006; Trivia & general knowledge 1007; Student life 1008; Teachers & schools 1009
- **Learning the language** (11, shows as `education`): Grammar explained 1101; Vocabulary lessons 1102; Pronunciation 1103; Listening practice 1104; Learner stories & tips 1105; Slang & expressions 1106; Language exams 1107; Easy conversations 1108
- **Sports** (12, `sports`): Football (soccer) 1201 [Club football 12011, International football 12012, Women's football 12013, Skills & freestyle 12014, Transfers & football news 12015]; American football 1202; Basketball 1203 [Pro basketball 12031, Streetball & dunks 12032, Youth & college basketball 12033]; Tennis 1204; Rugby 1205; Cycling 1206; Motorsport 1207 [Formula racing 12071, Rally 12072, Motorcycle racing 12073]; Boxing & combat sports 1208 [Boxing 12081, Mixed martial arts 12082, Judo, karate & martial arts 12083]; Athletics & running 1209; Baseball 1210; Ice hockey 1211; Golf 1212; Cricket 1213; Skiing & winter sports 1214; Extreme & action sports 1215; Swimming & water sports 1216; Fitness & workouts 1217 [Home workouts 12171, Strength training 12172, Yoga & pilates 12173]; Olympic & multi-sport events 1218; Volleyball 1219; Handball 1220; Pro wrestling 1221; Sports analysis & talk 1222
- **Gaming** (13, `gaming`): Action & adventure games 1301; Role-playing games 1302; Strategy games 1303; Simulation games 1304; Sports & racing games 1305; Puzzle & casual games 1306; Music & rhythm games 1307; Esports 1308; Let's plays & streams 1309; Game news & reviews 1310; Retro gaming 1311; Board & tabletop games 1312; Sandbox & building games 1313
- **Comedy** (14, `comedy`): Sketches 1401; Stand-up 1402; Pranks & challenges 1403; Parody & satire 1404; Improv 1405; Funny moments & bloopers 1406; Comedy talk & podcasts 1407
- **Entertainment** (15, `entertainment`): TV shows 1501; Reality TV 1502; Celebrities & gossip 1503; Talk shows & interviews 1504; Game shows & quizzes 1505; Podcasts 1506; Creators & influencers 1507; Magic & illusions 1508; Reactions 1509; ASMR 1510
- **Film & animation** (16, `film`): Film reviews & analysis 1601; Trailers 1602; Animation & cartoons 1603; Anime 1604; Short films 1605; Documentaries 1606; Series & streaming 1607; Behind the scenes 1608; Horror & thrillers 1609 ⚑; Sci-fi & fantasy 1610; Classic cinema 1611; Drama 1612; Action & adventure films 1613; Family films 1614
- **Music** (20, `music`): Pop 2001; Hip hop & rap 2002 [Rap 20021, Trap & drill 20022]; Rock 2003 [Metal 20031, Punk 20032, Classic rock 20033]; Electronic 2004 [House & techno 20041, EDM & festivals 20042]; R&B & soul 2005; Jazz & blues 2006; Classical 2007; Country & folk 2008; Reggae, afrobeats & dancehall 2009; Latin music 2010; K-pop & Asian pop 2011; Indie 2012; Christian & religious music 2013; Singer-songwriters 2014; Concerts & live music 2015; Music production & instruments 2016; Music news & interviews 2017; Covers & karaoke 2018; Dance 2019
- **Culture** (21, `culture`): Books & literature 2101; Art & painting 2102; Museums & heritage 2103; Theatre & performing arts 2104; Photography 2105; Architecture 2106; Design 2107; Comics & graphic novels 2108; Poetry 2109; Festivals & traditions 2110; Religion & spirituality 2111 ⚑; Mythology & folklore 2112; Everyday culture & customs 2113
- **History** (22, shows as `culture`): Ancient history 2201; Medieval history 2202; Modern history 2203; Military & military history 2204 ⚑; Kings, queens & royalty 2205; Archaeology 2206; Local & regional history 2207; Biographies 2208
- **Science** (30, `science`): Space & astronomy 3001 [Space exploration 30011, Stars & planets 30012]; Physics 3002; Chemistry 3003; Biology 3004; Medicine & health science 3005; Earth & climate science 3006; Experiments & demos 3007; The human body 3008; Engineering 3009; Science news 3010; Psychology & the brain 3011; Dinosaurs & paleontology 3012
- **Politics** (31, `politics`): Elections 3101; Government & policy 3102; International relations 3103; Debate & opinion 3104; Law & rights 3105; Activism & causes 3106; War & conflict 3107 ⚑; Local politics 3108
- **Tech** (32, `technology`): Phones & gadgets 3201; Computers & PCs 3202; Artificial intelligence 3203 [AI tools 32031, AI and society 32032]; Programming & software 3204; Internet & social media 3205; Robotics 3206; Tech reviews & unboxings 3207; Tech news & business 3208; Security & privacy 3209; DIY electronics & makers 3210; Cameras & audio gear 3211
- **Environment** (33, `environment`): Climate change 3301; Energy & renewables 3302; Conservation & biodiversity 3303; Sustainable living 3304; Natural disasters & extreme weather 3305 ⚑; Oceans 3306; Pollution & waste 3307
- **Economy** (34, `economy`): Business & companies 3401; Personal finance & money 3402; Markets & investing 3403; Startups & entrepreneurship 3404; Jobs & the workplace 3405; Crypto 3406; Housing & real estate 3407; Trade & the world economy 3408; Marketing & brands 3409
- **Society** (35, `society`): Social issues 3501; Immigration 3502; Family & relationships 3503; Gender & equality 3504; Crime & justice 3505 ⚑; True crime 3506 ⚑; Youth & generations 3507; Public health 3508; Street interviews & vox pops 3509; Cities & urban life 3510; Charity & volunteering 3511; Mental health 3512 ⚑
- **News** (36, `news`): World news 3601; National news 3602; Local news 3603; Breaking news 3604; News explained 3605; Weather 3606; Good news 3607; Media & journalism 3608
- **Lifestyle** (40, `lifestyle`): Vlogs & daily life 4001; Home & DIY 4002; Parenting & family life 4003; Health & wellness 4004; Hobbies & crafts 4005; Cars & vehicles 4006 [Cars 40061, Motorbikes 40062, Car reviews 40063]; Dating & relationships 4007; Productivity & self-improvement 4008; Shopping & hauls 4009; Living abroad 4010; Cleaning & organising 4011
- **Beauty & fashion** (41, shows as `lifestyle`): Fashion 4101; Makeup 4102 [Makeup tutorials 41021, Makeup reviews 41022]; Skincare 4103; Hair 4104; Streetwear & sneakers 4105; Luxury 4106; Runway & fashion shows 4107; Grooming 4108; Thrifting & sustainable fashion 4109
- **Food** (44, shows as `lifestyle`): Recipes & cooking 4401 [Everyday cooking 44011, Techniques & basics 44012, Meal prep 44013]; Baking & desserts 4402; Street food 4403; Restaurants & reviews 4404; Food challenges & mukbang 4405; Healthy eating 4406; Vegetarian & vegan 4407; World cuisines 4408; Drinks & coffee 4409; Regional & traditional cuisine 4410; Food science & history 4411; Chefs & cooking shows 4412; Quick & budget meals 4413
- **Animals & nature** (45, shows as `lifestyle`): Pets 4501 [Dogs 45011, Cats 45012, Small pets 45013]; Wildlife 4502; Ocean life 4503; Birds 4504; Farm life 4505; Nature & landscapes 4506; Hiking & the outdoors 4507; Plants & gardening 4508; Insects & small creatures 4509; Funny & cute animals 4510; Animal rescue 4511
- **Travel** (51, `travel`): City & country guides 5101; Road trips 5102; Backpacking & budget travel 5103; Travel vlogs 5104; Luxury travel 5105; Camping & van life 5106; Travel tips 5107; Hidden gems & villages 5108; Beaches & islands 5109; Mountains 5110; Trains & transport 5111; Food travel 5112; Events & festivals 5113; Discovering other cultures 5114
- **Practice** (90, `learning`, not a taste)

**Mappings.**
- **YouTube category ids:** 1, 30 and 38 → Film & animation; 2 → Cars & vehicles; 10 → Music;
  15 → Animals & nature; 17 → Sports; 18 → Short films; 19 → Travel; 20 → Gaming; 21 and 22 →
  Vlogs & daily life; 23 and 34 → Comedy; 24 → Entertainment; 25 → Politics; 26 → Lifestyle;
  27 → Education; 28 → Science; 29 → Society; 31 → Animation & cartoons; 32 → Action &
  adventure films; 33 → Classic cinema; 35 → Documentaries; 36 → Drama; 37 → Family films; 39
  and 41 → Horror & thrillers; 40 → Sci-fi & fantasy; 43 → TV shows; 44 → Trailers. 42 (Shorts)
  is not a topic. Where the app's `FeedTopic(youTubeCategoryId:)` maps an id, the domain agrees
  (a test on each side checks it), which is why 25 stays Politics rather than News.
- **YouTube topic categories:** all 62 documented Wikipedia URLs map to a node (listed in
  `wikipedia` on each node). "Knowledge" → Education, "Physical attractiveness" → Beauty &
  fashion, "Military" → Military & military history ⚑, "Performing arts" → Theatre & performing
  arts.
- **News categories:** all → News; politics, culture, sports, science, economy, society,
  environment and technology → their domain. FE-14 maps outlet sections onto these.

**For the owner to decide.**
1. The labels and structure above, including which themes are flagged sensitive (proposed:
   horror & thrillers, religion & spirituality, military & military history, war & conflict,
   natural disasters & extreme weather, crime & justice, true crime, mental health).
2. Whether the five new domains become `FeedTopic` cases (their own bars in "What it learned
   about you") or keep showing as Lifestyle, Culture and Education.
3. Category 25 (News & Politics): Politics (as the app maps it today) or News.
4. The source trust weights (starting values; the 200-item audit tunes them).

---

## FE-1 baseline (wave 1)

**What was measured.** Today's engine, unchanged: the real `FeedModel` (and through it
`FeedRanker`, `FeedPractice`, `FeedProving`, `MasteryRule` and the store's evidence API), run day
by day on Linux by `FeedSimulationTests.swift` and `ios/OkiriTests/FeedSim/`. Ten
synthetic learners (the archetypes of FE-1), a synthetic catalogue (5,000 items, 12 domains × 6
level-2 nodes, 400 creators, 55% Shorts / 35% clips / 10% news, A1–C1, Zipf lexical profiles over
the language's own band edges) and a stub source in **v1-compatibility mode** (the direct path:
the language's trending charts, its fixed Shorts queries, 20 level-estimated news stories per
page; videos carry no level, and 20% carry the uploader's coarse category). Seed 1, French and
the synthetic language `xx`. Fast suite: 3 sim days × 40 cards per learner. Long suite: 60 sim
days (`run.sh --filter FeedSimulationLong`, about 20 minutes in the debug harness).

**How to read it.** Every number is from a synthetic world; the behaviour model and the lexical
model are calibrated by assumption, not by data, and FE-3's beta dashboard replaces them with
real rates. What the numbers are good for is comparison: the same seeds and the same world run
under each package, so a package must move its gate without moving the others.

| Metric (French, fast suite unless marked) | Baseline |
|---|---|
| Media share | min 71.8%, mean 72.0% in every session (the 0.4 insert cap binds). 60 days: min **69.2%** in one session (see below) |
| Learning share | 26.6% at every level (targets: A1 25% … C1 15%) |
| News share of content, B1/B2 learners | 7.1% over 3 days, **29.1%** (max 32.4%) over 60 days; 0–1 news in the first page of 12 |
| Comfort window, A1–B1 video impressions | **28.9%**; 27.7% below the comprehension floor (true beginner: 16% / 64%) |
| Taste recall (content in the true top-3 level-2 nodes) | session 1 cards 1–15: **2.0%**; sessions 3+: **5.4%** (random over 72 nodes is 4.2%) |
| Cards won by the exploration roll ("Something new") | **71%** of content cards (37% over 60 days) |
| Exploration hit (hidden interest ≥ 10% of a session within 3 sessions) | 0 of 1 eclectic run (fast); 0 of 5 seeds (long; one hit at session 4) |
| Diversity | 14.1 distinct nodes per 20 content cards; worst creator Gini 0.33; no creator twice within 4 (fast). 60 days: 81 creator repeats within 4 |
| Mastery | 26 concepts newly proven in 3 days across the 10 learners, 517 in 60 days; proving cards opened/filled 302/133; a near-mastery concept is proven on day 1 of feed-only use |
| Vocabulary | no vocabulary model or core track: 0 core lemmas proven; true words learned from taps ≈ 24 per week |
| Negative | fast skip 39.9%, too hard (true f < 0.3) 35.2%, not interested 0.4% |
| Cost | one candidate fetch per session; ~115 ms per page compose in the debug build, rising to ~0.5 s once a store holds ~900 cards (`feedPracticeSnapshot` and `feedMicroLessons`, ~0.35 s each, run on every page); `FeedRanker.compose` alone, 200 candidates: 2.4–6.2 ms (debug, load-dependent) |
| Synthetic language `xx` | 100% media, 0 concept cards, 0 empty sessions in 30 (fast) and 600 (long) sessions; comfort 34.7% |
| Reference: today's ranker on the v2 candidate double | A1–B1 comfort **63.2%**, below floor 0.5%; taste recall 6.4%; news share 22% |

**What it confirms and refutes in §1.1.**
- **Taste is not learned at any useful grain.** Recall sits at chance. Two causes show in the
  numbers: the engine sees only 12 flat topics (the truth lives at 72 nodes), and the
  per-candidate 15% exploration roll (+0.6) gives about 25 of ~170 candidates a bonus larger than
  any learned affinity, so they fill most pages. FE-4/FE-9 (grain) and FE-11 (slot-based
  exploration) are both needed.
- **News crowding is real but slower and smaller than §1.1 inferred.** In the first sessions the
  exploration roll outranks the news (0–1 news per page of 12, 7% of content). Once a learner has
  seen the charts, news fills in: about 30% of B1/B2 content by day 60, and 22% even for the true
  beginner, whom level fit should have kept off B1 news. The inferred "up to 9 of 12" does not
  occur in this world; FE-11's news cap (`feedNewsShareMax`) is still needed.
- **Most of what a learner sees is incomprehensible to them**: 28.9% of A1–B1 video impressions
  are in the comfort window and 27.7% below the floor. The v2 band window alone (the double)
  lifts comfort to 63%; FE-5/FE-6/FE-10 must carry it to the 75% gate.
- **The learning share is flat at ~27% at every level**, as §1.1 inferred (the cap binds).
- **The feed is a working mastery path** (the merged proving cards): learners prove concepts on
  the feed alone, and a near-mastery concept completes its proof on the first feed day.
- **The B1 archetypes are read as A2.** The real placement, over content shaped like the shipped
  file (B1 is barely authored), places them at A2; their feed is ranked for A2.

**Defects the long run found in today's engine** (reported, not fixed: they belong to the
packages named).
1. **Media share can dip below 70%** (69.2%, one session in 60 for the picky learner): "not
   interested" prunes upcoming content cards but keeps the inserts already placed between them,
   so the insert cap, computed before the prune, is exceeded. FE-11's composer holds the share
   after every recompose.
2. **Creator spacing breaks once the unseen pool runs dry** (81 repeats within 4 over 60 days):
   the ranker's last-resort relaxation re-serves seen items from few creators. FE-7's server pool
   and FE-11.
3. **Compose cost grows with the store**: two full store passes per page. FE-11's per-swipe
   recompose budget (5 ms) cannot include them; they need caching per load.

**Gates** (in `FeedSimulationTests`; thresholds are test constants, not `Tuning`).

| Gate | Today | Status |
|---|---|---|
| G1 media share ≥ 0.70 in every session | 71.8% min (fast) | asserted (fast); `expectedToFailUntil: FE-11` in the long suite |
| G2 learning share within ±0.05 of the level target | worst deviation 0.10 | expected to fail until FE-12 |
| G3 A1–B1: ≥ 75% comfort, ≤ 5% below floor | 28.9% / 27.7% | expected to fail until FE-10 |
| G4 taste recall ≥ 0.5 by card 15 of session 1, ≥ 0.6 from session 3 | 2.0% / 5.4% | expected to fail until FE-9 |
| G5 exploration hit within 3 sessions for ≥ 70% of eclectic learners | 0% | expected to fail until FE-11 |
| G6 ≥ 6 nodes per 20, no creator twice within 4, Gini ≤ 0.5 | 8 / 0 / 0.33 (fast) | asserted (fast); `expectedToFailUntil: FE-11` in the long suite |
| G7 feed-only learner proves a near-mastery concept within 3 days | day 1 | asserted |
| G8 core lemmas proven per week (A1/A2) | 0 | expected to fail until FE-13 |
| G9 v1 beats the baseline (recall, comfort, media) | equal by definition | expected to fail until FE-11 |
| G10 follow share within ±0.05 | no follows | expected to fail until FE-22 |
| G11a no asks in the first 6 cards, ≤ 1 per session | 0 asks | asserted |
| G11b profileCompleteness ≥ 0.75 by day 7 | none | asserted since FE-23 (wave 4): `ProfilingGateTests`, 7 sim days; report-only in the 3-day fast suite |
| G12 `xx`: no crash, no empty feed, no concept cards, media gate holds | holds | asserted |
| G13 recompose ≤ 5 ms for 200 candidates | 2.4–6.2 ms debug | reported only; FE-11 asserts it in a release build |

**Departure from the FE-1 text.** The plan says a marked gate that passes early fails the test.
Here an early pass is **reported** ("UNEXPECTED PASS — remove the marker") and never fails the
harness, so concurrent packages cannot turn each other's runs red; the package that makes a gate
pass removes its marker, which turns it into an assertion. The recorded baseline that G9
compares against is `FeedSimBaseline` in the same file.

**What later packages change in the harness.** FE-8 switches the stub to emit `FeedV2Response`
items (the v2 double already applies the §2.2 quotas, the band window and news rewritten at the
level, and `SyntheticCatalogue.lexProfile` emits the wire profile: opaque ids and bands, no
ranks); FE-6 adds the engine's estimate to the vocabulary metric; FE-22 and FE-23 wire the
viewer's follow intents and ask answers (`SyntheticViewer.followIntents`, `answersAsk()`) to the
engine's follow and ask APIs.

## Appendix C. The server lexicon (FE-5, as landed)

**Where it lives.**
- **Schema:** `backend/migrations/0010_lexicon.sql` (for review only). `languages.band_edges`;
  `lemmas (id, language, lemma, pos, rank, teaching_rank, book_rank, band, flags, syllables,
  lexicon_version, retired_at)`; `lemma_forms (language, form, lemma_id, share, pos, syllables)`;
  staging tables and `lexicon_apply(language, version, hold_bands)`; `lexicon_lookup(language,
  forms[])` (no rank column); `lexicon_loaded_version(language)`; `lexicon_backfill_queue(…)`.
  `videos` gains `lemma_ids`, `lemma_counts`, `lemma_bands`, `form_map`, `freq_profile`,
  `syllables_per_second`, `lex_stats`, `lexicon_version`, `lexicon_backfill_at` and a GIN index on
  `lemma_ids`; `rarity_proxy` accepts `lexicon_bands`. Lexicon tables and functions are service
  role only; `bash backend/tools/pg-check/run_lexicon_check.sh` proves no client role can read
  them (French and `xx`).
- **Code (pure):** `_shared/lexicon.ts` (bands, `InMemoryLexicon`, `wireLexFromRow` for FE-7),
  `_shared/lemmatise.ts` (tokens, readings, names, the window profile, `toWireLex`,
  `rareShareOf`, `profileColumns`), `_shared/lexicon_api.ts` (the `lexicon` function's request and
  answer). **Glue:** `_shared/lexicon_store.ts` (`LexiconCache`, `lexiconReady`), `enrich/index.ts`,
  the new `lexicon` function. Language rules: `LanguagePlugin.lexical` (`_shared/lang/plugin.ts`;
  French in `lang/fr.ts`: elision, the euphonic hyphen joiner, context preference).
- **Config:** `CONFIG.lexicon` (its own MARK block). Band edges stay per language
  (`CONFIG.languages[code].bandEdges`, mirrored in `languages.band_edges`; a test holds them equal).
  The plan's single `lexiconVersion` is per language (`CONFIG.languages[code].lexiconVersion`,
  FE-21): null until the owner loads a lexicon, and the whole FE-5 path is off while it is null.
- **Tools:** `ios/tools/build_frequency_resource.py` (writes the load files to a scratch folder,
  not `backend/seed/lexicon/`, whose `.gitignore` keeps any copy out of git),
  `backend/tools/lexicon/load_lexicon.sh` (+ README with the procedure),
  `ios/tools/stamp_foundation_lemmas.py`, `ios/tools/frequency-flags/` (reviewed lists; none yet).

**Decisions taken while building (for review).**
- **Lemma ids are stable for ever.** A reload upserts on (language, lemma); a lemma a new version
  drops is retired, never deleted or renumbered, and gets its id back if it returns. The device's
  vocabulary model (FE-6) can key by id across lexicon versions.
- **Bands come from the coverage rank** (vocabulary plan §3.6); the loader computes them in SQL from
  `languages.band_edges`. Unranked lemmas (artefacts) are band 8.
- **Parts of speech are a universal tag set** (`NOUN ADJ VERB AUX DET PRON ADP ADV CONJ NUM INTJ X`),
  so the context rule (after a determiner a noun, after a pronoun a verb, ≥ 5% of the top share)
  names no language. The build tool maps Lexique's tags onto it.
- **Names** follow §2.1: a capital inside a sentence with no reading, or whose commonest reading is
  in band ≥ `CONFIG.lexicon.nameMinBand` (4), is a name. Names count as known, as in the research.
- **Rarity reads bands.** `rareRankThreshold` (2,000) becomes "bands whose upper edge is ≤ 2,000"
  (French: bands 1–3); out-of-lexicon tokens count as rare.
- **The backfill does not flip `transcript_status`** (the plan's suggestion): ready items with a
  native transcript and an older profile come from `lexicon_backfill_queue`, keep their served
  window, and are stamped `lexicon_backfill_at` so a failed attempt waits
  `CONFIG.lexicon.backfillRetryDays`. Each costs one Supadata credit inside the daily cap.
- **Server-only token classes.** `videos.lex_stats` keeps words, lemmas, names, numbers and
  out-of-lexicon tokens; the frozen wire `lex` does not carry them (open question below).
- **`lexicon` function:** `POST {language, forms[≤50]}` → `{language, lexiconVersion, items:[{form,
  lemmaId, band}]}`. A clitic written onto a word answers the word; a phrase answers null; a
  language with no loaded lexicon answers nulls with `lexiconVersion: null`. Nothing stored or logged.

**Open for the owner or later packages.**
- The wire `lex` has no out-of-lexicon count, so on-device coverage (FE-6) can only see tokens that
  resolved. Adding an optional `lex.oov` (allowed without a version bump) is proposed, not done.
- Transcripts are still not stored (owner allowed it, pass 3 night). Storing them would make every
  future lexicon version's backfill free instead of one credit per item.
- `word_frequency` (0002) is superseded but kept until FE-20.
- The French flag lists (`vulgar`, `name`, `artefact`, `teaching_hold`) need a reviewer.

## Appendix D. Candidate generation v2 (FE-7, as landed; for review)

**What it is.** The server half of §2.2: every source nominates on its own quota, ranked within
itself; the device scores and composes (D2). Nothing is deployed; the migrations are for review.

**Where it lives.**
- **Pure:** `_shared/feed_v2_select.ts`: `parseFeedRequestV2` (refuses unknown fields, an
  unconfigured language, malformed ids and bands; clamps every number and list; drops malformed
  entries), `allocateQuotas` (largest remainder, sums to `limit`), `newsSplit`, `sampleTopics`
  (seeded, affinity-weighted, positive only, never blocked), `adjacentNodes`,
  `banditExploreDomains`, `planRequest` (the SQL arguments), `assemble` (each quota from its own
  rows in source order, dedupe, `maxPerChannelInResponse`, unfilled slots along `fillOrder`,
  interest first; propensity = the share of the response a source held, summing to 1),
  `toFeedItemV2`, `newsItemV2`, `buildResponse`, `demandTopics`. v1 (`feed_select.ts`) is
  untouched until FE-20.
- **Function:** `feed/index.ts` takes `POST {"v": 2, …}`; a signed-in caller's `user_seen`
  replaces long `exclude` lists. It queues missing level versions and counts news demand
  anonymously, then answers the FE-0 response (`private, no-store`).
- **SQL** (`backend/migrations/0014_feed_candidates_v2.sql`): `feed_v2_eligible(p)` (ready;
  metadata ≤ 30 days old; language; embeddable, not age-restricted; target-language audio or native
  captions; band window with null bands allowed; variety in the language's `allowedVarieties` or
  untagged; not excluded; creator and topics not blocked; not seen within 30 days, never once
  completed), `feed_candidates_v2(p)` (one CTE per source: follows, starter, interest, adjacent,
  trending, fresh, explore, search, vocab; rows carry `topics`, the lex columns and the band's
  item and channel counts), `news_candidates_v2(p)` (country, interests and intl buckets, the
  learner's outlets first, each story with its level version when one exists),
  `videos.starter_band / learner_friendly / variety`, `user_feed_profile` (own row) with
  `upsert_user_feed_profile`, and the news, level-version, entitlement and verdict tables of
  `docs/backend-news-discover.md`. `0015_feed_v2_schedules.sql` schedules `level_versions` and the
  housekeeping.
- **Config:** `CONFIG.feedV2` (MARK: Candidates v2 (FE-7)): `sources` (interest 0.35, adjacent,
  trending, fresh and explore 0.10, search and vocab 0.05), `followShare` 0.30, `newsShareMax`
  0.15, `fillOrder`, `overFetchFactor` 3, `maxPerChannelInResponse` 3, `seenWindowDays` 30,
  `metadataMaxAgeDays` 30, `trialImpressions` 50, `freshHours` 72, `exploreMaxDomains` 3,
  `exploreKnownAffinity` 0.05, `interestSampleTopics` 8, the list caps; plus `newsTopicTree`,
  `newsSearch`, `levelVersions`, `entitlements`, `judgeLog`. `newsShareMax` and
  `exploreKnownAffinity` equal FE-1's v2 double, so the simulation and the server agree.

**Contract (additive, no version bump).** Request: optional `entitlement` (`guest|free|paid`,
absent = guest; the server verifies it and a claim can only lower what it grants). News item:
optional `news.image {url, credit, creditUrl, origin: search_result|stock|wikimedia, license}`.
The French fixtures carry both; `FeedWireV2.swift` decodes both (`FeedV2Request.entitlement`,
`FeedV2NewsSummary.image`). Outlet ids are now domains (`cnn.com`).

**Departures from the FE-7 text.**
- Quotas and assembly are in TypeScript and the SQL only ranks within each source; a row may be
  nominated by several sources and the first source in quota order with room keeps it (not
  "`distinct on (id)` keeping the best `source_score`", which would compare scores across sources).
- `explore`: the request carries bandit samples, not α + β, so "low evidence" reads as "no request
  affinity of magnitude ≥ `exploreKnownAffinity` on the domain or below it". Within an explored
  domain the source serves trial items (< 50 band impressions, seeded order) and items at or above
  the explored set's median smoothed completion.
- Followed outlets are served through `news` (their stories first in every bucket); `follows`
  covers channels and topic nodes. A followed channel outside the approved pool
  (`visibility = 'followers'`) is FE-22's.
- `packs` is always empty: the core-track order is FE-13's.
- News items are always the **shared level version** for every tier (the feed never makes a
  per-learner version); a paid learner's personal version is fetched from `rewrite` on open.

**Measured.** `bash backend/tools/pg-check/run_feed_v2_check.sh` (Postgres 17, French and `xx`):
eligibility rule by rule, each source, the news buckets, the level-version queue, demand, sources,
entitlements, grants; **`feed_candidates_v2` on 5,000 synthetic rows: p50 ≈ 59 ms, p95 ≈ 64 ms**
(acceptance ≤ 300 ms; local Docker, 20 requests with a full v2 plan). Node and Deno suites cover
the pure half (`tests/feed_v2_select_test.ts`), including `toFeedItemV2` and `newsItemV2` against
the FE-0 fixture items.

**FE-1.** No gate moves: the simulation runs the device on its own v2 double, which this package's
config now matches; FE-8 switches the stub to the wire. Defect 2 (creator repeats once the pool
runs dry) is helped by `maxPerChannelInResponse` and the server's seen window, and closed by FE-11.

**Open.**
- The owner's topic leftovers (health, places) and the five items in
  `docs/backend-news-discover.md` "Owner decisions".
- Perplexity parameters through OpenRouter (`search_domain_filter`, `search_recency_filter`,
  `return_images`, `search_results`) are not verified live; the code enforces the domain filter
  and the citation rule on the results either way.
- `user_feed_profile` has its table and RPC; the device mirror is FE-17's.

## Appendix E. The vocabulary model and comprehensibility (FE-6, as landed)

**Where it lives.**
- `Services/VocabularyModel.swift` (pure): `VocabularyModel` (per-lemma records keyed by the
  server's opaque lemma ids, the word-level proof rule, the band beliefs, the size estimate, the
  level gate, learning lemma ids, wins), `VocabularyPrior` (the level curve), `VocabularyBands`,
  `VocabularyEstimate`, `VocabularySnapshot` (one per recompose) and `FoundationLemmaBands`
  (reads FE-5's `FoundationLemmaBands.json`; absent until a lexicon is loaded).
- `Services/Comprehensibility.swift` (pure): coverage, f(c) on the support window shifted by τ,
  the §2.4 coverage class, the 8 December comprehension zone, `u_new`, `u_learning`, `u_core`,
  Learning(u,i), the beginner pre-teach pick and a stretch item's 1–3 path targets.
- `Models/ComprehensionContract.swift`: the types FE-10, FE-11 and FE-12 consume
  (`ComprehensionZone`, `CoverageClass`, `ComprehensionContext`, `ItemComprehension`,
  `PreTeachWord`, `VocabularyWins`, `VocabularyGateStatus`).
- `AppStore` (MARK: FE-6 Vocabulary model): `vocabularySnapshot(now:)`,
  `comprehensionContext(support:tolerance:coreBand:)`, `learningLemmaIds(now:)`,
  `vocabularyGate(for:)`, `vocabularyWins(now:)`, `recordWordTap`, `recordVocabularyAnswer`,
  `stampLemma(gapId:lemmaId:band:)`. Every graded answer on a gap with a lemma (`GapItem.lemmaId`
  and `frequencyBand`, new and decode-tolerant) is word evidence via one line in `recordReview`;
  a swipe review is a self-report. Persisted under `ff.vocabulary.v1` as
  `LanguageKeyed<VocabularyModel>`, cleared by a reset or another learner signing in.
- `FeedModel.lookedUpWord(form:on:lex:atSeconds:)`: a tap resolves the lemma from the item's own
  form map (no request), books one "unknown" observation and reports `word_tap` with the band and
  `knownBefore`.
- Tuning: `MARK: Vocabulary model and comprehensibility (FE-6)`.

**Decisions taken while building (for review).**
- **Owner decision of 8 December followed:** the model is an internal probability estimate used
  only to choose content. There is no "you understood N%" figure anywhere; the only win it backs
  is "words proven in graded practice" (`VocabularyWins`). Not tapping a word is never evidence:
  the model has no input for it.
- **Synced with the account (wave 2, owner, 8 December 2026: "everything is stored in the
  learner's account").** The model travels in the cloud snapshot (`ProgressSnapshot.vocabulary`,
  compacted), and two devices merge per lemma by observation time. It goes nowhere else: no
  event carries it, and feed requests still send only the ≤ 20 learning lemma ids. (Before
  wave 2 it was device-only.)
- **Bands move on graded samples only** (each answered lemma's latest outcome, X-Lex style; a
  correct recognition is guess-corrected). Taps and self-reports move only that lemma, never a
  band, and never prove it. The vocabulary gate opens only on graded evidence (tested).
- **Expected coverage instead of the binary "assumed known" cut.** c = Σ count·P(known) / Σ count.
  `assumedKnownBand` (contiguous bands at P ≥ 0.8) still exists for the frontier and the core band.
- **In-text belief.** A band's P(known) is a per-lemma average, but text draws a band's frequent
  end far more often. The model fits the level curve (logistic in log-rank) to the band beliefs and
  shifts each band by the curve's per-token minus per-lemma average (Zipf exponent
  `vocabTextZipfExponent`). Only band edges are used, never a rank. Without it, the gate below
  failed (A2 learners: 23% comfort, coverage error 0.05); with it, every run passes.
- **Prior from level:** the curve's midpoint is half the level's cumulative target (day one: a
  tenth of the first level's). A declared beginner is placed at A1, so gets the A1 prior: no
  declared-beginner flag is persisted.
- **A word's proof** mirrors the mastery rule (graded correct answers on two days, recognition and
  recall) and regresses after two graded misses in a row; it is then earned again from scratch.
- **Core band** is the device's frontier band unless the server's pack order passes one
  (`ComprehensionContext.coreBandOverride`).
- **A lexical profile is used whenever an item carries a well-formed one**, whatever the language
  config's `.lexicon` flag says: the server only sends profiles once its lexicon is loaded.

**FE-1 gate `G3·FE-6`** (asserted, `FeedSim/ComprehensibilityGateTests.swift`). After 12 graded
word checks per band and 30 watched items (taps only), pages of 12 ranked by the engine's
comprehensibility alone from the band-window pool: every A1–B1 archetype in French and `xx` gets
91.7–100% of its pages in its true comfort window and 0% below the floor (band level fit alone:
28–98%). Coverage error is 0.011–0.046 for placed learners; a day-one learner's is 0.17–0.31 (one
band spans ranks 1–500 while a beginner knows the top few dozen) and its pages still pass. The
feed-level G3 stays FE-10's: f(c) reaches the ranking through the scorer. The estimate converges
within 0.15 × the target in 40/40 seeds (French and `xx`), and its 80% interval covers the truth
in 75–78% of seeds.

**For later packages.**
- FE-8: give `FeedItem` its `lex`, call `lookedUpWord(form:on:lex:…)` from the subtitle tap, and
  stamp captured gaps with `stampLemma`.
- FE-10: `Comprehensibility.assess` per candidate (f, Learning, the "why" terms) on one
  `vocabularySnapshot` per recompose.
- FE-11: zones for the 55–60 / 25–30 mix; learn τ and pass it to `comprehensionContext`.
- FE-12 and FE-13: `snapshot.unprovenShare(of:)`, `coreBand`, `learningLemmaIds`; pack drills book
  through `recordVocabularyAnswer`.
- FE-18: `vocabularyGate(for:)`. The owner-gated `vocab_estimate` event would carry
  `vocabularyEstimate.bandKnown`.

**Open.**
- Graded samples are not random: pack words are chosen in frequency order, so the per-band estimate
  leans on what was taught. Calibration probes (random words per band) would remove the bias.
- `FoundationLemmaBands.json` does not exist until a lexicon is loaded and FE-5's stamping tool
  runs; until then foundation gaps carry no lemma and only stamped captures feed the model.
- The model is encoded on the main actor in the store's coalesced write; it stays small (8
  observations per lemma, compact keys), but a very large record may want the off-main path.

## Appendix F. The learning-slot planner and the flow controller (FE-12, as landed)

**Where it lives** (device, view-free, every constant in `Tuning`, MARK "Feed engine v1 —
learning planner and flow (FE-12)"):
- `Services/ConceptTargets.swift`: one target per concept the planner may aim at, with
  `AppStore.feedConceptTargets(now:extraGapSignals:)` as the store adapter.
  - **The engine leads along the concept map.** A concept no answer has touched yet, at or
    below the learner's level, is a `frontier` target (a level-implied unknown) before any
    evidence exists. The next band's concept is a weaker one (`feedLVNextBandFactor`) once
    its prerequisites hold.
  - Concepts in play are `nearMastery`, `lapsed`, `weak` or `learning`.
  - **Proven gaps add weight on top** (`gapWeight`): errors in the last
    `feedLVProvenGapWindowDays` days, plus `extraGapSignals`, the input the speaking engine's
    "how do I say" concept signals will use.
  - Missing proof kinds are read from `MasteryRule.missingProof`, never re-implemented.
    `recallAllowedToday` means a recognition landed on an earlier day.
  - No material, no target.
- `Services/LearningSlotPlanner.swift`:
  - `LearningCardCandidate`, with `from(_ FeedItem)` adapters for micro lessons, typed recall,
    meaning checks, Say it, scenes and speaking prompts. Kinds for packs, the review stack and
    comprehension checks are ready for FE-13 and the check service.
  - `value(…)` is §2.7's LV(k), plus these terms:
    - a small `feedLVServesProof` for in-play concepts when the card's main purpose is a
      missing proof kind;
    - `feedLVExtraProofKind` per further kind booked at once, so typed recall (recall and a
      productive use) beats a scene when both are missing;
    - the flow bias: `feedLVEaseHard` and `feedLVStretchTeach`.
  - `pick(…)` hard rules:
    - one card per concept a session, unless nothing else is left;
    - no recall check before a later day than the first recognition;
    - ties go to the card that teaches or proves more (`LearningCardKind.tieRank`), then
      the id.
  - The planner never writes evidence.
- `Services/FeedFlow.swift`:
  - **the session mix**, `sessionMix(level:dose:context:)`: learning cards are 0.20 at A1,
    0.19, 0.18, 0.17, 0.16, and 0.15 at C2. Stretch is 0.27. Comfort and pure taste picks
    take the rest, 0.53 to 0.58;
  - the dose (down after 2 learning cards scrolled past, up after 3 answered), bounded to
    ±`feedMixLearningShareMaxShift` (0.02), and never below `feedMixLearningShareFloor`;
  - the context tilt (`FeedContextSignals`: hour, place type, just after a lesson, Chill/Push).
    It moves stretch toward comfort and never touches the learning share;
  - the zone protocol `FeedZoneEstimating`, with the stub `FeedLevelZoneEstimator` (the stated
    level against the learner's: at or below is comfort, one above is stretch, two or more
    above is hard, no level is unknown, which counts as a taste pick);
  - `FeedFlowState`, the 85% controller;
  - the comprehension-check policy `shouldOfferCheck`;
  - the per-swipe tail adjustments `easeTail` and `slipStretch`;
  - the repairs `repairInserts` and `repairSpacing`;
  - `FeedSlotPlan`, which the composer reads;
  - `FeedComprehensionCheckSource`, whose stub `.none` stays until the check service exists.
- `FeedRanker.compose(…, plan:)`: a new trailing parameter that defaults to nil, so the pass-2
  cadences still run without a plan.
  - With a plan, a learning slot opens whenever learning cards fall behind the mix's share of
    every card, rounded to the nearest card. The planner fills it from every learning pool,
    unseen cards first. Progress cards keep their own cadence in the slots it leaves.
  - Each content slot asks for a zone: comfort while easing, stretch when cruising or behind
    its share, otherwise comfort. The zone relaxes first (exact, then neighbouring, then
    any), all before the kind run relaxes.
  - `FeedCadence` gains `learningCards`, `stretchCards` and `planner`.
- `FeedModel`: every page is composed with a plan (`slotPlan(now:)`), and micro lessons
  include the frontier after the proving targets.
  - When a card leaves, the controller books the outcome. A content card: its zone, a fast
    skip, a hard card (`feedFlowHardWordTaps` word taps or more) and the watched fraction. A
    graded answer: right or wrong (Say it is unscored, so it is never an outcome). A learning
    card answered or scrolled past: the dose.
  - On an ease-off, the unlocked tail changes at once. The card now on screen and
    `feedFlowLockedAhead` (1) cards after it never move. Stretch or harder content in the next
    `feedFlowEaseCards` (3) cards is swapped for later comfort cards, keeping creator spacing,
    and goes back to the pool when there is none. Demanding learning cards (teaching,
    production, typed recall) swap with later easy ones.
  - When the learner is cruising, a stretch card is slipped into the next
    `feedFlowCruiseStretchWithin` cards.
  - Inputs, all settable: `contextSignals`, `zoneEstimator` (nil means the stub) and
    `comprehensionChecks`. `flowState` and `flowWindows` can be read, for measurement.

**The two FE-1 defects, fixed.**
1. **"Not interested" stranded learning cards.** `pruneUpcoming` now runs `repairTail`. Upcoming
   inserts that no longer follow a content card, or that would exceed `feedMaxInsertShare`,
   leave the feed (a micro lesson goes back to its pool). Content cards that close up within
   the creator spacing are swapped or returned to the pool. The composer's counters are
   recounted from the feed. An unplayable clip (`drop`) and an eased-off card go through the
   same repair.
2. **Creator spacing relaxed once the unseen pool ran dry.** `nextIndex` no longer falls back to
   "the best-ranked whatever its creator".
   - A seen card never breaks the spacing, except as the very first card of an otherwise
     empty feed.
   - A fresh card breaks it only on a feed's first page whose fresh cards all come from one
     creator (a one-outlet fallback).
   - Any other page ends early, and the next fetch brings other creators.
   - The wave-1 test that showed a cached page of two curated stories from the same outlet
     now caches one story and two videos.

**FE-1 gates** (`FeedSimulationTests`; the thresholds are test constants).
- **G2, learning share within ±0.05 of the level target, is asserted.** The targets follow the
  owner-approved 8 December mix (0.20 at A1 down to 0.15 at C2), which supersedes §2.5's table
  of 0.25 down to 0.15. Fast suite: worst deviation 0.03, mean share 18.6%. 60 days: worst
  0.04, mean 18.5%.
- **G1 and G6 are asserted in the long suite too**, their FE-11 markers removed. Over 60 days,
  the lowest media share was 71.8% (the wave-1 baseline was 69.2%). There were 0 creator
  repeats within 4 (the wave-1 baseline had 81).
- New flow gates:
  - **G14 (asserted)**: content cards in ease-off windows that are stretch or harder must be
    at most 5%. Fast suite: 2 of 940. 60 days: 173 of 18,509.
  - **G15 (asserted)**: at least 90% of cruising moments, when a stretch card is in the tail,
    get one within 3 cards. Fast suite: 86 of 87. 60 days: 1,482 of 1,515.
  - **G16 (asserted)**: comprehension checks are at most 2 a session and at most 10% of
    content, never after a fast skip, and favour stretch. The sim plugs in a synthetic check
    source (tokens only). Fast suite: 1.0% of content, 0 after a skip, 2.3% per watched
    stretch item against 1.3% per comfort item. 60 days: 1.0%, 0 after a skip, 4.2% against
    1.1%.
  - **G17 (pending until FE-10)**: session success within 0.85 ± 0.10 for every French
    archetype. Fast suite: mean 81.5%, range 71–88%. 60 days: mean 80.5%, range 71–90%.
    Content success is bounded by comprehensibility, which the scorer brings.
- G7 still passes (proven on day 1). The near-mastery set-up's recognition was the day before.
- The sim counts Talk and Text scenes as learning cards, as the engine does.

**Decisions taken while building (for review).**
- The learning share follows the 8 December mix, not §2.5's (owner decision 3 is superseded).
- **The dose is bounded at ±0.02** around the level's share, so a session stays within the
  gate. It still never reaches zero.
- **Recall waits for a later day than the first recognition** (§2.7). As a result, a recall
  card no longer appears on the day a concept is first recognized. The wave-1 tests were
  moved to the next day.
- **One card per concept a session.** For a never-met concept, the micro lesson teaches it and
  its meaning check waits for another session. A test that needs the meaning check now hides
  micro lessons and prompts.
- **A comprehension check replaces the next unlocked learning card**, so it counts toward the
  share. It is never placed right before another insert, never in a session's first
  `feedCheckMinGapCards` content cards, never while easing, and never on a hard item.
- **Ease-off lasts until the eased cards have gone by** (`FeedFlowState.easeSpan`: the card on
  screen, the locked card, then the 3 eased ones). Answers do not count down; cards leaving do.

**Open.**
- **Zones.** In the v1-compatibility sim most videos carry no level, so the stub has no zone
  for them and they count as taste picks. The FE-6 adapter (`ComprehensionZone` to
  `FeedSlotZone`) is a few lines, and is to be added when FE-6 is committed. Until then the
  stretch share is only delivered where items carry a level (news, the v2 double).
- **Packs and the review stack** have candidate kinds and value terms but no cards (FE-13).
  `LearningPlannerProfile.unprovenShare` is nil until FE-13 wires FE-6's snapshot.
- **Comprehension checks** have their policy, their insertion and their share accounting, but
  no service yet.
- **Context inputs** are taken, not gathered. The app sets `FeedModel.contextSignals` once
  place and motion permissions exist. The hour defaults to the clock's.
- The old per-kind cadences (`feedQuickCheckEvery`, `feedSpeakPromptEvery`,
  `feedMicroLessonEvery`, `feedSceneEvery`) only run without a plan. FE-20 removes them after
  one release.

## Appendix G. Wave 2 integration (as landed, 8 December 2026)

**Wiring.** FE-6's zones reach FE-12 through `FeedComprehensionZoneEstimator` (FeedFlow.swift):
an item with a lexical profile gets `Comprehensibility.assess`'s zone (harder → hard), the rest
the level stub. `FeedModel.lexProfiles` (item id → wire profile) switches it on; it stays empty
until FE-8 threads `lex` from the v2 wire. Comprehension-check cards from the lesson library use
the id `ccheck:<content id>:<level>` (`FeedFlow.comprehensionCheckIdPrefix`), apart from the
meaning check's `check:<gap id>`, and are never put back into the micro-lesson pool when the feed
drops them (a check without its clip would ask about something the learner has not seen).
`lessons` and `lesson_starter` are registered in `backend/supabase/config.toml` (verify_jwt off,
both authorise in code). Migrations stay 0014 (FE-7), 0015 (FE-7 schedules), 0016 (lesson
library); 0016 re-declares the run-log job check as 0014's list plus `lesson_starter`.

**FE-1 fast suite after wave 2** (French, seed 1; wave-1 numbers in brackets).

| Metric | After wave 2 |
|---|---|
| Media share | min 74.4%, mean 80.3% (71.8%, 72.0%) |
| Learning share | mean 18.6% (26.6%); A1 20.5% / A2 18.4% / B1 18.4% against 20 / 19 / 18% |
| Zones the flow controller sees (level stub) | comfort 3.4%, stretch 16.6%, hard 0%, unknown 80.1% |
| Session success (85% rule) | mean 81.5%, range 71–88% |
| Comfort window, A1–B1 videos | 29.1%, 28.7% below the floor (28.9%, 27.7%) |
| Diversity | 14.7 nodes per 20, worst Gini 0.33 (G6), 0 creator repeats within 4 |
| Mastery | 17 concepts newly proven, proving cards 107/43 (26, 302/133) |
| `xx` | 100% media, 0 empty sessions, 0 concept cards, comfort 34.7% |

**Preview: FE-6 zones on today's ranking** (one run, the catalogue's profiles handed to the model;
not kept). A1–B1 comfort 52.5% and 8.1% below the floor, fast skips 20.8% (39.1%), but content is
23% comfort / 66% stretch / 11% hard, so the ease-off finds no comfort card: G14 fails (1,489 of
1,556 eased cards above comfort) and G2 drifts (worst 0.09). FE-8 should fill `lexProfiles` only
together with FE-10's ranking by f(c).

## Appendix H. The pool client and FeedItem v2 (FE-8, as landed, 8 December 2026)

**Where it lives** (device, view-free, constants in `Tuning`, MARK "Feed backend (FE-8)").
- `Services/PoolFeedService.swift`:
  - `PoolFeedRequests.request(_:)` builds the v2 request from `PoolFeedInputs` (language pair,
    level, taste, ≤ 20 learning lemma ids, follows, held and seen ids as `exclude`, entitlement,
    country, seed). Taste goes in as the tree's domains until taste v2 fills `PoolTasteHints`
    (FE-9's `TasteRequestHints`, copied field by field). Creator names never leave the device; only
    well-formed ids are sent. `AppStore.poolFeedInputs(…)` is the store adapter.
  - `PoolFeedDecoding` decodes the answer and maps each item onto `FeedItem`: unknown kinds,
    another language, bad video ids, a Short/clip flag contradicting the kind, a window outside the
    video, a summary without an https original are dropped one by one (`PoolPageInfo.droppedItems`).
  - `PoolFeedService.poolFirst` is the source: **pool → direct YouTube path
    (`feedDirectYouTubeFallback`) → curated stand-ins.** A failure, a timeout
    (`feedPoolRequestTimeoutSeconds` 4), an answer for another request or language, or an empty
    first page opens a circuit for `feedPoolRetryAfterSeconds` (300), so an undeployed backend
    costs one request. `FeedSources.live` uses it.
- `Models/FeedItem.swift`: `FeedItem` gains `topics`, `lex`, `priors`, `origin`,
  `levelIsEstimate`, `starterBand`, `sensitive`, `channelId`, `learnerFriendly`, `newsCredit`,
  `isMusicTagged`, all optional. `FeedSource.groupKey`: a summary's creator stays "Okiri" (never
  the outlet) but spacing and "not interested" key it by `outlet:<id>`, so turning one outlet down
  never mutes every summary.
- `Models/FeedItemV2.swift`: `FeedContentType` (video, music, news; music = YouTube category 10 or
  the tree's music domain, with a small "Music" label), `FeedFollowHandle` (channel, outlet, topic
  handles a card offers; FE-22 keeps the list), `FeedNewsCredit` ("Okiri summary · <outlet> ·
  <source's date>", no date when absent; the outlet's own photo credited "Image: <outlet>").
- `Services/NewsRewriteClient.swift`: opening a summary. Every card carries the shared level
  version; only a **paid** learner asks `rewrite` for a personal version (tailored to their weak
  concepts), and anything but a matching answer within `feedPersonalRewriteTimeoutSeconds` opens
  the shared version. No purchase flow exists yet, so `AppStore.feedEntitlement` is guest or free.
- `FeedCache`: the v2 fields ride in `CachedFeedCard.v2`, each field decoded on its own, so the
  first card after a relaunch is a full pool card.
- `FeedModel`: builds the pool request on every fetch; refetches below `feedCandidateRefetchBelow`
  (30) after a pool page; `prepareClip` keeps a server window and still fetches subtitles (D4);
  `feed_request` reports `fallback: pool` with the server's counts; impressions carry
  `source`/`sourceScore`/`propensity`; `capturedWord(_:form:onItemId:)` stamps a captured gap's
  lemma (`AppStore.stampLemma`) from the card's form map.
- Views: the news card prints the summary credit line, "≈" for an estimated level and the image
  credit; the reader shows the same credit and image credit; video cards show the "Music" label;
  a subtitle tap calls `lookedUpWord(form:on:lex:atSeconds:)` and a saved word stamps its gap.

**Appendix G followed.** `FeedModel.lexProfiles` is filled from pool cards only when
`fillsLexProfiles` (`Tuning.feedLexZonesEnabled`, false) is on. FE-10 turns it on with its
ranking by f(c). Word taps use the card's own `lex` either way.

**FE-1.** The v2 double now speaks the wire (`FeedSim/SimWireBridge.swift`): each page is written
as a `FeedV2Response`, decoded and mapped by `PoolFeedDecoding`, with 0 items dropped. Every gate
that was asserted still passes (G1 74.4%, G2 worst 0.03, G6 0 repeats, G14 3/864, G15 89/89,
G16 1.4%). The gate list has no FE-8 gate; the acceptance is the real decoder in the loop.

**Open.**
- The cards' follow buttons and the follow list itself are FE-22's; `followHandles(in:)` is ready.
- `domainSamples`, `searchTopics`, `profileTopics` and `follows` are empty until FE-9, FE-16,
  FE-17 and FE-22 fill `PoolFeedInputs`.
- A paid tier on the device (the purchase flow) switches personal rewrites on; nothing else changes.
- Nothing is deployed: the pool answers only once migrations 0014–0015 and the `feed` function are.

## Appendix (FE-9). Taste v2, as landed (8 December 2026)

**Where it lives** (device, view-free; Tuning `MARK: Feed engine v1 — taste (FE-9)`):
- `Models/TasteContract.swift`: the interface FE-10, FE-11, FE-8 and FE-22 build against.
  `TasteItemFeatures` (nodes, creator or outlet key, follow keys, format, the music tag; from a
  `FeedItem` or a `FeedV2Item`), `TasteReadContext` (follows and profile priors, passed in),
  `TasteFitClass` (FE-6 coverage class or FE-12 zone), `TasteScore` (long-term, session,
  profile, combined, creator, format, music, followed, near-blocked, domain, evidence),
  `TasteMusicProfile`, `TasteSessionState`, `TasteRequestHints`, and the protocol
  `TasteScoring`. `TasteMusic` tags music: YouTube category 10 or a node of the music domain
  (found through its `FeedTopic`, never a slug); only videos are music.
- `Models/FeedTaste.swift`: `FeedSignal` gains `shared`, `rewatched(loops)`, `read(fraction)`,
  `tooHard`, `tooEasy`, `translateToggled(on)`, `learningCardSkipped/Answered(kind)`,
  `followed`, `unfollowed`; `lookedUpWord` is a difficulty signal now, never taste (also in the
  level-1 view, whose other inputs are unchanged: the new signals teach taste v2 only).
  `FeedTaste` keeps the level-1 view (the bars, today's ranker) and adds node
  evidence, creator, format and artist affinity, music engagement, the domain bandit, τ, the
  learner's usual dwell per kind and the recent "not interested" marks. `TasteEffect` is design
  §7.1's table plus §2.6's disentangling. Codable, tolerant, per language (`LanguageKeyed`);
  `merged(with:)` is the account mirror's merge (newest entry wins).
- `Models/FeedSession.swift`: the session layer (halves per `feedSessionHalfLifeCards`, resets
  after `feedSessionIdleResetMinutes`), bored and struggle detectors.
- `Services/TasteSnapshot.swift`: one read per recompose (`TasteScoring`): the back-off read
  with the follow floor, Cr = 1 while followed, the Beta(1 + s·p, 1 + s·(1 − p)) bandit with
  Thompson samples, low evidence, the level-1 view for an item no loaded node resolves (no
  tree on the device, or an unknown domain), and `requestHints` (≤ 20 merged nodes with up to
  `tasteMusicGenreRequestSlots` places kept for liked genres, domain samples by slug, blocked
  ids, genre and artist hints, the music share).
- `FeedModel` (MARK "Taste v2 (FE-9)"): every signal goes through taste v2 and the session with
  the card's zone; a news card's dwell is a read; window loops and caption lines gone back to
  (`replayedLine(on:)`, for the universal "tap a line" control) are replays; heavy word taps,
  difficulty answers and the translation toggle move τ only; learning cards answered or
  scrolled past teach format taste; `shared` is a taste signal; `tasteSnapshot(now:)` (FE-10
  reads it) and `tasteRequestHints(now:using:)`, which every pool request now carries as
  FE-8's `PoolTasteHints` once the tree is loaded (seeded draw); reset clears
  taste v2 and the session. `tasteTree` and `tasteContext` are settable (FE-22 and FE-17 fill
  the context).

**Departures from the FE-9 text (for review).**
- **Node affinity is an evidence mean, not a running sum.** Each node keeps the topic deltas and
  the impressions behind them; an impression is written net of the learner's own mean delta
  per impression for that kind, and the affinity is `tasteNodeMeanScale` × the shrunk mean
  (`tasteNodeEvidenceShrink`). The write rule (node and half on the parent, never siblings),
  the back-off read and lazy decay are as planned. With plain sums every node the learner was
  shown went positive (completions and likes are mostly positive), and the component gate
  measured recall at chance.
- **Dwell is read against the learner's usual dwell** per kind (`tasteDwellBaselineRate`), so
  someone who finishes everything does not "like" everything.
- **Music appetite** is music cards' engagement against the learner's mean (conservatively
  shrunk); **how much music** is the prior share (`tasteMusicSharePrior`) doubled per half
  point of appetite, kept in `tasteMusicShareRange`. Genres are the music nodes; artists are
  the creators of music items.
- Constant names that other packages own are not reused (`tasteFollowTopicFloor` stands for
  FE-22's `feedFollowAffinityFloor`, `tasteBanditLowEvidence` for `feedBanditLowEvidence`).

**FE-1.** New asserted component gate **G4·FE-9** (`FeedSim/TasteRecallGateTests.swift`): the
FE-1 learners scroll 5 sessions × 30 cards picked by taste v2 alone (with exploration slots and
a bandit draw on `TasteScore.evidence`) from a v2 server double built from the engine's own
request hints, restricted to items they can follow. Fast suite, seed 1, French and `xx`: recall
of the true top-3 level-2 nodes from session 3 **16.2%** (level-1 view 5.6%, wave-1 baseline
5.4%, inventory ceiling 45.2%); session 1 cards 1–15 7.0% (2.0%); true top-3 nodes in the
engine's 10 highest nodes 46.7% (level-1 view 33.3%, chance 13.9%). The plan's absolute G4
thresholds (0.5 by card 15, 0.6 from session 3) are reported as `G4·FE-9 abs`, pending FE-15:
in this world they are bounded by the inventory and, in session 1, by the cold start. The
feed-level G4's marker moves to FE-11 (exploration slots, per-swipe re-rank).

**Open.**
- Artist hints have no wire field: genres reach the server through `topics`; `musicArtists`
  waits for an optional request field and server support (a contract addition, no bump).
- The account mirror (`user_feed_profile`) is FE-17's; `merged(with:)` is ready.
- `replayedLine(on:)` waits for the caption "go back to this line" control (wave 4).
- Music profile in the simulation is reported, not asserted: the music lover truly likes two of
  six music nodes, so the music type's appetite depends on which music a session showed.

## Appendix (FE-22). Follows, as landed (8 December 2026)

**What.** Learners follow YouTube channels (which covers artists), news outlets (their domains, as
search results cite them) and topic nodes. Follows are Okiri's own private list, keyed by user and
target language, never a YouTube subscription.

**Backend** (`CONFIG.follows`, MARK "Follows (FE-22)").
- **Migration `0018_follows.sql`** (for review; checked on Postgres 17 by
  `backend/tools/pg-check/run_follows_check.sh`, French and `xx`, applied twice):
  - `user_follows (user_id, language, kind, ref, label, created_at, updated_at, removed_at)`, own-row
    RLS (select, delete), refs checked per kind; an unfollow is a tombstone (`removed_at`);
  - `apply_user_follows(...)`: the `follows` function's write: newest change wins, an unfollow wins a
    tie, expired tombstones go, and a newly followed channel the pool does not know is proposed as
    `pending` (`discovered_via = 'follow'`);
  - `channels.follower_count` (trigger; distinct learners, across languages); the review queue is
    ordered by followers first;
  - `videos.visibility` (`all` | `followers`): uploads polled from a followed, unapproved channel are
    for its followers only (trigger), opened to everyone when the owner approves the channel; the
    client read policy, the v1 `feed_candidates` and `search_pool` serve `all` only;
    `feed_v2_eligible` serves follower-only items only to requests that follow the channel;
  - `followed_channels` (view), polled by `ingest` after the approved channels
    (`maxFollowedChannelsPerRun`);
  - `channel_language_links` (owner-curated creator → target-language channel);
  - `feed_candidates_v2`'s `follows` source is round-robin across followed entities (each channel,
    each followed node), newest first, scored 1/round so the order survives the join
    (`orderFollowRows`);
  - `news_demand_top('outlet')` also counts followed outlets (one hit per follower per day of the
    window), so news search narrows to them as domain filters without a recent request.
  - FE-7's own check still passes with 0018 on top (`feed_candidates_v2` latency at parity).
- **Function `follows`** (signed-in only; guests keep follows on the device): `sync` (push changes,
  answer the whole list with live tombstones, refuse past `maxPerLanguage`) and `check` (is a channel
  in this target language, another language's creator with a linked channel and topics, unavailable,
  or unknown). Pure half: `_shared/follows.ts`. Shared wire fixture:
  `tests/fixtures/follows/sync_v1.json` (byte-identical in `ios/OkiriTests/Fixtures/follows/`).
- **`feed`**: a signed-in caller's stored follows join the request's (blocked ones stay out).

**Device** (Tuning MARK "Follows (FE-22)").
- `Models/FollowList.swift` (pure): follow, unfollow (tombstone), the limit, merge (newest wins,
  unfollow wins a tie, order-independent), `applyAccount`, compaction, `wireFollows`, taste's
  `followedCreators`/`followedTopics`, `follows(item, tree:)` (channel, outlet, or a followed node or
  ancestor).
- `Services/FollowSync.swift`: the wire, `FollowSheetPlan` (other-language channels: the linked
  channel or the topics), the transport, and `FollowStore` (observable, persisted per language under
  `ff.follows.v1`, debounced push, pull when due, reset with the record). `AppStore.follows`.
- `Services/FollowShare.swift`: the composer rule. A slot is a follow slot while followed content is
  below `feedFollowShare` (0.30) of content; other slots prefer what is not followed; a followed item
  may fill a slot nothing else can only up to `feedFollowShareMax` (0.6). Creator spacing, the kind
  run, the news share and the domain window apply as to any card. Wired into `FeedRanker.compose`
  (`follows:` parameter).
- `FeedModel` (MARK "Follows (FE-22)"): `follow`/`unfollow` (telemetry `follow`/`unfollow`; FE-9's
  `followed`/`unfollowed` taste signal for the card's own creator), taste context filled from the
  list on every compose and request (Cr = 1, the topic floor; gone at once on unfollow), every pool
  request carries `follows`, "Not interested" on a followed creator sets `unfollowAsk` and waits for
  `answerUnfollowAsk`, a pull when the feed opens.
- Views (`Views/FollowViews.swift`): Follow rows in a card's details sheet (the ⋯ button), with the
  channel check and the other-language offer; "Following" with Unfollow in Feed preferences (Profile
  and the feed's settings sheet); the "Unfollow?" dialog.

**FE-1.** G10 is asserted: learners' follow intents become follows through `FeedModel.follow`; the
heavy follower (archetype 9) follows, after a session, the creators it completed and truly likes
most, up to five. Sim videos carry channel ids on the wire (`SimFollows`). The share is measured over
sessions that begin with follows and at least `ceil(0.3 × cards)` followed cards the engine could
serve (`FeedModel.followSupply`). Fast suite, seed 1: heavy follower day 2, 10 of 31 content cards
from follows (32.3%, within ±0.05 of 0.30); by day 3 the five follows' servable items are nearly used
up, so that session does not qualify. Measured on one session in the fast suite; the long suite has
more.

**Open.**
- G17 (pending FE-11) reads 83.5%–96.6% with this package against 83.5%–94.7% with the sim's wire
  channel ids removed: carrying channel ids (taste keys creators by channel, as on a live pool page)
  moves one placed archetype's session success above 95%. It is not the heavy follower (84.6–93.9%
  per session). FE-11 should re-check G17 with channel ids on the wire.
- `feedFollowDomainWeight` (followed items at half weight in the domain cap) is not built: the
  domain window counts them fully. FE-11's composer owns the window.
- Topic follows outside the "why" line and search (FE-16), and the "More like this? · Follow" ask
  (FE-23) use `FeedModel.follow(_:surface:)`.
- Migration 0018 redefines three 0014 functions; a later change to them must start from 0018.

## Appendix (FE-10). The value-model scorer, as landed (8 December 2026)

**Where it lives** (device, view-free; constants in `Tuning`, MARK "Feed engine v1 — value model
(FE-10)").
- `Services/FeedScorer.swift` (pure): `FeedScorer`, built once per compose from `FeedScoringInputs`
  (FE-9's `TasteScoring` snapshot, FE-6's `VocabularySnapshot` and `ComprehensionContext`, the
  pool cards' lexical profiles, the coefficients, the flow's session success).
  - `predict` gives P̂c, P̂l, P̂s, P̂sh, P̂k, P̂n (§2.4 item 4) from the server's band priors, shrunk
    toward the device's per-kind defaults by evidence (n / (n + `feedPriorShrinkEvidence`)), plus
    P̂hard (below).
  - `value` gives V with every term named (`FeedValueTerm`): engagement, the part of it taste adds,
    learning (and its comprehension, reinforcement and core-word parts), freshness, exploration
    (FE-11's slots pass `explorationSlot`), the target-audio bonus (direct-path fallback cards only)
    and the load. An item the learner cannot follow (f = 0) has no learning value at all.
  - `reason` picks the largest term among topic (adjacent when the server nominated it as
    adjacent), easy win, words being learned, core words and freshness; when nothing stands out,
    the card's origin (news preference bucket, trending at the learner's level, stretch, at level).
  - `FeedValueZoneEstimator`: the zone the composer and the flow controller read, from the same
    snapshot and context as the scorer.
- `Services/RankerConfig.swift`: `RankerConfig.tuning` (the device default) and
  `RankerConfigOverride` (the server's `ranker_config`, FE-19): tolerant decoding, non-finite
  values ignored, weights clamped to 0…10, logit coefficients to 0…5, source biases to −2…2,
  unknown sources dropped.
- `FeedRanker`: `baseScore` delegates to the scorer; `compose` builds one scorer per page. The
  per-candidate exploration roll is gone (FE-11's slots replace it); a seeded jitter only breaks
  near-ties. `FeedReason` gains `adjacent`, `easyWin`, `wordsYoureLearning`, `coreWords`,
  `trendingAtLevel` and `newsPreference`. `FeedRankContext.scoring` carries the inputs (nil: the
  level-1 taste and the level prior). `FeedCadence.recentTopics` is new.
- `FeedModel`: `scoringInputs(now:)` per compose; one comprehension basis per compose (the store's
  snapshot, or another language's level prior), shifted by the τ taste v2 learns; the zone estimate
  reads the same basis until the next compose; `rankerConfig` (Tuning until FE-19);
  `flowZone(for:)` for measurement. `Tuning.feedLexZonesEnabled` is now on (Appendix G).

**Decisions taken while building (for review).**
- **Zones are read relative to the support tier.** The 8 December thresholds (comfort about 95%+,
  stretch 85–95%) are for target-language-only viewing. A tier whose comfortable window starts
  lower (dual subtitles, native on tap) moves both thresholds down by the same amount: at A1 with
  dual subtitles comfort is about 83%+ and stretch 73–83%; at A2 about 91%+ and 81–91%; at B1+
  unchanged. Without it a subtitled beginner had no comfort content at all, the ease-off found
  nothing to swap in (G14 failed, 140 of 306 eased cards above comfort) and the learning share
  drifted (G2). `feedZoneSupportShiftShare` (1.0) turns it down.
- **The load term (the 85% rule).** A card holding many words the learner likely does not know
  draws many word taps, a "hard" card the flow controller books as a failure, even at a good token
  coverage. P̂hard is a logistic in the expected unknown word *types* (Σ 1 − P(known), names
  known); V loses w_load · |P̂hard − budget|. The budget is 0.12, moved by 3 × (the session's
  success − 85%) at each compose, within 0…0.4: a learner who struggles gets lighter items, one who
  cruises denser ones. Its midpoint (20 types) and slope assume about one tap per 8 unknown types;
  FE-3's dashboard recalibrates them through the override.
- **Until FE-11's composer, three guards keep the page balanced:** what the learner cannot follow
  (FE-6's ineligible class) waits behind the rest and comes back only to avoid a short page, unless
  "Stretch me" is on; news is held to 25% of a page while enough other cards are left (summaries
  are written at the learner's level, so the scorer rates them highly: without it news reached 44%
  of one learner's content); a level-1 domain holding half of the last 12 content cards waits
  (taste v2 at β_aff = 2 otherwise ran one domain for 30 cards). They relax in a fixed order — the
  zone, then the news share, then the domain share, then the kind run; creator spacing never.
  Followed creators, outlets and topics (FE-22's guaranteed share) are exempt from the news and
  domain guards; §2.5's half weight for followed items in the domain cap is FE-11's.
- **The FE-1 gates run on the pool's path** (`FeedSimulationTests.gateMode = .v2Quotas`): the app
  asks the pool first since FE-8, and the direct path carries no lexical profiles, so no scorer
  could move G3 there. The v2 double now ships each item's lexical profile through the wire
  (`SimWireBridge`), and the sim records each card's zone as the engine estimated it
  (`FeedModel.flowZone`). The long suite's reference run is now the direct path.

**FE-1, fast suite** (French, seed 1, pool path; the wave-2 numbers on the direct path in brackets).

| Metric | FE-10 |
|---|---|
| A1–B1 comfort window (video impressions) | **61.8%** (28.7%); below the floor **0.0%** (28.2%) |
| Too hard (true f < 0.3), all learners | 0.4% (33.4%) |
| Zones the flow controller sees | comfort 73.5%, stretch 26.3%, hard 0.2% (stub: 4.2 / 17.2 / 0, 78.6% unknown) |
| Session mix (all cards) | about 59.5% comfort, 21.3% stretch, 19.0% learning (owner: 55–60 / 25–30 / 15–20) |
| Session success (85% rule) | mean **88.3%** (82.1%); placed learners 83.5–96.6%; the true beginner 67.2% |
| Learning share | mean 19.0%; A1 21.4 / A2 18.8 / B1 18.4% against 20 / 19 / 18% (G2 worst 0.03) |
| Media share | min 74.4%, mean 80.3% (74.4%, 80.9%) |
| News share of content | 22.7% all, 19.5% B1/B2 |
| Diversity | 12.4 nodes per 20, worst Gini 0.35, longest domain run 6, 0 creator repeats within 4 |
| Fast skips | 16.9% (39.9% wave 1) |
| `xx` | 100% media, 0 empty sessions, 0 concept cards, comfort 51.4% |

**Gates.**
- **G3a (new, asserted): FE-10's acceptance.** A1–B1 comfort ≥ the wave-1 baseline + 20 points,
  ≤ 5% below the floor in every run, media share kept: 61.8% against 28.9%, 0.0%, 74.4%.
- **G3 moves to FE-13.** Every A1–B1 learner at ≥ 75% needs the estimate calibrated: the sim's
  learners give it taps only (never evidence that a word is known), so a learner who knows more
  than their level's prior gets items that are "easy" for them (above the window), and one who
  knows less (the true beginner, about 60 words, placed at A1) gets items that are hard. FE-6's
  own gate shows graded word checks close it (91.7–100% of pages in the comfort window); FE-13's
  packs produce them. Lowest today: 40.8%.
- **G17 is split.** G17 (placed learners) is pending FE-11: 83.5–96.6%, the top edge crossed on
  some seeds by learners the estimate underrates (FE-11's per-swipe recompose lets the budget and τ
  act within a page; FE-13 calibrates). G17b (the true beginner, 67.2%) is pending FE-15: the band
  window holds nothing a 60-word learner follows comfortably.
- G1, G2, G6, G7, G10, G12, G14 (10 of 365 eased cards above comfort), G15 (206/207) and G16 still pass.
- G13 (report only): 200 candidates compose in 9 ms in the loaded debug harness (7.5 ms before);
  FE-11 asserts ≤ 5 ms in release.

**Open.**
- G10 is FE-22's. On the pool path it failed while FE-10's news and domain guards held followed
  items back (shares 12.8–30.8%); with followed items exempt it passes (32.3%, one measured session).
- The load term's constants are assumptions until FE-3's dashboard has word-tap rates.
- FE-11 replaces the three page guards with §2.5's rules and moves the budget and τ to every swipe.
- Telemetry does not yet carry the value terms per impression (`sourceScore` is the server's); a
  `feed_card_view` field for V and the winning term is a contract addition for FE-19.

## Appendix (FE-13, FE-18). Micro packs and vocabulary in level-up, as landed (8 December 2026)

**Departure from the FE-13 text (owner, 8 December: "lessons are generated, not hand-built").**
There is no `Resources/MicroPacks.json`, no `pack_lemmas` table and no pack validator: a pack's
words come from the server lexicon and its content from the shared lesson library.

**The core-words track (backend, `_shared/core_packs.ts`, `CONFIG.corePacks`).**
- The track is the lexicon's teaching order (`lemmas.teaching_rank`, FE-5), band by band. Pack `n`
  of a band is the slice `[n·packSize, (n+1)·packSize)` (packSize 5); a slice with fewer than 3
  teachable lemmas (letters, marks, apostrophes, hyphens, spaces) is skipped and keeps its ordinal.
- A pack id names its lemma ids: `core:<language>:<id>.<id>…`. Ids are stable for ever, so a pack
  id never goes stale and the server resolves the words from the id alone. The device receives
  ordinals, lemma ids and bands only: never a rank, never a word.
- `lessons` gains `op: "track"` (`{language, band, after, limit}` → `{packs: [{packId, kind,
  band, ordinal, lemmaIds}], next}`) and a `get` need may name a `packId`. That answer is the
  pack's shared `word_pack`: the saved item made for exactly this pack (any judged variant, seen or
  not), else one generated for everyone. It must teach every lemma (`pack:missing_lemma` is a rule
  rejection). It is the same for every tier and carries no personal targets, errors or theme. The
  answer adds `pack: {packId, lemmas: [{lemmaId, band, target}]}`. Items store `packId`.
- With no lexicon loaded the track is empty and a pack id answers 404 `pack_not_found`, so packs
  switch on when the owner loads a lexicon (FE-5). No migration: the track reads `lemmas`
  (service role).

**Device.**
- `Models/MicroPack.swift` holds the wire (`CorePackRef`, `CoreTrackResponse`, `CorePackReply`,
  `CorePackNeed`) and `MicroPack` / `PackItem`.
- `Services/MicroPackFlow.swift` is pure:
  - the flow runs intro → drill (recognition first, then recall) → sign-off;
  - the pack card is a micro-lesson card, so no new view: `pack:<kind>:<item id>`. Its rule line
    lists the item's own words and meanings, and its `lex` carries the pack's lemma ids and bands;
  - lemma stamps go on the drill gaps, and a review card goes to each undrilled word ("the word
    joins Learning");
  - choosing follows the server order as given (never re-sorted). It skips packs that are all
    proven or all met, and keeps within `vocabNewWordsPerDay` (two packs of five a day);
  - graded checks on pack words (`wordChecks`): a pack word met on an earlier day and not proven
    gets a meaning pick until it has been recognised, then, on a later day, a typed recall written
    from its own gap. A word gets one graded check a day.
- `Services/MicroPackService.swift` fetches the track for the snapshot's core band, keeps a cursor
  per language and band, fetches each pack and adopts it (`AppStore.adoptMicroPack`), and keeps a
  shelf the feed reads synchronously (`FeedMicroPackSource`). `FeedView` wires the live service.
- In `FeedModel`, `microPacks` refills on load, shelved pack cards join the micro-lesson pool, and
  the pack-word checks join the quick-check pool. The planner's profile reads FE-6's snapshot for
  `unprovenShare` (the core-word term, `coreNeed(level)`). A meaning pick on a pack word is graded
  word evidence (`recordPackWordCheck`); other casual quick checks stay casual.
- `LearningCardCandidate.from` maps pack cards to `wordPack` / `phrasePack` / `scenarioPack` with
  their lemma ids, and pack-word checks to `meaningCheck` / `recallCheck` with theirs.
- Evidence: every answer goes through `recordAnswer` on a stamped gap, so FE-6 books graded word
  evidence (recognition for a tap, recall for a typed answer). Proof needs two days, recognition
  and recall.
- Tuning: `MARK: Micro packs and vocabulary in level-up (FE-13, FE-18)`.

**FE-18.**
- `LevelProgress.vocabularyStatus`: a band passes when `vocabLevelGateShare` (0.8) of its
  cumulative word target is proven in graded practice, or estimated known by FE-6's gate once that
  is reliable. Otherwise it is `notYet`, or `notMeasured`, which never blocks.
- `certifiedLevel(…, vocabularyHeld:)` stops the climb at a band whose words do not hold.
- The store keeps a per-language hold (`ff.vocabularyLevelHold.v1`): the highest displayed level
  the words let through. It is stamped before any vocabulary change, so a word that regresses
  never lowers the level. A level the words newly allow raises `pendingLevelUp` once. A reset
  clears the hold.
- `BandProgress.vocabulary` carries the status for the ring. The "not yet measured" copy is UI
  work, not done.
- Off: `Tuning.levelUpVocabularyEnabled` is false (plan: until the estimate is calibrated). Tests
  switch it on with `AppStore.levelUpVocabularyOverride`.

**FE-1.**
- G8 stays pending.
- The component run `FeedSim/CoreWordsGateTests.swift` (French, 7 days, feed only, the patience of
  the A1/A2 archetypes, word-level learner truth) asserts that the track runs end to end: 14 pack
  cards, 70 words in Learning, about 63 graded word checks a week.
- It reports 5–8 core lemmas proven a week against the bar of 42. The learning share (15–20% of
  about 80 cards a day) supplies about 60 graded word checks a week, while the bar needs about 200.
- Reviews close the gap in the app, but the swipe review is a self-report (ungraded) today. A
  graded review path for pack words, or a higher word-check share early on, is the next lever.
- Under "xx" no pack is read: the store's language is French. G3 also stays pending.

**Open (owner).**
- Load the French lexicon (FE-5) so the track is not empty live.
- When to switch `levelUpVocabularyEnabled` on.
- Whether pack words should get graded review cards (FE-1 shows that the feed alone falls short of
  G8's bar).
- Phrase and scenario packs: the library supports them (by concept or theme), but no device
  service asks for them yet.

## Appendix (wave 3). Guardrails and the 8 December night decisions, as landed (8 December 2026)

**Standard AI guardrails** (pass 3 notes, 8 December 2026, night: "nothing beyond what a normal AI app
has"). Server-enforced in `llm-proxy`; details in `docs/backend-key-proxies.md`, "Guardrails on
`llm-proxy`".
- **Where:** every chat request from a Talk/Text scene (`ConverseService.reply` and `.hint`, guard
  `inCharacter`), and from the surfaces that read the learner's own words like Kiri (`ScenariosService`,
  `SpeakFeedbackService`, guard `coach`). Kiri's live-call brain (`SpeakCallConfig`, coach mode) uses the
  same guard when it is wired. Translations, tagging and lesson generation send no guard and are unchanged.
- **Server:** `_shared/guardrails.ts` (pure): the safety section (rules in `CONFIG.guardrails.rules`, keyed
  by `CONFIG.speak.modes[*].guardrails` plus `baseline`; a name without text throws), the moderation
  prompt and parser, and `decide` (crisis > refused message > withheld reply > allow). `proxy.ts` puts the
  section first, generates, makes one classifier call (not charged to the learner) and answers with
  `safety`; fail-open when the classifier fails.
- **Device:** `Services/SafetyGuard.swift` (engine file): `SafetyVerdict`, `SafetyNotice` (declined, or
  crisis with `CrisisResources` for the device's region: 988, Samaritans, 3114, Lifeline and the
  international directory), `TalkSafety` (the guard value; a declined message leaves the thread).
  `TalkServiceFailure.safetyDeclined` (now `Hashable`) is never retryable, so no banner puts "Try again"
  next to a crisis notice. `TalkModelClient.interpret` reads the verdict before the text.
- **Tests:** backend `tests/guardrails_test.ts` (section, parsing, decision, proxy plumbing, fail-open, the
  shared wire fixture, 30 red-team cases in English and French as test data); device
  `GuardrailsTests` (fixture outcomes, payload, notices, resources, a scene dropping the declined message,
  French and `xx`). Live classifier check: `backend/tools/guardrails-redteam/run.mjs`.

**Night decisions.**
- **Lesson rejections: 180 days.** `CONFIG.retention.lessonRejectionsDays`; migration 0016's
  `purge_lesson_rejections` now prunes at 180 days for fresh databases, and **0019** (for review; not
  destructive on apply) re-states it for the deployed database and schedules it daily at 05:31 UTC. A test
  pins both SQL files to the config. This supersedes Appendix G's "`lesson_rejections` keeps 365 days".
- **Lingala "French in Lingala" group.** `ios/tools/frequency/ln/fr_in_ln.py` labels French function words
  (`group = fr-in-ln` in `balanced_v2_top1000_forms.tsv`, members in `fr_in_ln_recognition.tsv`; 17 in the
  top 1,000), taught for recognition first; `radio_freq.py` writes the column on a rebuild;
  `docs/lingala-frequency.md` §8.5 item 2 is rewritten from "drop" to "keep as their own group".
- **Pronunciation:** `CONFIG.pronunciation` (scorer `mms`, `practice`, `countsTowardLevel: false`, no
  overrides) and `Services/PronunciationPolicy.swift` (engine file; the same for every language). No Azure
  option anywhere in config (a test checks); the design doc keeps its history note.
- **Typed answers:** `Services/GraderLanguageRules.swift` (engine file, keyed by language; `xx` has none).
  French a/à, ou/où, la/là swapped are wrong in every format, alternatives included ("la bas" for "là-bas"
  is no longer accepted). Colloquial spoken forms — a dropped "est-ce que" after a question word, a dropped
  "ne" before its partner with the clitic re-elided — grade `AnswerVerdict.spokenForm` (accepted, `.hard`,
  "That's how it's said in speech. Written: …"); a listed alternative that is such a form grades the same.
  The whole word typed into a part-word blank ("vas-y" into "_____-y") is `.closeEnough` in authored lessons
  too, and commas between an answer's parts are typing. `LessonSession` books every near miss as `.hard`
  with the close tone. Grader-side flags in `ios/tools/content-staging/b1/flagged-for-human.json` carry a
  `status` and `resolution`.

**FE-1 gates.** None of these changes moves a simulation gate; the package has no FE-1 gate of its own.

**Open:**
- "Report this reply" (beta-ops spec §3.1) waits for the `feedback` function.
- The night decisions' "content filter on generated stories and rewrites": `guardrails.ts`'s classifier
  can be reused by `rewrite_service` and the discover agent; not wired yet.
- A near-miss hint for "avais" vs "n'avais" needs a verdict that carries a hint.
- Item-specific colloquial alternatives (te rappelles, amener for things) need a `spoken` content field.

## Appendix (task #36). Several target languages per learner, as landed (wave 4, 8 December 2026)

Owner decision: each language is like its own account; delegated defaults (one subscription, one
streak, shared native language, one language in the feed at a time, last-used language opens,
the account syncs every language).

**Device.**
- `Models/LearnerLanguages.swift` (pure): `LanguageRecord` (everything the store keeps per
  language: cards, concepts, errors, θ and latched band, placement, session and lesson counters,
  practice minutes, bests, check-ins, unlocks, metrics, passes, saved clips, saved scenario guides,
  the displayed level when parked), `LearnerLanguages` (codes in the order added, plus the active
  one), `LanguageOffer` (what "Learn a new language" may offer: the store's registry, today
  `TargetLanguageConfig.shipped`, minus learned languages and the native one) and
  `LanguageSwitcherMenu` (rows, actions, copy).
- `AppStore` keeps the ACTIVE language's record in its live properties and under the keys every
  earlier build used; the others are parked under `ff.languageRecords.v1`, the list under
  `ff.learnerLanguages.v1`. `switchTargetLanguage(to:)` parks the active record and installs the
  chosen one (fresh the first time); taste, vocabulary, follows, speaking ledger, level holds,
  pack cursors and context memory were already keyed by language and follow the active code.
  `currentTargetLanguage` now reads the active code. Refused for a language not offered, during a
  lesson, or under a load error. `AppStore(persistence:languageRegistry:)` lets tests run "xx".
- Global, never parked: the practice days (one streak), XP, preferences, the language pair's
  native side, the account. The subscription is per user on the server (`user_entitlements`), so
  it covers every language by construction.
- **Migration:** a save without `ff.learnerLanguages.v1` is the first language's record (the
  pair's target, else `legacySaveLanguageCode`). Nothing moves, so nothing can be lost; tested.
- `GapItem.language` (ISO code) is stamped by `save()` on every card of a language other than the
  authored content's; nil means the authored-content language (every older card), so a save never
  rewrites a French card. `AnswerGrader.grade` and
  `acceptedForms` default to the card's language's rules (`GraderLanguageRules.rules(forGap:)`),
  and `LenientGrading` passes them on; a card without a language is the authored content's.
- The bundled curriculum (one language's) never seeds or refreshes another language's record
  (`activeLanguageHasAuthoredContent` guards `foundationSlice` and the seeded-card refresh).
- **Account sync:** `ProgressSnapshot` gains `activeLanguage`, `learnerLanguages` and `languages`
  (the parked records, without device metrics). The top-level fields stay the active language's,
  so earlier builds read the row as before. Applying a row first parks this device's record when
  it runs another language, then lays the row on its active language; the row's parked records
  win per language, a language only this device has is kept, and an earlier build's row (no
  language fields) never costs a parked language. No server change, so no migration (number 0021 went to the App Store package when wave 4 was integrated).
- **Views:** the top-right avatar is a `Menu` (`LanguageSwitcherButton`: languages with level,
  active checked; "Learn a new language"; "Open profile"). `AddLanguageView` lists the ready
  languages (the rest "Coming soon"); choosing one switches to a fresh record, and the root then
  runs the existing onboarding for it (the placement choice for a signed-in learner; a guest
  starts at A1 as with the first language). `AppHomeView` rebuilds the feed on a switch
  (`.id(activeLanguageCode)`).
- Tests: `MultiLanguageTests` (switching and isolation of cards, mastery, placement, Library,
  vocabulary, follows, taste and the feed, from French and from "xx"; the one streak; migration;
  tolerant decoding; the grader per language; account round trip and an earlier build's row;
  sign-out; the switcher and the offer).

**Known seams (not done):**
- The placement test's probes and the concept taxonomy are the authored-content language's; a
  second shipped language needs its own concept map and probes (wave 7) before "Take a placement
  test" is offered in it. Only French ships today, so the switcher offers no second language in
  the app yet.
- Kiri's memory of a language (FE-17) must key by the active code when it lands.
- A row written by an older build after a newer one drops the parked records on the account (the
  device keeps its own copy); every beta tester runs the new build.

## Appendix (wave 4). App Store blockers, as landed (8 December 2026)

Packages AS-1a, AS-1b, AS-2, AS-3 and AS-7 Y9 of `docs/app-store-submission-kit.md` (Y3 documented for the owner,
Y4 untouched). The full record, with deploy notes and what was not done, is the kit's appendix "as built in wave 4".
In short:
- **Migration 0021** (additive): `account_deletions`, `user_consents`, `ai_reports`, `delete_user_data` (explicit
  deletes plus a sweep of every uuid `user_id` table, so new tables are covered), `delete_install_data`,
  `delete_user_recordings`, `user_data_coverage()`, and the daily deletion retry. A separate
  `0024_app_store_mfk_purge.OWNER_APPROVAL_REQUIRED.sql` purges made-for-kids videos already in the pool.
- **Functions:** `delete-account`, `delete-install-data`, `consent` and `ai-report`. `llm-proxy` and `stt-proxy` gain
  the consent check: 403 `consent_required` for learner-content calls, with the `AI_CONSENT_ENFORCE=off` kill switch.
  Sign in with Apple revocation is inert until the `APPLE_*` secrets are set.
- **Device:** `AIConsentGate` in `ProxyClient.authorized` (nothing with the learner's words is signed before consent),
  `AIConsentSheet`, Profile → "Privacy and legal", Profile → "Delete account" or "Delete my data", "Report this
  reply" in `ConverseView`, the agreement footer, `PrivacyInfo.xcprivacy`, a language-neutral microphone string, and
  `ios/tools/privacy_manifest_lint.py` (run by `run.sh`).
- **Language rule:** nothing here is per language except `ai_reports.language`. The tests run the report path and
  the MFK rule for French and "xx". No FE-1 simulation gate belongs to this package.
- **Tests:** backend `account_deletion_test`, `apple_auth_test`, `ai_consent_test`, `ai_reports_test`,
  `user_data_registry_test` and `youtube_rules_test` (MFK); pg-check `run_account_deletion_check.sh`; Swift
  `AccountDeletionTests` and `PrivacyConsentTests`.

## Appendix (wave 4). Monetization beta slice and local-notification retention, as landed (8 December 2026)

Packages MZ-1, MZ-4 (`get` and the beta grant) and MZ-7 of `docs/monetization-spec.md`, and RL-1 of
`docs/retention-lifecycle-spec.md` (local notifications only; no APNs). One subscription covers every target language:
nothing in either package is keyed by language. No StoreKit and no paywall UI this wave (MZ-8, wave 5).

**Monetization, backend.**
- **Migration 0022** (`0022_store_entitlements.sql`, additive, for review): `user_entitlements` gains `plan`, `status`,
  `will_renew`, `product_id`, `original_transaction_id`, `storefront`, `in_intro_offer` and widens `source`;
  new `entitlement_grants`, `open_week_claims`, `store_subscriptions`, `store_notifications`, `revenue_events`,
  `store_storefront_groups` (all service role only); `store_product_plan`, `entitlement_plan`,
  `recompute_user_entitlement` (the ONE writer of `user_entitlements`, AC2), `ensure_beta_grant` and
  `end_beta_grants`. Existing owner/promo rows are copied into grants and re-derived. `entitlement_tier()` is
  unchanged, so a beta, open-week, trial, grace or owner row reads `paid` to feed v2, rewrite and lessons.
- `_shared/entitlement_derive.ts` (pure mirror of the SQL rule), `store_ports.ts`, `store_memory.ts`,
  `store_supabase.ts`, `store_runtime.ts`, `entitlements_api.ts`; `MONETIZATION_CONFIG` in `_shared/config.ts`.
- **Function `entitlements`** (`verify_jwt = false`, authorises in code; signed-in learners only): `get` returns the
  §7.4 body. While `MONETIZATION_CONFIG.entitlements.betaAllOpen` is on (default; the `OKIRI_BETA_ALL_OPEN` secret
  set to `off` stops it without a redeploy) a `get` adds the learner's open-ended `beta` grant once. `sync` and
  `startOpenWeek` answer 501 until wave 5. 60 calls per user per hour; 503 on any database or limiter failure (never
  "paid" on an error). Ending the beta: secret off, then `select public.end_beta_grants();` (AC7; grants are ended,
  never deleted).
- **Shared fixture** `tests/fixtures/entitlements/cases_v1.json` (18 cases), read byte-identically by the Deno test,
  the iOS resolver tests and the new pg-check `backend/tools/pg-check/run_entitlements_check.sh`, which runs every case
  through the real SQL plus the copy, the beta on/off, refusals and access checks.

**Monetization, device (MZ-7).** `Models/Entitlement.swift`, `Services/EntitlementResolver.swift`,
`Services/FeatureGate.swift` (the YouTube rule: a video surface only ever gets the inline hint, proven over every
feature × plan × surface), `Services/PaywallPolicy.swift` (headlines, plan line, open-week messages, remote-config
clamps, arms), `Services/EntitlementClient.swift` (`get` only; `EntitlementStore`, persisted and bound to its
account). `AppStore.entitlement` replaces the old "account = free" tier: `feedEntitlement` is now `entitlement.tier`.
The beta build (`Tuning.paywallAllOpen`) shows every signed-in learner as "Okiri Beta" (Profile → Account,
`PlanStatusRow`); guests stay guests. `EntitlementRefresh` asks the server at launch, sign-in and foreground (at most
every 15 minutes).

**Retention RL-1 (local only).** `Models/NotificationPrefs.swift`, `Services/NotifyPolicy.swift` (caps, quiet hours,
gap, fatigue; shared fixture `fixtures/notify/policy_cases_v1.json` for the server's RL-3 later),
`Services/NotificationPlanner.swift` (streak saver merged with review due, review due alone, the weekly recap from
proven figures only; habitual time; never on the install day, in quiet hours or within 2 h of the app being open;
DST-safe wall-clock triggers; the soft-ask rule), `Services/NotificationCopy.swift` (English, no target-language text,
guilt lint and length budgets), `Services/RetentionNotifications.swift`, `Services/NotificationScheduler.swift`
(UserNotifications, iOS only) and `Views/NotificationViews.swift` (`RetentionLifecycle` on the home view, the soft ask
sheet after a learning win on a second day or a 3-day streak, never at launch and never under a cover; Profile →
Settings → Notifications). Every constant is in `Tuning` (Retention block).

**Not done (wave 5):** StoreKit, the paywall and Plus card UI and the gates at each paid entry point (MZ-8); `sync`,
`startOpenWeek`, the Apple JWS verifier and `store-notifications` (MZ-2, MZ-3); plan allowances in the key proxies
(MZ-6); the notification tap routes to the 1-minute card and the review (RL-2); remote push (RL-3/RL-4); the five
other native languages' copy (RL-6, monetization D12); `delete_user_data` keeping `revenue_events` with a null user
(§10.2) before MZ-3 writes the first row. No FE-1 simulation gate belongs to these packages.

## Appendix (FE-14 device, task #35). Tailored news on the device, NewsAPI retired, and the official Okiri accounts, as landed (wave 4, 8 December 2026)

### FE-14 on the device; NewsAPI removed

Owner (8 December): NewsAPI is retired; news comes only from search through OpenRouter, served by the v2 pool
(FE-7, FE-8). `NEWSAPI_KEY` is not set.

- **Device, NewsAPI gone.** `NewsService` makes no network call: the `news-proxy` request, the NewsAPI decoder and
  `Tuning.proxyNewsFunction`, `newsPageSize` and `newsTimeoutSeconds` are removed. `NewsService` keeps the article
  model, the credit line, the dates and the app-written samples. The feed's direct path carries the samples only in a
  build with no backend (`NewsService.feedMayUseSamples`); a configured build gets news from the pool alone, so the
  live beta never shows an invented story. (`TargetLanguageConfig.newsQueries` / `newsApiLanguage` are now unused; they
  go with FE-20 so this wave does not touch the multi-language package's config.)
- **Backend.** `news-proxy/index.ts` is a 410 stub (`_shared/retired_function.ts`, `NEWS_PROXY_RETIRED` in config): no
  key, no upstream call; a preflight still answers. `handleNews` stays in `proxy.ts` (the security package's file)
  until that package removes it. The lead redeploys `news-proxy` to replace the live one.
- **The news mix** (`Models/NewsPreferences.swift`, `NewsPreferenceStore` in `Services/PoolNewsService.swift`, per
  language under `ff.newsPrefs.v1`, reset with the record): an emphasis per bucket (Less · Normal · More over
  `feedNewsMixDefault` 0.4 / 0.3 / 0.3, weights `feedNewsEmphasisWeights`), the country (the device region unless the
  learner picks one), and what the learner's signals taught: an EWMA per bucket (`feedNewsMixLearnRate`; a read past
  `feedNewsMixReadFraction`, like, save, share or open is +1; a fast skip or "not interested" is −1), which moves each
  bucket by at most `feedNewsMixDrift` (0.15) from the stated mix, never below 0, summing to 1. `FeedModel.record`
  feeds it on every signal on a news card. `PoolFeedInputs.newsPrefs` puts the effective mix and country in every
  v2 request (`news`); without preferences the request keeps FE-8's defaults.
- **Settings:** "News" in Feed preferences (`Views/NewsPreferencesView.swift`, in `FeedSettingsSheet` after
  "Following"): a segmented Less/Normal/More per bucket and a "My country" menu (system region names). Outlets are the
  learner's follows (FE-22).
- **Read** (Learn → Read): `PoolNewsService.fetch` asks the pool for news only (kinds `["news"]`, nothing excluded,
  no starter set, `readNewsPoolLimit` 30, `readNewsTimeoutSeconds` 6), decodes with `PoolFeedDecoding`, so every story is
  the shared level version credited "Okiri summary · <outlet> · <date>" with its original linked; a failure shows the
  samples with the reason. Search runs over the stories on screen (`PoolNewsService.search`; there is no server news
  search).
- **Acceptance** "a 0.2 / 0.6 / 0.2 learner sees about 60% country news": the device sends that mix (Less / More /
  Less gives 0.21 / 0.63 / 0.16, tested) and the server's `newsSplit` divides the news quota by it (FE-7's tests).
  There is no FE-1 gate for FE-14; the simulation's v2 double does not model news buckets.
- **Tests:** `NewsAndOfficialTests` (French and "xx"): no NewsAPI call, the mix and its drift band, the country,
  every request carrying the language's own mix (no leak across languages), learning through `FeedModel`,
  persistence and reset, Read from the pool (echo transport on both fixtures), failures and search.

### Task #35: official Okiri accounts in the feed

Owner (marketing plan §13): finished marketing content surfaces in the app from official Okiri accounts split into
sections (Okiri, Okiri News, Okiri Sports, Okiri Stories), shown in the feed like any creator, with their own taste
signal. Delegated: clearly labelled as Okiri's own, followable, never over-dominating.

**The content contract (for the marketing side).** Migration **0023_official_items.sql** (additive, for review;
checked on Postgres 17 by `backend/tools/pg-check/run_official_check.sh`, French and "xx", applied twice):

| Field (`upsert_official_item(p)` JSON key) | Meaning |
|---|---|
| `language` | Target-language code (must exist in `languages`) |
| `marketingItemId` | The check report id (`published-item.schema.json` `item_id`); with `language`, the key. A re-publish updates in place |
| `account` | `okiri`, `news`, `sports` or `stories`. Mapping from the marketing type: news → news, sports → sports, story and series → stories, everything else → okiri (`OFFICIAL_CONFIG.typeAccounts`) |
| `marketingType` | The marketing type, for reporting |
| `videoId`, `channelId` | The YouTube upload on Okiri's own channel (11-character id; `UC…` channel, optional). One item per video and language |
| `durationSeconds`, `isShort` | Shorts play whole; a longer video (a series episode) is a clip the device windows |
| `title` | The item's own reviewed title, as published (target-language text comes only from the marketing pipeline's reviewed output) |
| `thumbnailUrl` | Optional, https |
| `level` | The level the item was made for (A1…C2), or null |
| `topics` | Topic-tree nodes `[{id, w}]` (FE-4), or `[]` |
| `targetLanguageAudio` | Default true |
| `rightsTier` | The check report's tier. The app serves `original`, `licensed` and `clip_commentary` (`OFFICIAL_CONFIG.inAppRightsTiers`); `copyrighted_music` stays out |
| `inApp` | The marketing side's own gate: true only for an item that passed every check |
| `status` | `live` or `withdrawn` (a takedown; stamped `withdrawn_at`) |
| `publishedAt`, `expiresAt` | Not served before `publishedAt` or after `expiresAt` |

Writer: the marketing publisher with the service role, after a post is confirmed live on YouTube (`marketing/` is
not changed in this wave; the publisher calls `rpc/upsert_official_item` when it is wired). Readers: `feed` only.
RLS on, no client access; both functions are service-role only.

**Server.** `_shared/official_accounts.ts` (pure) and a small hunk in `feed/index.ts`: after assembly the page gains up
to `floor(limit × shareMax)` official items (0.04; 0.08 when the learner follows an account; at most 8), from
`official_candidates(p)` (live, in-app, not expired, an allowed tier, a kind and level the request accepts — level −2 …
+1 — not excluded, not seen by this learner within 30 days, never once completed; followed accounts first, then
round-robin across accounts, newest first). Each is a valid v2 video item with `source.creator` = the account's name,
`origin.source = "official"` (added to `CANDIDATE_SOURCES` and `FeedCandidateSource`; older builds decode the origin as
a string and keep the item) and `official {account, name, followRef}`. A page at its limit gives up its tail; every
propensity is recomputed so they sum to 1. A read failure, or the migration not applied yet, serves the page without
them. Config: `OFFICIAL_CONFIG` (its own block at the end of `config.ts`).

**Following.** An account is an `outlet` follow with a reserved ref under okiri.app (`okiri.app`, `news.okiri.app`,
`sports.okiri.app`, `stories.okiri.app`), so FE-22's list, sync, SQL constraint and request field take it unchanged.
News search never searches these domains (H5: demand alone never makes an outlet searchable).

**Device.** `Models/OfficialAccounts.swift`: `FeedOfficialCredit` (decoded only for an okiri.app ref and an "Okiri…"
name), the follow handle (never the YouTube channel), the taste key (the account is a creator of its own; on the card
and on the wire), the cache keeps it (`CachedFeedV2.official`), spacing and "not interested" group by
`official:<ref>`. `OfficialShare.candidates` filters what one compose sees (`FeedModel.compose`, one hunk): at most
`feedOfficialMaxPerCompose` (1) official card per compose, and only while official cards are under
`feedOfficialShareMax` (0.10; 0.20 when the learner follows one) of the last `feedOfficialShareWindow` (20) content
cards; followed accounts first. The video card shows a "By Okiri" glass pill (checkmark seal) next to the source pill
"Okiri Sports · YouTube".

**Tests.** Backend `tests/official_accounts_test.ts` (accounts and refs, slots, the SQL plan, the wire item against the
contract checker, the order, the merge with dedupe, room and propensities, the retired proxy; French and "xx"); the
pg-check above; device `NewsAndOfficialTests` (decode from both fixtures with the badge, the follow handle and the taste
key, a non-okiri ref refused, the cache, following, the share cap, and a whole session through `FeedModel` within the
cap).

**Not done / open.**
- The marketing publisher does not write `official_items` yet (marketing/ was out of scope): until it does, no
  official item appears. Article-format items (site pages, discover articles) are not in the contract (`format` is
  `video` only); adding them needs a reader-card mapping.
- Owner decision: the in-app rights tiers (`clip_commentary` included, `copyrighted_music` excluded) and the share caps.
- The live `news-proxy` keeps its old code until the lead redeploys the stub; `handleNews` and `CONFIG.proxy.news` are
  the security package's to remove.
- No FE-1 gate belongs to either package; none moved.

## Appendix (FE-17, FE-23). Profile priors, the Kiri memory interface and progressive profiling, as landed (wave 4, 8 December 2026)

**Where it lives** (device, view-free except the views named; constants in `Tuning`, MARK "Feed engine v1 — profile
priors and Kiri memory (FE-17) and progressive profiling (FE-23)").
- `Models/LearnerProfile.swift` (pure): `LearnerGoal` (travel, work, studies, family, culture, exams; each names topic-tree
  slugs and scenario themes, never a language), `LevelSelfReport` (none yet / some / a lot → A1 / A2 / B1),
  `KiriFact` (`{label, topicIds, scenarioPackIds, weight, createdAt, expiresAt, source: kiri|learner|journal|ask}`, a
  linear fade over the last `kiriFactFadeShare` of its life, nothing once expired), `LearnerProfile` (goals or "skipped",
  declared interests, the self-report, the facts with tombstones, `ProfilingState`), `KiriMemorySettings` (Kiri may use
  its memory; journals opt-in, off by default) and `LearnerProfileBook` (every language plus the settings). Tolerant
  decoding; `merged(with:)` is newest-wins per field group, fact by fact, a tombstone beats any copy no newer than it.
- `Services/ProfilePriors.swift` (pure): profile → P(t) (goals at `profileGoalWeight` 0.3, declared interests at
  `profileDeclaredInterestWeight` 0.5, facts at weight × fade; strongest per node, never above 1, at most
  `profilePriorRequestTopics` 12) and the planner's `goalTopics` (goal and fact nodes with their descendants, so a scenario
  pack tagged with a level-2 node under a goal's domain matches) plus scenario-theme matches (`goalMatch`).
- `Services/KiriMemory.swift`: the interface. `remember` validates a proposal (tree nodes or slugs, a one-line label within
  `kiriFactLabelMaxChars`, 1…`kiriFactMaxDays` days), refuses with memory off or a journal fact without the opt-in, keeps
  at most `kiriMemoryMaxFacts` (20; the soonest to expire goes). `promptContext` gives the labels and goals Kiri may put in
  its prompt only with the memory setting AND the AI consent, read through the `KiriMemoryConsent` protocol
  (`PrivacyStoreKiriConsent` adapts the App Store package's `PrivacyStore`). The engine reads ids, weights and dates only,
  on the device. "Tell Kiri" quick facts (`KiriQuickFact`) let the learner add one before Kiri is built.
- `Services/LearnerProfileStore.swift`: the observable store (`ff.learnerProfile.v1`, per language) and the AppStore adapter
  (`learnerProfiles`, `learnerProfile`, `setLearnerGoals`, `setLevelSelfReport`, `removeDeclaredInterest`,
  `rememberKiriFact`, `forgetKiriFact`, `forgetAllKiriFacts`, `setKiriMemory`, `profilePriors`, `kiriPromptContext`,
  `profilingFeedState`, `profileCompleteness`). Every learner change calls `save()`, so it reaches the account.
- `Services/ProfilingAsks.swift` (pure): the six asks of §2.14 with field, trigger token, surface, value of information and
  cooldown; `ProfilingState` (history per ask, asks per day, persisted in the profile); `ProfilingSession`; `nextAsk`
  (≤ 1 per session, ≤ 2 per day, days 1–7, then only "More like this?" every 3 days; never before `profilingQuietCards`
  content cards of a session; a skipped ask returns once after 2 days; highest value wins: level 0.7 while the band is
  wide, goals 0.6 from day 2, news 0.5 when the feed carries news (0.1 otherwise), follow topic 0.4, country 0.35,
  "More like this?" 0.3 + 0.1 in a low-evidence domain); `profileCompleteness` (taste, news, level, goals, a quarter each);
  English copy.
- `Services/FeedProfiling.swift` and small hunks in `FeedModel` (stored `profiling`; `cardDidAppear` /
  `cardDidDisappear` hooks before the recompose; the pool request; `applyFollows` refreshes P(t); the slot plan's
  `goalTopics`; `placeProfilingCard` and `profilingStore` in an extension at the end of FeedModel.swift). An ask is its own
  card (kind `.progress`, id `ask:<askId>:<n>`, no progress moment) placed two after the card that ended, i.e. after the
  card now on screen: never over a playing video, never before playback, inside the locked cards so the recompose keeps
  it; it is not media. Answers write through the owners: goals and the self-report (profile), "More like this? · Yes"
  (declared interests), "Follow <creator>" and "Follow <topic>" (`FeedModel.follow`, FE-22), the news mix (FE-14's
  `NewsPreferenceStore`), "No news" (the feed's hidden kinds). Scrolling past is a skip. Telemetry `profile_ask_shown`,
  `_answered` (an enumerated token) and `_skipped`, as catalogued in FE-0.
- `PoolFeedInputs.profileTopics` fills the request's `profileTopics` (the server already validates and uses them); a learner
  not yet placed who said "some" or "a lot" gets that band as the request's level (never lowered).
- `ProgressSnapshot.learnerProfile` (optional) carries the book in the account row, merged on apply; reset and sign-out clear
  the device copy.
- Views: `Views/LearnerProfileViews.swift`: `FeedProfilingAskCard` (FeedCards' `.progress` case shows it for an ask card),
  `LearnerProfileSection` ("About you" in Feed settings after News: goals, the self-report until a placement, declared
  interests, Kiri's memory) and `KiriMemorySheet` (each fact deletable, "Forget everything", the two switches, "Tell Kiri").
  Parse-checked only.

**Decisions taken while building (for review).**
- **Where Kiri's memory lives (owner decision 9):** on the device and in the learner's own account row (the progress
  snapshot), with labels the learner can read and delete; the engine and the feed request get ids only. No new table, no
  migration, no function: "everything is stored in the learner's account" with what is already deployed. Account deletion
  removes it (`delete_user_data` deletes `ios_progress_snapshots`); a server-side table can follow when Kiri's server brain
  needs it.
- **Every surface is a card for now.** The end-of-card chip, the "why" line action and the news sheet of §2.14 are drawn as
  the ask card one card after the moment; the goals ask moves to a Kiri message with the Kiri build.
- **Quiet cards in every session**, not only the first (stricter than §2.14; it keeps first moments of any sitting clean).
- **"Skip" on the goals ask counts as answered** (§2.14: "goals set or skipped"); scrolling past is only a skip.

**FE-1.** G11b is asserted by `FeedSim/ProfilingGateTests.swift`: every archetype for 7 sim days × 24 cards, French and
`xx`, the viewer answering the engine's ask cards truthfully at its response rate (`SimAsks`). Seed 1: 18 of 18 answering
runs at ≥ 0.75 by day 7 (six at exactly 0.75: usually news not yet set); 137 asks shown, none in the first 6 cards of a
session, at most one per session; the never-answering learner is asked 7 times and answers none. In the 3-day fast suite
G11b is report-only (no run reaches day 7) and G11a still passes with asks now shown (none early, at most one per session). The long suite
measures and asserts G11b too. FE-17's acceptance is tested at the component level (`ProfileAndProfilingTests`): a
"travel, 14 days" fact raises travel content's taste read, travel scenario packs (goalMatch) and the request's
`profileTopics` for 14 days, then nothing.

**Not done / open.**
- Kiri itself (its conversation, fact extraction from chats and journals, its messages) is the Kiri build; it calls
  `rememberKiriFact` and `kiriPromptContext`.
- Scenario packs are not yet requested by theme from the lesson library; goals reach the planner through topic nodes
  (`goalTopics`) and the themes are ready (`LearnerGoal.scenarioThemes`, `ProfilePriorSet.goalMatch(scenario:)`).
- "Take a placement test" is not an answer on the level card (the card says the test is in Learn).
- The views are parse-checked only; they need a real Xcode build.

## Appendix (FE-11, FE-15, context signals). Composer and per-swipe re-rank, the first session, and the feed's context, as landed (wave 4, 8 December 2026)

**Where it lives** (device, view-free; Tuning `MARK: Feed engine v1 — composition (FE-11)`, `MARK: First session and the
graded review of pack words (FE-15)` and `MARK: Context signals (wave 4)`, each its own block at the end of `Tuning.swift`).
- `Services/FeedComposer.swift` (pure): every §2.5 rule as a check over `FeedComposerFacts` (level-2 node, level-1 domain,
  FE-6 coverage class, sensitive, followed, explorable, news, creator key, worked out once per compose): the level mix per
  12 content cards (easy ≤ 20%, stretch ≤ 10%; "Stretch me" 10% / 40%), the domain window (≤ 40% of 12 once 3 domains are
  liked; followed items at half weight, `feedFollowDomainWeight`), the news share (≤ 25% of content; followed outlets
  exempt), one sensitive item per 12, the topic run (≤ 2 in a row from one level-2 node, and ≤ 4 of any 20), the kind run;
  relaxed in that order, creator spacing never. Exploration is slot-based (15% of content slots, ≤ 2 per 12, never in the
  first 2 cards, never two in a row; a bored learner explores next, in comfort), filled by what the server nominated as
  explore/adjacent or a domain the bandit knows little about; its "why" line says "Something new" only then.
  `FeedRanker.compose` keeps its signature (new parameters default) and asks the composer for every content slot.
- **Per-swipe re-rank** (`FeedModel`, MARK "FE-11: the per-swipe recompose"): when a content card leaves, everything after
  the next `feedLockedAhead` (2) cards goes back to its pool and is re-scored and re-composed with the taste, session, flow
  and follows as they stand (`recomposeTail`); the insert pools and concept targets are read again only after an answer or
  every `feedRecomposeInputsEveryCards` (6) swipes (`FeedComposeInputs`), and the vocabulary basis keeps its per-item
  comprehension cache between pages (`FeedComprehensionCache`). The pool is refilled as it runs low (§2.6 step 5).
  `feedPerSwipeRecompose` is the kill switch.
- **Tap calibration** (§2.6 step 1, `FeedTapCalibration`, new this wave): the word taps a watched card drew are read against
  the taps FE-6's estimate expected (about one per 8 expected unknown word types, capped at 3) and move τ by at most 0.006 a
  card; it replaces FE-9's flat "taps beyond 2" rule for cards with a lexical profile. Selection only: no word becomes known
  and a missing tap is never proof (owner, 8 December).
- `Services/FirstSession.swift` (pure) and `FeedModel` (MARK "FE-15"): no question at first open; the starter band from the
  placed level (a declared beginner: the beginner band); the first request asks the starter set (`starter: true`) and races
  `firstSessionCardBudgetMs` (1 s), Okiri's own cards (Today, a word pack) first if it loses; the script orders the starter
  items (3 broad-appeal openers, then one card per domain, never two from one domain in a row); the first learning card
  waits for `firstSessionPackAfterCard` (3) content cards; the behavioural band-up (3 signals: a clip completed with no word
  looked up, the first pack aced; at most one band a session); the bandit's population prior from the candidates' band
  priors (§2.8 item 5). "First session complete" is FE-2's `FirstSessionTracker` (8 content cards and 1 learning card).
- **An uncurated starter set never empties a first page** (found this wave; a live-beta bug otherwise): with nothing tagged
  `starter_band`, a starter request returned 0 items, the client rested the pool for 5 minutes and the whole first session
  ran on the fallback. Server: `FIRST_SESSION_CONFIG.starterFallbackSources` (trending, fresh, explore) are over-fetched for a
  starter request, so unfilled starter slots flow to them (`feed_v2_select.planRequest`; `tests/first_session_starter_test.ts`).
  Device: `PoolFeedService.poolFirst` asks once more without `starter` when a starter page comes back empty, before any
  circuit (`FirstSessionTests.anUncuratedStarterSetAsksAgainWithoutRestingThePool`). Needs the `feed` function redeployed.
- `Services/PackReview.swift` (pure; wave 3 follow-up "a graded review path for pack words"): pack words due a graded check
  are grouped into review cards of up to 5 (`packreview:<day>:<lemma>`, a micro-lesson card, so no new view): a meaning pick
  until a word is recognised, a typed recall from its own gap on a later day; same-day recognition for words met today in a
  pack the learner saw. The planner sees the card as the review stack with its lemmas; the flow books it as one outcome.
- `Services/FeedContext.swift` and `Services/FeedConnectivityMonitor.swift` (context signals, pass 3 notes "the feed knows the
  learner's context"): the bucket (daypart × weekend × place × motion; place and motion only as labels the app sets with
  permission, none gathered yet), a decayed per-bucket memory per language on the device (learning answered vs skipped,
  content completed vs skipped per kind), and the tilt the composer applies: the learning share ×(1 ± 0.3) and a small value
  bias per kind from this learner's own history there (shrunk to neutral while thin); a long sitting leans to comfort; a
  metered or Low Data connection leans away from long clips; offline asks nothing new; in a moving vehicle no card that needs
  reading or typing. Never a restriction. **Feed settings → "Fit the feed to the moment"** (`FeedContextSection`,
  `FeedContextPreference`): off, the feed neither reads the moment nor learns context habits; "Reset what it learned" also
  forgets them.

**Performance (G13).** Profiled in the harness's release build: the composer's 200-candidate compose spent most of its time
moving large `FeedItem` values in two sorts and rebuilding the seen list per insert pool; sorting through indices and one
seen set per compose took it from 15.8 ms to **2.7 ms** (release; G13 ≤ 5 ms is asserted by `FeedRecomposeBudget`). The whole
per-swipe path on the main actor (`thePerSwipeRecomposeOnTheMainActorFitsTheBudget`, one simulated session): median **5.0 ms**
in release (7.4 ms before), held to the device budget `feedRecomposeBudgetMs` (8 ms); p90 about 70 ms, the swipe after an
answer that re-reads the store's insert pools (proving targets, recall checks, pack words). Debug: about 21 ms median (it was
about 300 ms per compose before the per-swipe cache). Measured on a loaded build machine.

**The wave 3 follow-ups.**
- The simulation runs on the real topic-tree path: every session's `FeedModel` gets the synthetic tree with real node ids
  (`SimTasteTree`), pool items carry their node, and the v2 double reads the request's taste hints (`SimRequestHints`: the
  nodes and their affinity, the bandit's domain samples, blocked topics and creators) for its interest, adjacent and explore
  sources, as the server does. The starter request gets the double's starter set (≤ 45 s Shorts per domain at the band).
- G10 on that path: measured over sessions that begin with follows and enough followed items the engine could serve; asserted.
- FE-13's track runs inside the main FE-1 run (`SimCorePacks`), with the graded review cards, so G8 is measured there.
- The simulation's first-page race is off (`firstCardBudgetMs = 0`): the stub answers at once, and a loaded harness could
  otherwise lose the wall-clock race and change the run.

**FE-1, fast suite** (French, seed 1, pool path; wave 3 as landed in brackets: FE-10/FE-22 appendices, the follow-ups note).

| Metric | Wave 4 |
|---|---|
| A1–B1 comfort window (video impressions) | **70.5%** (61.8%); below the floor 0.0% (0.0%); lowest learner 54.2% |
| Session success (85% rule) | mean 84.9%, placed learners 78.7–92.2% (88.3%, 83.5–96.6%); true beginner 62.6% (67.2%) |
| Learning share | mean 18.4%, worst deviation 0.04 (19.0%, 0.03) |
| Media share | min 74.4%, mean 79.1% (74.4%, 80.3%) |
| News share of content | 17.8% all, 16.3% B1/B2 (22.7%, 19.5%) |
| Taste recall (true top-3 level-2 nodes) | session 1 cards 1–15 6.0%, sessions 3+ **11.1%** (tree path before FE-11: 4.7%; wave-1 baseline 5.4%) |
| Diversity | 13.2 nodes per 20, worst Gini 0.30, longest domain run 5 (12.4, 0.35, 6) |
| Fast skips | 13.8% (16.9%) |
| Core lemmas proven a week, A1/A2 | 0–21 (bar 42); 50 pack cards and 70 review cards over the run (not measured in the main run before) |
| Recompose | composer 2.7 ms release; per swipe 5.0 ms median release (9 ms debug composer, no per-swipe path) |
| `xx` | media min 97.4%, 0 empty sessions, 0 concept cards |

Run-to-run spread today (four full runs while other wave-4 packages landed): A1–B1 comfort 69.5–70.9%, recall from session 3
6.6–14.0% (one session of about 32 content cards is measured).

**Gates.**
- **G9 asserted** (v1 beats the baseline: recall 11.1% vs 5.4%, comfort 70.5% vs 28.9%, media kept). **G17 asserted** (placed
  learners within 0.85 ± 0.10 with channel ids on the wire). **G13 asserted** in release (`FeedRecomposeBudget`).
- G1, G2, G6, G7, G10, G11a, G12, G14, G15 and G16 still pass.
- **G3 pending ("FE-6 calibration from graded evidence").** The losses are the estimate, not the composition: for most A2
  learners the impressions that miss the window are truly *easy* (the learner knows more frequent words than the level prior
  says) while the engine saw them as comfort; the true beginner is the reverse. The composer's own easy cap is not binding
  (tried at 8%: no change). The tap calibration helps learners whose taps are informative (the B1 learners: 72.9% → 77.9%)
  but cannot fix the frequent-word bias, because taps fall on rare words. Graded word evidence (packs, review cards) moves the
  band beliefs; in 3 sim days it is about 30 words, all in band 1.
- **G4 pending ("a reachable G4 bar", owner).** As written it cannot pass in any no-question cold start: 50% of the first 15
  cards in 3 of 72 nodes with nothing known; and from session 3 the node window (≤ 4 of 20 per node, G6) caps 3 nodes at
  60%, while the inventory ceiling in this world is 45.2% (G4·FE-9). Proposal: assert recall from session 3 ≥ 1.5× the
  wave-1 baseline and ≥ 25% of the oracle ceiling, and drop the session-1 bar for a first-session-specific one
  (domains spanned).
- **G5 pending ("FE-11 long suite").** One eclectic run of 3 sessions in the fast suite; the long suite has 5 seeds.
- **G8 pending ("FE-15 long suite").** A 3-day run can prove only words met on days 0–1 (proof needs two days), and the bar
  (60% of 10 words a day proven) needs almost every learning slot to be a pack or a review: today 0–21 a week.
- **G17b pending ("FE-15 starter curation").** The true beginner (about 60 words) has nothing comfortable in the band window;
  the starter set and the beginner band need content a beginner follows (owner curation, generated beginner clips).

**Decisions taken while building (for review).**
- The level mix stays §2.5's (comfort 70 / easy 20 / stretch 10 by FE-6 class); FE-12's stretch zone is served from the
  comfort window's lower edge. Note that G3 (≥ 75% comfort) is stricter than the mix allows at its caps.
- FE-23's ask cards are inserted just after the next card (inside the locked cards) by design; the locked-cards test allows
  them and checks that locked cards are never removed or reordered.
- The per-swipe main-actor path is held to the device budget (8 ms); G13's 5 ms is the composer's Linux proxy.

**Not done / open.**
- The owner's `starter_review_queue` view (§FE-15 backend) needs a migration number; none was assigned to this package. Until
  the owner tags starter items, the first session runs on the fallback sources above.
- Place and motion are not gathered (permissions, clustering on the device): `FeedModel.contextSignals` takes them when the
  app sets them; the hands-free car mode is a later package.
- p90 of the per-swipe path (the store reads after an answer) and the long suite (G5, G8 at 60 days) were not run here.
- `PreTeach.swift` (pre-teach card for beginners, §2.8 item 3) was not built.

## Appendix (wave 4). The speaking device client, speed scrub sideways and the per-concept `productive` flag, as landed (8 December 2026)

**The speaking device client (one journal transcript path).** `Services/SpeakTranscriptClient.swift` (engine):
- `SpeakRouteClient` reads the routing table from the deployed `speak-route` (`GET`, verify_jwt off), keeps the last one in
  UserDefaults (`Tuning.speakRouteCacheKey`), re-fetches after `speakRouteRefreshSeconds` (6 h), and falls back to the cached
  table, however old, when the fetch fails. With nothing ever fetched it is `.empty` (version 0, "not known yet").
- `SpeakTranscriptPlan.journal` picks the recogniser per tier: `chunked` (ln, ht, ig) uploads chunks during the session through
  `speak-transcribe`; `liveTagged`/`liveTarget` run live once the streaming client exists (`Tuning.speakLiveStreamingAvailable`,
  false: speak-token is not built), and until then are transcribed right after the session through `stt-proxy` (§1.9 of the
  speaking design). A language the known table does not route is `unavailable`; an unknown table never switches the journal off.
- `SpeakTranscribeUploader` (in `SpeakTranscribe.swift`) gained offline handling and a bounded end: `.offline` sends spend no
  attempt and stop the queue; `finishAndWait` says "done" and polls at the server's `pollAfterSeconds`, backing off after
  failures (1 s × 2ⁿ⁻¹, capped at 8 s), for at most `speakTranscribeFinishWaitSeconds` (45 s); then it hands back what is ready
  (`SpeakTranscriptResult.complete == false`) and a later call resumes with nothing sent twice. Sends are classified by
  `SpeakTranscribeSendResult.classify` (401/408/429/5xx retried, other 4xx a gap). `SpeakTranscriptResult.outcome` maps to the
  existing `TranscriptionOutcome` (offline, signed out, service down, nothing heard).
- Device glue (iOS only): `SpeakChunkedCapture` meters the recorder at `speakTranscribeFrameSeconds`, feeds `SpeakChunkPlanner`
  and rolls over to a new file at each cut (inside the pause it found), uploading the finished file at once; `VoiceRecorder`
  takes the plan through `prepareTranscript(_:)` and returns the chunked words from `stopAndTranscribe`. `SpeakView` (free and
  guided speaking) reads the plan from the cached table on the mic tap and refreshes the table on appear.
- Tests: `SpeakClientTests` (fixture `speak/routing_v1.json` and `speak/transcribe_v1.json`, French and `xx`).

**Speed scrub sideways on every video.** `Services/VideoSpeedScrub.swift` (engine, pure): the axis lock (vertical stays the
pager's), the rate over 0.5×–1.5× (`Tuning.videoScrubRates`) with a wider 1× snap, ticks, labels, the remembered speed per
language and level (`VideoSpeedMemory`, the level's default from `TargetLanguageConfig.support`, so A1 starts at 0.75×) and
`VideoCaptionReplay` (tap a caption line: back to its start, inside the clip). Views: `Views/VideoSpeedScrubViews.swift`
(`.videoSpeedScrub(controller)`, with "Slower"/"Faster" accessibility actions) on the feed's Shorts and clips and on Watch
(portrait and fullscreen); Watch's speed pill reads the player's real rate and remembers it; the feed's caption words and line
go back to the line on tap (a word still opens its sheet). Tests: `VideoSpeedScrubTests`.

**The per-concept `productive` flag.** `Concept.productive` (taxonomy-owned, refreshed on load, never encoded);
`ConceptTaxonomy.recognitionOnlyIds` = `passe-simple`, `literary-tenses`. `MasteryRule.missingProof(…, productive:)`: a
recognition-only concept needs recognition on two days, no recall and no productive use; `needs`, `isMastered`, the hysteresis
hold, `ConceptTargets` and so the level (`LevelProgress` reads the rule) follow it. `LearningSlotPlanner.isEligible` never offers
a recall check or a production card (scene, speaking prompt, Say it) on a recognition-only concept. The mastery display:
`Concept.production` (recognition only / used it yourself / recognised, not yet used) on the Library tile's status line while
learning, and always for a recognition-only concept. Tests: `ProductiveFlagTests`.

**Not done / open.**
- The live streaming client (speak-token, Deepgram) is not built; French journals use `stt-proxy` after the session (one-line
  text, no word times) until it is.
- The chunked tier needs the speech worker's secrets (`OKIRI_SPEECH_URL`, `OKIRI_SPEECH_TOKEN`); without them speak-transcribe
  answers 503 and the session ends as "service unavailable" after the retries. A session left incomplete offline is resumable
  in memory only (not across an app restart).
- The chunked capture's roll-over and the scrub gesture are parse-checked only here; they need a device run (Rork).
- Remembered speeds are device-local (not in the account sync). Other languages' recognition-only concepts (the
  `docs/curriculum/*.md` "recognition only" rows) get the flag when their concept maps reach the device.

## Appendix (wave 4). Integration verification (8 December 2026)

The eight wave 4 packages were checked together in one tree. What changed at integration:

- **Migrations renumbered** so the numbers are unique and run 0020 → 0023 with no gap (the
  multi-language package needed no migration, so 0021 was free):
  `0020_security_hardening.sql`, `0021_app_store_blockers.sql` (was 0022),
  `0022_store_entitlements.sql` (was 0023), `0023_official_items.sql` (was 0024), and the
  destructive, owner-only `0024_app_store_mfk_purge.OWNER_APPROVAL_REQUIRED.sql` (was 0022) last.
  Every reference (pg-checks, tests, comments, docs, the data notes inside 0022) moved with them.
  All four additive files were applied in order on one fresh Postgres 17 database after
  0002–0019; the account-deletion check then passed, `user_data_coverage()` lists every learner
  column (lesson votes, consents, AI reports, grants, open-week claims, store subscriptions,
  revenue events, follows, entitlements) as covered, and a beta grant plus its derived
  entitlement are deleted with the account.
- **enrich seeds the shared transcript cache** (`_shared/transcript_cache_seed.ts`): the native
  captions enrich already pays for are written into `transcript_cache` in the reply shape the app
  reads from transcript-proxy, so the app's first view of an enriched pool video is a cache hit
  (no Supadata credit, no per-user allowance). Without it the 60-credit proxy day and the 60-a-day
  per-user transcript allowance would break captions for an active tester.
- **View fix:** `LearnerProfileViews.swift` declared a private `FlowChips` while `SpeakView.swift`
  declares an internal one; the private one is now `GoalFlowChips`, so the Xcode build cannot hit
  an ambiguous type.

FE-1 fast suite on the combined tree (topic-tree path, 3 days × 40 cards, French and xx):
media share min 74.4%; learning share 18.4% (worst deviation 0.04); A1–B1 comfort 70.5% (lowest
learner 54.2%), below floor 0%; session success 84.9% (placed 78.7–92.2%, true beginner 62.6%);
taste recall 6.0% session 1, 11.1% from session 3; news share 17.8%; 13.2 nodes per 20, Gini 0.30;
fast skips 13.8%. Gates: G1, G2, G3a, G4 (component), G6, G7, G9, G10, G11a, G12, G14, G15, G16,
G17 pass; G11b passes in ProfilingGateTests (18/18); G13 is asserted in the release build only;
G3, G4 (absolute), G5, G8 and G17b stay pending for the reasons in the FE-11 appendix.

## Appendix (wave 5). The card overhaul, the headline sandwich and tappable sources, as landed (8 December 2026)

Owner (8 December, "First open", "Native-language help", "Source pages"): every feed card visually striking; the
headline sandwich on news and stories; the creator, channel or outlet name opens the source's page.

**Engine (view-free, harness-tested in `FeedCardDesignTests`, French and "xx"; constants in Tuning, MARK "Feed card
overhaul").**
- `Models/SourceRef.swift`: `SourceRef {kind: video|news|story|official, id, platform, name}` and `SourceRef.of(item)`:
  a video's channel (only a well-formed `UC…` id), a summary's outlet (its domain, never "Okiri"), Okiri's stories
  (`stories.okiri.app`) and discover pieces (`okiri.app`), an official account (its follow ref); nil for practice cards.
- `Services/HeadlineSandwich.swift`: `HeadlineStage.stage(level:)` (below `feedHeadlineTargetFirstLevel` A2: native
  first; below `feedHeadlineTargetOnlyLevel` B1: target first, native on long-press; then target only) and
  `HeadlineSandwich.make` (degrades without inventing text: no native headline → the target headline leads; no target
  line → the target headline sits under the native one). "Read it in <language>" takes the config's name.
- `Services/FeedCardDesign.swift`: `FeedCardFamily` (video, music, official, news, story, discover, mini lesson, pack,
  review, quick check, Say it, speak, Talk, Text, progress) with kicker, symbol and palette (white text ≥ 4.5:1 on every
  palette, tested); `FeedCardCover` (the photo when https, else a designed typographic cover whose variant is a stable
  FNV hash of the id — never a blank box); `FeedCardHeadline` (size by length); `FeedCreatorLine` (a summary names the
  outlet and reads "Okiri summary · <date>"; VoiceOver gets the whole credit line); `FeedCardChrome` (creator row on
  videos, details pill on practice cards, none on articles; a Short's title line; badges: reverse "EN → FR", Music,
  By Okiri, at most 2); `FeedItem.cardArticleKind` (article kind, else the summary bucket `story`/`discover`);
  `FeedModel.cardContext` (stage and both languages' names and codes).

**Contract (optional item fields, no version bump).** `nativeHeadline` (≤ 200 characters) and `targetLine` (≤ 160) on
`FeedV2Item`, checked in `feedV2ItemProblems` (non-empty string, null or absent); the French fixture's news item
carries placeholders; iOS decodes them (`PoolFeedDecoding`, dropped when too long, never cut) and the cache keeps them.
The news pipeline fills them (`newsItemV2` does not yet). Backend test: `tests/feed_headline_fields_test.ts`.

**Views.** `Views/FeedCardKit.swift` (ground, kicker chip, creator row, badge chip, article cover with typographic
fallback on load failure, the sandwich with press-and-hold and a VoiceOver action); the news/story/discover card is
image-led full-bleed with the sandwich and its creator row; video cards get the creator row (avatar monogram, name,
platform; the name opens the source), the badges and a Short's title line; every practice, Talk and Text card is drawn
on its family's ground with its kicker. Every feed page is dark in both appearances. `FeedCardActions.onOpenSource`
(optional) is the single route for source taps; while nil the name opens the details sheet as before.

**Open.** The source-pages package sets `onOpenSource` in `FeedView`. The news package fills `nativeHeadline` /
`targetLine` and an item image; the cover reads `article.leadImage` (so an image mapped onto the article shows with no
view change). There is no follow-suggestion card kind in the feed yet; when one lands it reuses `FeedCreatorRowView`.

## Appendix (wave 5). Reverse videos and look-alike words first, as landed (8 December 2026)

Owner ("Native-language help: decided", "Reverse videos: how they work"): a deliberate share of the feed, larger at the
start, is familiar native-language content (viral moments, famous scenes, trailers, sports moments, well-known creators;
never songs) with checked target-language subtitles made once per video; every word taps; an "EN → FR" badge and
"AI subtitles"; no native subtitle line. Look-alike words first where the pair has them.

**Pool (migration 0030, for review).** A reverse video is a `videos` row whose `language` is its audio's (native)
language and whose new `pool_role` is `'reverse'`, so one row serves every target. A non-enabled `languages` row `en`
exists for the foreign key. `video_ai_subtitles (video_id, lang, variant simple|natural)` holds the checked lines with
their timings, or a failed attempt and its reason; rows cascade with the video (the monthly refresh covers them). No
learner or install data: account deletion is unchanged. `reverse_candidates(p)` (the feed source: ready subtitles in the
target and variant, then the same exclusion, blocked-creator, seen, region and unplayable rules as `feed_v2_eligible`)
and `reverse_subtitle_work(p)` (the job's queue) are service-role only; `ingest_runs.job` accepts `reverse`; the hourly
`reverse-videos` schedule (minute 37) is created where pg_cron exists. pg-check: `backend/tools/pg-check/run_reverse_check.sh`.
Why a new table and not a `variant` column on `video_captions`: its primary key is `(video_id, lang)` and the live
upsert targets it, so a second version per language would need a key change that breaks the deployed `captions`
function until it is redeployed.

**Job (`reverse` function, `_shared/reverse_job.ts`, ports in `reverse_store.ts`).** Per native language in
`REVERSE_CONFIG.natives` (English: US and GB charts in film, sports, gaming, comedy, entertainment and the general chart;
six native searches; never category 10): `admitReverse` = every `youtube.admit` rule (embeddable, public, not
age-restricted, not made for kids, not blocked everywhere, audio tagged in the native language) plus whole-play length
(15–180 s), no music category, no song or lyric title, ≥ 200k views. Its own YouTube allowance (400 units a day, ledger
kind `reverse`, never past the ingest share); `newVideosPerDay` 30 per native. Rejections are not written to
`rejected_videos` (a reason like "not target audio" is about one language). Rows are marked `pool_status 'ready'` at once,
so enrich's 48-hour promotion and queue never touch them. Subtitles: native captions once (1 Supadata credit through the
shared Supadata day, kept in `video_captions` under the native language), then `makeSubtitles` per target language and
version: cleaned lines (sound tags dropped, timings kept), translated in batches of 20 (task `rewrite`), every line
checked (task `judge`, fail closed), refused lines redone once and then dropped, a version failing past 10% dropped
lines; all through the metered LLM (the day's budget refusing ends the run, no video blamed). 40 videos per target per
day (`reverse_subtitles:<target>`), 4 per run.

**Serving.** `captions?videoId=&lang=&variant=` (`_shared/reverse_captions.ts`) serves stored rows only: the version
asked, natural falling back to simple (never the reverse), `source: "ai"`, `label: "AI subtitles"`; 404 for anything
that is not a reverse video for that language. The feed adds `reverse` (contract: a new candidate source and an optional
request field `reverseShare` 0…1, no version bump) after the official and discover merges: the share of the video slots
is the first-open stage's (0.35, 0.3, 0.25) or the level's (A1 0.25, A2 0.15, B1 0.075, B2+ 0), or the request's
`reverseShare` bounded to [0, max(default × 1.5, 0.05 at B2+)]; cards are spread through the page. Items: kind `short`,
`isTargetLanguageAudio false`, `requiresTargetTranscript true`, no level, no lex.

**Device (`ReverseVideos.swift`, `FeedModel+Reverse.swift`, Tuning MARK "Reverse videos and look-alike words").**
`ReverseVideo.isReverse` (source `reverse`, non-target audio). `prepareClip` asks `FeedSources.reverseSubtitles` for the
level's version in the feed language and drops the card when none come back: a reverse card never plays without target
subtitles and never shows native lines. `ReverseMemory` (device only, per target language, reset with "Reset what it
learned") learns from likes, completed watches and fast skips on reverse cards; `ReverseMix.targetShare` = base ×
multiplier in [0.4, 1.5] (B2+: 0.05 only after a like), sent as `reverseShare` and applied per compose:
`ReverseMix.candidates` caps reverse cards at the share of the last 20 content cards (≤ 4 per compose) and `topUp`
places spare ones every 1/share content cards, then the bridge puts a target-audio video on the same topic right after a
reverse card (≤ 2 per compose). The card shows the existing "EN → FR" badge and `FeedAISubtitlesLabel` ("AI subtitles")
under the subtitle line (`Views/ReverseVideoViews.swift`); words tap like any caption.

**Look-alike words (`LookAlikeWords.swift`).** Computed, never a list: a word is a look-alike when one of its words and
one word of its native gloss (≥ 4 letters, case and diacritics folded, parenthetical notes ignored) have a normalised
edit similarity ≥ 0.75; another script simply has none. For learners up to A2 (`lookAlikeEarlyUpTo`), micro lessons
(`FeedPractice.microLesson(lookAlikesFirst:)`) and the met-word quick checks (`FeedInserts.quickChecks(lookAlikesFirst:)`)
lead with look-alikes (a stable partition: nothing added or removed).

**Tests.** Backend `tests/reverse_test.ts` (admission, shares, params, merge and contract, subtitles with a stub LLM,
the captions answer, one job run over fakes; fr and xx); device `ReverseVideoTests` (card, share, memory, cap, top-up,
bridge, AI reply, request field, FeedModel's reverse path, look-alikes; fr and xx); pg-check 0030.

**Open.** Native languages other than English need their own `REVERSE_CONFIG.natives` entry (regions, charts,
searches, song markers) and a `languages` row. Source pages (on-demand reverse subtitles for a page's videos) and the
quota reserve/per-user cap described in "Source pages" are not built: today only the scheduled job makes subtitles. The
core-words packs (server lexicon) do not yet order by look-alikes: the live lexicon is empty and has no glosses; when
packs carry glosses the same similarity can rank them. The "Reset what it learned" hook clears the device memory only.

## Appendix (wave 5, FE-19). Remote config, kill switches, the YouTube store mode and the player identity fix, as landed (8 December 2026)

Owner ("YouTube compliance stance", 8 December evening): keep the full experience while unreleased; build a remote
"store mode" switch (FE-19) that turns on the compliant configuration `docs/youtube-quota-application.md` describes; ship
the player identity fix in both modes. Store mode is **off** for the beta and switchable without an app update. The
quota application's stance was not edited. The ranker-config, experiment-arm and holdout parts of FE-19 (§3) are not in
this package.

**Server (migration 0032, for review; function `remote-config`).** `remote_config (key, value jsonb, description,
updated_at)` seeded with `kiri_chat`, `speech`, `smart_search`, `news`, `reverse_videos`, `captions_overlay` (all true),
`store_mode` (false), `player_identity` ("honest") and `features` ({}); service role only; no learner or install data, so
account deletion is unchanged. `remote_config_snapshot()` (all rows plus a version, the newest `updated_at`) and
`store_mode_allows_captions(video_id)` (always true while store mode is off; while on, only live in-app official items
with rights tier original, licensed or public_domain). `remote-config` (verify_jwt off; GET or POST with the public key;
`_shared/remote_config.ts`) answers `{v: 1, version, switches, storeMode, playerIdentity, features, maxAgeSeconds}`,
read tolerantly onto `REMOTE_CONFIG` (config.ts): wrong types keep the default, unknown keys are ignored, store mode
forces the honest identity; `public, max-age=60`; 503 when the rows cannot be read. Defence in depth: `captions`
(native captions and reverse AI subtitles) and `transcript-proxy` refuse caption text of any YouTube video that is not
Okiri's own while store mode is on (404 `store_mode`, nothing fetched, no credit spent). Flip with
`update public.remote_config set value = 'true' where key = 'store_mode';`. pg-check:
`backend/tools/pg-check/run_remote_config_check.sh`; backend tests `tests/remote_config_test.ts` (fr and xx).

**Device (view-free; Tuning MARK "Remote config, kill switches and the YouTube store mode").**
- `Models/RemoteConfig.swift`: `RemoteConfig` (typed defaults: every kill switch on, store mode
  `Tuning.storeModeDefault` = false, the honest identity), `RemoteConfigDecoding` (strict JSON types: a number is never
  a boolean; another contract version is not read), `effective(channel:)` (an App Store build is always in store mode,
  `Tuning.storeModeForcedOnAppStore`, which is the pre-submission gate's "not switchable off for App Store users"; store
  mode forces the honest identity and turns reverse videos off, because their subtitles are made from YouTube captions),
  the cache entry (trusted offline for `remoteConfigCacheMaxAgeDays`), `RemoteConfigState` (the effective config for
  code off the main actor).
- `Services/RemoteConfigStore.swift`: fetch at launch (always) and on foreground (when older than `maxAgeSeconds`),
  cache in UserDefaults, fail-safe (a failed or unreadable reply changes nothing; no cache means the defaults), the
  build's channel kept across launches, observers on change. `Services/RemoteConfigLaunch.swift` (app only, StoreKit
  `AppTransaction` environment → channel) wires it in `OkiriApp`.
- `Services/StoreMode.swift`: `ContentRights` (official Okiri uploads are Okiri's own), `VideoPresentation`
  (immersive vs unobstructed, where Okiri's subtitles go, YouTube captions in the player, the captions note, "Watch on
  YouTube", touches reach the player, Say it), `StoreModeLayout` (player ≥ 200 pt on each side on every iPhone width;
  a clip is full width, 211 pt tall on 375-pt phones), `WatchOnYouTube`, `YouTubePlayerIdentity`, `YouTubePlayerVars`,
  `RemoteKillSwitches` (news, reverse, speech, Kiri chat, and in store mode third-party videos that need Okiri's target
  subtitles), `StoreModeClipPlan`.
- Kill switches wired: Kiri/AI chat (Converse screen, Talk and Text scenes in the feed), speech (Speak screen, speak
  prompts, Talk scenes, Say it), smart search (the For you search icon), news (news cards; stories and discover stay),
  reverse videos (compose share 0), captions overlay (Okiri subtitles over feed videos). `RemoteConfig.feature(_:)` reads
  new-feature flags. `FeedModel.remoteConfig` is injectable (tests never touch the shared state).
- `FeedModel.prepareClip` in store mode: a third-party YouTube video is ready with no Okiri caption fetch (a clip
  without a window gets the fallback window); reverse and other-audio videos are dropped; Okiri's own videos fetch as
  before.

**Views.** `Views/StoreModeViews.swift`: `StoreModeVideoPage` (the feed page: the player rectangle first, nothing in
front of it, no rounded clip, no tap targets on it; below it the creator row, title, "Okiri subtitles" for Okiri's own
videos or "Captions by YouTube", like/save/more, "N min" for a clip's full episode, "Watch on YouTube"),
`StoreModeWatchView` (YouTube's controls and captions, no transcript, no floating subtitle or fullscreen cinema),
`RemoteFeatureOffView`. Small hunks: `FeedCardPage.body` routes an unobstructed card to the store page;
`FeedPlayerDriver` and `FeedPosterFade` are internal so the store page reuses them; the subtitle overlay and Say it
follow the presentation; `WatchPlayerView.body` routes to the store Watch; the search icon and the Learn sections
check their switches.

**Player identity fix (both modes, `YouTubeEmbedView.swift`).** The host page loads with
`loadHTMLString(_, baseURL: https://<bundle id>)` (lower-cased `Bundle.main.bundleIdentifier`; fallback
`Tuning.youTubeAppOriginFallback`, the shipped ID), so the Referer is the bundle ID; `origin` and `widget_referrer`
carry the same value. `customUserAgent` is gone (the system's own user agent). The direct-embed fallback and the
injected script that drove YouTube's internal `movie_player` are gone: if the IFrame API does not come up, the page is
reloaded (up to `youTubeApiLoadAttempts`; the next load tries again) and the card keeps its poster. `modestbranding` is no
longer sent. Player parameters are fixed per page; `YouTubePlayerPool.configure` rebuilds the pages when store mode,
the identity or (in store mode) the caption language changes, and re-syncs the cards. Priming, the pool, `onError` and
the generation tags are unchanged. A remote rollback exists for the full experience only:
`update public.remote_config set value = '"legacy_origin"' where key = 'player_identity';` puts back the old
`https://www.youtube.com` origin (still with the system user agent); store mode ignores it.

**Needs a device check (cannot be verified on Linux).**
1. Playback with the honest origin and no custom user agent: a Short, a clip and a music video, in both modes; watch
   for errors 152/153 (the doc's procedure, `app-store-submission-kit.md` "Y3"). If every video fails, set
   `player_identity` to `legacy_origin` remotely while investigating.
2. Store mode: vertical swipes that start on the player still page the feed (the web view's own scrolling is off);
   taps reach YouTube's controls, CC button and logo; VoiceOver reaches YouTube's controls; the 200 pt minimum on an
   iPhone SE / mini.
3. `cc_lang_pref` picks the target language's track when the video has one.
4. TestFlight reports the sandbox environment through `AppTransaction` (so a TestFlight build follows the server).

**Open.** Okiri's own videos get Okiri subtitles only if the captions pipeline serves them: official items are not in
`videos`, so `captions` answers `not_in_pool` and the app falls back to `transcript-proxy` (signed-in learners), which the
server allows for original/licensed/public-domain official items. A `clip_commentary` official item counts as Okiri's
own on the device but is refused by the server in store mode (the device has no rights tier yet). `enrich` still uses
Supadata for pool analysis (levels, lexical profiles) in store mode; stopping it would starve the pool and is an owner
decision before submission, as is purging `video_captions` (destructive). Other Kiri entry points (if any outside
Converse and the scenes) are not gated. A YouTube logo asset is not shipped: the card uses the text form "Watch on
YouTube".

## Appendix (wave 5). Source pages, as landed (8 December 2026)

Owner ("Source pages", "Moments inside episodes", "On demand, not mirrored", "Every source gets a page; only checked
content shows"): the creator, channel or outlet name on a card opens that source's page; it works signed out, shows only
checked content, and its paid work runs once per video, on the first play.

**Backend (`source` function, `_shared/source_page.ts` rules, `source_page_handler.ts` over ports,
`source_page_store.ts`; config `SOURCE_PAGE_CONFIG`).** `GET source?kind=video|news|story|official&id=&lang=&level=&native=&country=&more=1`
returns `{v: 1, kind, id, language, level, profile {name, pictureUrl, platform, followerCount, covers, levelRange,
description}, layout, episodes, articles, sections [{id: easy|latest|popular, ids}], uploads, more}`.
- **Channels** (`video`, a `UC…` id): the channel's videos in the checked pool (`source_videos`: ready or queued, target
  audio or native captions, embeddable, not age-restricted, not made for kids, fresh metadata, playable in the
  country, not reported unplayable; plus its reverse videos with ready subtitles in the target) as full **episodes**
  whose pool clip windows are their **moments** (chapters, with a level), each with the feed's own card (`toFeedItemV2`,
  `origin.source = "source_page"`). Its other uploads come **on demand** from YouTube: a stale or missing page
  (24 h) is refreshed on open — `channels.list` + one `playlistItems.list` page of 50 + `videos.list` (3 units) — and
  "more" fetches the next page (2 units); cached in `source_pages` (profile and the raw items the checks read).
  An upload is listed only when `youtube.admit` admits it for the language (uncertain audio never on a page), it plays
  in the country, and it is neither rejected nor reported unplayable (`source_upload_exclusions`); it shows
  `levelPending` ("level appears after first watch"). Latest ~30 and Popular ~20 come from what is fetched (popular
  = by views among fetched uploads and pool videos: no 100-unit search). A rejected channel gets 404; an unknown
  channel with nothing checked gets 404; a pending one shows its checked videos.
- **Outlets** (`news`, a domain): the outlet's live stories as Okiri's level versions at the learner's level
  (`source_news_items`, `newsItemV2`), missing versions queued (`queue_level_versions`, the feed's own cap).
- **Okiri's accounts** (`story`/`official`, a reserved follow ref): the account's official videos (`official_candidates`)
  and Okiri's discover pieces (okiri.app) or stories (stories.okiri.app) (`discover_candidates_v2`).
- **Order:** "Easy for you" (levelled items within 1.5 of the learner: own band 0, a band below 1, a band above 1.5),
  then Latest, then Popular; articles newest first. **Layout** by content: ≥ 60% Shorts → `shorts`; ≥ 50% music →
  `music`; median long-form length ≥ 25 min → `podcast`; else `shows`; outlets `news`; Okiri accounts with more
  articles than videos `articles`. Header: name, picture, platform followers (YouTube subscribers), the 3 commonest
  topics, the central 80% band range ("Mostly A2–B1").
- **Caps:** opens per install (20/min, 400/day) and per hashed IP (60/min, 2,000/day) via `anon_limits`; YouTube fetches
  need an install id (30/day/install, 120/day/IP) and the day's **`source_page` reserve** (600 units, ledger kind
  `source_page`, `try_reserve_youtube_units`; `ingest` subtracts the unspent reserve from its own allowance). A refused
  fetch serves the cache or the pool (`uploads: "stale" | "unavailable"`).
- **First play** (`POST source {action: "play", videoId, channelId, language}`): a video already in the pool costs
  nothing (it is marked played); an upload must still pass the checks, then needs an install id, 25/day/install,
  100/day/IP and 1,500/day globally (`source_page_plays`), and is added to the pool as a candidate (`upsert_pool_videos`,
  source `channel`; a channel outside the approved pool gets follower-only visibility in the feed by 0018's trigger).
  `videos.first_played_at` puts it first in `enrich_queue`. The app's `captions` call fetches its native captions once;
  **enrich now reads those stored captions** (`_shared/captions_reuse.ts`) instead of paying Supadata again, so the
  transcript, level and moments are paid once per video and shared.
- **Migration 0031** (for review; after 0030): `source_pages`, `videos.first_played_at`, `enrich_queue` re-created
  (played first, otherwise unchanged), `source_videos`, `source_upload_exclusions`, `source_news_items`,
  `prune_source_pages` (daily, pages not opened for 30 days). No learner or install data (no user id): deletion is
  unchanged. pg-check: `backend/tools/pg-check/run_source_pages_check.sh` (fr and xx).
- **Contract:** `source_page` joins `CANDIDATE_SOURCES` (TS and Swift); events: `source_page_open {kind, ref, from,
  itemId?, layout?, resumed?}` and `follow`/`unfollow` surface `source_page` (fixture + `events_v2_catalog.ts`, synced).

**Device (Tuning MARK "Source pages").** `Models/SourcePageWire.swift` (lenient decode); `Services/SourcePage.swift`
(`SourcePageModel.build`: header text, sections per layout — Shorts grid; Easy for you / Best moments / Episodes /
Popular; Easy for you / Highlights / Episodes; songs; "At your level" articles — "You were watching … — Keep watching
from here" from the opening clip's end when ≥ 20 s remain, play targets: a hard episode (≥ 1 band above) opens on its
easiest moment, an unplayed upload goes through the first-play call, "more" merges); `SourcePageService.swift`
(signed-out client); `FeedModel+SourcePage.swift` (query, `openedSourcePage` = the event plus `FeedSignal.openedSource`
on the opening card, topic +0.05 and creator +0.15, lighter than a follow; Follow/Unfollow through FE-22's list with
surface `source_page`). `Views/SourcePageView.swift` is presented from `FeedView` by `FeedCardActions.onOpenSource`.
Tests: `SourcePageTests` (fr, xx), backend `tests/source_page_test.ts` (fr, xx).

**Not built / open.** A "Listen" mode for podcasts (YouTube embeds must show the player); songs' lyric captions beyond
the existing caption path; reverse subtitles made on demand for a page's native-language videos (only the scheduled
`reverse` job makes them; a page lists reverse videos that already have them); smart-search and Following-list entry
points to pages (`SourcePageOrigin.search`/`.follows` exist, unrouted); Okiri follower counts (only platform followers
are shown); licensed podcasts and creator-programme members.

## Appendix (wave 5). Integration verification (8 December 2026)

Eight packages landed together: first open and sign-up (0029), the card overhaul and headline sandwich, reverse videos
and look-alike words (0030), source pages (0031), remote config and store mode (0032), TTS routing (0033), news
quality and content seeding (0034), and the privacy follow-ups (0035). Migration numbers 0029–0035 are unique with no
gap; nothing was renumbered.

**Checks on the combined tree.** Linux harness, all lints, the content validator (`--full`), the Node shim and
`deno task check`/`test`, `sync_feed_fixtures --check`, `swiftc -parse` on every view, component, `ContentView` and
`OkiriApp`, all 17 package pg-checks, and a new whole-chain check, `backend/tools/pg-check/run_full_chain_check.sh`:
0002→0035 in order on a fresh Postgres 17 (stub `pg_cron`/`pg_net` extensions in `ext_stubs/` so the guarded cron
blocks really run; the optional pgvector 0006 and the owner-only 0024 skipped), then 0029 onwards re-applied.
`user_data_coverage()` reports nothing uncovered; 24 cron jobs; `ingest_runs_job_check` carries `reverse`,
`news_quality` and `pack_pregen` (the live constraint is the 0016 list, so 0030's drop-and-re-add is safe).
No closure-valued ternary in any view.

**Contracts checked across packages.** `SourceRef` ids match what `source` accepts (channel `UC…`, outlet domain from
`newsCredit.outletId`, `okiri.app`/`stories.okiri.app` for kind story); `FeedView` sets `onOpenSource`. `nativeHeadline`/
`targetLine` are filled by `feed` from `original_lines` and read by the card. `original_tone_flags` (0029) reads
`tone_ok` through `to_jsonb`, so it works before and after 0034. Remote-config switch names agree on device, server
config and the 0032 seed; the TTS flags (`tts_cloud`, `tts_shared_cache`, `tts_premium`) default on when absent.

**Fixes made in integration.**
- Store mode now also pauses the `reverse` job's subtitle stage (`ReverseJobPorts.storeMode`, read from
  `remote_config_snapshot`; an unreadable config counts as on). Before, the hourly job kept fetching YouTube caption
  text through Supadata and turning it into AI subtitles while store mode was on. Ingest still runs. Test in
  `reverse_test.ts`.
- Source pages list no reverse videos while the `reverse_videos` switch is off or store mode is on
  (`SourcePageModel.build(…, allowsReverse:)`, `FeedModel.sourcePageAllowsReverse`), as the feed composes none.
  Test in `SourcePageTests`.
- Reverse AI subtitle lines are tagged with the feed's language (`.target(code:)`), not the `.french` default.
- `delete_user_data` (0035) also removes the per-learner daily counters whose kind names the account
  (`tts_chars:<uuid>`, `tts_standard_chars:<uuid>`, `tts_premium_chars:<uuid>`, `lesson_user:<uuid>`,
  `news_demand:<uuid>`); asserted in `privacy_check.sql`.

**FE-1 fast suite on the combined tree** (French and xx, seed 1; wave 4 in brackets): A1–B1 comfort 68.2% (70.5%),
below floor 0.3%; session success 85.7% (84.9%), placed 80.3–91.9%, true beginner 69.2% (62.6%); taste recall
6.0% session 1 (6.0%), 14.0% from session 3 (11.1%); media share min 74.4%, learning share 18.2%, news share 16.3%;
12.9 nodes per 20, worst Gini 0.31. Gates: G1, G2, G3a, G4 (component), G6, G7, G9, G10, G11a, G12, G14, G15, G16, G17
pass; G11b passes in ProfilingGateTests (17/18 tailored); G13 is asserted in the release build only; G3, G4
(absolute), G5, G8 and G17b stay pending. The comfort dip (−2.3 points) comes from the first-open mix putting
discover, news and trending beside the starter set for A1–A2 learners; the true beginner's comfort share is 57.9%.
