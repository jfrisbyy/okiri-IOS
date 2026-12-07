# Placement and learning measurement

**Status:** design proposal for owner review, December 2026. Documents only; no code changes.
It answers the owner's priorities of 8 December 2026 (night) in `redesign-pass3-notes.md`:
- **prove that people learn:** where each learner starts, how fast they reach each next level,
  and how well they retain what they learn, reported per cohort and per language;
- **real placement:** a short, optional, adaptive placement test;
- **placement from interactions:** the level is set as the learner uses the app, with no wall of
  exams at sign-up.

**How to read it.**
- §0 is the summary: about five minutes.
- §1 audits today's placement and level code.
- §2 designs the adaptive placement test.
- §3 covers continuous placement from interactions.
- §4 covers on-demand level checks.
- §5 covers measuring learning.
- §6 lists the work packages.
- §7 lists the owner decisions.
- §8 lists the sources.

**Evidence tags.**
- *(judgement)* marks a design call of mine that the owner or the data should confirm.
- *(inferred)* marks a conclusion drawn from reading code or docs, not from running anything.
- **Arithmetic** marks numbers computed here from stated assumptions; FE-1 must confirm them.
- Sources in §8 are tagged **[V]** when their bibliographic details were checked in this
  session, and **[K]** when they are cited from knowledge and were not checked.

**What this document does not change.**
- **The mastery rule** (`MasteryRule.swift`) remains the only way to certify a concept. It
  needs two days, recognition and recall, and a productive use for grammar.
- **The displayed level never drops** (pass 3, "Mastery can go backwards; the level can't").
- **Watching proves nothing.**
- **A missing tap is not evidence.**
- **No "you understood N%" claims.**

---

## 0. Summary

**Today.** Placement is a French-only, text-only staircase over two constructs, vocabulary
recognition and grammar recognition.
- It asks 6–12 multiple-choice items and stops when the staircase "stabilises", not when it is
  confident.
- It reports one band, the higher of the two.
- That band becomes the **floor of the displayed level**, so the test effectively certifies
  everything below it.
- "Let Okiri figure it out" is the declared-beginner path. It puts the learner at A1 for good
  unless they retake the test. The single ability estimate θ moves by at most 0.06 logits per
  correct answer and is capped near the difficulty of the material.
- As a result, a false beginner who picks "figure it out" barely moves. The FE-1 baseline
  already shows B1 learners read as A2.
- Nothing about placement or retention is logged as events.

**Proposal.** One Bayesian ability model, a per-skill profile, two ways in, and level checks.
- **One ability model.** It holds a per-skill profile (listening, reading, vocabulary,
  grammar, speaking, writing). Each skill is a Gaussian belief on an item response theory
  (IRT) logit scale, with correlated skills, and it drifts slowly over time.
- **Every graded answer feeds it.**
  - Calibrated items (placement, probes, level checks, comprehension checks, first attempts on
    library cards) give full-weight evidence.
  - Scenes and speaking analysis give partial weight.
  - Word taps, fast skips and difficulty chips give heavily discounted evidence.
  - Non-taps give none.
- **Way in 1: the optional placement test.** A 3–5 minute computerised adaptive test with five
  short blocks:
  - a vocabulary band check (yes/no with pseudowords, X-Lex and LexTALE style);
  - grammar recognition;
  - short reading;
  - listening on short native clips;
  - an optional 30-second speaking sample.

  It stops early when it is confident, can be skipped at any moment, and is never a gate.
- **Way in 2: "Let Okiri figure it out".** It is no longer the declared-beginner path. The
  model starts from a population prior and converges from ordinary cards, plus a few
  **probe cards** chosen for information and styled as normal quick checks.
  - **Arithmetic:** about 20–25 graded answers settle the starting level, which is 2–3
    sessions.
  - About 50 settle the full receptive profile, which is 4–6 sessions.
- **The starting point is committed once.** It commits when the estimate is confident or after
  7 days, whichever is first. Until then the ring reads "Finding your level", so no shown level
  can ever drop.
  - After that, the floor moves only through proven mastery or a level check.
  - A learner placed too high is handled silently: easier content, more support, and lapsed
    foundations shown as "refreshers". Nothing reads as a demotion.
- **Level checks.** These are band-targeted adaptive tests of about 5 minutes. A pass
  **re-places** the learner one band up. It does not certify mastery: the skipped band's
  concepts become provisional seeds verified by check-ins, as placement seeds are today.
  Measurement labels these transitions `level_check`, separately from mastery.
- **Measuring learning.**
  - Starting level per skill.
  - Time to each next level: Kaplan–Meier with churn treated as a competing risk, in calendar
    days, active days and active minutes.
  - Retention of proven items on **fixed-schedule measurement probes** at 7, 30 and 90 days,
    on a random sample of proven items.
  - An optional 2-minute re-placement snapshot every 6 weeks.
  - Difficulty-adjusted comprehension trends. Raw check accuracy is flat by design, because
    the flow controller targets 85%.
- **Supporting pieces.**
  - 11 events added to events v2.
  - 7 dashboard views.
  - Guardrails against survivorship, self-selection, regression to the mean and teaching to
    the test.
  - A learner-level A/B design with CUPED, plus within-learner randomisation for scheduler
    changes.
  - Rules for what may be claimed publicly.
- **Delivery:** 12 work packages (PM-0 to PM-11), about 50 engineering days, with 10 new FE-1
  simulation gates (P1–P10).

---

## 1. Audit of today's placement and level logic

### 1.1 What exists

| Piece | File | What it does |
|---|---|---|
| Placement engine | `Services/AssessmentService.swift` (`PlacementEngine`) | Adaptive staircase over `band` 1–4 (A1–B2). Two categories, vocabulary and grammar, alternate. Each concept gets up to `placementProbesPerConcept` (3) items. It steps down once on a concept's first miss and up once when a concept completes clean. Per category, it bottoms out after 2 lowest-band misses in a row. It stops at `placementMaxItems` (12), or after `placementMinItems` (6) once the last 4 distinct concepts sit within one band, no concept is mid-probe, and every category has a read. |
| Item bank | the same file (`placementBank`, `contentBank`, `bank`) | Content-v2 probes from `FoundationContent.json` (three multiple-choice items per grammar or vocabulary concept, A1–B2 only), with the 28 hand-written French items kept as fallback. Prompts are English strings built in Swift ("What does “…” mean?"). |
| Result | `PlacementResult` | A cleared band per category: the highest band with ≥ 50% correct over ≥ 3 items, or vouched for by a fully probed concept. It also gives `estimatedLevel` = the level of the higher of the two bands, seeds, inferred concepts and missed gaps. |
| Applying it | `State/AppStore.swift` `applyPlacement` | First run: `assessedLevel = estimatedLevel` and `abilityTheta = Tuning.placementTheta(level)`. Clean concepts become provisional mastery, verified by 3 check-ins from day 3 (`seedVerificationDays`, `seedVerificationPasses`). Other in-band base concepts get an inferred head start (`placementInferredAlpha`). Missed probes seed real content items. A retake only raises θ and `assessedLevel` (D8). |
| "Let Okiri figure it out" | `AppStore.placeAsDeclaredBeginner` | An empty bank plus `declareBeginner()`, giving A1, θ = −0.8 and the Foundation slice. |
| Ability estimate | `AppStore.recordReview` | One scalar θ. A correct answer adds `0.06·(1−p)`, capped at the item's `b + 1.0`. A miss subtracts `0.05·p`. Bounds are [−3, 3]. The reported band (`learnerLevel`) is latched with a 0.1 hysteresis (`ConceptSelector.level(forTheta:previous:)`). It drives frontier fit and level-gated surfaces. |
| Item difficulty | `FoundationContentLoader.irtDifficulty` | Fixed by CEFR level (A1 −1.1 … C2 1.9) plus a hard or easy bump. It is never learned from data. |
| Displayed level | `LevelProgress.certifiedLevel(floor:…)` with `AppStore.levelFloor = assessedLevel` | Start at the placed level, then climb past every band whose counted concepts are all mastered under `MasteryRule`. |
| Concept belief | `Concept.alpha/beta`, recency 0.85 | A Beta estimator per concept. It drives selection and check-ins. `MasteryRule.isMastered` layers proof on top. |
| Vocabulary | `Services/VocabularyModel.swift` (FE-6) | Per-lemma and per-band Beta beliefs with a level prior, X-Lex-style band sampling, and guess correction (0.25). A tap is one "unknown" observation; non-taps are not observed. It also gives a size estimate with an 80% interval. |
| Retake ("level check") | `ProfileView` ("Retake the level check") | The same full placement again. It can only raise the level. |
| Events | `events_v2.json` | `level_up` (`level`, `path`, `vocabularyGate`), `learning_card_answer`, `first_session_*`, and the open v1 `onboarding_step`. There is no placement, level-check, ability or retention event. |

### 1.2 What it measures

- **Constructs:** recognition of word meanings and recognition of grammatical forms, through
  English-prompted multiple-choice text items. Listening, reading comprehension, speaking and
  writing are not measured, and the code says so: "a text test can't fairly judge
  pronunciation, phrasing or register".
- **Scale:** ordinal bands 1–4, each equated by fiat with a CEFR level
  (`AssessmentService.level(forBand:)`). In the hand bank, "band" also stands for frequency
  rank ("top ~100 … top ~2000"). That is a different quantity from FE-5's lexicon bands 1–8.
- **Output:** one CEFR band (A1–B2), two category bands, and concept seeds.

### 1.3 Weaknesses

1. **The stopping rule is stability, not precision.** "Four distinct concepts within one band"
   says the staircase has stopped moving. It says nothing about how sure the band is. There is
   no posterior and no standard error, so neither the test nor the UI can say how confident
   it is.
2. **There is too little evidence to place well.** Twelve items at most, with three per
   concept, means four concepts. A band "clears" at ≥ 50% correct on four-option
   multiple-choice items, where a guess scores 25%. Much of `AssessmentService` patches the
   failure modes this creates: `placementThinBandMinItems`, vouched bands, `hasUnreadCategory`,
   and the firstrun-10-1 and firstrun-11-8 fixes. Each patch is reasonable; together they show
   a model-free staircase straining at its limits.
3. **No item is calibrated.** "Frequency rank IS the difficulty — we do not calibrate item
   difficulty from user data." Grammar items have no frequency rank at all; their difficulty
   is their concept's CEFR label. The θ difficulties are a six-value table. An item that is
   much harder or easier than its label is never noticed.
4. **The result is optimistic.** `estimatedLevel` is the *maximum* of the vocabulary and grammar
   bands. A learner with B1 grammar and A1 vocabulary is placed B1 and sees B1 media.
5. **The placement is the certificate.** `levelFloor = assessedLevel`, so a learner placed at
   B1 displays B1 at once.
   - That is defensible as a starting point. But today's events cannot tell a placed B1 from
     a B1 earned by mastery.
   - `level_up` has no source field.
   - Any "time to B1" figure would mix the two.
6. **"Let Okiri figure it out" never figures anything out.**
   - It is the declared-beginner path. `assessedLevel` stays A1 and is never revised from
     evidence; only a full retake raises it.
   - θ can rise, but slowly: at most 0.06 per correct answer, and never above the item's
     `b + 1.0`.
   - Foundation probes are capped at A1 (`foundationProbeMaxLevel`), so on A1 material θ tops
     out near −0.1, inside A2.
   - A B1 learner who chooses "figure it out" therefore spends weeks proving A1 concepts
     under the two-day rule before the ring leaves A1.
   - The FE-1 baseline records a related symptom: "The B1 archetypes are read as A2"
     (`feed-engine-build-plan.md`, FE-1 baseline).
7. **One scalar θ for everything.** There is no per-skill profile, so a heritage learner (strong
   listening, weak literacy) gets one number. Every captured gap and every review moves the
   same θ, including repeated items, where the learner shows memory of the item rather than
   ability.
