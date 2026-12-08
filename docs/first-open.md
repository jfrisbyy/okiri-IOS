# First open: a full, live, easy feed (wave 5, as built)

Owner decision: pass 3 notes, 8 December 2026 afternoon, "First open: a full, live, easy feed".

## No account to start

- **The account ask** (`ios/Okiri/Services/SignUpPrompt.swift`). It appears after about 60 seconds of
  *active* scrolling, never on a save. The copy reads "Create an account to save your progress".
  - Active time is counted from feed card changes (`FeedModel.cardDidDisappear` calls
    `AppStore.noteFeedActivity`). Each gap counts up to 60 s; a gap over 120 s counts nothing.
  - It is dismissible. It comes back after 240 s, then 900 s, then 2,400 s of further active
    scrolling, and never sooner than 20 minutes after the last ask. It stops after 4 asks; from then
    on, sign-up is from Profile.
  - The constants are in Tuning, under `MARK: First open`.
  - The state is kept on the device (`ff.signUpPrompt.v1`) and is reset with a new record.
  - `AppStore.noteLearnerSave()` no longer raises the ask. Saving keeps working signed out.
- **Migration on sign-up** (`ios/Okiri/Services/GuestMigration.swift`). Two cases:
  - **The account has no row yet.** The device's record is uploaded, as before.
  - **The account already holds progress** (another device, or before a sign-out). A record this
    device never synced is **merged** into it: `CloudSync.perform`, then `GuestRecordMerge`. Neither
    side replaces the other.
- **How the merge works:**
  - It works per language: cards, saved clips, answers and concepts are united, and practice counters
    (XP, minutes, lessons, sessions) are added.
  - Placement is the account's if the account placed, else the guest's.
  - Vocabulary, profile and taste merge on apply, as before.
- **Idempotency.**
  - Every guest record has an id. The row lists the guest records already folded into it
    (`mergedGuestRecordIds`).
  - The sync markers are saved right after the merge, so a failed upload is retried as an ordinary
    push.
  - If the app crashes between the merge and the markers, the merge runs again but uses MAX instead of
    SUM, so nothing is counted twice.
- **Now in the account row** (they used to stay on the device, or travel only inside parked
  languages): the active language's **saved clips** and **full-lesson passes**, every language's
  **feed taste**, and the **micro-pack track**.
- **Follows:** a guest's pending follows are pushed once signed in (`syncFollowsAfterSignIn`).
- **Kept on the device by design:** search history, context habits, the learned news mix, caches and
  the telemetry queue. The speaking evidence ledger is not in the row for anyone (unchanged).
- **Saving a clip** now counts as an account change (`FeedModel.toggleSave` calls `store.save()`).

## The feed is full from the first swipe

- **Server mix** (`_shared/first_open_mix.ts`, `FIRST_OPEN_CONFIG.stageShares`).
  - A `starter: true` request is split by stage. It is no longer "the starter set takes every slot".

    | Share | Stage 0 | Stage 1 | Stage 2 |
    |---|---|---|---|
    | Starter set | 50% | 34% | 20% |
    | Discover | 10% | 8% | 6% |
    | News | 8% | 10% | 12% |
    | Trending | 14% | 12% | 10% |
    | Fresh | 6% | 8% | 8% |
    | Explore | 6% | 8% | 8% |
    | Adjacent | – | 5% | 8% |
    | Interest | 6% | 15% | 28% |

  - A learner with follows gets a 15% follows share.
  - Unfilled slots flow along `fillOrder`.
- **Device stage** (`FirstOpen.stage`).
  - The stage comes from the taste's seen count: below 24 cards is stage 0, below 60 stage 1, below
    110 stage 2. After that the ordinary mix runs.
  - Every page in those stages asks `starter: true`. `starterStage` is sent only when it is above 0,
    so a server without the field still serves the first session.
- **Discover pieces as a v2 source.**
  - The SQL function is `discover_candidates_v2` (migration 0029). The pieces come from `originals`
    (kind `discover`/`story`) with their ready `original_level_versions`.
  - On the wire they are kind `news`, `news.bucket` is `discover` or `story`, and `origin.source` is
    `discover`. The card names the source page's host and links to it.
  - They are merged after assembly (`withDiscoverItems`). Pieces without a version are queued for
    `level_versions`.
  - In ordinary pages that ask for news, discover holds 4% of the pool share.
  - Stories without a source link are not served (live: none exist yet).
- **Gentle news in the first sessions** (`gentleNews`):
  - Stories whose `tone_ok` is false are dropped. The flag is read through `original_tone_flags`,
    which works before and after the news package adds the column; an absent flag reads as true.
  - Stories on sensitive topic nodes are dropped.
  - Sensitive discover pieces are dropped too.
- **The first learning card is very easy.** While no learning card has been shown in stage 0, a word
  pack is trimmed to its first 3 meaning picks (`FirstOpen.easyFirstPack`).
- **The owner's curation view:** `starter_review_queue` (service role only). Live today: 27 A1 and
  28 A2 French starter videos.
- **Reverse videos hook.** The reverse package adds a `reverse` share to each stage in
  `FIRST_OPEN_CONFIG.stageShares`. It is apportioned like any other source.

## Deploy

1. Apply migration `0029_first_open.sql`. It is additive: two service-role functions and one view.
2. Redeploy `feed`.

The app build must come after the `feed` deploy. Only stage ≥ 1 requests carry the new
`starterStage` field, and an older `feed` refuses unknown fields.

## FE-1: G17b (true-beginner session success) before and after

These are fast-suite runs: French, the topic-tree path, 3 days × 40 cards. The sim's v2 double now
answers a starter request with the first-open mix: the starter set plus the ordinary sources.

| Metric | Before (wave 4 tree) | After (this package) |
|---|---|---|
| **G17b**, true beginner's session success | **62.6%** | **69.2%** (still pending; the gate is 75–95%) |
| True beginner's comfort share | 65.8% | 57.9% |
| A1–B1 comfort | 70.5% | 68.3–68.7% |
| Recall from session 3 | 11.1% | 14.4–16.1% |

Every asserted gate passes, including G2, G3a, G9 and G17.

**A variant was tried and dropped.** It kept the first session's 12 scripted cards to the starter set
only.

- With that variant, G17b was 64.5% and G9 failed (recall from session 3 fell to 8.5%).
- So the composer interleaves the mix from the first card.
- `FirstSessionTests` now asserts that the starter set is on the first page and among its first
  cards, but no longer that it fills the first six.

**What G17b still needs:** beginner content beyond the curated starter set. The sim's 60-word
learner finds little comfortable even in the A1 starter Shorts. Generated or curated A1 clips would
close the gap; more starter tagging alone would not.
