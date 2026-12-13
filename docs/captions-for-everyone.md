# Captions for everyone (shared pool captions)

8 December 2026. Owner: "our captions are not showing like there is nothing to click on or anything to
learn… we need to nail the video captions."

**13 December 2026 · French candidate.** The owner confirmed prior permission for the integrated player and caption experience. Keep the same presentation for review and release. Check specific rights and data handling against the [quota evidence checklist](youtube-quota-application.md). The original deployment notes below are historical. They do not establish the status of any hosted service today.

## The problem

Learners start signed out: the app opens straight into the feed and an account comes later. Captions
were fetched only through `transcript-proxy`, and that needs a signed-in, non-anonymous Supabase user:

- `ios/Okiri/Services/TranscriptService.swift` → `ProxyClient.get` returns nil without
  `SupabaseManager.accessToken()`, so every provider stage fails with `.noKey`;
- `backend/supabase/functions/_shared/proxy.ts` refuses the anon key (`401 sign in required`);
- the backup path (`EXPO_PUBLIC_RORK_API_BASE_URL`) is empty in the build.

So a signed-out learner got no captions on any video: nothing to tap, nothing to learn.

Meanwhile the server already pays once per pool video for its native French transcript: `enrich`
(Supadata, `mode=native`) fetches it for difficulty and the clip window (72 of 84 ready videos had
`transcript_status = 'native'` today) but kept only counts and windows, not the timed lines.

## The design

Store each pool video's timed native captions once, serve them to every learner with the public
project key.

```
enrich (pg_cron) ──fetchNativeTranscript──▶ Supadata          (already paid, unchanged)
       └─ storeEnrichCaptions ──upsert──▶ video_captions      (NEW: keep the lines)

app ──GET /functions/v1/captions?videoId=&lang=fr  (apikey: public key, no user)
       captions ─▶ videos row? served state? same language?   no → 404 not_in_pool
                ─▶ video_captions fresh row?                  yes → 200 (no spend)
                ─▶ enrich said 'none'?                        yes → 200 none (no spend)
                ─▶ per-IP day allowance, GLOBAL day cap       full → 429 / 503 (fallback only inside hard age limit)
                ─▶ Supadata once (enrich's code) → store → 200
```

### Backend

