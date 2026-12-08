# Security and cost-abuse audit, 8 December 2026

Scope: the live Supabase project **Okiri** (`ubclvjqvddglcsvgxlaz`) as deployed today from commit
`36ac8db` (`docs/deploy-2026-12-08.md`). Read-only. Nothing live was changed:

- **Database.** Only SELECT queries on `pg_catalog`, `pg_policies`, `information_schema` and function
  definitions.
- **Edge functions.** Read with `list_edge_functions` and `get_edge_function`, plus the function
  logs.
- **Probes.** About 40 single curl requests from this container, either unauthenticated or with the
  public anon key. None reached a paid upstream and none wrote a row. The two write probes were
  built to fail on a CHECK constraint or a missing id.

Deployed code was read from the snapshot. The deploy log's own checks cover the claim that the
bundles match it: CONFIG is byte-identical in every bundle, and four bundles were compared by
script. The three legacy stubs were read back live.

## Summary

| # | Severity | Finding | Blocks beta? |
|---|---|---|---|
| C1 | **Critical** | Paid-API proxies have per-user caps only: no global cap, and the per-user caps are far above normal use. One throwaway account can spend about **$210/day** on OpenRouter + ElevenLabs. Through `transcript/translate` it can drain the **whole monthly Supadata plan in 2 requests** (or run up thousands of dollars a day if auto-recharge is on) | **Yes** |
| H1 | High | Third-party keys exposed earlier (the raw Gemini key returned to anyone with the anon key; `EXPO_PUBLIC_*` keys in old Expo builds) are not confirmed rotated. A leaked key bypasses every guardrail below | **Yes** |
| H2 | High | `translation_cache` is world-readable and world-writable with the anon key. Translator text that users typed is readable by anyone, and anyone can overwrite the shared translations other users see | **Yes** |
| H3 | High | `lessons`: **anonymous** callers can trigger LLM generation with any concept slug and Supadata transcript fetches for any YouTube video. This drains the shared $5/day LLM budget (an outage of every LLM feature until UTC midnight) plus 500 Supadata credits a day | **Yes** |
| H4 | High | `lessons` `op:"outcome"` is unauthenticated and unlimited: 3 anonymous `report:true` calls permanently retire any shared item, and fake perfect outcomes promote junk | **Yes** |
| H5 | High (dormant) | Anonymous `feed` v2 requests write `news_demand`. That steers `news_ingest` to any domain an attacker names, and the stories and images from that domain are then served to every learner | Blocks scheduling `news_ingest` |
| M1 | Medium | `youtube-proxy` and `transcript-proxy` spend outside the shared quota ledgers: 2 accounts exhaust the 10,000-unit YouTube day (feed, search, ingest down) | Yes (part of the C1 patch) |
| M2 | Medium | The "LLM daily budget" is not a real ceiling: `llm-proxy` is not in it, it books estimates instead of real cost, and check-then-spend races | No (launch) |
| M3 | Medium | `events`: anon can insert directly through REST (bypassing the validator), with no rate limit anywhere. This allows unbounded DB growth and can skew the `item_stats` that rank the feed | Revoke direct insert: yes (1 line). Throttle: launch |
| M4 | Medium | A signed-in user's `search` admits videos from **unapproved** channels into the shared pool (they reach everyone's feed after enrich) | No (launch) |
| M5 | Medium | Account creation is the only gate in front of the per-user caps: email sign-up is open, there is no CAPTCHA, and disposable addresses work | No (launch). For beta, consider invite-only |
| L1 | Low | `handle_new_user` and `rls_auto_enable` (SECURITY DEFINER) are executable by anon/authenticated, and 3 functions have a mutable `search_path`. Probed: not exploitable | No (trivial; do it now) |
| L2 | Low | Leaked-password protection is off | No (turn on now if on Pro) |
| L3 | Low | `net.http_*` and `cron.schedule` are executable by anon/authenticated (schemas not exposed, so not reachable) | No |
| L4 | Low | `upsert_user_feed_profile` stores any size of `p_profile` | No |
| L5 | Low | Public read endpoints (`feed`, `search` pool, `originals`, `lexicon`) are unthrottled: DB-load DoS only | No |
| L6 | Low | `youtube-proxy` sends the key in the upstream query string (not logged; prefer the header) | No |
| I1 | Info | Legacy stubs `converse`, `gemini-converse`, `gemini-live-token` are harmless (410 Gone, no secrets read) | — |
| I2 | Info | No secret appears in any response or log. Proxies return only upstream data, never headers or keys | — |
| I3 | Info | RLS is on for all 55 tables. Per-table review below: only `translation_cache` and `events` are wrong | — |

### Fix before beta (in order)
1. **Provider-side hard limits today (no code).** These are the real backstop while the code is fixed:
   - OpenRouter: a credit limit on the key (with a daily or weekly reset if offered).
   - ElevenLabs: usage-based billing off, and a per-key credit limit if the plan offers one.
   - Supadata: auto-recharge **off**.
   - YouTube: restrict the key to the Data API v3.
2. **C1 + M1**: the proxy patch below (global daily caps, tighter per-user caps, a TTS character
   budget, a Supadata `translate` cap, YouTube units booked in the ledger).
3. **H1**: rotate every key listed in H1 and confirm each secret holds a **new** key.
4. **H2**: revoke client access to `translation_cache` (one SQL block; the app degrades to
   device cache plus a live translation).
5. **H3 + H4**: the `lessons` patch (guests reuse only; outcomes need a user and count once per user).
   Then run `lesson_starter` so guests have a library.
6. **M3 (part)**: revoke direct REST insert on `events`.
7. Do now as well, trivially: **L1** SQL, and **L2** if the plan allows it.