8. **The bank does not extend to other languages.**
   - The fallback bank is French strings.
   - The probe bank comes from `FoundationContent.json` and `ConceptTaxonomy.seed()`, which
     are the French concept map and its authored content. Per-language concept maps
     (`docs/curriculum/*.md`) are not loaded by code yet.
   - Most other languages will have **no authored content**: by the owner's 8 December
     direction, their lessons are generated on demand into the shared library. So
     `placementBank` would return an empty bank, and every learner would bottom out as a true
     beginner.
   - In short, today's placement cannot run for any language but French.
9. **Assessment and teaching share items.** The probes are the same items the lessons teach
   and review, so a retake measures exposure to the items as much as ability. There is no
   exposure control beyond random choice and option shuffling.
10. **Nothing is measured.**
    - No event records the placement result, its duration, skips, per-skill estimates, or the
      later accuracy of the placement.
    - Retention is *predicted* by FSRS retrievability, never *measured* on a fixed schedule.
    - The beta could not say where learners started, how fast they moved, or what they kept.

### 1.4 What to keep

- **Provisional seeds verified by check-ins** (Pass 3 F5, B7). This is the right shape for
  "placement is a starting point, not proof".
- **Missed items become real teaching items** (firstrun-2-1, 11-5), never cloze stems.
- **Retakes never demote** (D8). The displayed level only ever rises.
- **Per-category bottom-out,** so a strong vocabulary is not hidden by weak grammar. The
  per-skill model in §3 generalises this.
- **Seeded randomness and reproducible runs** (`PlacementRandom`), and the large
  `PlacementFlowTests` suite as a regression net while the engine is replaced.
- **Latched band hysteresis** (engine-10-2), kept for the working band shown to the ranker.
- **The FE-6 vocabulary model,** whose X-Lex band sampling is exactly the vocabulary half of
  the new placement.

### 1.5 How it would extend to other languages, as is

It would not extend without the shared library. The minimum to run the current staircase in
Spanish would be:
- a loaded Spanish concept map;
- three authored multiple-choice probes per A1–B2 grammar and vocabulary concept, about 450
  items;
- a Spanish hand-bank fallback.

It would still measure only text recognition. The design below takes its items from the
shared library and the clip pool instead. Every language then gets placement as soon as its
concept map, its lexicon and a starter assessment pool exist (§2.6).

---

## 2. The adaptive placement test

### 2.1 Principles

- **Optional, quick, skippable, never a gate.**
  - It is offered at a natural moment: the "How much <language> do you know?" profiling ask
    (build plan §2.14), the post-account choice (pass 2), or Profile.
  - It is never shown at first open.
  - "Start learning" is on every screen and ends the test with whatever has been estimated.
  - The feed is always available.
- **A profile, not a score.** It gives a band per skill, with honest uncertainty.
- **Built on IRT, estimated on the device, calibrated on the server as learners answer.**
- **The same item pool and the same model** serve the test, the probes woven into the feed
  (§3), level checks (§4) and re-placement snapshots (§5).
- **Free.** Placement is the "not committed yet" stage, so it never sits behind the paywall
  *(judgement; level checks are listed as paid in the monetisation notes, see §7)*.

### 2.2 The measurement model

- **Skills.** `listening`, `reading`, `vocabulary`, `grammar`, `speaking` and `writing`.
  - The test measures the first five.
  - Writing is estimated only from interactions: typed recall, Text scenes and written
    journals.
  - Each skill s has an ability θ_s on a logit scale.
- **Item model.** A two-parameter logistic model (2PL), with a fixed guessing floor for
  selected-response items:

  `P(correct | θ_s) = c + (1 − c) · σ(a · (θ_s − b))`
  - `c = 1/k` for k options, and 0 for typed recall.
  - Yes/no vocabulary items use the hit and false-alarm correction of the yes/no literature
    (Meara and Buxton 1987; Huibregtse, Admiraal and Meara 2002) instead of c.
  - New items start Rasch-like (a = 1), and a is learned once an item has data.
- **Learner belief.** A multivariate Gaussian, with mean vector μ and covariance Σ over the six
  skills.
  - The prior correlation between skills is ρ = 0.6 *(judgement; general L2 proficiency
    measures correlate strongly across skills, but heritage learners break the pattern,
    §2.8)*.
  - A response on skill s updates μ_s and Σ_ss by an assumed-density (moment-matching) step on
    the logistic likelihood. The change propagates to the other skills through Σ, as in a
    Kalman update.
  - This is the TrueSkill and Glicko family of updates (Glickman 1999; Herbrich, Minka and
    Graepel 2007; Minka 2001). It is closed-form, cheap, pure and Linux-testable.
  - An exact grid posterior per skill (EAP, Bock and Mislevy 1982) is the fallback for tests.
- **Drift.** Between sessions, each skill's variance grows by `abilityProcessNoisePerDay` per
  calendar day. The belief can follow learning and forgetting, as the Glicko rating
  deviation does.
- **Bands.** Each language has cut points `cut_L` on each skill's scale. P(band = L) is read off
  the Gaussian. The model reports the band whose probability is highest, together with that
  probability.
- **One θ for the existing engine.** `abilityTheta` becomes derived:
  `θ_general = mean(μ_grammar, μ_vocabulary, μ_reading, μ_listening)`, weighted by precision.
  `learnerLevel`, frontier fit and the latch keep working unchanged.

### 2.3 Test blueprint (3–5 minutes)

| Block | Skill | Item type | Time per item | Items (adaptive) | What it covers |
|---|---|---|---|---|---|
| 0 | prior | "How do you know <language>?" (new to it · school · family/heritage · lived there · skip), plus "Can you read it?" (yes · a bit · no) for family/heritage | 5 s | 1 screen | Sets the prior and heritage mode (§2.8); never the level |
| 1 | vocabulary | **Yes/no band check:** "Do you know this word?" over real words sampled by frequency band, with about 1 pseudoword in 3. In heritage mode each word is also played as audio | 3 s | 12–24 | The receptive vocabulary band (X-Lex / LexTALE method) |
| 2 | grammar | Choose the form in a short sentence (multiple-choice cloze, 3–4 options); error spotting from B1 | 8–10 s | 4–8 | The concept map's grammar at the estimated band |
| 3 | reading | A 1–3 sentence text written by Okiri at the band, with one gist or detail question. The question is in the learner's own language at A1–A2 and in the target language from B1 (as comprehension checks do) | 15–25 s | 2–4 | `cando.*.reading` |
| 4 | listening | A **5–15 s window of a native clip** from the clip pool, with one question (same language rule). Replay is allowed once | 15–25 s | 2–4 | `cando.*.listening` |
| 5 | speaking (optional) | 30 s of "Tell me about yourself", or a picture prompt at A1–A2. Skippable with one tap; skipped automatically when no microphone permission | 30 s + 5 s | 0–1 | Speaking band (low weight, §2.5) |

- **Order.** Blocks run in this order, so the cheap vocabulary items set a good start point
  for the rest.
- **Within a block,** items are chosen adaptively (§2.4).
- **Block boundaries are soft.** A block ends when its skill reaches the target precision or
  its item cap, and the test moves on.
- **Arithmetic:** the time budget is about 75 s + 70 s + 70 s + 75 s, plus the optional 35 s.
  That is about 5 minutes at the caps, and about 3 minutes for a learner whose estimate
  converges fast. `testMaxSeconds` (300, not counting speaking) is a hard stop.

### 2.4 Item selection, stopping and skipping

- **Selection.** Within a block, pick the item that maximises expected information at the
  current μ_s (Lord 1980; van der Linden and Glas 2010). Three refinements apply:
  - **Randomesque exposure control:** choose at random among the top `testRandomesqueTopK` (5)
    items (Kingsbury and Zara 1989). The test stays varied and no item is over-used. Items
    whose exposure exceeds `testItemExposureMax` (25%) are skipped.
  - **Content balancing:** within grammar, at most one item per concept, spread over concept
    clusters. Within vocabulary, the yes/no items are stratified by frequency band, which is
    what the X-Lex estimate needs.
  - **Testlets:** a clip or text carries at most one scored question in the test, so local
    dependence does not inflate precision. Elsewhere (comprehension checks) a second question
    on the same stimulus is weighted by `testletInfoDiscount` (0.7) (Wainer, Bradlow and Wang
    2007).
- **Early stopping on confidence.** A skill block stops at the first of these *(judgement on
  the values; the rules are standard)*:
  - the posterior SD falls below `testTargetSE` (0.45 logits, about half a band width);
  - the modal band holds probability ≥ `testStopBandProbability` (0.8). This is a
    classification stop in the spirit of sequential probability ratio testing (Eggen 1999);
  - |Δμ_s| < `testThetaChangeStop` (0.05) over the last two items, the change-in-θ rule of
    Babcock and Weiss (2012);
  - the block's item cap is reached.
- **Bottoming out.** Two misses at the lowest band in a skill stop that skill, as today's
  per-category bottom-out does.
- **Skipping.**
  - "Start learning" ends the whole test.
  - "Skip this part" ends one block. That skill stays at its prior, with wide uncertainty, and
    §3 fills it in.
  - A muted phone or "can't listen now" skips listening.
  - The result screen always shows what was measured and what is still being learned.
- **Never a gate.** Nothing in the app waits for the test. Abandoning it mid-way keeps
  everything answered as evidence.

### 2.5 The speaking sample

- **What it is.** A free 30-second answer to "Tell me about yourself".
- **How it is scored.** It goes through the speaking engine's guarded pipeline: SE-5 guards,
  then `speak-analyze`. Its complexity, accuracy and fluency features (`speaking-engine-design.md`
  §3.1; Housen and Kuiken 2009) are mapped to a speaking band by an ordinal model:
  - target-language share;
  - speech rate;
  - mean length of utterance;
  - clause density;
  - lexical frequency profile;
  - guarded error rate.

  The mapping is first set from the can-do descriptors by an LLM rubric, then refitted on
  learners whose speaking estimate later converges from scenes *(judgement)*.
- **Weight.** Low (`speakingSampleWeight` 0.3), and it updates the speaking skill only, until
  calibrated. It never seeds concept mastery, consistent with "Say it is practice, not
  scoring".
- **Switching languages is not an error** (pass 3). The target share still counts as a fluency
  feature.
- **Audio storage.** The audio is analysed and discarded unless the learner has opted in to
  "Hear yourself over time" storage.
- **The alternative** is an **elicited-imitation** task: the learner repeats 4–6 sentences of
  growing length. It is shorter to score reliably, and a meta-analysis supports it as a global
  proficiency measure (Yan, Maeda, Lv and Ginther 2016). But it feels like an exam and
  measures less of what the speaking engine needs. It is offered as owner decision 7.

### 2.6 Where items come from, how they are checked, and how they are calibrated

**The source is the shared library, per language.**
- A new library item type, `assessment_item`, lives in `lesson_library`. Its `item` JSON
  holds the stimulus, the key, the accepted alternatives and the distractors.
- New columns hold the skill, the item type, `a`, `b`, `b_var`, the calibration phase
  (`seed | online | calibrated`), exposure and fit.
- `status = 'assessment'` keeps these items **out of practice pools**. An assessment item is
  never served as a lesson or feed practice card, so teaching cannot contaminate measurement.

