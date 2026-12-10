# Engine accuracy audit (p24 session 5, phase A, 9 Dec 2026)

**The question:** is the learning engine accurate? That means:
- does it learn what the learner likes and dislikes;
- does it surface the right material at the right level;
- does it measure what the learner knows;
- does it bring things back for review when they are about to be forgotten?

**How it was answered:**
- An offline **simulation and evaluation harness** (new files only): simulated learners whose truth is known (CEFR level, per-concept ability, memory, taste, dislikes) drive the **real** engine, and every conclusion the engine draws is compared with that truth against a written golden expectation.
- Five independent code audits (ranking and taste, mastery and review, placement and level, backend, and the Codex branches about to land). Each finding has file:line evidence and a golden.

**Verdict.** The engine is well engineered and mostly internally consistent. Where it was checked against known truth, the review scheduler, spaced at its own due dates, is calibrated, and the language scoping is sound. It is **not yet accurate where it matters most**:
- it misreads the learner's **level** (placement noise, then a level that ratchets up and never comes down);
- it **certifies mastery on guesses** and same-sitting repetition;
- its **taste learning depends on event order and video length**, and it mutes whole domains after two taps;
- the **server feed throws away news and the learner's own vocabulary items** at the end of every page.

All of these are fixable in phase B. The fixes are ranked below.

Detailed reports, with evidence, traced numbers, coverage and goldens, are in `docs/engine-audit-2026-12-09/`:
- `A-ranking-taste.md`
- `B-mastery-review.md`
- `C-placement-level.md`
- `D-backend.md`
- `E-codex-engine.md`

## 1. The harness

| Piece | Where | What it measures |
|---|---|---|
| Shared support | `ios/OkiriTests/EngineEval/EvalSupport.swift` | `EvalLearner` (a learner of known CEFR level: per-concept truth by band, guess floor on recognition, learning, forgetting), the scorecard printer, statistics. A golden not yet met is wrapped in `withKnownIssue("ENG-…")`, so the main harness stays green; phase B removes the wrapper with each fix. |
| Placement | `EvalPlacementTests.swift` | A confusion matrix over 60 seeds per true level (beginner, A1, A2, B1, B2), on the real staircase and bank, through `applyPlacement`; plus a false beginner. |
| Spaced review | `EvalSchedulerTests.swift` | 400 items reviewed for a year exactly when `FSRS.review` schedules them. Recall is drawn from an **FSRS-4.5 reference memory** (published default weights, per-item variation), so observed recall at each review is compared with the requested 0.9. Also: same-sitting repeats, and monotonicity. |
| Mastery | `EvalMasteryTests.swift` | Fixed-ability learners (0 to 0.95) answer a realistic daily format mix through `recordAnswer`, measuring false certification and time to proof. Also: a forgotten concept demoting, and the precision and recall of the mastered set after 30 days of the real lesson loop. |
| Level drift | `EvalLevelDriftTests.swift` | Under-placed (B1 who declared beginner), over-placed (A1 placed B1) and steady (A2) learners on the real lesson loop, with a day-by-day level trace. Since phase B also the ability rule and the level belief on streams of cold answers (`L-rule-*`, `L-belief-*`). |
| Feed surfacing | `EvalFeedTasteTests.swift` | FE-1 viewers (known taste, dislikes, hidden interest, vocabulary) scroll the real `FeedModel` for 6 days on the v2 quota path. Measures: taste lift, dislike suppression, "not interested" leaks, repeats, incomprehensible share, hidden-interest discovery. |
| Backend | `backend/tools/engine-eval/backend_eval.ts` | 33 input → output goldens on the real Deno modules: feed page assembly, news, lexicon and lemmatisation, outlet check, lesson coverage. |
| Scorecard | `ios/tools/engine-eval/scorecard.py` | Harness log → the table in §2. |
| Audit ports and probes | `ios/tools/engine-eval/ports/*.py`, `backend/tools/engine-eval/probes/*.ts` | Line-for-line Python ports (FSRS, mastery, placement, θ, taste) and Deno probes behind the audit numbers. |

Run it:

```sh
bash ios/tools/linuxbuild/run.sh --filter 'Eval(Placement|Scheduler|Mastery|LevelDrift|FeedTaste)Tests' > eval.log 2>&1
python3 ios/tools/engine-eval/scorecard.py ios/tools/linuxbuild/runs/<run>/log.txt --details
deno run --allow-read backend/tools/engine-eval/backend_eval.ts
```

## 2. Scorecard (measured on main's engine, 9 Dec)

### iOS engine (EngineEval suites, 12 tests, harness green with 7 known issues)

**33 of 46 goldens met.**

