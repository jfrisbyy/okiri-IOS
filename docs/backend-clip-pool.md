# Backend: the shared clip pool, search and measurement

**Status (7 December 2026): built in the repository for review. Nothing is deployed.** No
migration has been applied, no function deployed, no secret set and no schedule created. Every
step below waits for the owner's approval (docs/redesign-pass3-notes.md: "The owner sees the
schema and functions before deployment").

This implements the owner's decisions of 7 December 2026:

- a shared clip pool built server-side for everyone, so phones stop calling YouTube for the feed;
- learner searches go pool first, then live YouTube, with a per-user cap and a shared cache;
- learners' searches feed the pool;
- content is kept, with metadata refreshed about monthly as YouTube's terms require;
- every clip gets a difficulty rating from its transcript;
- measurement is stored on the same Supabase project.

## What already exists (read-only look, 7 December 2026)

The live project is **Okiri** (`ubclvjqvddglcsvgxlaz`, us-east-1, Postgres 17). I looked at it
with read-only calls only (list tables, migrations, Edge Functions, extensions):

- **Tables:** 14 tables in `public`, all with RLS on. They include `profiles`,
  `ios_progress_snapshots`, `translation_cache` and `gap_items`. None clash with the names used
  here.
- **Migrations recorded:** `create-translation-cache`, `create-ios-progress-snapshots` and
  `ensure-ios-progress-snapshots-pk`. The repository's
  `backend/migrations/0001_progress_snapshots_updated_at_trigger.sql` is **not** in that list,
  so either it was applied by hand or not at all. The owner should confirm which.
- **Edge Functions:** `converse`, `gemini-converse` and `gemini-live-token`. They are not in
  the repository.
- **Extensions:** `pgcrypto`, `uuid-ossp`, `pg_stat_statements` and `supabase_vault` are
  installed. `pg_cron`, `pg_net` and `vector` are available but **not installed**. Migration
  0005 installs the first two; `vector` is needed only by the optional 0006.

## Architecture

```
                pg_cron (0005) ──► ingest (hourly) ──► YouTube Data API
                       │                │  charts FR · approved channels' uploads · query-bank searches
                       │                ▼
                       │          videos (candidate) ◄── search (learner, live) ◄── app
                       │                │
                       ├──────► enrich (every 10 min) ──► Supadata (native French captions)
                       │                │  clip window (ClipFinder port) + difficulty estimate
                       │                ▼
                       │          videos (ready) ──► feed ──► app (FeedSourceService)
                       │
                       └──────► refresh (daily) ──► YouTube: re-fetch at 27 days; delete gone, disallowed or >30 days

                app ──► events ──► events table ──► measurement_* views (dashboard)
```

- **Ranking stays on the device.** The `feed` function only chooses which pool videos to send.
  `FeedRanker` still scores, composes and inserts practice cards.
- **All keys stay server-side.** The YouTube and Supadata keys are Edge Function secrets, read
  by name with `Deno.env`. The YouTube key travels in the `x-goog-api-key` header and never
  appears in a URL or a log line.

### Files