**H5** must be fixed before the `originals-news-ingest` cron job is scheduled.

### Fix before public launch
M2, M3 (throttling), M4, M5 (CAPTCHA), L3–L6. Then the C1 follow-ups:
- a shared server-side TTS audio cache;
- replacing `llm-proxy`'s free-form prompts with server-built prompts per feature;
- STT duration caps measured on the server.

---

## Worst-case daily spend if abused

The prices are the project's own (`docs/costs-and-pricing.md`): gpt-4o-mini $0.15 / $0.60 per M
tokens; ElevenLabs multilingual v2 $0.08 per 1,000 characters; Scribe about $0.22 per audio hour;
Supadata 1 credit per native transcript, 30 credits per minute translated, $0.01 per credit
auto-recharge on Pro. A "signed-in account" is a free email sign-up with a confirmed address
(`mailer_autoconfirm` is false; anonymous sign-ins are off).

| Function | Who can call | Cap today | Worst case per day |
|---|---|---|---|
| `tts-proxy` | any signed-in account | 30/min, 800/day per user × 2,500 chars; **no global cap** | 2,000,000 chars = **$160 per account**. One account drains the Pro plan's 1.24M monthly chars in about 17 min |
| `transcript-proxy` | any signed-in account | 12/min, 300/day per user, any video; **no global cap**, not in the Supadata ledger | `transcript/translate` on a 60-min video is 1,800 credits per call. The 3,000-credit plan is gone after **2 calls**; with auto-recharge, 300 calls cost about **$5,400 per account**. Native transcripts alone: 300 credits per account |
| `stt-proxy` | any signed-in account | 12/min, 300/day per user × 10 MB | 10 MB is about 40 min at 32 kbps, so about 200 audio hours ≈ **$45 per account** |
| `llm-proxy` | any signed-in account | 20/min, 600/day per user; 60k chars in, 4,000 tokens out; **no global cap**, not in the LLM ledger | About $0.005 per request with Latin text (≈15k tokens), up to $0.011 adversarial (≈60k tokens): **$3–7 per account**. Also a free general-purpose GPT endpoint |
| `youtube-proxy` | any signed-in account | search 6/min, 60/day; list 1,000/day per user | $0, but 7,000 of the 10,000 daily units per account: **2 accounts stop YouTube for everyone** |
| `news-proxy` | any signed-in account | 10/min, 200/day per user | $0 on a flat plan; quota exhaustion only |
| `lessons` | **anyone (no account)** | LLM: shared $5/day estimated budget + 3,000 generations/day; Supadata: 500 credits/day | About **$5–15/day** of LLM (estimates plus a race overshoot), and a full LLM-feature outage. **500 Supadata credits/day** (the Pro plan's month in 6 days) |
| `rewrite` (guest) | anyone | level versions of existing originals only; 2,000/day + the $5 budget | Inside the $5 budget; low |
| `feed` | anyone | no paid call; queues level versions (≤12 per request) and news demand | Inside the $5 budget (via `level_versions` / `news_ingest`) |
| `search` (live) | signed-in | 10/day per user, 2,500-unit global reserve | $0, bounded |
| scheduled (`ingest`, `enrich`, `refresh`, `level_versions`, `news_ingest`, `discover_agent`, `lesson_starter`) | cron secret only | constant-time secret check | Not reachable (probed: 403) |
| `speak-transcribe` | signed-in | 30 sessions/day per user | Worker not configured (503) |
| `events` | anyone | 256 KB body, 100 events, **no rate limit** | $0 direct; DB growth of about 1 GB per 4,000 requests |
| legacy stubs | anon key | — | $0 |

**Totals:**
- **Anonymous attacker:** about $5–15/day plus 500 Supadata credits/day. The real damage is a
  full outage of every LLM feature.
- **Per throwaway account:** about **$210/day** (TTS + STT + LLM), plus Supadata at plan exhaustion
  (or ~$5,400/day with auto-recharge). Ten accounts: about **$2,100/day**.

**After the C1 patch,** the per-account worst case is about $3/day: TTS $1.20, LLM about $0.50,
STT about $0.60. The global worst case is bounded by the global caps: with the suggested numbers,
about $40/day of TTS, $70 of LLM at the adversarial maximum (20,000 calls), and a few dollars of
STT. The Supadata day is capped at 60 proxy credits and translation is off. Tighten `globalDaily`
for `llm` if $70 is too much.

---

## C1 — Critical: no global caps on the paid proxies; per-user caps too loose

**Where:** `_shared/proxy.ts` (`rateLimit`, `handleTts`, `handleStt`, `handleLlm`,
`handleTranscript`, `handleYouTube`) and `_shared/config.ts` `proxy.*`.

**Why it matters:**
- Every proxy checks only `consume_proxy_allowance(user, service, window)`. There is no
  service-wide daily counter, so N accounts cost N times the per-user worst case (table above).
- `transcript-proxy` allows `transcript/translate` for any video id. Its cost is billed per minute
  of video, and the proxy cannot see the duration.
- None of these proxies books its spend in `quota_ledger` or `llm_ledger`, so the existing
  budgets do not see it.

**Fix (code; blocks beta).** The suggested numbers are a starting point: tune them from beta
telemetry.

1. Migration: a weighted daily counter, so characters and bytes can be budgeted.

```sql
create or replace function public.consume_daily_amount(p_kind text, p_day date, p_amount integer, p_cap integer)
returns boolean language plpgsql set search_path = public as $$
declare v integer;
begin
  if p_amount <= 0 or p_amount > p_cap then return false; end if;
  insert into public.daily_counters as c (kind, day, used) values (p_kind, p_day, p_amount)
  on conflict (kind, day) do update set used = c.used + p_amount
    where c.used + p_amount <= p_cap
  returning used into v;
  return v is not null;
end $$;
revoke execute on function public.consume_daily_amount(text, date, integer, integer) from public, anon, authenticated;
grant  execute on function public.consume_daily_amount(text, date, integer, integer) to service_role;
```

2. `config.ts`, `proxy`: add global caps and tighten the per-user caps. The app sends no
   `max_tokens`, so the default matters.

```ts
llm:  { limits: [{ windowSeconds: 60, max: 10 }, { windowSeconds: 86_400, max: 150 }],
        globalDaily: 20_000, maxTotalChars: 16_000, maxOutputTokens: 1_500, /* default */ defaultOutputTokens: 800, … },
tts:  { limits: [{ windowSeconds: 60, max: 20 }, { windowSeconds: 86_400, max: 200 }],
        userDailyChars: 15_000, globalDailyChars: 500_000, maxTextChars: 1_000, … },   // 500k chars = $40/day ceiling
stt:  { limits: [{ windowSeconds: 60, max: 6 }, { windowSeconds: 86_400, max: 100 }],
        userDailyBytes: 40_000_000, globalDailyCalls: 5_000, maxAudioBytes: 3_000_000, … },
youtube: { searchLimits: [{ windowSeconds: 60, max: 3 }, { windowSeconds: 86_400, max: 10 }],
           listLimits: [{ windowSeconds: 60, max: 30 }, { windowSeconds: 86_400, max: 300 }],
           proxyKindCapUnits: 2_000, … },
transcript: { limits: [{ windowSeconds: 60, max: 6 }, { windowSeconds: 86_400, max: 60 }],
              // 3,000-credit Pro plan ≈ 100/day shared with enrich and lessons. A translated minute costs 30
              // credits, so translation does not fit this plan at all: off for the beta.
              allowedEndpoints: ["transcript"], globalDailyCredits: 60,
              translateUserDaily: 2, translateMaxSeconds: 300, … },  // only if translate is re-enabled on a bigger plan
news: { limits: [{ windowSeconds: 60, max: 10 }, { windowSeconds: 86_400, max: 50 }], globalDaily: 1_000, … },
```

3. `ProxyDeps` gains two methods, and `proxy_runtime.ts` wires them to the counters:

```ts
// proxy.ts (ProxyDeps)
consumeAmount(kind: string, day: string, amount: number, cap: number): Promise<boolean>;
videoSeconds(videoId: string): Promise<number | null>;       // from public.videos (pool only)

// proxy_runtime.ts
async consumeAmount(kind, day, amount, cap) {
  const { data, error } = await db.rpc("consume_daily_amount", { p_kind: kind, p_day: day, p_amount: amount, p_cap: cap });
  if (error) throw new Error(error.message);
  return data === true;
},
async videoSeconds(id) {
  const { data } = await db.from("videos").select("duration_seconds").eq("id", id).maybeSingle();
  return data?.duration_seconds ?? null;
},
```

4. `proxy.ts`: a helper for global and amount budgets, used after `rateLimit` in each handler.
   It fails closed like `rateLimit`.

```ts
async function budget(deps: ProxyDeps, kind: string, amount: number, cap: number): Promise<Response | null> {
  try {
    const ok = await deps.consumeAmount(kind, deps.now().toISOString().slice(0, 10), amount, cap);
    return ok ? null : fail(429, "daily limit reached", { "retry-after": "3600" });
  } catch (e) {
    console.error(`${kind}: budget failed: ${e instanceof Error ? e.message : String(e)}`);
    return fail(503, "rate limiter unavailable");
  }
}
// handleTts, after rateLimit:
const chars = (v.value.text as string).length;
const over = (await budget(deps, `tts_chars:${who.userId}`, chars, c.userDailyChars))
          ?? (await budget(deps, "tts_chars", chars, c.globalDailyChars));
if (over) return over;
// handleLlm: budget(deps, "llm_calls", 1, c.globalDaily); and use c.defaultOutputTokens when max_tokens is absent.
// handleStt: budget(deps, `stt_bytes:${who.userId}`, file.size, c.userDailyBytes) ?? budget(deps, "stt_calls", 1, c.globalDailyCalls)
// handleNews: budget(deps, "news_calls", 1, c.globalDaily)
// handleTranscript (with "transcript/translate" removed from allowedEndpoints for the beta, the app's
// TranscriptService.providerTranslate gets 400 (check the app treats it as "no translation"); if translation is re-enabled later):
if (v.endpoint === "transcript/translate") {
  const secs = await deps.videoSeconds(v.query.get("videoId")!);
  if (secs === null || secs > c.translateMaxSeconds) return fail(400, "video not translatable");
  const credits = Math.ceil(secs / 60) * 30;
  const over = (await budget(deps, `transcript_translate:${who.userId}`, 1, c.translateUserDaily))
            ?? (await budget(deps, "supadata_credits", credits, c.globalDailyCredits));
  if (over) return over;
} else {
  const over = await budget(deps, "supadata_credits", 1, c.globalDailyCredits);
  if (over) return over;
}
```

   For M1, `handleYouTube` reserves units in the same ledger `ingest`, `refresh` and `search`
   read:

```ts
// ProxyDeps: reserveYouTube(units: number, kindCap: number): Promise<boolean>
//   → db.rpc("try_reserve_youtube_units", { p_day: quotaDay(now, CONFIG.quota.resetTimeZone), p_kind: "proxy",
//        p_units: units, p_kind_cap: kindCap, p_day_ceiling: CONFIG.quota.dailyUnits - CONFIG.quota.safetyMarginUnits })
const units = isSearch ? CONFIG.quota.searchCost : CONFIG.quota.listCost;
if (!(await deps.reserveYouTube(units, c.proxyKindCapUnits))) return fail(429, "daily limit reached");
```

   A `supadata_credits` counter in `daily_counters` should also be checked by `enrich` and
   `lessons`, or `SUPADATA_DAILY_CAP` and this cap should together stay under the plan.
   Alternatively, book the proxy's credits with `record_quota_usage(day,'supadata','proxy',n,1)`
   so `enrich` sees them.

5. Provider-side limits (no code, today): see "Fix before beta" step 1.

## H1 — High: exposed keys not confirmed rotated

`docs/backend-key-proxies.md` ("Owner actions: rotate keys") says to treat every earlier key as
exposed. The old `gemini-live-token` returned the raw `GEMINI_API_KEY` to anyone with the anon key,
and the Expo app shipped keys as `EXPO_PUBLIC_*`. The live secrets were not read (by design), so
this audit cannot tell old keys from new ones. The `lessons` smoke test showed `OPENROUTER_API_KEY`
is already set, possibly to an old key.

The Expo source also references **`EXPO_PUBLIC_AZURE_SPEECH_KEY`,
`EXPO_PUBLIC_DEEPGRAM_API_KEY` and `EXPO_PUBLIC_AI_INTEGRATIONS_OPENAI_API_KEY`**. These are not in
the rotation list. The iOS app now ships only the Supabase URL and anon key (`ios/Okiri/Config.swift`).

**Fix (blocks beta):**
1. Create new keys for Gemini, OpenRouter, ElevenLabs, YouTube, NewsAPI, Supadata, Azure Speech,
   Deepgram and the OpenAI integration key.
2. Set the Edge Function secrets to the new keys.
3. Revoke the old keys at each provider.
4. Remove the `EXPO_PUBLIC_*` key variables from every build pipeline.

## H2 — High: `translation_cache` leaks typed text and can be poisoned

**Policies (live):**
- `translation_cache_read`: SELECT `true` for role `public`.
- `translation_cache_insert`: INSERT with check `true`.
- `translation_cache_update`: UPDATE `true`/`true`.
- The table also has full grants to anon.

**What the app stores there:** `ios/Okiri/Services/TranslationCache.swift` writes with the anon key:
- `kind:"translate"` rows whose `term` is the text the user typed in `TranslatorView` or
  `ScenariosView`;
- `kind:"gloss"` rows with the containing sentence.

**What anyone with the anon key can do:**
- **Read** every row: `GET /rest/v1/translation_cache?select=term,context,result`. Probed: 6 rows
  readable; only `kind`/`direction` were fetched.
- **Overwrite** any translation, using `on_conflict=fingerprint` with merge-duplicates.
- **Pre-seed** wrong translations. Fingerprints are an unsalted SHA-256 of the normalised
  kind|direction|term|context, so they are computable.

**Fix before beta (SQL, no app change).** The app's cloud read then fails softly to `nil` and the
device cache plus a live translation take over:

```sql
drop policy if exists translation_cache_read   on public.translation_cache;
drop policy if exists translation_cache_insert on public.translation_cache;
drop policy if exists translation_cache_update on public.translation_cache;
revoke all on public.translation_cache from anon, authenticated;
-- optional: the 6 rows may hold testers' typed text
-- truncate public.translation_cache;
```

**Fix before launch (if the shared cache is wanted back).** Writes come only from the server, never
from the client:

1. Add a signed-in `translate` edge function. It looks up by fingerprint, calls the LLM through
   `MeteredLlm`, and writes the cache with the service role.
2. For `kind:"translate"` (free text), store only the fingerprint and the result, never `term`.
3. Reads go through:

```sql
create or replace function public.translation_cache_get(p_fingerprint text) returns jsonb
language sql stable security definer set search_path = '' as $$
  select result from public.translation_cache where fingerprint = p_fingerprint;
$$;
revoke execute on function public.translation_cache_get(text) from public, anon;
grant  execute on function public.translation_cache_get(text) to authenticated;
```

## H3 — High: anonymous `lessons` requests spend the shared LLM budget and Supadata credits

**Paths:**
- `lessons` op `get` with no token gets tier `guest`.
- If no saved item fits, `getItem` (`_shared/lesson_library.ts`) generates a shared item. The only
  limits are the global `lesson_generate` 3,000/day and the $5 `MeteredLlm` budget.
- `conceptId` and `theme` accept any slug, so each new slug forces a fresh generation (up to
  2 attempts of `piece` + `judge`).
- `comprehension_check` with `source.kind:"clip"` takes **any** YouTube id.
  `SupabaseSourceTexts.text` (`_shared/lesson_store.ts`) fetches its transcript from Supadata under
  a global 500/day cap.

**Effects:**
- About 3,000 anonymous requests exhaust the day's LLM budget. Every LLM feature (level versions,
  news, discover, lessons for paying users) then answers `budget` until UTC midnight.
