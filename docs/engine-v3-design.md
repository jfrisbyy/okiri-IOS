# Engine v3: the smartest engine Okiri can launch with (design study, 9–10 Dec 2026)

**Branch:** `claude/p24-engine-v3-study`. **This is a study.** No product code changed. The prototypes are in evaluation tooling only (`ios/tools/engine-eval/v3/`, `ios/OkiriTests/EngineEval/EvalLaunchFeedTests.swift`).

**The owner's question.** Okiri launches in about a week with no users and no interaction history. What is the most intelligent recommendation-and-learning engine that can ship on day one, and how much smarter is it than today's?

**The three states compared throughout:**

| State | What it is | Where it was measured |
|---|---|---|
| **A** | `main` today (`a23d9e8`) | the real engine, Linux harness |
| **B** | `main` + F2's phase B fixes (`claude/p24-engine` at `ea30013`) | the real engine, Linux harness |
| **C** | B + the launch upgrades proposed here | a Python port of the engine (the "lab"), beside the lab's own A and B |

## Summary

**The answer in one paragraph.** Okiri already has a real engine: the server nominates about 150 candidates, the phone scores each one with a value model that mixes engagement and learning, a composer keeps the feed varied, and everything re-ranks after every swipe. F2's fixes (state B) repair its accuracy: on the real engine A meets 34 of 46 goldens and B meets 45 of 50. What neither A nor B can do is be smart **before there are users**: every item starts with the same prior, the level never moves once set, no prediction is checked against what happened, and no decision is recorded for later training. State C fixes those four things. It is narrower than the brief's list because each idea had to earn its place in measurement, and several did not.

**Headline numbers.**

| Measure | A | B | C | Measured on |
|---|---|---|---|---|
| Audit goldens met | 34 of 46 | 45 of 50 | B's, plus the three level goldens (lab) | real engine |
| Backend goldens met | 33 of 33 | 33 of 33 | 33 of 33 | real modules |
| Lab feed goldens met (22 with a bar) | 12 | 11 | **14** | lab, launch world |
| Cold start: first 20 cards (0 random, 1 best possible) | 0.32 | 0.31 | **0.41** | lab, launch world |
| The same on the real engine, launch conditions (C = B + content prior only) | 0.29 | 0.28 | 0.29 | real engine: **the lab's gain does not reproduce** |
| Cards finished, days 2+, real engine, launch conditions (C = B + content prior only) | 0.64 | 0.65 | **0.68** | real engine |
| Exploration cards truly liked, × chance, real engine, launch conditions (same C) | 1.41 | 1.77 | **2.03** | real engine |
| Fit of a week of feed (same scale) | 0.31 | 0.30 | **0.37** | lab |
| Exploration cards truly liked, × chance | 1.28 | 0.95 | **1.60** | lab |
| Error of `P(complete)` (Brier, lower is better) | 0.280 | 0.276 | **0.233** | lab |
| Days to the right level after a two-band misplacement | rarely (1 of 8 by day 14) | not within 30 | **about 5** | A, B real engine; C level lab |
| Log loss of "will this answer be right" | 0.578 | 0.571 | **0.520** | knowledge-tracing lab |
| Words learned per 15 minutes of feed | 3.7 | 3.7 | 3.4 | lab (no learning cards) |
| Too-hard content for the worst-served viewer, 5,000-item catalogue | 3% | 3% | 2% | lab |
| The same, **300-item catalogue** | 49% | 47% | 44% | lab |

**Five findings that should shape the launch.**

1. **Knowing the content beats knowing the viewer, at launch.** In the lab a perfect taste model (which cannot exist) adds less than a noisy quality estimate per item does (§4.8), and content-derived priors are the largest single gain (§4.4). **On the real engine the prior was tested as data and the result is smaller and different in shape** (§4.3): cards finished over the week rise by about 3 points on both A and B, exploration and taste lift rise, but the first 20 cards barely move (+0.02 to +0.03), because the first session is a fixed script over a hand-picked starter set. Having no users costs the real engine far more than the prior wins back: the first 20 cards fall from 0.45 with population statistics to 0.28 without.
2. **Supply is the binding constraint.** At the live catalogue's size, close to half of a beginner's week is content they cannot follow, in every state (§4.5). Processing the 3,808 waiting videos is worth more than any upgrade here.
3. **The level needs a check, and that is the owner's call.** On B the level never moves after placement; half of the "steady" learners in the harness sat one band off for a month. A belief over levels fed by a few cold questions a day fixes it in about five days without flapping (§4.6, decision D1).
4. **Log decisions from day one.** Every learned method in the appendix depends on records that cannot be back-filled (§6).
5. **Several fashionable ideas did not survive measurement.** A taste vector on the phone, a session-intent boost, an adaptive first session, value per minute, and difficulty learned from behaviour were built, tested and left out (§2.4). Two of this study's own first proposals were wrong and are recorded as such (§4.7, §4.6).

**What C costs.** The launch set is seven items, 41–53 agent hours, none of which collides with F2 or F7 beyond a handful of hook lines (§5). Four owner decisions are needed (§5, D1–D4).

**What is and is not proven.** A and B are measured on the real engine. C is measured in a Python port of the engine, beside that port's own A and B, because this study may not change product code. One upgrade, the content prior, runs through the real engine as data (§4.3); there the lab proved right about the week and too optimistic about the first session. §4.1 shows how close the port is and §4.9 lists what none of this shows.

---

## 1. Current state: how the engine works today

### 1.1 The short version

Okiri already has a real recommendation engine, not a placeholder. It is a multi-stage design in which **the server nominates and the phone decides**:

1. **Server (Supabase `feed` function).** For each request it nominates about 150 candidates from nine sources, each on a quota: interest 35%, adjacent 10%, trending 10%, fresh 10%, explore 10%, search 5%, vocab 5%, discover 4%, news 15% (follows take 30% when the learner follows anything). It ranks only inside a source. It never scores across sources.
2. **Phone (`FeedScorer`, `FeedRanker`, `FeedComposer`, `FeedModel`).** One value model scores every candidate for this learner. A composer fills each slot with the best candidate that keeps the variety rules. After **every swipe** the unlocked tail of the feed is put back in the pool and composed again with the new taste, session and flow state.
3. **The learning side (`AppStore`, `MasteryRule`, `FSRS`, `AssessmentService`, `VocabularyModel`).** A placement test, a working level (θ), a per-concept mastery belief, a spaced-review scheduler per item, and a per-word vocabulary belief. The feed reads them to judge how comprehensible each item is and to choose learning cards.

Everything personal is computed on the phone. The server sees up to 20 topic affinities, a few sampled numbers per domain, block lists and up to 20 "currently learning" word ids. The known-word set never leaves the device.

### 1.2 Diagram

```mermaid
flowchart TD
  subgraph Server["Server: Supabase (Postgres + edge functions)"]
    ING["Ingest and enrich<br/>YouTube metadata, captions where allowed,<br/>news rewrite, level heuristic (difficulty v2),<br/>topic tags from channel defaults and categories,<br/>lexical profile from the lexicon (lemma ids + bands)"]
    POOL[("Pool tables<br/>videos, news, discover,<br/>item_topics, item_stats")]
    FEED["feed v2<br/>9 sources on quotas,<br/>band window, blocks, seen,<br/>within-source order only"]
    EV[("events<br/>180 days")]
    ROLL["hourly rollup<br/>item_stats, channel_stats<br/>(smoothed rates, k = 20)"]
    ING --> POOL --> FEED
    EV --> ROLL --> POOL
  end
  subgraph Phone["Phone: per learner, on device"]
    REQ["Request hints<br/>up to 20 topic affinities, Thompson sample per domain,<br/>blocked topics and creators, up to 20 learning lemma ids, level"]
    SCORE["FeedScorer: value model V<br/>engagement predictions + Learning(u,i)<br/>+ freshness + load (85% rule)"]
    COMP["FeedComposer: one slot at a time<br/>best V that keeps the rules;<br/>exploration slots; learning-card slots"]
    SCREEN["Card on screen"]
    SIG["Signals<br/>watch, fast skip, like, save, share,<br/>not interested, word taps, answers"]
    TASTE["Taste<br/>topic nodes, creators, formats,<br/>session layer, domain bandit, tolerance"]
    LEARN["Learner model<br/>level (theta), concept mastery,<br/>FSRS per item, vocabulary per word"]
    FLOW["Flow controller<br/>85% session success"]
    REQ --> FEED
    FEED -- "~150 candidates" --> SCORE --> COMP --> SCREEN --> SIG
    SIG --> TASTE --> SCORE
    SIG --> FLOW --> COMP
    SIG --> LEARN --> SCORE
    TASTE --> REQ
    SIG -- "impression, exit, action" --> EV
  end
```

### 1.3 Each stage, with the numbers that matter

**Retrieval (server).** Tag overlap on a three-level topic tree (310 nodes), recency, and smoothed engagement rates. Hard filters: language, a band window of two levels below to one above, blocks, items already seen. A new learner (A1 or A2, first ~110 cards) gets the first-open mix: a hand-picked starter set (about 27 A1 and 28 A2 videos) for half the page, then trending, fresh, explore, discover and news.

**Scoring (phone).** For learner *u* and item *i*:

```
V = 1.0·P(complete) + 0.5·P(like) + 1.5·P(save) + 2.0·P(share) − 0.8·P(fast skip) − 6.0·P(not interested)
  + 1.0·Learning(u,i) + 0.3·Fresh(i) − 1.0·|P(hard) − budget|
```

- Each probability is a logistic: `logit(prior) + 2.0·taste + 0.8·creator + 0.5·format + 1.5·(2·fit − 1)`.
- `prior` is the server's smoothed rate for the item at the learner's band, shrunk toward a constant per kind (complete: Shorts 0.45, clips 0.35, news 0.30) with weight `n / (n + 20)`.
- `fit` is the comprehensibility of the item for this learner: expected known-word coverage against a window that depends on the support shown (subtitled beginners 80–95%, A2 88–97%, B1+ 92–98%).
- `Learning = fit·(0.6 + 0.4·new words) + 0.3·[holds words being learned] + 0.3·core words`.
- The load term aims the share of "hard" cards at a budget that moves with the session's success rate, toward 85%.
- Every weight is in `Tuning.swift` and can be overridden from the server's `ranker_config`.

**Ordering (phone).** The composer takes the highest-V candidate that keeps every rule, and relaxes rules in a fixed order when nothing qualifies. Rules: no creator twice within 4 cards (never relaxed); at most 2 in a row and 4 of 20 from one sub-topic; no domain above 40% of 12 cards; news at most 25%; at most 3 of one kind in a row; a level mix of about 70% comfort, 20% easy, 10% stretch. About 15% of slots are exploration slots. Learning cards take 15–20% of all cards by level.

**Taste (phone).** Evidence per topic node (a sum and an impression count, 30-day half-life, half of each write goes to the parent). A session layer with a 10-card half-life counts 0.6. Separate creator and format affinities. A Beta bandit per domain feeds Thompson samples to the server's explore source.

**Learning model (phone).** Placement: a 6–12 item adaptive test. Level: θ nudged by graded answers. Mastery: a Beta belief per concept with an earn line of 0.85 and proof on separate days. Review: an FSRS-style scheduler per item. Vocabulary: a prior per frequency band from the level, moved by evidence per word.

**Logging.** A card that is at least 50% visible for 300 ms logs an impression with its source, the source's score and share, its position and whether the slot explored. Leaving it logs dwell, watched time and a fast-skip flag. Actions log separately. Events are kept 180 days.

### 1.4 What is wrong or missing today

**Accuracy defects (the audit of 9 December).** The engine misread the level, certified mastery on guesses, learned taste in a way that depended on event order and video length, and the server truncated pages. F2 is fixing these; state B is the result (§3, §4).

**What a launch with no users exposes.** These are not bugs. They are the places where the design assumes data that will not exist on day one, or signals that nothing produces:

