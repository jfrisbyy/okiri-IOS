# Beginner feed inventory evidence

The development comparison uses S02 base `afa50e60b05dcd5faec4ba48a87944b529af0527`, the ordinary French personal `FeedModel` loader and scorer, seed 1 for the true-beginner archetype with a 50% known-word probability at rank 60, and three sessions of up to 40 cards. It pins smart search on, reverse videos off, effective Store Mode off for the TestFlight configuration, and per-swipe recomposition to the product tuning. The synthetic clock starts at `EngineFixtures.now`. The test records the ordered candidate responses before inspecting them.

The original arm uses ordinary development-cohort stock. The available arm adds a 24-card A1 short edition with deterministic token profiles and ordinary ranker inputs. The empty arm uses the same lineup and operational metadata as the original and replaces each video script with rare lemma ranks. The available condition changes inventory while holding scorer configuration, starting profile, seed, clock, and loader fixed. Later feedback and requests can diverge when the chosen cards change. The empty arm checks that the first response retains its ordinary IDs while supplying zero videos in the learner’s comfort or easy bands.

Day-one pool coverage uses a separate fresh viewer to classify videos in the initial response. That classification reaches the report only. The optimistic comfort ceiling is the smaller of the count of comfort candidates and the count of observed video slots. A second ceiling includes easier cards. The test reconstructs an ordered witness after the feed run. It walks the initial response in order, takes the first strict-comfort video per creator, and stops at the observed video slot count. The test validates supply membership, unique IDs, distinct creators, and strict comfort for each entry at the frozen viewer state. It prints the ordered IDs and the number of represented domains. The witness covers creator uniqueness and first-response lexical coverage. Full composition constraints, later availability, the downstream G17b flow gate, and learning are separate measurements. The flow numerator and denominator come from the model's actual outcomes on shown cards. Learning outcomes require later unaided observations.

The development and holdout catalogues split by whole synthetic creators and outlets. All entries from a source, including its rewritten editions, remain on the same side. Filtering retains the original catalogue order and stable IDs. The grouping test checks metadata without scoring either arm. The development sensitivity above uses only the development cohort and seed 1. It is separate from the sealed evaluator.

S06 inventory reference `0d190555` defines the active starter-media read contract. Live beginner supply needs a reviewed canonical source and exact edition, approved media and cues, valid rights and audience grants, and an active nonwithdrawn revision. The 24 synthetic Shorts exercise the loader. Reviewed live stock and source permission require separate evidence.

## Development observations

| Supply | Initial videos | Comfort / easy / stretch / ineligible | Comfort shown | Optimistic comfort ceiling | Distinct-creator comfort slots | Session flow successes | Mean session flow |
| --- | ---: | --- | ---: | ---: | ---: | --- | ---: |
| Original | 148 | 76 / 2 / 58 / 12 | 13/28 | 28/28 | 28/28 | 26/36, 26/37, 22/36 | 67.87% |
| Available edition | 132 | 80 / 2 / 44 / 6 | 15/24 | 24/24 | 24/24 | 28/41, 23/30, 22/35 | 69.27% |
| Empty easy inventory | 148 | 0 / 0 / 0 / 148 | 0/8 | 0/8 | 0/8 | 15/36, 26/39, 22/37 | 55.93% |

The augmented catalogue returned all 24 edition videos in the initial response and showed two in the first session. The initial response is smaller because the ordinary loader and source quotas selected a different mixture. Its 1.40-percentage-point higher session flow mean remains below the 75% gate floor. In the original response there were enough comfort candidates from distinct creators to cover every observed video slot under the creator-only constraint. The empty arm returned the original initial IDs and had a nonempty feed with no comfortable video shown. These outcomes leave both candidate selection and actual reviewed inventory relevant to the beginner gate.

## Reproduce

```sh
HARNESS_IMAGE=docker.io/library/swift:6.2-noble ios/tools/linuxbuild/run.sh --jobs 2 --scratch-path /tmp/okiri-build --filter BeginnerInventoryTests
```

Swift 6.2 Docker passed both `developmentInventorySensitivityKeepsTheOrdinaryScorer` and `sourceGroupedPartitionsPreserveOrderAndStableIdentity`. The measured run used the shared debug cache against a worktree based on `afa50e60`; the scorer was in its ordinary control mode. No held-out cohort was scored.
