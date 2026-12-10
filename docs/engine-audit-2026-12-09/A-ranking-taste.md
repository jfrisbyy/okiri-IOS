# A: Ranking and taste audit (branch claude/p24-engine)

Scope: candidate selection, ranking, preference and dislike learning, pattern detection, exploration and repetition. The repo was only read; nothing in it was edited. All line numbers refer to `ios/Okiri/...` unless a path says otherwise.

To get the numbers in this report, I copied the taste-v2 write and read math into `ios/tools/engine-eval/ports/taste.py`, line for line from `FeedTaste.learn`, `TasteNodeEvidence.value` and `FeedTopicSpread.backOff`. It uses one kind, a two-level tree and no time decay. The engagement value figures V(a) come from `FeedScorer.predict` and `engagement` with the Short priors:

| a (combined taste) | V |
|---|---|
| −0.6 | −0.48 |
| −0.19 | −0.02 |
| 0 | 0.20 |
| 0.15 | 0.37 |
| 0.4 | 0.65 |
| 0.62 | 0.90 |

## Reference trace: one like, one completion, one skip (cold start, Short, 0.4 neutral)

- **Like on X** (leaf X, parent D):
  - X gets sum +0.30 with 0 impressions; D gets +0.15.
  - `kindTotals` becomes sum 0.30, weight 0.
- **Completion on X** (f = 1.0):
  - topic = 0.3 × (1 − 0.4) = 0.18.
  - The mean is 0, because the kind weight is 0, so net = 0.18.
  - X: sum 0.48, weight 1. D: sum 0.24, weight 0.5.
  - v(X) = 3 × 0.48 / 3 = 0.48. v(D) = 3 × 0.24 / 2.5 = 0.288.
  - Back-off read of X = 0.48 + 0.5 × 0.288 = **0.62**. A sibling Y reads **0.14**. The dwell baseline moves to 0.46.
  - The bandit gets α = 2: one from the like, one from the completion.
- **Fast skip on Y:**
  - meanDelta = 0.48 / 1 = 0.48, so net = −0.10 − 0.48 = −0.58.
  - Y = **−0.61** and X drops to **0.455**, because D is now −0.05.

  The skip moves the feed more than the like and the completion together (see A1).

---

## Findings

### A1: The centring mean is fixed when evidence is written and includes like, save, share, "not interested" and replay deltas, so the results depend on the order of events and are badly skewed early on

**Severity:** HIGH. **Status:** CONFIRMED.

**Evidence** (`Models/FeedTaste.swift`):
- Lines 567–572:
  ```
  let impression: Double = Self.dwellFraction(signal) == nil ? 0 : 1
  if (effect.topic != 0 || impression > 0) && !nodes.isEmpty {
      let net = effect.topic - impression * meanDelta(f.kind, now: now)
      for t in nodes { applyNode(delta: net * t.w, impressions: impression * t.w, ...) }
      kindTotals[f.kind] = (...).adding(effect.topic, impressions: impression, now: now)
  ```
- Lines 416–419: `meanDelta` returns `totals.sum / totals.weight`.
- Line 425: `nodeValue` uses `value(mean: 0)`, so the mean subtracted when the evidence was written is never corrected later.

**Mechanism:**
- Every signal adds its topic delta to `kindTotals.sum`, but only dwell and skip signals add impressions. This includes like (+0.3), save (+0.25), share (+0.5), replay (+0.3 per loop), opening the full item (+0.2), follow (+0.5) and "not interested" (−0.5).
- The mean per impression therefore jumps after any rare strong signal.
- Each impression subtracts whatever the mean is at that moment, and that subtraction is never revisited.

**Failure scenarios** (from the replica):

