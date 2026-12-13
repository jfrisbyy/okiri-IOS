# Unavailable videos, and instant scrolling

Owner bug, 8 December 2026: in the beta feed several cards showed YouTube's "Cette vidéo
n'est pas disponible". The owner's rule is that **Okiri never displays an unavailable
video**. He also asked for instant scrolling: "every scroll loads for like a half second".

## Cause

- **Region blocks, most likely.** On 8 December the live pool held 99 ready videos. 46 of
  them came from French broadcasters: franceinfo (34), TF1 INFO, M6 Info, Le Parisien,
  RTL and FRANCE 24. These channels often geo-block outside France, and the owner is in
  the US. YouTube reports these blocks in `contentDetails.regionRestriction`, which ingest
  already fetched (`videoParts` includes `contentDetails`) but never stored or used.
- **Not deletions or privacy.** Every ready video was public and embeddable, and its
  metadata had been refreshed that day. Deleted or private videos can still appear in the
  feed, though: `refresh` runs every 27 days and `feed_v2_eligible` does not check
  `privacy_status`. Embedding can also be switched off between two refreshes.
- **The app could not react.** The player loaded `youtube.com/embed/<id>` straight into a
  WKWebView and polled the page's internal player. It had no `onError` handler, and the
  web view was shown as soon as the page was ready. So YouTube's own error page stayed on
  screen.
- **The half-second on each scroll.** Each card got a new WKWebView with a new embed page,
  and its web view stayed hidden until the page was ready. Players more than one card away
  were torn down.

## Design

### Server: stop serving these videos

1. **Region lists.** `_shared/youtube.ts` → `regionColumns(item)` stores
   `region_allowed` and `region_blocked` as `text[]` of ISO alpha-2 codes. They are null
   when YouTube sets no list. Both `admit` (ingest) and `refreshColumns` (refresh) write
   them. An empty allow-list means the video plays nowhere, so it is rejected as
   `blocked_everywhere`. `videos.list` already asks for `contentDetails,status`, at the same
   unit cost.
2. **Migration `0026_video_availability.sql`.** It is additive and idempotent:
   - adds the two columns;
   - adds `unplayable_reports(video_id, install_id, country, code, count, first_at, last_at)`
     and its writer `record_unplayable_reports`;
   - adds `upsert_pool_videos` and `apply_video_refresh`, the 0002 versions plus the two
     columns;
   - adds `feed_v2_eligible`. Its body is byte-identical to 0018's (checked with `cmp`),
     with new clauses at the end:
     - drop the video when the learner's country is in `region_blocked`;
     - drop it when `region_allowed` is set and does not name the country;
     - drop it when `region_allowed` is empty;
     - drop it when the report rule below applies.
   - With no `country`, nothing is region-filtered.
3. **The learner's country** (`_shared/availability.ts` → `learnerCountry`). The first of
   these that is present wins:
   1. the v2 request's new optional `country` field (no contract version bump; a malformed
      value counts as absent);
   2. `news.countryCode`, which the app already sends (`Locale.current.region`);
   3. a platform header: `cf-ipcountry`, `x-country`, `x-vercel-ip-country` or
      `x-appengine-country` ("XX" and "T1" count as unknown);
   4. none, which means no region filtering.

   Supabase does not document a country header for Edge Functions, so in practice the
   device region decides. Older apps keep working: they send no new field, and the server
   accepts the request as before.
4. **Reports.** The `events` function turns each newly stored `playback_unavailable` event
   into a report row (video, install, country, code). The country is the event's own, or
   else the header's. The feed excludes a video when either rule holds
   (`CONFIG.availability`):
   - **Everywhere:** `reportMinInstalls` (2) distinct installs, from any country, reported
     a code in `globalCodes` (100 only) within `reportWindowDays` (30).
   - **In one country:** that many installs in the learner's country reported a code in
     `countryCodes` (2, 100, 101, 150).

   Codes 5 (HTML5 error) and 153 (player configuration) are stored but never exclude a
   video: the device or the embed is at fault there, not the video.

   **Decided (lead, 8 Dec):** 101 and 150 are per-country only, because YouTube also answers
   them for region blocks and a block in one country must not hide a video where it plays.
   Only 100 (removed or private) excludes everywhere.
5. **Backfill.** `refresh?backfill=regions` re-fetches every pool video, stale or not,
   50 per call. That costs about 14 units for about 700 videos. It needs the scheduler
   secret like every run. It stores the region lists (and fresh metadata), deletes any
   video that is no longer allowed, and skips refresh steps 2–5.

### App: react, never show YouTube's page

- **One player page per web view** (`Views/YouTubeEmbedView.swift`). Each WKWebView loads
  a small host page for the YouTube IFrame API once (`loadHTMLString`, base URL and
  `origin` = `Tuning.youTubeEmbedOrigin`, the same origin the old embed used). After that,
  videos switch with `cueVideoById` / `loadVideoById`. The page reports `onReady`,
  `onStateChange` and **`onError`**. Every message carries a load generation number, so a
  late message about the previous video is ignored.
- **Fallback.** If the IFrame API does not come up within
  `Tuning.youTubeApiReadyTimeoutSeconds`, the player falls back to the old direct embed.
  There, refusals are read from `playabilityStatus` and the `.ytp-error` overlay. If a web
  content process crashes, the player reloads its page.