| Path | What it is |
|---|---|
| `backend/migrations/0002_clip_pool_schema.sql` | Pool tables, helper SQL functions and review views |
| `backend/migrations/0003_clip_pool_rls.sql` | RLS and grants: clients read the ready pool; only the service role writes |
| `backend/migrations/0004_measurement_events.sql` | `events` table, insert-only RLS, dashboard views |
| `backend/migrations/0005_clip_pool_schedules.sql` | pg_cron + pg_net jobs (apply last) |
| `backend/migrations/0006_optional_video_embeddings.sql` | Optional pgvector table; not needed now |
| `backend/supabase/config.toml` | CLI settings: `verify_jwt = false` per function (each one authorises in code) |
| `backend/supabase/functions/_shared/config.ts` | **Every tunable**, in one module (the backend's `Tuning.swift`) |
| `backend/supabase/functions/_shared/*.ts` | Pure logic (clip finder, difficulty, quota, rotation, normalisation, validation, YouTube rules, feed heuristic, Supadata) plus runtime glue (`runtime.ts`, `pool_store.ts`) |
| `backend/supabase/functions/{ingest,enrich,refresh,feed,search,events}/index.ts` | The six Edge Functions |
| `backend/supabase/functions/tests/*_test.ts` | Deno unit tests for the pure logic |

The functions live under `backend/supabase/` so the Supabase CLI can deploy them with
`--workdir backend`. The migrations stay in `backend/migrations/`, numbered after the existing
0001 and marked "FOR REVIEW ONLY", as 0001 is.

## Tables

| Table | Holds | Written by | Clients |
|---|---|---|---|
| `videos` | The pool, one row per admitted YouTube video: id, channel, title, description, language fields (`default_language`, `default_audio_language`, `audio_match`), duration, `is_short` and `kind`, category and FeedTopic `topic`, `topic_categories`, `published_at`, `fetched_at`, `metadata_refreshed_at`, safety flags (embeddable, privacy, age-restricted, made for kids), transcript status, clip window (start, end, method), difficulty features and `estimated_band` / `band_rank`, a French full-text `search_tsv` | ingest, search, enrich, refresh | read, `ready` rows only |
| `rejected_videos` | Only the id and reason of videos turned away, so they are not re-fetched (kept 27 days) | ingest, search, enrich, refresh | none |
| `channels` | The curated allowlist: language, owner `levels` and `topics` tags, `status` (pending, approved or rejected), statistics, `uploads_playlist_id`, `last_polled_at` | ingest (discovery inserts `pending`), refresh, **the owner** (status and tags) | none |
| `query_bank` | Searches ingest rotates through: query, topic, level, language, `video_duration`, priority, `refresh_days`, status, `last_run_at`, result and admitted counts | the owner; ingest updates run fields | none |
| `chart_state` | When each trending chart last ran | ingest | none |
| `search_cache` | Normalised learner query and language → result video ids, `expires_at`, `hit_count`. **No user id.** | search | none |
| `search_usage` | Live searches per user per UTC day. **No query text.** Kept 7 days. | search | none |
| `quota_ledger` | Units (YouTube, Pacific day) and credits (Supadata, UTC day) by kind | all scheduled functions and search | none |
| `ingest_runs` | One row per scheduled run, with its stats | ingest, enrich, refresh | none |
| `word_frequency` | Optional licensed frequency list for the difficulty estimate (empty until loaded) | the owner | none |
| `events` | Measurement: user id or null, install id, session id, event name, `properties` jsonb, `client_ts`, `received_at`, app version, platform | the `events` function (and RLS-checked direct inserts) | insert only (own rows) |
| `video_embeddings` (0006, optional) | One pgvector embedding per video | (future) | none |

### Views

- **Owner review:** `channel_review_queue` lists pending channels with their pool video count,
  typical estimated band and topics. `popular_learner_queries` lists cached learner searches
  that were hit at least 3 times, as candidates for the query bank.
- **Dashboard:** `measurement_first_session_completion`, `measurement_retention` (day-1 and
  day-7), `measurement_cards_per_session` and `measurement_learning_card_engagement`. They are
  built on `measurement_install_days` and `measurement_install_cohorts`.

All views are `security_invoker` and revoked from clients.

### SQL helper functions

All of these can be executed by `service_role` only:

- `record_quota_usage`: an atomic ledger increment.
- `try_reserve_youtube_units`: an atomic reservation under a per-kind cap and the day's
  ceiling, used by the concurrent `search` function.
- `consume_search_allowance`: the atomic per-user daily cap.
- `upsert_pool_videos`: inserts new rows as candidates. Existing rows get fresh metadata but
  keep their provenance and enrichment. Rejected ids are skipped.
- `apply_video_refresh`, `enrich_queue`, `feed_candidates`, `search_pool` and
  `touch_search_cache`.

## RLS: who can do what

- **Clients** (anon and authenticated) can `select` from `videos` where
  `pool_status = 'ready'`. They can do nothing else on any pool table: there are no grants and
  no policies.
- **Clients can insert events:**
  - a signed-in client only with `user_id = auth.uid()`;
  - an anonymous client only with `user_id is null`.

  Clients can never read events.
- **Only the service role** (the Edge Functions) writes the pool. The helper functions'
  `EXECUTE` is revoked from `public`, `anon` and `authenticated`, because Supabase exposes
  public-schema functions over REST.

These rules were checked against a local Postgres 16 with Supabase-like roles (see Tests).

## Edge Functions

Every function sets `verify_jwt = false` and authorises in code (`config.toml`). This also
keeps them working when the app moves from the legacy anon key to a publishable key. Supabase
retires the legacy keys at the end of 2026, and the gateway's JWT check does not understand
the new ones.

| Function | Caller and auth | What it does |
|---|---|---|
| `ingest` | pg_cron hourly; header `x-okiri-cron-secret` must match `CLIP_POOL_CRON_SECRET` | See below |
| `enrich` | pg_cron every 10 min; cron secret | See below |
| `refresh` | pg_cron daily; cron secret | See below |
| `feed` | The app; any caller (the pool is public data) | See below |
| `search` | The app; live YouTube only with a signed-in session token | See below |
| `events` | The app; anyone; the user id is taken only from a verified token | See below |

**`ingest`**, cheapest sources first, within the day's ingest allowance and a 120 s budget:

1. Trending charts for FR, per category (`videos.list chart=mostPopular`, 1 unit per page of
   50, each chart every 6 h).
2. Approved channels' uploads, longest-unpolled first (`playlistItems.list`, 1 unit per 50,
   each channel every 24 h).