- The attacker burns 500 Supadata credits a day.
- Up to 3,000 junk items a day land in `lesson_library`.

**Fix before beta:**

```ts
// _shared/lesson_library.ts, getItem — before generating:
const genNeed = generationNeed(need, personal);
if (genNeed === null) return { ok: false, error: "no_shared_item" };
if (caller.userId === null) return { ok: false, error: "no_shared_item" };   // guests reuse only
const day = utcDayOf(deps.now());
const userCap = personal ? cfg.generation.userDailyCap : cfg.generation.sharedUserDailyCap; // new: e.g. 10
if (!(await deps.caps.consumeGlobal(`lesson_user:${caller.userId}`, day, userCap))) return { ok: false, error: "user_cap" };
if (!(await deps.caps.consumeGlobal("lesson_generate", day, cfg.generation.dailyCap))) return { ok: false, error: "global_cap" };
// (remove the old personal-only user-cap check below it)
```

```ts
// _shared/lesson_store.ts, SupabaseSourceTexts.text — clip sources only from the pool:
const { data: v } = await this.db.from("videos").select("id")
  .eq("id", source.videoId).eq("pool_status", "ready").maybeSingle();
if (!v) return null;
```

With the pool restriction, a guest can make Supadata calls only for clips that are already in the
ready pool. To stop guest calls entirely, match a guest's comprehension check on `sourceRef`
alone and skip the fresh-transcript text-hash match. Then run `lesson_starter` so guests have
shared items. Until it runs, guests get `no_shared_item`.

