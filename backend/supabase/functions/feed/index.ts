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

import { bandWindow, mutedTopics, parseFeedRequest, selectCandidates, toFeedItem } from "../_shared/feed_select.ts";
import type { CandidateRow } from "../_shared/feed_select.ts";
import { adminClient, config, json, preflight } from "../_shared/runtime.ts";
import { resolveLanguage } from "../_shared/languages.ts";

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