| # | Gap at launch | Evidence |
|---|---|---|
| G1 | **The population priors are empty.** Trending, the interest order and every `P(complete)` prior rest on `item_stats`, which is all zeros with no users. Every item of a kind starts with the same prior, so quality is invisible. YouTube's view counts are stored but used by no pool source. | `backend/supabase/functions/_shared/feed_v2_select.ts` (smoothed completion, k = 20); `FeedScorer.priors` |
| G2 | **Topic tags are coarse.** No classifier is wired. A video's topics come from its channel's default, its YouTube category and Wikipedia topics. Taste is learned on those tags. | backend map §2 (`item_topics` writers) |
| G3 | **No content representation beyond three topic nodes.** No embeddings exist (migration 0006 is unapplied, `pgvector` is not installed). Two items are "similar" only if they share a node. | `backend/migrations/0006_optional_video_embeddings.sql` |
| G4 | **The predictions are never checked against outcomes.** The six probabilities use hand-set coefficients that are the same for every learner. Nothing fits or calibrates them, per learner or overall. | `FeedScorer.predict` |
| G5 | **Decision-time data is not logged.** The impression event has fields for the value, its terms, coverage and the reason; `FeedModel.recordImpression` never fills them. The slate served and the candidates not chosen are not logged anywhere. Ordinary slots are a deterministic best-first choice, so there is no selection probability to log. Item rows are deleted after 30 days, which breaks later joins. Impressions of official, discover and reverse items are rejected by the server's enum and dropped. | iOS map §4.3; backend map §4 |
| G6 | **The level cannot correct itself inside Foundation.** The lesson loop serves A1 items to everyone, so there is no evidence about any other band. F2's own notes defer this to an owner decision (a "level check"). | `docs/engine-accuracy-audit.md` §6, deferred list |
| G7 | **No single, scored prediction of "will the next answer be right".** There are three partial beliefs (concept Beta, item retrievability, θ). The 85% target needs one calibrated number. | iOS map §3 |
| G8 | **In store mode, third-party video has no lexical profile.** App Store builds may not use scraped captions on YouTube video, so the comprehensibility model falls back to the item's level tag for most of the catalogue. | `docs/launch-handoff.md` (store mode); roadmap ENG-3 |
| G9 | **Value is per card, not per minute.** A 60-second clip and a 15-second Short compete on the same scale, though one costs four times the learner's time. | `FeedScorer.value` |
| G10 | **Three signals have no producer.** "Too hard / too easy", the subtitle toggle and line replay are handled by the engine but no view calls them. | iOS map §4.2 |
| G11 | **The feed goldens read one seed.** One viewer's week moves the mean of six a long way, so a real change and noise look alike. | §4.1 |

The launch catalogue is also small: 188 ready French videos, 113 news items and 12 Discover pieces on 9 December, with 3,808 videos waiting behind a daily caption quota. A ranker cannot be smarter than its supply; §5 keeps that in view.

---

## 2. The launch target (state C)

### 2.1 The principle the measurements forced

The brief listed many candidate upgrades. Each was prototyped as a switch in the lab and kept only if it moved a golden outside the noise (§4.4). The result is narrower than the list, and the reason is the most useful finding of the study:

> **With no users, the scarce thing is knowledge about the content, not a cleverer taste model.** In the lab, handing the engine every viewer's true taste (a perfect taste model, which no algorithm can reach) improved the fit of the feed less than a realistic, noisy estimate of each item's quality did (§4.8). A learner gives the engine about 150 signals a week. The catalogue can be understood before anyone watches it.

The real engine agrees in direction and disagrees in size (§4.3): the prior lifts the week, not the first session. So state C puts its effort in four places:

1. **Know the content before the first viewer** (content-derived priors, better tags, a similarity source).
2. **Check the engine's own predictions against what happens**, per learner, on the phone (calibration, a level belief, one scored prediction of answer success).
3. **Explore where the evidence points**, not where the engine has merely looked least.
4. **Record every decision**, so that everything in the appendix can be built from real data.

### 2.2 Diagram

```mermaid
flowchart TD
  subgraph Before["Before any viewer (server, content only)"]
    TAG["LLM tagger at ingest<br/>topic nodes, level check, register"]
    EMB["Content embedding per item<br/>multilingual-e5-small, 384-d, pgvector"]
    PRI["Content-derived prior per item<br/>YouTube stats within channel and age,<br/>LLM appeal score for Okiri's own items,<br/>as 12 pseudo-impressions"]
  end
  subgraph Server["Server"]
    FEED["feed v2 + two changes<br/>(1) trending, fresh, interest order by the prior<br/>until real impressions outweigh it<br/>(2) new source similar: neighbours of liked items"]
    LOG[("feed_serve_log<br/>item_feature_snapshot")]
    TRIAL["trial source for new originals<br/>(dormant until there are learners)"]
  end
  subgraph Phone["Phone (per learner, nothing new leaves it except events)"]
    SCORE["Value model, unchanged in form<br/>+ per-learner calibration of P(complete)<br/>+ prior from the server now carries information"]
    COMP["Composer, unchanged rules<br/>+ exploration slot draws a domain from its posterior<br/>+ ordinary slot: sampled from the top five, probability logged"]
    TASTE["Taste, F2's rules (unchanged)"]
    LEVEL["Level belief<br/>cold probes: 5 a day in week one, then 2,<br/>then 1 every 4 days once settled"]
    KT["One prediction of answer success<br/>per-concept tracing + ability prior + forgetting"]
    DLOG["Decision record per impression<br/>features, value terms, predictions,<br/>propensity, alternatives"]
  end
  TAG --> FEED
  EMB --> FEED
  PRI --> FEED
  FEED --> SCORE --> COMP --> DLOG --> LOG
  COMP --> TASTE --> SCORE
  LEVEL --> SCORE
  KT --> COMP
  TRIAL -.-> FEED
```

### 2.3 Each component

**C1. Decision logging.** §6 is the specification. It changes one behaviour: an ordinary slot becomes a draw from the five best rule-passing candidates, so that every choice has a known probability. The lab measured what that costs (§4.4, rows `B+sampled_choice` and `C-sampled_choice`).

**C2. Content-derived priors: population priors without a population.** Every item gets a prior completion rate before anyone has seen it, entered as 12 pseudo-impressions so that the existing shrinkage (`n / (n + 20)` on the phone, `k = 20` on the server) hands over to real data by itself. Inputs, all of them content:
- for YouTube video: views per day against the channel's own median and the like ratio, which are already stored (`view_count`) and used by no pool source;
- for Okiri's own items (summaries, stories, lessons, originals): an LLM judge of learner appeal (clear speech, one idea, a hook in the first seconds, self-contained);
- the seed tier of the channel or outlet.

The server's trending, fresh and interest orders then sort by this prior instead of by a rate that is the same for every item. Nothing changes on the phone: `FeedItem.priors` is already read. How good the proxy is in reality is unknown; the lab assumes a correlation of 0.45 with true quality and §4.5 shows the result at 0.2 and 0.7.

**C3. Per-learner calibration.** Four numbers per learner (a bias and one offset per kind) are added to the logit of `P(complete)` and nudged after every card by the prediction error, with a step that shrinks as evidence grows. This is the Monolith idea (learn from each event as it arrives) at the only scale available on day one: one learner, on their phone. It makes the engine's probabilities mean what they say for an impatient skipper as well as a completer, which the load term and the flow controller both depend on.

**C4. Exploration by posterior.** F2 fixed exploration so that a slot goes to the least-seen domain. That is fair but blind: a domain skipped twice is "little seen" too. In C the slot draws each domain from its Beta posterior and takes the highest draw, so domains with a promising record are tried more and those with a poor one fade, while nothing is ever ruled out.