| Skill | Generated from | Checks before use |
|---|---|---|
| Vocabulary yes/no | The FE-5 server lexicon. Real words are sampled per frequency band and must be unflagged and non-name. Pseudowords are generated per language from the lexicon's syllable and phonotactic patterns | Each pseudoword must miss the lexicon, its form map and a web-scale frequency check, and an LLM judge must agree it is not a real or slang word. **For low-resource languages** (Lingala, Haitian Creole), where the lexicon is incomplete, pseudowords are used only once the lexicon's coverage is high enough (owner decision 13). Otherwise the block uses meaning-recognition items |
| Vocabulary meaning (fallback, and for words in packs) | Lexicon band × concept-map vocabulary concepts | The judge checks the gloss in each native language. Distractors come from the same band and part of speech |
| Grammar | Concept-map implementation list: concept id, level and can-dos. The target form, its accepted alternatives and its distractors come from the concept's library items | The existing lesson checks: gradability, one correct key, accepted alternatives, the native-language judge. Plus a **blind-solve check**: a second model answers without the key and must choose it, and must not be able to answer from the options alone. Plus a lexical ceiling: no non-target word above band level + 1 |
| Reading | The **originals store**: Okiri's own texts, shared level versions (wave 2). Never third-party text | Faithfulness is not needed, since the text is original. A **passage-independence check:** the question must not be answerable without the text. Level fit comes from `ReadingLevelEstimator` plus the lexical profile |
| Listening | **Clip pool** windows with a server transcript, speech rate and lexical profile. A1 uses learner-directed native clips; if there are none, a TTS line voiced by Okiri, flagged `synthetic_audio` and excluded from claims about native listening | Transcript-grounded question generation. A passage-independence check. A rule that the answer evidence lies inside the window. YouTube rules: the embedded player, attribution, nothing gated, and the test is free. Derived difficulty is already under the III.E.4.h review (build plan §5.1) |
| Speaking prompts | The `cando.a1–b1.speaking` rows, through the speaking engine's prompt templates | Prompt checks only; the response is scored as in §2.5 |

**How many items, per language** *(judgement)*:
- about 40 items per receptive skill per band for A1–B2 (4 × 4 × 40 = 640);
- 300 yes/no words plus 100 pseudowords;
- 6 speaking prompts.

C1 and C2 items are added once those maps carry content. This is a one-off generation per
language, of the same order of cost as a starter lesson set.

**Calibration happens as learners answer.**
1. **A prior from features.** Before any data, `b` is predicted from item features: band or
   CEFR label, item type, the rank of the rarest non-target word, sentence length and, for
   clips, speech rate.
   - This is the linear logistic test model idea (Fischer 1973), and the same move as the
     Duolingo English Test's machine-learned item difficulty (Settles, LaFlair and Hagiwara
     2020).
   - The coefficients are pooled across languages, with a per-language offset. A new
     language therefore starts with sensible priors.
   - `b_var` starts at `seedPriorSD`² = 0.8².
2. **Online updates.** Every response on an item with parameters sends an
   `assessment_response` event (§5.4). The server updates the item's `b` with the same
   Gaussian step as the learner side: an Elo or Glicko-style rating for items (Klinkenberg,
   Straatemeier and van der Maas 2011; Pelánek 2016). It uses the learner's posterior at
   answer time.
   - Seed-phase items count in scoring at half weight.
   - A test holds at most `testSeedItemShareMax` (20%) seed items, and feed probes may be all
     seed items, because they are low-stakes. This is the online pretest-calibration design
     (Ban, Hanson, Wang, Yi and Harris 2001).
3. **Weekly batch refit.** Items with at least `calibrationMinResponses` (150) are refitted as
   2PL by marginal maximum a posteriori estimation.
   - **Anchor items** hold the scale fixed: the A1/A2 core items with the most responses.
   - Each item gets fit statistics. Infit or outfit mean-square outside [0.7, 1.3] sends it to
     review.
   - Each item is screened for **differential item functioning** by native language,
     heritage self-report and region (Mantel–Haenszel and logistic regression; Holland and
     Thayer 1988; Zumbo 1999). It is flagged when |ΔDIF| ≥ 0.64 logits, about the ETS "C"
     level *(judgement on the threshold)*.
   - Drift above 0.3 logits between refits triggers an anchor check.
   - Over-exposed items are cloned (a new variant) and retired.
4. **Cut points.**
   - At launch, each band's cut is set so that a learner at the cut has a 67% chance of
     answering that band's anchor items. This is the response-probability convention of
     bookmark standard setting (Mitzel, Lewis, Patz and Green 2001).
   - Later it is validated externally (§5.8). The cuts are per language and per skill.
   - "A2" means the same can-do-defined construct across languages. It is **not**
     statistically equated across languages *(judgement; equating would need common items
     or common learners, which do not exist)*.

**Only first attempts are ability evidence.** For practice items as well as assessment items,
only the learner's **first** answer on an item they have never seen updates θ. Repeated
answers measure memory of the item; they go to FSRS and to the mastery rule, not to the
ability model. This fixes weakness 7.

### 2.7 Turning the result into a starting point

- **Floor (displayed level).** The highest band L for which both
  P(θ_grammar ≥ cut_L) ≥ `floorProbability` (0.7) **and** P(θ_vocabulary ≥ cut_L) ≥ 0.7.
  - This replaces "the maximum of two bands" with "conservatively, both". It deliberately
    errs low, because raising a starting point is painless (§3.5) and a shown level never
    drops *(judgement)*.
  - The floor rests on grammar and vocabulary because those are what levelling up certifies.
- **Working profile.** Listening and reading are not the floor, but they steer content
  through their own estimates:
  - listening θ sets the clip difficulty window and the subtitle support tier;
  - reading θ sets the rewrite level of news and discover pieces;
  - speaking θ sets the difficulty of scene lines and the Kiri language ramp.

  This puts "one A1 is not every A1" into practice: a heritage learner gets B1 clips and A1
  reading.
- **Concept seeds** follow today's two-tier rule, with probabilities instead of cleared bands:
  - a grammar concept at level L with P(known) = P(θ_grammar ≥ b_concept) ≥ 0.8 **and** a
    clean probe in the test becomes provisional mastery, verified by check-ins as today;
  - other concepts at or below the floor get the inferred head start (`.learning`, never
    counted toward coverage);
  - missed items seed real content items;
  - nothing above the floor is seeded.
- **Results screen.** One bar per skill with a band label ("Listening · about B1"). A skill
  with a wide posterior reads "Still learning about your <skill>". There are no percentages
  and no numeric scores, consistent with the "no N%" rule *(judgement; owner decision 1)*.

### 2.8 Fairness for heritage speakers

Heritage speakers typically understand far more than they can read, write or say formally.
This is documented in the heritage-language literature (Polinsky and Kagan 2007; Carreira
and Kagan 2011; Montrul 2016) and anticipated in this repo for Haitian Creole (`ht.md`,
judgement call 9) and Lingala (`lingala-pilot.md` §7.3). The design responds in seven ways.

1. **A profile per skill, never one score.** The floor rests on grammar and vocabulary; strong
   listening raises media difficulty, not the floor.
2. **Heritage mode.** It is set by the block-0 answer ("family/heritage") or detected when
   listening runs ≥ 1.5 bands above reading after the first blocks. In heritage mode:
   - vocabulary items play audio alongside the written word, so the vocabulary score is not
     a spelling test;
   - the prior correlation between oral skills (listening, speaking) and literate skills
     (reading, writing) drops from 0.6 to 0.3, so strong listening does not inflate reading;
   - reading items stay text-only, because reading is what they measure.
3. **Questions in the learner's own language** for listening at A1–A2, so a listening item does
   not secretly test target-language reading.
4. **Varieties.** Listening clips and keys accept the varieties the concept map accepts:
   - Kinshasa Lingala with its French, by owner decision;
   - diaspora Kreyòl, per the `ht.md` notes.

   Natural code-switches in answers are correct where native material shows them.
5. **Differential item functioning screening by heritage self-report** (§2.6). An item is
   flagged only when heritage and non-heritage learners *of the same ability* perform
   differently. Heritage learners doing better at listening is a real difference, not bias,
   and is never "corrected".
6. **No register trap.** Items test the standard register named in the concept map. Formal
   register and the official spelling are separate concepts (for example
   `official-1979-spelling` and `formal-register` in `ht.md`). They are offered early as
   tracks, and are never hidden inside general items.
7. **Writing is estimated separately** from typed answers. With lenient grading (8 December),
   a heritage learner's non-standard spelling lowers the writing estimate, not grammar or
   vocabulary.

---

## 3. Continuous placement from interactions ("stealth assessment")

### 3.1 The idea

Stealth assessment means inferring competencies from evidence the learner produces while
doing something else, through a model that says what each observation means for each
competency (Shute 2011; Shute and Ventura 2013). This is the evidence-centred design chain of
competency model, evidence model and task model (Mislevy, Steinberg and Almond 2003). For
Okiri:
- the competency model is §2.2's per-skill Gaussian;
- the task model is the existing card types;
- the evidence model is the table below.

### 3.2 The evidence model

Each observation updates one skill with likelihood weight w. That is a tempered likelihood:
the update uses `w × log-likelihood`. Weights are `Tuning` constants
*(judgement on every value; FE-1 and the beta refit them)*.

| Observation | Skill | w | Notes |
|---|---|---|---|
| Placement, probe, level-check or snapshot item (assessment pool) | the item's skill | 1.0 | Calibrated a, b |
| First attempt on a library practice card with item parameters (micro lesson, pack item, recall check, meaning check) | grammar or vocabulary; writing as well for typed recall | 1.0 | Library items get parameters by the same online calibration. Repeats never count (§2.6) |
| Comprehension check on a clip | listening | 1.0 per question, 0.7 for the second on the same clip | A testlet |
| Comprehension check on an article or story | reading | as above | |
| Scene reply credited by `SceneJudge` (or rejected by the check) | speaking (Talk) or writing (Text); grammar at half weight | 0.5 | A productive use is strong evidence that the form is known; a rejected attempt is weaker evidence against |
| Speaking-engine session features (CAF, guarded issues) | speaking | 0.3 | Updated per session, never per sentence |
| Swipe-review self-report ("Knew it" or "Again") | vocabulary | 0.2 | Self-report, as in FE-6 |
| "Too hard? Easier / Fine" chip, or too hard / too easy in the ⋯ sheet | listening or reading, by the card's modality | 0.2 | Against the item's estimated difficulty |
| Word tap on a clip or text | vocabulary | 0.1 per tap, capped at 3 per card | A tap on a band-k word is weak evidence of a vocabulary below band k. FE-6 already books it on the lemma |
| Fast skip (< 3 s) of a comfort-class item | listening or reading | 0.05, first 3 sessions only | Skips mostly mean taste; ignored after the calibration window |
| Subtitle toggle on, or replay | listening | 0.05 | |
| **Not tapping a word** | none | **0** | Owner rule; enforced by a test, not a weight |

Speaking and writing evidence never moves the floor (§2.7). It shapes scene difficulty and
Kiri's language ramp.

### 3.3 "Let Okiri figure it out": converging without exams

**The prior.** It comes from whatever the learner has said, otherwise from the population:

| Answer to "How much <language> do you know?" (or none yet) | Prior mean | Prior SD |
|---|---|---|
| Not asked yet | the language's population mean (the beginner band at launch) | 1.5 |
| "None" | the middle of A1 | 0.6 |
| "Some" | the A1/A2 edge | 1.0 |
| "A lot" | the middle of B1 | 1.2 |
| Heritage | the A1/A2 edge, with the heritage correlation | 1.5 |

**Calibration starts at first open, not at the account.** Guest answers count too. By the
time the post-account choice appears, the model may already be confident. The screen can then
say "Looks like around A2. Want to check with a 3-minute test?", or skip the choice altogether.

**Probe cards.** A probe is an assessment-pool item served as a normal learning card:
- a meaning quick check;
- one item of a word pack (yes/no items fit naturally inside packs);
- a grammar choose-the-form micro item;
- the comprehension check after a clip, which is already a listening probe.

