# First French feed experiment

> **Integration note (24-hour push, 9 Dec 2026).** Per this decision, the feed line keeps the shipping scorer: the opt-in `BeginnerDifficultyPolicy` / `BeginnerCoverageEvidence` product hooks and the paired evaluator that needs them were **not** merged. This document, the holdout tables, the inventory and baseline diagnostics, and the generic simulator changes they use are kept as research. The full experiment stays on `codex/okiri-20261209/beginner-feed`.

**Decision: retain the shipping scorer.** The opt-in two-word coverage correction missed the 75–95% G17b band in all six fresh beginner evaluations. It changed daily outcome counts in one case. The corrected release run at `bd6635caf3050fef15271e86496ebb24f5e31007` passed all 19 verification tests in 9 suites, including initial-evidence and identical-supply checks for all 33 pairs. The original and corrected runs produced identical non-timing outcome fields for every pair. [All paired results](beginner-feed-holdouts.tsv)

## Inputs and population

The independent branch starts at S02 `afa50e60b05dcd5faec4ba48a87944b529af0527`. Its three-day French FE-1 replay with seed 1 is the historical control. S01 `500458ed33a74362ac493e7cdcace086b7cb72df` provides the lesson-side first-attempt audit. S06 `0d19055578be35a8f4bad5be8c12d103cec221ca` defines the active source, exact edition and grant boundary. Both were inspected at their published pins. The shipped S06 registry at that pin has zero registered target packs. The simulated catalogue supplies no evidence about the stock or rights of a live provider.

A pair starts with the same seed, target, placement, vocabulary, taste and synthetic clock. The candidate replays the control's ordered responses through the normal loader. A changed ordering can produce different later answers, seen lists and interests. Read-only, same-state comparisons separately measure what the two rankers do given identical observations. The evaluator alone has access to simulated knowledge when measuring coverage. The simulated learner can use its own knowledge to answer or watch. Neither arm is given that knowledge for estimation.

## Candidate

The app default remains `.control`. The opt-in `.gradedCoverage` arm works in a Personal French A1 Foundation feed without provisional placement seeds. It starts in the **insufficient evidence** state for every frequency band. The initial ranker continues to use the ordinary estimate. The legacy word record retains outcomes and proof days, but cannot certify the provenance of all historical answers. The experiment collects a bounded sample inside the current feed model and discards it when the model ends.

Eligible observations come from the first submission on an existing, currently shown review of a stamped target word that was introduced on an earlier day. A recognition choice has half the weight of typed recall. Typed submissions require a hint-free translation prompt and an exact answer or an outright miss. The candidate skips same-day word evidence (including identified lookups), pack introductions, duplicate words, retries, lenient typed successes and stale target activations. The app's ordinary grade still applies. An anonymous subtitle tap contains no word identity and supplies no sample. The application can observe assistance in its own review path. It cannot rule out someone using an external aid.

Two distinct sampled words in the **same** frequency band enable a small downward correction for unseen words in that band. With response `y` in {0, 1}, weight `w` in {0.5, 1}, and the control's type-level band estimate `p`, add `clamp(sum(w * (y - p)) / (8 + sum(w)), -0.08, 0)` to its running-text probability, floored at zero. Only the first pair per band is retained. The eight-prior-weight shrinkage and eight-point cap limit extrapolation from a selected review sample. The residual is used only for ranking. Tracked word probabilities, proven words, CEFR, requests, exercise schedules, grade mapping and mastery rules retain their existing inputs. The next unlocked recompose or full compose can use the new estimate. Neither uncertainty nor a missing easy item filters out otherwise available cards.

## Prospective evaluation

Seeds 1–4 have already been inspected in the published experiment. Seed 1 and the development source partition are available for development. This trial seals three fresh learner seeds with SHA-256 `1486b6ea144e90f1e54f7c71afddf7aec526e706bdced81ca95c1e7f4ecfc3dc` before scoring. The grouped holdout takes whole creators and news outlets whose stable index is divisible by five, including all editions and rewritten items from each. The other sources form the development cohort. The historical full inventory contains both groups and is explicitly a previously seen source mix.

Use the original G17b and G17 rule, the mean of session success fractions, in the inclusive 75–95% band. Report each day's numerator and denominator. Preserve every fresh beginner result and all nine placed profiles. Evaluate each trajectory for drops from its paired control in mean and daily flow (5 percentage points), comfort/below-floor share (2 points), mean top-three interest recall (5 points) and worst-day interest recall (10 points). Require the existing 6-node diversity floor and a minimum within one node of control, no extra close creator repeats, creator Gini at most 0.50 and within +0.05 of control, and the existing minimum media share. Compare delayed typed word recall accuracy and the number of opportunities. An empty recall denominator leaves that comparison unproven. The pooled diagnostic recall accuracy margin is 5 points. No material tradeoff is acceptable for adoption. The release performance limits are 5 ms for composing 200 candidates and 8 ms for median main-actor swipe recomposition. Report cold preparation and p90 separately.