- **Player pool** (`YouTubePlayerPool`, plan in `Services/PlaybackAvailability.swift`). It
  keeps `Tuning.feedPlayerPoolSize` (3) players: the card on screen, the next video card
  and the previous one, plus cards further ahead when there is room.
  - The next video loads muted and pauses on its first frame. The player seeks back
    only if it drifted more than 250 ms from the requested start. Further videos are
    cued when there is room. A cue retains the clip's start when promoted.
  - Caption requests run independently of fetching another page. The current and next
    two videos keep their requests across swipes, including across practice and news.
    For You can skip an upcoming post with a confirmed caption miss once a later
    post has usable lines. Missing captions never mark a video as unplayable.
  - Players that no card shows are parked, invisible, in the key window so that WebKit
    keeps loading them.
  - On a memory warning, the pool keeps only the player on screen, and keeps at most 2
    players for the rest of the run.
  - At app launch, two players start loading the IFrame API together.
- **Instant poster.** A card draws its thumbnail while waiting for the first real frame.
  A primed video appears immediately. A cold start fades in over
  `Tuning.feedPosterFadeSeconds`. The player stays hidden after a refusal.
- **Feed card error** (any code: 2, 5, 100, 101, 150, 153, or one the app does not know):
  - **On screen:** the feed moves to the next card at once. The failed card leaves the
    list, so the next card is already in its place.
  - **While primed ahead:** the card is dropped before the learner reaches it.
  - Every card of that video leaves the feed. The video id is remembered in
    `FeedTaste.unplayableVideoIds`, which has a cap, survives a taste reset, and is never
    shown again on the device.
  - It is sent to the server as an exclusion (`yt:<id>`, right after the held cards) and
    reported once as `playback_unavailable` (`itemId, videoId, code, surface, country,
    preloaded`).
  - The card gets no taste signal and no exit event.
- **Watch.** Okiri's own "This video can't play here" state replaces the player. It has a
  **Next video** button: from the feed, it closes Watch and moves past the card; elsewhere,
  it closes Watch. The video is recorded and reported the same way (`surface: watch`).
- **Measurement.** `playback_first_frame` (`itemId, ms, preloaded`) times each swipe, from
  the card coming on screen to its player PLAYING. Waits over
  `Tuning.feedFirstFrameMaxMilliseconds` are not reported. A `player` log category records
  refusals.

Constants live in `ios/Okiri/Services/Tuning.swift` ("Instant scrolling and unavailable
videos") and `backend/supabase/functions/_shared/config.ts` (`availability`). The two new
events are in the frozen catalogue: the fixture `events_v2.json` (synced to iOS) and
`events_v2_catalog.ts`.

## Deploy order

1. **Migration.** Apply `backend/migrations/0026_video_availability.sql`. It depends only
   on 0002 and 0018 and is independent of 0020–0025. It is safe before the functions: an
   old `feed` sends no `country`, so nothing is region-filtered.
2. **Functions.** Deploy `feed`, `events`, `refresh` and `ingest` (all share `_shared`).
   They are also safe without the migration: the region keys are ignored by the old SQL
   functions, and a missing `record_unplayable_reports` is only logged.
3. **Backfill, once:**

   ```sh
   curl -X POST "https://<project>.supabase.co/functions/v1/refresh?backfill=regions&wait=1" \
     -H "authorization: Bearer $SUPABASE_ANON_KEY" \
     -H "x-okiri-cron-secret: $CLIP_POOL_CRON_SECRET"   # same secret as the scheduled run
   ```

   Expect `videosChecked` ≈ the pool size, `regionRestricted` > 0 and `stoppedByQuota:
   false`.
4. **App.** The next Rork build from `main` ships the player, pool and events. An app
   build that sends the new events to an old `events` function just has those events
   rejected one by one, which is harmless.

## How to verify

- **SQL** (after the backfill; more queries at the end of the migration):
  - the restricted count, and the counts that would not play in the US and in France;
  - `feed_v2_eligible` with and without `"country":"US"`: the US count must be the smaller
    one;
  - `select * from unplayable_reports order by last_at desc` once the app reports.
- **Feed as the owner (US region):**
  - no franceinfo, TF1, M6 or Le Parisien clip that is blocked in the US appears;
  - a feed request whose body says `news.countryCode: "FR"` still gets them.
- **App:**
  - swiping is instant: the poster shows, then the video fades in, with no spinner on a
    primed card;
  - put a known-unavailable id in a card (or turn off the network halfway through a load):
    the card is skipped and never shows YouTube's page;
  - open Watch on an unavailable video: Okiri's state appears with "Next video";
  - check `playback_first_frame` in `events`: the median `ms` where `preloaded` is true
    should be well under 300.
- **Local checks:**
  - `node --experimental-strip-types --no-warnings backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests`
  - `bash backend/tools/pg-check/run_availability_check.sh`: 0026 on Postgres 17, plus the
    feed v2 and follows checks on the new eligibility
  - `bash ios/tools/linuxbuild/run.sh` (`PlaybackAvailabilityTests`, `TelemetryTests`)

## Not covered

- The v1 `feed_candidates` and `search_pool` (pool search results) are not region-filtered.
  Watch's unavailable state still covers anything opened from search.
- The pool and the web views (WebKit) cannot run in the Linux harness. Their decisions
  (`FeedPlayerPoolPlan`, `FeedFirstFrameClock`, poster rules) are tested there, and the
  views were checked with `swiftc -parse`. A device run is needed to tune
  `feedPlayerPoolSize` and confirm that priming works in the parked web views.