It looks and grades exactly like its ordinary counterpart.
- **Selection.** `LearningSlotPlanner` gets a new kind, `.probe`. Its value is the expected
  reduction in posterior variance, weighted by how much each skill matters for the decision
  at hand:
  - grammar and vocabulary before the floor commits;
  - listening and reading for media choice.

  `LV(probe) = feedLVCalibration · Σ_s weight_s · (Var_s − E[Var_s | answer])`.
- **Flow-friendly difficulty.**
  - A probe is drawn from items with predicted success in [0.65, 0.85]. Information is
    slightly lower than at 0.5, but the experience stays inside the 85% flow target
    (Wilson et al. 2019, already adopted).
  - A probe never follows a miss while the flow controller is easing off.
  - Probes are never back to back, with at least `probeMinCardsBetween` (4) cards apart.
- **Dose.**
  - While calibrating, probes may fill up to `probeMaxShareOfLearningSlots` (0.5) of learning
    slots. At the 15–25% learning share that is at most about 1 card in 8.
  - Media stays ≥ 70% (gate G1 unchanged).
  - After commit, probes fall to the planner's ordinary value and appear rarely, mainly when a
    skill's uncertainty grows again.
- **No exam feel.** There are no timers, no "test" label and no score. A probe answer gets the
  normal feedback of its card type.

**Expected interactions to converge (arithmetic).**
- **Assumptions:**
  - a = 1.5;
  - items at p ≈ 0.75, giving per-item information a²·p(1−p) ≈ 0.42 for recall;
  - about 0.30 for four-option multiple choice, after the guessing floor;
  - prior SD 1.2, target SD 0.5.
- **Information needed per skill:** 1/0.5² − 1/1.2² = 4.0 − 0.69 ≈ 3.3, which is about 11
  multiple-choice answers or 8 recall answers.
- **Borrowing across skills.** With ρ = 0.6, a grammar answer also tells something about
  vocabulary. Together this cuts the total for the two floor skills from about 22 to about
  15–18 *(arithmetic on the bivariate normal, rounded up for safety)*.
- **Pool of answers.** Any first-attempt graded card counts, and probes are only the
  top-up. **About 20–25 graded answers** commit the floor.
- **Pace.**
  - A 40-card session at the A1–A2 learning share (22–25%) gives 9–10 learning cards.
  - Packs carry 3–4 answers each, so a session gives about 10–15 graded answers.
- **So: the floor commits in 2–3 sessions.**
- **Full receptive profile.** Listening and reading need clips and articles with checks (about
  1 per session). Reaching SD 0.5 on all four receptive skills takes **about 50 graded
  answers, 4–6 sessions**.
- **Speaking** converges only as the learner speaks. It is never forced.

FE-1 gate P2 turns these expectations into assertions (§6).

### 3.4 Placement versus certified level

There are three quantities, kept apart in code and in events.

| | Working estimate | Starting point (floor) | Certified level |
|---|---|---|---|
| What | Per-skill Gaussian, μ ± σ | The band the displayed level starts from | Bands passed under `MasteryRule` (`LevelProgress.certifiedLevel`) |
| Set by | Every piece of evidence, continuously | The placement test, or the commit at the end of the calibration window. Afterwards only a level check | Proven mastery of every counted concept in the band (plus the vocabulary gate once FE-18 is on) |
| Moves down? | Yes, freely; it is internal | **Never**, once committed | **Never** (pass 3) |
| Shown? | Only as skill bars in Profile and on the results screen, as bands | As the level until mastery moves it up | As the level |
| Used for | Selection, frontier fit, media difficulty, rewrite level, probes | The level floor; concept seeding | Level-up moments and **learning claims** |
| Event | `level_estimate` (daily) | `start_level_set` | `level_up` with `source: mastery` |

- **Levelling up still needs proven mastery.** A placed B1 learner shows B1 and reaches B2 only
  by mastering B1's counted concepts under the rule.
- **Placement never certifies a concept.** Seeds are provisional and need their verification
  check-ins, as today.

### 3.5 The calibration window and the commit

- **Before the commit,** the ring and the Profile header read **"Finding your level"** with a
  soft progress arc, for "Let Okiri figure it out" learners and for learners who skipped the
  test. No level is shown, so nothing shown can drop *(judgement; owner decision 3, option B)*.
- **The commit happens at the first of:**
  - the floor's modal band holding probability ≥ `startLevelCommitProbability` (0.75);
  - `calibrationWindowDays` (7) since first open;
  - a completed placement test.
- **At the commit,** the floor rule of §2.7 sets the band. Then:
  - `start_level_set` fires;
  - seeds are applied;
  - a progress card says "You're starting at A2". It is a positive moment, not a verdict.
- **The test can still raise the floor.** A test taken after a stealth commit may move the
  floor up, never down. That is today's D8 rule, applied to the new floor.

### 3.6 Placed too high or too low, without a demotion

**Placed too low** (the working estimate runs well above the floor):
- **Before the commit:** nothing to do; the commit uses the latest estimate.
- **After the commit:** when P(θ ≥ cut_{floor+1}) ≥ `underplacementOfferProbability` (0.9) on
  both floor skills, sustained for 7 days with ≥ `underplacementMinAnswers` (30) graded
  answers, the planner shows a **level-check invitation card** (or Kiri offers it): "A2 looks
  easy for you. Want to try a quick level check?"
  - It is never an automatic jump, so the meaning of a level stays tied to proof or a check
    *(judgement)*.
  - At most one invitation per band per 14 days.
- **Meanwhile,** selection already follows the working estimate (frontier fit and media), so
  the learner is not bored while deciding.

**Placed too high** (the working estimate runs well below the floor):
- **Nothing visible drops.** The ring stays at the committed level.
- **The engine eases off silently:**
  - media difficulty and support follow the working estimate (dual subtitles return);
  - the flow controller widens comfort;
  - rewrites drop a level.
- **Provisional seeds that fail their check-ins** go back to `learning`, which is today's
  behaviour. The engine then teaches them as **refreshers**, using the existing "mastery can go
  backwards" path.
- **"Road to the next level"** lists them as "Foundations to refresh (N)" next to the band's
  own concepts.
  - Proposal: the next level-up also requires the refreshers the evidence says are missing.
    This applies only to concepts at or below the floor that have *tested* evidence against
    them, never to untested inferred ones. It stops a placed-high learner levelling up past a
    hole *(judgement; owner decision 5)*.
- **Copy never says** "you were placed too high" or "you're getting worse".

### 3.7 Reconciling with the existing estimators

- **`abilityTheta`** becomes derived (§2.2). Its fixed-step update in `recordReview` is removed,
  and the hysteresis latch is kept.
- **Concept Beta beliefs** are unchanged. They are per-concept beliefs, while θ is per skill.
  At commit and at level checks, the concept seeding reads θ_grammar.
- **`VocabularyModel`** keeps the per-lemma and per-band beliefs.
  - Its level prior reads the vocabulary band from θ_vocabulary instead of the scalar level.
  - The yes/no items in packs and in the placement are graded lemma evidence for it as well.
  - When the X-Lex size estimate is reliable (`isEstimateReliable`), the size is mapped onto
    the θ_vocabulary scale as an extra observation (w 0.5), so the two stay consistent.
- **The `productive` per-concept flag** (owner decision, 8 December; not yet in
  `MasteryRule`, which still keys productive use on the category) matters for level checks
  (§4). It should land first or with PM-6.

---

## 4. Level checks on demand

### 4.1 What a level check is

A level check is a band-targeted adaptive test of about 5 minutes (`levelCheckMaxSeconds`
360). The learner opens it from Profile ("Try a level check"), or from an invitation card.
It replaces today's "Retake the level check", which re-runs the whole placement.

- **Target band** T = the floor + 1 by default. The learner may choose a higher band, at most
  2 above the floor.
- **Items** come from the assessment pool:
  - grammar items sampled across at least `levelCheckMinConceptShare` (40%) of T's counted
    grammar concepts, stratified by cluster;
  - vocabulary items from T's frequency bands;
  - 2 reading and 2 listening items at T.

  Productive items (typed choose-the-form) are included for concepts flagged `productive`.
- **Pass rule:**
  - P(θ_grammar ≥ cut_T) ≥ `levelCheckPassProbability` (0.8), and the same for vocabulary;
  - and no more than `levelCheckMaxMissedConceptShare` (0.2) of the sampled concepts missed.
  - Listening and reading are reported but do not decide the pass *(judgement)*.
- **Early stop:** the test stops as soon as the pass or fail decision holds at 0.8 either way,
  the classification stop of §2.4.

### 4.2 How it interacts with the mastery rule

- **A pass re-places; it does not certify.**
  - **A pass at T sets the floor to T + 1.** The learner has shown T's knowledge, so they now
    work on the band above ("You've shown A2; you're now on B1"). This matches what
    `certifiedLevel` does after a band is mastered.
  - Concepts of T (and of any skipped band) answered cleanly in the check become
    **provisional mastery**, verified by `seedVerificationPasses` check-ins over days, as
    placement seeds are today.
  - Concepts not sampled get the inferred head start.
  - Missed concepts become learning targets.
  - `level_up` fires with `source: level_check`.
- **The mastery rule is untouched.** A concept counts as mastered only after its verification
  check-ins and its proof (two days, recognition and recall, productive use where flagged).
  The check moves the *starting point*, exactly like placement.
- **Failing changes nothing visible.** The result reads "Not yet. Here's what to work on in
  A2" and lists the missed concepts as targets. The floor never drops (D8).
  - Missed concepts become learning targets and are fed to the planner as `provenGap`.
- **Cooldown:** `levelCheckCooldownDays` (7) per target band. A check can be stopped at any
  time and then counts as not taken.
- **Exposure:** a learner never sees the same assessment item twice within 90 days. With about
  40 items per skill per band, five checks at one band still find unseen items.
- **Paid or free:** the monetisation notes list level checks in the paid learning layer.
  Recommendation: the placement test is always free; one level check per band is free; repeats
  need the paid plan (owner decision 6).

### 4.3 Measurement consequences

A band passed by a check is a **re-placement**, not learning time. Time-to-level metrics (§5.1)
measure only `source: mastery` transitions. Check transitions are reported in their own view.
Without this split, a learner who "levels up" by passing a check on day 2 would look like the
fastest learner in the cohort.

---

## 5. Measuring that people learn

### 5.1 Metrics

| Metric | Definition | Source |
|---|---|---|
| **Starting level per skill** | μ and σ per skill and the floor band at `start_level_set`, with the path (`test`, `stealth`, `default`) | `start_level_set`, `placement_complete` |
| **Time to each next level** | From `start_level_set` (or the previous `level_up`) to `level_up{source: mastery}`, in **calendar days**, **active days** (days with a learning action) and **active minutes** (`ActivityCredit`). Per transition (A1→A2, A2→B1, …) | events |
| **Reached-level rate** | The share of a cohort that reached the next level within 4, 8, 12 and 26 weeks, as cumulative incidence with churn as a competing risk (§5.3) | derived |
| **Retention of proven items** | The share correct on **measurement probes** at 7, 30 and 90 days after proof (± 20% window), for proven concepts and for proven words separately, with the number of exposures since proof | `retention_probe_answer` |
| **Lapse rate** | Proven concepts that went back to `learning` per 100 proven, per 30 days | `mastery_lapse` |
| **Ability growth** | The change in μ per skill between re-placement snapshots, per 30 days, with the reliable-change threshold (§5.6) | `placement_complete{mode: snapshot}` |
| **Comprehension trend** | **IRT-adjusted** listening and reading θ from comprehension checks, per active week. Raw check accuracy is reported only alongside it, because it is flat by design: the flow controller targets 85% | `assessment_response` |
| **Placement accuracy** | The test band against the working band at day 14; the commit-to-day-28 change; floor-raise and refresher rates | `start_level_set`, `level_estimate` |
| **Calibration health** | Items by phase, the b SE distribution, misfit and DIF flags, exposure rates, the test's average length and duration | server tables |