| Area | ID | Result | Value | Golden | What |
|---|---|---|---|---|---|
| placement | P-beginner-exact | **FAIL** | 0.8833 | >= 0.95 | true beginner who takes the test reads A1 |
| placement | P-beginner-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-A1-exact | **FAIL** | 0.4667 | >= 0.7 | A1 learner placed at A1 |
| placement | P-A1-within1 | PASS | 0.9833 | >= 0.97 | A1 learner placed within one band |
| placement | P-A1-far | **FAIL** | 0.0167 | <= 0.01 | A1 learner placed two or more bands off |
| placement | P-A1-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-A2-exact | PASS | 0.7333 | >= 0.7 | A2 learner placed at A2 |
| placement | P-A2-within1 | PASS | 1.0000 | >= 0.97 | A2 learner placed within one band |
| placement | P-A2-far | PASS | 0.0000 | <= 0.01 | A2 learner placed two or more bands off |
| placement | P-A2-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-B1-exact | **FAIL** | 0.6333 | >= 0.7 | B1 learner placed at B1 |
| placement | P-B1-within1 | PASS | 1.0000 | >= 0.97 | B1 learner placed within one band |
| placement | P-B1-far | PASS | 0.0000 | <= 0.01 | B1 learner placed two or more bands off |
| placement | P-B1-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-B2-atLeastB1 | PASS | 0.9833 | >= 0.95 | B2 learner (above the authored map) reads B1 or higher |
| placement | P-B2-display-gap | PASS | 0.0000 | <= 0 | displayed (certified) level two+ bands from the ranking level after placement |
| placement | P-false-beginner | PASS | 0.0000 | <= 0.05 | false beginner (knows vocabulary, not grammar) read as a true beginner |
| review | R-recall-overall | PASS | 0.9363 | in [0.83, 0.97] | observed recall at the reviews the scheduler sets (target 0.9) |
| review | R-recall-early | PASS | 0.9237 | in [0.83, 0.97] | observed recall at reviews 2-3 |
| review | R-recall-late | PASS | 0.9366 | in [0.83, 0.97] | observed recall at reviews 5+ (runaway intervals show here) |
| review | R-ece | PASS | 0.0363 | <= 0.08 | calibration error of the engine's predicted recall |
| review | R-same-session | **FAIL** | 1.6857 | <= 1.25 | stability growth from a second correct answer 60 s after the first |
| review | R-monotone | **FAIL** | 0.0008 | <= 0 | share of reviews where a success shrinks stability or a miss is not sooner |
| level | L-over-down-by14 | **FAIL** | 0.1250 | >= 0.8 | true A1 placed B1 reads ≤ A2 by day 14 |
| level | L-under-A2-by7 | PASS | 1.0000 | >= 0.8 | true B1 who declared beginner reads ≥ A2 by day 7 |
| level | L-under-B1-by21 | **FAIL** | 0.0000 | >= 0.8 | true B1 who declared beginner reads B1 by day 21 |
| level | L-steady-changes | PASS | 1.0000 | <= 2 | most band changes in 30 days for a correctly placed A2 learner |
| level | L-steady-end | PASS | 1.0000 | >= 1 | ends within one band of A2 |
| mastery | M-false-cert-0.0 | PASS | 0.0000 | <= 0.02 | concept proven within 21 days at true ability 0.0 |
| mastery | M-false-cert-0.3 | PASS | 0.0000 | <= 0.02 | concept proven within 21 days at true ability 0.3 |
| mastery | M-false-cert-0.5 | **FAIL** | 0.0500 | <= 0.02 | concept proven within 21 days at true ability 0.5 |
| mastery | M-false-cert-0.65 | PASS | 0.1200 | <= 0.2 | concept proven within 21 days at true ability 0.65 |
| mastery | M-proven-0.8 | PASS | 0.6200 | report | concept proven within 21 days at true ability 0.8 |
| mastery | M-time-to-proof-0.95 | PASS | 0.9600 | >= 0.9 | concept proven within 7 days at true ability 0.95 |
| mastery | M-loop-precision | PASS | 1.0000 | >= 0.9 | share of engine-mastered (non-provisional) concepts truly held at day 30 (A2 learner, 2 lessons/day) |
| mastery | M-loop-recall | PASS | 0.9471 | >= 0.5 | share of practised concepts truly held (truth ≥ 0.85) that the engine credits |
| mastery | M-forgotten-demotes | PASS | 1.0000 | >= 0.9 | a mastered concept answered at truth 0.3 leaves .mastered within 10 days |
| feed | F-taste-lift | **FAIL** | 1.5986 | >= 2 | mean lift of true top-3 nodes, days 3+, over catalogue share |
| feed | F-taste-rising | **FAIL** | 0.6667 | >= 1 | share of viewers whose top-3 share rose from day 0 to days 3+ |
| feed | F-dislike-ratio | PASS | 0.2264 | <= 0.34 | disliked-domain share days 2+ over its catalogue share |
| feed | F-dislike-abs | **FAIL** | 0.0341 | <= 0.03 | worst disliked-domain share of content days 2+ |
| feed | F-not-interested-node | PASS | 0.0071 | <= 0.05 | worst share of later content from a node the viewer marked not interested |
| feed | F-not-interested-creator | PASS | 0.0000 | <= 0 | same-creator cards later in the session after not interested |
| feed | F-repeats | PASS | 0.0000 | <= 0 | content items shown twice in the week (not liked or saved) |
| feed | F-incomprehensible | PASS | 0.0000 | <= 0.05 | worst share of content truly incomprehensible to the viewer |
| feed | F-hidden-interest | **FAIL** | 0.1667 | >= 0.5 | share of viewers whose hidden interest is shown above its catalogue share, days 3+ |

### Backend (`backend_eval.ts`)

**5 of 33 goldens met.**

