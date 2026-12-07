// feed_select.ts — the feed function's v1 candidate heuristic, and the
// FeedItem-shaped JSON it returns (pure).
//
// The ranking proper stays on the device (FeedRanker: taste, exploration,
// composition, inserts). The server only chooses WHICH pool videos to send:
// the right level window, not muted, not already seen, a sensible mix of the
// learner's topics, fresh content boosted and evergreen content kept, and no
// channel flooding the page. Scores use the same weights as the device
// (Tuning MARK Feed, mirrored in CONFIG.feed).

import { CEFR_BANDS, CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import type { FeedTopic, PoolKind } from "./types.ts";

export type FeedConfig = typeof CONFIG.feed;

/** A pool row as `feed_candidates` returns it. */
export interface CandidateRow {
  id: string;
  kind: PoolKind;
  topic: FeedTopic;
  title: string;
  channel_id: string | null;
  channel_title: string | null;
  duration_seconds: number;
  thumbnail_url: string | null;
  published_at: string | null;
  audio_match: "target" | "other" | "unknown";
  requires_target_transcript: boolean;
  clip_start: number | null;
  clip_end: number | null;
  clip_method: string | null;
  estimated_band: CefrBand | null;
  band_rank: number | null;
  difficulty_score: number | null;
  words_per_second: number | null;
}

/** What the learner asked for (parsed and clamped). */
export interface FeedRequest {
  level: CefrBand;
  stretch: boolean;
  kinds: PoolKind[];
  topicWeights: Partial<Record<FeedTopic, number>>;
  exclude: string[];
  limit: number;
  seed: number;
}

/** The inclusive band-rank window the feed offers a learner. */
export function bandWindow(level: CefrBand, stretch: boolean, cfg: FeedConfig = CONFIG.feed): { lo: number; hi: number; target: number } {
  const rank = CEFR_BANDS.indexOf(level) + 1;
  const target = Math.min(CEFR_BANDS.length, rank + (stretch ? cfg.stretchOffset : 0));
  return {
    lo: Math.max(1, rank - cfg.bandsBelow),
    hi: Math.min(CEFR_BANDS.length, target + cfg.bandsAbove),
    target,
  };
}

/** Level fit 0…1: 1 at the target band, falling off per band — harder upward. */
export function levelFit(bandRankValue: number | null, target: number, cfg: FeedConfig = CONFIG.feed): number {
  if (bandRankValue === null) return cfg.unknownLevelFit;
  const diff = bandRankValue - target;
  const falloff = diff > 0 ? cfg.levelFitFalloffUp : cfg.levelFitFalloffDown;
  return Math.max(0, 1 - Math.abs(diff) * falloff);
}

/** Freshness 0…1: 1 when just published, 0 at the horizon and after (evergreen). */
export function freshness(publishedAt: string | null, now: Date, cfg: FeedConfig = CONFIG.feed): number {
  if (!publishedAt) return cfg.unknownFreshness;
  const t = Date.parse(publishedAt);
  if (!Number.isFinite(t)) return cfg.unknownFreshness;
  const days = (now.getTime() - t) / 86_400_000;
  return Math.max(0, Math.min(1, 1 - days / cfg.freshnessHorizonDays));
}

/** Topics the learner muted (affinity at or below the mute threshold). */
export function mutedTopics(weights: Partial<Record<FeedTopic, number>>, cfg: FeedConfig = CONFIG.feed): FeedTopic[] {
  return (Object.entries(weights) as Array<[FeedTopic, number]>)
    .filter(([, w]) => w <= cfg.topicMuteThreshold)
    .map(([t]) => t);
}

/** A small seeded PRNG (mulberry32), so a page is reproducible from its seed. */
export function seededRandom(seed: number): () => number {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6D2B79F5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

/** Score, then pick `limit` candidates with at most `maxPerChannel` per channel. */
export function selectCandidates(rows: CandidateRow[], req: FeedRequest, now: Date, cfg: FeedConfig = CONFIG.feed): CandidateRow[] {
  const { target } = bandWindow(req.level, req.stretch, cfg);
  const excluded = new Set(req.exclude);
  const muted = new Set(mutedTopics(req.topicWeights, cfg));
  const random = seededRandom(req.seed);
  const scored = rows
    .filter((r) => !excluded.has(r.id) && !muted.has(r.topic) && req.kinds.includes(r.kind))
    .map((r) => {
      const affinity = Math.max(-1, Math.min(1, req.topicWeights[r.topic] ?? 0));
      const s = affinity * cfg.affinityWeight +
        levelFit(r.band_rank, target, cfg) * cfg.levelWeight +
        freshness(r.published_at, now, cfg) * cfg.freshnessWeight +
        random() * cfg.jitter;
      return { r, s };
    })
    .sort((a, b) => b.s - a.s || a.r.id.localeCompare(b.r.id));
  const perChannel = new Map<string, number>();
  const out: CandidateRow[] = [];
  for (const { r } of scored) {
    if (out.length >= req.limit) break;
    const key = r.channel_id ?? r.channel_title ?? r.id;
    const n = perChannel.get(key) ?? 0;
    if (n >= cfg.maxPerChannel) continue;
    perChannel.set(key, n + 1);
    out.push(r);
  }
  return out;
}

/** A pool row as the app's FeedItem JSON (FeedItem.swift field names). */
export function toFeedItem(r: CandidateRow, origin: "pool" | "live" = "pool") {
  const isShort = r.kind === "short";
  return {
    id: `yt:${r.id}`,
    kind: r.kind,
    topic: r.topic,
    // The band is an ESTIMATE from the transcript (v1, uncalibrated); the app labels it so.
    level: r.estimated_band,
    levelIsEstimate: r.estimated_band !== null,
    title: r.title,
    source: {
      creator: r.channel_title ?? "Unknown channel",
      platform: "youtube",
      url: `https://www.youtube.com/watch?v=${r.id}`,
    },
    publishedAt: r.published_at,
    video: {
      videoId: r.id,
      durationSeconds: r.duration_seconds,
      clipStart: isShort ? null : r.clip_start,
      clipEnd: isShort ? null : r.clip_end,
      isShort,
      thumbnailUrl: r.thumbnail_url ?? `https://img.youtube.com/vi/${r.id}/mqdefault.jpg`,
      isTargetLanguageAudio: r.audio_match === "target",
      requiresTargetTranscript: r.requires_target_transcript,
    },
    difficulty: r.difficulty_score === null ? null : { score: r.difficulty_score, wordsPerSecond: r.words_per_second },
    origin,
  };
}

/** Parse the feed request from query parameters or a JSON body; clamps every field. */
export function parseFeedRequest(input: Record<string, unknown>, cfg: FeedConfig = CONFIG.feed): { ok: true; value: FeedRequest } | { ok: false; error: string } {
  const level = String(input.level ?? "").toUpperCase() as CefrBand;
  if (!CEFR_BANDS.includes(level)) return { ok: false, error: "level must be one of A1…C2" };
  const stretch = input.stretch === true || input.stretch === "true" || input.stretch === "1";
  const kindsRaw = Array.isArray(input.kinds) ? input.kinds : String(input.kinds ?? "short,clip").split(",");
  const kinds = kindsRaw.map((k) => String(k).trim()).filter((k): k is PoolKind => k === "short" || k === "clip");
  if (kinds.length === 0) return { ok: false, error: "kinds must include short and/or clip" };

  let topicWeights: Partial<Record<FeedTopic, number>> = {};
  if (input.topics && typeof input.topics === "object" && !Array.isArray(input.topics)) {
    topicWeights = input.topics as Partial<Record<FeedTopic, number>>;
  } else if (typeof input.topics === "string" && input.topics !== "") {
    // "music:0.8,sports:-1"
    for (const pair of input.topics.split(",")) {
      const [t, w] = pair.split(":");
      if (t && w !== undefined) topicWeights[t.trim() as FeedTopic] = Number(w);
    }
  }
  for (const [t, w] of Object.entries(topicWeights)) {
    if (typeof w !== "number" || !Number.isFinite(w) || !/^[a-z]{2,20}$/.test(t)) delete topicWeights[t as FeedTopic];
  }

  const excludeRaw = Array.isArray(input.exclude) ? input.exclude : String(input.exclude ?? "").split(",");
  const exclude = excludeRaw
    .map((x) => String(x).trim().replace(/^yt:/, ""))
    .filter((x) => /^[A-Za-z0-9_-]{11}$/.test(x))
    .slice(0, cfg.maxExcludedIds);

  const limitRaw = Number(input.limit ?? cfg.defaultLimit);
  const limit = Math.max(1, Math.min(cfg.maxLimit, Number.isFinite(limitRaw) ? Math.floor(limitRaw) : cfg.defaultLimit));
  const seedRaw = Number(input.seed);
  const seed = Number.isFinite(seedRaw) ? Math.floor(seedRaw) : Math.floor(Math.random() * 2 ** 31);
  return { ok: true, value: { level, stretch, kinds, topicWeights, exclude, limit, seed } };
}
