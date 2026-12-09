# Content → concept and level tagging

Audit for the 24-hour push, session 6 ("lessons"), 9 December 2026. Scope: how videos, news
items and Discover items are linked to concepts (the course map's grammar and vocabulary ids)
and to CEFR levels. I read the code and ran read-only SELECTs on production
(`ubclvjqvddglcsvgxlaz`). The numbers below are from 9 December 2026.

## 1. Summary

- **No content item carries a concept id.** No table for videos, originals (news and Discover),
  level versions, official items or channels has a concept column. The feed plan says so:
  "Concept value for media is 0 in v1: clips carry no concept tags"
  (`docs/feed-engine-build-plan.md`, near line 426). Content reaches a concept only **indirectly**, when
  a learner saves a word from it. The device then tags that gap
  (`ConceptTagger` / `HeuristicTagger`).
  - Concept ids exist in `lesson_library.concept_id` (0 rows in production),
    `lesson_rejections.concept_id` (366 rows, all valid French taxonomy ids:
    `definite-articles`, `indefinite-articles`, `noun-gender`) and `gap_items.concept_label`
    (0 rows; gaps live on the device).
- **Levels are tagged in three ways, and none is calibrated:**
  - Videos get a heuristic transcript band (`difficulty.ts`, uncalibrated by design).
  - News and Discover get the level they were *requested* at (the level-version prompt). No
    measurement checks it.
  - Web pages in smart search get an on-device readability estimate.
- **Because `CONFIG.languages.fr.lexiconVersion` is null** (owned by session 4), no French
  video or level version has a lexical profile, even though the lexicon is loaded (65k lemmas,
  181k forms, `languages.lexicon_version = 1`).
  - Every video band uses the long-word proxy.
  - The device never gets lexical coverage, so feed fit uses the band alone.
- **Fixed here:** two measurable errors in the video band estimate (elided clitics counted as
  word length; silence counted as slow speech). The difficulty version is now 2. Tests added.

## 2. Every place content gets a level or a concept

| # | Content | Where the tag is decided | How | Stored as |
|---|---|---|---|---|
| L1 | YouTube clips and Shorts (target audio) | `enrich/index.ts` → `_shared/difficulty.ts` `estimateDifficulty` | Speech rate, mean sentence length and a rarity proxy. Weighted 0.45/0.2/0.35, cut at 0.2/0.4/0.6/0.8, A1…C1 (never C2) | `videos.estimated_band`, `band_rank`, `difficulty_score`, features |
| L2 | Starter set | Curated review (`starter_review_queue`) | A person or the review picks a band | `videos.starter_band` |
| L3 | News and Discover stories | `level_versions` → `rewrite_service.ts` + `prompts.ts` (LEVEL_GUIDE) | The LLM writes "at CEFR X". `rewrite_checks.ts` checks only copying and the longest sentence (soft) | `original_level_versions.level` = requested level. Served with `levelIsEstimate: false` (`feed_v2_select.ts` `newsItemV2`) |
| L4 | Official (marketing) items | `official_accounts.ts` | The marketing item's target level, served as "≈" | `official_items.level` (0 rows) |
| L5 | Channels | Channel review | Not set: `channels.levels` is empty on all 300 rows | — |
| L6 | Smart-search web pages | iOS `ReadingLevelEstimator.estimate` | Words per sentence plus long-word share, shown as "≈" | Device only |
| L7 | Source pages ("moments") | `_shared/source_page.ts` | Reuses L1's band per clip window | Wire only |
| C1 | A word or phrase saved from any content | iOS `ConceptTagger.tag` (content lexicon → AI matcher via `llm-proxy` → `HeuristicTagger`) | Lexicon hit 1.0. Otherwise the AI match (0.9) or heuristic triggers, part of speech, category and level. Floor 0.55, otherwise untagged | `GapItem.conceptId`, `tagConfidence` (device) |
| C2 | Feed learning cards (quick checks, Say it, micro lessons, scenes) | Authored foundation content, plus C1 for saved words | The concept comes from authored content, never from the media item | Device |
| C3 | Lesson library items | `_shared/lesson_*` (not audited here: being edited this session) | Generation is keyed by concept | `lesson_library.concept_id` |

Topic tagging (`topic_tagging.ts`, `news_tagging.ts`, `item_topics`) is interest tagging, not
concept tagging, so it is out of scope.

## 3. Measurements from production

### Videos (L1)

- French ready pool: **188** videos.
  - **151** have a band: A1 9, A2 23, B1 50, B2 55, C1 14.
  - **37 (20%)** have none:
    - 32 were never transcribed (`transcript_status = 'none'`, `requires_target_transcript = false`): 26 Shorts and 6 clips, from chart, channel and search sources.
    - 5 had fewer than 40 words.
  - 4,058 candidates have no band yet (expected).
- **Rarity proxy:** 151/151 use `long_words`. 0 use `lexicon_bands`. **0 of 4,296 videos**
  have `lemma_bands` or `lexicon_version`. `word_frequency` has 0 rows.
- **Plausibility, by reading titles and channels.** The order is mostly sensible:
  - Comedy Shorts and learner podcasts sit at A1/A2.
  - franceinfo and FRANCE 24 political news sit at B1–C1.
  - Clear misses:
    - A cooking video (`clxcHg9ruwQ`) is rated **A1** at 0.43 words/s. Its captions are
      on-screen recipe text over 546 s, and the lines cover only 23% of that span. Fixed (§5).
    - A fitness Short is rated B2 on a 30.7-word mean sentence length.
    - A news clip is rated B2 on a 43-word mean sentence length. Only about 2 sentence ends
      fall in its 38 s window.
    - **25 of 150** rated items take their sentence-length feature from fewer than 4 sentences.
      That makes the feature noisy (not changed: see §6).
  - The France Télévisions 13h news is rated A2 (2.2 words/s, 6.7 words per sentence). That is
    plausible for the clip window, but the label reads oddly.
- **Elision effect** (recomputed on all 79 stored French caption tracks):
  - The long-word share is 0.0989 as computed now and 0.0936 when an elided clitic does not
    count.
  - The mean score drops by ~0.013 (maximum share drop 0.023). It is a systematic upward bias
    in the band. Fixed (§5).
- **Unrated items pass every band window.** In SQL, `v.band_rank is null or v.band_rank between
  …` appears in `0014`, `0018` and `0026`. On the device, an unrated item gets fit
  `feedUnknownLevelFit` = 0.5. An item rated one band away (no lexicon) gets 0.8 × 0.5 = 0.4,
  so **an unrated video outranks a rated one a band off.** Some unrated videos are France Inter
  clips that are surely B2+.

### News and Discover (L3)

- Originals:
  - 117 news stories: 54 `quality_ok`, 63 rejected.
  - 12 Discover pieces (history 4, invention 2, recipe 2, science 2, culture 1, place 1).
  - Originals carry **no level** of their own.
- Level versions: **139 ready** (A1 60, A2 79) and 8 failed. **None at B1 or above** yet. They
  are queued on demand.
  - **0 of 139 have `lex`** (lexicon version is null).
  - All are judged, but the judge checks faithfulness only, not level.
- Level fit, measured with the config's own limits (`sentenceMaxWordsByLevel` A1 9, A2 13):
  - **28/60 A1 versions (47%)** have a sentence over 9 words. 3 exceed the 1.5× soft gate and
    are served anyway. `sentence_too_long` is a soft problem by design.
  - 17/79 A2 versions (22%) exceed 13 words.
  - Mean sentence length: A1 7.3 words, A2 9.5 words.
  - Share of words with 9 or more letters: A1 0.170, A2 0.167. A1 and A2 are **indistinguishable
    in vocabulary** by this proxy.
  - Most versions fall under the configured minimum length (A1 45/60, A2 67/79), because the
    sources are short.
- From a sample of 6 versions read by hand:
  - The A2 news versions read as simplified but use advanced vocabulary for the level
    ("composés synthétiques", "surdose", "préoccupante").
  - **One A1 Discover version leaves an untranslated English word ("lodestone") in the French
    text.** No check catches non-target-language words.
- The feed only serves a version whose level exactly equals the request
  (`news_candidates_v2` joins on `v.level = prm.level`). The label always matches the version it
  sits on. I found no mislabelling bug there.

### Concepts (C1–C3)

- No production rows to sample:
  - `gap_items`: 0 rows.
  - `lesson_library`: 0 rows.
  - `lesson_rejections`: 366 rows, 3 concept ids, all valid.
- Static check of `HeuristicTagger` against `ConceptTaxonomy.swift` (234 ids). All 48 curated
  trigger ids, the 14 part-of-speech target ids and the 2 hard-coded ids exist in the
  taxonomy.
- `docs/curriculum/validate.py` passes on the per-language maps. But nothing in the app or the
  backend tags any content to those non-French maps (the iOS app ships French only), and
  `ConceptTagger`'s AI prompt is French-specific.

## 4. What each tagger can get wrong

- **L1 (video band):**
  - Uncalibrated cut points and ranges. The configuration says so.
  - Captions that are not speech (on-screen text, lyrics) are rated as speech.
  - When the window has under 40 words, the band falls back to the whole video. The served
    clip is then rated on speech it does not play.
  - Sentence length comes from as few as 2 sentence ends.
  - The band never reaches C2.
  - Without the lexicon, rarity is word length. French function words are short and technical
    words are long, so the proxy is crude.
  - 20% of ready items are unrated, and those reach every level.
- **L3 (news and Discover):**
  - The level is the prompt's request. Nothing measures vocabulary, sentence length is a soft
    check, and the judge ignores level.
  - The label is shown without "≈" (`levelIsEstimate: false`), so the app asserts a level
    nothing verified.
- **L6 (web pages):**
  - Text with no sentence punctuation reads as one sentence, so it lands at B2 or above.
  - Near-empty text defaults to B1.
- **C1 (saved word → concept):**
  - The AI path accepts any existing id the model names, at 0.9, with no plausibility check
    on level or category.
  - `.new` concepts are created from model output (folded by `nearDuplicate`).
  - French-only.
  - Earlier review rounds (read-7-1 … read-11-4, documented in the file) closed many false
    positives. I found no new defect in the code paths I read. I could not measure real tags:
    they live on devices.

## 5. Fixed in this session

Files:

- `backend/supabase/functions/_shared/difficulty.ts`:
  - **Elision-aware long words.** New `wordLetters(token)` counts the longest
    apostrophe-separated piece (straight, ’ and ʼ apostrophes), so a clitic glued to an
    eight-letter word no longer makes it "long". `letterCount` is unchanged.
  - **Sparse-speech rate.** New `speakingSeconds(segments)` is the union of the lines'
    intervals; overlapping rolling captions count once. `speechRate` now divides by that
    covered time when the lines cover less than `sparseSpeechShare` of the span. Dense speech
    keeps the span rate exactly as before.
    - Effect on production data: only the cooking video above falls under 0.6 coverage
      (0.23). Its rate becomes 1.91 words/s instead of 0.44.
- `backend/supabase/functions/_shared/config.ts` (additive): `difficulty.sparseSpeechShare: 0.6`
  and `difficulty.version` 1 → 2.
  - Nothing re-rates rows on a version change. Existing rows keep their v1 band until the
    lexicon backfill or a re-enrich touches them, and the stored version tells the two apart.
- `backend/supabase/functions/tests/difficulty_test.ts`: 3 new tests on the placeholder
  language: elision, speaking-time union, and sparse versus dense rate (including through
  `estimateDifficulty`).

Tests: `deno test --no-check -A backend/supabase/functions/tests/` gives **820 passed, 0
failed**. `deno check` is clean on every file that references the difficulty module. No Swift
was changed.

## 6. Open items that need an owner

| # | Issue | Evidence | Suggested owner |
|---|---|---|---|
| 1 | Set `CONFIG.languages.fr.lexiconVersion = 1`. Then the backfill profiles ready videos, level versions get `lex`, and rarity switches to `lexicon_bands`. **Re-check the band cuts afterwards:** `rareShareRange` [0.05, 0.3] applies to the lexicon share, so the bands will move. | 0/4,296 videos and 0/139 versions profiled | Session 4 (known) |
| 2 | Unrated videos pass every band window (SQL), and on the device unrated fit 0.5 beats rated-one-band-off 0.4. Either rate them (transcribe the 32 untranscribed ready items, or give them a channel prior) or apply `feedNoLexFitDiscount` to unknown fit too. Changing the device constant moves the feed simulation gates, so it belongs to the feed owner. | 37/188 ready FR items unrated | Feed (FeedScorer / Comprehensibility) and backend pool |
| 3 | Level versions are labelled with the requested level and never measured. Options: make `sentence_too_long` hard at A1/A2, add a lexicon band check once #1 lands (share of lemma tokens above the level's band), and add a non-target-language word check. Serve "≈" until one exists. | 47% of A1 versions over the A1 sentence cap; a leaked English word; A1 ≈ A2 on long-word share | News and level versions (`rewrite_checks.ts`, `prompts.ts`) |
| 4 | Sentence-length feature from too few sentences (25/150 under 4). Require ≥ 3 sentence ends and/or a minimum share of tokens inside terminated sentences. I left this alone because it is a calibration choice, not a defect. | §3 | Clip pool / difficulty calibration |
| 5 | Calibrate L1 against a labelled set (the code already plans this in `docs/backend-clip-pool.md`, "Calibration"). Until then every video band is a heuristic and is correctly shown as "≈". | Configuration comment | Content / owner |
| 6 | Captions that are not speech (on-screen text, lyrics) are rated as speech. Consider skipping the band when segment text does not look like speech, or when the speech share is very low. | `clxcHg9ruwQ` | Clip pool |
| 7 | No media item is concept-tagged (by design in v1). If the "Say it lines tagged to concepts" v2 plan goes ahead, it needs its own tagger and validation against the taxonomy ids. | Feed plan §2 | Feed engine |
| 8 | `ConceptTagger`'s prompt and `HeuristicTagger` triggers are French-only. They need a per-language path before a second language ships concept cards. | Code | Multi-language |

## 7. What I could not verify

- I could not measure real on-device concept tags: there are no `gap_items` rows server-side.
- I did not audit lesson-library concept keying (`_shared/lesson_*`), because it is being
  edited in this session.
- I did not listen to any video audio. All plausibility judgements on bands come from titles,
  channels, caption text and stored features, and are a reviewer's reading, not a CEFR
  rating.
- The elision impact figure uses whole-track captions. Stored bands were computed on the
  served window, so the per-item effect on stored rows is approximate.
