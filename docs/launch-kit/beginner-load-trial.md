# True beginners and unfamiliar words in French

**13 December 2026 · Keep the existing ranking.** Shorter, simpler videos reduced difficult lookups in aggregate. Only two of six trial runs reached the 75–95% success band. The simulated learner acquired fewer words in five of six comparisons. All three comparisons on creators reserved for evaluation lost words.

## What we tested

The regular 40-card gate is unchanged. Its true beginner averaged 65.7% success over three sessions (22/34, 21/35, 21/29). The difficulty trace attributed 17 of 19 video failures to at least three lookups. We tested whether the ranker could recognize videos with fewer unfamiliar word types. The ranker sees its usual vocabulary estimates and content profiles. The synthetic viewer's actual knowledge is used only to evaluate outcomes.

The [paired experiment](../../ios/OkiriTests/FeedSim/BeginnerLoadReplayTests.swift) uses the French sports beginner and seeds 151, 271 and 409 for three days. Creators whose indices are multiples of five form a separate evaluation set. The trial sets `weightLoad = 3`, `loadBudget = 0.02`, `loadFreeTypes = 12` and `loadSlope = 0.25` on each session's model. The control uses the app defaults. Both use the existing scorer, learning rules and interaction path. Replaying the control responses isolates ranking from changes in later retrieval. This cannot measure a full production feedback loop.

In the initial 40-card experiment all three evaluations on reserved creators requested an extra page on day three in the trial only. The exact replay guard rejected those comparisons. The three development comparisons did replay exactly, averaging 68.5% → 73.9% success. All three lost words. We shortened the comparison to the first 20 cards of each session for **both** partitions and kept the guard. The shorter analysis is exploratory. The original gate still uses 40 cards and the full catalogue.

## Matched first 20 cards per session

Each cell shows control → trial. The success measure averages each session's success fraction. A card can produce zero or multiple outcomes. Comfort is measured against the viewer's actual knowledge. The lookup column counts videos with at least three taps over all video impressions. Words are cumulative simulated words learned by day three.

| Creator group and seed | Success | Comfortable | Heavy lookups | Words |
| --- | ---: | ---: | ---: | ---: |
| Development 151 | 61.8% → 79.1% | 48.7% → 58.3% | 12/39 → 2/36 | 26 → 15 |
| Development 271 | 72.4% → 72.0% | 66.7% → 72.2% | 7/39 → 3/36 | 26 → 16 |
| Development 409 | 68.8% → 69.6% | 55.3% → 80.0% | 8/38 → 7/35 | 24 → 26 |
| Reserved 151 | 67.4% → 70.6% | 61.1% → 71.4% | 8/36 → 9/35 | 28 → 20 |
| Reserved 271 | 66.8% → 75.9% | 69.4% → 75.8% | 6/36 → 2/33 | 24 → 22 |
| Reserved 409 | 72.9% → 64.3% | 59.5% → 64.7% | 6/37 → 5/34 | 23 → 20 |

Across six equally weighted runs, success rose from 68.3% to 71.9%, comfort rose from 60.1% to 70.4%, fast skips fell from 20.3% to 16.8% and words learned fell from 25.2 to 19.8. The videos averaged 105 versus 83 tokens. Heavy lookups fell from 47/225 to 28/209. Success on the reserved creators improved only from 69.0% to 70.3%. Seed 409 there also showed a below-floor impression. These are small synthetic samples.

Next, inspect the dated regional A1 inventory for short videos that repeat useful words. Compare learner-specific difficulty estimates with observed comprehension and delayed recall. Use fresh creators and seeds for the next evaluation. Preserve the full gate and separately measure the retrieval changes on long sessions.

## Reproduce

Run the simulation in isolation because the population-prior experiments change process-wide settings. The command requires a Swift 6.2 Docker image. Set `HARNESS_IMAGE` to its local name if needed.

```bash
OKIRI_BEGINNER_LOAD_TRIAL=1 bash ios/tools/linuxbuild/run.sh --jobs 4 --filter BeginnerLoadReplayTests
```

Read the 12 `BEGINNER_LOAD` lines from the harness log. They report partition and seed, arm, three daily fractions, mean success, comfort, below-floor share, minimum media share, taste recall from session three, fast skips, words, mean video tokens, heavy lookups, video count, creator repeats within four and success band. Passing the test means both arms received identical ordered pages and produced measurable sessions. Read the final column for each quality result.
