// feed — a page of pool candidates for one learner (called by the app).
//
// GET  /functions/v1/feed?level=A2&stretch=0&kinds=short,clip&topics=music:0.8,sports:-1&exclude=id1,id2&limit=30&seed=42
// POST /functions/v1/feed  { "level": "A2", "stretch": false, "kinds": ["short","clip"],
//                            "topics": {"music": 0.8}, "exclude": ["yt:…", …], "limit": 30, "seed": 42 }
// (POST exists because a seen-list of a few hundred ids does not fit a URL.)
// Optional "language" (body or query): a configured target-language code; absent → the
// default (CONFIG.defaultLanguage), unconfigured → 400 (FE-21).
//
// Answer: { items: [FeedItem JSON], level, window: {lo, hi}, seed } — the items
// decode into the app's FeedItem (feed_select.ts `toFeedItem`). v1 heuristic:
// the band window around the learner's level (an unestimated video is always
// eligible), muted topics and seen ids out, fresh and evergreen mixed, then
// topic × level × freshness scoring and at most N per channel. The device's
// FeedRanker still ranks and composes the page.
//
// Reads only; anyone with the app's key may call it (the pool is public data).
//
// v2 (FE-7): POST { "v": 2, … } — the FE-0 contract (feed_v2_contract.ts, fixtures
// tests/fixtures/feed_v2_request*.json). Every source of build plan §2.2 nominates
// on its quota (`feed_candidates_v2`, `news_candidates_v2`, migration 0014);
// `_shared/feed_v2_select.ts` assembles the page with origin {source, score,
// propensity} on every item. A signed-in caller's `user_seen` replaces long
// `exclude` lists. News items are the SHARED level version of a story (one per
// original per language and level, for every tier); stories in the news quota with
// no version yet are queued for the `level_versions` job. The request's news
// countries, outlets and top domains are counted without a user id (`news_demand`) for
// the search planner: for signed-in callers only, once per learner per day (H5). v1 requests (no "v") are unchanged until FE-20.
//
// FE-22: a signed-in caller's stored follows (`user_follows`, the `follows` function)
// are merged into the request's; the `follows` source is round-robin across them, and
// followed channels' follower-only items are served to their followers only.
//
// 0026 (docs/unavailable-videos.md): the learner's country — the request's optional
// `country`, else `news.countryCode` (the device region), else a platform country header
// (`cf-ipcountry`, …), else none — goes to `feed_v2_eligible`, which drops videos YouTube
// blocks there and videos learners reported unplayable (`unplayable_reports`). No country
// means no region filtering, exactly as before.
//
// Wave 5 (first open, `_shared/first_open*.ts`, migration 0029): a `starter: true` request splits by
// the first-open mix (by `starterStage`); Okiri's discover pieces are a source (`discover_candidates_v2`),
// merged after assembly like the official items; a first-session page's news leaves out stories
// whose `tone_ok` is false and stories on sensitive topics (`original_tone_flags`).
//
// Wave 5 (task #39, migration 0034, docs/news-quality.md): news candidates are judged stories only,
// gentle (`tone_ok`) for A1 and first sessions, ranked by freshness and relevance with at most
// `topicCap` per topic (`newsQualityParams`); article items carry the stored headline-sandwich lines
// (`nativeHeadline`, `targetLine`) from `original_lines`.

import { bandWindow, mutedTopics, parseFeedRequest, selectCandidates, toFeedItem } from "../_shared/feed_select.ts";
import type { CandidateRow } from "../_shared/feed_select.ts";
import { adminClient, callerUserId, config, json, preflight } from "../_shared/runtime.ts";
import type { Db } from "../_shared/runtime.ts";
import { languageConfig, resolveLanguage } from "../_shared/languages.ts";
import { buildResponse, candidateRejection, demandTopics, finalizeFeedPage, parseFeedRequestV2, planRequest } from "../_shared/feed_v2_select.ts";
import type { NewsCandidateRow, PoolCandidateRow } from "../_shared/feed_v2_select.ts";
import type { FeedV2Item } from "../_shared/feed_v2_contract.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";
import type { Config } from "../_shared/config.ts";
import { fromDbRows, orderFollowRows, withStoredFollows } from "../_shared/follows.ts";
import type { FollowRow } from "../_shared/follows.ts";
import { mayRecordNewsDemand } from "../_shared/news_guard.ts";
import { officialItemV2, officialParams, withOfficialItems } from "../_shared/official_accounts.ts";
import type { OfficialCandidateRow } from "../_shared/official_accounts.ts";
import { availabilityParams, learnerCountry } from "../_shared/availability.ts";
import {
  discoverItemV2, discoverParams, gentleNews, missingDiscoverVersions, toneLookup, toneQueryIds, wantsGentleNews, withDiscoverItems,
} from "../_shared/first_open.ts";
import type { DiscoverCandidateRow, ToneFlagRow } from "../_shared/first_open.ts";
import { reverseItemV2, reverseParams, withReverseItems } from "../_shared/reverse.ts";
import type { ReverseCandidateRow } from "../_shared/reverse.ts";
import { newsQualityParams } from "../_shared/news_quality.ts";
import { articleIds, withHeadlineLines } from "../_shared/headline_lines.ts";
import { readHeadlineLines } from "../_shared/news_quality_store.ts";
// Engine v3 item 1 (migration 0071): what each response contained.
import { serveLogRow } from "../_shared/feed_serve_log.ts";
import { ENGINE_V3_CONFIG } from "../_shared/config.ts";

