// official_accounts.ts — task #35: the official Okiri accounts in the feed (the pure half).
//
// Owner (marketing plan §13, 8 December 2026): finished marketing content surfaces in the
// app from official Okiri accounts, split into sections (Okiri, Okiri News, Okiri Sports,
// Okiri Stories), shown in the feed like any creator, clearly labelled as Okiri's own, and
// never over-dominating it.
//
// The content contract (migration 0023, documented for the marketing side in the build
// plan's task #35 appendix): the marketing pipeline writes one `official_items` row per
// finished, checked, published per-language VIDEO (a YouTube upload on Okiri's channel),
// with its account, level, topic nodes and rights tier. `official_candidates(p)` returns
// the rows a request may see. This file plans that call and merges its rows into a v2
// response AFTER assembly, on its own small cap (`OFFICIAL_CONFIG.shareMax`, larger when
// the learner follows an account), with `origin.source = "official"` and the propensities
// of every item recomputed so they still sum to 1.
//
// Following: an account is followed as an `outlet` follow with a reserved ref under
// okiri.app (`news.okiri.app` …), so FE-22's lists, sync and SQL take it unchanged.
//
// Language-agnostic: rows are keyed by target language; nothing here names one, and no
// text is generated (titles are the marketing items' own reviewed titles).

