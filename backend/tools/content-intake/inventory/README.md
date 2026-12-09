# French inventory at the S06 pin

The checked-in inputs substantiate **zero editorial media items eligible for the configured Personal beta feed** for ordinary play/read, caption display, contextual annotation or exact return. The intake packets add **zero** to each of those counts because they do not supply an admitted feed row. Current deployed counts are **unknown**. The checkout also contains **nine bundled French readings** in the native Read Library and **eight app-written sample articles** for builds without a backend. Those are separate surfaces and gates.

The inventory uses S06 `0d19055578be35a8f4bad5be8c12d103cec221ca`. The rights evaluator uses the commit timestamp as its frozen evaluation time (9 December 2026 at 07:38:29 UTC). S05 `61cef413c5cb423ccaf7eb26cc9d5b26caecd858` and S07 `dd7c0c3d14d964b1d8ca7baa065537e68332122f` supply acceptance and exact-return context. Their synthetic replays do not add French learner inventory.

## Catalogue and discovery denominators

The catalogue key is the pair of collection and edition ID. The 4,575 French keys are distinct across all 13 JSONL files (71,437 rows in all languages). Some keys in different collections may represent the same underlying work or a reading of it. Format counts overlap when a single edition advertises several assets. The catalogue files supply metadata without verified edition bytes, a rights grant, a reviewed cue or feed-row linkage. Each listed format's eligibility is unknown from the catalogue, and its verified eligible count is zero for each of the four uses.

| Collection | French / all-language rows | Claimed format, distinct editions | Rough difficulty | First admission blocker |
| --- | ---: | --- | --- | --- |
| Project Gutenberg | 4,222 / 16,064 | 4,222 text | 4,222 unknown | Exact edition and verified edition rights. The listing's strict rule claim is true for 2,767, unknown for 1,382 and false for 73. Rows with a known failed rule require other applicable evidence to proceed. |
| LibriVox | 324 / 2,516 | 324 audio | 324 unknown | Verified recording and underlying edition rights, including applicable creator and narrator credits. The listing's strict rule claim is true for 271, unknown for 52 and false for 1. |
| Global Storybooks | 29 / 326 | 29 text, 29 images, 29 audio | 29 unknown | Exact asset credits and rights for each claimed format. Edition-level CC BY metadata and an audio URL or listing do not establish a grant for the recording. |
| Ten other JSONL files | 0 / 52,531 | None for French | No French rows | No checked-in French edition rows. |

The 29 Global Storybooks editions account for all of the format overlap. Their French notes give `level n/a`. Their suitability flags are discovery hints. The same file contains 29 separate Amharic editions, excluded from the French count. No catalogue row supplies an observed content region, an approved audience or a confirmed playback territory. The listings flag 1,033 editions for MX, including 269 also flagged for ES. The remaining 3,542 have no block listed. Those are catalogue claims. The documented FR and RU exceptions still require edition checks. No row's missing block is treated as clearance. See the [catalogue inputs](../../../seed/catalogue/README.md) and the [library rights design](../../../../docs/content-library-spec.md).

| Discovery input | French / all-language source rows | First admission blocker |
| --- | ---: | --- |
| YouTube channels | 14 / 410 | A specific video ID and current metadata. Six seeds target the main app and eight target Kids discovery. The actual per-video Made for Kids flag and the respective audience gate decide. |
| News outlets | 12 / 342 | An exact article with domain and item-level vetting and a ready level version. Nine rows give a rewrite hint and three require a licence. |
| Text and media collections | 12 / 270 | An enumerated edition and verified asset terms. Five text, three comic, two audio, one storybook and one image collection rows include three blocked Tier X entries. |

Discovery rows count sources. They carry no item denominator and their approximate source totals cannot be added to the editions. Other sources named in the surveys are discovery or outreach leads without checked-in item IDs. See the [discovery inputs](../../../seed/content_seeds/README.md).

## Read, Watch and active pack counts

These counts report what pinned code can offer under the named gates. The country labels on the native Read rows are content settings. They do not express store restrictions or Kids clearance.

| Surface and scope | Distinct items in input | Ordinary play/read | Caption display | Contextual annotation | Exact return |
| --- | ---: | ---: | ---: | ---: | ---: |
| Native French Read Library, reading unlocked | 9 | 9 | 0 | 0 | 0 |
| Native French Read Library, Foundation bridge subset through A2 | 3 of 9 | 3 | 0 | 0 | 0 |
| Native French Read Library, reading locked | 9 | 0 | 0 | 0 | 0 |
| App-written French sample news, no-backend build | 8 | 8 | 0 | 0 | 0 |
| App-written French sample news, configured Personal feed | 8 | 0 | 0 | 0 | 0 |
| Curated Watch fallback | 0 | 0 | 0 | 0 | 0 |
| Active pack media and starter excerpts | 0 | 0 | 0 | 0 | 0 |