/** The v2 path (FE-7). */
async function feedV2(req: Request, input: Record<string, unknown>, cfg: Config): Promise<Response> {
  const parsed = parseFeedRequestV2(input, cfg.languages, cfg.feedV2);
  if (!parsed.ok) return json({ error: parsed.error }, 400);
  const lang = languageConfig(cfg, parsed.value.language)!;
  const db: Db = adminClient();
  const userId = await callerUserId(req, db);
  // FE-22: a signed-in learner's stored follows join the request's own (a follow made on
  // another device counts at once); a read failure serves the request's follows alone.
  const request = userId ? withStoredFollows(parsed.value, await storedFollows(db, userId, parsed.value.language), cfg.feedV2) : parsed.value;
  const plan = planRequest(TOPIC_TREE, request, lang, userId, cfg.feedV2, cfg.feed, cfg.stats);
  // 0026: region availability and learners' unplayable reports (read by feed_v2_eligible).
  const poolParams = { ...plan.params, ...availabilityParams(learnerCountry(request, req.headers, cfg.availability), cfg.availability) };

  const wantsPool = Object.entries(plan.params.limits).some(([, n]) => (n ?? 0) > 0);
  // Wave 5 (first open): discover pieces are a source of their own (migration 0029).
  const discoverP = discoverParams(request, plan.quotas, userId, plan.params.interest.map((t) => t.id), plan.params.blockedTopics, cfg.feedV2.seenWindowDays);
  const [pool, news, discover] = await Promise.all([
    wantsPool ? db.rpc("feed_candidates_v2", { p: poolParams }) : Promise.resolve({ data: [], error: null }),
    // Wave 5 (task #39, migration 0034): judged stories only, gentle for A1 and first sessions, ranked with relevance, topic variety.
    plan.news ? db.rpc("news_candidates_v2", { p: { ...plan.news, ...newsQualityParams(request.level, request.starter) } }) : Promise.resolve({ data: [], error: null }),
    discoverP ? db.rpc("discover_candidates_v2", { p: discoverP }) : Promise.resolve({ data: [], error: null }),
  ]);
  if (pool.error) {
    console.error(`feed_candidates_v2 failed: ${pool.error.message}`);
    return json({ error: "pool unavailable" }, 503, { "cache-control": "private, no-store", "x-okiri-feed-empty-reason": "source-unavailable" });
  }
  if (news.error) console.error(`news_candidates_v2 failed: ${news.error.message}`); // the page is served without news
  if (discover.error) console.error(`discover_candidates_v2 failed: ${discover.error.message}`); // served without discover
  const discoverRows = discover.error ? [] : (discover.data ?? []) as DiscoverCandidateRow[];
  // Wave 5: a first-session page's news is easy and safe (tone flag, no sensitive topics).
  const newsRows = await gentleNewsRows(db, request, news.error ? [] : (news.data ?? []) as NewsCandidateRow[]);

  const built = buildResponse(
    TOPIC_TREE, request, plan, orderFollowRows((pool.data ?? []) as PoolCandidateRow[]), newsRows,
    lang.lexiconVersion, cfg.feedV2, cfg.stats,
  );
  const missingVersions = [...built.missingVersions, ...missingDiscoverVersions(discoverRows, cfg.levelVersions.maxQueuePerRequest)]
    .filter((id, i, all) => all.indexOf(id) === i);
  // An excluded extra must leave the eligible card it would otherwise displace in the page.
  const rejection = candidateRejection(request, plan);
  let excludedExtra = false;
  function eligibleExtra(item: FeedV2Item | null): boolean {
    if (!item) return false;
    if (rejection(item) === null) return true;
    excludedExtra = true;
    return false;
  }
  const official = (await officialRows(db, request, userId))
    .filter((row) => eligibleExtra(officialItemV2(TOPIC_TREE, row, 0, request.language)));
  const withOfficial = withOfficialItems(TOPIC_TREE, built.response, official, request);
  const eligibleDiscover = discoverRows.filter((row) => eligibleExtra(discoverItemV2(TOPIC_TREE, row, 0, request.language, request.level)));
  const withDiscover = withDiscoverItems(TOPIC_TREE, withOfficial, eligibleDiscover, request, plan.quotas);
  const reverse = (await reverseRows(db, request, plan.quotas, userId, poolParams, cfg))
    .filter((row) => eligibleExtra(reverseItemV2(row, request, 0)));
  const merged = withReverseItems(withDiscover, reverse, request, plan.quotas);
  const { response, rejected } = finalizeFeedPage(request, plan, merged);
  const headers: Record<string, string> = { "cache-control": "private, no-store" };
  if (response.items.length === 0) {
    headers["x-okiri-feed-empty-reason"] = excludedExtra || Object.keys(rejected).length > 0 ? "excluded-candidates"
      : news.error || discover.error ? "source-unavailable"
      : missingVersions.length > 0 ? "versions-pending"
      : "no-eligible-supply";
  }
  const sideEffects: PromiseLike<unknown>[] = [];
  if (missingVersions.length > 0) {
    sideEffects.push(db.rpc("queue_level_versions", {
      p_language: request.language, p_level: request.level, p_original_ids: missingVersions.slice(0, cfg.levelVersions.maxQueuePerRequest),
    }));
  }
  // H5 (security audit): demand is counted for signed-in learners only, once per learner per day.
  if (request.kinds.includes("news") && await mayRecordNewsDemand(userId, new Date().toISOString().slice(0, 10), countDaily(db))) {
    sideEffects.push(db.rpc("record_news_demand", {
      p_language: request.language, p_country: request.news.countryCode,
      p_outlets: [...new Set([...request.news.outlets, ...request.follows.outlets])], p_topics: demandTopics(TOPIC_TREE, request),
    }));
  }
  // Engine v3 item 1: the serve log (best effort; a repeated request id keeps its first row).
  const logRow = serveLogRow(request, plan.quotas, response, userId,
    { priorVersion: ENGINE_V3_CONFIG.itemPrior.version, priorN: plan.params.contentPriorN });
  if (logRow) {
    const write = Promise.resolve(db.from("feed_serve_log").upsert(logRow, { onConflict: "request_id", ignoreDuplicates: true }))
      .then(({ error }: { error: { message: string } | null }) => {
        if (error) console.error(`feed_serve_log insert failed: ${error.message}`);
      })
      .catch((e) => console.error(`feed_serve_log insert failed: ${String(e)}`));
    // In the background where the platform allows it, so the page is never held for its own log.
    // deno-lint-ignore no-explicit-any
    const edge = (globalThis as any).EdgeRuntime;
    if (edge && typeof edge.waitUntil === "function") edge.waitUntil(write);
    else sideEffects.push(write);
  }
  for (const r of await Promise.allSettled(sideEffects)) {
    if (r.status === "rejected") console.error(`feed v2 side effect failed: ${String(r.reason)}`);
  }
  // Wave 5 (the headline sandwich): stored native headlines and A1 target lines for the page's articles (a read failure serves none).
  const lines = await readHeadlineLines(db, articleIds(response), [request.language, request.nativeLanguage]);
  return json(withHeadlineLines(response, lines, request.nativeLanguage), 200, headers);
}

