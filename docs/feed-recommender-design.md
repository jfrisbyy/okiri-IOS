# Okiri For you: recommender design

**Status: proposal for the owner, December 2026.** Nothing here is built yet. Every schema change
and function is shown to the owner before deployment, as already decided.

**Builds on:**
- [`feed-algorithm-research.md`](feed-algorithm-research.md): how TikTok, Instagram, YouTube and X
  do it, with sources;
- the existing on-device engine: `FeedItem`, `FeedTaste`, `FeedRanker`, `FeedSourceService` and
  `FeedModel`;
- the owner decisions in [`redesign-spec.md`](redesign-spec.md),
  [`redesign-pass2-spec.md`](redesign-pass2-spec.md) and
  [`redesign-pass3-notes.md`](redesign-pass3-notes.md).

---

## 0. Summary

**The goal.** Every learner's For you is tailored to them. A learner who likes basketball gets
basketball, then sports, then the occasional adjacent thing they turn out to love. Every card is
also *comprehensible and useful* at their level.

**The shape.** This is the industry funnel at startup scale.

1. **Server (Supabase).** The shared clip pool is enriched with:
   - a topic hierarchy;
   - a multilingual text embedding (v2);
   - transcript difficulty and a lemma list.

   A Postgres function returns about 150 candidates per request from several sources, each with
   a quota: interest topics, adjacent topics, embedding neighbours (v2), co-engagement neighbours
   (v2), trending among similar learners, fresh, vocabulary reinforcement and exploration.
2. **Device (iOS).** It does the following:
   - scores each candidate with a **value model**: predicted completion, like, save, share,
     skip and not-interested, **plus learning value**. Learning value is known-word coverage of
     the clip's transcript against the learner's own known words, which never leave the phone;
   - re-scores the queue after **every swipe** using a session interest vector;
   - applies the existing composition rules (creator spacing, kind runs, learning-card cadence)
     plus new topic and level-mix rules.
3. **Events.** Every impression and action is logged to Supabase. Nightly jobs turn the logs
   into item stats, co-engagement neighbours and long-term user profiles. Later, they become
   training data for learned models.

**Cold start without an interest picker.** A curated starter session spans 12 domains at the
learner's level. A per-domain Thompson-sampling bandit learns from the first swipes, and the
session vector re-ranks after each card. Personalisation is visible by card 4 or 5.

**Roadmap**

| Version | What | When |
|---|---|---|
| **v1: heuristics** (ship now) | Topic hierarchy tagging in the pool; hierarchical affinity on device; multi-source candidate RPC; comprehensibility from lemma coverage; curated first session; domain bandit; event logging and dashboard | With the clip-pool backend |
| **v2: embeddings** | pgvector HNSW over multilingual embeddings; user long-term and session vectors; item-to-item and co-engagement neighbours; MMR diversity; vocabulary-reinforcement source | Pool of about 5k+ items and a few hundred daily learners |
| **v3: learned ranking** | Per-action logistic regression, then GBDT, trained on logged impressions; weights shipped to the device as config; online weight tuning by A/B; optional "Is this your kind of thing?" survey chip; trained two-tower retrieval later | About 1M logged impressions (rule of thumb, not a hard threshold) |

**Owner decisions needed** are listed in §13.

---

## 1. Where the engine is today

| Piece | Today | Limitation this design fixes |
|---|---|---|
| `FeedTopic` | 18 flat topics mapped from the YouTube `categoryId` (uploader-chosen) and the news category | No "basketball" level: sports is the finest grain, and every sport is one bucket. "People & Blogs" (22) becomes lifestyle, a huge, meaningless bucket. There is no food, beauty, animals or "learn French" topic. |
| `FeedTaste` | One affinity per topic, from −1 to 1; deltas per signal from `Tuning`; seen and liked id lists; muted topics and creators; local only | No generalisation between related topics; no session vs long-term split; no decay; not synced, so it is lost across devices |
| `FeedRanker.baseScore` | affinity×1.0 + levelFit×0.8 + freshness×0.4 + target-audio bonus 0.3, plus a 15% exploration bonus and jitter | No item quality signal (completion rate); no learning value; YouTube items have `level: nil`, so level fit is a constant |
| Composition | Creator spacing 4, kind run ≤ 3, insert cadence, inserts ≤ `feedMaxInsertShare`, Today pinned first | Good, and kept as is. Missing: topic-run limits and a level mix |
| `FeedSourceService` | The phone calls YouTube charts and search directly | Already superseded by the owner decision: a server-side shared clip pool |
| Signals (`FeedSignal`) | watched fraction, fast skip under 2 s, like/unlike, save/unsave, not interested, opened full, looked up a word | Share (a `ShareLink` exists in `FeedSheets` but records nothing), rewatch/loop, too hard/too easy and impressions are not captured. Nothing is sent to a server. |

The composition layer and the `Tuning` discipline are sound. The design **keeps `FeedRanker`
as the final, on-device stage** and replaces what feeds it.

---

## 2. Content representation (server, per pool item)

Each item is a Short, a clip window of a long video, or a news article.

### 2.1 Topic hierarchy

The hierarchy has three levels. **Level 1 equals today's `FeedTopic` cases, plus a few new
ones**, so the "What it learned about you" bars and saved data keep working.