An efficacy failure is a result. The replay continues through later profiles. Input mismatches, invalid evidence or missing measurement must remain visible. Ranker adoption requires every fresh beginner case and all required gates. A simulator can show a selection effect. Real understanding requires an independent comprehension observation. Retention requires a later unaided observation.

## Replay and audit trail

The candidate source was frozen at `68666bfdae6ecba613f048fc6f2118a3920ac510`. The evaluator, thresholds and grouped source split were frozen together at `90b1fba33ba37b03d45c91d6c4290d9dc266d242`. The three synthetic learner seeds were revealed in `a3050259d0c3df744ab50de7e0c22f05c40a5b59`. The holdout verifies the hash of those bytes at runtime. The first release evaluation used `700937859ffd38833d3fc18559d9f986ae723245` on Swift 6.2.4 for x86_64 Linux, image `swift@sha256:27e5cc21c07d96c69772d5ac5051c96fbb5c0ea4732ffcc598f173d8a29e4670`. The additional whole-page equal-evidence fixture is at `c73b1be5fe2a0c0491a7f9a7c8f29d4a82d191c4`.

Run from a clean copy of the published branch with Docker. The temporary marker opts into all 33 holdout pairs. Without it the ordinary suite skips the long holdout. The TSV lines are emitted by the evaluator itself. Timing columns vary by machine and load.

```sh
(
  set -eu
  marker=ios/OkiriTests/Fixtures/beginner-holdout-enable.txt
  touch "$marker"
  trap 'rm -f "$marker"' EXIT
  HARNESS_IMAGE=docker.io/library/swift:6.2-noble bash ios/tools/linuxbuild/run.sh \
    --jobs 2 --scratch-path /tmp/okiri-build -c release --no-parallel \
    --filter 'BeginnerDifficultyEvaluationTests|BeginnerCoverageReviewTests|BeginnerCoverageEvidenceTests|BeginnerInventoryTests|BeginnerBaselineDiagnosticTests|BeginnerPairedBatchRankingTests|FeedRecomposeBudget|beginnerSeedOneDifficultyTrace|assistedRecognitionLeavesDayTwoRecallOwedAndIndependentRecallClearsIt'
)
# Use the log path printed by run.sh.
# sed -n 's/^BEGINNER_TSV //p' path/to/log.txt > holdouts.tsv
```

## What the development runs distinguish

- **Supply.** The historical first page had 85 strict-comfort videos among 150. On the development-only sources the evaluator constructed a 28-video strict-comfort sequence with 28 different creators across 12 domains. The actual learner saw 13 comfort videos in those 28 slots. Adding 24 synthetic A1 shorts lifted mean flow from 67.87% to 69.27%. Replacing all video scripts with rare words left the first response IDs intact, reduced the attainable comfortable-video count to zero and gave 55.93% flow. The upper bound describes this frozen initial vocabulary and candidate response. Later correct answers have a separate denominator. [Inventory comparison](beginner-feed-inventory.md)
- **Recognition.** The pinned first page had 78 true positives, 64 false positives, 7 false negatives and 1 true negative in the common comfort window. Coverage was optimistic by 9.25 percentage points on average. The development cohort's natural three-day trajectory collected at most 0, 2 and 2 qualified words per session. Its pairs did not lower the estimate before a displayed video. Both arms recorded 26/36, 26/37 and 22/36, averaging 67.87%. [Initial-page diagnostics](beginner-feed-baseline-diagnostics.md)
- **Ranking with equal evidence.** The whole-page fixture submits a choice miss and a typed recall miss on two prior-day, band-1 words through the visible review card. It gives both rankers the same post-answer state, clock, slot plan, seed and whole ordered response. The synthetic loader returned 172 media items on its 150-item starter request. Lowering untracked band-1 probability from 0.8699 to 0.7899 changed all 172 scores, moved 168 positions in the unconstrained score ordering, and changed 11 of 12 positions in the composed page. Four items remained in both top twelves. Against the fixture viewer, mean absolute coverage error increased from 4.25 to 6.90 percentage points. The forced miss pair is a sensitivity check and cannot estimate the frequency of such pairs in learners.
- **Interaction.** Of 21 video flow failures in the historical trajectory, 19 crossed the three-lookup threshold and 15 of those were on completed videos. Eleven of the fifteen completed clips were genuinely in this viewer's comfort window. The simulator draws lookups from unknown word types and exposure. Both curiosity and a need for help fit a counted lookup. Separate graded cards contributed 11 successes and 5 failures. The experiment preserves these outcomes.

## Initial verification failure

The first release evaluation completed all 33 paired runs. Two placed rows failed the predeclared equality check on the learners' complete initial records. Those rows are excluded from accepted evidence for that run. The held-out-source `b2Eclectic` case at seed 2421349466 recorded 42/44, 33/35 and 29/31 in both arms. The held-out-source `b1NewsJunkie` case at seed 2653264142 recorded 36/38, 42/45 and 28/34 in both arms. Matching output fractions alone did not qualify either pair. The 31 other pairs, including all six beginner evaluations, passed the structural check. The shipping regression replay at `c73b1be5fe2a0c0491a7f9a7c8f29d4a82d191c4` passed 138 tests across 14 suites on the Swift 6.2.4 Linux debug runner.