3. Due query-bank searches, paced over the rest of the day (`search.list`, 100 units, with
   `safeSearch=strict`, `relevanceLanguage=fr`, `regionCode=FR`, `type=video` and
   `videoEmbeddable=true`).
4. `videos.list` details in batches of 50, for new ids only.
5. The admission rules, an upsert, and the rejected ids recorded.
6. Channel discovery: unknown channels go to `pending`.
7. The spend goes into `quota_ledger` and the run into `ingest_runs`.

YouTube's `quotaExceeded` stops the run.

**`enrich`**: transcripts, clip windows and difficulty for the next due candidates, within the
Supadata daily cap. It works on curated channels first, then French audio, then learner-search
results, then the newest. The outcomes are in "Admission and enrichment rules".

**`refresh`**:

- re-fetches video metadata older than 27 days (`videos.list`, from the refresh reserve);
- deletes videos that are gone, private, non-embeddable or age-restricted;
- deletes videos of channels the owner rejected;
- deletes anything not refreshed for 30 days;
- refreshes channel statistics;
- purges old rejected ids and search counters.

**`feed`**: `GET ?level=A2&stretch=0&kinds=short,clip&topics=music:0.8&exclude=…&limit=30&seed=…`
or `POST` with the same fields as JSON (for long `exclude` lists, up to 400 ids). It returns
FeedItem-shaped JSON (see the iOS plan).

**`search`**: `POST { "q": "…" }`. The order is:

1. normalise the query;
2. search the pool (French full-text);
3. check the shared cache (folded query);
4. if still not enough results, and the caller is signed in: check the per-user cap (10 a
   day), reserve 101 units from the user-search reserve, run a live `search.list` (strict,
   French) and `videos.list`.

Admitted hits join the pool as `user_search` candidates (with no query stored) and are cached
for 72 h. Pool results come first, then live ones. `live.status` reports what happened, so the
app can be honest:

| `live.status` | Meaning |
|---|---|
| `cache` | Served from the shared cache |
| `live` | A live YouTube search ran |
| `pool_sufficient` | The pool had enough results |
| `sign_in_required` | Not signed in, so no live search |
| `daily_cap` | The learner's daily cap is reached |
| `quota` | The day's search reserve is spent |
| `no_key` | No YouTube key is configured |
| `error` | The live search failed |

**`events`**: `POST { "events": [ … ] }`. It takes up to 100 events and a 256 KB body. Each
event is validated (see "Measurement"). Good events are stored and bad ones are reported by
index and reason.

The scheduled functions answer `202` straight away and keep working in the background
(`EdgeRuntime.waitUntil`), so pg_net's short HTTP timeout never cuts a run. Add `?wait=1` to
wait for the result, for manual runs.

### Admission and enrichment rules

These port `FeedSourceService.item(from:)`, `YouTubeService.safeVideos` and
`FeedModel.prepareClip`. The thresholds mirror `Tuning.swift`, MARK Feed.

- **Every video** must be embeddable and **public**, not age-restricted (`ytAgeRestricted`),
  and not live (it needs a duration).
- **A Short** is 1–180 s **with French audio**: `defaultAudioLanguage`, else
  `defaultLanguage`, is `fr…`.
- **A clip source** is 240 s – 3 h. French audio is admitted. Other or unknown audio is
  admitted only as `requires_target_transcript`, and enrich then removes it unless native
  French captions exist. Set `admitUncertainAudioClips = false` to skip those videos and the
  transcript credits they cost.
- **Pool-only rule:** a video from an **approved French channel** with no audio tag at all
  counts as French audio. A video from a **rejected** channel never enters.