| Level 1 (domain) | Level 2 (examples) | Level 3 (entities, open-ended) |
|---|---|---|
| sports | basketball, football (soccer), rugby, tennis, cycling, motorsport, combat sports, athletics, winter sports | NBA, Ligue 1, PSG, Tour de France, Wembanyama |
| music | French rap, pop, chanson, electro, rock, covers and live sessions | artists |
| food *(new)* | recipes, pastry, street food, restaurants, wine and cheese | chefs, dishes |
| beauty & fashion *(new)* | makeup, skincare, fashion, hair | |
| animals & nature *(new)* | pets, wildlife, outdoors | |
| learn French *(new)* | learner-friendly channels, slow French, grammar explainers | channels |
| travel, comedy, film, gaming, science, tech, culture, history *(new)*, news, politics, economy, society, environment, lifestyle, education | about 5–12 children each | |

The table has about 25 level-1 domains and roughly 150–250 level-2 topics. Level 3 is open:
entities are created as they appear and are mainly useful for search and "why".

**Table `topics`**: `id`, `parent_id`, `depth`, `slug`, `label_en`, `wikipedia_urls[]` (for
YouTube mapping), `description_en` (used for embedding centroids in v2), `sensitive` (a flag for
themes to cap, as TikTok does).

### 2.2 How each item gets its topics

The sources below are in order of trust. Each writes `item_topics(item_id, topic_id, weight,
source)`.