**Before launch:** validate `conceptId` against the language's concept list, and `theme` against
a closed list.

## H4 — High: anyone can retire or promote shared lesson items

`lessons` with `{"op":"outcome"}` needs no token and has no limit (probed: an unknown id gives 404
`not_found` with no auth). `record_lesson_outcome` adds every call to the item's stats.
`variantStatus` retires an item at **3 reports** and judges quality after 30 outcomes. Item ids
are returned to any guest.

**Fix before beta:**

```sql
create table if not exists public.lesson_outcome_votes (
  item_id uuid not null references public.lesson_library (id) on delete cascade,
  user_id uuid not null references auth.users (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (item_id, user_id)
);
alter table public.lesson_outcome_votes enable row level security;
revoke all on public.lesson_outcome_votes from anon, authenticated;

create or replace function public.claim_lesson_outcome(p_item_id uuid, p_user_id uuid) returns boolean
language sql set search_path = public as $$
  with ins as (
    insert into public.lesson_outcome_votes (item_id, user_id)
    select id, p_user_id from public.lesson_library where id = p_item_id
    on conflict do nothing returning 1)
  select exists (select 1 from ins);
$$;
revoke execute on function public.claim_lesson_outcome(uuid, uuid) from public, anon, authenticated;
grant  execute on function public.claim_lesson_outcome(uuid, uuid) to service_role;
```