| Piece | File |
|---|---|
| Table `video_captions` (video_id, lang) → `segments` jsonb `[{start, dur, text}]` (seconds), `source` ('native' / 'none' / 'unavailable'), `track_lang`, `fetched_at`, `expires_at`. FK to `videos` with `on delete cascade`, so only pool videos ever have rows. RLS on, **no client policy** (service role only). Daily prune job for long-expired rows and per-IP counters. [Held 0074](../backend/tools/beta/README.md#caption-retention-review) would remove native and reverse rows on the first daily cleanup at age 30 days or later. | `backend/migrations/0025_video_captions.sql` |
| Pure handler (pool check, cache, caps, limits, reply shape) | `backend/supabase/functions/_shared/captions.ts` |
| Runtime wiring + the enrich hook `storeEnrichCaptions` | `backend/supabase/functions/_shared/captions_store.ts` |
| The function | `backend/supabase/functions/captions/index.ts` (`verify_jwt = false` in `backend/supabase/config.toml`; in the `deno.json` check task) |
| Enrich: two one-line calls after each native fetch (main queue and lexicon backfill) | `backend/supabase/functions/enrich/index.ts` |
| Constants | `CONFIG.captions` in `backend/supabase/functions/_shared/config.ts` |
| Tests | `backend/supabase/functions/tests/captions_test.ts` |

Rules the handler keeps:

- **Pool only.** A `videos` row must exist, with `pool_status` in `CONFIG.captions.servedPoolStatuses`
  (`ready`, `candidate`) and `language` equal to the requested language (a configured one). Anything
  else is `404 {status:"not_in_pool"}` before any counter or fetch. It is never a proxy for arbitrary ids.
- **Cache first.** A fresh row is served with no counter beyond the per-IP request limit. Positive rows
  live `cacheTtlDays` (30); "no native captions" `noneTtlDays` (7); "gone/restricted" `unavailableTtlHours` (24).
  When a refresh cannot run, a stale row can be returned only inside the 30-day hard limit measured from `fetched_at`. This applies even if `expires_at` is missing. HTTP cache lifetime is capped at the remaining age. Reverse tracks have a separate `updated_at` check and no HTTP caching.
- **Withdrawal.** The [read-only trace](../backend/tools/video-rights/README.md) checks retained rows independently. The shared native, signed-in proxy and reverse paths have different checks and pruning rules. Test each path and actual removal separately.
- **No spend when enrich already knows.** `transcript_status = 'none'` (enrich found no native captions)
  answers `none` without a fetch.
- **On-demand fetch, bounded.** Per-IP daily allowance (`perIpDailyOnDemand` = 30), then the global
  daily counter `captions_on_demand` (`onDemandDailyCap` = 300, secret override
  `CAPTIONS_ON_DEMAND_DAILY_CAP`) through the existing `consume_daily_counter` (migration 0011), then
  one credit of the **shared Supadata day** (counter `supadata_credits`, the same one transcript-proxy
  and the lessons' clip checks take since wave 4's security hotfix: `CONFIG.proxy.transcript.globalDailyCredits`
  = 60, secret override `SUPADATA_PROXY_DAILY_CREDITS`), so the captions function can never spend past
  the global Supadata cap. All three fail **closed**. Credits are also written to the Supadata ledger
  (`quota_ledger`, provider `supadata`, kind `captions`), where enrich counts the day's spend. The fetch is enrich's own `fetchNativeTranscript` (native mode, French-variant retry)
  with a shorter timeout (`requestTimeoutMs` = 6 s; the app waits `Tuning.captionsRequestTimeout` = 15 s).
- **Per-IP request limit** (`perIpHourlyRequests` = 600/hour, cache hits included; generous because
  carrier NAT shares addresses). Fails **open** so a counter outage never takes captions away.
  Counters hold a day-salted SHA-256 prefix of the address, never the address, and are pruned after a day.
- **Owner backfill.** A request carrying the scheduler secret (`x-okiri-cron-secret` =
  `CLIP_POOL_CRON_SECRET`) skips the per-IP limits; both global caps still apply (raise
  `SUPADATA_PROXY_DAILY_CREDITS` for a large backfill).
- **Two caches, one fetch (after the wave 4 merge).** Wave 4 gave transcript-proxy its own shared
  `transcript_cache` (migration 0020) in the provider's reply shape; this function keeps `video_captions`.
  Enrich writes both from one fresh native response with the same fetch time. Reusing a first-play track
  writes neither store and cannot restart the retention period. The app asks `captions` first with the
  public key. A verified pool response with no native lines may lead to other sources. The signed-in
  proxy separately checks eligibility before every cache read or fetch. Deploy migration 0073 before
  that proxy. A missing guard must leave the request unavailable.

Reply (`application/json`, always):

```json
{"status":"ok","videoId":"…","lang":"fr","trackLang":"fr","source":"native",
 "segments":[{"id":"captions-<videoId>-0","text":"…","start":0.5,"duration":1.25}],"fetchedAt":"…"}
```

`status:"none"` (with `segments: []`) means the video has no native captions. Errors: 400 bad id or
language, 404 `not_in_pool`, 429 `rate_limited` (with `retry-after`), 503 `cap_reached` / `unavailable`.
Segment fields mirror the app's `TranscriptSegment` (id, text, start, duration; seconds).

### App

`TranscriptService.fetch` now asks the shared captions **first for every video**, with the project URL
(`Config.EXPO_PUBLIC_SUPABASE_URL` + `/functions/v1/` + `Tuning.captionsFunction`) and the public key
(`Config.EXPO_PUBLIC_SUPABASE_ANON_KEY` in `apikey`; also the bearer when it is a legacy JWT anon key).
No user session is attached to shared lookups, so they work signed out.

- lines → `.segments(…, language: .french, origin: .nativeFrench)`: tappable French lines, done;
- `none` → counts as an answer, then the existing chain may still find translated/English captions
  (signed-in learners); signed out it ends as `.noCaptions`;
- 401, 403, 404 or 410 ends the request. Do not call the proxy or the backup service.
- A limit, malformed response or outage cannot authorize a backup. The retry path checks the shared endpoint again.

Both caption surfaces go through `TranscriptService.fetch`: the feed card (`FeedModel.prepareClip` via
`FeedSources.live.transcript`, which fills the tappable subtitle line) and the Watch player
(`WatchPlayerView.loadTranscript`). Nothing else gates them on sign-in. Tests:
`ios/OkiriTests/SharedCaptionsTests.swift`.

## Deploy (in this order)

Project ref `ubclvjqvddglcsvgxlaz`, CLI with `--workdir backend` as in `docs/backend-clip-pool.md`.

1. **Migration.** Apply `backend/migrations/0025_video_captions.sql` (SQL editor or `apply_migration`).
   Independent of 0020–0024. Run its verification queries.
2. **`captions` function.**
   `supabase functions deploy captions --workdir backend --project-ref ubclvjqvddglcsvgxlaz`
   (verify_jwt = false comes from `config.toml`; check the dashboard shows it off). It reads the existing
   `SUPADATA_API_KEY` and `CLIP_POOL_CRON_SECRET`; optional `CAPTIONS_ON_DEMAND_DAILY_CAP`.
   Smoke test with the publishable key:
   ```bash
   curl -s "https://ubclvjqvddglcsvgxlaz.supabase.co/functions/v1/captions?videoId=<ready id>&lang=fr" \
     -H "apikey: $PUBLISHABLE_KEY" | head -c 400          # 200 ok with segments
   curl -s -o /dev/null -w '%{http_code}\n' \
     "https://ubclvjqvddglcsvgxlaz.supabase.co/functions/v1/captions?videoId=aaaaaaaaaaa&lang=fr" \
     -H "apikey: $PUBLISHABLE_KEY"                         # 404 (not in the pool)
   ```
3. **`enrich` redeploy** (so new pool videos store their captions as they are enriched):
   `supabase functions deploy enrich --workdir backend --project-ref ubclvjqvddglcsvgxlaz`.
   If the other workstream's enrich changes are deployed separately, merge first: the change here is
   one import and two `storeEnrichCaptions(…)` lines.
4. **Backfill** the ready videos enrich already transcribed (below).
5. **App build** (Rork from `main`): the `TranscriptService` change. Steps 1–2 must be live first;
   before they are, the app's captions call gets a 404 and falls through to the old chain (no regression).

### Backfill (owner runs it; about one Supadata credit per video)

Without a backfill nothing breaks: the first learner to open each video fetches it on demand (inside the
300/day cap). To have every ready video served from the cache straight away, list the ids:

```sql
select v.id
from public.videos v
where v.pool_status = 'ready'
  and v.language = 'fr'
  and v.transcript_status in ('native', 'skipped', 'failed', 'pending', 'retry')
  and not exists (select 1 from public.video_captions c where c.video_id = v.id and c.lang = v.language)
order by (v.transcript_status = 'native') desc, v.id;
```

then call the function once per id with the scheduler secret (skips the per-IP limits; the global cap
still counts), spaced for Supadata's rate limit:

```bash
# ids.txt: one id per line from the query above
while read -r id; do
  curl -s "https://ubclvjqvddglcsvgxlaz.supabase.co/functions/v1/captions?videoId=$id&lang=fr" \
    -H "apikey: $PUBLISHABLE_KEY" -H "x-okiri-cron-secret: $CLIP_POOL_CRON_SECRET" \
    | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d.get("videoId"), d.get("status"), len(d.get("segments", [])))'
  sleep 1.2
done < ids.txt
```

About 72 native videos today → about 72 credits (a French-variant retry costs a second credit), well
inside one day's cap. Videos with `transcript_status = 'none'` are skipped by the function at no cost.
Check with the verification queries at the end of the migration.

## Cost bounds

- **Enrich:** unchanged. It already fetched each pool video's transcript once; storing the lines adds
  one upsert, no credit.
- **Cache hits:** free (one row read plus the per-IP counter).
- **On-demand fetches:** at most `onDemandDailyCap` (300) per UTC day for all callers together, each at
  most 2 credits (native + one French variant) → **≤ 600 credits/day worst case**; in practice ~1 credit
  per new pool video, once per 30 days. Lower it at any time with the secret `CAPTIONS_ON_DEMAND_DAILY_CAP`
  (0 = stored captions only). One address can trigger at most 30 fetches a day.
- **Scope:** only ids already in the pool, which ingest admitted under its own caps; an attacker cannot
  make the function spend on arbitrary videos.
- Visible in `daily_counters` (`captions_on_demand`) and `quota_ledger` (`supadata` / `captions`).

Note: concurrent first requests for the same uncached video can each fetch it (no lock); the cap bounds
this, and after the first answer every request is a cache hit.

## What still stops a signed-out learner from tapping captions

- **Videos outside the pool** (the direct YouTube path and the curated stand-ins used when the pool
  feed fails) cannot use this caption chain. The shared endpoint refuses non-pool IDs and the proxy
  requires both a valid session and an eligible video. The pool feed itself works signed out (`feed` accepts the public key).
- **Pool videos with no native French captions** (`transcript_status = 'none'`) still
  show none when signed out: provider-translated and English→French captions need the signed-in proxy
  and `llm-proxy`.
- Lesson comprehension checks (`lesson_store.ts`, `SupabaseSourceTexts`) fetch transcripts from Supadata
  separately; they could read `video_captions` first to save credits (not changed here).

## Reverse videos: AI subtitles through the same function (wave 5)

`GET captions?videoId=&lang=<target>&variant=simple|natural` serves a reverse video's checked target-language
subtitles (`video_ai_subtitles`, migration 0030), made once per video by the hourly `reverse` job from its native
captions (stored here under the native language, 1 Supadata credit through the shared Supadata day). Stored rows only:
nothing is fetched or generated on this path; `natural` falls back to `simple`, never the reverse; the reply carries
`source: "ai"` and `label: "AI subtitles"`. A video that is not a reverse video for that language gets 404. The per-IP
request limit applies as for every caption request. Details: `docs/feed-engine-build-plan.md`, appendix "Reverse videos
and look-alike words first".