/**
 * Wave 5 (first open): the news rows a first-session page may serve (`gentleNews`): the tone flags
 * are read with `original_tone_flags` (migration 0029); a read failure keeps the sensitive-topic
 * filter and treats every flag as unset (true).
 */
async function gentleNewsRows(db: Db, request: Parameters<typeof wantsGentleNews>[0], rows: NewsCandidateRow[]): Promise<NewsCandidateRow[]> {
  if (!wantsGentleNews(request) || rows.length === 0) return rows;
  let flags: ToneFlagRow[] = [];
  try {
    const { data, error } = await db.rpc("original_tone_flags", { p_ids: toneQueryIds(rows) });
    if (error) console.error(`original_tone_flags failed: ${error.message}`);
    else flags = (data ?? []) as ToneFlagRow[];
  } catch (e) {
    console.error(`original_tone_flags failed: ${String(e)}`);
  }
  return gentleNews(TOPIC_TREE, rows, request, toneLookup(flags));
}

/** Wave 5 (reverse videos): the reverse source's rows (`reverse_candidates`, migration 0030); none on a read failure or no room. */
async function reverseRows(
  db: Db, request: Parameters<typeof reverseParams>[0], quotas: Parameters<typeof reverseParams>[1], userId: string | null,
  pool: Parameters<typeof reverseParams>[3], cfg: Config,
): Promise<ReverseCandidateRow[]> {
  const p = reverseParams(request, quotas, userId, pool, cfg.feedV2.seenWindowDays, cfg.feedV2.metadataMaxAgeDays);
  if (!p) return [];
  try {
    const { data, error } = await db.rpc("reverse_candidates", { p });
    if (error) {
      console.error(`reverse_candidates failed: ${error.message}`);
      return [];
    }
    return (data ?? []) as ReverseCandidateRow[];
  } catch (e) {
    console.error(`reverse_candidates failed: ${String(e)}`);
    return [];
  }
}