```ts
// lessons/index.ts
if (r.op === "outcome") {
  const userId = await callerUserId(req, db);
  if (!userId) return json({ error: "sign_in_required" }, 401);   // the app's report() returns Bool; it tolerates this
  const { data: first, error } = await db.rpc("claim_lesson_outcome", { p_item_id: r.itemId, p_user_id: userId });
  if (error) { console.error(`claim_lesson_outcome failed: ${error.message}`); return json({ error: "unavailable" }, 503); }
  if (first !== true) return json({ v: CONFIG.lessonLibrary.contractVersion, itemId: r.itemId, status: "ignored" });
  const status = await recordItemOutcome(deps, r.itemId, r.outcome);
  …
}
```

Also raise `variants.retireReports` (for example to 5). Better still, send reported items to a
`held` status for review rather than retiring them permanently.

## H5 — High (dormant): anonymous demand steers shared news to any domain

**The chain:**
1. `feed` v2 calls `record_news_demand` for every request that includes `news`, signed in or not.
2. Any outlet string matching `^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$` is counted.
3. `news_ingest` (`planSearches`) searches the **most requested outlets first**, as domain filters.
4. It stores the cited stories as shared originals, with the outlet's own result image.
5. `news_candidates_v2` serves news originals to everyone through the country, interests and intl
   buckets, not only to learners following that outlet.

A loop of anonymous feed requests naming `attacker.example` therefore puts that site's stories and
hot-linked images into every learner's news feed, rewritten at their level. The faithfulness
judge checks fidelity to the source, not safety. It is dormant only because the
`originals-news-ingest` cron job is not scheduled yet.

**Fix before scheduling `news_ingest`:**

```ts
// feed/index.ts — count demand only for signed-in callers, once per user per day:
if (request.kinds.includes("news") && userId) { … record_news_demand … }
```

Then:
- add a per-user dedupe, either a `news_demand_votes(day, user_id, kind, ref)` primary key or
  `consume_daily_counter('news_demand:'||user, day, 1)`;
- in `news_ingest.ts`, keep only outlet demand whose domain is in an owner-approved allow-list
  (`CONFIG.newsSearch.allowedOutletDomains`, or an `approved` flag on `news_sources`).

## M1 — Medium: YouTube and Supadata proxies bypass the quota ledgers

`youtube-proxy` never calls `try_reserve_youtube_units`, so its spend is invisible to `ingest`,
`refresh` and `search`. With 60 searches × 100 units + 1,000 list calls a day per user, two
accounts exhaust the 10,000-unit key, and the feed, search, ingest and refresh all fail with
`quotaExceeded`. `transcript-proxy` likewise does not count against `SUPADATA_DAILY_CAP`. The fix
is in the C1 patch (step 4).

## M2 — Medium: the LLM daily budget is not a ceiling

`MeteredLlm.complete` (`_shared/metered_llm.ts`) has four gaps:
- It reads `llm_spent_micro_usd(day)`, compares it with `estimate + spent`, calls the model, and
  only then books the **estimate** (`CONFIG.llm.estimatedMicroUsd`, labelled "inferred").
  Concurrent requests all pass the same check.
- Real cost is never booked: OpenRouter returns usage, and `usage.cost` when asked.
- Research calls through Perplexity are booked as a flat `research` estimate.
- `llm-proxy` does not go through it at all.

**Fix (launch):**
1. Book the real cost: send `usage: { include: true }` and record `usage.cost`.
2. Reserve atomically before the call, with an advisory lock as in `try_reserve_youtube_units`.
3. Give `llm-proxy` its own line in `llm_ledger` (task `proxy`) with its own sub-budget.

For the beta, the OpenRouter key's credit limit is the real ceiling.

