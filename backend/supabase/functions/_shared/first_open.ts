// first_open.ts — wave 5, "First open: a full, live, easy feed" (pass 3 notes, 8 December 2026):
// the server half that is not the quota split (that is `first_open_mix.ts`, read by
// `feed_v2_select.allocateQuotas`).
//
// 1. Discover pieces (and stories) are a v2 feed source. Okiri's researched pieces live in the
//    shared `originals` table (kind `discover` / `story`) with their shared level versions in
//    `original_level_versions`, exactly like news. `discover_candidates_v2(p)` (migration 0029)
//    nominates them at the request's language and level; this file plans that call and builds
//    each row as a summary card (wire kind `news`, `news.bucket` = `discover` / `story`,
//    `origin.source` = `discover`), merged into the response AFTER assembly on its own quota
//    (as the official accounts are), so no other source's ordering changes. `buildResponse` fills
//    the discover slots from the pool first and `withDiscoverItems` makes room, so a short discover
//    shelf never shortens the page. A piece without a ready version is queued for the `level_versions` job like a news story.
// 2. News in the first sessions is easy and safe: a story whose `tone_ok` is false (the news
//    package's tone classification; absent reads as true) or that sits on a sensitive topic node
//    is left out of a starter page (`gentleNews`). `original_tone_flags(ids)` (migration 0029)
//    reads the flag whether or not the column exists yet.
//
// Never generated text here: headlines and paragraphs are the shared level versions' own.
// Language-agnostic: the request names its target language; nothing here names one.

import { CONFIG, FIRST_OPEN_CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import { ARTICLE_BUCKETS, FEED_CONTRACT_VERSION } from "./feed_v2_contract.ts";
import type { ArticleBucket, CandidateSource, FeedV2Item, FeedV2Request, FeedV2Response } from "./feed_v2_contract.ts";
import { newsImage, wireTopics } from "./feed_v2_select.ts";
import type { NewsCandidateRow, Quotas } from "./feed_v2_select.ts";
import { wireLexFromRow } from "./lexicon.ts";
import { itemPriors } from "./smoothing.ts";
import type { SmoothingConfig } from "./smoothing.ts";
import { feedTopicOf, isSensitive } from "./topics.ts";
import type { TopicTree } from "./topics.ts";

/** The configuration this file reads (tests pass variants of the same shape). */
export interface FirstOpenConfig {
  discoverOverFetch: number;
  discoverMaxPerResponse: number;
  discoverKinds: readonly string[];
  gentleNewsInStarter: boolean;
}

const DEFAULT: FirstOpenConfig = FIRST_OPEN_CONFIG;

// ---------------------------------------------------------------------------
// Discover: the SQL call

/** The single jsonb argument of `discover_candidates_v2` (migration 0029). */
export interface DiscoverParams {
  language: string;
  level: CefrBand;
  kinds: string[];
  userId: string | null;
  /** Original ids (uuid) the device already holds or saw ("news:<id>:…" ids of the request's exclude list). */
  exclude: string[];
  interestTopics: number[];
  blockedTopics: number[];
  seenDays: number;
  seed: number;
  limit: number;
}

/** One row of `discover_candidates_v2`. */
export interface DiscoverCandidateRow {
  source_score: number;
  original_id: string;
  kind: string;
  source_language: string;
  source_headline: string;
  published_at: string | null;
  topic_ids: number[];
  /** The first page the piece was written from (discover), or null (a story without one). */
  source_url: string | null;
  /** That page's host ("en.wikipedia.org"); the card's credit names it. */
  source_host: string | null;
  images: unknown[];
  version_headline: string | null;
  version_paragraphs: string[] | null;
  version_lex: unknown | null;
}

/** The discover slots of a planned request (0 when the request asks for no news). */
export function discoverSlots(quotas: Quotas, cfg: FirstOpenConfig = DEFAULT): number {
  return Math.max(0, Math.min(cfg.discoverMaxPerResponse, quotas.discover ?? 0));
}

/** The SQL arguments, or null when the request leaves no room for discover pieces. */
export function discoverParams(
  req: FeedV2Request,
  quotas: Quotas,
  userId: string | null,
  interestTopics: readonly number[],
  blockedTopics: readonly number[],
  seenDays: number,
  cfg: FirstOpenConfig = DEFAULT,
): DiscoverParams | null {
  const slots = discoverSlots(quotas, cfg);
  if (slots <= 0) return null;
  return {
    language: req.language,
    level: req.level,
    kinds: [...cfg.discoverKinds],
    userId,
    exclude: req.exclude.filter((id) => id.startsWith("news:")).map((id) => id.split(":")[1]).filter(Boolean),
    interestTopics: [...interestTopics],
    blockedTopics: [...blockedTopics],
    seenDays,
    seed: req.seed,
    limit: slots * Math.max(1, cfg.discoverOverFetch),
  };
}

const isObj = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v);
const round4 = (x: number) => Math.round(x * 1e4) / 1e4;