/** Task #35: the official accounts' candidate rows for this request (none on a read failure or no room). */
async function officialRows(db: Db, request: Parameters<typeof officialParams>[0], userId: string | null): Promise<OfficialCandidateRow[]> {
  const p = officialParams(request, userId);
  if (!p) return [];
  try {
    const { data, error } = await db.rpc("official_candidates", { p });
    if (error) {
      console.error(`official_candidates failed: ${error.message}`);
      return [];
    }
    return (data ?? []) as OfficialCandidateRow[];
  } catch (e) {
    console.error(`official_candidates failed: ${String(e)}`);
    return [];
  }
}

/** One unit of a global daily counter (`consume_daily_counter`); throws when the counter fails. */
function countDaily(db: Db) {
  return async (kind: string, day: string, cap: number): Promise<boolean> => {
    const { data, error } = await db.rpc("consume_daily_counter", { p_kind: kind, p_day: day, p_cap: cap });
    if (error) throw new Error(error.message);
    return data === true;
  };
}

/** FE-22: the learner's active follows for one target language (none on a read failure). */
async function storedFollows(db: Db, userId: string, language: string) {
  const { data, error } = await db.from("user_follows").select("kind, ref, label, created_at, updated_at, removed_at")
    .eq("user_id", userId).eq("language", language).is("removed_at", null);
  if (error) {
    console.error(`user_follows read failed: ${error.message}`);
    return [];
  }
  return fromDbRows((data ?? []) as FollowRow[]);
}

Deno.serve(async (req) => {
  const pre = preflight(req);
  if (pre) return pre;
  if (req.method !== "GET" && req.method !== "POST") return json({ error: "method not allowed" }, 405);
  const cfg = config();

  let input: Record<string, unknown>;
  if (req.method === "GET") {
    input = Object.fromEntries(new URL(req.url).searchParams.entries());
  } else {
    const length = Number(req.headers.get("content-length") ?? 0);
    if (length > 64 * 1024) return json({ error: "body too large" }, 413);
    try {
      const body = await req.json();
      if (typeof body !== "object" || body === null || Array.isArray(body)) return json({ error: "body must be an object" }, 400);
      input = body as Record<string, unknown>;
    } catch {
      return json({ error: "body must be JSON" }, 400);
    }
  }
  if (req.method === "POST" && input.v === 2) return await feedV2(req, input, cfg);
  // FE-21: the request's target language; v1 requests name none and get the default.
  const language = resolveLanguage(input.language, cfg);
  if (!language.ok) return json({ error: language.error }, 400);
  const parsed = parseFeedRequest(input, cfg.feed);
  if (!parsed.ok) return json({ error: parsed.error }, 400);
  const request = parsed.value;
  const window = bandWindow(request.level, request.stretch, cfg.feed);

  const db = adminClient();
  const { data, error } = await db.rpc("feed_candidates", {
    p_language: language.value.code,
    p_kinds: request.kinds,
    p_band_lo: window.lo,
    p_band_hi: window.hi,
    p_exclude: request.exclude,
    p_muted_topics: mutedTopics(request.topicWeights, cfg.feed),
    p_limit: cfg.feed.candidatePoolSize,
  });
  if (error) {
    console.error(`feed_candidates failed: ${error.message}`);
    return json({ error: "pool unavailable" }, 503);
  }
  const chosen = selectCandidates((data ?? []) as CandidateRow[], request, new Date(), cfg.feed);
  return json(
    { items: chosen.map((r) => toFeedItem(r)), level: request.level, window: { lo: window.lo, hi: window.hi }, seed: request.seed },
    200,
    { "cache-control": "private, max-age=60" },
  );
});
