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
| Level drift | `EvalLevelDriftTests.swift` | Under-placed (B1 who declared beginner), over-placed (A1 placed B1) and steady (A2) learners on the real lesson loop, with a day-by-day level trace. |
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

SCORECARD_PLACEHOLDER

## 3. Findings, ranked

Ranked by harm to a real learner × how many learners it reaches. "Measured" means the harness reproduces it on the real engine; "traced" means it was confirmed in the code, with numbers from a port.

### Tier 1: fix first (wrong level, false mastery, missing content)

| # | Finding | Evidence | Area |
|---|---|---|---|
| 1 | **The working level ratchets up and never comes down.** θ has a fixed point at "difficulty served + 1.0" for anyone above ~69 % correct, which is everyone, because the flow controller targets 85 %. Captures inherit the learner's level, so it runs away: A2 → C2 in 12 days in the port. Demotion needs < 34 % correct, close to guessing. | C4, C5 (traced); **measured**: an A1 learner placed B1 is still ≥ B1 at day 14 in 7 of 8 runs (`L-over-down-by14`) | `AppStore.recordReview` θ update, capture level |
| 2 | **An unplaced learner reads as A2**: default θ 0.2. A declared beginner gets a *stronger* vocabulary prior than a guest. | C6, C7 (traced) | `Tuning.defaultAbilityTheta`, vocabulary prior |
| 3 | **Placement is noisy, and skips failed low bands.** A guessing beginner is placed A2 about 9–12 % of the time. A1 is placed exactly only about half the time. B2 is "cleared" by two items that test B1 concepts. | C1–C3 (traced); **measured**: `P-beginner-exact` 0.88, `P-A1-exact` 0.47, `P-B1-exact` 0.63 | `AssessmentService` staircase, the hand bank |
| 4 | **Mastery counts guesses.** The Beta estimate takes a correct multiple-choice or true/false answer at face value, and the 0.85 earn line can be met inside the concept's first lesson. In the port a learner who truly knows 60 % is certified 32 % of the time. Certification counts toward the level permanently. Mastery then holds down to ~61 % observed accuracy. | B2, B3 (traced); measured in `M-false-cert-*`, `M-forgotten-demotes` (§2) | `AppStore.recordConceptAnswer`, `MasteryRule`, `Concept.settleMasteryHold` |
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