| Source | Cost | Quality | Notes |
|---|---|---|---|
| **Curated channel defaults** | Free, set once per channel at curation | High | Most volume comes from thousands of curated channels (owner decision). Each channel gets 1–3 default topics at level 2, for example "Basket Infos → sports/basketball". This is the cheapest and best source. |
| **YouTube `topicDetails.topicCategories`** | Free: it comes in the same `videos.list` call | Medium | Wikipedia URLs giving "a high-level description of the video's content" ([API docs](https://developers.google.com/youtube/v3/docs/videos)). Map the known URLs (Basketball, Association_football, Hip_hop_music, Food, …) to nodes via `topics.wikipedia_urls`. *Inferred:* the coverage of sport-level pages needs checking on a sample of pool videos. |
| **`snippet.categoryId`** | Free | Low | A fallback to level 1 only, as today. |
| **LLM classifier** | About $0.0001–0.001 per item | High | Classify title, description, tags and the first ~150 transcript words into **existing node ids only** (a constrained JSON output), up to 3 nodes with weights. Use the existing OpenRouter key from a scheduled Edge Function. Run only on shortlisted items, which already get transcripts. |
| **Embedding nearest centroid** (v2) | Negligible | Medium | Cosine between the item embedding and each topic's description embedding. Fills gaps and flags disagreements. |

Weights are normalised to sum to 1 per item. A parent node is never stored explicitly; it is
implied through `parent_id`.

### 2.3 Learning features, from the transcript of the window actually played

| Feature | How it is computed | Used for |
|---|---|---|
| `cefr_estimate` | Speech rate (words/s), mean sentence length, and the share of tokens outside the top 1k/2k/5k frequency lemmas → A1…C1 (the pass-3 decision: "speech rate, word frequency and sentence length") | Level fit before coverage is known; the server-side level filter |
| `lemma_ids int[]` | Unique lemmas in the window, as ids into a French frequency list (for example Lexique; **check the licence**), about 40–120 per 40 s clip | **On-device coverage** against the learner's known words |
| `freq_profile` | Share of tokens in frequency bands 0–500, 500–1k, 1–2k, 2–5k and 5k+ | Coverage estimate for learners with few tracked words |
| `wps` | Words per second | Beginner filter and the speed-control default |
| `audio_lang`, `has_fr_captions`, `caption_source` (native / auto / translated) | From metadata and the transcript waterfall | Eligibility; support level |
| `learner_friendly` | Set by curation for "learn French" channels | Beginner boost |

### 2.4 Text embedding (v2)

- **Input:** title, description, tags and transcript excerpt, truncated to about 512 tokens.
- **Model:** a **multilingual** model.
  - Option A: `multilingual-e5-small` (384 dims, MIT licence, French supported, `passage: `
    prefix), self-hosted on a small worker.
  - Option B: a hosted multilingual embedding API.
  - **Not** Supabase's built-in `gte-small`: its documentation says it is English-only.
- **Storage:** `vector(384)`, with an HNSW index using `vector_cosine_ops`.

### 2.5 Quality and popularity, from Okiri's own events

**Table `item_stats`**, rolled up nightly or hourly per item and **per level band**:
- impressions, starts, completions (≥ 80% of the window), fast skips, likes, saves, shares,
  not-interested counts, word taps, average completion fraction.

**Smoothed rates (empirical Bayes):**

```
rate = (successes + k · prior) / (trials + k)
```

- `prior` comes from the item's **channel** average, else the kind-and-level average.
- `k` is about 20.
- A new item therefore starts at its channel's quality and earns its own number as evidence
  arrives.

**YouTube statistics** (viewCount) may be used only as a freshly fetched popularity hint, kept
for no more than 30 days (see §11).

---

## 3. User representation

| Part | What | Where it lives | Update |
|---|---|---|---|
| **Long-term topic affinity** | Sparse map `topic_id → a ∈ [−1, 1]` over all three levels | Device (`FeedTaste`), mirrored to server `user_feed_profile` | Every signal, with a half-life decay of about 30 days applied on read |
| **Session affinity** | Same map, separate | Device only | Every signal; half-life of about 10 content cards; reset after 30 min idle |
| **Domain bandit state** | `Beta(α, β)` per level-1 domain | Device, mirrored | Each content card's outcome |
| **Creator affinity and blocks** | `creator → score`, plus not-interested creators | Device, mirrored | As today |
| **Long-term embedding** (v2) | Weighted mean of embeddings of positively engaged items, with exponential decay | Server (computed), cached on device | Nightly, plus incremental on ingest |
| **Session embedding** (v2) | Exponential moving average of embeddings of this session's engaged items (negative for fast skips) | Device | Every swipe |
| **Level** | CEFR (the displayed level and the engine's ability estimate) | Device (existing) | Existing engine |
| **Known words** | Lemma set: mastered + in review + "known" by frequency rank below the estimated vocabulary size | **Device only** | Existing mastery engine |
| **Difficulty tolerance** | Running estimate of the comfortable coverage level, from too-hard/too-easy chips, fast skips on low-coverage clips, word-tap rate and English-subtitle toggles | Device, mirrored | Each signal |

### 3.1 How "basketball → sports → other sports" works (v1, no ML)

**Hierarchical propagation on write.** A signal with delta `δ` on an item tagged `basketball`
(weight 1) updates:

```
a[basketball] += δ
a[sports]     += 0.5 · δ          // parent   (Tuning.feedTasteParentShare)
a[sports/*]   — untouched         // siblings are NOT written
```

**Read with back-off.** The affinity of an item for topic `t` is:

```
A(t) = a[t] + 0.5 · a[parent(t)] + 0.25 · a[grandparent(t)]
```

Then `aff(item) = Σ w_item,t · A(t)`.

**Result:** after three liked basketball clips (`δ = 0.3` each):

| Topic | Affinity |
|---|---|
| basketball | `a = 0.9`, so `A ≈ 0.9 + 0.5·0.45 = 1.1` (clamped to 1) |
| football (sibling) | `A = 0 + 0.5·0.45 ≈ 0.23` |
| cooking (unrelated) | `A = 0` |

So the feed leans heavily to basketball, gives football a modest lift, and lets the
**exploration slots** test football, tennis and others. A completed football clip then earns
football its own affinity.

This is the "generalise up quickly, go sideways by testing" rule from the research (§6.3).

**v2 adds two more generalisation paths:**
- **embedding neighbours**: content similarity, for example "streetball" clips that carry no
  basketball tag;
- **co-engagement neighbours**: behavioural similarity, for example basketball fans who also
  finish sneaker-culture clips.

These are separate candidate sources. The ranker arbitrates between them.

---

## 4. Candidate generation (server)

### 4.1 Request

The device calls `rpc('feed_candidates', …)` when its local queue drops below about 30 unseen
candidates, on launch, and on pull-to-refresh. It sends:
- top long-term and session topic ids with weights (about 20 numbers);
- the domain bandit samples for this request;
- level and difficulty tolerance;
- hidden kinds and blocked creators and topics;
- (v2) the session embedding;
- `request_id`.

The server keeps `user_seen` itself.

### 4.2 Sources and quotas

About 150 candidates per request.

| Source | v1 quota | v2 quota | Query |
|---|---|---|---|
| **Interest topics** | 40% | 25% | Items tagged with the user's top 8 topic nodes (sampled proportionally to `A`, children included), at a level band of ±1, ordered by smoothed completion rate × freshness |
| **Adjacent topics** | 10% | 5% | Siblings and children of top nodes the user has *not* engaged with yet (basketball → football, tennis) |
| **Embedding neighbours** | — | 20% | pgvector ANN on `0.6·session_vec + 0.4·longterm_vec`, filtered by level band and eligibility (`hnsw.iterative_scan = relaxed_order`) |
| **Item-to-item** | — | 15% | For the last 5 positively engaged items: embedding neighbours and co-engagement neighbours (`item_neighbors`) |
| **Trending in Okiri** | 15% | 10% | Highest smoothed like + share + completion over the last 48 h **among learners in the same level band** |
| **Fresh** | 10% | 5% | Items published in the last 72 h (news, new uploads from curated channels), matched to level |
| **Vocabulary reinforcement** | — | 5% | Items whose `lemma_ids` overlap the learner's current "Learning" words. The device sends their ids (a small list of what is being learned, not the whole vocabulary); see §11 |
| **Exploration** | 15% | 15% | Domains drawn from the bandit posterior (Thompson sampling), restricted to high-quality items (smoothed completion above the band median) and **trial items** (§7.3) |
| **Search-derived** | 10% when the learner searched in the last 7 days | same | Topics derived from recent searches (a pass-3 decision: search is a strong taste signal) |

Quotas are `Tuning` values (or a server-side `ranker_config` row), not literals. Unfilled quota
flows to the interest source. **Each candidate carries `source` and `source_score`.** YouTube
found that passing these to the ranker matters, and they are logged with the impression.

### 4.3 Eligibility filters (in SQL, before ranking)

An item is eligible only if all of the following hold:
- status is active and metadata was refreshed within the last 30 days;
- it is embeddable, not age-restricted, and safe-search clean;
- the audio is in French, or (for clips) French captions exist;
- `cefr_estimate` is within [level − 2, level + 2];
- it is not in `user_seen` within 30 days (or ever, for items the user completed);
- its creator and topics are not blocked;
- it is not a blocked kind;
- it does not breach the sensitive-theme cap.

### 4.4 Shape of the function

One SQL function with a CTE per source, then `UNION ALL`, then dedupe. The pseudo-SQL below is
illustrative:

```sql
-- illustrative
with prefs as (...),
interest as (
  select i.id, 'interest' as source, s.completion_rate_smoothed * fresh_decay(i.published_at) as source_score
  from item_topics it
  join prefs p on it.topic_id = any(p.topic_ids_with_children)
  join content_items i on i.id = it.item_id
  join item_stats_band s on s.item_id = i.id and s.level_band = p.level_band
  where eligible(i, p)
  order by source_score desc limit (p.quota_interest * 3)       -- over-fetch, sample later
), ...
select distinct on (id) * from (interest union all adjacent union all trending ...) c
order by id, source_score desc;
```

---

## 5. Ranking: the value model (device)

### 5.1 The score

For learner `u` and candidate `i`:

```
V(u,i) =  w_c · P̂(complete)  + w_l · P̂(like)   + w_s · P̂(save)  + w_sh · P̂(share)
        − w_k · P̂(fast skip) − w_n · P̂(not interested)
        + w_L · Learning(u,i)
        + small terms: freshness (news), target-audio bonus, exploration bonus (explore slots only)
```

**Starting weights** are named in `Tuning`, tuned later by experiment (§9):

| Weight | v1 value | Why |
|---|---|---|
| `w_c` completion | 1.0 | The strongest signal on every platform; completion fraction is duration-normalised |
| `w_l` like | 0.5 | Common and weak (X uses 0.5) |
| `w_s` save (bookmark) | 1.5 | Rare, high intent |
| `w_sh` share | 2.0 | Rarest, highest intent (Reels, Mosseri) |
| `w_k` fast skip | 0.8 | Implicit negative |
| `w_n` not interested | 6.0 | Negatives need large weights (X: −74 against a like of 0.5) |
| `w_L` learning | 1.0 | **Okiri's edge**; owner decision on the balance (§13) |

### 5.2 v1 predictions (heuristic, in the form v3 will learn)

Each `P̂` is a logistic function of a few features, with **hand-set coefficients** in `Tuning`.
v3 learns the same coefficients, so the code shape does not change.

```
P̂(complete) = σ( logit(item.completion_rate_smoothed[band])
               + β_aff  · aff(u,i)                        // hierarchical topic affinity (§3.1)
               + β_sess · sessionAff(u,i)                 // session topic affinity
               + β_cre  · creatorAff(u,i)
               + β_fit  · comprehensibility(u,i)           // hard clips get abandoned
               + β_src  · sourcePrior(source) )
P̂(like), P̂(save), P̂(share): same form, from the item's own smoothed rates
P̂(fast skip) ≈ σ( logit(item.skip_rate) − β_aff·aff − β_fit·comprehensibility )
P̂(not interested) ≈ σ( logit(item.ni_rate) − β·aff + β·[topic or creator near a muted one] )
```

### 5.3 Learning value

**Coverage** is computed on device: `c = |lemma_ids ∩ known| / |lemma_ids|`, weighted by token
frequency in the clip. "Known" has two parts:
- the tracked known set: mastered, plus in review with retrievability ≥ 0.7;
- the **assumed known** set: frequency ranks below an estimate of the learner's vocabulary size
  for their level.
  - Proposed: A0 = 0, A1 ≈ 500, A2 ≈ 1,000, B1 ≈ 2,000, B2 ≈ 4,000, C1 ≈ 8,000 lemmas.
  - These are rough, need calibration, and live in `Tuning`.

**Comprehensibility `f(c)`.** The research target is about 95% coverage for listening and 98%
for reading (research §6.6). Support (subtitles, English on tap, slow speed) widens the window
for beginners.

| Learner support | f = 1 plateau | Falls to 0 at | Above the plateau |
|---|---|---|---|
| Day-one / A0–A1 (French + English subtitles, 0.75×) | c ∈ [0.80, 0.95] | c ≤ 0.65 | Gentle decline to 0.7 at c = 1 |
| A2 (French subtitles, English on tap) | [0.88, 0.97] | 0.75 | to 0.6 at 1.0 |
| B1+ (French only) | [0.92, 0.98] | 0.82 | to 0.5 at 1.0 (too easy: nothing new) |

The windows shift with the learner's measured **difficulty tolerance** (§3).

**Usefulness of the new words:**
- `u_new` = number of unknown lemmas in the clip that are frequency rank ≤ vocab + 2,000 (the
  "next words to learn"), capped at 5, divided by 5.
- `u_learning` = 1 if the clip contains at least 2 words the learner is currently learning
  (reinforcement), else 0.

The combined term:

```
Learning(u,i) = f(c) · (0.6 + 0.4 · u_new) + 0.3 · u_learning
```

**Before transcripts exist for an item** (the news card, or a clip being prepared), use
`levelFit(cefr_estimate)` as today. News articles use the article text, through the same lemma
pipeline.

### 5.4 Why the device ranks

- The known-word set is on the device and stays there (privacy, §11).
- It can re-rank after every swipe with no round trip. Monolith's main finding is that
  real-time updates win.
- It works offline from cache.
- `FeedRanker` already does this. Only the inputs change.

The server ranks only within each source, by `source_score`.

---

## 6. Re-ranking and composition (device, `FeedRanker.compose`)

The existing rules stay. New ones are marked **new**.

| Rule | Value | Status |
|---|---|---|
| Today card pinned first | once per feed | existing |
| No creator repeat within N content cards | `feedCreatorSpacing` = 4 | existing |
| No more than N of one kind in a row | `feedMaxKindRun` = 3 | existing |
| **No more than 2 in a row from the same level-2 topic** | `feedTopicRunMax` = 2 | **new** (TikTok's same-sound and same-theme rule) |
| **No level-1 domain above 40% of a 12-card page** (unless the learner has fewer than 3 positive domains) | `feedDomainPageShareMax` = 0.4 | **new** |
| **Level mix per page**: about 70% in the comfort window, 20% easy wins (higher coverage), 10% stretch (`stretch` flips this to 50/10/40) | `feedLevelMix*` | **new** (replaces the single level-fit term) |
| **Exploration slots**: at most 2 per 12 cards; never in the first 2 content cards of a session (the cold-start starter session in §7.1 is the exception: it is exploration by design) | `feedExplorationShare` = 0.15 (existing value, now slot-based) | changed |
| **Sensitive-theme cap**: at most 1 per 12 cards for topics flagged `sensitive` | `feedSensitivePerPage` = 1 | **new** (TikTok 2021/2023) |
| **Diversity** (v2): greedy MMR, `score − λ·max cos(emb_i, emb_already_placed)`, over the last 6 cards | λ = 0.3 | **new** |
| Learning inserts (quick check, speak prompt, micro lesson, progress, and the Talk and Text scenes) at their cadences; **inserts ≤ `feedMaxInsertShare` of content** | existing | existing ("For you is always mostly media") |
| Never show what was seen; seen items return only to keep a page from going empty | existing (`feedSeenCap` 400 on device + server `user_seen`) | extended |
| **Re-score the unshown queue after every content-card exit** using the session affinity and embedding | — | **new** |

**"Why you're seeing this"** gains these reasons:
- "Because you watch basketball" (topic, level 2);
- "More sports, since you like basketball" (adjacent);
- "Uses words you're learning" (vocabulary reinforcement);
- "Easy win at your level";
- "Popular with A2 learners this week" (trending);
- "Something new, to see if you like it" (exploration, existing).

---

## 7. Cold start, without an interest picker

The owner wants languages only at onboarding.

### 7.1 The first session (designed, curated)

1. **Starter set.** The team curates about 36 items per level band (beginner, A2, B1+): 3 per
   domain across 12 domains. Each is a short (≤ 45 s), proven-completion, learner-friendly or
   high-coverage clip. They live in the pool with a `starter_band` tag, and the first page is
   cached in the app bundle so card 1 shows in under a second (pass 2: speed).
2. **Order.**
   - Today card, then three broad-appeal openers (music, animals, food or comedy), then one
     card per remaining domain, interleaved.
   - The first micro lesson comes at its normal cadence (`feedMicroLessonEvery` = 6 content cards today).
   - Never two cards from one domain in a row.
3. **Learn from every swipe.** Outcomes per card:

| Outcome | Bandit update | Affinity deltas |
|---|---|---|
| Completed (≥ 80%) or rewatched | domain α += 1 | +watched |
| Like / save / share | α += 1 (+1 extra for save or share) | +like / save / share |
| Watched 30–80% | none | small + |
| Fast skip (< 2 s) on a clip **inside** the comfort window | β += 1 | skip delta |
| Fast skip on a clip **below** the comfort window (too hard) | β += 0.3 | skip delta × 0.3, plus a **difficulty** signal |
| Not interested | β += 3 | as today |

   **Disentangling "boring" from "too hard"** is the learner-specific twist. A skip on an
   incomprehensible clip should not teach the feed that the learner hates sports.
4. **By card 4 or 5**, the session re-score is in effect: domains with α > β get the next
   interest slots, and their level-2 children are tried.
5. **By card 12–15**, the feed is personalised. Starter items remain the fallback for exploration
   slots in domains with no data.

**Priors:**
- Bandit priors are `Beta(1 + 5·p_d, 1 + 5·(1 − p_d))`, where `p_d` is the population completion
  rate of domain `d` at that level. Popular domains get explored first, but nothing is ruled out.
- The device region from the locale (US, UK, Canada, Australia) is a *weak* prior on level-3
  entities only, for example NBA over Premier League, and on English-audio "shows you like" if
  the beginner proposal is adopted. TikTok explicitly gives locale "lower weight".

### 7.2 The returning learner on a new device

At sign-in, the server's `user_feed_profile` (long-term affinity, bandit state, blocked creators
and topics) is pulled. A guest's on-device taste uploads at account creation, alongside the
existing progress migration.

### 7.3 Item cold start (new pool items)

- **Prior:** a new item starts with its channel's smoothed rates (§2.5).
- **Trial budget:** each new item gets up to 50 impressions per level band through exploration
  slots, served to learners whose affinity matches its topics. This is the widely reported (but
  unverified) TikTok small-audience-first pattern, made explicit.
- After the trial, its own smoothed rates decide. Items far below their channel's average stop
  being nominated, except by direct similarity.

---

## 8. Exploration

| Mechanism | Version | Detail |
|---|---|---|
| **Domain Thompson sampling** | v1 | Per learner, per level-1 domain, `Beta(α, β)` as in §7.1. Each request samples a score per domain. Exploration slots go to the top samples among domains with low evidence (α + β < 20) or no positive affinity. |
| **Adjacent-topic source** | v1 | Systematic "sideways" tries within liked domains (§4.2). |
| **Item trial budget** | v1 | §7.3. |
| **Exploration slot share** | v1 | 15% (existing `feedExplorationShare`), slot-based, never two in a row. |
| **Propensity logging** | v1 | Every impression logs `explore` (bool) and `propensity` (the probability the slot policy had of choosing it). This makes unbiased offline replay possible later (Li et al., 2010). |
| **Contextual bandit over sources** | v3 | Learn per-learner source quotas (LinUCB or Thompson sampling over the source mix) instead of fixed quotas. |

---

## 9. Feedback loop and evaluation

### 9.1 The loop

```
device logs events ─▶ feed_events (append-only)
     hourly:  item_stats (per level band), trending
     nightly: item_neighbors (co-engagement, embedding), user_feed_profile (long-term),
              metrics rollups, metadata refresh (≤ 30 days), purge expired raw events
     weekly (v3): retrain per-action models → ranker_config (coefficients) → device fetches
```

### 9.2 Metrics (dashboard on Supabase, per the owner decision)

| Kind | Metric | Definition | Target direction |
|---|---|---|---|
| Retention (north stars) | Day-1 and day-7 return | Pass-3 decision | ↑ |
| | Streak days per week | Existing streak rule | ↑ |
| Feed quality | Completion rate | Completed impressions ÷ video impressions | ↑ |
| | Fast-skip rate | Skips under 2 s ÷ impressions | ↓ |
| | Save rate, share rate | per 100 impressions | ↑ |
| | Not-interested rate | per 1,000 impressions | ↓ |
| | Cards per session; session minutes | | ↑ (guardrail: no runaway sessions; no goals, per pass 2) |
| Learning | **Comprehensible minutes** | Minutes watched on clips with f(c) ≥ 0.8 | ↑ (proposed headline learning metric) |
| | Feed words learned | Words first met or tapped in a feed clip that later reach mastery (proven, per the pass-3 rule) | ↑ |
| | Learning-card engagement | Answered ÷ shown, for quick checks, micro lessons and scenes | ↑ (pass 3) |
| | Too-hard rate | Too-hard chips plus fast skips on below-window clips, per 100 | ↓ |
| Diversity and health | Distinct level-2 topics per 20 cards | | stable, not collapsing |
| | Creator concentration | Gini over creators in a learner's last 100 cards | ↓ |
| | Catalogue coverage | Share of active pool items shown at least once in 7 days | ↑ |
| | New-item time to 50 impressions | | ↓ |
| Personalisation proof | Lift vs the non-personalised holdout | Completion and day-7 return, personalised vs a 5% "popular at your level" holdout | ↑ |

### 9.3 Offline and online evaluation

**Offline (v2+): replay with "rollback".** Predict a learner's *next* completed item from their
history up to that point, never from a random hold-out, as YouTube warns. Report recall@20 and
NDCG on next-day data.

**Online.**
- Assign users to arms by `hash(user_id, experiment_id) mod 100`. Store the arm on
  `feed_requests`.
- Keep a **permanent 5% holdout** on a "popular at your level" ranking. It shows that
  personalisation is worth it and catches regressions.
- With a few hundred daily users, only large effects are detectable. Use the holdout,
  before/after comparisons and offline replay until traffic allows real A/B tests.

**Survey chip (v3, owner decision).** Rarely (≤ 1 per 50 cards, randomly sampled), show "Is this
your kind of thing? Yes / No" on a card's end. This calibrates engagement against true interest,
as Meta's UTIS does: its earlier heuristics had only 48.3% precision.

---

## 10. Data: events, tables and indexes

### 10.1 Events the app must log

The device holds a local queue. It flushes every 20 events, every 30 s, on background, and at
session end. Events carry a client `event_id` (UUID) for idempotency.

| Event | When | Payload (besides the common fields) |
|---|---|---|
| `session_start` / `session_end` | App foreground and background, or 30 min idle | entry point; cards seen |
| `request` | Candidates fetched | `request_id`, counts per source, `ranker_version`, experiment arms |
| `impression` | Card ≥ 50% visible for ≥ 300 ms | `position`, `source`, `source_score`, `value_score`, `explore`, `propensity`, `coverage`, `why_reason`, kind |
| `view_end` | Card leaves the screen | `dwell_ms`, `watched_ms`, `window_ms`, `completion` (0–1), `max_progress`, `loops`, `speed` (0.75/1), `subs_mode` |
| `like` / `unlike` | Heart | — |
| `save` / `unsave` | Bookmark | — |
| `share` | `ShareLink` completed (today nothing is recorded) | target type if available |
| `not_interested` | Details sheet | `reason`: `content` / `creator` / `too_hard` / `too_easy` |
| `difficulty_chip` | "Too hard? Easier / Fine" | `answer` |
| `open_full` | "Full episode" or "Open original" | — |
| `word_tap` | Subtitle word tapped | `lemma_id`, `known_before` (bool), `t_ms` |
| `translate_toggle` | English subtitles on or off | `on` |
| `say_it` | Copy-the-subtitle attempt | `score` |
| `quick_check` / `micro_answer` / `scene_turn` | Learning cards | `correct`, `concept_id` / `gap_id` |
| `search_topic` | A search was made | **derived `topic_ids` only**, not the query text (pass 3: search history stays on the device; §13) |
| `feed_reset` | "Reset what it learned" | — |
| `survey` (v3) | Survey chip | `answer` |

**Common fields on every event:** `event_id`, `user_id` (or guest id), `session_id`,
`item_id` (nullable), `ts_client`, `app_version`, `level`, `request_id`.

### 10.2 Tables (proposed DDL, abridged)

```sql
create extension if not exists vector;

-- Pool (extends the clip-pool tables being built)
create table content_items (
  id text primary key,                -- 'yt:<videoId>@<start>-<end>' for clips, 'yt:<id>' shorts, 'news:<id>'
  kind smallint not null,             -- short | clip | news
  platform text not null, external_id text not null, channel_id text,
  title text, description text, duration_s int,
  clip_start real, clip_end real,
  published_at timestamptz, metadata_refreshed_at timestamptz not null,
  audio_lang text, has_fr_captions bool, caption_source smallint,
  cefr_estimate smallint, wps real, freq_profile real[5],
  lemma_ids int[],                    -- sent to devices for coverage
  learner_friendly bool default false, starter_band smallint,
  status smallint not null default 1
);
create index on content_items (status, cefr_estimate, published_at desc);
create index on content_items (channel_id);
create index on content_items using gin (lemma_ids);          -- vocabulary-reinforcement source

create table topics (
  id smallint primary key, parent_id smallint references topics, depth smallint,
  slug text unique, label_en text, wikipedia_urls text[], description_en text, sensitive bool default false
);
create table item_topics (
  item_id text references content_items on delete cascade,
  topic_id smallint references topics, weight real, source smallint,
  primary key (item_id, topic_id)
);
create index on item_topics (topic_id, weight desc);

create table item_embeddings (                                   -- v2
  item_id text primary key references content_items on delete cascade,
  model text not null, embedding vector(384) not null, updated_at timestamptz
);
create index on item_embeddings using hnsw (embedding vector_cosine_ops);

create table item_stats (                                        -- rolled up hourly
  item_id text, level_band smallint,
  impressions int, completions int, fast_skips int, likes int, saves int, shares int,
  not_interested int, word_taps int, completion_sum real, updated_at timestamptz,
  primary key (item_id, level_band)
);
create table item_neighbors (                                    -- v2, nightly
  item_id text, neighbor_id text, kind smallint, score real,
  primary key (item_id, kind, neighbor_id)
);

-- Users
create table user_feed_profile (
  user_id uuid primary key references auth.users on delete cascade,
  topic_affinity jsonb, creator_affinity jsonb, blocked jsonb, bandit jsonb,
  difficulty_tolerance real, longterm_embedding vector(384), updated_at timestamptz
);
create table user_seen (
  user_id uuid, item_id text, first_seen timestamptz, last_seen timestamptz,
  times smallint, completed bool,
  primary key (user_id, item_id)
);

-- Events: append-only, partitioned by month
create table feed_events (
  event_id uuid not null, user_id uuid not null, session_id uuid, request_id uuid,
  ts timestamptz not null, type smallint not null, item_id text,
  position smallint, source smallint, value_score real, explore bool, propensity real,
  dwell_ms int, watched_ms int, window_ms int, completion real, loops smallint,
  lemma_id int, payload jsonb, app_version text, level smallint,
  primary key (ts, event_id)
) partition by range (ts);
create index on feed_events (user_id, ts);
create index on feed_events (item_id, ts);
create table feed_requests (request_id uuid primary key, user_id uuid, ts timestamptz,
  ranker_version text, arms jsonb, source_counts jsonb);
create table ranker_config (version text primary key, config jsonb, active bool, created_at timestamptz);
```

**Row-level security**
- `feed_events`, `user_seen` and `user_feed_profile`: insert and select only where
  `user_id = auth.uid()`.
- Pool tables: read-only to clients.
- Writes come from service-role jobs only.

**Volume.** About 100 cards × 3 events ≈ 300 rows per active learner per day. 1,000 daily
learners make about 110M rows a year. Monthly partitions, a raw retention window (§11) and
rollups keep this manageable on Supabase Postgres.

### 10.3 Functions and jobs

| Name | Type | Does |
|---|---|---|
| `feed_candidates(params jsonb)` | Postgres function (RPC) | §4 |
| `ingest_events` | Edge Function (or direct insert with RLS in v1) | Validates and dedupes the batch; updates `user_seen`; small incremental profile updates |
| `enrich_items` | Scheduled Edge Function | Transcript → window → lemmas, CEFR, frequency profile; topic tagging (channel, YouTube topics, LLM); v2 embeddings |
| `rollup_item_stats` | pg_cron, hourly | `item_stats`, trending |
| `build_neighbors` | pg_cron or worker, nightly (v2) | Co-engagement: pairs of items completed or liked by the same user within 7 days, score = PMI or cosine with a minimum of 5 co-users; plus embedding top-50 |
| `refresh_profiles` | Nightly | Long-term affinity and embedding from 90 days of events, merged with device state |
| `refresh_metadata` | Daily, rolling | Re-fetch YouTube metadata so nothing is older than 30 days; deactivate removed or private videos |
| `purge_events` | Monthly | Drop raw partitions past retention; keep rollups |

---

## 11. Privacy and policy

**Data minimisation by design**
- **Known words stay on the device.** The server sends lemma lists *per item* and the device
  computes coverage. The vocabulary-reinforcement source sends only the ids of the handful of
  words currently being learned.
- **Search text stays on the device**, as already decided. Only derived topic ids are logged
  (§13).
- **No public counts**, as already decided. Likes are private signals.
- **No follows and no social graph.** Nothing about one learner is shown to another.
- Only aggregates cross users: item stats and co-engagement with at least 5 co-users.

**Retention and control**
- Raw events are kept for 180 days (proposed), then dropped; aggregates are kept.
- "Reset what it learned" also clears `user_feed_profile` and `user_seen`.
- Account deletion cascades through `auth.users`.
- Export is available on request (GDPR, since some learners will be in the EU or UK).

**Guests and app privacy**
- Guest mode logs under a guest id (or Supabase anonymous sign-in) and merges at sign-up, like
  progress does today.
- The App Store privacy label must declare "Product Interaction" and "Other Usage Data", linked
  to the user and used for app functionality and personalisation. There is no third-party
  tracking, so ATT does not apply.
- **Minors:** if under-13s or under-16s are possible, profiling needs a legal decision.

**YouTube API policies (owner and legal review)**
- **30 days:** stored non-authorised API data must be refreshed or deleted within 30 days
  (Developer Policies III.E.4.d). The pass-3 note says "about monthly", which is not enough;
  make it ≤ 30 days.
- **Derived data:** the policies forbid using API data "to create new or derived data or
  metrics" (III.E.4.h). Topic tags, difficulty ratings and embeddings computed from
  titles/descriptions *may* fall under this. Okiri's own engagement stats are not API data.
- **Transcripts** come from a caption provider, not the official Data API. Their terms need the
  same review.
- [Developer Policies](https://developers.google.com/youtube/terms/developer-policies).

---

## 12. Device vs server map

| Concern | Device (iOS) | Server (Supabase) |
|---|---|---|
| Content pool, metadata refresh, transcripts, windows | — | ✔ |
| Topic tagging, difficulty, lemma lists, embeddings | — | ✔ |
| Candidate generation and filtering | Local filters (hidden kinds, mutes) as a safety net | ✔ (`feed_candidates`) |
| Global item stats, trending, co-engagement | — | ✔ |
| Long-term profile | Working copy in `FeedTaste` | ✔ Source of truth across devices (merged nightly) |
| Session interests and re-scoring after each swipe | ✔ | — |
| Known words, coverage, learning value | ✔ (never uploaded) | Lemma lists per item only |
| Value-model scoring | ✔ (`FeedRanker`), with coefficients from `ranker_config` | Training (v3) |
| Composition: spacing, runs, level mix, inserts, Today card | ✔ | — |
| Learning cards (quick checks, micro lessons, scenes) | ✔ (from the local learner store) | — |
| Event capture and batching | ✔ | Ingest, storage, rollups |
| Experiments | Reads the assigned arms | Assigns arms; analysis |
| First page in under a second | Bundled starter page + `FeedCache` | — |

---

## 13. Owner decisions

1. **Learning vs engagement balance (`w_L`).** Start at 1.0, equal to completion. Raise it to
   make the feed more "educational"; lower it for pure entertainment. "Mostly media" governs
   card *types* and is unchanged.
2. **Search text.** Keep query text on the device and send only derived topic ids (recommended,
   and consistent with pass 3)? Or send query text for better candidates?
3. **Survey chip.** Allow a rare "Is this your kind of thing?" chip in v3 (one per 50 cards at
   most)?
4. **New level-1 topics:** food, beauty & fashion, animals & nature, history and "learn French".
   They change the "What it learned about you" bars.
5. **Starter set curation:** who curates about 36 items × 3 level bands, and how often it is
   refreshed.
6. **Beginner support windows** (§5.3) depend on the pending beginner proposal: dual subtitles,
   0.75× speed, English-audio "shows you like".
7. **Raw event retention:** 180 days proposed.
8. **YouTube policy review:** derived metrics from API data, transcript sourcing, and ≤ 30-day
   refresh (§11).
9. **Embedding provider for v2:** self-hosted `multilingual-e5-small` (cheap, needs a worker) or
   a hosted API (simple, paid per item).
10. **Exploration share:** keep 15%. Higher learns faster but feels less tailored.
11. **Minimum age** for profiling.

---

## 14. Migration path from today's code (for the implementing agent; not done here)

| File | Change |
|---|---|
| `Models/FeedItem.swift` | Add `topicIds: [TopicWeight]` (level 1–3), `lemmaIds: [Int]`, `cefrEstimate`, `source` / `sourceScore`, and item stats (smoothed rates) to `FeedItem`. `FeedTopic` stays as the level-1 root for the UI and back-compat (unknown raw values already decode safely). |
| `Models/FeedTaste.swift` | Add `nodeAffinity: [Int: Double]` with parent propagation and decay, `sessionAffinity`, `domainBandit: [FeedTopic: BetaState]` and `difficultyTolerance`. Derive `learnedTopics` from level-1 nodes. Keep every field optional on decode. Add `FeedSignal` cases: `shared`, `rewatched(loops)`, `tooHard`, `tooEasy`, `translateToggled`, `wordTapped(lemma)`. Down-weight skips on below-window clips. |
| `Services/FeedRanker.swift` | `baseScore` becomes the value model (§5), reading coefficients from `Tuning` / `ranker_config`. Add topic-run, domain-share, level-mix, sensitive-cap and (v2) MMR rules to `nextIndex`. Add a `rescore(queue:session:)` that runs after each exit. Add the new `FeedReason` cases. |
| `Services/FeedSourceService.swift` | Becomes the `feed_candidates` RPC client (already decided). The curated fallback becomes the bundled starter page. |
| `Services/FeedModel.swift` | Logs impressions and `view_end` with position, source and score. Records `share` from the `ShareLink` completion. Triggers re-scoring after each exit. Fetches when the queue is below about 30. |
| **New** `Services/FeedEventLog.swift` | Pure queue, batching, idempotent ids and a flush policy, tested on Linux. The transport goes through `SupabaseManager`. |
| **New** `Services/Comprehensibility.swift` | Pure coverage and `f(c)` and the `Learning(u,i)` term, tested on Linux. |
| `Services/Tuning.swift` | Every number in this document, named, with a one-line comment (per the ground rules). |