**Measurement probes** *(judgement on the shares; owner decision 8)*:
- **Who gets them.** When a concept or word is proven, a random `retentionSampleShareConcepts`
  (30%) of proven concepts and `retentionSampleShareLemmas` (10%) of proven words are flagged
  `measurement`. They receive a probe at each horizon (7, 30, 90 days).
- **How they are chosen.** A probe uses a **different variant** than any used in the proof,
  recall format where one exists. It is chosen by schedule, not by need. That matters: the
  engine's own check-ins pick items it suspects are slipping, which biases any retention
  figure drawn from them.
- **Cost to the learner.** Probes are ordinary graded cards and count as evidence. They are
  capped at 1 per session and 3 per day, and they sit inside the learning share.
- **What it measures.** The engine's reviews in between are allowed. This measures *the
  product's* retention: proof plus Okiri's spacing. That is the honest thing to claim.
- **No withheld reviews.** There is no sentinel group whose reviews are withheld; that would
  trade learners' learning for a cleaner forgetting curve. FSRS is calibrated from its
  ordinary review logs instead (Settles and Meeder 2016; Ye, Su and Cao 2022).

### 5.2 Re-placement snapshots

- **What.** Every `snapshotEveryDays` (42), a "Quick progress check" card is offered. It is a
  2-minute adaptive test of 2 skills, rotating so that each skill is measured every 12
  weeks.
- **Rules.** It is optional, skippable and never repeated if skipped. It draws from the
  assessment pool, never from practice items, and never repeats items seen in the last 90
  days.
- **Two estimates per snapshot.**
  - **The snapshot-only estimate** uses the cohort's population prior, not the learner's
    working posterior. It is independent of the engine's beliefs and is what measurement
    uses.
  - **The operational update** folds the answers into the working posterior. It is what the
    engine uses.
- **Who is invited.** Everyone, so uptake itself is measured (§5.5).

### 5.3 Dashboards