- **Videos in between** (180–240 s) are skipped, as in the app.
- **Enrich outcomes:**

  | Supadata outcome | Result |
  |---|---|
  | Native French captions | Ready, with a ClipFinder window (clips only) and a difficulty estimate |
  | No French captions, French audio | Ready, with the fallback window and no estimate |
  | No French captions, audio uncertain | Removed |
  | Video gone or restricted | Removed |
  | Transient failure | Retried with backoff (6 h, 12 h); after 3 attempts, handled as "no French captions" |

  A French-audio candidate still waiting after 48 h (cap reached, or no key) is served
  without a window, and the app cuts the clip on the device as it does today.
- **Supadata:** the backend uses the universal `GET /v1/transcript?url=…&lang=fr&mode=native`;
  the app still calls the legacy `/v1/youtube/transcript`. `mode=native` never generates an AI
  transcript, which would cost 2 credits a minute. As in the app, a reply counts only when its
  `lang` is French (talkmedia-10-1), and a listed French variant (for example `fr-CA`) is asked
  for once. Provider-translated and AI-translated captions are **not** used: they describe a
  translation, not the speech.

### Difficulty (v1, uncalibrated)

Difficulty is computed on the speech the learner hears: the clip's window, or the whole
transcript when the window has too little speech, or a Short's whole transcript. It has three
features:

- **speech rate**: words per second over the spoken span, mapped from 1.5–3.5 to 0–1;
  weight 0.45;
- **mean sentence length**: words per sentence, 5–20 to 0–1, weight 0.2. It is skipped when
  captions carry no punctuation (auto captions);
- **rarity**, weight 0.35:
  - with the owner's frequency list loaded, the share of words outside the top 2,000
    (0.05–0.30);
  - without one, the share of words of 9 or more letters (0.03–0.15), a language-agnostic
    proxy, because no French word list is authored here.

The weights renormalise over the features present. The score (0–1) maps to A1 | A2 | B1 | B2
| C1 at the cut points 0.2, 0.4, 0.6 and 0.8. C2 is never estimated. Fewer than 40 words gives
no estimate.