## M3 — Medium: `events` — direct anon inserts and no throttling

Live grants are `INSERT` to anon and authenticated, with the policies "Anonymous installs insert
events without a user" and "Signed-in clients insert their own events". **Probed:** an anon REST
insert reached the CHECK constraints (`23514 events_session_id_check`), so RLS lets it through.

The iOS app uses only the `events` function (`TelemetryTransport.functionName = "events"`), so the
direct path is unused. It also bypasses the catalogue, timestamp-window and property validation.

Neither path has a rate limit, and random `install_id`/`session_id` values are free. An attacker can
therefore:
- grow the table at 256 KB per request;
- skew `item_stats` (impressions, exits, completion), which `feed_candidates_v2` ranks by.

**Fix before beta (SQL):**

```sql
drop policy if exists "Anonymous installs insert events without a user" on public.events;
drop policy if exists "Signed-in clients insert their own events" on public.events;
revoke insert on public.events from anon, authenticated;
```

**Fix before launch:**
- a per-install hourly cap and a global daily cap in the `events` function, using
  `consume_daily_counter('events:'||install_id, day, 5000)` and `('events', day, <cap>)`;
- cap each install's contribution in `rollup_item_stats`, or weight signed-in users only.

## M4 — Medium: user searches add unapproved-channel videos to the shared pool

`search` (signed-in, 10/day) runs `admitAndStore` with source `user_search`. `admit`
(`_shared/youtube.ts`) rejects only **rejected** channels, so videos from any unapproved channel
become pool candidates, are enriched, and reach every learner's feed. `safeSearch=strict` and the
age-restriction checks apply.

**Fix (launch):** keep `user_search` admissions searchable but not feed-eligible until the channel
is approved. Add `and (v.source <> 'user_search' or c.status = 'approved')` to the feed candidate
queries, or admit them with a `search_only` status.

## M5 — Medium: cheap accounts

`GET /auth/v1/settings`: `disable_signup:false`, `mailer_autoconfirm:false`, email the only
provider, anonymous users off. Every per-user cap above is multiplied by the number of addresses an
attacker controls.

- **For the beta:** consider invite-only sign-up (Auth → Sign In / Providers: disable new sign-ups
  and invite testers), or at least keep confirmation on.
- **Before launch:** add CAPTCHA (Turnstile or hCaptcha) under Auth → Attack Protection, keep the
  Auth rate limits, and use custom SMTP. The built-in sender allows only a few emails an hour,
  which would also block real testers.

## L1 — Low: SECURITY DEFINER grants and mutable `search_path`

**Live state:**
- `handle_new_user()`: SECURITY DEFINER, no `search_path`, EXECUTE to anon/authenticated. It is
  the `on_auth_user_created` trigger on `auth.users`.
- `rls_auto_enable()`: SECURITY DEFINER, `search_path=pg_catalog`, EXECUTE to anon/authenticated.
  It is the `ensure_rls` event trigger.
- `ios_progress_snapshots_set_updated_at()` and `clip_pool_set_updated_at()`: plain triggers with
  no `search_path`.

**Probed:**
- `POST /rest/v1/rpc/handle_new_user` gives `404 PGRST202`: trigger functions are not in the API
  schema cache.
- `/rpc/rls_auto_enable` gives `400 0A000 cannot display a value of type event_trigger`.

Neither is exploitable. `anon` and `authenticated` cannot CREATE in `public` or `extensions`, and
`handle_new_user` schema-qualifies its tables. Trigger and event-trigger functions do not need
EXECUTE at fire time, so revoking is safe.

```sql
revoke execute on function public.handle_new_user() from public, anon, authenticated;
revoke execute on function public.rls_auto_enable() from public, anon, authenticated;
alter function public.handle_new_user() set search_path = '';
alter function public.ios_progress_snapshots_set_updated_at() set search_path = '';
alter function public.clip_pool_set_updated_at() set search_path = '';
```

`upsert_user_feed_profile` (SECURITY DEFINER, authenticated only) is correct: it writes only
`auth.uid()`'s row and anon is refused (probed: `42501`). See L4 for its size limit.

## L2 — Low: leaked-password protection is off

**Recommendation: enable it.** It is cheap and blocks credential stuffing with known-breached
passwords. Supabase checks new and changed passwords against HaveIBeenPwned (k-anonymity, no
password leaves the server).

- **How:** Dashboard → Authentication → Attack Protection (older layouts: Providers → Email) →
  "Prevent use of leaked passwords". The Management API equivalent is
  `PATCH /v1/projects/ubclvjqvddglcsvgxlaz/config/auth` with `{"password_hibp_enabled": true}`.
- **Also:** set a minimum length of at least 8, and require letters plus digits.
- **Caveats:**
  - The feature needs the **Pro plan**. If the project is on Free, it is one more reason to move
    before launch.
  - It applies to new sign-ups and password changes only.

## L3 — Low: `pg_net` and `pg_cron` functions executable by client roles

`net.http_get`, `net.http_post`, `cron.schedule` and `cron.unschedule` are EXECUTE for anon and
authenticated, and anon has USAGE on `net`. These are default grants from the extensions' event
triggers. They are **not reachable**: PostgREST exposes only `public` and `graphql_public` (probed:
`PGRST106`), and no public function wraps them. Defence in depth:

```sql
revoke execute on all functions in schema net from anon, authenticated;
revoke usage on schema net from anon, authenticated;
```

Re-check after any `pg_net` upgrade, which can re-grant.

## L4 — Low: `upsert_user_feed_profile` has no size bound

Add `if pg_column_size(p_profile) > 65536 then raise exception 'profile too large'; end if;`, and
validate `p_language` against `languages`.

## L5 — Low: unthrottled public reads

