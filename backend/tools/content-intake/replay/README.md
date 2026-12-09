# Independent French eligibility replay

Run from the repository root with Node 24. The count uses the S06 Git object `0d19055578be35a8f4bad5be8c12d103cec221ca` and checks that the Edge function source being executed matches it. The feed replay uses the repository’s in-memory Supabase port and blocks provider requests.

```sh
node --experimental-strip-types --no-warnings backend/tools/content-intake/replay/french.mjs
```

## Observed counts

The catalogue denominator is **4,575 distinct French editions**, keyed by collection and edition ID. A text and recording of a work can be separate editions. Catalogue format, rights, region and audience fields are discovery claims. The actual eligibility of each unreviewed edition stays unknown. The full Global Storybooks catalogue contains 326 records, including 29 French and 29 Amharic.

| Edition source | French editions | Claimed formats | Rough difficulty | Region and audience evidence |
| --- | ---: | --- | --- | --- |
| Project Gutenberg | 4,222 | Text | Unknown | 3,223 have no storefront block listed, 737 list MX, 262 list ES and MX. The 97 positive Kids hints are guesses and the other 4,125 audience hints are unknown. |
| LibriVox | 324 | Audio | Unknown | 290 have no storefront block listed, 27 list MX, 7 list ES and MX. All audience hints are unknown. |
| Global Storybooks | 29 | Text, images, audio | Unknown in the pinned French rows | No storefront block listed. All 29 Kids hints are guesses. |

The other French seed files provide 14 channel leads (6 Main, 8 Kids), 12 outlet leads and 12 collection leads. They contribute no identified feed items to the count. Collection leads can overlap the edition catalogue. The replay counts formats as sets so each multimodal catalogue edition is counted once.

| Scope and source | Ordinary play/read | Caption display | Contextual annotation | Exact return |
| --- | ---: | ---: | ---: | ---: |
| Configured Personal feed, checked-in media supply | 0 | 0 | 0 | 0 |
| Unconfigured build’s bundled fallback | 8 | 0 | 0 | 0 |
| Separate native Read shelf, locked / Foundation / unlocked | 0 / 3 / 9 | 0 | 0 | 0 |
| Deployed Personal feed and live direct YouTube fallback | Unknown | Unknown | Unknown | Unknown |

The configured build excludes all eight `Okiri (sample)` stories through `feedMayUseSamples`. The unconfigured French first page selects `.all` and the fallback has A2 2, B1 4, B2 2, A1 0. The article region tags are Europe 6, Africa 1 and Canada 1. These tags describe stories, while storefront blocks describe distribution constraints. The checked-in video list is empty. The shipped code also has local practice and progress cards. This receipt counts playable or readable source media.

The [separate Read shelf](../../../../ios/Okiri/Models/ReadingContent.swift) has nine app-authored pieces, A1 1, A2 2, B1 4, B2 1 and C1 1. France is tagged on four pieces. Belgium, Morocco, Quebec, Senegal and Tunisia each have one. The Foundation gate admits the A1 dialogue and two A2 pieces. Ordinary Read lookup supplies no reviewed edition-scoped annotation or exact return.

The actual S06 feed handler returned HTTP 200 with zero items for both starter and ordinary A1 requests at the empty local ports. When the same simulated A1 short was supplied in fresh and trending, a starter request received exactly one card with zero starter rows. The test exercised server assembly and deduplication with a known denominator. A production scorer diagnosis would require an eligible production candidate denominator and the selected release’s scorer trace. The current checkout already establishes a supply gap in reviewed A1 source media.

## Consumer trace

| Capability | Current path and first gate |
| --- | --- |
| Ordinary play or read | [S06 feed](../../../supabase/functions/feed/index.ts) queries `feed_candidates_v2`, `news_candidates_v2`, `discover_candidates_v2`, `official_candidates` and `reverse_candidates`. The ordinary pool uses [ready video rows](../../../migrations/0026_video_availability.sql), metadata age, embeddability, audio or transcript, age, learner visibility, region and reported playback failure. First-open starter is a nomination inside that pool. Its absence leaves room for fallback nominations. [News](../../../migrations/0034_news_quality.sql) and [Discover](../../../supabase/functions/_shared/first_open.ts) require eligible originals and ready level versions for display. [Official](../../../migrations/0023_official_items.sql) requires live in-app rights-tier rows. [Reverse](../../../migrations/0030_reverse_videos.sql) requires admitted native-audio video with a released French subtitle variant. [iOS mapping](../../../../ios/Okiri/Services/PoolFeedService.swift) accepts a Short, a clip or the text of a linked article, with an ordinary pool retry and then configured YouTube or curated fallback. There is no ingest-to-Personal route for raw catalogue PDFs, EPUBs, storybooks or standalone audio. |
| Caption display | The [S06 captions endpoint](../../../supabase/functions/_shared/captions.ts) checks pool admission and the effective store-mode guard. Reverse captions use a checked variant and ordinary captions require a usable cache or permitted provider path. Those are separate from the edition-scoped pack grants. The [starter reader](../../../supabase/functions/_shared/starter_transforms.ts) checks an active reviewed revision, explicit audience and per-use rights, storefront and playback region, and exact cue. It has an empty registry and no route from the S06 Personal feed handler. S07 Watch can take a reviewed display-only track and validates the exact item, target and library scope. The pinned production host calls supply neither that track nor a contextual source. |
| Contextual annotation | S06 separately checks an explicit `annotation` grant, live audience grant, exact cue/window and grapheme-safe UTF-16 reviewed sense ranges with referenced probes in the active pack. S05 admission and source-span logic checks target, source language, item, cue, revision and exact bytes. S07 Read verifies the displayed text against the current source and S07 Watch verifies reviewed caption bytes and timings. Reviewed gloss comes from the matching source identity and active Library scope. Caption-only, ordinary dictionary lookup and live machine lookup are separate capabilities. |
| Exact return | S06 requires a separate `return` grant, then rechecks the current active pack before returning an exact item, edition, asset checksum, window, and cue identity. S07’s `LibraryMediaReturn.swift` requires a Personal bookmark or contextual card, the same current learner and target, an approved item/asset/cue/window, and playback eligibility. The production policy slot has only a declaration and reset at the S07 pin. Tests inject its positive authority. An ordinary bookmark or title match supplies no exact-return grant. |

The S05 comparison uses `61cef413c5cb423ccaf7eb26cc9d5b26caecd858`, including `docs/target-script-admission.md`, and the S07 comparison uses `dd7c0c3d14d964b1d8ca7baa065537e68332122f`, including `MediaSupport.swift`, `WatchPlayerView.swift`, `ContentScreens.swift`, and `LibraryMediaReturn.swift`. S05’s Korean/Russian fixture results add no reviewed Amharic media or admission evidence. The comparisons read those pins without applying their changes to the intake branch.

The existing S06 media test passed display-only v1, stale edition denial and independent annotation/return grant and expiry checks in v2, and withdrawal, export refusal and rollback refusal in v3. The test activates synthetic fixtures in its own disposable SQLite store and is outside the intake replay command above. Before and after this intake, the verified increase in French or Amharic learner availability is zero across the four capabilities. The deployed inventory remains unknown. An authorized timestamped read-only export of admitted distinct video IDs, eligible article versions, caption variants, exact item evidence and applicable audience/region would unlock a deployed count. A v2 page request has queue and demand side effects and returns bounded, learner-specific results.