For each affected profile exactly one gap differed in its generated identifier, creation date, due date and FSRS state. The vocabulary snapshot, taste, concept records and gap counts agreed. The repair pins generated IDs and new missed-card clock fields before either simulated store applies its placement result. It preserves existing content IDs, probe decisions, substantive grading and FSRS coefficients. Both cases then passed full initial-state equality in the setup-only check. The test harness repair is `bd6635caf3050fef15271e86496ebb24f5e31007`. The scorer, cohorts, seeds and evaluation thresholds are byte-identical to the frozen experiment in the replay. [First-run invalid rows](beginner-feed-holdout-invalid-inputs.tsv)

## Fresh beginners

All six paired beginner comparisons passed the complete initial-evidence and ordered-response checks on both release runs. Values are successes divided by all graded and flow outcomes. The mean gives each day equal weight, as G17b requires.

| Source cohort | Learner seed | Control, days 1–3 | Candidate, days 1–3 | Control mean | Candidate mean |
| --- | ---: | --- | --- | ---: | ---: |
| Previously seen mix | 1320861184 | 26/35, 24/39, 29/38 | 26/35, 24/39, 29/38 | 70.71% | 70.71% |
| Previously seen mix | 2421349466 | 26/40, 24/32, 22/35 | 26/40, 24/32, 22/35 | 67.62% | 67.62% |
| Previously seen mix | 2653264142 | 24/32, 27/40, 27/37 | 24/32, 27/40, 27/37 | 71.82% | 71.82% |
| Held-out sources | 1320861184 | 20/34, 24/35, 31/39 | 20/34, 24/35, 31/39 | 68.96% | 68.96% |
| Held-out sources | 2421349466 | 24/34, 27/40, 23/32 | 24/34, 27/40, 21/27 | 69.99% | 71.96% |
| Held-out sources | 2653264142 | 24/35, 21/32, 27/35 | 24/35, 21/32, 27/35 | 70.45% | 70.45% |

The mean and between-seed sample standard deviation on the previously seen source mix were 70.05% and 2.18 points in both arms. For held-out sources, control averaged 69.80% (SD 0.76 points) and the candidate averaged 70.45% (SD 1.50 points). The lowest learner mean was 67.62% for seed 2421349466 on the previously seen mix. The lowest day was 20/34 (58.82%) for seed 1320861184 on held-out sources. Three fresh learners limit any inference about population variation.

The estimate changed before displayed videos in only two of the six beginner cases, both for seed 2421349466 on day three. On held-out sources, the apparent gain on that day went from 23/32 to 21/27: fewer successes and fewer total outcomes. Its true comfort share fell from 73.13% over 67 videos to 72.06% over 68, and day-three top-interest recall went from 3.45% to zero. All six cases stayed within the preregistered relative taste and diversity margins. The simulated recall diagnostic recorded 2/11 successful attempts from 15 offered cards per arm on the previously seen mix, and 2/12 from 14 offered per arm on held-out sources. The measure counts typed recall cards and grouped reviews containing a typed prompt. A grouped review counts as correct only when every answered question is correct. These small card-level counts cannot establish learner retention.

## Placed profiles and performance

All nine placed archetypes ran on all three fresh seeds against the held-out sources. Control and candidate both met G17 in 25 of 27 cases. On seed 1320861184, the eclectic B2 profile reached 95.48% (35/38, 37/38, 32/33), above the upper limit, and the impatient skipper reached 66.79% (15/22, 19/29, 20/30), below the lower limit. The other 25 rows were in band. The arms had identical daily flow, interest recall, diagnostic recall and topic diversity for each placed pair. The per-day values, exclusions, support, score changes and timing appear in the [33-pair receipt](beginner-feed-holdouts.tsv).

On the corrected Swift 6.2.4 Linux release run, the fixed 200-item page took 2.006 ms with control and 2.083 ms with the adjusted vocabulary at the warm median, both within 5 ms. The first composition with a fresh vocabulary cache took 5.932 ms and 5.522 ms respectively. The normal release G13 proxy recorded 2.07 ms. The development beginner's candidate swipe median was 3.451 ms over 31 swipes, within 8 ms. Its p90 was 28.636 ms. That one-day benchmark had no qualified pair. Across all six fresh beginner rows, which include cases with active corrections, the candidate swipe medians ranged from 2.122 to 4.870 ms. These are Linux measurements. Release compilation emitted the existing actor-initializer warning in the test-only `ScopedFixtureFeedTransport`.

## External learner check

A reviewed French beginner inventory with canonical source and edition IDs, permitted cue windows and valid grants would allow the same first-page coverage audit on approved items. The learner-research owner would also need consenting beginners' first-session observations linked to those editions, an independent comprehension response and a later unaided recall or transfer response. For clips that were completed with three lookups, compare comprehension and later recall with matched completed clips in the same difficulty and topic range. An optional report of why the word was opened provides direct evidence about intent. Aggregate outcomes without recording the learner's lookup text. This linked check can distinguish an unhelpful ranking, an over-sensitive interaction threshold and actual difficulty with the words. The evidence here comes from the synthetic study.