`feed`, `search` (the pool and cache part), `originals`, `lexicon` (`verify_jwt` on, but the anon
key passes) and `speak-route` are open by design and spend nothing. Abuse means DB load only.
Before launch, add a per-IP limit at the edge (Cloudflare in front of a custom domain), or a cheap
per-install counter.

## L6 — Low: YouTube key in the query string

`handleYouTube` puts `key=` in the upstream URL. It is never logged: `upstream()` swallows errors
silently. Still, use the `x-goog-api-key` header as `_shared/youtube.ts` already does.

## I1 — Legacy stubs: harmless

`converse` (v9), `gemini-converse` (v2) and `gemini-live-token` (v3) are live with
`verify_jwt: true`. Their entire source is one `Deno.serve` returning `410 {"error":"gone"}`: no
env read, no fetch.

- **Probed:** no header gives 401 from the gateway; **with the anon key, all three give 410**.
- **Correction:** the deploy log says they "require a signed-in user". In fact the gateway accepts
  the anon JWT, but nothing is exposed either way.
- Delete them in the dashboard when convenient. The Gemini key they once handed out must still be
  rotated (H1).

## I2 — Secrets handling: no leaks found

**Code:**
- Every proxy returns either a fixed error string or the upstream body. Upstream bodies are JSON
  data or MP3, never headers.
- `mapStatus` turns the upstream's 401/403 into 502, so a key problem is never described to the
  caller.
- Logs name missing secrets **by name only**; limiter and DB errors log DB messages only.
- `lexicon` logs no forms. `rewrite` and `lessons` drop the `detail` of `generation_failed` from
  the response.
- Backend YouTube, Supadata and OpenRouter clients send keys in headers.

**Logs:** `function_logs` for the last 24 h contain only `booted` and `shutdown` lines.

## I3 — RLS review, every table

All 55 public tables have RLS on (none forced; the service role bypasses as intended).