/** The card bucket of an original kind; null for a kind this source does not serve. */
export function articleBucket(kind: string): ArticleBucket | null {
  return (ARTICLE_BUCKETS as readonly string[]).includes(kind) ? kind as ArticleBucket : null;
}

/**
 * A discover row as a v2 summary card, or null when it cannot be served honestly: no ready
 * version, no https source page to link (the card always links where the facts came from), or no
 * host to credit. The id is the summary id (`news:<id>:<language>:<level>`), so the reader's level
 * switch, seen lists and the rewrite path treat it like any summary.
 */
export function discoverItemV2(
  tree: TopicTree,
  row: DiscoverCandidateRow,
  propensity: number,
  language: string,
  level: CefrBand,
  smoothing: SmoothingConfig = CONFIG.stats,
  fallbackTopic: string = CONFIG.feedV2.newsFallbackTopic,
): FeedV2Item | null {
  const bucket = articleBucket(row.kind);
  if (!bucket || !row.version_headline || !row.version_paragraphs?.length) return null;
  const url = row.source_url ?? "";
  const host = (row.source_host ?? "").trim().toLowerCase();
  if (!url.startsWith("https://") || host === "") return null;
  const topics = wireTopics(tree, (row.topic_ids ?? []).map((id) => ({ id, w: 1 })));
  const lexRow = isObj(row.version_lex) ? row.version_lex : null;
  const lex = lexRow ? wireLexFromRow({
    lemma_ids: lexRow.lemmaIds as number[], lemma_counts: lexRow.counts as number[], lemma_bands: lexRow.bands as number[],
    form_map: lexRow.forms as Record<string, number>, syllables_per_second: null, lex_stats: null, words_per_second: null,
  }) : null;
  return {
    v: FEED_CONTRACT_VERSION,
    id: `news:${row.original_id}:${language}:${level}`,
    kind: "news",
    language,
    topic: (topics.length > 0 ? feedTopicOf(tree, topics[0].id) : null) ?? fallbackTopic,
    topics,
    level,
    levelIsEstimate: false,
    title: row.version_headline,
    source: { creator: "Okiri", platform: "okiri", url },
    publishedAt: row.published_at,
    news: {
      storyId: row.original_id,
      summary: row.version_paragraphs.join("\n\n"),
      summaryLevel: level,
      sourceOutlet: { id: host, name: host },
      originalUrl: url,
      sourceLanguage: row.source_language,
      sourceHeadline: row.source_headline,
      bucket,
      countryCodes: [],
      image: newsImage(row.images ?? []),
    },
    lex,
    priors: itemPriors(null, null, "news", smoothing),
    origin: { source: "discover", score: Number.isFinite(row.source_score) ? round4(row.source_score) : 0, propensity: round4(propensity) },
    starterBand: null,
    sensitive: topics.some((t) => isSensitive(tree, t.id)),
    channelId: null,
    learnerFriendly: true,
  };
}