Each view is split by **language**, **starting band** (the floor, and each skill's band),
**start month** (cohort), **path** (test, stealth or default), **native language**,
**heritage self-report** and **arm**. Cells under `minCohortCell` (20) learners are suppressed,
for statistical stability and for privacy.

| View | Shows |
|---|---|
| `measurement_placement` | Offer, uptake, completion and skip rates; duration and items; stop reasons; the distribution of starting bands per skill; test versus stealth |
| `measurement_placement_accuracy` | Test band against the working band at day 14; commit-to-day-28 drift; underplacement invitations and their pass rate; refresher rates for placed-high learners |
| `measurement_level_progress` | For each transition: a **Kaplan–Meier** curve of time to the next level (calendar days, active days, active minutes), with medians and 95% intervals; **cumulative incidence** with churn as a competing risk (Aalen–Johansen; Fine and Gray 1999); censoring at the data cut-off; the "at risk" count under each curve |
| `measurement_level_checks` | Attempts, passes, re-placement transitions, and the later verification rate of check seeds. A low rate means the pass rule is too lenient |
| `measurement_retention` | 7/30/90-day retention of measurement-flagged proven items by kind, language, band, proof path (lessons, feed or mixed) and exposures since proof; the lapse rate |
| `measurement_ability_growth` | Snapshot-only θ change per skill per 30 active days; the share exceeding reliable change; snapshot uptake and inverse-probability-weighted (IPW) estimates |
| `measurement_comprehension_trend` | IRT-adjusted listening and reading θ by active week since start, per starting band |
| `measurement_assessment_items` | Item calibration health: phase, SE, fit, DIF flags, exposure, retired items |

The SQL views compute counts and the event-level series. The survival curves, competing-risk
estimates and IPW weights run in a scheduled Edge Function (`measurement-report`). It writes
small summary tables the dashboard reads, because they are awkward in SQL *(judgement)*.

### 5.4 Event additions to events v2

These go in the same format as `events_v2.json`: closed required and optional properties, and
`targetLanguage` on every event.
- **New types:** `skill` = `enum:listening|reading|vocabulary|grammar|speaking|writing`.
- **Property maps** (`map<number>`) are keyed by skill name.
- **No event carries a word, a lemma id** (decision 6 still governs that), **text or audio.**

| Event | When | Required | Optional |
|---|---|---|---|
| `placement_start` | A test, level check or snapshot opens | `mode: enum:test\|level_check\|snapshot`, `entry: enum:onboarding\|profile\|feed_card\|kiri\|ask` | `selfReport: enum:new\|school\|heritage\|lived\|other\|skipped`, `canRead: enum:yes\|some\|no`, `targetBand: band` |
| `assessment_response` | Any first-attempt answer on an item with parameters (test, probe, level check, snapshot, comprehension check, library card) | `itemId: id`, `skill: skill`, `correct: boolean`, `surface: enum:test\|probe\|level_check\|snapshot\|comprehension\|card\|retention` | `latencyMs: integer`, `position: integer`, `muBefore: number`, `sdBefore: number`, `itemB: number`, `phase: enum:seed\|online\|calibrated`, `pseudoword: boolean`, `options: integer`, `testletIndex: integer` |
| `placement_complete` | A test, level check or snapshot ends (finished, stopped or skipped) | `mode`, `items: integer`, `durationMs: integer`, `stopReason: enum:confidence\|band_probability\|theta_change\|max_items\|max_time\|learner_stop\|bottom_out` | `mu: map<number>`, `sd: map<number>`, `bands: map<scalar>`, `skippedSkills: string[]`, `heritageMode: boolean`, `speakingSample: enum:none\|skipped\|scored\|failed`, `snapshotOnlyMu: map<number>` |
| `start_level_set` | The floor is committed or raised | `band: band`, `source: enum:test\|stealth\|default\|level_check`, `reason: enum:test_complete\|converged\|window_closed\|raised` | `previousBand: band`, `mu: map<number>`, `sd: map<number>`, `gradedAnswers: integer`, `daysSinceFirstOpen: integer` |
| `level_estimate` | Once a day with activity (gated like `vocab_estimate`, decision 9) | `mu: map<number>`, `sd: map<number>` | `bands: map<scalar>`, `gradedAnswersToday: integer`, `committed: boolean` |
| `level_check_result` | A level check ends with a decision | `targetBand: band`, `passed: boolean`, `pPass: number` | `conceptsSampled: integer`, `conceptsMissed: integer`, `conceptsSeeded: integer`, `items: integer`, `durationMs: integer` |
| `concept_proven` | `MasteryRule` first passes for a concept (and again after a lapse) | `conceptId: id`, `band: band`, `path: enum:lessons\|feed\|mixed` | `daysFromFirstEvidence: integer`, `seeded: boolean`, `measurement: boolean`, `reproof: boolean` |
| `word_proven` | `VocabularyModel` proof completes | `lemmaBand: integer`, `path: enum:lessons\|feed\|mixed` | `measurement: boolean`, `reproof: boolean` |
| `retention_probe_answer` | A measurement probe is answered | `kind: enum:concept\|word`, `horizon: enum:d7\|d30\|d90`, `correct: boolean`, `daysSinceProof: integer` | `conceptId: id`, `lemmaBand: integer`, `evidenceKind: enum:recognition\|recall\|production`, `exposuresSinceProof: integer` |
| `mastery_lapse` | A proven concept goes back to `learning` | `conceptId: id`, `band: band`, `daysSinceProof: integer` | `trigger: enum:review\|check_in\|scene\|speaking\|typed` |
| `probe_shown` | A probe card is shown (the answer comes as `assessment_response{surface: probe}`) | `itemId: id`, `skill: skill` | `expectedP: number`, `varianceReduction: number`, `committed: boolean` |

**Changes to existing events:**
- `level_up` gains `source: enum:mastery|level_check|placement`, `fromBand: band`,
  `daysSinceStart: integer`, `activeDaysSinceStart: integer` and `curriculumVersion: integer`.
- `level_up` is fired by the store for `source: mastery` only when `certifiedLevel` rises.
- Common optional properties gain `curriculumVersion` (integer). Concept maps change as
  content is authored (A1 grew to 52 concepts), so a level's definition must be traceable in
  every result.

**Backend:**
- `events_v2_catalog.ts` (runtime copy) and `events_validation.ts` get the new names and the
  `skill` type.
- Migration `0017_learning_measurement.sql` adds:
  - `assessment_item_params` (the item calibration state; service-only);
  - `learner_start` (one row per user and language, from `start_level_set`; own-row RLS for
    sync);
  - the views of §5.3;
  - pg_cron jobs for the online calibration roll-up and the weekly refit trigger.

### 5.5 Guardrails against fooling ourselves

| Trap | How it would fool us here | Guardrail |
|---|---|---|
| **Survivorship** | Only learners who keep going reach A2, so "the median time to A2 among those who reached it" looks great whatever the engine does | Cohorts are defined at `start_level_set` (intention to treat). Kaplan–Meier with censoring, plus cumulative incidence that treats churn (14 days inactive) as a **competing risk**. Always publish the at-risk counts and the share who churned. Never report "among those who reached it" alone |
| **Self-selection** | Learners who take the test, opt into snapshots or take level checks are more motivated. Comparing test-takers to "figure it out" learners compares people, not paths | Analyses by path are labelled descriptive. Snapshot growth is weighted by the inverse probability of taking the snapshot, modelled on start band, activity and language (Little and Rubin 2019). Causal statements come only from randomised comparisons (§5.7) |
| **Regression to the mean** | A learner who underperformed on a bad placement day "improves" on any later measure, so gains from the lowest scorers are inflated (Barnett, van der Pols and Dobson 2005) | Use the **posterior** (shrunk) estimate, never raw scores. Measure test–retest error: a random 5% of test-takers are offered a second snapshot within 48 hours *(owner decision 10)*. Report gains against the **reliable change index** (Jacobson and Truax 1991). FE-1 gate P9 checks that a no-learning retest shows no gain |
| **Teaching to the test** | If measurement items are also practice items, "growth" is item memory | Assessment items live in their own pool (`status = 'assessment'`), are never served as practice, and are never repeated to a learner within 90 days. Measurement probes use a different variant from the proof |
| **Circular metrics** | "Levels gained" is defined by Okiri's own mastery rule, which an engine change could loosen | Time to level is never the sole outcome of an experiment. The **snapshot θ**, measured on held-out calibrated items, is the primary outcome for engine changes (§5.7). `curriculumVersion` and the mastery-rule constants are logged, so a definition change shows up as a break in the series |
| **Flat-by-design metrics** | The 85% flow target keeps raw accuracy constant as learners improve, so "accuracy is flat" says nothing | Trends use IRT-adjusted ability, never raw accuracy |
| **Cohort drift** | Later cohorts get more content and a better engine; pooling across months hides both | Always split by start month. Compare like with like (same `curriculumVersion` and arm) |
| **Small numbers and many cuts** | Many cells × many metrics will produce chance "findings" | Show confidence intervals. Suppress cells under 20. Pre-register an experiment's primary outcome. Hold-out findings from the dashboard are hypotheses until replicated |
| **Placement-defined starts** | A floor placed conservatively low makes "time to the next level" look fast | Report time to level by start path, and the share of learners whose first `level_up` came within 14 days, which flags floors that were too low |

### 5.6 Reliability and the reliable-change threshold

- From the 48-hour retest sample, estimate each skill's test–retest SD of the snapshot-only
  estimate, s_e.
- A learner's gain counts as real when Δμ > 1.96·√2·s_e.
- **Arithmetic:** with s_e ≈ 0.4 logits, the threshold is about 1.1 logits, more than one
  band.
- Individual snapshot gains will therefore rarely count as reliable. **Cohort averages** are
  the meaningful unit, and are what the dashboard reports *(judgement; learner-facing copy
  never shows snapshot numbers)*.

### 5.7 Experiments for engine changes

FE-19 already provides `hash(install_id, experiment) mod 100` assignment, remote config and a
permanent 5% holdout on *media personalisation*. For **learning outcomes**:

- **Learner-level A/B.**
  - Assignment at account creation, stratified by language and starting band, with
    intention-to-treat analysis.
  - **Primary outcome** (pre-registered per experiment): the snapshot-only θ gain on
    grammar + vocabulary at day 42, or 30-day retention on measurement probes for
    scheduler-type changes.
  - **Secondary:** time to next level (log-rank) and day-7 and day-28 return (guardrails).
  - **Variance reduction:** CUPED, with the starting μ as the pre-period covariate (Deng, Xu,
    Kohavi and Walker 2013; Kohavi, Tang and Xu 2020).
  - **Power (arithmetic).** Detecting 0.2 SD with 80% power at α = 0.05 needs
    2·(1.96 + 0.84)²/0.2² ≈ 392 learners per arm. With a CUPED correlation of 0.7, the
    variance falls by 1 − 0.49, to about 200 per arm. Fewer than a few hundred learners per
    arm sees only large effects, consistent with the build plan's beta note.
- **Within-learner item-level randomisation** for scheduling and review changes. Each newly
  proven item is randomly assigned schedule A or B, and 30-day retention is compared within
  the learner.
  - Each learner is their own control, so power is far higher. This is the micro-randomised
    trial design (Klasnja et al. 2015).
  - It suits changes such as FSRS parameters, check-in intervals and refresher policy.
- **No permanent learning holdout.** Withholding adaptive teaching from 5% of learners
  indefinitely costs them real learning. Time-boxed A/Bs plus the existing media holdout are
  enough *(judgement; owner decision 11)*.
- **The FE-1 simulation runs before any arm ships,** as today.

### 5.8 What can honestly be claimed publicly

**Preconditions for any outcome claim:**
- at least 200 learners in the cohort cell;
- a pre-defined analysis;
- the definitions published alongside;
- the data cut-off stated.

**Before using CEFR names without qualification:** an **external linking study** for that
language, following the Council of Europe's Manual for relating examinations to the CEFR
(2009).
- At least 100 learners take an external CEFR-aligned test within a week of an Okiri snapshot.
- Report exact and adjacent agreement and Cohen's κ.
- Until then, say "Okiri's A2, built on the CEFR A2 descriptors" *(judgement; cost in owner
  decision 12)*.

| Acceptable form (once the data support it) | Not acceptable |
|---|---|
| "Learners who started French at A1 between January and June 2027 and practised on at least 4 days a week reached Okiri A2, with every A2 skill proven on two different days, in a median of N weeks (n = 412; a quarter did it within M weeks). 31% of all starters practised that often." | "Reach A2 in N weeks", which implies everyone, or a guarantee |
| "Of the words learners proved, 82% were still answered correctly 30 days later (measurement sample, n = 9,300 probes)." | "Learners remember 82% of what they learn", which drops the sample and the definition |
| "Learners' listening, measured on short adaptive checks, rose by about one CEFR band over 3 months on average." | Any "you understood 92%"-style claim (owner rule), or a comparison with another app without a head-to-head study |
| Descriptive figures by start path ("learners who took the placement test…") | Causal claims from non-randomised comparisons ("the placement test makes you learn faster") |

**Why these limits.**
- Advertising rules require objective claims to be substantiated at the time they are made:
  the FTC's 1984 Policy Statement Regarding Advertising Substantiation in the US, and the CAP
  Code, rule 3.7, in the UK. This is not legal advice; a lawyer should read any outcome claim
  before it is published.
- Industry practice is instructive. Duolingo's efficacy work measured learners on external
  ACTFL-rated tests and was published in a journal (Jiang, Rollinson, Plonsky, Gustafson and
  Pajak 2021). Even so, it was co-authored by company staff and should be read with that in
  mind.
- **Benchmarks.** A sanity range for time to level is Cambridge English's guided learning
  hours guidance, about 180–200 cumulative hours to A2 and 350–400 to B1 for English
  [K, unverified]. Okiri's active-minutes metric makes the comparison possible. It is not a
  target.

---

## 6. Work packages

**Conventions** are the same as the FE plan.
- Device code is pure where possible and tested in the Linux harness
  (`ios/tools/linuxbuild/run.sh`). New engine files must be added to
  `ios/tools/linuxbuild/engine-files.txt`.
- Backend code is tested with the node shim and the local Postgres check.
- Every constant lives in one new `Tuning` block: `MARK: Placement and progress measurement
  (PM)`.
- Sizes: S ≤ 2 days, M 3–5 days, L 6–10 days.

### PM-0. Contracts (S, 2 days)

- **What it covers.** The skill taxonomy, the `assessment_item` JSON schema in `lesson_contract.ts`, the 11 events
  and the `level_up` additions in `events_v2.json` (both fixture copies),
  `events_v2_catalog.ts` and `events_validation.ts`, and the `curriculumVersion` common
  property. Also the `Tuning` MARK block, holding the constants below.
- **Tests:**
  - fixtures validate;
  - the catalogue drift test;
  - no event property carries text, a word or a lemma id (an extension of the FE-2 allowlist
    test);
  - `TelemetryCatalog` names are a subset of the fixture.
- **Depends on:** FE-0 and FE-3 (landed).

### PM-1. `Services/AbilityModel.swift` (M, 4 days)

- **What it does.** Pure. Holds the per-skill Gaussian belief: μ, Σ, priors by self-report and
  heritage mode, the moment-matched logistic update with a guessing floor, tempered weights,
  process noise, band probabilities against per-language cuts, Fisher information and
  expected variance reduction, `θ_general`, and a grid-EAP reference implementation.
- **Store glue.** A new `AppStore` MARK block holds persistence keyed by language
  (`LanguageKeyed`) and cloud snapshot fields. It replaces the θ update in `recordReview`;
  `abilityTheta` becomes derived.
- **Tests:**
  - the ADF update matches grid EAP within 0.05 logits over 10,000 random response sequences;
  - correlated borrowing has the right sign and size;
  - variance never increases on an observation;
  - process noise grows variance linearly;
  - a weight-0 observation is a no-op;
  - non-taps cannot reach the model (an API-level test);
  - a repeated item is rejected as ability evidence;
  - band probabilities sum to 1;
  - existing `ConceptSelector` level tests pass on the derived θ.
- **Depends on:** PM-0.

### PM-2. `Services/AdaptiveTest.swift` (M, 5 days)

- **What it does.** Pure. The CAT engine: blocks, maximum-information selection with
  randomesque top-K and exposure caps, content balancing, testlet rules, stop rules
  (SE, band probability, Δθ, caps, time), skip and stop handling, and heritage mode. Its
  result is a `PlacementProfile`, which maps onto today's `PlacementResult` seeding through
  §2.7.
- **Transition.** `PlacementEngine` stays behind a flag until FE-1 gate P1 passes in French,
  then is removed with its hand bank (owner decision 14).
- **Tests:**
  - a seeded replay;
  - stop on each criterion;
  - never above `testMaxSeconds` with the item-time model;
  - skipping a block leaves that skill at its prior;
  - the yes/no false-alarm correction;
  - a seeded item counts at half weight;
  - the floor rule is conservative (both skills at 0.7);
  - port the relevant `PlacementFlowTests` assertions: the false beginner is not a true
    beginner, seeds are provisional, missed items seed real content, and a retake only raises.
- **Depends on:** PM-1 and PM-3 (the bank format; tests use a synthetic bank).

### PM-3. Assessment item pool and calibration (backend, L, 8 days)

- **Migration.** `0017_learning_measurement.sql`, part 1: `assessment_item_params` (item id,
  language, skill, type, a, b, b_var, phase, n, exposure, infit, outfit, DIF flags,
  `status`), plus `lesson_library.type` gaining `assessment_item` and `status` gaining
  `assessment`.
- **Generation and checks.** `_shared/assessment_items.ts` and an `assessment_starter` job:
  - generation per language and band from the concept map, the lexicon, the clip pool and the
    originals;
  - the pseudoword generator;
  - the blind-solve and passage-independence checks;
  - the LLTM-style feature prior for b.
- **Serving.** `assessment-items` Edge Function: serves a language's item slice with
  parameters to the device, cached for 24 hours.
- **Calibration.**
  - `_shared/item_calibration.ts`: the online Glicko-style item update from
    `assessment_response`, applied by the `events` function or an hourly roll-up.
  - The weekly batch: 2PL marginal MAP with anchors, fit statistics, Mantel–Haenszel and
    logistic DIF, drift, and clone-and-retire.
- **Tests:**
  - parameter recovery on simulated responses: RMSE of b ≤ 0.3 after 200 responses from a
    ±0.8 seed error;
  - anchors hold the scale;
  - DIF detects a planted biased item and does not flag a planted real ability difference;
  - pseudoword rejection of real words on a fixture lexicon;
  - assessment items never appear in `lesson_candidates` for practice.
- **Depends on:** PM-0, FE-5, FE-7, wave-2 lesson library and originals.
- **Content cost:** one starter pool per launch language (§2.6), generated and judged.

### PM-4. Placement test UI (device UI, M, 5 days)

- **What it covers.** Rewrite `AssessmentView`: blocks, the clip player window, audio
  vocabulary in heritage mode, the speaking sample via the speaking engine's recorder,
  "Skip this part" and "Start learning", the results profile (bands only), and the new
  `PlacementChoiceView` copy ("We already have an idea: around A2…").
- **Testing.** Not harness-testable. Copy lives in `AppEntry`/`HomeCopy` pure helpers with
  tests (no percentages, no "you were placed too high").
- **Depends on:** PM-2.

### PM-5. Continuous placement and probes (device, L, 7 days)

- **New files.**
  - `Services/EvidenceMapper.swift` (pure): the table in §3.2, from every answer and feed
    event to a skill observation with weight.
  - `Services/CalibrationProbes.swift` (pure): probe candidates from the pool, the
    expected-success window, spacing.
- **`LearningSlotPlanner` changes.** A new `.probe` kind and an `LV` term, `feedLVCalibration`.
- **Store changes.**
  - The calibration window and commit logic; "Finding your level" state in
    `ProfileSummary` and `LearnHome`.
  - `placeAsDeclaredBeginner` is replaced by `startCalibration`.
  - Guest evidence counts from first open.
  - Underplacement invitations.
- **Tests:**
  - the commit fires on probability, on the window and on test completion;
  - the floor is never lowered after commit;
  - "Finding your level" shows no band;
  - probes never back to back, never after a miss while easing, and within the dose cap;
  - media share is unchanged (G1);
  - a weight table test pins every source, including taps capped at 3 per card and
    non-taps at 0.
- **Depends on:** PM-1, PM-3, FE-12, FE-6.

### PM-6. Level checks (device, M, 4 days)

- **New file.** `Services/LevelCheck.swift` (pure): band-targeted item plan, pass rule,
  classification stop.
- **Store glue.** Re-placement seeding (provisional, inferred, missed), cooldown, 90-day item
  exposure, `level_check_result` and `level_up{source: level_check}`. Profile and invitation
  entry points.
- **Tests:**
  - a pass sets the floor to T + 1 and seeds provisionally (never verified mastery);
  - a fail changes nothing visible;
  - the cooldown;
  - no repeated items within 90 days;
  - `MasteryRule.isMastered` is false for check seeds until their check-ins pass;
  - productive-flagged concepts get a productive item.
- **Depends on:** PM-2, PM-5; the per-concept `productive` flag (owner decision of 8 December)
  in `MasteryRule`.

### PM-7. Retention probes and snapshots (device, M, 4 days)

- **New file.** `Services/MeasurementSampler.swift` (pure): seeded selection of measurement
  items at proof time, horizon windows, a variant different from the proof, caps per session
  and per day. Snapshot scheduling and the snapshot-only estimate (the population prior).
- **Changes elsewhere.**
  - `LearningSlotPlanner` serves due measurement probes as `.reviewStack`-like
    fixed-schedule cards.
  - `concept_proven`, `word_proven`, `mastery_lapse` and `retention_probe_answer` events.
- **Tests:**
  - the sampling share and its seed stability;
  - a probe never uses a proof variant;
  - horizon windows;
  - caps;
  - the snapshot-only estimate ignores the working posterior;
  - the 48-hour retest sample.
- **Depends on:** PM-1, PM-3.

### PM-8. Measurement backend and dashboard (backend, L, 6 days)

- **Migration.** `0017_learning_measurement.sql`, part 2: `learner_start`, the §5.3 views and
  cell suppression.
- **Report job.** `measurement-report` scheduled function: Kaplan–Meier, Aalen–Johansen,
  IPW, reliable change, and summary tables.
- **Tests:**
  - Kaplan–Meier and cumulative incidence against hand-computed fixtures;
  - suppression under 20;
  - the views on a fixture dataset;
  - `level_up` time to level counts `source: mastery` only.
- **Depends on:** PM-0, FE-3, PM-5 to PM-7 for data.

### PM-9. FE-1 simulation: per-skill truth and the P gates (test target, M, 5 days)

- **`SyntheticViewer` changes.**
  - A hidden true θ per skill, growing with practice, with forgetting on items.
  - New archetypes:
    - (11) heritage: listening B2, speaking B1, reading A1, grammar A2;
    - (12) false beginner who chooses "figure it out" (true B1);
    - (13) over-confident test-taker (true A2, lucky on the test);
    - (14) churner, who stops after a week.
  - An item-time model for test durations.
- **`SimAssessmentPool`.** Synthetic items with true and seed parameters.
- **Gates (added to `FeedSimulationTests`, test constants, not `Tuning`):**

| Gate | Assertion |
|---|---|
| P1 placement accuracy | Floor band = true band for ≥ 65% of seeds and within one band for ≥ 95%; per-skill band within one for ≥ 90%; median duration ≤ 4 min; never above 5 min |
| P2 stealth convergence | "Figure it out" learners commit within ≤ 25 graded answers (median) and ≤ 3 sessions for ≥ 80% of seeds; the committed floor = the true band for ≥ 70% |
| P3 probe dose | Probes ≤ 50% of learning cards while calibrating; never back to back; session success stays in 0.80–0.90; media share G1 holds |
| P4 heritage fairness | The heritage archetype's reported listening ≥ reading + 2 bands; its floor comes from grammar and vocabulary, not from listening |
| P5 no demotion | The displayed level never decreases in any run (a hard assertion) |
| P6 level check | The false pass rate ≤ 5% for learners one band below the target; the true pass rate ≥ 80% at or above it |
| P7 survivorship | On a cohort with a known true time to level and 40% churn, Kaplan–Meier and cumulative incidence recover the truth within 10%; a naive "among those who reached it" estimate is shown to be biased, and the test asserts the bias |
| P8 calibration | From ±0.8 seed error, item b RMSE ≤ 0.3 after 200 simulated responses; DIF flags a planted biased item |
| P9 regression to the mean | A no-learning retest within 48 sim-hours shows a mean gain of 0 ± 0.05 logits; the posterior gain of the bottom decile is not significantly above 0 |
| P10 `xx` language | Placement runs with a generic pool, skips listening when the language has no clips, and still commits a floor; no crash |

- **Gate status.** P1–P10 carry `expectedToFailUntil: PM-n` markers, following the FE-1
  convention.
- **Depends on:** FE-1; it starts with PM-1.

### PM-10. Learning-outcome experiments (backend and device, M, 3 days)

- **What it covers.**
  - FE-19 additions: stratified assignment at account creation, and an `outcome` field on
    `experiments` (the primary metric and analysis date, fixed before start).
  - CUPED analysis in `measurement-report`.
  - The item-level randomiser in `MeasurementSampler` for scheduler experiments.
- **Tests:**
  - deterministic stratified assignment;
  - CUPED reduces variance on a fixture with a known correlation;
  - item-level arms are balanced within a learner.
- **Depends on:** FE-19, PM-7, PM-8.

### PM-11. Claims report (S, 2 days)

- **What it covers.** A quarterly, reproducible report per language from the summary tables.
  It checks the precondition rules of §5.8, fills the approved claim templates, attaches the
  definitions, cohort, n and intervals, and lists what may *not* be claimed yet.
- **Tests:** template filling refuses cells under 200 and non-randomised causal phrasing.
- **Depends on:** PM-8.

### Dependency graph and sizes

```
PM-0 ─┬─► PM-1 ─┬─► PM-2 ─► PM-4 (UI)
      │         ├─► PM-5 ─► PM-6
      │         └─► PM-7 ─┐
      ├─► PM-3 ───────────┤ (PM-2/5/6/7 read its items)
      └─► PM-8 ◄──────────┘ ─► PM-10, PM-11
PM-9 runs alongside from PM-1 and gates each merge.
External: FE-5 (lexicon), FE-6 (vocabulary model), FE-7 (pool), FE-12 (planner), FE-19
(experiments), wave-2 library and originals, speaking engine SE-5/SE-6 (speaking sample),
the `productive` flag (PM-6).
```

**Total:** about 51 engineering days (PM-0 2, PM-1 4, PM-2 5, PM-3 8, PM-4 5, PM-5 7, PM-6 4,
PM-7 4, PM-8 6, PM-9 5, PM-10 3, PM-11 2). Content and operations sit on top: one starter
assessment pool per launch language, and the external linking study when the owner funds it.

### `Tuning` constants (`MARK: Placement and progress measurement (PM)`)

| Constant | Value | Meaning |
|---|---|---|
| `abilityPriorSD` | 1.5 | Prior SD per skill with no self-report |
| `abilityPriorCorrelation` | 0.6 | Prior correlation between skills |
| `abilityHeritageOralLiterateCorrelation` | 0.3 | Oral–literate correlation in heritage mode |
| `abilityProcessNoisePerDay` | 0.004 | Variance added per calendar day (SD ≈ 0.63 after 100 days) |
| `itemDefaultDiscrimination` | 1.0 | a for uncalibrated items |
| `testTargetSE` | 0.45 | Block stop: posterior SD |
| `testStopBandProbability` | 0.8 | Block stop: modal band probability |
| `testThetaChangeStop` | 0.05 | Block stop: Δμ over the last two items |
| `testMaxSeconds` | 300 | Hard stop, excluding speaking |
| `testMaxItemsPerBlock` | 24 / 8 / 4 / 4 | Vocabulary / grammar / reading / listening caps |
| `testRandomesqueTopK` | 5 | Exposure control |
| `testItemExposureMax` | 0.25 | Skip items over this exposure |
| `testSeedItemShareMax` | 0.2 | Seed items allowed in a test |
| `testletInfoDiscount` | 0.7 | Weight of a second question on one stimulus |
| `speakingSampleSeconds` | 30 | Length of the speaking sample |
| `speakingSampleWeight` | 0.3 | Weight on the speaking skill |
| `heritageDetectBandGap` | 1.5 | Listening above reading that switches heritage mode on |
| `floorProbability` | 0.7 | Floor rule (both grammar and vocabulary) |
| `evidenceWeight*` | §3.2 table | Per source (graded 1.0, scene 0.5, speaking 0.3, self-report 0.2, chip 0.2, tap 0.1, fast skip 0.05, subtitle 0.05) |
| `wordTapEvidenceMaxPerCard` | 3 | Taps that count per card |
| `fastSkipEvidenceSessions` | 3 | Sessions in which fast skips count |
| `feedLVCalibration` | 0.6 | Planner value scale for probes |
| `probeMaxShareOfLearningSlots` | 0.5 | Dose while calibrating |
| `probeTargetSuccessLow` / `High` | 0.65 / 0.85 | Predicted-success window |
| `probeMinCardsBetween` | 4 | Spacing |
| `calibrationWindowDays` | 7 | Latest commit |
| `startLevelCommitProbability` | 0.75 | Commit when the floor band is this sure |
| `underplacementOfferProbability` | 0.9 | Invite a level check |
| `underplacementMinAnswers` | 30 | … with at least this much evidence |
| `underplacementOfferCooldownDays` | 14 | Per band |
| `levelCheckMaxSeconds` | 360 | Hard stop |
| `levelCheckPassProbability` | 0.8 | Pass rule |
| `levelCheckMinConceptShare` | 0.4 | Concepts sampled |
| `levelCheckMaxMissedConceptShare` | 0.2 | Pass rule |
| `levelCheckCooldownDays` | 7 | Per target band |
| `assessmentItemRepeatDays` | 90 | No repeat within this window |
| `retentionHorizonsDays` | [7, 30, 90] | Measurement probe horizons |
| `retentionWindowShare` | 0.2 | ± window around each horizon |
| `retentionSampleShareConcepts` / `Lemmas` | 0.3 / 0.1 | Measurement samples |
| `retentionProbesPerSessionMax` / `PerDayMax` | 1 / 3 | Caps |
| `snapshotEveryDays` | 42 | Re-placement cadence |
| `snapshotMaxSeconds` | 120 | Snapshot length |
| `snapshotSkillsPerSnapshot` | 2 | Rotation |
| `retestSampleShare` | 0.05 | 48-hour reliability sample |

**Backend `CONFIG.assessment`:** `calibrationMinResponses` 150, `seedPriorSD` 0.8,
`fitBounds` [0.7, 1.3], `difFlagLogits` 0.64, `driftFlagLogits` 0.3, `minCohortCell` 20,
`churnInactiveDays` 14, `claimMinCell` 200. Per-language, per-skill cut points live in
`CONFIG.languages[code].cuts`, set at launch by the anchor procedure in §2.6.

---

## 7. Decisions for the owner

The recommendation is in parentheses.

1. **Show a per-skill profile** on the results screen and in Profile ("Your skills"), as bands
   with no numbers. (Yes. It replaces the category-mastery bars, which conflate practice with
   level.)
2. **One optional "How do you know <language>?" question** at the start of the test, including
   "family/heritage". It sets only the prior and heritage mode. (Yes.)
3. **Before the starting level is committed,** show "Finding your level" (option B) rather than
   a provisional level that might later move (option A). (B: it is the only way to adjust a
   stealth start without ever showing a drop.)
4. **The floor rule:** grammar and vocabulary both at ≥ 70% probability, with listening and
   reading steering media only. (Yes; it errs low on purpose.)
5. **Placed-too-high learners:** should "foundations to refresh", the concepts below the floor
   with tested evidence against them, be required before the next level-up? (Yes, tested
   evidence only, never inferred concepts.)
6. **Level checks and the paywall:** the placement test is always free; one level check per
   band is free; repeats are paid. (Yes. Placement is the pre-commitment stage.)
7. **Speaking sample format:** a free 30-second answer at low weight, or elicited imitation
   (repeat sentences). (Free answer: it feeds the speaking engine and feels less like an exam.)
8. **Retention measurement:** fixed-schedule probes on 30% of proven concepts and 10% of proven
   words, with no review withheld from anyone. (Yes.)
9. **Telemetry:** a daily `level_estimate` (per-skill μ and σ, no words), like `vocab_estimate`
   under decision 6. (Yes.)
10. **Re-placement snapshots** every 6 weeks, optional, 2 minutes. Plus a 48-hour retest offered
    to 5% of test-takers to measure reliability. (Yes.)
11. **Experiments:** time-boxed learner-level A/Bs and within-learner item randomisation, and
    **no** permanent learning holdout. (Yes.)
12. **External linking study** per language before using CEFR names without qualification in
    marketing: about 100 learners take an external CEFR-aligned test. It needs a budget for test
    fees or incentives. (Yes for French and Spanish first; "Okiri A2" wording until then.)
13. **Pseudowords for low-resource languages** (Lingala, Haitian Creole). Use them only once
    the lexicon's coverage is high enough; otherwise use meaning-recognition vocabulary items.
    (Yes.)
14. **Retire the staircase** (`PlacementEngine` and the French hand bank) once FE-1 gate P1
    passes in French. (Yes. Its tests are ported to PM-2.)
15. **Dashboard cell suppression** under 20 learners, and public claims only from cells of 200
    or more. (Yes.)
16. **Calibration starts at first open,** before the account, using guest answers. (Yes. It
    is what lets the post-account choice say "we already have an idea".)

---

## 8. Sources

**Item response theory and adaptive testing**
- Lord, F. M. (1980). *Applications of Item Response Theory to Practical Testing Problems*.
  Erlbaum. [K]
- Fischer, G. H. (1973). The linear logistic test model as an instrument in educational
  research. *Acta Psychologica*, 37(6), 359–374. [K]
- Owen, R. J. (1975). A Bayesian sequential procedure for quantal response in the context of
  adaptive mental testing. *JASA*, 70, 351–356. [K]
- Bock, R. D., and Mislevy, R. J. (1982). Adaptive EAP estimation of ability in a
  microcomputer environment. *Applied Psychological Measurement*, 6(4), 431–444. [K]
- Kingsbury, G. G., and Zara, A. R. (1989). Procedures for selecting items for computerized
  adaptive tests. *Applied Measurement in Education*, 2(4), 359–375. [K]
- Eggen, T. J. H. M. (1999). Item selection in adaptive testing with the sequential
  probability ratio test. *Applied Psychological Measurement*, 23(3), 249–261. [K]
- Wainer, H., et al. (2000). *Computerized Adaptive Testing: A Primer* (2nd ed.). Erlbaum. [K]
- Wainer, H., Bradlow, E. T., and Wang, X. (2007). *Testlet Response Theory and Its
  Applications*. Cambridge University Press. [K]
- van der Linden, W. J., and Glas, C. A. W. (Eds.) (2010). *Elements of Adaptive Testing*.
  Springer. [K]
- Ban, J.-C., Hanson, B. A., Wang, T., Yi, Q., and Harris, D. J. (2001). A comparative study
  of on-line pretest item-calibration/scaling methods in computerized adaptive testing.
  *Journal of Educational Measurement*, 38(3), 191–212. [V]
- Babcock, B., and Weiss, D. J. (2012). Termination criteria in computerized adaptive tests:
  Do variable-length CATs provide efficient and effective measurement? *Journal of
  Computerized Adaptive Testing*, 1(1), doi:10.7333/1212-0101001. [V: DOI and rule confirmed
  through citing sources; the full text was not read]
- Mitzel, H. C., Lewis, D. M., Patz, R. J., and Green, D. R. (2001). The bookmark procedure.
  In G. J. Cizek (Ed.), *Setting Performance Standards*. Erlbaum. [K]
- Holland, P. W., and Thayer, D. T. (1988). Differential item performance and the
  Mantel–Haenszel procedure. In H. Wainer and H. I. Braun (Eds.), *Test Validity*. Erlbaum.
  [K]
- Zumbo, B. D. (1999). *A Handbook on the Theory and Methods of Differential Item Functioning
  (DIF)*. Department of National Defence, Ottawa. [K]

**Elo, Glicko and Bayesian online estimation**
- Glickman, M. E. (1999). Parameter estimation in large dynamic paired comparison experiments.
  *Applied Statistics*, 48(3), 377–394. [K]
- Minka, T. P. (2001). *A family of algorithms for approximate Bayesian inference*. PhD
  thesis, MIT. [K]
- Herbrich, R., Minka, T., and Graepel, T. (2007). TrueSkill: A Bayesian skill rating system.
  *NIPS 19*. [K]
- Klinkenberg, S., Straatemeier, M., and van der Maas, H. L. J. (2011). Computer adaptive
  practice of Maths ability using a new item response model for on the fly ability and
  difficulty estimation. *Computers and Education*, 57(2), 1813–1824. [V]
- Pelánek, R. (2016). Applications of the Elo rating system in adaptive educational systems.
  *Computers and Education*, 98, 169–179. [K]

**Language assessment**
- Settles, B., LaFlair, G. T., and Hagiwara, M. (2020). Machine learning–driven language
  assessment. *TACL*, 8, 247–263, doi:10.1162/tacl_a_00310. [V]
- Meara, P., and Buxton, B. (1987). An alternative to multiple choice vocabulary tests.
  *Language Testing*, 4(2), 142–154. [K]
- Huibregtse, I., Admiraal, W., and Meara, P. (2002). Scores on a yes–no vocabulary test:
  correction for guessing and response style. *Language Testing*, 19(3), 227–245. [K]
- Meara, P., and Milton, J. (2003). *X_Lex: The Swansea Levels Test*. Express. [K]; Milton
  and Alexiou (2009), as cited in `curriculum-map.md`.
- Lemhöfer, K., and Broersma, M. (2012). Introducing LexTALE. *Behavior Research Methods*, 44,
  325–343. [K; cited as the source of LexTALE by Brysbaert 2013, which was checked]
- Brysbaert, M. (2013). Lextale_FR: A fast, free, and efficient test to measure language
  proficiency in French. *Psychologica Belgica*, 53(1), 23–37, doi:10.5334/pb-53-1-23. [V]
- Yan, X., Maeda, Y., Lv, J., and Ginther, A. (2016). Elicited imitation as a measure of second
  language proficiency: A narrative review and meta-analysis. *Language Testing*, 33(4),
  497–528. [V]
- Housen, A., and Kuiken, F. (2009). Complexity, accuracy, and fluency in second language
  acquisition. *Applied Linguistics*, 30(4), 461–473. [K]
- Jiang, X., Rollinson, J., Plonsky, L., Gustafson, E., and Pajak, B. (2021). Evaluating the
  reading and listening outcomes of beginning-level Duolingo courses. *Foreign Language
  Annals*, 54(4), 974–1002. [V; company co-authors]

**Stealth assessment and evidence-centred design**
- Shute, V. J. (2011). Stealth assessment in computer-based games to support learning. In
  S. Tobias and J. D. Fletcher (Eds.), *Computer Games and Instruction* (pp. 503–524).
  Information Age. [K]
- Shute, V. J., and Ventura, M. (2013). *Stealth Assessment: Measuring and Supporting Learning
  in Video Games*. MIT Press. [K]
- Mislevy, R. J., Steinberg, L. S., and Almond, R. G. (2003). On the structure of educational
  assessments. *Measurement: Interdisciplinary Research and Perspectives*, 1(1), 3–62. [K]
- Corbett, A. T., and Anderson, J. R. (1994). Knowledge tracing. *User Modeling and
  User-Adapted Interaction*, 4, 253–278. [K]

**The CEFR**
- Council of Europe (2001). *Common European Framework of Reference for Languages: Learning,
  Teaching, Assessment*. Cambridge University Press. [K]
- Council of Europe (2020). *CEFR Companion Volume*. Strasbourg. [K; the source of
  `docs/curriculum/can-do.md`]
- Council of Europe (2009). *Relating Language Examinations to the CEFR: A Manual*.
  Strasbourg. [K]
- North, B. (2000). *The Development of a Common Framework Scale of Language Proficiency*.
  Peter Lang. [K]

**Heritage speakers**
- Polinsky, M., and Kagan, O. (2007). Heritage languages: In the "wild" and in the classroom.
  *Language and Linguistics Compass*, 1(5), 368–395. [K]
- Carreira, M., and Kagan, O. (2011). The results of the National Heritage Language Survey.
  *Foreign Language Annals*, 44(1), 40–64. [V: bibliographic details; its specific findings
  were not read]
- Montrul, S. (2016). *The Acquisition of Heritage Languages*. Cambridge University Press. [K]

**Memory and retention**
- Cepeda, N. J., et al. (2006). Distributed practice in verbal recall tasks. *Psychological
  Bulletin*, 132(3), 354–380. [K]
- Settles, B., and Meeder, B. (2016). A trainable spaced repetition model for language
  learning. *ACL 2016*. [K]
- Ye, J., Su, J., and Cao, Y. (2022). A stochastic shortest path algorithm for optimizing
  spaced repetition scheduling. *KDD 2022*. [K; the FSRS lineage]
- Wilson, R. C., et al. (2019). The eighty five percent rule for optimal learning. *Nature
  Communications*, 10, 4646. [K; already adopted in pass 3]

**Measurement, experiments and claims**
- Kaplan, E. L., and Meier, P. (1958). Nonparametric estimation from incomplete observations.
  *JASA*, 53, 457–481. [K]
- Fine, J. P., and Gray, R. J. (1999). A proportional hazards model for the subdistribution of
  a competing risk. *JASA*, 94, 496–509. [K]
- Little, R. J. A., and Rubin, D. B. (2019). *Statistical Analysis with Missing Data* (3rd
  ed.). Wiley. [K]
- Barnett, A. G., van der Pols, J. C., and Dobson, A. J. (2005). Regression to the mean: what
  it is and how to deal with it. *International Journal of Epidemiology*, 34(1), 215–220. [K]
- Jacobson, N. S., and Truax, P. (1991). Clinical significance: A statistical approach to
  defining meaningful change in psychotherapy research. *Journal of Consulting and Clinical
  Psychology*, 59(1), 12–19. [K]
- Deng, A., Xu, Y., Kohavi, R., and Walker, T. (2013). Improving the sensitivity of online
  controlled experiments by utilizing pre-experiment data. *WSDM 2013*. [K]
- Kohavi, R., Tang, D., and Xu, Y. (2020). *Trustworthy Online Controlled Experiments*.
  Cambridge University Press. [K]
- Klasnja, P., et al. (2015). Microrandomized trials: An experimental design for developing
  just-in-time adaptive interventions. *Health Psychology*, 34(S), 1220–1228. [K]
- US Federal Trade Commission (1984). *Policy Statement Regarding Advertising
  Substantiation*. [K]
- UK Committee of Advertising Practice. *CAP Code*, rule 3.7 (substantiation). [K]
- Cambridge English. *Guided learning hours* guidance. [K, unverified figures]

**Okiri sources read for this design**
- `docs/redesign-pass3-notes.md` (all "Decided" sections, especially 8 December, night);
  `docs/redesign-pass2-spec.md`.
- `docs/curriculum-map.md`, `docs/curriculum/can-do.md`, `README.md`, `ht.md` and `ln.md`
  (heritage notes, recognition-only concepts); `docs/lingala-pilot.md` §7.
- `docs/vocabulary-frequency-plan.md` §3.2 and §3.7.
- `docs/feed-engine-build-plan.md`:
  - §2.8 and §2.14;
  - FE-1, FE-3, FE-6, FE-18 and FE-19;
  - §4, §5;
  - appendices A.4 and A.6, and the FE-1 baseline.
- `docs/speaking-engine-design.md` §3.1.
- **Code:**
  - `ios/FluentFrenchIOS/Services/`: `AssessmentService.swift`, `LevelProgress.swift`,
    `MasteryRule.swift`, `ConceptSelector.swift`, `VocabularyModel.swift`, `Tuning.swift`,
    `LearningSlotPlanner.swift`, `SpeakEvidence.swift`, `SceneJudge.swift` and
    `FoundationContentLoader.swift`.
  - `ios/FluentFrenchIOS/State/AppStore.swift`: `recordReview`, `applyPlacement`, placement
    choice and level floor.
  - `ios/FluentFrenchIOS/Models/Concept.swift`.
  - `ios/FluentFrenchIOSTests/PlacementFlowTests.swift`.
- **Backend:**
  - `backend/supabase/functions/tests/fixtures/events_v2.json`;
  - `backend/migrations/0004_measurement_events.sql`, `0008_feed_measurement.sql` and
    `0016_lesson_library.sql`.
