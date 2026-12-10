# Engine v3 study: the lab

Evaluation tooling for `docs/engine-v3-design.md`. Nothing here ships. Python 3 with numpy; no other dependency.

| File | What it is | Run |
|---|---|---|
| `world.py` | The FE-1 test world in Python (catalogue, ten viewer archetypes, the behaviour model), ported from `ios/OkiriTests/FeedSim/SyntheticCatalogue.swift` and `SyntheticViewer.swift`. Study extensions are off by default. | imported |
| `engine.py` | A port of the feed's decision path (value model, taste, comprehensibility, composer, session, candidate double) in three states: **A** main today, **B** main + F2's phase B fixes, **C** B + the launch upgrades. Each upgrade is a switch in `Upgrades`. | imported |
| `feedlab.py` | Runs viewers through a week of feed and prints the audit's feed goldens and the new launch goldens for A, B and C. | `python3 feedlab.py`, `--ablate`, `--world fe1`, `--items 300`, `--store-mode`, `--population` |
| `levellab.py` | Time to the right level: F2's ability rule (ported line for line) with and without a level check. | `python3 levellab.py` |
| `ktlab.py` | Which predictor of "will this answer be right" is best calibrated with no logs, and what other learners' logs add. | `python3 ktlab.py` |
| `scorecards/` | The outputs behind the design document's tables. | |

The real-engine half of the measurement is Swift: `ios/OkiriTests/EngineEval/EvalLaunchFeedTests.swift` computes the launch goldens on the real `FeedModel`, and the audit's five suites compute the original 46.

## What the lab is and is not

- It is a **mechanism lab**. A, B and C run in the same world with the same viewers and seeds, so a difference between columns comes from the engine state. The design document compares columns.
- It is **not the shipped engine**. It leaves out learning cards, follows, music appetite, the profile layer, the first-open starter stage and news rewriting, and it approximates the flow controller. Absolute values differ from the Swift harness; where both measure a golden, the document prints both.
- The world is **made of assumptions**. The default `launch` world adds three things FE-1's does not have, each stated in `feedlab.py` (`WORLDS`): wrong topic tags on a share of items, a part of taste that cuts across topics, and a session mood. `--world fe1` removes them all.
- **Launch means no population statistics.** By default the server double knows nothing about item quality (`Conditions.server_knows_quality = False`). The Swift simulation's double sorts trending by true quality, which is the world *after* users exist; `--population` reproduces that.
- One viewer-week is noisy. Tables use six seeds times six viewers; a difference under about 0.15 in a lift, or 0.03 in a share, is inside the noise.

## Adding an upgrade

Add a field to `Upgrades`, guard the new behaviour with it in `engine.py`, add it to `STATE_C` only after `feedlab.py --only B+<name>` shows a gain outside the noise, and record the result (kept or dropped) in the design document's backlog.