| Table(s) | Client policies (live) | Verdict |
|---|---|---|
| `profiles`, `game_state`, `user_progress`, `module_progress`, `gap_items`, `speech_recordings`, `achievements`, `achievement_counters`, `proficiency_state`, `proficiency_records`, `ios_progress_snapshots` | SELECT/INSERT/UPDATE (and DELETE on `gap_items`, `speech_recordings`) where `auth.uid() = user_id` (`id` for profiles), role `public` | **OK.** Own rows only; anon matches nothing (probed: `profiles` gives `[]`). UPDATE without WITH CHECK reuses USING, so `user_id` cannot be re-pointed. Game stats (XP, streak) are client-writable for one's own row: fine unless a leaderboard ever trusts them |
| `conversation_sessions`, `conversation_messages` | own by `auth.uid()::text = user_id`; messages via the owning session | **OK** |
| `translation_cache` | SELECT/INSERT/UPDATE `true` for everyone | **FAIL** — H2 |
| `events` | INSERT only: anon `user_id is null`, authenticated `user_id = auth.uid()` | **Weak** — M3 (no read; insert bypasses the validator) |
| `topics` | SELECT `retired_at is null` (anon, authenticated) | OK (public reference data) |
| `videos` | SELECT `pool_status = 'ready'` | OK (public pool) |
| `user_entitlements` | SELECT own (authenticated); no client write grant | **OK**: a user cannot grant themselves `paid` |
| `user_feed_profile` | SELECT/DELETE own; writes only via `upsert_user_feed_profile` (`auth.uid()`) | OK (L4) |
| `user_seen` | SELECT/DELETE own; writes only via the service-role `record_user_seen` | OK |
| 35 service-only tables: `channels`, `channel_stats`, `chart_state`, `daily_counters`, `ingest_runs`, `interest_aggregates`, `item_stats`, `item_stats_hourly`, `item_topics`, `judge_verdicts`, `languages`, `lemmas`, `lemma_forms`, `lesson_library`, `lesson_rejections`, `lexicon_stage_*`, `llm_ledger`, `news_demand`, `news_sources`, `originals`, `original_level_versions`, `proxy_usage`, `query_bank`, `quota_ledger`, `rejected_videos`, `rewrite_cache`, `rewrite_usage`, `search_cache`, `search_usage`, `speak_transcribe_*`, `stats_rollup_state`, `stock_cache`, `word_frequency` | none; no anon/authenticated grants | **OK** (the advisor's `rls_enabled_no_policy` INFO is intended; probed: `lesson_library` gives `42501`) |
| 24 views (`measurement_*`, `channel_review_queue`, `popular_learner_queries`, `judge_pass_rate`) | no grants to anon/authenticated | OK (`judge_pass_rate` lacks `security_invoker` but is revoked) |
| Storage | no buckets | — |
| RPC | only `upsert_user_feed_profile` (authenticated) and the two L1 functions are client-executable; every other public function is service-role only | OK after L1 |

Other checks:
- Vault is empty; no secret-dependent cron job is scheduled.
- The 5 scheduled jobs are SQL-only housekeeping.
- `pg_graphql` is not enabled.

## Probe log (all from this container, 8 December 2026 ~07:14 UTC)

| Request | Result |
|---|---|
| `llm-/tts-/stt-/youtube-/news-/transcript-proxy`, `speak-transcribe` with no token or with the anon key as bearer | 401 `sign in required` (anon key refused by `callerUserId`) |
| `ingest`, `enrich`, `refresh`, `news_ingest`, `discover_agent`, `level_versions`, `lesson_starter` with anon key + wrong `x-okiri-cron-secret` | 403 `forbidden` |
| `converse`, `gemini-converse`, `gemini-live-token` with anon key / no header | 410 `gone` / 401 |
| `lessons` `op:"outcome"` unknown id, no auth | 404 `not_found`: reachable without auth (H4) |
| `rewrite` unknown original, no auth | 404 `not_found` |
| REST insert into `events` (anon, invalid `session_id`) | 400 `23514` CHECK violation: RLS allowed the insert (M3); nothing written |
| REST `translation_cache?select=kind,direction` (anon) | 200, 6 rows (H2); `term`/`context` deliberately not fetched |
| REST `events`/`lesson_library` select (anon) | 401 `42501` |
| REST `profiles`/`videos` select (anon) | 200 `[]` |
| RPC `handle_new_user` / `rls_auto_enable` / `upsert_user_feed_profile` (anon) | 404 PGRST202 / 400 0A000 / 401 42501 |
| REST with `Content-Profile: net` / `Accept-Profile: cron` | 406 PGRST106 (not exposed) |
| `/graphql/v1` | `pg_graphql extension is not enabled` |
| `/storage/v1/bucket` | `[]` |
| `/auth/v1/settings` | signup open, email confirmation on, only the email provider |

---

## Hotfix status (engine wave 4, 8 December 2026)

Code for the "Fix before beta" items that need code. Migration **0020_security_hardening.sql**
(for review; additive and idempotent). Apply it **before** redeploying the functions below:
until it runs, the proxies answer 503 "rate limiter unavailable" (they fail closed).

| Item | What changed | Where |
|---|---|---|
| C1 | Global daily caps per provider (`llm_calls` 20,000; `tts_chars` 500,000; `stt_calls` 5,000 and `stt_bytes` 1.5 GB; `news_calls` 1,000; `supadata_credits` 60), tighter per-user caps (LLM 20/min and 300/day, TTS 200/day plus 15,000 characters, STT 100/day plus 40 MB, YouTube search 10/day and list 300/day, transcripts 60/day), smaller request sizes (LLM 24,000 characters in, 1,500 tokens out with an 800 default; TTS 1,000 characters; STT 6 MB). Supadata `transcript/translate` is off; if re-enabled it is limited to short pool videos priced per minute and 2 per account. All budgets fail closed. A shared `transcript_cache` makes one Supadata credit serve every learner (a cache hit costs no credit and no allowance), so captions keep working under the 60-credit day. Four caps can be raised from Edge Function secrets without a redeploy (`CONFIG.security.proxyCapSecrets`). | `_shared/proxy.ts`, `_shared/proxy_runtime.ts`, `CONFIG.proxy.*`, 0020 parts 2 and 6 |
| M1 | `youtube-proxy` reserves its units in `quota_ledger` (kind `proxy`, 2,000 units, inside the day's ceiling). `transcript-proxy` and the lessons' clip checks book Supadata credits in `quota_ledger` (kinds `proxy`, `lessons`), and `enrich` now subtracts every kind from its day. | `proxy.ts`, `lesson_store.ts`, `enrich/index.ts` |
| M2 | `MeteredLlm` reserves the estimate atomically before the call (`try_reserve_llm_spend`, an advisory lock per day) and books the real cost OpenRouter reports (`usage.include`) afterwards. `llm-proxy` books under its own task `proxy` with its own $20/day sub-budget (reserved from the request size, settled to the real cost, the classifier call included), so learners' chat cannot starve the backend's $5. | `metered_llm.ts`, `llm.ts`, `originals_store.ts`, `proxy.ts`, 0020 part 3 |
| H3 | Guests reuse only: no generation and no source fetch (a guest's comprehension check matches on its source ref alone); a core pack is never generated for a guest. Every signed-in learner's generation counts against `lesson_user:<id>` (`sharedUserDailyCap` 10 for free, `userDailyCap` 40 for paid) before the global cap. Clip sources must be ready pool videos. | `lesson_library.ts`, `lesson_store.ts` |
| H4 | `op:"outcome"` needs a signed-in learner (401 `sign_in_required`) and counts once per (item, learner) (`claim_lesson_outcome`); a repeat answers the item's current status and changes nothing. `retireReports` is 5. | `lessons/index.ts`, `lesson_library.ts`, 0020 part 4 |
| H5 | Feed v2 records news demand only for signed-in callers, once per learner per day. `news_ingest` narrows a search to an outlet's domain only when the owner approved it (`news_sources.approved`, `CONFIG.security.newsOutlets.allowedDomains`) or Okiri's own unsteered searches already cited it 3 times; demand or follows alone never do. | `_shared/news_guard.ts`, `feed/index.ts`, `news_ingest.ts`, 0020 part 5 |
| H2, M3, L1 | Already live (`security_hardening_20261208`); mirrored in 0020 part 1, guarded so it also applies to a fresh database. | 0020 part 1 |

Tests: `backend/supabase/functions/tests/security_hotfix_test.ts` (cap exhaustion per provider,
fail-closed budgets, the transcript cache, the LLM ledger, guest paths, outcome auth and dedupe,
the outlet allow-list, the migration's shape), with French and `xx` where keyed by language.

**Redeploy after 0020:** `llm-proxy`, `tts-proxy`, `stt-proxy`, `youtube-proxy`,
`transcript-proxy`, `lessons`, `lesson_starter`, `feed`, `news_ingest`, `enrich`, `rewrite`,
`level_versions` and `discover_agent` (the last four for the atomic LLM budget). `news-proxy` only
if it is kept (NewsAPI is retired). Not `gemini-live-token` (the live 410 stub stays) and not
`speak-transcribe` or `speak-route` (they only import `proxy.ts` helpers whose behaviour is unchanged).

**Still open:** H1 key rotation and L2 (owner); the provider-side hard limits (step 1); running
`lesson_starter` so guests have a library; M3 throttling, M4, M5, L3–L6 (launch).