The nine Read Library pieces are one A1 France dialogue, two A2 pieces (France story, Belgium travel), four B1 pieces (France article, Senegal food, Morocco travel, Québec culture), one B2 France science piece and one C1 Tunisia history piece. They are separate from Personal feed nomination. The reader can offer ordinary text lookup. Approved contextual annotation still needs revision-bound cues, reviewed meanings and associated examples. Exact return additionally needs current use authority and an exact source locator. The S07 acceptance receipt uses synthetic cue data and tests the native gates. See the [bundled reading data](../../../../ios/Okiri/Models/ReadingContent.swift), [reader](../../../../ios/Okiri/Views/ContentScreens.swift) and [S07 receipt](https://github.com/jfrisbyy/okiri-IOS/commit/dd7c0c3d14d964b1d8ca7baa065537e68332122f).

The eight offline samples contain two A2 (Europe sports, Canada society), four B1 (three Europe, one Africa) and two B2 (both Europe). Their setting and authored level leave zero A1 samples. Their first configured feed blocker is `NewsService.feedMayUseSamples`. It requires an unavailable backend, without changing the separate Read tab fallback. The Watch fallback has no checked-in video ID. See the [sample source and gate](../../../../ios/Okiri/Services/NewsService.swift), [direct Personal sources](../../../../ios/Okiri/Services/FeedSourceService.swift) and [Watch catalog](../../../../ios/Okiri/Models/WatchCatalog.swift).

The active registry has zero entries across all targets. The supplied French fixture has synthetic provenance, outside the production path. The French result is zero for Personal, class and Kids audience scopes and in FR, BE, CA, SN, US, ES, MX and unknown storefront/playback country because there is no active French revision to evaluate. The evaluator separately checks source status, item review, each use, verified playback, region, cue revision and explicit audience grant. Kids product approval remains downstream. See the [registry](../../../supabase/functions/_shared/active_target_packs.json), [active reader](../../../supabase/functions/_shared/starter_transforms.ts) and [per-use evaluator](../../../supabase/functions/_shared/captions.ts).

## Configured Personal beta feed

| Runtime source | First missing evidence in the snapshot |
| --- | --- |
| Pool videos, including starter, fresh, trending, exploration and follows | No current `videos`/nomination export with exact video ID, live readiness, level, rights and store/playback country results. A channel hint cannot be passed to the per-video `admit()` evaluator. |
| News | No current article and ready version rows joined to their outlet, judgement, beginner tone and request scope. |
| Discover and stories | No current published original and ready version rows with exact source identifiers, approval and level. |
| Official Okiri | No checked-in published `official_items` rows or publish ledger. The ten French marketing script IDs are drafts, including one B1 rhyme and nine with no explicit level. |
| Reverse videos | No current row joined to the learner's native-language scope, verified target subtitle track, effective store mode and region. |
| Direct YouTube fallback | No captured chart/search items with current video data and playback or required transcript results. Region selection for discovery does not grant regional playback. |

The configured feed reads live stores through its RPCs. Captions can come from the caption endpoint or a player's permitted native track. A stored transcript or successful player caption does not provide trusted contextual annotation or exact return. Store mode changes the permitted caption path and reverse serving. The current release mode, country-specific restrictions, audience scope and learner's filters affect the live counts. App-generated reviews, lesson cards, and learner saves have separate denominators and do not add editorial media supply. See the [feed handler](../../../supabase/functions/feed/index.ts), [video admission](../../../supabase/functions/_shared/youtube.ts), [official contract](../../../migrations/0023_official_items.sql), [availability rules](../../../migrations/0026_video_availability.sql) and [iOS pool and fallback routing](../../../../ios/Okiri/Services/PoolFeedService.swift).

Historical production notes record observations from 8 December 2026. Initial ingest admitted 635 French videos (346 Shorts and 289 clips); at 15:25 UTC 84 were reported ready, 72 with native transcripts. Later curation reported 15 A1 and 12 A2 examples ready with 28 provisional. A regional backfill recorded 98 restrictions across 1,000 videos checked. These metrics were taken at different stages. The documented checks include a 20-card signed-out French A2 first-open response, 4 distinct A2 French-country/international news candidates and 9 A1 Discover candidates in separate queries. Production captions returned 503 for one valid clip during provider rate limiting. The notes do not expose the item-level joins needed to reproduce those historical observations or measure current distinct items by use, audience, or country. Do not add those observations across queries or infer production emptiness from the checked-in bundle. See the [deployment record](../../../../docs/deploy-2026-12-08.md) and [session state](../../../../docs/session-state.md).

## Beginner supply and scorer diagnosis

The checked-in material gives a learner with the reading bridge one A1 dialogue and two A2 readings. It establishes no A1 clip with verified current playback, no French beginner captioned read-along in an active pack, and no beginner cue with approved meanings or an approved return target. The eight no-backend samples add no A1 content. The 29 Global Storybooks edition rows neither specify an A1 fit nor prove available audio. The missing assessed difficulty, reviewed per-use rights and active/ready feed rows are supply and admission gaps.

The server can fill unused starter slots from ordinary sources and the client retries an empty starter request once without the starter flag. That fallback can produce candidates while the dedicated beginner supply remains thin. The scorer operates on emitted candidates and cannot repair a missing ready row or an unverified cue. The build plan separately documents an estimate-calibration failure where the engine overestimated comfort for true beginners and misclassified some easy content for A2 learners. The inventory does not replay that scorer or measure current ranking accuracy. Distinguish the two by using a dated, authorized read-only pre-ranking export with exact IDs, level/profile, source, locale, per-use evidence and current scope, and matching ranked output for the same request. It would establish whether eligible beginner choices existed before scoring. See the [feed engine build plan and simulation receipts](../../../../docs/feed-engine-build-plan.md).

## Reproduce

From the repository root with Node 24 and the pinned inputs, regenerate the JSON and diff it against the saved receipt. This is an offline command. The scanner counts metadata, parses the pinned Swift literals, and imports the real registry and per-use projector for pack media. The pinned registry has no French items to pass into the projector. The existing S06 synthetic verification exercised display, annotation, return, expiry and withdrawal through the importer and the active reader. Those fixtures contribute zero to the snapshot.

```sh
node --disable-warning=MODULE_TYPELESS_PACKAGE_JSON backend/tools/content-intake/inventory/french.mjs \
  | diff -u backend/tools/content-intake/inventory/french.snapshot.json -
```

[Generated counts and per-format and per-scope breakdowns](french.snapshot.json).