**The cut points are placeholders.** The band is stored as `estimated_band`, and the feed sends
`levelIsEstimate: true`, so the app must label it as an estimate (workplan: "never print a
number the engine cannot defend").

**Calibration** (owner task):

1. Rate 100–200 pool clips by hand, about 30 per band.
2. Fit the ranges and cut points in `config.ts`.
3. Bump `difficulty.version`.
4. Re-enrich: set `transcript_status = 'pending'` on the ready rows.

Loading a frequency list such as Lexique 3 (CC BY-SA 4.0, so attribution applies) into
`word_frequency` switches the rarity feature to it automatically.

## Schedules: pg_cron + pg_net

Migration 0005 creates four jobs. Each calls `public.clip_pool_invoke(fn)`, which reads the
project URL and the cron secret from **Vault** and POSTs to the function.

| Job | Schedule (UTC) | Does |
|---|---|---|
| `clip-pool-ingest` | `7 * * * *` (hourly) | ingest |
| `clip-pool-enrich` | `*/10 * * * *` | enrich |
| `clip-pool-refresh` | `23 3 * * *` (daily) | refresh |
| `clip-pool-housekeeping` | `41 4 * * *` | Expired cache rows and pg_cron history (SQL only) |

**Why pg_cron rather than an external scheduler:**

- It is Supabase's documented way to schedule Edge Functions. The dashboard's
  **Integrations → Cron** page manages the same jobs.
- The schedule lives in the database, versioned in this repository and reviewable as SQL.
- No new vendor.
- It can be paused in one statement:
  `update cron.job set active = false where jobname like 'clip-pool-%';`

## YouTube quota budget

The key has **10,000 units a day**, reset at **midnight Pacific time**. The ledger's YouTube day
is the Pacific date. Costs:

- `search.list`: 100 units;
- `videos.list`, `playlistItems.list` and `channels.list`: 1 unit per call of up to 50 items.

The day is split so that no consumer can starve another (`quota.ts`, all values in
`config.ts`):

| Share | Units | Spent by |
|---|---|---|
| Safety margin | 500 | nobody |
| User-search reserve | 2,500 | `search`: about **24 live searches a day app-wide** (101 each), which is why the cache and the pool-first order matter |
| Refresh reserve | 300 | `refresh`: up to 15,000 videos re-checked a day, enough for a pool of about 400,000 on a 27-day cycle |
| **Ingest allowance** | **6,700** | `ingest`, hour by hour, against what the ledger says was already spent today |

**What 6,700 units buy with 1,000 approved channels** (each polled daily):

- **Worst case**, as reserved by the code (`describeDailyPlan`, tested):
  - 1,000 units for polls;
  - up to 1,000 for details;
  - 18 or more for charts;
  - which leaves **46 searches a day**.
- **Typical:** a channel posts about one video a day, so details cost about 1,000 / 50 = 20
  units. That leaves about **55 searches a day**.
- **Charts:** 9 categories × up to 2 pages × 4 runs a day = up to 72 units.

**The query bank at that rate:** 1,000 queries every 14 days needs about 72 searches a day
(7,200 units). On the free tier the bank therefore cycles about every 18–22 days. Either:

- **apply for the YouTube quota increase now** (the owner decision says "early"), then raise
  `YOUTUBE_DAILY_QUOTA` and `YOUTUBE_USER_SEARCH_RESERVE` as secrets, with no redeploy; or
- poll channels every 48 h (`channelPollIntervalHours`).

**Pacing:** searches are spread over the hours left in the Pacific day (`pacedSearches`), so
the first runs of a day do not spend what later chart and channel runs need.

## Cost notes

**Supadata.** Plans on supadata.ai/pricing (checked 7 December 2026):

| Plan | Price | Credits a month | Rate limit |
|---|---|---|---|
| Free | free | 100 | 1/s |
| Basic | $5 a month, billed annually | 300 | — |
| Pro | $17 a month | 3,000 | — |
| Mega | $47 a month | 30,000 | — |

- One native transcript costs 1 credit. A French-variant retry costs a second.
- The pricing page says a 206 ("no transcript") is billed. Server errors are not.
- **The default cap is 100 credits a day, about 3,000 a month, which matches Pro.** 300 a day
  needs Mega. Set it with the `SUPADATA_DAILY_CAP` secret.
- `requestSpacingMs` (1.1 s) keeps within the free plan's 1 request per second.
- The app's own subtitle fetches still use the app's Supadata key on the device, so they are
  extra.

**Supabase:**

- `events` grows fastest. It has a BRIN index on `received_at` for cheap retention deletes,
  but no retention policy is set (an owner decision).
- Edge Function invocations: about 24 ingest + 144 enrich + 1 refresh a day, plus the app's
  feed, search and events calls.

**YouTube:** free within quota.

## Channel curation

**No channel id is invented anywhere.** The `channels` table starts empty.

- **Discovery is automatic.** When ingest admits a video from a channel the table does not
  know, it fetches the channel's statistics (`channels.list`, 1 unit per 50) and inserts it as
  `status = 'pending'` (at most 50 a run). Discovery never approves.
- **Owner review** takes about 10 minutes a week, in the SQL editor or the Table Editor:
  1. `select * from public.channel_review_queue limit 50;`
     It lists pending channels ordered by how many admitted pool videos came from them, with
     subscribers, country, typical estimated band and topics.
  2. Open the `url`, watch a minute or two, and check that it is French-speaking, suitable and
     not reuploaded content.
  3. To approve, with optional tags:

     ```sql
     update public.channels
        set status = 'approved', levels = '{A2,B1}', topics = '{music}',
            reviewed_at = now(), review_note = '…'
      where id = 'UC…';
     ```

     To reject:

     ```sql
     update public.channels
        set status = 'rejected', reviewed_at = now(), review_note = '…'
      where id = 'UC…';
     ```

     The next refresh deletes a rejected channel's videos, and ingest never admits them again.
  4. To add a channel you know: insert its real id (copied from YouTube) with
     `status = 'approved', discovered_via = 'owner'`. Ingest polls it within the hour.
- **Approved channels** are polled daily (uploads playlist, 1 unit), and their untagged videos
  count as French audio.

## Query bank

- **Seed:** only the app's six existing suggested searches (`WatchCatalog.suggestedSearches`,
  copied verbatim, `source = 'app_catalog'`). The workplan rule is "Do not invent French".
- **The 1,000+ topic × level bank** goes through the French authoring pipeline: specialist,
  simulated student, re-review. The owner imports it with `insert into public.query_bank`, one
  row per query, with the columns `query, topic, level, video_duration, priority`.
- **Learner searches** never enter the bank automatically. `popular_learner_queries` shows
  cached queries hit 3 or more times, for the owner to promote (`source = 'learner_searches'`).
- **Pruning:** `last_result_count` and `last_admitted_count` show which queries bring nothing.
  Set those to `status = 'paused'` or `'retired'`.

## YouTube API terms