**C5. A `similar` source from content embeddings.** One vector per item (multilingual-e5-small, 384 dimensions; Supabase's built-in `gte-small` is English-only, so the job runs offline and writes to `pgvector`). The server adds a source that returns the nearest neighbours of the items the learner liked or saved, on a tenth of the page taken from the interest quota. The lab found the gain small when topic tags are good and clear when they are poor (§4.4, §4.5). A taste vector on the phone was also built and tested; it added nothing measurable and is **not** in C.

**C6. A level belief (the level check).** The placement test's own model keeps running after placement: a belief over levels, fed only by cold answers (items not just taught). Five cold items a day in the first week, two a day afterwards, one every four days once the belief is settled; the level read changes only when another level holds 80% of the belief. This is the "level check" F2's notes ask the owner for. It reverses the earlier decision not to probe above A1 inside Foundation, so **it needs the owner's approval** (§5, decision D1).

**C7. One scored prediction of answer success.** A per-concept tracer (known or not yet, with a learning step per practice) whose starting belief comes from the learner's level against the concept's band, and which fades with the days since the concept was last practised. It ships in shadow first: predict, log, score. Then the lesson composer and the learning-slot planner can aim at the 80–85% success rate with a number that has been checked.

**C8. Better tags at ingest.** A tagger assigns up to three topic nodes per item from its title, description and (for Okiri's own items) text, replacing channel defaults. The lab measures what tag quality is worth (§4.5): little unless more than a quarter of today's tags are wrong, so the first step is to measure 100 items.

**C9. Small things that make the rest true.** Wire the three signals no view produces (too hard / too easy, subtitle toggle, deliberate replay). Read the feed goldens over three seeds. Fix the dropped impressions for official, discover and reverse items.

**C10. A trial pool for new originals (dormant).** A `trial` source with a small guaranteed share and a Beta prior taken from sibling items. With no users it does nothing; with the first few hundred it starts to sort new originals. No keep-or-drop call before about 40 impressions, and no ranking of two items against each other before about 100 each (§8).

### 2.4 What was tested and left out

| Idea | What the lab showed | Verdict |
|---|---|---|
| Taste vector on the phone (dense taste over embeddings, long-term and session) | no change in feed fit, even with a quarter of topic tags wrong and a third of taste cutting across topics; a small gain only in a world with 60% wrong tags | **not at launch**; revisit with logs |
| Session-intent boost (session layer on the long-term scale, refetch when intent moves) | reacts faster to a like (domain share in the next 8 cards ×3.1 against ×2.4) but lowers the week's taste lift and leaks more "not interested" topics | **not at launch** |
| Faster learning on a new topic node (an Elo-style gain that shrinks with evidence) | helped alone on B, and C was no worse without it: no consistent effect | **dropped** |
| Adaptive first-session script | no gain in the first 20 cards | **dropped** |
| Value per expected minute | no gain in words learned per 15 minutes | **dropped** |
| Expected-words-per-minute term | +7% words per 15 minutes, inside the noise, with a small loss of fit | **not demonstrated**; revisit with logs |
| Elo with a memory term as the answer predictor | the worst calibrated of six predictors | **replaced** by C7 |
| Difficulty learned from behaviour for video with no lexical profile (a per-creator offset raised by fast skips of liked topics and by three-tap cards) | in store mode 17–18% of content was truly incomprehensible in every state, and the offset did not lower it (§4.5) | **dropped**; store mode needs a content-side answer (ENG-3) |
| Duration-debiased watch signal (percentile within duration bucket) | F2's rule (attention over `min(window, 30 s)`) already removes the length effect the audit measured; the simulated viewer's partial watches carry no taste, so the lab cannot tell the two apart | **after launch**, from logged watch times (the buckets need a population) |
| Interest picker at onboarding | not tested: the owner has already rejected it | unchanged |


---

## 3. Side by side: A, B and C, component by component

| Component | A: `main` today | B: `main` + F2's phase B | C: B + launch upgrades |
|---|---|---|---|
| **Retrieval** (server) | 9 sources on quotas; tag overlap, recency, smoothed rates; ranks inside a source only | same (the backend half of phase B is already on `main`: pages keep every source's slots, dislikes and blocks honoured) | + `similar` source (neighbours of liked items, by content embedding); trending, fresh and interest order by the content prior until impressions outweigh it; dormant `trial` source |
| **Content: topics** | channel defaults, YouTube category, Wikipedia topics; ≤ 3 nodes of a 310-node tree | same | LLM tagger at ingest, versioned |
| **Content: level** | heuristic (`difficulty v2`: speech rate, rarity, sentence length); lexical profile where captions may be used | same | same (a behaviour-learned offset was tested and dropped, §2.4) |
| **Content: representation** | none beyond topics | same | one 384-d embedding per item, server side |
| **Content: quality before anyone watches** | none; every item of a kind starts equal | same | content-derived prior as 12 pseudo-impressions |
| **Cold start** | no question at first open; starter set; scripted first 12 cards; unplaced learner read as **A2** | unplaced learner read as **A1** | same script; the pool behind it is ordered by the content prior; exploration by posterior from the first session |
| **Signals: watch** | fraction of the whole window; an idle loop counts as a rewatch (about a like each) | attention over `min(window, 30 s)`; idle loops ignored; an early leave is a bandit failure | + deliberate replay as its own signal; `backgroundMs` so reading time stops counting an app in the background |
| **Signals: explicit** | like, save, share, not interested; "too hard / too easy" and subtitle toggle handled but **no view produces them** | same | the three dead signals wired |
| **Taste** | per-node evidence centred at write time (order-dependent); two "not interested" taps mute a domain for good | raw deltas centred when read; a mute needs three sub-topics inside 30 days and lapses | same |
| **Session intent** | session layer, 10-card half-life, weight 0.6 | same | same (a stronger session layer was tested and left out, §2.4) |
| **Scoring** | value model: 6 predictions + learning + freshness + load, hand-set weights, server-overridable | same; negative tolerance honoured | same form; `P(complete)` calibrated per learner on the phone; the server prior now carries information |
| **Real-time learning on the phone** | taste, session and flow update after every swipe; the tail is recomposed | same | + calibration weights, level belief and the answer predictor also update per event |
| **Re-ranking: variety** | creator spacing 4, topic run ≤ 2, ≤ 4 of 20 per sub-topic, domain ≤ 40%, kind run ≤ 3, news ≤ 25% | same | same (all variety goldens pass; no learned diversity model) |
| **Re-ranking: exploration** | 15% of slots; while taste is cold a slot takes the best card by value under "Something new" | slot goes to the least-seen domain that is neither liked nor turned down | slot draws each domain from its posterior and takes the best draw |
| **Learning-aware objective** | `Learning(u,i)`: fit × (0.6 + 0.4 new words) + words being learned + core words; load term toward 85% success | same | same (two per-minute variants tested and left out, §2.4) |
| **Comprehensible input ("i+1")** | known-word coverage against a window by support tier; out-of-lexicon tokens dropped | elisions counted correctly; negative tolerance honoured | same |
| **Placement** | staircase; a guessing beginner placed A2 about 12% of the time | a belief over levels with each item's guess rate; stops at a confidence margin | same |
| **Level after placement** | θ nudges with a fixed point one band above the material served; ratchets up | symmetric rule that never promotes on easy material; **does not move inside Foundation** (no evidence there) | the placement belief keeps running on cold probes; moves in about 5 days, changes at most twice in 30 days when the learner is steady |
| **Mastery** | Beta belief; guesses counted at face value; can be earned in one sitting | guess-corrected; 8 observations; proof on another sitting ≥ 12 h later | same |
| **Spaced review** | FSRS-style; a repeat 60 s later multiplies stability by 1.69 | growth scaled by how far the item had faded (×1.00 for a 60 s repeat) | same |
| **Prediction of answer success** | none that is scored | none that is scored | per-concept tracer with an ability prior and forgetting; logged with every answer; shadow first |
| **Traffic-pool testing** | none | none | dormant `trial` source |
| **Logging** | impression, exit, action; source and position; value, terms and coverage fields exist but are never filled; no slate; impressions of three sources dropped | same | decision record per impression (§6), serve log, feature snapshots, a probability on every slot |
| **Experiments** | remote config and kill switches; no holdout, `arms` always empty | same | `arm` and versions travel on every decision; the holdout itself is roadmap ENG-4 |
| **Multi-objective score** | engagement + learning, hand-set, server-overridable | same | same weights; the logs make them learnable (§8, first row) |
| **Privacy** | known words never leave the phone; first-party events | same | every learner-specific upgrade runs on the phone; server upgrades read content only |


---

## 4. Measured scorecards

### 4.1 How the measuring was done, and how far to trust it

**Two tiers of evidence.**

1. **The real engine.** The Linux harness (`ios/tools/linuxbuild/run.sh`, Swift 6.2 in Docker) compiled and ran the engine at both commits: A (`main`, `a23d9e8`) and B (`claude/p24-engine`, `ea30013`). Suites run: the audit's five EngineEval suites (46 goldens on A, 50 on B, which adds four rule-level level goldens), the FE-1 feed simulation gates, the backend evaluation (33 goldens, Deno 2.9.9), and the new launch suite written for this study (`EvalLaunchFeedTests`, 17 measures, three seeds per viewer).
2. **The lab.** State C does not exist in Swift: this study changes no product code. So the upgrades were built into a Python port of the engine's decision path (`ios/tools/engine-eval/v3/`), where A, B and C run on the same simulated viewers and seeds. A difference between lab columns comes from the engine state. Absolute lab values differ from the real engine's.

One C upgrade could be measured on the real engine without touching it, because it is data, not code: the content-derived prior travels in a field the engine already reads (`FeedItem.priors`). The test server double gained two modes for this (§4.3).

**How close the lab is to the real engine.** Both measured the same goldens under the same condition (FE-1's world, a server that knows item quality):

| Measure | Real engine A / B (3 seeds) | Lab A / B (8 seeds) | Reading |
|---|---|---|---|
| Cold start, first 20 cards (`V-cold-20`) | 0.44 / 0.46 | 0.54 / 0.54 | lab is easier |
| Taste lift, days 3+ | 1.97 / 2.12 | 1.69 / 1.56 | same range |
| Exploration lift | 1.20 / 1.40 | 1.16 / 0.83 | A agrees; lab B is lower |
| Disliked domains, share over catalogue share | 0.28 / 0.24 | 0.49 / 0.46 | lab suppresses dislikes less |
| Hidden interest found | 0.11 / 0.22 | 0.44 / 0.44 | lab finds it more often |
| Cards completed | 0.70 / 0.72 | 0.71 / 0.69 | agree |
| Domains per 12 cards | 5.5 / 5.7 | 6.3 / 6.6 | agree |
| Words learned per 15 minutes | 5.7 / 5.9 | 3.5 / 3.9 | the real engine also teaches through packs and checks, which the lab leaves out |
| Watch time in the comfort or stretch window | 0.84 / 0.84 | 0.79 / 0.80 | agree |
| Effect of the content prior on the first 20 cards (launch conditions) | +0.03 / +0.02 | +0.12 (on B) | **the lab overstates it** |
| Effect of the content prior on cards finished | +0.03 / +0.03 | +0.02 (on B) | agree |

The lab is in the right range on most measures and wrong in level on a few. It is used here for **differences between columns**, never for a claim about an absolute value on a phone.

**Noise.** Over 18 viewer-runs on the real engine, one viewer-week's top-3 lift has a standard deviation of about 2 (1.93 on B, 2.14 on A), so the mean of six viewers carries a standard error of about 0.8. The audit's feed goldens read one seed: A scored 2.04 and B 2.72 on `F-taste-lift`, which is one standard error apart. Over three seeds the two are 1.97 and 2.12. **The feed-side difference between A and B is not resolved by the current goldens.** The lab tables below use 48 viewer-runs per state; even so, read a difference under about 0.15 in a lift, or 0.03 in a share, as no difference.

### 4.2 The real engine on the audit's goldens: A and B

<!--T1-->
| Area | Golden | Bar | A | B | What |
|---|---|---|---|---|---|
| placement | P-false-beginner | <= 0.05 | 0.0000 | 0.0167 | false beginner (knows vocabulary, not grammar) read as a true beginner |
| placement | P-beginner-exact | >= 0.95 | **0.8833** | 0.9833 | true beginner who takes the test reads A1 |
| placement | P-beginner-display-gap | <= 0 | 0.0000 | 0.0000 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-A1-exact | >= 0.7 | **0.4667** | 0.9333 | A1 learner placed at A1 |
| placement | P-A1-within1 | >= 0.97 | 0.9833 | 1.0000 | A1 learner placed within one band |
| placement | P-A1-far | <= 0.01 | **0.0167** | 0.0000 | A1 learner placed two or more bands off |
| placement | P-A1-display-gap | <= 0 | 0.0000 | 0.0000 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-A2-exact | >= 0.7 | 0.7333 | 0.7167 | A2 learner placed at A2 |
| placement | P-A2-within1 | >= 0.97 | 1.0000 | 1.0000 | A2 learner placed within one band |
| placement | P-A2-far | <= 0.01 | 0.0000 | 0.0000 | A2 learner placed two or more bands off |
| placement | P-A2-display-gap | <= 0 | 0.0000 | 0.0000 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-B1-exact | >= 0.7 | **0.6333** | 0.9667 | B1 learner placed at B1 |
| placement | P-B1-within1 | >= 0.97 | 1.0000 | 1.0000 | B1 learner placed within one band |
| placement | P-B1-far | <= 0.01 | 0.0000 | 0.0000 | B1 learner placed two or more bands off |
| placement | P-B1-display-gap | <= 0 | 0.0000 | 0.0000 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-B2-atLeastB1 | >= 0.95 | 0.9833 | 0.9833 | B2 learner (above the authored map) reads B1 or higher |
| placement | P-B2-display-gap | <= 0 | 0.0000 | 0.0000 | displayed (certified) level two+ bands from the ranking level after placement |
| level | L-over-down-by14 | >= 0.8 | **0.1250** | **0.1250** | true A1 placed B1 reads ≤ A2 by day 14 |
| level | L-steady-changes | <= 2 | 1.0000 | 0.0000 | most band changes in 30 days for a correctly placed A2 learner |
| level | L-steady-end | >= 1 | 1.0000 | 1.0000 | ends within one band of A2 |
| level | L-under-A2-by7 | >= 0.8 | 1.0000 | **0.0000** | true B1 who declared beginner reads ≥ A2 by day 7 |
| level | L-under-B1-by21 | >= 0.8 | **0.0000** | **0.0000** | true B1 who declared beginner reads B1 by day 21 |
| level | L-rule-over-down-60 | >= 0.8 | not in A | 1.0000 | true A1 read as B1 reads ≤ A2 within 60 cold answers at the level read |
| level | L-rule-under-up-160 | >= 0.8 | not in A | 0.9750 | true B1 read as A1 reads B1 within 160 cold answers, one in four a band above |
| level | L-rule-steady-600 | >= 0.9 | not in A | 1.0000 | true A2 still reads A2 after 600 cold answers, one in four a band above |
| level | L-rule-no-inflation | >= 1 | not in A | 1.0000 | true A2 on A2 items only never reads above A2 in 600 answers |
| mastery | M-false-cert-0.0 | <= 0.02 | 0.0000 | 0.0000 | concept proven within 21 days at true ability 0.0 |
| mastery | M-false-cert-0.3 | <= 0.02 | 0.0000 | 0.0000 | concept proven within 21 days at true ability 0.3 |
| mastery | M-false-cert-0.5 | <= 0.02 | **0.0500** | 0.0167 | concept proven within 21 days at true ability 0.5 |
| mastery | M-false-cert-0.65 | <= 0.2 | 0.1200 | 0.0767 | concept proven within 21 days at true ability 0.65 |
| mastery | M-proven-0.8 | report | 0.6200 | 0.5467 | concept proven within 21 days at true ability 0.8 |
| mastery | M-time-to-proof-0.95 | >= 0.9 | 0.9600 | 0.9367 | concept proven within 7 days at true ability 0.95 |
| mastery | M-loop-precision | >= 0.9 | 1.0000 | 1.0000 | share of engine-mastered (non-provisional) concepts truly held at day 30 (A2 learner, 2 lessons/day) |
| mastery | M-loop-recall | >= 0.5 | 0.9471 | 0.9519 | share of practised concepts truly held (truth ≥ 0.85) that the engine credits |
| mastery | M-forgotten-demotes | >= 0.9 | 1.0000 | 1.0000 | a mastered concept answered at truth 0.3 leaves .mastered within 10 days |
| review | R-same-session | <= 1.25 | **1.6857** | 1.0001 | stability growth from a second correct answer 60 s after the first |
| review | R-monotone | <= 0 | **0.0008** | 0.0000 | share of reviews where a success shrinks stability or a miss is not sooner |
| review | R-recall-overall | in [0.83, 0.97] | 0.9363 | 0.9363 | observed recall at the reviews the scheduler sets (target 0.9) |
| review | R-recall-early | in [0.83, 0.97] | 0.9237 | 0.9237 | observed recall at reviews 2-3 |
| review | R-recall-late | in [0.83, 0.97] | 0.9366 | 0.9366 | observed recall at reviews 5+ (runaway intervals show here) |
| review | R-ece | <= 0.08 | 0.0363 | 0.0363 | calibration error of the engine's predicted recall |
| feed | F-taste-lift | >= 2 | 2.0356 | 2.7223 | mean lift of true top-3 nodes, days 3+, over catalogue share |
| feed | F-taste-rising | >= 1 | **0.6667** | **0.8333** | share of viewers whose top-3 share rose from day 0 to days 3+ |
| feed | F-dislike-ratio | <= 0.34 | 0.2444 | 0.1978 | disliked-domain share days 2+ over its catalogue share |
| feed | F-dislike-abs | <= 0.03 | **0.0341** | 0.0233 | worst disliked-domain share of content days 2+ |
| feed | F-not-interested-node | <= 0.05 | 0.0071 | 0.0250 | worst share of later content from a node the viewer marked not interested |
| feed | F-not-interested-creator | <= 0 | 0.0000 | 0.0000 | same-creator cards later in the session after not interested |
| feed | F-repeats | <= 0 | 0.0000 | 0.0000 | content items shown twice in the week (not liked or saved) |
| feed | F-incomprehensible | <= 0.05 | 0.0000 | 0.0073 | worst share of content truly incomprehensible to the viewer |
| feed | F-hidden-interest | >= 0.5 | **0.1667** | **0.3333** | share of viewers whose hidden interest is shown above its catalogue share, days 3+ |

A: 34 of 46 met. B: 45 of 50 met.
<!--/T1-->

**Reading.**
- **B fixes what it set out to fix.** Placement (A1 placed exactly: 0.47 → 0.93; B1: 0.63 → 0.97; a guessing beginner read as A1: 0.88 → 0.98), false mastery at true ability 0.5 (5.0% → 1.7%), same-sitting repeats (stability ×1.69 → ×1.00).
- **Level is B's open problem, as its own notes say.** The three lesson-loop goldens fail, and `L-under-A2-by7` moved from pass to fail on purpose (it used to pass through the inflation the new rule removes). The traces show why it matters: on B the level read **never changed in 30 days for any of the 24 traced learners**, and 4 of 8 "steady" A2 learners sat one band off (two at B1, two at A1) for the whole month, because placement put them there. `L-steady-end` passes only because its bar is "within one band".
- **Two feed goldens fail on both** (`F-taste-rising`, `F-hidden-interest`).
- **For F2:** the FE-1 feed-simulation suite passes 13 of 13 on A and reports five issues on B: three pinned numbers in `BeginnerDifficultyTests` (lines 110, 117, 118) that need re-pinning, gate G2 (learning-share deviation 0.05) and gate G9 (taste recall from session 3: 10.1% on B against 12.6% on A).
- **Backend:** 33 of 33 on both. The backend half of phase B is already on `main`.

**State C on these goldens.** C changes nothing in placement, mastery or review, so those 32 goldens are B's by construction. The level goldens are the ones C targets (§4.6). The feed goldens are in §4.3 and §4.4.

### 4.3 The real engine on the launch goldens

The FE-1 simulation's server double sorts trending, fresh and interest by each item's **true** quality. That models a service that already has viewers. Three conditions were run:

- **population**: the double as it is (knows quality);
- **launch**: no population statistics; the server knows nothing about quality;
- **+ content prior**: the server orders by a noisy proxy (correlation 0.45 with true quality) and sends it as the item's prior with 12 pseudo-impressions. This is upgrade C2, running through the real engine.

<!--T2-->
| Golden | Bar | A, population | B, population | A, launch | B, launch | A + content prior | B + content prior | What |
|---|---|---|---|---|---|---|---|---|
| F3-taste-lift | report (>= 2) | 1.9698 | 2.1195 | 2.2775 | 1.6799 | 2.5925 | 3.0154 | three seeds: mean lift of true top-3 nodes, days 3+, over catalogue share |
| F3-taste-rising | report (>= 1) | 0.6667 | 0.6111 | 0.6667 | 0.6111 | 0.7222 | 0.6667 | three seeds: share of viewer-runs whose top-3 share rose from day 0 to days 3+ |
| F3-dislike-ratio | report (<= 0.34) | 0.2789 | 0.2387 | 0.4250 | 0.2813 | 0.4948 | 0.2792 | three seeds: disliked-domain share days 2+ over its catalogue share |
| F3-hidden-interest | report (>= 0.5) | 0.1111 | 0.2222 | 0.3333 | 0.2778 | 0.5000 | 0.3889 | three seeds: share of viewer-runs whose hidden interest is shown above its catalogue share |
| F3-incomprehensible | report (<= 0.05) | 0.0152 | 0.0076 | 0.0152 | 0.0000 | 0.0147 | 0.0469 | three seeds: worst share of content truly incomprehensible |
| V-cold-20 | >= 0.25 | 0.4445 | 0.4584 | 0.2868 | 0.2768 | 0.3169 | 0.2942 | first 20 cards: expected completion, share of the way from random to the oracle |
| V-cold-skip | <= 0.35 | 0.1611 | 0.1944 | 0.2278 | 0.1917 | 0.1944 | 0.2194 | first 20 cards: fast skips |
| V-react-8 | >= 2 | 2.9268 | 2.5772 | 2.6839 | 2.3400 | 3.0311 | 2.6672 | after a like or save: that domain in the next 8 cards, over its catalogue share |
| V-explore-hit | >= 0.5 | 0.7531 | 0.7771 | 0.6298 | 0.6786 | 0.6730 | 0.6931 | exploration cards (days 1+) completed or truly liked |
| V-explore-lift | >= 1.5 | **1.1970** | **1.3990** | 1.4096 | 1.7686 | 1.5005 | 2.0287 | exploration cards truly liked, over a random eligible card |
| V-div-domains | >= 4 | 5.4991 | 5.6539 | 5.8988 | 5.8431 | 5.9335 | 5.8096 | distinct domains per 12 consecutive content cards, days 1+ |
| V-div-creator | <= 0.1 | 0.0462 | 0.0993 | 0.0709 | 0.0543 | 0.0986 | 0.0780 | largest share of one creator in a viewer's week |
| V-div-spacing | <= 0 | 0.0000 | 0.0000 | 0.0000 | 0.0000 | 0.0000 | 0.0000 | same creator inside 4 content cards |
| V-gain-15 | report | 5.6585 | 5.8565 | 5.5497 | 5.6324 | 5.3914 | 5.6745 | true words learned per 15 minutes of feed time |
| V-i+1-minutes | >= 0.75 | 0.8359 | 0.8398 | 0.8207 | 0.8301 | 0.8331 | 0.8248 | share of watch time on cards truly in the comfort or stretch window |
| V-completion | report | 0.6994 | 0.7172 | 0.6362 | 0.6522 | 0.6710 | 0.6826 | content cards watched to the end, days 1+ |
| V-explore-cards | report | 19.2222 | 18.8889 | – | – | – | – | exploration cards per viewer-week (days 1+) |
<!--/T2-->

<!--T2READ-->
**Reading.** Eighteen viewer-runs per column (six viewers, three seeds). Paired differences between "launch" and "+ content prior", with their standard errors, are in brackets.

- **What having no users costs.** Take away the population statistics and the real engine's first 20 cards fall from 0.44 / 0.46 to 0.29 / 0.28, and cards finished from 0.70 / 0.72 to 0.64 / 0.65. The existing FE-1 gates were calibrated in the first condition; launch is the second.
- **The content prior helps the week.** Cards finished rise by 3 points on both states (A +0.034 ± 0.019, B +0.031 ± 0.016). Exploration lift rises (A 1.41 → 1.50, B 1.77 → 2.03) and so does the three-seed taste lift (A 2.28 → 2.59, B 1.68 → 3.02; one standard error of that mean is about 0.5) and the hidden interest (A 0.33 → 0.50, B 0.28 → 0.39).
- **It does not fix the first session.** First 20 cards: A +0.031 ± 0.013, B +0.017 ± 0.031. The lab predicted +0.10. The difference is the first session's design: on the real engine it is a scripted round of domains drawn largely from the starter set, so there is little for a prior to choose between. To move the first 20 cards, the starter set's order and the first-session script would have to read the prior too (`FirstSession.swift`); that is a hook for F2 and is added to backlog item 2.
- **Words learned per 15 minutes are flat** (A 5.55 → 5.39, B 5.63 → 5.67), so the small drop the lab showed for C does not appear here.
- **No harm to the safeguards**: no spacing breaks; the worst viewer's incomprehensible share stays under the 5% bar (B 0.000 → 0.047 is one viewer-run).
- **A caveat on the "launch" columns.** In that mode the test double also picks the starter set with no quality knowledge. The real starter set is hand-picked, which is a kind of prior. True launch conditions for an A1 or A2 learner's first session sit between the "launch" and "+ content prior" columns.
- **Exploration lift passes its bar without population statistics** (B 1.77) and fails with them (B 1.40). With an all-knowing trending source, exploration has less left to find. The golden is sensitive to the condition it is read in.
<!--/T2READ-->

### 4.4 The lab: A, B and C in the launch world

The launch world: no population statistics; a quarter of items carry a sibling's topic tag; a third of what a viewer likes cuts across topics; a session mood; one Short in ten left looping. 5,000 items, six viewers, eight seeds, six simulated days of 24 content cards.

<!--T3-->
| Golden | Bar | A | B | C | What |
|---|---|---|---|---|---|
| F-taste-lift | >= 2 | **1.795** | **1.944** | 2.181 | mean lift of true top-3 nodes, days 3+, over catalogue share |
| F-taste-rising | >= 1 | **0.500** | **0.521** | **0.708** | share of viewers whose top-3 share rose from day 0 to days 3+ |
| F-dislike-ratio | <= 0.34 | **0.473** | **0.555** | **0.476** | disliked-domain share days 2+ over its catalogue share |
| F-dislike-abs | <= 0.03 | **0.135** | **0.135** | **0.188** | worst disliked-domain share of content days 2+ |
| F-not-interested-node | <= 0.05 | 0.029 | **0.056** | **0.062** | worst share of later content from a node marked not interested |
| F-not-interested-creator | <= 0 | 0.000 | 0.000 | 0.000 | same-creator cards later in the session after not interested |
| F-repeats | <= 0 | 0.000 | 0.000 | 0.000 | content items shown twice in the week (not liked or saved) |
| F-incomprehensible | <= 0.05 | 0.028 | 0.028 | 0.021 | worst share of content truly incomprehensible to the viewer |
| F-hidden-interest | >= 0.5 | **0.396** | **0.438** | **0.438** | share of viewers whose hidden interest is shown above its catalogue share, days 3+ |
| V-cold-20 | >= 0.25 | 0.318 | 0.306 | 0.406 | first 20 cards: expected completion, share of the way from random to the oracle |
| V-cold-skip | <= 0.35 | 0.223 | 0.214 | 0.185 | first 20 cards: fast skips |
| V-react-8 | >= 2 | 2.558 | 2.508 | 2.376 | after a like or save: that domain in the next 8 cards, over its catalogue share |
| V-adapt-swipes | <= 8 | **17.698** | **18.281** | **18.792** | cards from the first completed mood card until the mood holds 2 of the last 6 (median per viewer, mean) |
| V-adapt-lift | >= 2 | **1.396** | **1.310** | **1.178** | mood-domain share in cards 9+ of the session over its catalogue share |
| V-explore-hit | >= 0.5 | 0.651 | 0.608 | 0.714 | exploration cards (days 1+) completed or truly liked |
| V-explore-lift | >= 1.5 | **1.278** | **0.945** | 1.604 | exploration cards truly liked, over a random eligible card |
| V-div-domains | >= 4 | 6.272 | 6.517 | 6.283 | distinct domains per 12 consecutive content cards, days 1+ |
| V-div-creator | <= 0.1 | 0.069 | 0.069 | 0.062 | largest share of one creator in a viewer's week |
| V-div-spacing | <= 0 | 0.000 | 0.000 | 0.000 | same creator inside 4 cards |
| V-gain-15 | report | 3.743 | 3.685 | 3.386 | true words learned per 15 minutes of feed time |
| V-i+1-minutes | >= 0.75 | 0.801 | 0.798 | 0.794 | share of watch time on cards truly in the comfort or stretch window |
| V-completion | report | 0.627 | 0.628 | 0.657 | cards watched to the end, days 1+ |
| V-match | >= 0.35 | **0.309** | **0.302** | 0.370 | days 1+: expected completion of the cards shown, share of the way from random to the oracle |
| V-taste-mean | report | 0.064 | 0.056 | 0.062 | days 1+: the viewer's true taste for the cards shown (-1 to 1) |
| V-calibration | <= 0.22 | **0.280** | **0.276** | **0.233** | Brier score of P(complete), first 100 cards |

A: 12 of 22 met, B: 11 of 22 met, C: 14 of 22 met
<!--/T3-->

**Reading.**
- **Goldens met** (of the 22 with a bar): A 12, B 11, C 14.
- **Cold start**: the first 20 cards go from 31% to 41% of the way from a random card to the best possible 20. All of that gain is the content prior (ablation below). **The real engine does not show it** (§4.3: +0.02 on B), so treat this row as the lab's, not as a forecast.
- **Fit of the whole week** (`V-match`): 0.30 → 0.37. Completion rises from 63% to 66%. The viewer's true taste for what is shown does not move (0.056 → 0.062): the week fits better because the items are better, not because taste is read better.
- **Exploration** finds liked content at 1.60 times the chance rate and clears its bar, from 0.95 (B's least-seen rule is no better than chance in this world; A's 1.28 comes from picking the best card by value, which is not exploring).
- **Calibration**: the Brier score of `P(complete)` falls from 0.276 to 0.233. It still misses the 0.22 bar.
- **A cost that did not materialise**: words learned per 15 minutes fall from 3.7 to 3.4 in the lab (its viewer learns a word by tapping it, at most three taps a card, so finishing more cards means more minutes per tap). On the real engine, which also teaches through learning cards, the figure is flat with the prior (§4.3).
- **Not improved by C**: adaptation to a session mood (`V-adapt-*` fail in every state), the "not interested" leak (0.06 on B and C against a 0.05 bar), dislike suppression, the hidden interest.
- **Variety holds**: about six domains in any 12 cards, no creator above 7% of a week, no spacing breaks.

**Ablation.** Each kept upgrade alone on B, and removed from C; then the six that were tested and left out.

<!--T5-->
| State | F-taste-lift | F-hidden-interest | V-cold-20 | V-explore-lift | V-match | V-taste-mean | V-completion | V-gain-15 | V-calibration | V-react-8 |
|---|---|---|---|---|---|---|---|---|---|---|
| A | 1.861 | 0.389 | 0.311 | 1.185 | 0.315 | 0.062 | 0.631 | 3.749 | 0.277 | 2.561 |
| B | 1.828 | 0.417 | 0.300 | 0.969 | 0.302 | 0.046 | 0.623 | 3.767 | 0.279 | 2.408 |
| C | 2.247 | 0.472 | 0.410 | 1.506 | 0.365 | 0.053 | 0.651 | 3.486 | 0.236 | 2.369 |
| B+content_priors | 1.739 | 0.278 | 0.422 | 1.069 | 0.359 | 0.041 | 0.645 | 3.524 | 0.263 | 2.484 |
| C-content_priors | 1.966 | 0.389 | 0.300 | 1.460 | 0.306 | 0.064 | 0.631 | 3.446 | 0.236 | 2.727 |
| B+calibrate | 1.618 | 0.444 | 0.287 | 0.931 | 0.299 | 0.051 | 0.618 | 3.580 | 0.244 | 2.595 |
| C-calibrate | 1.961 | 0.500 | 0.418 | 1.414 | 0.354 | 0.050 | 0.651 | 3.648 | 0.265 | 2.399 |
| B+smart_explore | 1.955 | 0.333 | 0.302 | 1.645 | 0.304 | 0.055 | 0.637 | 3.466 | 0.276 | 2.572 |
| C-smart_explore | 1.915 | 0.361 | 0.412 | 0.963 | 0.362 | 0.056 | 0.651 | 3.536 | 0.233 | 2.321 |
| B+embed_retrieval | 1.834 | 0.528 | 0.295 | 1.042 | 0.316 | 0.066 | 0.618 | 3.690 | 0.279 | 2.328 |
| C-embed_retrieval | 1.959 | 0.417 | 0.404 | 1.343 | 0.366 | 0.052 | 0.637 | 3.538 | 0.237 | 2.498 |
| B+sampled_choice | 1.913 | 0.444 | 0.289 | 1.088 | 0.294 | 0.039 | 0.617 | 3.476 | 0.286 | 2.359 |
| C-sampled_choice | 1.741 | 0.333 | 0.409 | 1.624 | 0.372 | 0.058 | 0.659 | 3.638 | 0.235 | 2.532 |
| B+fast_cold | 2.032 | 0.389 | 0.276 | 0.949 | 0.300 | 0.047 | 0.626 | 3.537 | 0.288 | 2.349 |
| B+embed_taste | 1.993 | 0.528 | 0.290 | 0.918 | 0.300 | 0.047 | 0.625 | 3.536 | 0.286 | 2.395 |
| B+session_intent | 1.652 | 0.389 | 0.286 | 1.076 | 0.300 | 0.052 | 0.614 | 3.707 | 0.285 | 3.115 |
| B+adaptive_script | 1.923 | 0.472 | 0.288 | 0.957 | 0.291 | 0.033 | 0.616 | 3.593 | 0.281 | 2.651 |
| B+time_aware | 1.875 | 0.472 | 0.281 | 0.908 | 0.289 | 0.047 | 0.619 | 3.533 | 0.274 | 2.459 |
| B+learn_rate | 1.872 | 0.500 | 0.272 | 0.791 | 0.291 | 0.038 | 0.621 | 4.021 | 0.281 | 2.545 |
<!--/T5-->

**Reading the ablation.**
- **Content prior**: alone on B it lifts the first 20 cards from 0.30 to 0.42 and fit from 0.30 to 0.36; removed from C, both fall back to B's values. The largest single effect in the study.
- **Calibration**: alone, the prediction error falls from 0.279 to 0.244; removed from C it rises from 0.236 to 0.265. It changes nothing else, which is the intended behaviour.
- **Exploration by posterior**: alone, exploration lift 0.97 → 1.65; removed from C, 1.51 → 0.96.
- **`similar` source**: alone it raises the true taste of what is shown (0.046 → 0.066) and the hidden interest (0.42 → 0.53); removed from C, fit and taste do not change. **At this tag quality its contribution is inside the noise.** It is in C for the case §4.5 shows, where tags are poor, and it sits tenth in the backlog.
- **Sampled choice** (the price of a loggable probability): about 0.01 of fit (0.302 → 0.294 on B; 0.372 → 0.365 on C).
- **Left out**: the six rows at the bottom. None moves fit or the first 20 cards. `session_intent` raises the reaction to a like (×2.4 → ×3.1) at the cost of the week's taste lift; `learn_rate` raises words per 15 minutes by 7%, inside the noise, with less fit.

### 4.5 The lab under other conditions

<!--T6-->
| Condition | State | F-incomprehensible | V-cold-20 | V-match | V-taste-mean | V-completion | V-explore-lift | V-i+1-minutes | V-div-spacing | F-taste-lift |
|---|---|---|---|---|---|---|---|---|---|---|
| launch world, 5,000 items | A | 0.028 | 0.318 | **0.309** | 0.064 | 0.627 | **1.278** | 0.801 | 0.000 | **1.795** |
| launch world, 5,000 items | B | 0.028 | 0.306 | **0.302** | 0.056 | 0.628 | **0.945** | 0.798 | 0.000 | **1.944** |
| launch world, 5,000 items | C | 0.021 | 0.406 | 0.370 | 0.062 | 0.657 | 1.604 | 0.794 | 0.000 | 2.181 |
| 300 items | A | **0.489** | 0.361 | **-0.102** | -0.045 | 0.421 | **1.077** | 0.839 | **18.000** | **0.535** |
| 300 items | B | **0.467** | 0.352 | **-0.105** | -0.052 | 0.417 | **1.153** | 0.842 | **16.000** | **0.529** |
| 300 items | C | **0.444** | 0.361 | **-0.110** | -0.050 | 0.424 | **1.155** | 0.844 | **14.000** | **0.669** |
| 600 items | A | **0.338** | 0.337 | **0.098** | -0.043 | 0.496 | **1.095** | 0.846 | **2.000** | **1.057** |
| 600 items | B | **0.338** | 0.326 | **0.107** | -0.030 | 0.501 | **1.016** | 0.853 | **1.000** | **1.191** |
| 600 items | C | **0.325** | 0.341 | **0.109** | -0.023 | 0.501 | **1.461** | 0.847 | 0.000 | **1.169** |
| 1,000 items | A | **0.222** | 0.316 | **0.235** | -0.008 | 0.562 | **1.167** | 0.851 | 0.000 | **1.348** |
| 1,000 items | B | **0.215** | 0.298 | **0.226** | -0.017 | 0.555 | **1.101** | 0.845 | 0.000 | **1.158** |
| 1,000 items | C | **0.215** | 0.359 | **0.236** | -0.007 | 0.571 | 1.586 | 0.843 | 0.000 | **1.288** |
| 2,000 items | A | **0.056** | 0.300 | **0.293** | 0.017 | 0.615 | **1.276** | 0.830 | 0.000 | **1.333** |
| 2,000 items | B | 0.042 | 0.291 | **0.273** | 0.000 | 0.597 | **1.025** | 0.831 | 0.000 | **1.473** |
| 2,000 items | C | 0.049 | 0.356 | **0.322** | 0.023 | 0.622 | **1.434** | 0.816 | 0.000 | **1.428** |
| store mode (no lexical profile on video, 25% of level tags one band off) | A | **0.167** | **0.206** | **0.224** | 0.087 | 0.589 | **1.331** | 0.921 | 0.000 | 2.179 |
| store mode (no lexical profile on video, 25% of level tags one band off) | B | **0.174** | **0.200** | **0.208** | 0.070 | 0.569 | **0.942** | 0.924 | 0.000 | 2.188 |
| store mode (no lexical profile on video, 25% of level tags one band off) | C | **0.160** | 0.256 | **0.295** | 0.125 | 0.613 | 1.956 | 0.914 | 0.000 | 2.847 |
| store mode (no lexical profile on video, 25% of level tags one band off) | C + behaviour offset | **0.160** | 0.255 | **0.288** | 0.116 | 0.614 | 1.753 | 0.918 | 0.000 | 2.483 |
| 5% of topic tags wrong | A | 0.021 | 0.312 | **0.316** | 0.056 | 0.627 | **1.296** | 0.789 | 0.000 | **1.849** |
| 5% of topic tags wrong | B | 0.028 | 0.285 | **0.304** | 0.046 | 0.620 | **1.148** | 0.792 | 0.000 | **1.928** |
| 5% of topic tags wrong | C | 0.028 | 0.397 | 0.369 | 0.067 | 0.654 | **1.461** | 0.788 | 0.000 | 2.218 |
| 50% of topic tags wrong | A | 0.035 | 0.273 | **0.319** | 0.053 | 0.620 | **1.312** | 0.788 | 0.000 | **1.806** |
| 50% of topic tags wrong | B | 0.021 | 0.266 | **0.312** | 0.039 | 0.624 | **0.967** | 0.781 | 0.000 | **1.612** |
| 50% of topic tags wrong | C | 0.014 | 0.375 | 0.358 | 0.038 | 0.646 | **1.296** | 0.793 | 0.000 | **1.469** |
| quality proxy correlation 0.2 | A | 0.028 | 0.311 | **0.315** | 0.062 | 0.631 | **1.185** | 0.804 | 0.000 | **1.861** |
| quality proxy correlation 0.2 | B | 0.028 | 0.300 | **0.302** | 0.046 | 0.623 | **0.969** | 0.801 | 0.000 | **1.828** |
| quality proxy correlation 0.2 | C | 0.028 | 0.336 | **0.338** | 0.065 | 0.642 | **1.375** | 0.794 | 0.000 | **1.923** |
| quality proxy correlation 0.7 | A | 0.028 | 0.311 | **0.315** | 0.062 | 0.631 | **1.185** | 0.804 | 0.000 | **1.861** |
| quality proxy correlation 0.7 | B | 0.028 | 0.300 | **0.302** | 0.046 | 0.623 | **0.969** | 0.801 | 0.000 | **1.828** |
| quality proxy correlation 0.7 | C | 0.042 | 0.445 | 0.398 | 0.055 | 0.676 | **1.351** | 0.796 | 0.000 | 2.109 |
<!--/T6-->

**Reading.**
- **Catalogue size decides more than the engine does.** At 300 items (close to the live French catalogue on 9 December: 188 videos, 113 news items, 12 Discover pieces) the worst-served viewer, usually the beginner, finds 44–49% of their week truly incomprehensible in every state, creator spacing breaks 14 to 18 times, and the week fits the viewer worse than random picks from the eligible catalogue would (fit −0.10). At 600 items it is 33%, at 1,000 items 22%. The engine's safeguards hold from about 2,000 items. **No upgrade in this study substitutes for supply.**
- **Store mode** (no lexical profile on third-party video, a quarter of level tags one band off): 16–17% incomprehensible in every state. The behaviour-learned offset does not lower it. C's other upgrades still raise fit (0.21 → 0.30) and the first 20 cards (0.20 → 0.26).
- **Tag quality**: going from a quarter of tags wrong to 5% wrong changes almost nothing (C's taste lift 2.18 → 2.22; fit unchanged). At half wrong, taste lift falls by about a third (C 1.47, B 1.61) while fit holds. So a better tagger pays only if today's tags are worse than a quarter wrong, and nobody has measured them. **Measure 100 items before building the tagger** (backlog 8).
- **Where the `similar` source earns its place**: in a harsher world (60% of tags wrong, most of taste cutting across topics; `scorecards/harsh-tags.txt`) it raises B's taste lift from 1.41 to 1.80, the true taste of what is shown from 0.031 to 0.065 and fit from 0.27 to 0.30. The taste vector on the phone reaches 1.64, 0.045 and 0.27 there.
- **How good the prior has to be**: at a correlation of 0.2 with true quality the first 20 cards reach 0.34 (B: 0.30) and fit 0.34; at 0.45, 0.41 and 0.37; at 0.7, 0.45 and 0.40. A weak proxy still helps; the gain grows with its quality.
- **In FE-1's own world with population statistics** (T4 below), where the server already knows quality, C's cold-start gain disappears, as it should (0.54 → 0.55). What remains: calibration (0.241 → 0.212, inside the bar), exploration (0.83 → 1.45) and fit (0.46 → 0.49).

<!--T4-->
**T4. The lab in FE-1's world with population statistics (8 seeds).**

| Golden | Bar | A | B | C | What |
|---|---|---|---|---|---|
| F-taste-lift | >= 2 | **1.687** | **1.555** | **1.824** | mean lift of true top-3 nodes, days 3+, over catalogue share |
| F-taste-rising | >= 1 | **0.562** | **0.562** | **0.458** | share of viewers whose top-3 share rose from day 0 to days 3+ |
| F-dislike-ratio | <= 0.34 | **0.489** | **0.458** | **0.344** | disliked-domain share days 2+ over its catalogue share |
| F-dislike-abs | <= 0.03 | **0.135** | **0.198** | **0.125** | worst disliked-domain share of content days 2+ |
| F-not-interested-node | <= 0.05 | 0.014 | **0.062** | **0.053** | worst share of later content from a node marked not interested |
| F-not-interested-creator | <= 0 | 0.000 | 0.000 | 0.000 | same-creator cards later in the session after not interested |
| F-repeats | <= 0 | 0.000 | 0.000 | 0.000 | content items shown twice in the week (not liked or saved) |
| F-incomprehensible | <= 0.05 | 0.028 | 0.021 | 0.028 | worst share of content truly incomprehensible to the viewer |
| F-hidden-interest | >= 0.5 | **0.438** | **0.438** | **0.417** | share of viewers whose hidden interest is shown above its catalogue share, days 3+ |
| V-cold-20 | >= 0.25 | 0.538 | 0.536 | 0.551 | first 20 cards: expected completion, share of the way from random to the oracle |
| V-cold-skip | <= 0.35 | 0.150 | 0.157 | 0.140 | first 20 cards: fast skips |
| V-react-8 | >= 2 | 2.613 | 2.329 | 2.409 | after a like or save: that domain in the next 8 cards, over its catalogue share |
| V-adapt-swipes | <= 8 | **n/a** | **n/a** | **n/a** | cards from the first completed mood card until the mood holds 2 of the last 6 (median per viewer, mean) |
| V-adapt-lift | >= 2 | **n/a** | **n/a** | **n/a** | mood-domain share in cards 9+ of the session over its catalogue share |
| V-explore-hit | >= 0.5 | 0.734 | 0.699 | 0.740 | exploration cards (days 1+) completed or truly liked |
| V-explore-lift | >= 1.5 | **1.164** | **0.831** | **1.449** | exploration cards truly liked, over a random eligible card |
| V-div-domains | >= 4 | 6.294 | 6.579 | 6.269 | distinct domains per 12 consecutive content cards, days 1+ |
| V-div-creator | <= 0.1 | 0.062 | 0.062 | 0.076 | largest share of one creator in a viewer's week |
| V-div-spacing | <= 0 | 0.000 | 0.000 | 0.000 | same creator inside 4 cards |
| V-gain-15 | report | 3.520 | 3.882 | 3.951 | true words learned per 15 minutes of feed time |
| V-i+1-minutes | >= 0.75 | 0.794 | 0.795 | 0.793 | share of watch time on cards truly in the comfort or stretch window |
| V-completion | report | 0.706 | 0.694 | 0.707 | cards watched to the end, days 1+ |
| V-match | >= 0.35 | 0.459 | 0.456 | 0.487 | days 1+: expected completion of the cards shown, share of the way from random to the oracle |
| V-taste-mean | report | 0.068 | 0.053 | 0.083 | days 1+: the viewer's true taste for the cards shown (-1 to 1) |
| V-calibration | <= 0.22 | **0.243** | **0.241** | 0.212 | Brier score of P(complete), first 100 cards |

A: 13 of 20 met, B: 12 of 20 met, C: 13 of 20 met
<!--/T4-->

### 4.6 Time to the right level

`levellab.py`: F2's ability rule ported line for line; 200 simulated learners per scenario; the answer model is deliberately not the rule's own curve. The **B** column of the lab reproduces what the real engine showed (no movement); the real engine's own values for B are 0.125, 0.0 and 0.0 on the first three rows.

<!--T7-->
| Golden | Bar | B | C-check | C-check+K | C-belief |
|---|---|---|---|---|---|
| L-over-down-by14 | >= 0.8 | **0.00** | **0.79** | 0.96 | 0.98 |
| L-under-A2-by7 | >= 0.8 | **0.00** | 0.99 | 1.00 | 0.91 |
| L-under-B1-by21 | >= 0.8 | **0.00** | 0.97 | 0.94 | 0.94 |
| V-level-days-over(A1 placed B1) | report | 31.00 | 31.00 | 9.50 | 5.00 |
| V-level-days-under(B1 as beginner) | report | 31.00 | 10.00 | 6.00 | 5.00 |
| V-level-days-over1(A2 placed B1) | report | 31.00 | 18.00 | 2.00 | 5.00 |
| V-level-days-under1(A2 placed A1) | report | 31.00 | 5.00 | 3.00 | 4.00 |
| V-level-false(steady A2: max band changes) | <= 2 | 0.00 | **4.00** | **6.00** | 2.00 |
| V-level-steady-end(within one band) | >= 1 | 1.00 | 1.00 | 1.00 | 1.00 |
| V-level-steady-exact(reads A2 at day 30) | report | 1.00 | 0.83 | 0.80 | 0.96 |
| V-level-steady-mean-changes | report | 0.00 | 0.45 | 1.25 | 0.34 |
| V-level-probes(30 days, steady learner, mean) | report | 0.00 | 90.00 | 90.00 | 54.11 |
| V-level-probes(30 days, over-placed learner, mean) | report | 0.00 | 90.00 | 90.00 | 55.70 |
<!--/T7-->

- **`C-belief` is the proposal.** It meets the three audit goldens that B defers, reaches the right level in about five days from one or two bands off, and a steady learner's level changes at most twice in 30 days (0.3 times on average).
- The two θ-nudging variants are faster in places but flap (up to six band changes for a steady learner), which is why the proposal is a belief with a switching threshold.
- Cost: about 54 cold items in a learner's first 30 days (5 a day in week one, then about 1 a day).

### 4.7 Predicting whether an answer will be right

`ktlab.py`: 300 simulated learners, 300 answers each over 15 days. Every predictor works per learner, with no logs from anyone else. Lower log loss and Brier are better; ECE is the calibration error.

<!--T8-->
| Predictor | log loss | Brier | ECE | AUC | log loss, first 60 answers |
|---|---|---|---|---|---|
| base | 0.6388 | 0.2240 | 0.0159 | 0.648 | 0.6457 |
| beta-A (main today) | 0.5777 | 0.1973 | 0.0699 | 0.761 | 0.6407 |
| beta-B (F2) | 0.5710 | 0.1953 | 0.0360 | 0.753 | 0.6242 |
| bkt (fixed priors) | 0.5386 | 0.1807 | 0.0424 | 0.800 | 0.6248 |
| elo | 0.5890 | 0.2006 | 0.1019 | 0.766 | 0.6225 |
| elo+memory | 0.5878 | 0.1999 | 0.1099 | 0.773 | 0.6247 |
| hybrid (C: bkt + ability prior + forgetting) | 0.5201 | 0.1737 | 0.0315 | 0.811 | 0.6014 |

| Other learners' logs used to calibrate concept difficulty | log loss | ECE | AUC |
|---|---|---|---|
| 0 | 0.5201 | 0.0315 | 0.811 |
| 30 | 0.5228 | 0.0307 | 0.808 |
| 100 | 0.5227 | 0.0303 | 0.808 |
| 300 | 0.5230 | 0.0301 | 0.808 |
| 1000 | 0.5231 | 0.0302 | 0.808 |
<!--/T8-->

- **The first proposal was wrong and the lab said so.** An Elo-style ability score with a memory term is the worst calibrated of the six (ECE 0.11). It is listed as rejected.
- **The hybrid** (per-concept tracing, a starting belief from ability against difficulty, forgetting) has the lowest log loss (0.520 against 0.578 for today's per-concept Beta and 0.571 for F2's guess-corrected one) and the best calibration (0.032).
- **Other learners' logs add nothing here.** Calibrating concept difficulty on 30 to 1,000 other learners leaves log loss where it was (0.520 → 0.523). In this simulation the learner's own history carries the information. That is a property of the simulated world and one of the first things to re-check on real logs.

### 4.8 Headroom: where can intelligence pay at launch?

A diagnostic, not a state. B is handed things no engine can have, to see how much each is worth.

<!--T9-->
| Golden | Bar | B | B+true-taste | B+quality-proxy | B+true-taste+quality-proxy | B+true-taste-in-retrieval-too | all-three |
|---|---|---|---|---|---|---|---|
| F-taste-lift | >= 2 | **1.828** | 2.185 | **1.739** | 2.407 | 2.979 | 3.586 |
| F-hidden-interest | >= 0.5 | **0.417** | 0.611 | **0.278** | 0.500 | 0.694 | 0.750 |
| V-cold-20 | >= 0.25 | 0.300 | 0.441 | 0.422 | 0.533 | 0.492 | 0.575 |
| V-completion | report | 0.623 | 0.632 | 0.645 | 0.674 | 0.641 | 0.689 |
| V-match | >= 0.35 | **0.302** | **0.331** | 0.359 | 0.398 | **0.342** | 0.429 |
| V-taste-mean | report | 0.046 | 0.102 | 0.041 | 0.106 | 0.124 | 0.139 |
| V-calibration | <= 0.22 | **0.279** | **0.242** | **0.263** | **0.225** | **0.229** | 0.216 |
<!--/T9-->

- A **perfect taste model in scoring** lifts fit from 0.30 to 0.33. Perfect taste in retrieval as well: 0.34 (and the taste lift from 1.8 to 3.0).
- A **realistic quality proxy** alone (correlation 0.45): 0.36.
- All three: 0.43.

Knowing the content is worth more than knowing the viewer, at this stage, in this model of viewers. And a taste model's value is capped by retrieval: the phone can only choose among the 150 candidates the server sent.

### 4.9 What these numbers do not show

- **No real learner has used any of this.** The viewers are a model ("the simulation encodes our assumptions", as the build plan puts it). The decision log of §6 is what replaces the model with evidence.
- **C was not run in Swift.** Its numbers are the lab's, except the content prior (§4.3), and that one comparison showed the lab overstating a gain. The other lab gains (calibration, exploration, the level belief, the answer predictor) carry the same risk until each has its Swift golden. Each backlog item names the Swift golden that will check it once built.
- **The lab leaves out learning cards.** Words learned per 15 minutes in the lab counts only words picked up by tapping; the real engine's figure (5.7 to 5.9) includes packs and checks.
- **A week is short.** Nothing here measures retention, month-two taste drift or long-run learning.
- **The launch world's parameters are guesses**: a quarter of tags wrong, a third of taste across topics, a 0.45 correlation for the quality proxy. §4.5 moves each one.


---

## 5. Ranked backlog for state C

Ranked by measured gain per hour, with launch risk as the tie-breaker. Effort is in AI-agent hours for build, tests and one review pass. "Hook" means a few lines in a hot file that the hot file's owner applies; everything else is new files, so sessions do not collide.

**Owner decisions this backlog needs**

| # | Decision | Default if no answer |
|---|---|---|
| D1 | Allow a level check: a few cold items a day at the learner's read level and one band above, inside Foundation too (reverses engine-10-1) | not built; the level stays where placement put it (B's behaviour: 4 of 8 steady learners sat one band off for 30 days in the harness) |
| D2 | Keep de-identified training rows for 24 months; name "improving recommendations" in the privacy policy | 180 days only |
| D3 | May YouTube statistics (views, likes) feed an item's prior? They are refreshed inside the 30-day window and only a derived number is kept | priors from the channel tier and the LLM judge only |
| D4 | Fund the LLM tagger and judge (all LLM paths were down on 9 December: O-LLM1) | items 2 and 8 run on YouTube statistics and channel tiers only |

**The backlog**

| # | Item | Files | Hours | Depends on | Risks | Verified by | Owner (no collision with F2 or F7) |
|---|---|---|---|---|---|---|---|
| 1 | **Decision logging** (§6): `feed_decision`, filled value terms, propensity on every slot, serve log, feature snapshot, the three dropped sources | new `ios/Okiri/Services/FeedDecisionLog.swift`; catalogue entries in `Services/Telemetry.swift`; backend `functions/events` catalogue and `events_v2.json`, `functions/feed/index.ts` (serve log), migration `0071_feed_serve_log.sql`. Hook: `FeedModel.recordImpression` and the slot choice in `FeedComposer.nextChoice` | 12–16 | D2 for retention only | payload size; the sampled choice costs a little fit (§4.4); a privacy review of the new fields | contract test and replay test (§6.5); lab row `C-sampled_choice` | **Backend session** (server half); **a new engine-v3 session** (device half, new file); **F2** applies the two hooks |
| 2 | **Content-derived priors** | backend only: `functions/enrich` (compute), `_shared/feed_v2_select.ts` and the candidate SQL (order by the prior through the existing smoothing), migration `0072_item_prior.sql` | 8–10 | D3, D4 | the proxy may correlate less with real appeal than assumed (§4.5 shows 0.2); popularity bias toward large channels (cap the term, keep it inside-channel); **measured on the real engine it lifts the week (+3 points finished) but not the first session**, unless the starter order and first-session script read it too (a hook in `FirstSession.swift`) | Swift `EvalLaunchFeedTests`, `-prior` against `-nopop`: `V-completion` up by ≥ 0.03 (measured: +0.03), and `V-cold-20` up by ≥ 0.05 once the first-session hook is in (measured without it: +0.02); new backend goldens (monotone in inputs; real data outweighs the prior after 40 impressions) | **Backend session**; **F2** for the first-session hook |
| 3 | **Level belief (level check)** | new `ios/Okiri/Services/LevelBelief.swift` (pure, reuses the placement belief in `AssessmentService`); probe supply from authored A2 and B1 items. Hook: lesson composition (`ConceptSelector`, `LessonSession`) and `AppStore.recordReview` | 10–12 | **D1** | a learner meets items above their level (5 a day in week one, framed as a quick check); authored probes stop at B1 | `EvalLevelDriftTests`: `L-over-down-by14`, `L-under-A2-by7`, `L-under-B1-by21` turn from known issues to asserted; `levellab.py` | **New engine-v3 session** writes the file and tests; **F2** wires the hooks |
| 4 | **Per-learner calibration** | new `ios/Okiri/Services/FeedCalibration.swift`; state rides `FeedTaste`'s persistence. Hook: one term in `FeedScorer.predict`, one call in `FeedModel.cardDidDisappear` | 5–6 | none | learns only from cards it chose to show (bounded to ±2.5 logit, step shrinks); must reset with "Reset what it learned" | lab `V-calibration`; a Swift golden on the Brier score of `P(complete)` (the harness already records predictions in `SimDifficultyPrediction`) | **New engine-v3 session**; **F2** applies the hooks |
| 5 | **Exploration by posterior** | `FeedComposer.nextChoice` (explore pass) | 2–3 | lands after F2's A5 fix, in the same lines | F2 changed this code this week; keep one owner | Swift `V-explore-lift`, `F3-hidden-interest`; lab | **F2** |
| 6 | **Three-seed feed goldens and the launch goldens** | `ios/OkiriTests/EngineEval/EvalLaunchFeedTests.swift` (delivered on this branch), `EvalFeedTasteTests.swift` (read three seeds), `FeedSim/SimCandidateSource.swift` (the no-population and prior modes, delivered) | 1–2 | none | the suite adds about eight minutes to an eval run | itself | **Delivered here**; **F2** adopts |
| 7 | **Wire the three dead signals** | the views that own the too-hard chip, the subtitle toggle and line replay call `FeedModel.difficultyAnswered`, `subtitlesToggled`, `replayedLine` (they exist) | 3–4 | none | UI space on the card | a telemetry contract test that the three events fire; the flow controller's "too hard" path gets its first real input (audit A7) | **F7** |
| 8 | **LLM tagger at ingest**, after measuring today's tags on 100 items (if fewer than a quarter are wrong, stop there: §4.5) | backend `functions/enrich` and `_shared/llm.ts`; a hand-checked golden set of 100 items | 1 to measure, then 6–8 | D4 | LLM paths are down; in store mode only titles and descriptions of third-party video may be read | tagger accuracy on the golden set; lab tag-quality rows (§4.5) | **Backend or content session** |
| 9 | **Answer predictor (shadow)** | new `ios/Okiri/Services/KnowledgeTrace.swift`; reads `Concept` and FSRS state; logs `predicted` on `learning_card_answer` (item 1) | 8–10, then 4 to use it in the planner | item 1 for the log field | a second belief beside mastery can confuse; shadow mode keeps it out of decisions until scored | `ktlab.py`; a new EngineEval suite scoring log loss and calibration error against `EvalLearner` | **New engine-v3 session**; the lessons session uses it later |
| 10 | **`similar` source from embeddings** | migration `0073_item_embedding.sql` (`create extension vector`, `vector(384)`); offline job `backend/tools/embed/` (Python, multilingual-e5-small); `functions/feed` source and quota; request field `likedItemIds` (≤ 8) in `PoolFeedService` | 10–12 | text to embed: Okiri's own items fully, third-party video by title and description | small gain while tags are good (§4.4, §4.5); a new extension on the live database; item ids of liked items travel in the request (seen ids already do) | backend golden (neighbours of a liked item are served; blocked items are not); lab `V-match`, `V-taste-mean` | **Backend session** |
| 11 | **Trial pool for originals** (dormant) | backend `functions/feed` (`trial` source), `item_stats` stop rule | 5–6 | item 2 (prior from siblings) | none at launch; it does nothing until there are learners | backend goldens | **Backend session**, after launch |

**Totals.** Items 1–7 (the launch set): 41–53 hours. Items 8–11: 33–40 hours. All eleven: 74–93 hours.

**What to do if there is one day.** Items 2 and 6, then the server half of item 1. They need no hot file, no owner decision beyond D3, and no view.


---

## 6. The impression and event logging schema (so the data exists later)

**Why this is launch work.** A learned ranker, a tuned weight, a calibrated prior and an honest A/B readout all need one thing: for every card shown, **what the engine knew, what it chose among, how likely that choice was, and what happened**. Today the first three are not recorded (gap G5). Events cannot be back-filled, so every week without this is a week of data that later models cannot use.

### 6.1 Design rules

1. **One decision record per card that makes an impression.** It is built when the slot is composed and sent when the card qualifies as seen. Outcomes join on `decisionId`.
2. **Log what the engine believed, never the learner's raw knowledge.** Coverage estimates and band shares, yes. Known words, lemma ids, search text, transcripts: never (the existing `neverSent` list stays).
3. **A selection probability on every slot.** A best-first choice has no probability to log, so nothing can be evaluated off-policy. Ordinary slots become a draw from the top five rule-passing candidates with `p ∝ exp(V / T)` at a temperature where the best card wins about nine times in ten; the probability is logged. The existing 0.05 jitter goes.
4. **Features travel with the event.** Item rows are deleted after 30 days (YouTube terms), so a join made later finds nothing. The decision record carries the item's Okiri-derived features (level estimate, topic nodes, band shares, duration bucket). Nothing copied from YouTube's API is stored in it.
5. **Versions on everything.** Engine build, `rankerConfigVersion`, experiment arm, embedding model id, tagger version, lexicon version.
6. **No new third party.** Events go to Okiri's own `events` function and tables, as today. Okiri Kids sends none of this (§7).

### 6.2 Device events

Existing events stay. Fields marked **new** are added; fields marked **fill** exist in the catalogue today and are never populated.

**`feed_decision`** (new; one per impression; sent with the `feed_card_view` it belongs to)

| Field | Type | Notes |
|---|---|---|
| `decisionId` | uuid | join key for the exit, actions, taps and answers on this card |
| `requestId`, `sessionId`, `position`, `sessionCardIndex` | | as today, plus the index of the card inside the session |
| `policy` | `{build, rankerConfigVersion, arm, embedModel, taggerVersion, lexiconVersion}` | **new** |
| `slotType` | content, explore, follow, learning, script | **fill**; `script` is new (first-session script) |
| `propensity` | 0…1 | **new**: probability this card was chosen for this slot under rule 3; exploration slots log theirs as today |
| `candidates` | int | eligible candidates when the slot was filled |
| `alternatives` | up to 5 × `{itemId, v, p}` | **new**: the best candidates not chosen. Sent on a 20% sample of slots (`alternativesSampled: true`) to bound volume |
| `item` | `{kind, level, levelIsEstimate, windowSec, ageDays, topics:[{node, w}], creatorKey, source, sourceScore, sourcePropensity, hasLex, tokens, bandShares[8], difficultyScore, wps}` | **new**: the feature snapshot of rule 4 |
| `value` | number | **fill** |
| `terms` | `{engagement, taste, learning, freshness, load, exploration}` | **fill** |
| `pred` | `{complete, like, save, share, fastSkip, notInterested, hard}` | **new** |
| `taste` | `{combined, longTerm, session, creator, format, evidence, nearBlocked}` | **new**; scalars only, never the taste table |
| `comprehension` | `{coverage, fit, class, zone, unknownTypes, newWords}` | **fill** (coverage, class) and **new** (the rest) |
| `learner` | `{band, tolerance, flowSuccess, loadBudget, easing, daysSinceInstall, tasteImpressions}` | **new**; coarse state only, numbers bucketed where exact values add nothing |
| `reason` | enum | **fill**: the "why you're seeing this" reason |

**`feed_card_exit`** (existing): add `decisionId`; **fill** `maxProgress` and `loops`; **new** `pauses`, `deliberateReplay` (a replay gesture, as opposed to an idle loop), `backgroundMs` (time the app was not frontmost, so news dwell stops counting it: audit A8).

**`feed_card_action`**, **`word_tap`**, **`feed_difficulty`**, **`subtitle_toggle`**: add `decisionId`. The last two have no caller in any view today (gap G10); wiring them is backlog item 7.

**`learning_card_answer`** (existing): add
`predicted` (the engine's P(correct) before the answer, with `predictorVersion`), `independence` (cold, spaced, just taught, same sitting), `daysSinceLastPractice`, `itemBand`, `options` (for the guess rate), and a real `firstTry` (it is hard-coded `true` today).

**`level_belief`** (new; at most one a day): the belief over levels after the day's cold answers `{A1…B2}`, the level read, and probes asked. Feeds the audit of the level check.

### 6.3 Server tables

```sql
-- What each response contained. Written by `feed` (it writes nothing about a response today).
create table feed_serve_log (
  request_id     uuid primary key,
  served_at      timestamptz not null default now(),
  subject        text not null,          -- pseudonymous: user id for signed-in callers, install id otherwise
  language       text not null,
  level          text not null,
  first_open_stage smallint,
  hints          jsonb not null,         -- counts and top topic node ids as sent; never lemma ids
  source_counts  jsonb not null,         -- planned and filled per source
  items          jsonb not null,         -- [{id, source, score, propensity}] in served order
  config_version int  not null,
  arm            text
);

-- Okiri-derived item features that must outlive the 30-day item row.
create table item_feature_snapshot (
  item_id        text not null,
  feature_version int not null,
  kind           text not null,
  level          text, level_is_estimate boolean,
  topics         jsonb,                  -- [{node, w}] with tagger version
  band_shares    real[],                 -- lexical profile summarised to 8 band shares
  duration_bucket smallint,
  embed_model    text,                   -- the model id; the vector lives in item_embedding
  quality_prior  real,                   -- the content-derived prior (backlog item 2) and its inputs' version
  created_at     timestamptz not null default now(),
  primary key (item_id, feature_version)
);

-- The joined, de-identified training view (materialised nightly).
-- decision ⋈ exit ⋈ actions ⋈ taps, keyed by a rotating pseudonym; no free text; no ids that
-- resolve to a person outside this table.
create materialized view feed_training_rows as ...;
```

`events` also needs two fixes found in this study: accept `source` values `official`, `discover` and `reverse` (their impressions are rejected and lost today), and index `(event_name, (props->>'decisionId'))`.

### 6.4 Retention, volume and consent

| | Proposal | Status |
|---|---|---|
| Raw events and `feed_serve_log` | 180 days (the existing proposal) | owner decision 12 in the build plan |
| `feed_training_rows` | 24 months, de-identified, deleted with the account | **new owner decision** |
| `item_stats`, `item_feature_snapshot` | kept (no personal data) | |
| Volume | about 0.6 kB per decision after key shortening and the 20% alternatives sample; about 100 cards a day per active learner → 60 kB a day; 1,000 daily learners → 11 GB per 180 days | fits the Pro plan with paid storage; revisit at 10,000 |
| Consent (Okiri, 18+) | first-party product-interaction data, already declared in the privacy labels. Using it to train ranking models for everyone should be named in the privacy policy; a "help improve recommendations" switch (on by default, honoured server-side like speech training consent) is the cautious form | **owner and store session** |
| Okiri Kids | none of §6 applies; nothing is logged per card | §7 |

### 6.5 How it is verified

- A contract test: every `feed_card_view` in a simulated week has a `feed_decision` with all required fields, and `Σ p` over each sampled slot's chosen card and alternatives is ≤ 1.
- A replay test: `CounterfactualReplay` (already in `ios/OkiriTests/FeedSim/`) re-scores a logged week under a second `RankerConfig` and its inverse-propensity estimate of the completion rate lands within the simulation's own confidence interval of the true rerun.
- The cost of rule 3 is measured, not assumed: fit, the first 20 cards and completion with and without the sampled choice (§4.4 reports it: about 0.01 of fit).


---

## 7. Privacy: what runs where, and the Kids rules

### 7.1 On the device versus on the server

| Thing | Where it lives | Leaves the device as |
|---|---|---|
| Known-word set, per-word evidence | device only | never (unchanged) |
| Taste table, session layer, creator and format affinities | device; mirrored to the learner's own account row | ≤ 20 topic affinities and a sample per domain in a request (unchanged) |
| **Taste vector and session vector (new)** | device only | never. Item embeddings come *down* with the candidates; the dot product happens on the phone |
| **Per-learner calibration weights (new)** | device; may ride the account mirror | never to any other party |
| **Level belief (new)** | device | the level read, as today; the daily `level_belief` event if events are on |
| Hybrid knowledge-tracing state (new) | device, beside the mastery state it extends | predicted probability on the answer event |
| **Item embeddings (new)** | computed once per item, server side | content only; no learner data is involved in making them |
| **Content-derived priors, LLM tags (new)** | server side, per item | content only |
| Decision and outcome events (new fields) | Okiri's own `events` | pseudonymous, first party, no third party |
| Population statistics (`item_stats`) | server | aggregates only; a rate is served only with ≥ 20 impressions behind it or shrunk to the prior |

Two consequences worth stating plainly:

- **Smarter does not mean more data leaves the phone.** Every learner-specific upgrade in state C (taste vector, calibration, level belief, knowledge tracing, the adaptive first session) runs on the device. The server-side upgrades are about content.
- **Third parties see content, not people.** The LLM tagger (through OpenRouter) and any embedding job read item text: Okiri's own summaries, stories and lessons, and titles and descriptions of videos. They never receive a learner id, an event or a child's data. The embedding model is small enough to run in Okiri's own job (multilingual-e5-small, 118 M parameters), so embeddings need no vendor at all.

### 7.2 Okiri Kids

The rules already decided: a separate app; child data stays on the device in version 1; no third-party analytics, advertising or SDKs; never train on children's data, with or without consent; child speech is recognised on device or on Okiri's own server and deleted at once.

Apple's wording, which these rules satisfy (App Store Review Guidelines, fetched 9 December 2026): 1.3, "Kids Category apps may not send personally identifiable information or device information to third parties. Apps in the Kids Category should not include third-party analytics or third-party advertising"; 5.1.4, apps "intended primarily for kids should not include third-party analytics or third-party advertising". The amended COPPA rule (in force since June 2025, full compliance date 22 April 2026) adds separate parental consent before any disclosure to a third party, a written retention policy and a written security programme.

What the launch upgrades mean for Kids:

| Upgrade | In Kids? | Why |
|---|---|---|
| Item embeddings, LLM tags, content-derived priors | **Yes** | content only; computed before any child opens the app; nothing about a child is sent anywhere |
| Taste vector, calibration, level belief, knowledge tracing | **Yes, on device only** | the state never leaves the device; it is cleared with the profile |
| Adaptive first session | **Yes** | on device |
| Decision logging (§6) | **No** | Kids keeps its daily count aggregates and nothing per card |
| Population statistics from Kids | **No** | no child event reaches `item_stats`. Kids content starts from content-derived priors and the adult app's aggregates for the same item, where the item exists in both |
| Any model trained on logs | **Never on Kids data** | a model trained on adult logs may be *used* in Kids only as shipped weights, and only for content the Kids catalogue admits |
| Server candidate requests | topic hints stay off | Kids has no search and no interest hints today; the Kids pool is small and curated, so the phone can rank the whole of it locally |

One open point is not the engine's to settle: the Kids Category stops at age 11, while the handoff describes bands up to 17 (owner decision O-KID0). The engine design is the same either way, because nothing in it sends a child's data off the device.


---

## 8. Appendix: later, at scale

These were considered for launch and **rejected because they need data Okiri will not have**. Each has the trigger at which it starts to pay. The triggers are estimates anchored to the cited sources, and each one should be re-checked against the logged data of §6 before any build.

| Idea | What it needs | Trigger | Evidence for the trigger | What to do before then |
|---|---|---|---|---|
| **Learned weights for the value model** (logistic regression per action on logged decisions) | impressions with features, propensities and outcomes | **about 20,000 logged impressions** (roughly 200 learners for one week) for a pooled per-action model with a dozen features; per-band models at 100,000 | a dozen coefficients need a few thousand events per rare action; saves and shares run at 1–3% | ship §6 logging; keep hand-set weights overridable (`ranker_config`, already built) |
| **Calibrated population priors per item** | ≥ 40 impressions per item before the item's own rate outweighs its prior | **about 300 daily learners** on a pool of 2,000 items | binomial: 40 impressions separate a 40% item from a 60% item with about 10% error; `n / (n + 20)` already implements the hand-over | content-derived priors (backlog 2) |
| **Traffic-pool testing of new originals** (small audience first, widen on results) | enough new learners per day to give each new item about 100 impressions in its first days | **about 500 daily learners** for 10 new items a week | ranking two items with 80% power needs about 97 impressions each | the mechanism ships dormant: a `trial` source with a guaranteed slot share and a Beta prior from sibling items |
| **Learned ranker** (gradient-boosted trees, then a multi-task network) | about 1 M logged impressions with stable features | **about 5,000 daily learners** (1 M impressions in two to three weeks) | the earlier design set the same threshold; NVIDIA's own demo at 100,000 synthetic rows scored AUC 0.50 for its ranker | logistic weights above |
| **Two-tower retrieval** (learned learner and item towers, nearest-neighbour index) | a catalogue too big to score on the phone, and co-engagement to learn from | **pool above about 50,000 items and above about 10,000 daily learners** | the public two-tower examples train on 31 M transactions from 137,000 customers; at 5,000 items the phone already scores the whole candidate page in under 8 ms | content embeddings give the item side now; exact scan in Postgres needs no index below about 50,000 rows |
| **Deep knowledge tracing** (DKT, SAKT, AKT) | about 1 M graded answers and on the order of 100 learners per frequently tested item | **tens of thousands of active learners per language** | Gervet et al. 2020: logistic and IRT-family models win below about 1 M interactions; deep models gain +0.007 to +0.029 AUC above it. pyKT: most newer models improve "only marginally" on DKT. Khajah et al. 2016: extended BKT is indistinguishable from DKT | the hybrid of backlog 7; log predictions with every answer so the benchmark exists |
| **Per-learner FSRS parameter fitting** | about 1,000 reviews by one learner | **a learner's third or fourth month** | the FSRS benchmark: fitted parameters lower log loss from 0.362 to 0.340; guidance is to re-fit as reviews double | defaults; log predicted recall with each review |
| **Real-time feature store and streaming training** (the Monolith pattern proper) | server-side models that must see an event within minutes | **when a server-side learned ranker exists and learners number in the hundreds of thousands** | Monolith's own ablation: updating online at all is the gain (+0.2 to +0.4 AUC points over batch); 30-minute against 5-hour sync adds 0.14 | the phone already updates per learner after every swipe, which is the same idea at no infrastructure cost |
| **Collisionless embedding tables, parameter servers** | millions of ids | not on any Okiri horizon | Monolith's smallest experiment has 162,000 users | nothing |
| **Item-to-item co-engagement** ("learners who finished this also finished…") | ≥ 5 co-viewers per pair, as the privacy design requires | **about 2,000 daily learners** | pair counts grow with the square of the audience | embeddings give content similarity now |
| **Determinantal point processes for diversity** | a learned quality and similarity kernel | with the learned ranker | the YouTube paper trains its kernel on production logs | the hard rules pass every diversity golden today (§4) |
| **A contextual bandit over source quotas** | reward per source per context | **about 1,000 daily learners** | each source needs hundreds of impressions per context to tell a 5-point difference | fixed quotas; log source and propensity (already done) |


---

## 9. Sources

**Read for this study** (fetched 9 December 2026; where a page could not be fetched it is listed under "not read").

Recommender architecture
- Liu et al., "Monolith: Real Time Recommendation System With Collisionless Embedding Table", arXiv 2209.07663, https://arxiv.org/abs/2209.07663 and the repository https://github.com/bytedance/monolith. Used: the online-against-batch ablation (Table/figures on sync interval), the frequency filter for rare ids, the impression-to-action joiner.
- rectik, https://github.com/LongBaoCoder2/rectik (README and layout).
- NVIDIA Merlin, "Building and deploying a multi-stage recommender system", https://nvidia-merlin.github.io/Merlin/main/examples/Building-and-deploying-multi-stage-RecSys/01-Building-Recommender-Systems-with-Merlin.html, and "Recommender Systems, Not Just Recommender Models", https://developer.nvidia.com/blog/?p=61401. Used: the four stages (retrieval, filtering, scoring, ordering).
- two-tower_recommendation, https://github.com/JF-Andrade/two-tower_recommendation (README).
- The Hopsworks "TikTok-like recommender" course, https://github.com/decodingml/personalized-recommender-course; the article at https://www.theneuralmaze.com/p/how-to-build-production-ready-recommender; the PyCon DE 2024 talk abstract, https://pycon.de/archive/2024/talks/build-tiktok-s-personalized-real-time-recommendation-system-in-python-with-hopsworks/.
- open-recommender, https://github.com/bjsi/open-recommender (README).

Short-video signals
- TikTok, "How TikTok recommends videos #ForYou", https://newsroom.tiktok.com/en-us/how-tiktok-recommends-videos-for-you. Used: strong and weak signals, the cold-start description, "generally won't show two videos in a row made with the same sound or by the same creator".
- Reporting on the "TikTok Algo 101" document (Ben Smith, New York Times, 5 December 2021), read through secondary coverage because the original and The Verge's summary could not be fetched: https://www.techtimes.com/articles/269024/20211206/tiktok-algo-101-leaked-document-tiktok-secret-algorithm-tiktok.htm and https://www.inverse.com/input/culture/tiktok-internal-docs-reveal-just-how-simple-it-is-to-keep-you-addicted. Used: the goals (retention, time spent) and the published scoring formula, `Plike × Vlike + Pcomment × Vcomment + Eplaytime × Vplaytime + Pplay × Vplay`. Claims about diversity rules in that document are **not** used here, because the coverage read does not contain them.
- Zhan et al., "Deconfounding Duration Bias in Watch-time Prediction for Video Recommendation" (D2Q), arXiv 2206.06003, https://arxiv.org/abs/2206.06003. Zhang et al., "Leveraging Watch-time Feedback for Short-Video Recommendations: A Causal Labeling Framework", arXiv 2306.17426, https://arxiv.org/abs/2306.17426.
- Covington, Adams and Sargin, "Deep Neural Networks for YouTube Recommendations" (RecSys 2016), https://static.googleusercontent.com/media/research.google.com/en//pubs/archive/45530.pdf.

Knowledge tracing and memory
- Liu et al., "pyKT: A Python Library to Benchmark Deep Learning based Knowledge Tracing Models", arXiv 2206.11460, https://arxiv.org/abs/2206.11460.
- Gervet, Koedinger, Schneider and Mitchell, "When is Deep Learning the Best Approach to Knowledge Tracing?", JEDM 12(3), 2020, https://jedm.educationaldatamining.org/index.php/JEDM/article/download/451/123.
- Khajah, Lindsey and Mozer, "How deep is knowledge tracing?", arXiv 1604.02416. Wilson et al., "Back to the basics: Bayesian extensions of IRT outperform neural networks for proficiency estimation", arXiv 1604.02336.
- Badrinath, Wang and Pardos, "pyBKT", arXiv 2105.00385. van de Sande, "Properties of the Bayesian Knowledge Tracing Model", JEDM, https://jedm.educationaldatamining.org/index.php/JEDM/article/download/35/pdf_27.
- Pelánek, "Applications of the Elo rating system in adaptive educational systems", Computers & Education 2016, https://www.fi.muni.cz/~xpelanek/publications/CAE-elo.pdf.
- FSRS: https://github.com/open-spaced-repetition/awesome-fsrs/wiki/The-Algorithm and the benchmark https://github.com/open-spaced-repetition/srs-benchmark.
- Settles and Meeder, "A Trainable Spaced Repetition Model for Language Learning" (ACL 2016), https://aclanthology.org/P16-1174.pdf. Duolingo, "Learning how to help you learn: Introducing Birdbrain!", https://blog.duolingo.com/learning-how-to-help-you-learn-introducing-birdbrain/; IEEE Spectrum on Duolingo's AI, https://spectrum.ieee.org/duolingo.
- Wilson, Shenhav, Straccia and Cohen, "The Eighty Five Percent Rule for optimal learning", Nature Communications 2019, read at https://pmc.ncbi.nlm.nih.gov/articles/PMC6831579. Schmitt, Jiang and Grabe, "The Percentage of Words Known in a Text and Reading Comprehension" (2011), https://www.lextutor.ca/cover/papers/schmitt_etal_2011.pdf.

Embeddings, storage, platform rules
- Supabase: https://supabase.com/docs/guides/functions/ai-models (the built-in `gte-small` "exclusively caters to English texts"), https://supabase.com/docs/guides/functions/limits, https://supabase.com/docs/guides/ai/vector-columns, https://supabase.com/docs/guides/ai/vector-indexes; pgvector, https://github.com/pgvector/pgvector.
- Model cards: https://huggingface.co/thenlper/gte-small, https://huggingface.co/intfloat/multilingual-e5-small, https://huggingface.co/Xenova/multilingual-e5-small, https://huggingface.co/Alibaba-NLP/gte-multilingual-base, https://huggingface.co/sentence-transformers/paraphrase-multilingual-MiniLM-L12-v2.
- Quantisation: https://huggingface.co/blog/embedding-quantization; Matryoshka: https://huggingface.co/blog/matryoshka.
- Apple, App Store Review Guidelines 1.3 and 5.1.4, https://developer.apple.com/app-store/review/guidelines/. FTC, COPPA guidance, https://www.ftc.gov/business-guidance/resources/childrens-online-privacy-protection-rule-not-just-kids-sites; the 2025 amendments as summarised at https://www.lw.com/en/insights/2025/05/ftc-publishes-updates-to-coppa-rule.
- Chapelle and Li, "An Empirical Evaluation of Thompson Sampling" (NeurIPS 2011), abstract, https://papers.nips.cc/paper/2011/hash/e53a0a2978c28872a4505bdb51db06dc-Abstract.html.

**Not read, so not relied on:** the New York Times article itself and The Verge's summary (blocked); TikTok's support page on recommendations (empty without scripts); the Decoding ML lessons of the Hopsworks course (404); the pykt-toolkit repository itself (the paper was read instead); Corbett and Anderson 1995, Pavlik 2009, Klinkenberg 2011; Hu and Nation 2000, Laufer and Ravenhorst-Kalovski 2010 and van Zeeland and Schmitt 2013 (search snippets only, so the 95%/98% coverage figures are cited through Schmitt et al. 2011, which was read); Apple's `NLEmbedding` pages; the Federal Register text of the COPPA amendments; Wilhelm et al. 2018 on determinantal point processes (abstract through a secondary site). No reverse-engineered TikTok signing repository was used or opened.

**Internal:** `docs/launch-handoff.md`, `docs/feed-engine-build-plan.md`, `docs/feed-recommender-design.md`, `docs/feed-algorithm-research.md`, `docs/curriculum-map.md`, `docs/vocabulary-frequency-plan.md`, `docs/speaking-engine-design.md`, `docs/first-open.md`, `docs/roadmap-full.md`, `docs/okiri-kids-spec.md`; on `claude/p24-engine`: `docs/engine-accuracy-audit.md`, `docs/engine-audit-2026-12-09/*.md`, `docs/plan-24h-status.md`.