import { CEFR_BANDS, OFFICIAL_CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import { FEED_CONTRACT_VERSION } from "./feed_v2_contract.ts";
import type { CandidateSource, FeedOfficialAccount, FeedV2Item, FeedV2Request, FeedV2Response } from "./feed_v2_contract.ts";
import { wireTopics } from "./feed_v2_select.ts";
import { feedTopicOf, isSensitive } from "./topics.ts";
import type { TopicTree } from "./topics.ts";

/** The configuration this file reads (tests pass variants of the same shape). */
export interface OfficialConfig {
  accounts: Record<string, { name: string; followRef: string }>;
  followDomain: string;
  shareMax: number;
  followedShareMax: number;
  maxPerResponse: number;
  overFetchFactor: number;
  inAppRightsTiers: readonly string[];
  bandBelow: number;
  bandAbove: number;
  seenWindowDays: number;
  typeAccounts: Record<string, string>;
}

const DEFAULT: OfficialConfig = OFFICIAL_CONFIG;

/** One row of `official_candidates` (migration 0023). */
export interface OfficialCandidateRow {
  account: string;
  video_id: string;
  channel_id: string | null;
  duration_seconds: number;
  is_short: boolean;
  title: string;
  thumbnail_url: string | null;
  level: string | null;
  topics: { id: number; w: number }[] | null;
  target_language_audio: boolean;
  published_at: string | null;
  source_score: number;
}

/** The arguments of `official_candidates(p)`. */
export interface OfficialParams {
  language: string;
  levels: CefrBand[];
  kinds: ("short" | "clip")[];
  accounts: string[];
  followed: string[];
  rights: string[];
  exclude: string[];
  userId: string | null;
  seenDays: number;
  limit: number;
}

const VIDEO_ID = /^[A-Za-z0-9_-]{11}$/;
const CHANNEL_ID = /^UC[A-Za-z0-9_-]{22}$/;

/** The account's wire identity, or null for an account this server does not serve. */
export function officialAccount(key: string, cfg: OfficialConfig = DEFAULT): FeedOfficialAccount | null {
  const a = cfg.accounts[key];
  return a ? { account: key, name: a.name, followRef: a.followRef } : null;
}

/** Is `ref` an official account's follow ref (okiri.app or below it)? News search never searches these. */
export function isOfficialFollowRef(ref: string, cfg: OfficialConfig = DEFAULT): boolean {
  const r = ref.trim().toLowerCase();
  return r === cfg.followDomain || r.endsWith(`.${cfg.followDomain}`);
}

/** The account a marketing item type lands in (`typeAccounts`, else the main Okiri account). */
export function accountForType(type: string, cfg: OfficialConfig = DEFAULT): string {
  return cfg.typeAccounts[type] ?? "okiri";
}

/** The official accounts the request follows (its follows' and its news preferences' outlets), in config order. */
export function followedAccounts(req: FeedV2Request, cfg: OfficialConfig = DEFAULT): string[] {
  const refs = new Set([...req.follows.outlets, ...req.news.outlets].map((r) => r.trim().toLowerCase()));
  return Object.entries(cfg.accounts).filter(([, a]) => refs.has(a.followRef)).map(([k]) => k);
}

/** How many official items this response may carry: 0 when no video kind is asked for. */
export function officialSlots(req: FeedV2Request, cfg: OfficialConfig = DEFAULT): number {
  if (!req.kinds.some((k) => k === "short" || k === "clip")) return 0;
  const share = followedAccounts(req, cfg).length > 0 ? cfg.followedShareMax : cfg.shareMax;
  return Math.max(0, Math.min(cfg.maxPerResponse, Math.floor(req.limit * share)));
}

/** The levels an official item may be at: level − bandBelow … level + bandAbove (+1 with stretch). */
export function officialLevels(level: CefrBand, stretch: boolean, cfg: OfficialConfig = DEFAULT): CefrBand[] {
  const i = CEFR_BANDS.indexOf(level);
  const lo = Math.max(0, i - cfg.bandBelow);
  const hi = Math.min(CEFR_BANDS.length - 1, i + cfg.bandAbove + (stretch ? 1 : 0));
  return CEFR_BANDS.slice(lo, hi + 1) as CefrBand[];
}

/** The SQL arguments, or null when the request leaves no room for official items. */
export function officialParams(req: FeedV2Request, userId: string | null, cfg: OfficialConfig = DEFAULT): OfficialParams | null {
  const slots = officialSlots(req, cfg);
  if (slots <= 0) return null;
  return {
    language: req.language,
    levels: officialLevels(req.level, req.stretch, cfg),
    kinds: req.kinds.filter((k): k is "short" | "clip" => k === "short" || k === "clip"),
    accounts: Object.keys(cfg.accounts),
    followed: followedAccounts(req, cfg),
    rights: [...cfg.inAppRightsTiers],
    exclude: req.exclude.filter((id) => id.startsWith("yt:")),
    userId,
    seenDays: cfg.seenWindowDays,
    limit: slots * Math.max(1, cfg.overFetchFactor),
  };
}

const round4 = (x: number) => Math.round(x * 1e4) / 1e4;

/** An official row as a v2 wire item, or null when it cannot be served (unknown account, bad id or duration, no title). */
export function officialItemV2(
  tree: TopicTree,
  row: OfficialCandidateRow,
  propensity: number,
  language: string,
  cfg: OfficialConfig = DEFAULT,
): FeedV2Item | null {
  const official = officialAccount(row.account, cfg);
  const title = (row.title ?? "").trim();
  if (!official || !VIDEO_ID.test(row.video_id) || !Number.isInteger(row.duration_seconds) || row.duration_seconds <= 0 || !title) {
    return null;
  }
  const topics = wireTopics(tree, row.topics ?? []);
  const level = (CEFR_BANDS as readonly string[]).includes(row.level ?? "") ? row.level as CefrBand : null;
  const fallbackTopic = row.account === "news" ? "news" : row.account === "sports" ? "sports" : "entertainment";
  return {
    v: FEED_CONTRACT_VERSION,
    id: `yt:${row.video_id}`,
    kind: row.is_short ? "short" : "clip",
    language,
    topic: (topics.length > 0 ? feedTopicOf(tree, topics[0].id) : null) ?? fallbackTopic,
    topics,
    // The marketing item's target level, not a measured band: shown as "≈".
    level,
    levelIsEstimate: level !== null,
    title,
    // The creator is the account itself, never a person or another channel.
    source: { creator: official.name, platform: "youtube", url: `https://www.youtube.com/watch?v=${row.video_id}` },
    publishedAt: row.published_at,
    video: {
      videoId: row.video_id,
      durationSeconds: row.duration_seconds,
      clipStart: null,
      clipEnd: null,
      isShort: row.is_short,
      thumbnailUrl: row.thumbnail_url?.startsWith("https://") ? row.thumbnail_url : `https://img.youtube.com/vi/${row.video_id}/mqdefault.jpg`,
      isTargetLanguageAudio: row.target_language_audio,
      requiresTargetTranscript: !row.is_short && !row.target_language_audio,
    },
    difficulty: null,
    lex: null,
    priors: null,
    origin: { source: "official", score: Number.isFinite(row.source_score) ? round4(row.source_score) : 0, propensity: round4(propensity) },
    starterBand: null,
    sensitive: topics.some((t) => isSensitive(tree, t.id)),
    channelId: row.channel_id && CHANNEL_ID.test(row.channel_id) ? row.channel_id : null,
    learnerFriendly: true,
    official,
  };
}

/**
 * The rows to serve, in order: followed accounts first, then round-robin across the accounts
 * (newest first within each), so no single account fills the official slots.
 */
export function orderOfficialRows(rows: readonly OfficialCandidateRow[], followed: readonly string[]): OfficialCandidateRow[] {
  const byAccount = new Map<string, OfficialCandidateRow[]>();
  const newest = [...rows].sort((a, b) => (b.published_at ?? "").localeCompare(a.published_at ?? "") || a.video_id.localeCompare(b.video_id));
  for (const r of newest) byAccount.set(r.account, [...(byAccount.get(r.account) ?? []), r]);
  const order = [...followed.filter((a) => byAccount.has(a)), ...[...byAccount.keys()].filter((a) => !followed.includes(a)).sort()];
  const out: OfficialCandidateRow[] = [];
  // Followed accounts' rows come first (round-robin among them), then everyone's.
  const rounds = (accounts: string[]) => {
    const queues = accounts.map((a) => [...(byAccount.get(a) ?? [])]);
    while (queues.some((q) => q.length > 0)) for (const q of queues) { const r = q.shift(); if (r) out.push(r); }
  };
  rounds(order.filter((a) => followed.includes(a)));
  rounds(order.filter((a) => !followed.includes(a)));
  return out;
}

/**
 * The response with up to `officialSlots` official items added. Items already in the page (the
 * same YouTube video from the pool) are skipped; when the page is full, the last items (the fill
 * order's tail) make room. Every item's propensity and `countsBySource` are recomputed.
 */
export function withOfficialItems(
  tree: TopicTree,
  response: FeedV2Response,
  rows: readonly OfficialCandidateRow[],
  req: FeedV2Request,
  cfg: OfficialConfig = DEFAULT,
): FeedV2Response {
  const slots = officialSlots(req, cfg);
  if (slots <= 0 || rows.length === 0) return response;
  const present = new Set(response.items.map((i) => i.id));
  const picked: FeedV2Item[] = [];
  for (const row of orderOfficialRows(rows, followedAccounts(req, cfg))) {
    if (picked.length >= slots) break;
    const item = officialItemV2(tree, row, 0, req.language, cfg);
    if (!item || present.has(item.id) || !req.kinds.includes(item.kind as FeedV2Request["kinds"][number])) continue;
    present.add(item.id);
    picked.push(item);
  }
  if (picked.length === 0) return response;
  const room = Math.max(0, req.limit - picked.length);
  const items = [...response.items.slice(0, room), ...picked];
  const counts: Partial<Record<CandidateSource, number>> = {};
  for (const it of items) counts[it.origin.source] = (counts[it.origin.source] ?? 0) + 1;
  const withPropensity = items.map((it) => ({
    ...it, origin: { ...it.origin, propensity: round4((counts[it.origin.source] ?? 0) / items.length) },
  }));
  return { ...response, countsBySource: counts, items: withPropensity };
}