- **Stored data is refreshed or deleted within 30 days.**
  - `refresh` re-fetches at 27 days and rewrites `metadata_refreshed_at`.
  - A row that could not be refreshed by day 30 is deleted.
  - Rejected ids keep no metadata and are purged at 27 days.
  - Channel statistics follow the same cycle.
- **Playback stays in YouTube's embedded player.** Only embeddable videos are admitted, and
  `safeSearch=strict` is used on every search.
- **To review:**
  - **Transcripts** come from Supadata, a third party reading YouTube captions. The backend
    stores only derived numbers (window, rate, sentence length, rarity share, band), never the
    caption text.
  - **Whether derived difficulty data is acceptable under YouTube's Developer Policies** is a
    question for the owner's legal review. This document is not legal advice.

## Measurement

**Identity:**

- The app generates a random **install id** (UUID, stored on the device) and a **session id**
  (8–64 characters, `[A-Za-z0-9_-]`).
- Before sign-in, events are anonymous: `user_id` is null.
- After sign-in, the `events` function sets `user_id` from the verified session token. It is
  never taken from the body.

**Event catalogue** (`config.ts`, `events.catalog`; names outside it are rejected one by one):

`app_open`, `session_start`, `session_end`, `onboarding_step`, `first_session_start`,
`first_session_complete`, `feed_card_view`, `feed_card_engage`, `feed_card_skip`,
`learning_card_view`, `learning_card_answer`, `lesson_start`, `lesson_complete`,
`search_submit`, `search_result_open`, `video_watch`, `word_tap`, `level_up`.

**Property conventions** the dashboard reads:

- `feed_card_view`: `{ kind, itemId, position }`.
- `learning_card_view` and `learning_card_answer`: `{ kind, correct }`, where `kind` is one of
  `quickCheck`, `microLesson`, `speakPrompt`, …
- **`search_submit` must not carry the query text.** Search history stays on the device. Send
  `{ resultCount, intent }` only.

**Limits:**

- 100 events and 256 KB per batch;
- 32 properties, at most 4 KB serialised;
- property values are scalars or short arrays; strings up to 512 characters;
- `clientTs` no older than 30 days and no more than 1 day ahead.

**Dashboard:** query the `measurement_*` views in the SQL editor, or point any BI tool at the
database. Days are UTC days of the client timestamp.

| View | Shows |
|---|---|
| `measurement_first_session_completion` | Installs that started vs completed the first session, by day |
| `measurement_retention` | `returned_d1` and `returned_d7` by cohort day (d7 is meaningful once cohort day + 7 has passed) |
| `measurement_cards_per_session` | Average and median feed cards viewed per session, by day |
| `measurement_learning_card_engagement` | Views, answers, correct answers and answer rate, by learning-card kind and day |

## Secrets the owner must add (names only)

**Edge Function secrets:** Dashboard → project **Okiri** → **Edge Functions → Secrets**
(`/dashboard/project/ubclvjqvddglcsvgxlaz/functions/secrets`), or
`supabase secrets set NAME=… --project-ref ubclvjqvddglcsvgxlaz`.

| Name | Required | Used by | Notes |
|---|---|---|---|
| `YOUTUBE_API_KEY` | yes | ingest, refresh, search | A **server** key restricted to "YouTube Data API v3". Preferably in its own Google Cloud project, so the quota is not shared with the app's client key (open question 2). |
| `SUPADATA_API_KEY` | yes, for enrich | enrich | Without it, enrich only promotes waiting French-audio videos after 48 h |
| `CLIP_POOL_CRON_SECRET` | yes | ingest, enrich, refresh | A random value, for example `openssl rand -hex 32`. The same value goes in Vault (below). |
| `YOUTUBE_DAILY_QUOTA` | no | all | Raise after a quota increase (default 10000) |
| `YOUTUBE_USER_SEARCH_RESERVE` | no | ingest, search | Default 2500 |
| `SUPADATA_DAILY_CAP` | no | enrich | Default 100 |
| `USER_SEARCH_DAILY_CAP` | no | search | Default 10 |

`SUPABASE_URL` and the service-role or secret keys are provided by the platform.

**Vault secrets** (for pg_cron), created in **SQL Editor** (or Integrations → Vault):

```sql
select vault.create_secret('https://ubclvjqvddglcsvgxlaz.supabase.co', 'project_url');
select vault.create_secret('<same value as CLIP_POOL_CRON_SECRET>', 'clip_pool_cron_secret');
```

## Deploy steps (for the owner to approve, in order)

Nothing here has been run.