| Area | ID | Result | Value | Golden | What |
|---|---|---|---|---|---|
| backend-feed | D1.A1.news | **FAIL** | 0.0000 | 4.0000 | A1 limit 30: news items after official+discover+reverse merges equal the planned news quota |
| backend-feed | D1.A1.official | **FAIL** | 0.0000 | 1.0000 | A1: the official item supplied (5 rows) survives the later merges |
| backend-feed | D1.A1.discover | **FAIL** | 0.0000 | 1.0000 | A1: the discover item supplied (3 rows) survives the reverse merge |
| backend-feed | D1.A1.vocab | **FAIL** | 0.0000 | >=1.0000 | A1: the vocab source item (learner lemmas) is not cut from the tail |
| backend-feed | D1.A1.search | **FAIL** | 0.0000 | >=1.0000 | A1: the search source item is not cut from the tail |
| backend-feed | D1.A1.length | PASS | 30.0000 | 30.0000 | A1: final page keeps the requested 30 items |
| backend-feed | D1.B1.news | **FAIL** | 2.0000 | 4.0000 | B1 limit 30: news items after official+discover+reverse merges equal the planned news quota |
| backend-feed | D1.B1.official | **FAIL** | 0.0000 | 1.0000 | B1: the official item supplied (5 rows) survives the later merges |
| backend-feed | D1.B1.discover | **FAIL** | 0.0000 | 1.0000 | B1: the discover item supplied (3 rows) survives the reverse merge |
| backend-feed | D1.B1.vocab | PASS | 1.0000 | >=1.0000 | B1: the vocab source item (learner lemmas) is not cut from the tail |
| backend-feed | D1.B1.search | PASS | 1.0000 | >=1.0000 | B1: the search source item is not cut from the tail |
| backend-feed | D1.B1.length | PASS | 30.0000 | 30.0000 | B1: final page keeps the requested 30 items |
| backend-news | D4.bucket_overlap | **FAIL** | 5.0000 | 6.0000 | story S1 ranked in both country and intl buckets (slots 3+3, 6 distinct stories): distinct news items served |
| backend-feed | D6.disliked_child | **FAIL** | 1.0000 | 0.0000 | topics [1201 a=0.9, child 12011 a=-1]: entries of the disliked child in the interest source params |
| backend-feed | D6.session_dislike_vs_profile | **FAIL** | 1.0000 | 0.0000 | session affinity 1201 a=-0.9 with profile weight 0.6: topics sampled (session dislike must win) |
| backend-news | D3.le_monde_common | **FAIL** | 1.0000 | 0.0000 | namesOutlet: 'tout le monde' is not a mention of Le Monde |
| backend-news | D3.lequipe_common | **FAIL** | 1.0000 | 0.0000 | namesOutlet: the common noun 'l'équipe' is not a mention of L'Équipe |
| backend-news | D3.le_point_common | **FAIL** | 1.0000 | 0.0000 | namesOutlet: 'le point' is not a mention of Le Point |
| backend-news | D3.20_minutes_common | **FAIL** | 1.0000 | 0.0000 | namesOutlet: '20 minutes' is not a mention of 20 Minutes |
| backend-news | D3.liberation_common | **FAIL** | 1.0000 | 0.0000 | namesOutlet: 'libération' is not a mention of Libération |
| backend-news | D3.le_monde_mention | PASS | 1.0000 | 1.0000 | namesOutlet: a real 'Selon Le Monde' mention is detected |
| backend-news | D3.lequipe_typographic | **FAIL** | 0.0000 | 1.0000 | namesOutlet: a real mention with the typographic apostrophe (L’Équipe) is detected |
| backend-lexicon | D2.profile_oe_resolved | **FAIL** | 0.0000 | 1.0000 | 'Mon cœur bat pour ma sœur. Un œuf.' with rows stored as coeur/soeur/oeuf: share of cœur, sœur, œuf resolved to their rows |
| backend-lexicon | D2.profile_oov | **FAIL** | 3.0000 | 0.0000 | same text: stats.oov (every word is in the lexicon) |
| backend-lexicon | D2.answer_forms_oe | **FAIL** | 0.0000 | 1.0000 | answerForms(['cœur','Cœur','sœur','œuf']): share returning the stored lemma id |
| backend-lexicon | D8.on_le_fait | **FAIL** | 0.0000 | 1.0000 | 'On le fait.': fait resolves to the verb reading (faire), not the noun |
| backend-lexicon | D8.je_le_porte | **FAIL** | 0.0000 | 1.0000 | 'Je le porte.': porte resolves to the verb reading (porter), not the noun |
| backend-lexicon | D8.le_as_pron | **FAIL** | 0.0000 | 1.0000 | 'On le fait.': le is read as PRON (object clitic), not DET |
| backend-lexicon | D12.profile_daccord | **FAIL** | 0.0000 | 1.0000 | 'D'accord.' with d'accord in the lexicon: resolves to the single d'accord lemma |
| backend-lexicon | D12.answer_daccord | **FAIL** | 0.0000 | 1.0000 | answerForms(['d'accord']) returns the d'accord lemma id, not accord |
| backend-lexicon | D15.nonascii_hyphen | **FAIL** | 0.0000 | 1.0000 | 'est‑à‑dire' (U+2011 hyphens) tokenises to est, à, dire |
| backend-lexicon | D15.title_abbrev_name | **FAIL** | 0.0000 | 1.0000 | 'Bonjour M. Homme est là': Homme after the title abbreviation M. is a name |
| backend-lessons | D10.lesson_coverage_oov | **FAIL** | 1.0000 | 0.8182 | lesson bandProfiler + expectedCoverage, 9 band-1 tokens and 2 OOV, learner knows band 1 only: coverage |

### What the measurements add to the code audits

- **The scheduler is calibrated on its own schedule.** Over a year of reviews taken exactly when due, against an FSRS-4.5 reference memory, recall at each review is 0.92 to 0.94 for a 0.90 target, with calibration error 0.036. The suspected runaway of long intervals (B12) does **not** show over that horizon; the engine is slightly conservative. The defect is the **same-sitting** path (×1.69 from an answer 60 s later), plus rare monotonicity breaks (0.08 % of reviews).
- **Mastery on the evidence path is better than the port suggested, but not clean.** With guess-floored recognition and a daily format mix:
  - true ability 0.5 is proven in 5 % of runs (golden ≤ 2 %), mostly on day 1;
  - 0.65 is proven in 12 %;
  - 0.95 is proven within a week in 96 %;
  - a forgotten concept demotes within 10 days every time;
  - in the lesson loop, 100 % of mastered concepts are truly held.

  The B2 risk is concentrated in the first two days, when a lesson's quick repeats can pay for the earn line. That is where the fix goes.
- **Level:**
  - **Over-placement sticks.** An A1 learner placed B1 is still B1 after 14 days in 7 of 8 runs.
  - **Under-placement is capped at A2 while Foundation is locked.** A B1 learner who declared beginner reaches A2 by day 3 and stays at A2 through day 21 in all 8 runs.
  - **A correctly placed A2 learner** whom placement read as B1 (3 of 8 runs) drifts back to A2 around day 20. So demotion is possible, just slow.
- **Feed surfacing:**
  - **Safe:** no repeats, no incomprehensible content, "not interested" leaks 0.7 %, disliked domains at 23 % of their catalogue share.
  - **Under-personalised:** true top-3 share is ×1.6 the catalogue share by days 3+ (golden ×2), it rose for only 4 of 6 viewers, and the hidden interest surfaced for 1 of 6. This matches the FE gates G4 and G5 that are marked expected-to-fail. Taste learning (A1, A2, A5) is the lever.


## 3. Findings, ranked

Ranked by harm to a real learner × how many learners it reaches. "Measured" means the harness reproduces it on the real engine; "traced" means it was confirmed in the code, with numbers from a port.

### Tier 1: fix first (wrong level, false mastery, missing content)

| # | Finding | Evidence | Area |
|---|---|---|---|
| 1 | **The working level ratchets up and comes down only slowly.** θ has a fixed point at "difficulty served + 1.0" for anyone above ~69 % correct, which is everyone, because the flow controller targets 85 %. Captures inherit the learner's level, so it runs away: A2 → C2 in 12 days in the port. Demotion needs < 34 % correct, close to guessing. | C4, C5 (traced); **measured**: an A1 learner placed B1 is still ≥ B1 at day 14 in 7 of 8 runs (`L-over-down-by14`) | `AppStore.recordReview` θ update, capture level |
| 2 | **An unplaced learner reads as A2**: default θ 0.2. A declared beginner gets a *stronger* vocabulary prior than a guest. | C6, C7 (traced) | `Tuning.defaultAbilityTheta`, vocabulary prior |
| 3 | **Placement is noisy, and skips failed low bands.** A guessing beginner is placed A2 about 9–12 % of the time. A1 is placed exactly only about half the time. B2 is "cleared" by two items that test B1 concepts. | C1–C3 (traced); **measured**: `P-beginner-exact` 0.88, `P-A1-exact` 0.47, `P-B1-exact` 0.63 | `AssessmentService` staircase, the hand bank |
| 4 | **Mastery counts guesses.** The Beta estimate takes a correct multiple-choice or true/false answer at face value, and the 0.85 earn line can be met inside the concept's first lesson. In the port a learner who truly knows 60 % is certified 32 % of the time. Certification counts toward the level permanently. Mastery then holds down to ~61 % observed accuracy. | B2, B3 (traced); **measured**: ability 0.5 is proven in 5 % of runs, mostly on day 1 (golden ≤ 2 %); demotion of a forgotten concept is fine | `AppStore.recordConceptAnswer`, `MasteryRule`, `Concept.settleMasteryHold` |
| 5 | **Repeats in one sitting compound the review interval.** Every answer is a full FSRS review, and the growth term stays large at R ≈ 1. A new word answered 3× in a lesson plus 2× in the feed is pushed ~19 days out; six quick typed answers push it 97 days. | B1 (traced); **measured** `R-same-session` ×1.69 (golden ≤ 1.25) | `FSRS.successStability`, `AppStore.recordReview` |
| 6 | **The server feed truncates news, official, discover, search and vocab items.** The official, discover and reverse merges make room by cutting the page tail, and news is assembled last. An A1 page of 30 ends with 0 news and 0 vocab, and vocab is the only source of the learner's own learning words. | D1 (**measured**, backend eval) | `official_accounts.ts`, `first_open.ts`, `reverse.ts` |
| 7 | **Taste learning depends on event order.** The centring mean is frozen at write time and includes like/save/share/"not interested" deltas. The same events in two orders give −0.59 or +0.045. One fast skip outweighs a like plus a full watch. | A1 (traced, port) | `FeedTaste.swift:567-572, :425` |
| 8 | **Taste depends on video length.** Auto-loops count as a rewatch, worth about a like each, and the watched fraction is taken over the whole Short. With the same 35 s of attention, a 15 s Short scores 0.62 and a 60 s Short 0.07. | A2 (traced) | `FeedModel.swift:1306-1312`, `FeedItem.swift:587` |
| 9 | **Two "not interested" taps mute a whole domain forever, and one tap on a news card blocks the outlet forever.** | A3, A4 (traced; an existing test asserts the domain mute) | `FeedTaste.swift:517-523` |

### Tier 2: real but narrower

| # | Finding | Ref |
|---|---|---|
| 10 | Words with œ/æ never match the lexicon (the build tool folds them to "oe", the server keeps "œ"). cœur, sœur, œuf and œil are read as unknown, and packs get the misspelt target. | D2 (measured) |
| 11 | Object pronouns break lemmatisation: "on le fait" → *fait* as a noun, "je le porte" → *porte* (the door). | D8 (measured) |
| 12 | Server-side dislikes are not honoured: a disliked child is pulled in at its parent's weight, and a declared interest overrides a session dislike. Official items ignore blocks. | D6, D7 (measured) |
| 13 | The outlet-name guard rejects stories containing "tout le monde", "l'équipe", "le point" and similar, and misses the typographic apostrophe. | D3 (measured) |
| 14 | News slots are lost (bucket overlap; failed serve checks never refilled). | D4, D5 |
| 15 | Lesson comprehensibility ignores unknown words: 80 % coverage scores 100 %. | D10 (measured) |
| 16 | Overdue reviews are starved by never-answered items of mastered concepts. Never-answered gaps carry a fake decaying recall and inflate "reviews due". | B6, B7 |
| 17 | Accent-only grammar errors ("parle" for "parlé") book recall and productive proof. A right answer just after a miss counts in full. | B4, B5 |
| 18 | Exploration slots don't explore while taste is cold; production explores differently from the gated component. | A5 |
| 19 | Partial watches (30–40 %) read negative; "Too hard" never reaches the flow controller; news dwell counts background time. | A6–A8 |
| 20 | On-device coverage drops out-of-lexicon tokens (inflated coverage). Negative tolerance is ignored for target-only zones. Elisions inflate the reading-level estimate. | C8, C9, C14 |
| 21 | **Lands with the Codex merge:** search no longer feeds the pool request (s02 and the hub both); recognition-only concepts ignore correct typed answers (hub d320553); **two activation guards** (`acceptsResults` vs `readsActiveLearningTarget`) that can silently drop every feed signal if the integrator keys the view on one. | E1, E3, E5 |

### Tier 3: low, latent or cosmetic

A9–A15 (stale "what it learned" bars, unfollow/unlike residue, line replays never recorded, cross-language seeding not wired), B8–B14, B16, C13, C15, D9, D11–D18, E2, E4, E6–E9. See the detailed reports.

### On the Codex lines about to land

- **s02's 5 failing harness tests are faulty tests, not an engine regression.** s02's new `readsActiveLearningTarget` guard correctly refuses to write "xx" signals into French's taste. The tests run "xx" on a French-active store; four sibling tests were already fixed the same way (`switchTargetLanguage`). Fix: the same switch in the 5 tests and the simulator setup (E, §1).
- **beginner-feed:** its tooling cannot land without its product hook, because four test files call `FeedModel.beginnerDifficultyPolicy`. Land the simulator pieces and the docs only (E9).
- **continuous-placement (95bcbe0):**
  - the estimate is never applied (C10);
  - its conservative floor under-places, with a true A2 read as A1 in 69–96 % of runs (C11);
  - its probes cannot start at the prior (C12);
  - from Foundation's A1-only items it can barely see above A1 (E7).

  It is not an accuracy improvement as it stands.

## 4. What the existing gates miss

The FE-1 simulator and the headless driver are strong. Some structural limits hide the failures above:
- **Guessing.** One 0.20 guess rate for every format, typed answers included.
- **Knowledge grain and ramp.**
  - Knowledge is modelled per concept and never per item, so scheduling errors cannot change an answer.
  - Truth climbs to ~1 within about 12 answers, so false positives never show.
  - Mastery is compared against the engine's 0.75 line, not the rule's 0.85 (B15).
- **Viewer behaviour.** The viewer never loops a video, backgrounds the app, taps "Too hard", or toggles a like or follow (A, "What the simulation does not check").
- **Unasserted gates.** G4 (feed-level taste recall) and G5 (hidden interest) are marked expected-to-fail, so nothing asserts them.
- **No accuracy tests.** No test checks:
  - the placed level (only the seeding);
  - order invariance of taste;
  - how broadly and how long a dislike suppresses;
  - fairness across video lengths;
  - same-sitting repeats;
  - θ against the learner's truth.

The EngineEval suites add these. Phase B should fold the remaining goldens from the detailed reports into them as each fix lands.

## 6. Phase B: what was fixed (kept current; last update 10 Dec, batch 3)

Status of every finding in §3. "Met" names the golden that is now asserted (no `withKnownIssue`). The measured scorecard after each batch is in §7.

### Fixed

| # | Finding | What changed | Where | Golden |
|---|---|---|---|---|
| 1 | Level ratchets up, never down (C4, C5) | Two parts. **The ability rule** (batch 2): what is expected of a learner depends on where θ sits against the item's band (65 % at the band centre); gain and loss are symmetric around it; a correct answer never carries θ past the centre of the item's own band; an answer counts by how independent it was of teaching. **The level belief** (batch 3): the level READ is a belief over levels, the placement test's own answer model kept running, fed only by cold answers the lessons already ask (a check-in, a blind-spot probe). One fact per skill (its latest cold answer; a miss stands for a week, because the skill is taught next); the read level moves up to band b when P(level ≥ b) reaches 80 % and down when P(level ≤ b) does, on the word of at least two skills. Graded answers that are not cold move θ inside the band read and never across its edge, so a lesson's successes on what it has just taught cannot carry the level back up (the last ratchet: traced on a learner whose θ fell on cold misses and was restored in three days by one re-taught B1 skill). | `Services/AbilityEstimate.swift`, `Services/LevelBelief.swift` (new), `AppStore.recordReview` | `L-rule-*`, `L-belief-*` and **`L-over-down-by14`** met (the real lesson loop: 13 of 16 over-placed learners read ≤ A2 by day 14; it was 1 of 8). `L-under-*` stay deferred, below. |
| 2 | Unplaced learner reads A2 (C6) | `Tuning.defaultAbilityTheta` −0.8: an unplaced learner reads A1. (C7 is deferred, below.) | `Tuning.swift` | unit tests |
| 3 | Placement noisy, skips failed bands, B2 certified by B1 items (C1–C3) | The level and each category's band come from a belief over levels built from every answer with the item's own guess rate; at least two correct answers at or above a band; the stop is a confidence margin (0.9), not staircase stability; the next item aims at the most open band; a missed concept counts once and is never asked again; the three "band 4" hand items (B1 concepts) are band 3, so a text placement tops out at B1 until B2 probes exist. | `Services/AssessmentService.swift` | `P-*` met |
| 4 | Mastery counts guesses; earned inside the first sitting; held at 61 % (B2, B3, B9) | Guess-corrected evidence (a correct pick counts `L/(L+(1−L)g)`, a miss `1/(1−g)`, unbiased at the earn line); the earn line needs 8 answered observations (the engine's belief still 4); "another day" is another sitting, at least 12 h after the last proof; held mastery also slips after 10 graded answers below the engine's own belief line. One or two misses still never take it away. | `Models/Concept.swift`, `Services/MasteryRule.swift`, `AppStore` (guess rate by format) | `M-*` met |
| 5 | Same-sitting repeats compound the interval (B1) | Growth and the difficulty step scale with how much the item had faded (0 right after the last answer, 1 at the due date); a success is always scheduled later than a miss. On-schedule reviews are unchanged. | `Models/FSRS.swift` | `R-*` met |
| 6 | Server feed truncates news/official/discover/search/vocab (D1) | Batch 1. | backend | backend eval 33/33 |
| 7 | Taste depends on event order (A1) | Topic deltas are written raw; the learner's usual delta per kind (watched and read impressions only) is taken off when a node is read. A fast skip is written at its own weight, not centred. | `Models/FeedTaste.swift` | unit tests; `F-taste-lift` met |
| 8 | Taste depends on video length; idle loops count as likes (A2) | Attention is seconds watched over min(window, 30 s); passive loops no longer produce rewatch signals. | `Models/FeedItem.swift`, `FeedTaste.onExit`, `FeedModel.tasteCardLeft` | unit tests |
| 9 | Two taps mute a domain for ever; one tap blocks a news outlet (A3, A4) | A domain is muted only while three different sub-topics of it were turned down inside 30 days, and the mute lapses with them; a news tap no longer blocks the outlet. | `Models/FeedTaste.swift` | unit tests |
| 10–15 | Backend tier 2 (D2–D8, D10) | Batch 1. | backend | backend eval |
| 16 | Review order; unseen items read as "reviews due" (B6, B13) | Review order: by due date as before, but practised items already due are taken lowest recall first among themselves. Scoped review puts practised items first. "Reviews due" and the reminder count only answered items; the reminder no longer drops items overdue by more than a day (B8). | `Services/ConceptSelector.swift`, `AppStore.dueNowCount`, `dueGaps` | unit tests |
| 17 | Accent-only grammar answers book proof (B4); right-after-a-miss counts in full (B5) | An accent-only match on a grammar item books as assisted (lesson and feed). B5 was already fixed on the hub (assisted answers). | `Services/LessonSession.swift`, `FeedModel.recordTyped` | unit tests |
| 18 | Exploration slots do not explore (A5) | A domain is an exploration target only while it is little seen and neither liked nor turned down; the slot goes to the least-seen such domain. | `Services/FeedComposer.swift`, `TasteSnapshot.swift`, `TasteContract.swift` | `F-hidden-interest` (see §7) |
| 19 | Partial watches read negative; quick leaves invisible to the bandit (A6) | Raw neutral at 30 %; a watch under 15 % is one bandit failure. | `Models/FeedTaste.swift` | unit tests |
| 20 | Negative tolerance ignored on the target tier (C9); elisions inflate the reading level (C14) | Fixed. | `Services/FeedScorer.swift`, `ReadingLevelEstimator.swift` | unit tests |
| 21 | Search topics never reach the pool request (E1); typed answers ignored for recognition-only concepts (E3); two activation epochs (E5) | E1 and E3 fixed. E5 was already unified by the integrator (checked by reading: every listed event replaces the on-screen feed model). | `PoolFeedService.swift`, `Concept.swift`, `MasteryRule.swift` | unit tests |
| 19b | "Too hard" reaches neither the struggle detector nor the flow controller (A7); news reading time counts background time (A8) | A "Too hard" (or "easier") answer on a content card is a hard moment when the card leaves, exactly as three word taps are: the flow controller eases the next cards off and the struggle detector counts it. "Fine" takes the answer back. A8 was already fixed by the feed line (the view reports the card's active time; the clock stops in the background and under a sheet). | `FeedModel.difficultyAnswered`, `contentLeft`, `tasteCardLeft` | `FeedFlowTests.tooHardEasesTheUpcomingCardsOff` |
| — | The context tilt read a difference where there was none (found through gate G2) | The moment's tilt compared the bucket's rate with an overall rate smoothed toward one half. For a learner with one context the two are the same cards, yet someone who answers most learning cards got 5–10 % more of them everywhere. The learning share's bucket is now compared with the learner's own overall rate: one context does not change it. (The same smoothing gives each kind the learner mostly finishes a small bonus; that half is left as it was, see the code comment.) This was the one learning card too many of gate G2 (it also failed on the tree before phase B at another seed). | `Services/FeedContext.swift` | `FeedContextTests.oneContextDoesNotTiltTheLearningShare`; G2 asserted |
| — | Impressions of official, discover and reverse items were refused by the `events` function (study, backend map) | The three sources are in the events catalogue (fixture on both sides, runtime copy). | `events_v2.json`, `_shared/events_v2_catalog.ts` | `events_v2_validation_test.ts`, `TelemetryTests.everySourceAnImpressionCanReportIsInTheContract` |
| — | "Show again later" was stored and never read (native UI line) | The request carries the post (as the feed cache keeps a card), because the shared pool does not send a seen post again. Once a request is six hours old the post leads a tail of the feed, never the first card of a session; a post the learner has since turned down does not come back. The view already answers the request when the post is seen. | `Models/FeedSelection.swift`, `FeedModel.compose` | `FeedShowAgainTests` |
| — | A locked feed card could change for a learner with no placement (found through C6 in batch 2, diagnosed in batch 3) | Such a learner is asked their level band early. The ask is slotted into the locked cards, which pushed the last locked card into the tail that the swipe recomposes (in the trace a speak prompt moved one card later; a prepared video could have been swapped the same way). The locked cards now grow by the asks slotted among them. | `FeedModel.recomposeTail` | `FeedRecomposeTests.lockedCardsNeverChangeAndTheTailFollowsTheSwipe` runs placed and unplaced |
| — | Gap badge earned in one sitting (B11); vocabulary gate counts the whole straddling band (B16) | The streak's closing answer must be spaced; the straddling band is prorated. | `AppStore.recordReview`, `Services/LevelProgress.swift` | unit tests |

### Deferred, with the reason

| Finding | Why it is not fixed here | What it needs |
|---|---|---|
| **`L-under-A2-by7`, `L-under-B1-by21` (lesson loop)** | Inside Foundation nothing above A1 is ever asked of a learner placed at A1 (engine-10-1), and A1 items answered well are no evidence of a higher level. The belief has nothing to read: 0 of 8 under-placed learners move in 21 days. The over-placed learner is different: placement seeds one or two skills at the level it read, their verification check-ins are cold answers at A2 and B1, and the belief reads them (`L-over-down-by14` met). On cold answers at the level read and one band above, the belief reads the right level for at least 88 % of learners within 30 answers from one band off and within 40 from two bands off (`L-belief-*`, §7). | A **level check**: a few un-taught items a day at the level read and one band above, inside Foundation too. Only the supply of items is missing; the belief and the store's hook are in place. It reverses the earlier decision not to probe above A1 inside Foundation (engine-10-1), so it is the owner's decision (study D1). |
| **An A1 learner's first days fall under the 85 % rule** (gate G17, three-day suite; found in batch 3) | Phase B reads the simulated A1 learner with about 250 words as A1; before, placement and the ratchet read it as A2. At A1 the comfort window is the dual-subtitle one (plateau from 80 % coverage). The coverage estimate is right (0.90 estimated, 0.90 true on its "comfortable" clips), but at 90 % coverage a long clip draws three or more word taps a third of the time, and three taps count as a hard moment whatever the clip's length. Session success over six seeds: 0.79–0.83 before phase B, 0.69–0.83 now (mean 0.77, floor 0.75); over 60 days it is 80.6 % and the gate holds. No screen draws a native-language line by default (owner rule; the English caption line is opt-in), so the dual window rests on an aid the learner does not have. Tried: the on-tap window at A1. The same learner scores 0.83 and the true beginner 0.70 (from about 0.63), but ease-off windows then run short of comfortable cards (G14 at 7–10 % against 5 %). | A decision by the feed line and the owner: which window an A1 learner gets when no native line is shown, enough material above 88 % coverage for beginners to fill it, and whether three taps on a long clip are a hard moment (a rate per length would not be). |
| **A feed-only learner's level cannot correct itself** (60-day run, batch 3) | The belief reads cold answers, and a learner who only scrolls gives none: three of nine simulated learners were placed one band low and read the same level on day 60. (Before phase B three learners' levels drifted DOWN over the same 60 days, each away from its true level.) | The level check again (D1), as cold items in the feed's learning slots. |
| The context tilt's kind bias with one context | The same smoothing that tilted the learning share gives each kind a learner mostly finishes a small bonus. Removing it moved the mix of kinds in the simulation with no measured gain; it is a preference for a kind and belongs in the taste model. | Taste carries kind preference first; then the tilt compares the bucket with the learner's own rate. |
| **B7** review slots starved by never-asked items | Halving the reservation was tried and stranded never-asked items again in the 60-day run (the engine-4-1 invariant); so did ordering every overdue review ahead of them. Two review slots a lesson cannot serve both queues. | More review capacity per lesson, or an owner choice between the two invariants. |
| **C7** a declared beginner gets a stronger vocabulary prior than a guest | Giving A1 learners in Foundation the day-one prior was tried and reverted. It under-reads them (estimated coverage 0.69 against a simulated truth of 0.81): no card read as comfortable for two days and the flow gates G14 and G17 failed (one learner's session success fell to 68 %). The A1 prior over-reads the same learner (143 cards predicted comfortable against 85 truly so). | A calibrated beginner prior between the two, fitted against the simulation's truth. |
| **`F-dislike-abs`** (one simulated beginner) | The old suppression came from the centring artefact (A1), which pushed down every domain the learner had not liked, hidden interests included. With it gone, a beginner's skips are mostly read as "too hard" by design, so a disliked domain falls to about a third of its catalogue share, not a tenth. | A signal that separates "too hard" from "not for me" for beginners. |
| **`F-taste-rising`** | Two simulated viewers' top nodes are never or barely in the pool they are served in a week; not a ranking effect. | Pool supply by node (server side). |
| C8 on-device coverage drops out-of-lexicon tokens | The wire `lex` carries no out-of-lexicon count; needs a wire field. | Backend + wire change. |
| B10, B14, C13, tier 3 | Low or latent. | Backlog. |
| Signals dropped after an involuntary sign-out (found while checking E5) | The feed model compares a nil account with the store's kept account id. Possibly intended caution. | Sessions 1/2 to decide. |

## 7. Measured after batch 3 (10 Dec, Linux harness)

### The evaluation suites on the real engine

**52 of 58 goldens met** (33 of 46 on `main` at the audit, §2; 45 of 50 at the batch 2 checkpoint as the study measured it; eight `L-belief-*` goldens are new). Placement, review and mastery: every golden met. Level and feed:

| Area | ID | Result | Value | Golden | What |
|---|---|---|---|---|---|
| level | L-over-down-by14 | PASS | 0.8125 | >= 0.8 | true A1 placed B1 reads ≤ A2 by day 14 |
| level | L-rule-over-down-60 | PASS | 1.0000 | >= 0.8 | true A1 read as B1 reads ≤ A2 within 60 cold answers at the level read |
| level | L-rule-under-up-160 | PASS | 0.9750 | >= 0.8 | true B1 read as A1 reads B1 within 160 cold answers, one in four a band above |
| level | L-rule-steady-600 | PASS | 1.0000 | >= 0.9 | true A2 still reads A2 after 600 cold answers, one in four a band above |
| level | L-rule-no-inflation | PASS | 1.0000 | >= 1 | true A2 on A2 items only never reads above A2 in 600 answers |
| level | L-belief-over-down-8 | PASS | 0.9150 | >= 0.8 | true A1 read as B1 reads ≤ A2 within 8 cold answers on different skills |
| level | L-belief-over-A1-40 | PASS | 0.9850 | >= 0.8 | true A1 read as B1 reads A1 within 40 |
| level | L-belief-under-up-8 | PASS | 0.9450 | >= 0.8 | true B1 read as A1 reads ≥ A2 within 8 cold answers on different skills |
| level | L-belief-under-B1-40 | PASS | 0.8850 | >= 0.8 | true B1 read as A1 reads B1 within 40 |
| level | L-belief-over1-30 | PASS | 0.9550 | >= 0.8 | true A2 read as B1 reads A2 within 30 |
| level | L-belief-under1-30 | PASS | 0.8800 | >= 0.8 | true A2 read as A1 reads A2 within 30 |
| level | L-belief-steady-end | PASS | 0.9950 | >= 0.9 | true A2 read as A2 still reads A2 after 120 cold answers in 120 days |
| level | L-belief-steady-calm | PASS | 0.9850 | >= 0.9 | the same learner's level changed at most twice |
| level | L-under-A2-by7 | **FAIL** | 0.0000 | >= 0.8 | true B1 who declared beginner reads ≥ A2 by day 7 |
| level | L-under-B1-by21 | **FAIL** | 0.0000 | >= 0.8 | true B1 who declared beginner reads B1 by day 21 |
| level | L-steady-changes | PASS | 1.0000 | <= 2 | most band changes in 30 days for a correctly placed A2 learner |
| level | L-steady-end | PASS | 1.0000 | >= 1 | ends within one band of A2 |
| feed | F-taste-lift | PASS | 2.4934 | >= 2 | mean lift of true top-3 nodes, days 3+, over catalogue share |
| feed | F-taste-rising | **FAIL** | 0.6667 | >= 1 | share of viewers whose top-3 share rose from day 0 to days 3+ |
| feed | F-dislike-ratio | **FAIL** | 0.3428 | <= 0.34 | disliked-domain share days 2+ over its catalogue share |
| feed | F-dislike-abs | **FAIL** | 0.0674 | <= 0.03 | worst disliked-domain share of content days 2+ |
| feed | F-not-interested-node | PASS | 0.0061 | <= 0.05 | worst share of later content from a node the viewer marked not interested |
| feed | F-not-interested-creator | PASS | 0.0000 | <= 0 | same-creator cards later in the session after not interested |
| feed | F-repeats | PASS | 0.0000 | <= 0 | content items shown twice in the week (not liked or saved) |
| feed | F-incomprehensible | PASS | 0.0072 | <= 0.05 | worst share of content truly incomprehensible to the viewer |
| feed | F-hidden-interest | **FAIL** | 0.1667 | >= 0.5 | share of viewers whose hidden interest is shown above its catalogue share, days 3+ |

- The six misses: the two under-placed goldens (they need the level check, §6) and four feed goldens. The feed goldens read ONE seed of six viewers; the study put the standard error of `F-taste-lift` at about 0.8 on that reading, and `F-dislike-ratio` misses its bar here by 0.003. Read them over three seeds before acting on any of them.
- The level belief on cold answers, each on a different skill, alternating the band read and one above (200 learners per row; share reading the right level):

| Cold answers | true A1 read as B1 | true B1 read as A1 | true A2 read as B1 | true A2 read as A1 |
|---|---|---|---|---|
| 10 | 0.41 | 0.55 | 0.81 | 0.82 |
| 20 | 0.84 | 0.66 | 0.90 | 0.82 |
| 30 | 0.97 | 0.84 | 0.96 | 0.88 |
| 40 | 0.99 | 0.89 | 0.97 | 0.95 |
| 60 | 1.00 | 0.99 | 1.00 | 1.00 |

  A steady A2 learner over 120 cold answers in 120 days: reads A2 at the end in 99.5 % of runs, at most two level changes in 98.5 %, 0.7 changes on average.
- On the real lesson loop the over-placed learner (true A1 placed B1) reads at most A2 by day 14 in 13 of 16 runs. Its only cold answers above A1 are the check-ins on the one or two skills placement seeded at A2 and B1.

### The feed gates (FE-1 simulation)

Three trees: **before** = `claude/p24-integrate` (no phase B on the device), **batch 2** = the checkpoint this session started from, **now** = this branch.

| Gate | What was reported | What it is |
|---|---|---|
| G2 learning share | failed by 0.001 at batch 2 | A tilt artefact, not phase B: the tree before fails it at seed 3 (0.056) and over 60 days (0.07). Fixed; ten seeds now 0.03–0.04, 60 days 0.04. Asserted. |
| G9 taste recall | 10.1 % at batch 2 against 12.6 % before | Two draws of one noisy reading (one session per learner). Ten seeds before: 8.7 % (5.6–12.6). This branch: 7.2 % over ten seeds of one build, 8.9 % over six of the next. Bar 10.4 %. Over 60 days: 11.6 % before, 10.6 % now. The three-day suite reports it; the 60-day suite asserts it. |
| G17 session success | passed at batch 2 (77.3 % for learner 8, floor 75 %) | A real effect of honest levels, see §6. Learner 8 over six seeds: 0.79–0.83 before, 0.73–0.86 at batch 2, 0.69–0.83 now. Over 60 days: 81.3 % before, 80.6 % now. Pending in the three-day suite with a wide guard (G17a) asserted; asserted over 60 days. |
| Beginner trace pins | three numbers moved | A recorded trace of one seed; re-recorded. The day-one prediction counts did not move. |

The 60-day suite (`--filter FeedSimulationLong`, about 45 minutes here) on the two ends:

| Gate | Before phase B | Now |
|---|---|---|
| G2 learning share | **fails** (0.07) | passes (0.04) |
| G9 recall from session 3 | 11.6 % | 10.6 % (bar 10.4 %) |
| G14 ease-off windows above comfort | **fails** (7.0 %) | **fails** (5.7 %; bar 5 %) |
| G11b profile completeness by day 7 | **fails** (9 of 18 runs) | **fails** (9 of 18 runs) |
| G17 placed learners | 81.3–93.8 % | 80.6–91.5 % |
| G17b true beginner | 77.8 % | 76.8 % |
| Levels, first session → last | three learners drift down a band, each away from its true level | no learner moves; three stay one band low (no cold answers in a feed-only run) |

G11b and G14 fail on both trees: they are not phase B's, and nobody has been running this suite.

## 5. Phase B plan (after "R6 landed")

Phase B runs on the integrated main, each fix with its golden turned from known-issue to asserted:

1. **Level:**
   - cap θ's evidence ceiling at the item's own band rather than one band up;
   - symmetric gain and loss around a target success rate;
   - captures without a stated level use the item's band, not `learnerLevel`;
   - unplaced = A1 prior;
   - a declared beginner's vocabulary prior ≤ the guest's;
   - demotion when a band's success stays below its floor.

   (C4–C7; goldens `L-*`.)
2. **Placement:**
   - a lower band with every asked item missed is failed, not skipped;
   - the stop rule needs a confidence margin;
   - move the two band-4 hand items to band 3 or retag them;
   - re-run the confusion matrix.

   (C1–C3; goldens `P-*`.)
3. **Mastery:**
   - guess-corrected evidence for recognition formats (pass the option count; weight a correct answer by 1 − g);
   - proof must come from separate sittings at least ~20 h apart;
   - a fast hold release when check-ins fail.

   (B2, B3, B9; goldens `M-*`.)
4. **Scheduler:**
   - a same-day review updates no stability (or growth scaled by 1 − R, as FSRS does);
   - review order by retrievability;
   - unseen gaps have no last-review stamp.

   (B1, B6, B7, B13; goldens `R-*`.)
5. **Taste:**
   - a stable per-learner centring baseline over views only;
   - loops count once;
   - watch fraction against `min(duration, cap)`;
   - domain mute needs decayed evidence and has an expiry;
   - "not interested" on news blocks the topic, not the outlet.

   (A1–A4, A6; goldens `F-*`, plus new order and length invariance units.)
6. **Backend:**
   - merges take their slots from the quota before assembly, not from the tail;
   - œ/æ folding in `normaliseForm`;
   - the pronoun "le/la/les" before a verb;
   - dislikes honoured in the interest source and in official items;
   - a word-boundary, apostrophe-folded outlet check.

   (D1–D8; backend goldens.)
7. **At the merge:**
   - fix s02's 5 tests;
   - unify the activation epoch (E5);
   - restore search topics (E1);
   - restore typed answers as recognition proof for recognition-only concepts (E3).