/** The discover rows with no ready version (to queue), in order, at most `max`. */
export function missingDiscoverVersions(rows: readonly DiscoverCandidateRow[], max: number): string[] {
  const out: string[] = [];
  for (const r of rows) {
    if (out.length >= max) break;
    if ((!r.version_headline || !r.version_paragraphs?.length) && !out.includes(r.original_id)) out.push(r.original_id);
  }
  return out;
}

/** First-session pages keep sensitive pieces out, as they do sensitive news. */
function keepDiscover(tree: TopicTree, row: DiscoverCandidateRow, starter: boolean): boolean {
  return !starter || !(row.topic_ids ?? []).some((id) => isSensitive(tree, id));
}

/**
 * The response with up to `quotas.discover` discover pieces added (never one already present). When
 * the page is full, the last items make room. Every item's propensity and `countsBySource` are
 * recomputed, as `withOfficialItems` does.
 */
export function withDiscoverItems(
  tree: TopicTree,
  response: FeedV2Response,
  rows: readonly DiscoverCandidateRow[],
  req: FeedV2Request,
  quotas: Quotas,
  cfg: FirstOpenConfig = DEFAULT,
): FeedV2Response {
  const slots = discoverSlots(quotas, cfg);
  if (slots <= 0 || rows.length === 0 || !req.kinds.includes("news")) return response;
  const present = new Set(response.items.map((i) => i.id));
  const picked: FeedV2Item[] = [];
  for (const row of rows) {
    if (picked.length >= slots) break;
    if (!keepDiscover(tree, row, req.starter)) continue;
    const item = discoverItemV2(tree, row, 0, req.language, req.level);
    if (!item || present.has(item.id)) continue;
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

// ---------------------------------------------------------------------------
// Gentle news in the first sessions

/** One row of `original_tone_flags` (migration 0029): the news package's tone flag, true when unset. */
export interface ToneFlagRow {
  original_id: string;
  tone_ok: boolean | null;
}

/** The flags as a lookup; a missing or null flag reads as true (default when absent). */
export function toneLookup(rows: readonly ToneFlagRow[]): Map<string, boolean> {
  const out = new Map<string, boolean>();
  for (const r of rows) out.set(String(r.original_id).toLowerCase(), r.tone_ok !== false);
  return out;
}

/** Whether a request's news must be gentle (a first-session page that asks for news). */
export function wantsGentleNews(req: FeedV2Request, cfg: FirstOpenConfig = DEFAULT): boolean {
  return cfg.gentleNewsInStarter && req.starter && req.kinds.includes("news");
}

/**
 * The news rows a first-session page may serve: none whose tone is flagged not OK (the row's own
 * `tone_ok` when the query returns one, else the looked-up flag, else true) and none on a
 * sensitive topic node. Order is kept. An ordinary request's rows pass unchanged.
 */
export function gentleNews(
  tree: TopicTree,
  rows: readonly NewsCandidateRow[],
  req: FeedV2Request,
  tone: ReadonlyMap<string, boolean>,
  cfg: FirstOpenConfig = DEFAULT,
): NewsCandidateRow[] {
  if (!wantsGentleNews(req, cfg)) return [...rows];
  return rows.filter((r) => {
    const own = (r as NewsCandidateRow & { tone_ok?: boolean | null }).tone_ok;
    const ok = own === false ? false : own === true ? true : tone.get(r.original_id.toLowerCase()) ?? true;
    return ok && !(r.topic_ids ?? []).some((id) => isSensitive(tree, id));
  });
}

/** The ids `original_tone_flags` is asked about (uuid-shaped only). */
export function toneQueryIds(rows: readonly NewsCandidateRow[]): string[] {
  const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
  return [...new Set(rows.map((r) => r.original_id).filter((id) => uuid.test(id)))];
}