1. **Review** this document, the migrations and the functions.
2. **Apply for the YouTube quota increase.** This is independent of the rest and takes the
   longest.
3. **Add the Edge Function secrets** (table above).
4. **Apply migrations 0002, 0003 and 0004** in the SQL editor, in order. Each runs in one
   transaction and is safe to re-run. Then run the verification queries at the end of each
   file.
5. **Deploy the six functions** with the Supabase CLI, from the repository root:

   ```sh
   for f in ingest enrich refresh feed search events; do
     supabase functions deploy "$f" --workdir backend --project-ref ubclvjqvddglcsvgxlaz
   done
   ```

   `verify_jwt = false` is read from `backend/supabase/config.toml`.
6. **Approve a first handful of channels** (see "Channel curation"), or let one ingest run
   discover some.
7. **Run once by hand** and look at the result:

   ```sh
   curl -X POST "https://ubclvjqvddglcsvgxlaz.supabase.co/functions/v1/ingest?wait=1" \
        -H "x-okiri-cron-secret: $CLIP_POOL_CRON_SECRET"
   ```

   Then check `select * from ingest_runs order by id desc;`, `select * from quota_ledger;`, and
   `select kind, pool_status, count(*) from videos group by 1, 2;`. Do the same for `enrich`.
8. **Create the two Vault secrets**, then **apply 0005** to schedule the jobs. Check them with
   `select * from cron.job where jobname like 'clip-pool-%';`.
9. **Regenerate `backend/types.ts`:**
   `supabase gen types typescript --project-id ubclvjqvddglcsvgxlaz > backend/types.ts`.
10. **Rollback, if needed:**
    1. Pause the jobs (`update cron.job set active = false …`), or `cron.unschedule` them.
    2. Delete the functions in the dashboard.
    3. Drop the new tables, views and functions (all created by 0002–0005). Nothing existing is
       altered by these migrations.

0006 (embeddings) is not part of this deploy.

## iOS integration plan (pass 3)

Nothing under `ios/` was changed by this work. This is the plan for the iOS engineers.

1. **`FeedSourceService` gains a backend source**, tried first.
   - Add `PoolFeedService`, view-free, in `Services/`. It calls the `feed` function through
     `SupabaseManager.client.functions.invoke("feed", …)` with POST, sending:
     - `level`: the learner's level;
     - `stretch`;
     - `kinds`: `short` and/or `clip`, minus hidden kinds;
     - `topics`: `FeedTaste` affinities;
     - `exclude`: recently seen ids, capped at `Tuning.feedSeenCap`;
     - `limit`;
     - `seed`.
   - The fetch order is:
     1. the pool;
     2. the existing direct-YouTube path (charts plus session-capped Shorts searches), when the
        pool answers nothing or fails;
     3. the curated fallbacks (`WatchCatalog.curated`).

     News stays on `NewsService`. `FeedSourceBatch` gains an origin for Diagnostics.
2. **Decoding.** The response items use `FeedItem` field names: `id` (`yt:<id>`), `kind`,
   `topic`, `level`, `title`, `source{creator, platform, url}`, `publishedAt`, and
   `video{videoId, durationSeconds, clipStart, clipEnd, isShort, thumbnailUrl,
   isTargetLanguageAudio, requiresTargetTranscript}`. They also carry `levelIsEstimate`,
   `difficulty{score, wordsPerSecond}` and `origin`.
   - Add a decoding test from fixture JSON in `FeedEngineTests`.
   - `level` is an **estimate**. If the ranker uses it for level fit, the UI must label it
     ("≈ A2"), or it should stay out of the UI until calibration.
3. **Clips.** When `clipStart` and `clipEnd` arrive, `FeedModel.prepareClip` skips `ClipFinder`
   but still fetches the transcript for subtitles. When they are null, nothing changes.
4. **Tuning.** Add a MARK Feed backend block: enable flag, page size, request timeout, and a
   fallback threshold. Mirror the band and window constants only where the device needs them.
5. **Search.** The smart-search "Videos" source calls the `search` function instead of
   `YouTubeService.search`, and renders pool results first. It shows `live.status` honestly:
   - `daily_cap`: "More video results tomorrow";
   - `sign_in_required`: shows the pool results only.

   A search still raises the topic in For you, on the device.
6. **Measurement.**
   - Add a small `Telemetry` service: an install id (generated once, kept across launches), a
     session id, a persisted queue, and a batch flush (100 or fewer) on backgrounding and on
     size.
   - Use only catalogue names, and never send search text.
   - Instrument `first_session_start`/`complete`, `feed_card_view`, `learning_card_view` and
     `learning_card_answer` first, because they feed the four dashboard numbers.