| Scenario | Result |
|---|---|
| Like and complete X, then 10 neutral watches (f = 0.4, the learner's own baseline) on Y0–Y9 | Y0 = **−0.59**, Y4 = −0.19, Y9 = −0.14, X = 0.39. A neutral view reads almost like a fast skip. |
| The same events with X last | Y0 to Y9 = **+0.045** each, X = 0.50 |
| One neutral watch, then a skip and "not interested" on N, then neutral watches on Y and Z | Y = **+0.41**, Z = +0.27. Control without the "not interested": Y = 0.08. Saying "not interested" to one topic makes the next topics shown look liked: V for Y goes from about 0.27 to about 0.66. |
| A learner who finishes everything (12 nodes, all f = 1.0) | The first node shown is **+0.154**; later ones are −0.04 to −0.08. The scripted first-session opener domain gets a lasting head start. |

In steady state, after hundreds of impressions, these shifts shrink. They are worst in sessions 1 and 2, which is exactly where G4's "cards 1–15" is measured.

**Tests:** none. `TasteV2Tests` checks only single-signal writes. G4·FE-9 measures aggregate recall only, and its simulated learners like, save and say "not interested" at low rates, which hides the effect.

**Golden expectation:**
- **Order invariance:** a simulated learner gives the same set of (item, signal) events in two random orders, with no decay. Every node's `longTermBackOff` must agree within **0.05** between the two orders.
- **Neutral after "not interested":** a learner with a flat true taste gives "not interested" on node N, then watches 10 cards on other nodes at exactly their dwell baseline. Every one of those nodes must stay within **±0.05**.

**Fix direction:** compute the kind mean from impression deltas only, or keep raw sums per node and subtract the current kind mean when reading (`value(mean:)` already takes a mean parameter).

---

### A2: Passive auto-loops count as rewatches worth a like each, and the watched fraction is taken over the whole Short, so the duration of a video decides taste

**Severity:** HIGH. **Status:** CONFIRMED.

**Evidence:**
- `Services/FeedModel.swift` lines 1306–1312:
  ```
  if item.kind.isVideo, let length = item.playWindow?.duration, length > 0, let watchedSeconds, ...
      loops += max(0, Int((watchedSeconds / length) - Tuning.tasteRewatchCountsFrom))
  if loops > 0 { record(.rewatched(loops: loops), for: item, now: now) }
  ```
- `Models/FeedTaste.swift` lines 274–281: a replay gives topic `0.3 × n`, creator `0.15 × n`, format +0.05, α = 1 and engagement = 1.
- `Services/Tuning.swift` line 1072: "Seconds before the player's own end a Short or clip loops back". Playback loops automatically.
- `Services/FeedPlayback.swift` lines 106–123: the watch meter keeps adding forward steps after each loop.
- `Models/FeedItem.swift` line 587: `if video.isShort { return ClipWindow(start: 0, end: Double(video.durationSeconds)) }`. Shorts can run up to 180 s (`feedShortMaxSeconds`).
- The spec (design §7.1) says "Completed (≥ 80%) **or** rewatched: α += 1, +watched". The code gives α = 2 plus an extra +0.3 topic per loop.

**Failure scenarios** (same 35 s of attention, no interaction):

| Video | Watched fraction | Loops | Node read |
|---|---|---|---|
| 15 s Short | 1.0 | 1 | **0.62** |
| 60 s Short | 0.58 | 0 | **0.07** |

- That is about a 9× difference for equal attention, and the 15 s Short gets α = 2 against 0.
- A 180 s Short watched for 60 s has f = 0.33, which is below neutral, so it gets a negative topic delta and no α.
- A learner who leaves a 15 s Short looping while reading its subtitles or looking up words (common in a language app) for 45 s gets 2 loops: +0.6 topic, creator +0.3 and a completion. That is stronger than a like plus a save.

**Tests:** none. `FeedSimulationRun.content` sets `watched = reaction.fraction * play`, which never exceeds the window, so loops never happen in the simulation. No test covers duration fairness.

**Golden expectation:**
- **Duration fairness:** a learner with the same true interest in every topic watches each card for a fixed T = 30 s, across windows of 15, 30, 60 and 120 s. The spread of the learned node values must be at most **0.10**.
- **Idle loop cap:** a card left looping with no interaction must never produce more topic delta than one completion (**≤ 0.18**) or more than α = 1.

---

### A3: Two "not interested" taps, or four skips and one tap, mute a whole level-1 domain permanently

**Severity:** HIGH. **Status:** CONFIRMED.

**Evidence** (`Models/FeedTaste.swift` unless noted):
- Lines 517–523:
  ```
  adjust(item.topic, by: Tuning.feedTasteNotInterestedDelta)          // −0.5
  if affinity(for: item.topic) <= Tuning.feedTasteTopicMuteThreshold { // −0.9
      notInterestedTopics.insert(item.topic)
  ```
- Line 399: `allows` rejects every card whose topic is in `notInterestedTopics`.
- `Services/TasteSnapshot.swift` lines 90 and 162: a muted domain is dropped from the bandit samples and sent as `blockedTopics` (also `Services/PoolFeedService.swift` line 361).
- Only `reset()` (line 645) ever removes a muted topic. No view does, and there is no decay.
- The level-1 accumulator also:
  - takes the full −0.1 for every fast skip, ignoring the ×0.3 factor for cards above the learner's level (lines 507–508);
  - ignores read, share, replay and follow signals (lines 529–533);
  - never decays.

**Failure scenarios:**
- **New learner:** says "not interested" to two boxing clips. Sports becomes −1.0 and is muted. Football, which they would love, is never shown again, never explored, and the server is told to block all of sports. A followed sports channel's items are filtered too, because `allows` checks the topic before anything else.
- **Beginner:** fast-skips four sports clips that are too hard, then says "not interested" once. Sports reaches −0.9 and is muted, even though taste v2 counted those skips at 0.3 for difficulty.
- **News reader:** reads 30 politics articles fully (level-1 change: 0, because reads are ignored), skips 4 headlines fast (−0.4), then says "not interested" once. Politics news is gone for good.

The design's own mechanism for "not interested" is narrower: it marks the item's level-2 nodes for 30 days with a near-block term (`markNotInterested`, β_near).

**Tests:** `FeedEngineTests.notInterestedTurnsDownTheCreatorAndEventuallyTheTopic` (line 211) asserts the mute. The test enshrines this behaviour rather than catching it.

**Golden expectation:**
- **Scope of a dislike:** a learner with true taste football +0.8 and boxing −0.8 says "not interested" to 2 boxing cards. Over the next 7 simulated days:
  - the football share must stay at least 80% of the pre-tap share;
  - boxing (the level-2 node) must stay below 5% for at least 30 days;
  - no level-1 domain may appear in `blockedTopics` without an explicit mute action.
- **Recovery:** after 60 days and with renewed positive football engagement, sports must be eligible again.

---

### A4: "Not interested" on one news article or video blocks the outlet or channel for good

**Severity:** MEDIUM-HIGH. **Status:** CONFIRMED.

**Evidence:**
- `Models/FeedTaste.swift` lines 518–519: `if !creator.isEmpty && item.source.platform != .okiri { notInterestedCreators.insert(creator) }`.
- Line 400: `allows` rejects any card from those creators. Only reset clears the set.
- `Services/PoolFeedService.swift` line 216: `groupKey: credit.map { "outlet:\($0.outletId)" }`. A news card's creator key is its whole outlet.
- No kind check exists. The tap means "this story or topic", but the engine reads it as "never this outlet".

**Failure scenario:** the news catalogue has a handful of outlets per language. "Not interested" on one sports story from Le Monde removes every Le Monde article on every topic, forever. Two or three taps can empty the news supply.

On the server side, `blockedCreators` takes these level-1 keys and filters them with `isCreatorId`. That drops "outlet:…" (the colon fails the check) and also any multi-word channel name. So the server keeps nominating items the device then throws away, which wastes candidate slots.

**Tests:** none for news. `notInterestedAndHidingPruneOnlyUpcomingCards` covers videos only.

**Golden expectation:** after "not interested" on one article from outlet O about topic T, O's articles on other topics keep at least **50%** of their previous share within the next 30 news cards. Topic T from O stays near-blocked for 30 days.

---

### A5: Exploration slots do not explore while taste is still cold, and production uses a different explorer than the one the gate tests

**Severity:** MEDIUM-HIGH. **Status:** CONFIRMED.

**Evidence:**
- `Services/FeedComposer.swift` lines 117–119:
  ```
  var explorable = source == .explore || source == .adjacent
  if !explorable, let domainId, let taste { explorable = taste.hasLowEvidence(domain: domainId) }
  ```
- `Services/TasteSnapshot.swift` lines 155–158: a domain has low evidence while its posterior α + β is below 20. The prior is about 7, so it takes **13 learned units**: completions, likes, fast skips. A 30–80% watch adds nothing.
- `Services/FeedComposer.swift` lines 279–283: an exploration pass takes the **first, highest-V** explorable candidate.
- `domainSamples` (Thompson sampling) is only sent in the request; the device never uses it to pick.
- `Services/FeedRanker.swift` (`append`): the slot's "why" line becomes "Something new, to see if you like it".
- The design (§8) says exploration slots go to the top samples among domains with low evidence **or no positive affinity**.

**Failure scenario:**
- In sessions 1 and 2 every domain, including the one the learner already loves, has low evidence. Every candidate is explorable, so each exploration slot just shows the best card by V. That is plain exploitation, labelled "Something new".
- A domain the learner watches at 50% many times never gains bandit evidence, so it stays explorable indefinitely.

**Tests:**
- The component gate G4·FE-9 (`TasteRecallGateTests.exploreIndex`) explores by Thompson samples over low-evidence domains, and ranks with an evidence-scaled bandit draw. Production does neither (`FeedScorer` only adds ±0.05 jitter), so the gate measures a different policy from the one that ships.
- The feed-level G5 (hidden interest) and G4 are marked `expectedToFailUntil` and are not asserted.
- The structure tests in `FeedComposerTests` (lines 108–157) check only cadence and caps.

**Golden expectation:**
- In session 1, at least **80%** of exploration-slot cards come from domains whose long-term back-off is ≤ 0 or which have the fewest impressions.
- No exploration slot shows a card from the learner's top-1 domain.
- Eclectic archetype with a hidden interest: the hidden domain gets a positive node value within 3 sessions for at least 80% of seeds, through the real `FeedModel` (G5 asserted).

---

### A6: How a watch maps to taste and to the bandit departs from design §7.1 for partial watches and slow skips

**Severity:** MEDIUM. **Status:** CONFIRMED.

**Evidence:**
- `Models/FeedTaste.swift` line 233: `e.topic = 0.3 × (f − neutral)`, with neutral at 0.4 by default (up to 0.9 adapted).
  - The spec table (design §7.1) says "Watched 30–80% … small +". Here a watch of 30–40% is **negative**. Once the baseline adapts to about 0.7 for a learner who completes a lot, a 65% watch is negative too.
- Line 236: α only when f ≥ 0.8.
- Line 87: β only for dwell under 2 s.

**Failure scenario:**
- A swipe at 2.5 s on a 40 s clip (f ≈ 0.06) gives topic −0.10, the same as a fast skip, but **no β**. The bandit never sees the most common real-world skip and keeps such a domain "low evidence" (which feeds A5).
- A learner who watches a liked topic at 35% gets a negative topic delta.

**Tests:** `theDomainBanditFollowsTheDesignTable` checks only f ∈ {1, 0.5} and the 2 s skip.

**Golden expectation:**
- A learner who skips domain D at 2–4 s on every card must reach a D posterior mean of at most **0.2** after 15 cards.
- A watch between 30% and 80% must never produce a negative topic delta while the baseline is at its default.

---

### A7: The "Too hard" button feeds neither the struggle detector nor the flow controller

**Severity:** MEDIUM. **Status:** CONFIRMED.

**Evidence:**
- `Services/FeedModel.swift` lines 1190–1198: `difficultyAnswered` only calls `record(.tooHard)`, which moves τ by −0.01.
- Lines 1325–1326: `tooHard = (signal == .skippedFast && fit.isBelowWindow) || taps >= Tuning.feedFlowHardWordTaps`. The explicit answer is not included.
- `Models/FeedSession.swift` lines 103–106 start a struggle only from `outcome.tooHard`.
- `FeedFlowState.record` (`Services/FeedFlow.swift` line 222 onwards) never sees the answer either.

**Failure scenario:** the learner taps "Too hard" on two cards in a row that they watched without skipping. There is no struggle, no easing off, and stretch cards keep coming. τ moves only 0.02.

**Tests:** `boredAndStrugglingSessionsAreDetected` feeds `FeedSessionOutcome` directly, not through `difficultyAnswered`.

**Golden expectation:** two "Too hard" answers within 5 content cards mean the next **4** content cards are comfort or easy class: zero stretch or hard cards.

---

### A8: News reading time includes time spent in the background, overlays and sheets

**Severity:** MEDIUM. **Status:** CONFIRMED.

**Evidence:**
- `Services/FeedModel.swift` lines 1000–1008: `dwell = now.timeIntervalSince(appeared)`, then `onNewsExit`.
- `Models/FeedTaste.swift` lines 94–97: `read(fraction: min(1, dwell / 40))`.
- `appearedAt` is never paused. The scene-phase handler only stops the video watch clock (`stopWatching`, `Views/FeedView.swift` line 236).

**Failure scenario:**
- The learner opens a news card, switches app for 5 minutes, comes back and swipes away at once. That counts as read = 1.0: topic +0.18, α + 1, a completion for the session, and the dwell baseline moves up.
- Opening the details sheet or a word lookup on a headline does the same.

**Tests:** none.

**Golden expectation:** a news card with at most 3 s of foreground time gives no read signal and no α, whatever the time spent elsewhere.

---

### A9: The "What it learned about you" bars come from a separate, undecayed level-1 counter that the ranker no longer uses

**Severity:** MEDIUM. **Status:** CONFIRMED.

**Evidence:**
- `Models/FeedTaste.swift` lines 406–413: `learnedTopics` reads `topicAffinity`.
- Lines 502–534 write `topicAffinity` with:
  - a fixed neutral of 0.4;
  - no ×0.3 factor for cards above the learner's level;
  - no read, share, replay or follow signals;
  - no decay.
- Ranking uses node evidence instead (`TasteSnapshot` line 137; the level-1 view is used only when no node resolves).

**Failure scenario:**
- A news reader with 30 full reads on politics and 3 fast skips sees politics at **−0.3** in the bars, while the engine ranks politics high.
- A topic liked 6 months ago still shows at +0.9; its node value has decayed to about 0.01.

**Tests:** none compare the bars with the engine's values.

**Golden expectation:** the order of the bars matches the order of the engine's level-1 node `longTermBackOff` values (Spearman rank correlation ≥ **0.9**). A topic with no signals for 90 days must show at most a quarter of its original bar.

---

### A10: Unfollowing leaves a positive creator and topic affinity

**Severity:** LOW-MEDIUM. **Status:** CONFIRMED.

**Evidence:** `Models/FeedTaste.swift` lines 292–298. A follow sets creator +2 (clamped to 1), topic +0.5 and α + 2. An unfollow sets creator −0.5 (it reuses `tasteFollowTopicDelta`) and leaves topic unchanged.

**Failure scenario:** follow then unfollow leaves the creator at **+0.5**, which adds 0.4 to the completion logit, and the topic at +0.5 of evidence. The channel the learner just left keeps being promoted.

**Tests:** none.

**Golden expectation:** after follow then unfollow, the creator affinity is at most 0 and the topic node's net change is at most +0.05.

---

### A11: Like then unlike leaves bandit and music side effects behind

**Severity:** LOW. **Status:** CONFIRMED.

**Evidence:** `Models/FeedTaste.swift` lines 253–260 and 580–592. A like adds α = 1 and engagement = 1. An unlike reverses only the topic and creator deltas.

**Failure scenario:**
- Toggling the heart 5 times adds α + 3 to the domain and +3 to engagement (which feeds the music appetite).
- Unliking a 60-day-old like subtracts the full 0.3 from a decayed 0.075. The node ends at −0.225 of evidence, more negative than before the like.

**Tests:** none.

**Golden expectation:** like followed by unlike, at any age, leaves node, bandit and music values within 1e-6 of a learner who never liked, or at most no lower than before the like.

---

### A12: Replaying a caption line is never recorded

**Severity:** LOW. **Status:** CONFIRMED.

**Evidence:** `Services/FeedModel.swift` line 1300, `replayedLine(on:)`, has no caller outside the tests (searched `ios/Okiri`). The design lists these replays as a taste signal (build plan line 3086).

**Tests:** `TasteV2Tests` line 443 calls the method directly, so the gap in the app is not visible to the tests.

**Golden expectation:** n caption-line replays on a card lead to `rewatched(loops: min(n, 2))` once, when the card leaves.

---

### A13: Seeding a new language from an existing one is not wired up

**Severity:** LOW. **Status:** CONFIRMED.

**Evidence:** `Models/FeedTopicTree.swift` line 368, `seeded(share:)`, is never called. `State/AppStore.swift` line 4304: `feedTaste = others[code] ?? FeedTaste()`. The plan (§2.15) says topic affinities "may" seed a new language at half weight.

**Effect:** every new target language starts from zero, so a known sports fan gets a generic starter set again.

**Golden expectation (if adopted):** after switching to a new language, the first request's topics include the other language's top 5 nodes at 0.5 × their value (±0.05).

---

### A14: A stalled or buffering video may be read as watched at 0% (SUSPECTED)

**Severity:** LOW. **Status:** SUSPECTED.

**Evidence:** `Views/FeedView.swift` lines 136–145 create a watch meter on the first `observe`, even when the player is not playing. `FeedSignal.onExit` (`Models/FeedTaste.swift` lines 85–89) then returns `.watched(0)` when dwell ≥ 2 s.

**Failure scenario:** a video that buffers for 4 s before the learner leaves counts as watched 0. That is topic −0.12 (worse than a fast skip, which is −0.10), and the dwell baseline is pulled toward 0.

To confirm, check whether the player sends time updates while buffering.

**Golden expectation:** a card whose first frame never rendered produces no taste signal.

---

### A15: Notes (low)

- **Skips on stretch cards:** `TasteFitClass(zone: .stretch)` counts as above the learner's level (`Models/TasteContract.swift`), so fast skips on stretch cards are learned at 0.3× and each moves τ by −0.01. The composer aims for about 27% stretch cards (`feedMixStretchShare`). A disliked topic served in the stretch zone is therefore learned 3× slower, and 5 stretch skips max out τ at −0.05. This matches the design table, but it is worth a simulation check.
- **Seen-list limits:** `recentlySeen` is capped at 400 and the request excludes at most 400 ids, with held items first. So on the device a card seen more than about 200–400 cards ago is treated as unseen. Repeats are prevented only by the server's `user_seen` (`backend/supabase/functions/_shared/user_seen.ts`). I did not verify this for guests.
- **Reset reruns onboarding:** `FirstSession.isFirstSession` is `recentlySeen.isEmpty`, so "Reset what it learned" re-runs the scripted first session and the first-open reverse stage.

---

## Checked and correct (briefly)

**Taste writes and decay:**
- The parent write rule (the node gets δ, its parent 0.5δ, siblings nothing) and the back-off read (a + 0.5·parent + 0.25·grandparent) match design §3.1. The cap trimming keeps the strongest nodes.
- Lazy decay is `pow(0.5, days / 30)` on node sum and weight together (the mean is kept, uncertainty grows) and on creators, formats and artists. A future timestamp clamps to no decay. The 30-day horizon for "not interested" marks is `<=` on seconds and correct.
- The session layer halves every 10 content cards (`pow(0.5, 1/10)` per card), resets after 30 minutes idle, and the snapshot ignores an idle session.

**Bandit:**
- The prior is Beta(1 + 5p, 1 + 5(1 − p)), with proportional shrink at an evidence cap of 200.
- The Marsaglia–Tsang Gamma sampler and its boost for shape < 1 are correct. A Beta draw is a ratio of two Gammas.
- The design table is reproduced for completion, like, save, share, comfort skips (β 1), stretch skips (β 0.3) and "not interested" (β 3).

**Learning rules:**
- A word tap never moves taste.
- The fast-skip factor of 0.3 for cards above the learner's level is applied in taste v2.
- A followed creator is exempt from the near-block, and followed topics are floored at 0.8.
- `TasteNodeEvidence` decoding validates weight ≥ 0 and finite values.

**Scorer:**
- The logits combine as specified: priors shrink by n / (n + 20); probabilities are floored at 0.001; the near-block term applies only to P̂n.
- Freshness is right: news decays with a 24 h half-life, videos linearly over 14 days, unknown dates get 0.25.
- The load term uses |P̂hard − budget| with the budget kept within [0, 0.4].

**Composer and ranker:**
- Windows are correct: domain ≤ 4 of 12 when 3+ domains are liked, node ≤ 4 of 20, topic run ≤ 2, news share, one sensitive card per window, relaxed in the documented order. Creator spacing is never relaxed for seen cards.
- Exploration slots are never in the first 2 cards, never two in a row, at most 2 per 12.
- Sorting is deterministic: total score, then id. Jitter is seeded. Seen cards come back oldest-seen-first, and only to reach the minimum of 6. Ineligible cards are held back but return before seen ones, so the level filter cannot empty the feed.

**Per language:**
- `FeedTaste` is stored per target language, and `FeedView` is keyed by `activeLanguageCode`, so the model is rebuilt on a switch.
- Context memory and reverse memory are stored per language.
- The comprehension basis uses the level prior for a feed in a language other than the current one. I found no leak between languages.

**Other:**
- Music share = 0.1 × 2^(2a), clamped to [0.02, 0.5], as documented.

## What the existing simulation does not check

- **G4 and G5 at feed level** are `expectedToFailUntil` and not asserted (`FeedSimulationTests.swift` lines 363 and 371). The only taste gate asserted is the component gate G4·FE-9. Its ranking adds an evidence-scaled bandit draw and Thompson-sampled exploration that production `FeedScorer` and `FeedComposer` do not have. See A5.
- **The simulated viewer:**
  - never loops, so watched time never exceeds the window (A2);
  - never backgrounds the app on a news card (A8);
  - never taps "Too hard" (A7);
  - never unfollows or toggles likes (A10, A11);
  - gives one topic per item.
- **No test checks:**
  - order or permutation invariance of learning (A1);
  - how widely and for how long "not interested" suppresses (A3, A4);
  - duration fairness (A2);
  - agreement between the bars and the engine (A9).