7. **Later.** Once the pool is proven, remove `EXPO_PUBLIC_YOUTUBE_API_KEY` from the app: a key
   in the binary can be extracted. Then remove the direct-YouTube fallback, or keep it behind a
   flag.

## Tests

`backend/supabase/functions/tests/` holds 71 Deno tests of the pure logic:

- **The ClipFinder port:** the same seven cases as the app's `FeedEngineTests` (MARK
  ClipFinder), on the same synthetic transcripts, plus two backend cases.
- **Difficulty estimation.**
- **Quota:** the Pacific day, allowances, the in-run budget, overrides and pacing.
- **Query rotation.**
- **Search normalisation.**
- **Event validation.**
- **YouTube admission rules and request parameters.**
- **The feed heuristic and FeedItem JSON.**
- **Supadata parsing and status mapping**, with a stubbed fetch.

Run them with:

```sh
cd backend/supabase/functions && deno test tests/
```

**Verification on 7 December 2026.** Deno was not available in the build container, and
installing it was not permitted. Instead:

- All 71 tests ran unchanged under Node 22's built-in TypeScript stripping, with a small shim
  for `Deno.test` and `jsr:@std/assert`. **71 passed.**
- A smoke harness imported all six functions with a fake supabase-js and a stubbed `fetch`, and
  drove each end to end. It covered:
  - auth refusals;
  - `user_id` only from the session;
  - a cache hit with no YouTube call;
  - the per-user cap;
  - the ledger by kind;
  - a clip window of 30–70 s from a synthetic transcript;
  - refresh deleting a gone video.

  **All passed.**
- Migrations 0001–0005 were applied to a **local** Postgres 16 with Supabase-like roles, an
  `auth` stub, and `cron`/`net`/`vault` stubs. They applied, re-applied cleanly, and their
  functions, views and RLS behaved as described.

`deno check` (full type-checking) has **not** been run and should be run once Deno is
available.

## Open questions and owner decisions

1. **Quota split.** The defaults are: 2,500 units a day for learners' live searches (about 24
   a day app-wide, plus the cache); 10 live searches per learner per day; 6,700 for ingest.
   Apply for the quota increase now.
2. **The YouTube key.** Use a separate Google Cloud project for the backend key, so that the
   app's remaining direct calls do not spend the pool's quota. The quota increase is per
   project.
3. **Supadata.** Choose the plan and the daily cap (default 100, matching Pro). Decide whether
   to spend credits on Shorts (`enrichShorts`, default on) and on uncertain-audio clips
   (`admitUncertainAudioClips`, default on, as in the app).
4. **Store transcripts server-side?** This would save the device's own Supadata calls and
   enable "clips where it's used" for meaning cards. It needs a terms review. The default is
   not stored.
5. **Difficulty calibration and a frequency list.** Rate clips by hand, and pick a licence
   (Lexique 3 is CC BY-SA). Until then the band is an uncalibrated estimate. Should the app
   show it at all?
6. **The query bank.** Author 1,000+ French queries through the pipeline, and decide whether
   to promote learner queries from `popular_learner_queries`. That view holds no user ids, but
   confirm it is acceptable under "search history stays on the device".
7. **Anonymous learners** get pool and cache results only; live search needs sign-in. Is that
   right, given guest mode is excluded?
8. **Events.** Agree the catalogue and properties with the iOS engineers, and set a retention
   period (none is set). Direct REST inserts are allowed by RLS, as asked ("clients may insert
   their own events"); revoke them to force the validated function path?
9. **The legacy anon key** retires at the end of 2026. The app still uses
   `EXPO_PUBLIC_SUPABASE_ANON_KEY`; move it to a publishable key. The new functions do not
   depend on the gateway's JWT check either way.
10. **Migration 0001** is not in the live migration history. Was it applied by hand?
11. **Channel `levels` and `topics` tags** are stored but not yet used by the v1 feed. They
    could later act as a prior for the band of videos with no transcript.
12. **Content scope.** Made-for-kids videos are admitted, with the flag stored. Charts are for
    FR only; Belgian, Canadian and Swiss charts are an option. Videos between 180 and 240 s are
    skipped everywhere, search included, as in the app.
13. **Docs index.** Add this document to `docs/README.md`'s table. It was not edited, to stay
    inside the agreed paths.
