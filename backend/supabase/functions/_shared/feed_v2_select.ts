// feed_v2_select.ts — multi-source candidate generation v2 (FE-7), the pure half.
//
// The server NOMINATES candidates; the device scores and composes them (build
// plan §2.1, D2: the server never re-scores across sources). A v2 request is
// parsed and clamped here, its slots are split between sources by quota
// (`allocateQuotas`), the per-source node sets are worked out from the topic
// tree (`sampleTopics`, `adjacentNodes`, `banditExploreDomains`), and the SQL
// function `feed_candidates_v2` (migration 0014) returns each source's rows
// ranked WITHIN that source only. `assemble` then fills each source's quota in
// its own order (dedupe, a per-channel cap, unfilled slots flowing to
// `interest`), records every item's `origin {source, score, propensity}`, and
// `toFeedItemV2` / `newsItemV2` build the FE-0 wire items (topics, lex, priors).
//
// Language-agnostic: the request names its target language; nothing here names one.

import { CEFR_BANDS, CONFIG, ENGINE_V3_CONFIG, FIRST_OPEN_CONFIG, FIRST_SESSION_CONFIG } from "./config.ts";
import type { CefrBand, LanguageConfig } from "./config.ts";
import {
  CONTENT_KINDS, ENTITLEMENT_TIERS, FEED_CONTRACT_VERSION, isLanguageCode, MAX_LEARNING_LEMMAS, MAX_REQUEST_TOPICS, MAX_TOPICS_PER_ITEM,
} from "./feed_v2_contract.ts";
import type {
  CandidateSource, ContentKind, EntitlementTier, FeedNewsImage, FeedV2Item, FeedV2Request, FeedV2Response, NewsBucket, TopicAffinity,
  TopicWeight,
} from "./feed_v2_contract.ts";
import { seededRandom } from "./feed_select.ts";
import { firstOpenShares } from "./first_open_mix.ts";
import { withContentPrior } from "./item_prior.ts";
import { wireLexFromRow } from "./lexicon.ts";
import type { LexColumnsRow } from "./lexicon.ts";
import { namesOutlet } from "./rewrite_checks.ts";
import { itemPriors } from "./smoothing.ts";
import type { EngagementCounts, SmoothingConfig } from "./smoothing.ts";
import {
  ancestorsOf, childrenOf, depthOf, descendantsOf, feedTopicOf, isSensitive, isTasteNode, level1Of, normaliseTags, siblingsOf,
} from "./topics.ts";
import type { TopicTree } from "./topics.ts";

/** Widens `as const` literals so tests may pass other values of the same shape. */
type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : { readonly [K in keyof T]: Widened<T[K]> };
export type FeedV2Config = Widened<typeof CONFIG.feedV2>;

/** The pool sources (videos), in the order quotas are filled. `news` and `packs` are separate. */
export const POOL_SOURCES = ["follows", "starter", "interest", "adjacent", "trending", "fresh", "explore", "search", "vocab"] as const;
export type PoolSource = typeof POOL_SOURCES[number];

// ---------------------------------------------------------------------------
// Request

export type ParseResult = { ok: true; value: FeedV2Request & { entitlement: EntitlementTier } } | { ok: false; error: string };

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const CHANNEL_ID = /^UC[A-Za-z0-9_-]{22}$/;
/** Outlet ids are the outlet's domain ("cnn.com"); older catalogue-style ids ("fixture-outlet-1") also pass. */
const OUTLET_ID = /^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$/;
const CREATOR_ID = /^[A-Za-z0-9._-]{1,100}$/;
const ITEM_ID = /^[A-Za-z0-9:._-]{1,128}$/;
const SLUG = /^[a-z][a-z0-9_]{0,40}$/;
const ARM_KEY = /^[A-Za-z][A-Za-z0-9_]{0,40}$/;
const ARM_TOKEN = /^[A-Za-z0-9._-]{0,40}$/;
const COUNTRY = /^[A-Z]{2}$/;

/** The request's fields; anything else is refused (no unknown text reaches the server's queries). */
const REQUEST_KEYS = new Set([
  "v", "requestId", "language", "nativeLanguage", "level", "stretch", "kinds", "follows", "topics", "domainSamples", "blocked",
  "searchTopics", "profileTopics", "learningLemmaIds", "news", "starter", "exclude", "limit", "seed", "arms", "entitlement",
  "country", "starterStage", "reverseShare",
]);

const isObj = (v: unknown): v is Record<string, unknown> => typeof v === "object" && v !== null && !Array.isArray(v);
const finite = (v: unknown): v is number => typeof v === "number" && Number.isFinite(v);
const clamp = (x: number, lo: number, hi: number) => Math.min(hi, Math.max(lo, x));
const uniq = <T>(xs: T[]): T[] => [...new Set(xs)];

function strings(raw: unknown, re: RegExp, max: number): string[] | null {
  if (raw === undefined) return [];
  if (!Array.isArray(raw)) return null;
  if (!raw.every((x) => typeof x === "string")) return null;
  return uniq((raw as string[]).map((s) => s.trim()).filter((s) => re.test(s))).slice(0, max);
}

function ints(raw: unknown, max: number): number[] | null {
  if (raw === undefined) return [];
  if (!Array.isArray(raw) || !raw.every((x) => Number.isInteger(x))) return null;
  return uniq((raw as number[]).filter((x) => x > 0)).slice(0, max);
}

/**
 * Parses a v2 request: refuses wrong types, unknown fields, an unconfigured language and a
 * malformed id or band; clamps every number and list to its limit; drops malformed list entries.
 */
export function parseFeedRequestV2(
  input: unknown,
  languages: Readonly<Record<string, LanguageConfig>>,
  cfg: FeedV2Config = CONFIG.feedV2,
): ParseResult {
  if (!isObj(input)) return { ok: false, error: "body must be an object" };
  for (const k of Object.keys(input)) if (!REQUEST_KEYS.has(k)) return { ok: false, error: `unknown field: ${k.slice(0, 40)}` };
  const r = input;
  if (r.v !== FEED_CONTRACT_VERSION) return { ok: false, error: `v must be ${FEED_CONTRACT_VERSION}` };
  if (typeof r.requestId !== "string" || !UUID.test(r.requestId)) return { ok: false, error: "requestId must be a UUID" };
  if (!isLanguageCode(r.language) || !Object.hasOwn(languages, r.language)) return { ok: false, error: "language is not a configured target language" };
  if (!isLanguageCode(r.nativeLanguage) || r.nativeLanguage === r.language) return { ok: false, error: "nativeLanguage must be a language code other than the target" };
  if (typeof r.level !== "string" || !(CEFR_BANDS as readonly string[]).includes(r.level)) return { ok: false, error: "level must be A1…C2" };
  if (r.stretch !== undefined && typeof r.stretch !== "boolean") return { ok: false, error: "stretch must be a boolean" };
  if (r.starter !== undefined && typeof r.starter !== "boolean") return { ok: false, error: "starter must be a boolean" };

  const kinds = Array.isArray(r.kinds) ? uniq(r.kinds.filter((k): k is ContentKind => (CONTENT_KINDS as readonly unknown[]).includes(k))) : [];
  if (kinds.length === 0) return { ok: false, error: "kinds must include short, clip and/or news" };

  const f = r.follows === undefined ? {} : r.follows;
  if (!isObj(f)) return { ok: false, error: "follows must be an object" };
  const channels = strings(f.channels, CHANNEL_ID, cfg.maxFollowChannels);
  const outlets = strings(f.outlets, OUTLET_ID, cfg.maxFollowOutlets);
  const followTopics = ints(f.topics, cfg.maxFollowTopics);
  if (!channels || !outlets || !followTopics) return { ok: false, error: "follows: {channels: string[], outlets: string[], topics: integer[]}" };

  if (r.topics !== undefined && !Array.isArray(r.topics)) return { ok: false, error: "topics must be an array" };
  const topics: TopicAffinity[] = [];
  for (const t of (r.topics ?? []) as unknown[]) {
    if (!isObj(t) || !Number.isInteger(t.id) || !finite(t.a)) return { ok: false, error: "topics: [{id: integer, a: number}]" };
    if (!topics.some((x) => x.id === t.id)) topics.push({ id: t.id as number, a: clamp(t.a, -1, 1) });
  }
  topics.splice(MAX_REQUEST_TOPICS);

  const domainSamples: Record<string, number> = {};
  if (r.domainSamples !== undefined) {
    if (!isObj(r.domainSamples)) return { ok: false, error: "domainSamples must be an object" };
    for (const [slug, v] of Object.entries(r.domainSamples).slice(0, cfg.maxDomainSamples)) {
      if (SLUG.test(slug) && finite(v)) domainSamples[slug] = clamp(v, 0, 1);
    }
  }

  const b = r.blocked === undefined ? {} : r.blocked;
  if (!isObj(b)) return { ok: false, error: "blocked must be an object" };
  const blockedTopics = ints(b.topics, cfg.maxBlocked);
  const blockedCreators = strings(b.creators, CREATOR_ID, cfg.maxBlocked);
  if (!blockedTopics || !blockedCreators) return { ok: false, error: "blocked: {topics: integer[], creators: string[]}" };

  const searchTopics = ints(r.searchTopics, cfg.maxSearchTopics);
  const learningLemmaIds = ints(r.learningLemmaIds, MAX_LEARNING_LEMMAS);
  if (!searchTopics || !learningLemmaIds) return { ok: false, error: "searchTopics and learningLemmaIds must be integer arrays" };

  if (r.profileTopics !== undefined && !Array.isArray(r.profileTopics)) return { ok: false, error: "profileTopics must be an array" };
  const profileTopics: TopicWeight[] = [];
  for (const t of (r.profileTopics ?? []) as unknown[]) {
    if (!isObj(t) || !Number.isInteger(t.id) || !finite(t.w)) return { ok: false, error: "profileTopics: [{id: integer, w: number}]" };
    if (!profileTopics.some((x) => x.id === t.id)) profileTopics.push({ id: t.id as number, w: clamp(t.w, 0, 1) });
  }
  profileTopics.splice(MAX_REQUEST_TOPICS);

  const n = r.news === undefined ? {} : r.news;
  if (!isObj(n)) return { ok: false, error: "news must be an object" };
  const mixRaw = [n.intl, n.country, n.interests].map((x) => (finite(x) ? Math.max(0, x) : 0));
  const mixSum = mixRaw.reduce((s, x) => s + x, 0);
  const mix = mixSum > 0 ? mixRaw.map((x) => x / mixSum) : [1 / 3, 1 / 3, 1 / 3];
  const countryCode = typeof n.countryCode === "string" && COUNTRY.test(n.countryCode.toUpperCase()) ? n.countryCode.toUpperCase() : null;
  const newsOutlets = strings(n.outlets, OUTLET_ID, cfg.maxNewsOutlets);
  if (!newsOutlets) return { ok: false, error: "news.outlets must be a string array" };

  // D18 (engine audit): `exclude` is in priority order, most important first (the app sends its held
  // cards, then unplayable videos, then its seen list NEWEST first: PoolFeedRequests.exclusions), so
  // the cap keeps the first `maxExclude` ids. A client must never send its seen list oldest-first.
  const exclude = strings(r.exclude, ITEM_ID, cfg.maxExclude);
  if (!exclude) return { ok: false, error: "exclude must be a string array" };

  const limitRaw = finite(r.limit) ? Math.floor(r.limit) : cfg.defaultLimit;
  const limit = clamp(limitRaw, 1, cfg.maxLimit);
  const seed = Number.isInteger(r.seed) ? (r.seed as number) : 0;

  const arms: Record<string, string | number | boolean> = {};
  if (r.arms !== undefined) {
    if (!isObj(r.arms)) return { ok: false, error: "arms must be an object" };
    for (const [k, v] of Object.entries(r.arms).slice(0, cfg.maxArms)) {
      if (!ARM_KEY.test(k)) continue;
      if (typeof v === "boolean" || finite(v) || (typeof v === "string" && ARM_TOKEN.test(v))) arms[k] = v as string | number | boolean;
    }
  }
  const entitlement: EntitlementTier = (ENTITLEMENT_TIERS as readonly unknown[]).includes(r.entitlement) ? r.entitlement as EntitlementTier : "guest";
  // 0026: an optional explicit country; anything malformed reads as absent.
  const country = typeof r.country === "string" && COUNTRY.test(r.country.trim().toUpperCase()) ? r.country.trim().toUpperCase() : null;
  // Wave 5 (first open): which first session a starter request is; anything malformed reads as 0.
  const starterStage = Number.isInteger(r.starterStage) ? clamp(r.starterStage as number, 0, 9) : 0;
  // Wave 5 (reverse videos): the device's adjusted reverse share; anything malformed reads as absent.
  const reverseShare = finite(r.reverseShare) ? clamp(r.reverseShare, 0, 1) : undefined;

  return {
    ok: true,
    value: {
      v: FEED_CONTRACT_VERSION,
      requestId: r.requestId.toLowerCase(),
      language: r.language,
      nativeLanguage: r.nativeLanguage,
      level: r.level as CefrBand,
      stretch: r.stretch === true,
      kinds,
      follows: { channels, outlets, topics: followTopics },
      topics,
      domainSamples,
      blocked: { topics: blockedTopics, creators: blockedCreators },
      searchTopics,
      profileTopics,
      learningLemmaIds,
      news: { intl: mix[0], country: mix[1], interests: mix[2], countryCode, outlets: newsOutlets },
      starter: r.starter === true,
      exclude,
      limit,
      seed,
      arms,
      entitlement,
      country,
      starterStage,
      ...(reverseShare === undefined ? {} : { reverseShare }),
    },
  };
}

// ---------------------------------------------------------------------------
// Quotas

/** Integer slots per source; the values sum to the request's limit. */
export type Quotas = Partial<Record<CandidateSource, number>>;

/** Largest-remainder rounding of `shares` (any non-negative weights) onto `total` integer slots. */
export function apportion<K extends string>(shares: Partial<Record<K, number>>, total: number): Partial<Record<K, number>> {
  const keys = (Object.keys(shares) as K[]).filter((k) => (shares[k] ?? 0) > 0);
  const sum = keys.reduce((s, k) => s + (shares[k] ?? 0), 0);
  const out: Partial<Record<K, number>> = {};
  if (total <= 0 || sum <= 0) return out;
  const exact = keys.map((k) => ({ k, x: ((shares[k] ?? 0) / sum) * total }));
  let given = 0;
  for (const e of exact) {
    out[e.k] = Math.floor(e.x);
    given += out[e.k]!;
  }
  // Remainders, largest first; ties keep the caller's key order (stable).
  exact.sort((a, b) => (b.x - Math.floor(b.x)) - (a.x - Math.floor(a.x)));
  for (let i = 0; given < total; i++, given++) out[exact[i % exact.length].k]! += 1;
  return out;
}

/** True when the learner follows a channel or a topic (outlets are served through `news`). */
export function hasPoolFollows(req: FeedV2Request): boolean {
  return req.follows.channels.length > 0 || req.follows.topics.length > 0;
}

/**
 * Splits the request's `limit` between sources (build plan §2.2):
 * - `starter: true` (the first sessions) splits by the first-open mix (`firstOpenShares`, wave 5): the
 *   curated starter set, discover pieces, easy news and broad sources, widening by `starterStage`;
 * - `follows` holds `followShare` when the learner follows a channel or topic;
 * - `news` holds up to `newsShareMax` when news is asked for (all slots when only news is);
 * - the pool sources share the rest pro rata; `search` is 0 without `searchTopics`, `vocab` without
 *   learning lemmas. Unfilled slots later flow to `interest` (`assemble`).
 */
export function allocateQuotas(req: FeedV2Request, cfg: FeedV2Config = CONFIG.feedV2): Quotas {
  const limit = req.limit;
  if (req.starter) return apportion(firstOpenShares(req, hasPoolFollows(req)), limit) as Quotas;   // wave 5: first open
  const wantsNews = req.kinds.includes("news");
  const wantsVideo = req.kinds.some((k) => k !== "news");
  if (!wantsVideo) return wantsNews ? { news: limit } : {};
  const news = wantsNews ? Math.floor(limit * cfg.newsShareMax) : 0;
  const follows = hasPoolFollows(req) ? Math.round(limit * cfg.followShare) : 0;
  const rest = Math.max(0, limit - news - follows);
  const shares: Record<string, number> = { ...cfg.sources };
  if (req.searchTopics.length === 0) shares.search = 0;
  if (req.learningLemmaIds.length === 0) shares.vocab = 0;
  if (wantsNews && FIRST_OPEN_CONFIG.discoverShare > 0) shares.discover = FIRST_OPEN_CONFIG.discoverShare;   // wave 5: discover pieces
  const pool = apportion(shares, rest) as Quotas;
  const out: Quotas = { ...pool };
  if (follows > 0) out.follows = follows;
  if (news > 0) out.news = news;
  return out;
}

/** The news slots split by the learner's mix; with no country the `country` share goes to `intl`. */
export function newsSplit(slots: number, news: FeedV2Request["news"]): Record<NewsBucket, number> {
  const mix = { intl: news.intl + (news.countryCode === null ? news.country : 0), country: news.countryCode === null ? 0 : news.country, interests: news.interests };
  const out = apportion(mix, slots);
  return { intl: out.intl ?? 0, country: out.country ?? 0, interests: out.interests ?? 0 };
}

// ---------------------------------------------------------------------------
// Node sets

/** The nodes and every node below them, known nodes only. */
export function expandNodes(tree: TopicTree, ids: readonly number[]): number[] {
  const out = new Set<number>();
  for (const id of ids) {
    if (!tree.nodes.has(id)) continue;
    out.add(id);
    for (const d of descendantsOf(tree, id)) out.add(d);
  }
  return [...out];
}

/**
 * D6 (engine audit): whether the request dislikes `id`. The nearest node at or above `id` that carries a
 * session affinity decides: a negative one dislikes the node and its whole subtree, unless a node
 * nearer to `id` is liked explicitly (a liked niche under a disliked topic stays liked).
 */
export function isDisliked(tree: TopicTree, id: number, affinity: ReadonlyMap<number, number>): boolean {
  for (const n of [id, ...ancestorsOf(tree, id)]) {
    const a = affinity.get(n);
    if (a !== undefined && a !== 0) return a < 0;
  }
  return false;
}

/** The request's session affinities by node, for `isDisliked`. */
export function affinityMap(req: Pick<FeedV2Request, "topics">): Map<number, number> {
  return new Map(req.topics.map((t) => [t.id, t.a]));
}

/** Whether `id` sits at or below any of `blocked`. */
function isBlocked(tree: TopicTree, id: number, blocked: ReadonlySet<number>): boolean {
  return blocked.has(id) || ancestorsOf(tree, id).some((a) => blocked.has(a));
}

/**
 * Up to `n` interest nodes, sampled without replacement in proportion to affinity (seeded:
 * Efraimidis–Spirakis keys u^(1/a)). Followed topics count at full affinity. Only taste nodes
 * with affinity ≥ `minAffinity`, never a blocked node, take part.
 */
export function sampleTopics(tree: TopicTree, req: FeedV2Request, seed: number, cfg: FeedV2Config = CONFIG.feedV2): TopicAffinity[] {
  const blocked = new Set(req.blocked.topics);
  // D6 (engine audit): a session dislike (negative affinity) on a node or above it vetoes the profile weight.
  const affinity = affinityMap(req);
  const pool = new Map<number, number>();
  for (const t of req.topics) if (t.a >= cfg.interestMinAffinity) pool.set(t.id, t.a);
  for (const p of req.profileTopics) {
    if (p.w >= cfg.interestMinAffinity && !pool.has(p.id) && !isDisliked(tree, p.id, affinity)) pool.set(p.id, p.w);
  }
  for (const id of req.follows.topics) pool.set(id, 1);
  const random = seededRandom(seed);
  const keyed = [...pool.entries()]
    .filter(([id]) => isTasteNode(tree, id) && !isBlocked(tree, id, blocked))
    .sort((a, b) => a[0] - b[0]) // a stable order before the seeded draw
    .map(([id, a]) => ({ id, a, key: Math.pow(Math.max(random(), 1e-12), 1 / a) }));
  keyed.sort((x, y) => y.key - x.key || x.id - y.id);
  return keyed.slice(0, cfg.interestSampleTopics).map(({ id, a }) => ({ id, a }));
}

/**
 * Nodes next to the learner's top level-2 interests that the request shows no engagement with:
 * siblings and children of the top `adjacentFromTopNodes` level-2 nodes (a niche counts as its parent).
 */
export function adjacentNodes(tree: TopicTree, req: FeedV2Request, cfg: FeedV2Config = CONFIG.feedV2): number[] {
  const engaged = new Set(req.topics.map((t) => t.id));
  const blocked = new Set(req.blocked.topics);
  const level2 = new Map<number, number>();
  for (const t of req.topics) {
    if (t.a <= 0 || !tree.nodes.has(t.id)) continue;
    const d = depthOf(tree, t.id);
    const node = d === 2 ? t.id : d === 3 ? ancestorsOf(tree, t.id)[0] : null;
    if (node !== null) level2.set(node, Math.max(level2.get(node) ?? 0, t.a));
  }
  const top = [...level2.entries()].sort((a, b) => b[1] - a[1] || a[0] - b[0]).slice(0, cfg.adjacentFromTopNodes).map(([id]) => id);
  const out: number[] = [];
  for (const id of top) {
    for (const n of [...siblingsOf(tree, id), ...childrenOf(tree, id)]) {
      if (!engaged.has(n) && !out.includes(n) && isTasteNode(tree, n) && !isBlocked(tree, n, blocked)) out.push(n);
    }
  }
  return out;
}

/**
 * The domains `explore` opens: level-1 taste domains the device's bandit sampled high whose
 * evidence is low. The request carries samples, not α+β, so a domain counts as known when the
 * request holds an affinity of magnitude ≥ `exploreKnownAffinity` on it or below it.
 */
export function banditExploreDomains(tree: TopicTree, req: FeedV2Request, cfg: FeedV2Config = CONFIG.feedV2): number[] {
  const blocked = new Set(req.blocked.topics);
  const known = new Set<number>();
  for (const t of req.topics) {
    if (Math.abs(t.a) < cfg.exploreKnownAffinity) continue;
    const root = level1Of(tree, t.id);
    if (root !== null) known.add(root);
  }
  return Object.entries(req.domainSamples)
    .map(([slug, sample]) => ({ id: tree.bySlug.get(slug), sample }))
    .filter((d): d is { id: number; sample: number } =>
      d.id !== undefined && depthOf(tree, d.id) === 1 && isTasteNode(tree, d.id) && !known.has(d.id) && !blocked.has(d.id)
    )
    .sort((a, b) => b.sample - a.sample || a.id - b.id)
    .slice(0, cfg.exploreMaxDomains)
    .map((d) => d.id);
}

// ---------------------------------------------------------------------------
// The SQL call

/** The single jsonb argument of `feed_candidates_v2` (migration 0014). */
export interface CandidateParams {
  language: string;
  kinds: ContentKind[];
  band: CefrBand;
  bandLo: number;
  bandHi: number;
  userId: string | null;
  exclude: string[];
  blockedTopics: number[];
  blockedCreators: string[];
  followChannels: string[];
  followTopics: number[];
  /** Interest nodes (sampled, expanded) with the affinity their sampled ancestor carries. */
  interest: TopicAffinity[];
  adjacent: number[];
  /** Explore domains' nodes (expanded). */
  explore: number[];
  search: number[];
  learningLemmaIds: number[];
  starter: boolean;
  allowedVarieties: string[];
  /** Rows to fetch per source (quota × over-fetch). */
  limits: Partial<Record<PoolSource, number>>;
  seenDays: number;
  metadataDays: number;
  freshHours: number;
  trendingHours: number;
  trialImpressions: number;
  halfLifeHours: number;
  undatedFreshness: number;
  k: number;
  priorComplete: Record<string, number>;
  /**
   * Engine v3 item 2 (0072): pseudo-impressions an item's content-derived prior counts for in the
   * server's orders; 0 (or absent) leaves every order as it was before the prior existed.
   */
  contentPriorN: number;
  seed: number;
}

/** The news half's arguments (`news_candidates_v2`). */
export interface NewsParams {
  language: string;
  level: CefrBand;
  userId: string | null;
  exclude: string[];
  countryCode: string | null;
  outlets: string[];
  interestTopics: number[];
  blockedTopics: number[];
  blockedOutlets: string[];
  limits: Record<NewsBucket, number>;
  seenDays: number;
}

export interface PlannedRequest {
  quotas: Quotas;
  newsSlots: Record<NewsBucket, number>;
  params: CandidateParams;
  news: NewsParams | null;
}

/** FE-15: the pool sources a starter request falls back to (`FIRST_SESSION_CONFIG`). */
const starterFallback: PoolSource[] = FIRST_SESSION_CONFIG.starterFallbackSources
  .filter((s): s is PoolSource => (POOL_SOURCES as readonly string[]).includes(s) && s !== "starter");

/** Everything the server sends to the database for one request. */
export function planRequest(
  tree: TopicTree,
  req: FeedV2Request,
  lang: LanguageConfig,
  userId: string | null,
  cfg: FeedV2Config = CONFIG.feedV2,
  feed: { bandsBelow: number; bandsAbove: number; stretchOffset: number } = CONFIG.feed,
  stats: { smoothingK: number; trendingWindowHours: number; kindPriors: Record<string, { complete: number }> } = CONFIG.stats,
  prior: { pseudoImpressions: number } = ENGINE_V3_CONFIG.itemPrior,
): PlannedRequest {
  const quotas = allocateQuotas(req, cfg);
  // The v1 band window (CONFIG.feed: two bands below, one above, one more with stretch).
  const rank = CEFR_BANDS.indexOf(req.level) + 1;
  const target = Math.min(CEFR_BANDS.length, rank + (req.stretch ? feed.stretchOffset : 0));
  const window = { lo: Math.max(1, rank - feed.bandsBelow), hi: Math.min(CEFR_BANDS.length, target + feed.bandsAbove) };
  const blockedTopics = expandNodes(tree, req.blocked.topics);
  const blocked = new Set(blockedTopics);
  const keep = (ids: number[]) => ids.filter((id) => !blocked.has(id) && isTasteNode(tree, id));
  // D6 (engine audit): a node the request dislikes (and everything below it) is never nominated by
  // expanding a liked ancestor (interest) or a neighbour (adjacent, explore). Follows and searches are explicit.
  const affinity = affinityMap(req);
  const keepLiked = (ids: number[]) => keep(ids).filter((id) => !isDisliked(tree, id, affinity));

  const sampled = sampleTopics(tree, req, req.seed, cfg);
  const interest = new Map<number, number>();
  for (const t of sampled) for (const id of keepLiked(expandNodes(tree, [t.id]))) interest.set(id, Math.max(interest.get(id) ?? 0, t.a));
  const followTopics = keep(expandNodes(tree, req.follows.topics));
  const limits: Partial<Record<PoolSource, number>> = {};
  for (const s of POOL_SOURCES) {
    const q = quotas[s] ?? 0;
    // `interest` also absorbs every unfilled slot, so it over-fetches for the whole page.
    const slots = s === "interest" ? Math.max(q, req.limit - (quotas.news ?? 0)) : q;
    if (slots > 0) limits[s] = slots * cfg.overFetchFactor;
  }
  // FE-15: a starter set not curated yet (or short) fills from these sources, never an empty first page.
  if (req.starter) {
    for (const s of starterFallback) limits[s] = Math.max(limits[s] ?? 0, req.limit * cfg.overFetchFactor);
  }
  const newsSlots = newsSplit(quotas.news ?? 0, req.news);
  const outlets = uniq([...req.follows.outlets, ...req.news.outlets]);
  return {
    quotas,
    newsSlots,
    params: {
      language: req.language,
      kinds: req.kinds.filter((k) => k !== "news"),
      band: req.level,
      bandLo: window.lo,
      bandHi: window.hi,
      userId,
      exclude: req.exclude.filter((id) => id.startsWith("yt:")).map((id) => id.slice(3)),
      blockedTopics,
      blockedCreators: req.blocked.creators,
      followChannels: req.follows.channels,
      followTopics,
      interest: [...interest.entries()].map(([id, a]) => ({ id, a })),
      adjacent: keepLiked(expandNodes(tree, adjacentNodes(tree, req, cfg))),
      explore: keepLiked(expandNodes(tree, banditExploreDomains(tree, req, cfg))),
      search: keep(expandNodes(tree, req.searchTopics)),
      learningLemmaIds: req.learningLemmaIds,
      starter: req.starter,
      allowedVarieties: [...lang.allowedVarieties],
      limits,
      seenDays: cfg.seenWindowDays,
      metadataDays: cfg.metadataMaxAgeDays,
      freshHours: cfg.freshHours,
      trendingHours: stats.trendingWindowHours,
      trialImpressions: cfg.trialImpressions,
      halfLifeHours: cfg.freshnessHalfLifeHours,
      undatedFreshness: cfg.undatedFreshness,
      k: stats.smoothingK,
      priorComplete: Object.fromEntries(Object.entries(stats.kindPriors).map(([k, p]) => [k, p.complete])),
      contentPriorN: Math.max(0, prior.pseudoImpressions),
      seed: req.seed,
    },
    news: (quotas.news ?? 0) > 0
      ? {
        language: req.language,
        level: req.level,
        userId,
        exclude: req.exclude.filter((id) => id.startsWith("news:")).map((id) => id.split(":")[1]).filter(Boolean),
        countryCode: req.news.countryCode,
        outlets,
        interestTopics: uniq([...interest.keys(), ...followTopics]),
        blockedTopics,
        blockedOutlets: req.blocked.creators.filter((c) => OUTLET_ID.test(c)),
        limits: Object.fromEntries(Object.entries(newsSlots).map(([k, v]) => [k, v * cfg.overFetchFactor])) as Record<NewsBucket, number>,
        seenDays: cfg.seenWindowDays,
      }
      : null,
  };
}

// ---------------------------------------------------------------------------
// Rows and assembly

/** One row of `feed_candidates_v2`: a pool video nominated by one source. */
export interface PoolCandidateRow extends LexColumnsRow {
  source: PoolSource;
  source_score: number;
  id: string;
  kind: "short" | "clip";
  topic: string;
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
  estimated_band: CefrBand | null;
  difficulty_score: number | null;
  starter_band: CefrBand | null;
  learner_friendly: boolean | null;
  /** [{id, w}] from item_topics. */
  topics: TopicWeight[] | null;
  /** The item's and its channel's counts in the learner's band (item_stats / channel_stats); null when none. */
  item_counts: EngagementCounts | null;
  channel_counts: EngagementCounts | null;
  /** Engine v3 item 2 (0072): the item's content-derived completion prior; null or absent when it has none. */
  content_prior?: number | null;
}

/** One row of `news_candidates_v2`: a story (shared original) and, when it exists, its level version. */
export interface NewsCandidateRow {
  bucket: NewsBucket;
  source_score: number;
  original_id: string;
  source_language: string;
  source_headline: string;
  published_at: string | null;
  countries: string[];
  topic_ids: number[];
  outlet_id: string | null;
  outlet_name: string | null;
  url: string | null;
  images: unknown[];
  /** The level version (null when it has not been written yet: the request queues it). */
  version_headline: string | null;
  version_paragraphs: string[] | null;
  version_lex: unknown | null;
}

/** A row chosen into the response, with the source that won its slot. */
export interface Chosen<R> {
  row: R;
  source: CandidateSource;
}

export interface Assembly<R> {
  chosen: Chosen<R>[];
  /** Items per source. */
  counts: Partial<Record<CandidateSource, number>>;
  /** Share of the response's slots each source held (sums to 1 over the sources present). */
  propensity: Partial<Record<CandidateSource, number>>;
}

/**
 * Fills each source's quota from its own rows (already ranked within the source), in source
 * order: an id already taken and a channel at its cap are skipped. Slots a source could not fill
 * then flow along `fillOrder` (interest first). No score is compared across sources (D2).
 */
export function assemble<R extends { id: string; source_score: number }>(
  rowsBySource: ReadonlyMap<CandidateSource, readonly R[]>,
  quotas: Quotas,
  channelOf: (row: R) => string | null,
  cfg: Pick<FeedV2Config, "fillOrder" | "maxPerChannelInResponse"> = CONFIG.feedV2,
  order: readonly CandidateSource[] = [...POOL_SOURCES, "news"],
): Assembly<R> {
  const taken = new Set<string>();
  const perChannel = new Map<string, number>();
  const chosen: Chosen<R>[] = [];
  const cursor = new Map<CandidateSource, number>();
  const take = (source: CandidateSource, want: number): number => {
    const rows = rowsBySource.get(source) ?? [];
    let i = cursor.get(source) ?? 0;
    let got = 0;
    for (; i < rows.length && got < want; i++) {
      const row = rows[i];
      if (taken.has(row.id)) continue;
      const ch = channelOf(row);
      if (ch !== null && (perChannel.get(ch) ?? 0) >= cfg.maxPerChannelInResponse) continue;
      taken.add(row.id);
      if (ch !== null) perChannel.set(ch, (perChannel.get(ch) ?? 0) + 1);
      chosen.push({ row, source });
      got++;
    }
    cursor.set(source, i);
    return got;
  };
  let unfilled = 0;
  for (const s of order) {
    const q = quotas[s] ?? 0;
    if (q > 0) unfilled += q - take(s, q);
  }
  for (const s of cfg.fillOrder as readonly string[]) {
    if (unfilled <= 0) break;
    unfilled -= take(s as CandidateSource, unfilled);
  }
  const counts: Partial<Record<CandidateSource, number>> = {};
  for (const c of chosen) counts[c.source] = (counts[c.source] ?? 0) + 1;
  const propensity: Partial<Record<CandidateSource, number>> = {};
  for (const [s, n] of Object.entries(counts) as [CandidateSource, number][]) propensity[s] = chosen.length > 0 ? n / chosen.length : 0;
  return { chosen, counts, propensity };
}

// ---------------------------------------------------------------------------
// Wire items

/** Item topics: known taste nodes only, the 3 heaviest, weights summing to 1. */
export function wireTopics(tree: TopicTree, raw: readonly TopicWeight[] | null | undefined): TopicWeight[] {
  const kept = (raw ?? []).filter((t) => Number.isInteger(t.id) && finite(t.w) && t.w > 0 && isTasteNode(tree, t.id));
  kept.sort((a, b) => b.w - a.w || a.id - b.id);
  return normaliseTags(kept.slice(0, MAX_TOPICS_PER_ITEM));
}

const round = (x: number, places = 4) => Math.round(x * 10 ** places) / 10 ** places;

function origin(source: CandidateSource, score: number, propensity: number) {
  return { source, score: finite(score) ? round(score) : 0, propensity: round(clamp(propensity, 0, 1)) };
}

/** A pool video as a v2 wire item (FE-0 shape, decoded by FE-8). */
export function toFeedItemV2(
  tree: TopicTree,
  row: PoolCandidateRow,
  source: CandidateSource,
  propensity: number,
  language: string,
  smoothing: SmoothingConfig = CONFIG.stats,
  priorN: number = ENGINE_V3_CONFIG.itemPrior.pseudoImpressions,
): FeedV2Item {
  const isShort = row.kind === "short";
  const topics = wireTopics(tree, row.topics);
  const clipStart = isShort ? null : row.clip_start;
  const clipEnd = isShort || clipStart === null ? null : row.clip_end;
  return {
    v: FEED_CONTRACT_VERSION,
    id: `yt:${row.id}`,
    kind: row.kind,
    language,
    topic: (topics.length > 0 ? feedTopicOf(tree, topics[0].id) : null) ?? row.topic,
    topics,
    // The band is an ESTIMATE (FE-5's calibration is pending); the app labels it "≈".
    level: row.estimated_band,
    levelIsEstimate: row.estimated_band !== null,
    title: row.title,
    source: { creator: row.channel_title ?? "Unknown channel", platform: "youtube", url: `https://www.youtube.com/watch?v=${row.id}` },
    publishedAt: row.published_at,
    video: {
      videoId: row.id,
      durationSeconds: row.duration_seconds,
      clipStart: clipEnd === null ? null : clipStart,
      clipEnd,
      isShort,
      thumbnailUrl: row.thumbnail_url ?? `https://img.youtube.com/vi/${row.id}/mqdefault.jpg`,
      isTargetLanguageAudio: row.audio_match === "target",
      requiresTargetTranscript: row.requires_target_transcript,
    },
    difficulty: row.difficulty_score === null ? null : { score: row.difficulty_score, wordsPerSecond: row.words_per_second ?? null },
    lex: wireLexFromRow(row),
    // Engine v3 item 2: a content-derived prior travels as `priorN` pseudo-impressions; without one, the rule is unchanged.
    priors: withContentPrior(row.item_counts, row.channel_counts, row.kind, smoothing, row.content_prior ?? null, priorN) ??
      itemPriors(row.item_counts, row.channel_counts, row.kind, smoothing),
    origin: origin(source, row.source_score, propensity),
    starterBand: row.starter_band,
    sensitive: topics.some((t) => isSensitive(tree, t.id)),
    channelId: row.channel_id,
    learnerFriendly: row.learner_friendly === true,
  };
}

/** The lead image of a story as the card's image, when it is credited and https. */
export function newsImage(images: readonly unknown[]): FeedNewsImage | null {
  for (const raw of images) {
    if (!isObj(raw) || raw.lead !== true) continue;
    const url = raw.url, credit = raw.credit;
    if (typeof url !== "string" || !url.startsWith("https://") || typeof credit !== "string" || credit === "") return null;
    const o = raw.origin === "stock" ? "stock" : raw.origin === "wikimedia" ? "wikimedia" : "search_result";
    return {
      url,
      credit,
      creditUrl: typeof raw.creditUrl === "string" ? raw.creditUrl : null,
      origin: o,
      license: typeof raw.license === "string" ? raw.license : "source",
    };
  }
  return null;
}

/**
 * A story's shared level version as a v2 news item, or null when it cannot be served honestly:
 * no version yet, no link to the original, or generated text that names the outlet (the app
 * builds "Okiri summary · source: X" from the structured field; the text never carries it).
 */
export function newsItemV2(
  tree: TopicTree,
  row: NewsCandidateRow,
  propensity: number,
  language: string,
  level: CefrBand,
  smoothing: SmoothingConfig = CONFIG.stats,
  cfg: Pick<FeedV2Config, "newsFallbackTopic"> = CONFIG.feedV2,
): FeedV2Item | null {
  if (!row.version_headline || !row.version_paragraphs?.length || !row.url || !row.url.startsWith("https://")) return null;
  const summary = row.version_paragraphs.join("\n\n");
  const outletName = (row.outlet_name ?? row.outlet_id ?? "").trim();
  if (outletName === "") return null;
  // Never the outlet's name in generated text (whole words, any case), nor the contract's literal check.
  if (namesOutlet(`${row.version_headline}\n${summary}`, outletName) || summary.includes(outletName)) return null;
  const topics = wireTopics(tree, row.topic_ids.map((id) => ({ id, w: 1 })));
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
    topic: (topics.length > 0 ? feedTopicOf(tree, topics[0].id) : null) ?? cfg.newsFallbackTopic,
    topics,
    level,
    levelIsEstimate: false,
    title: row.version_headline,
    source: { creator: "Okiri", platform: "okiri", url: row.url },
    publishedAt: row.published_at,
    news: {
      storyId: row.original_id,
      summary,
      summaryLevel: level,
      sourceOutlet: { id: row.outlet_id ?? outletName.toLowerCase(), name: outletName },
      originalUrl: row.url,
      sourceLanguage: row.source_language,
      sourceHeadline: row.source_headline,
      bucket: row.bucket,
      countryCodes: row.countries.filter((c) => COUNTRY.test(c)),
      image: newsImage(row.images),
    },
    lex,
    priors: itemPriors(null, null, "news", smoothing),
    origin: origin("news", row.source_score, propensity),
    starterBand: null,
    sensitive: topics.some((t) => isSensitive(tree, t.id)),
    channelId: null,
    learnerFriendly: true,
  };
}

/** Rows grouped by source, each group in the order the database ranked it. */
export function groupBySource<R extends { source: string }>(rows: readonly R[]): Map<CandidateSource, R[]> {
  const out = new Map<CandidateSource, R[]>();
  for (const r of rows) {
    const list = out.get(r.source as CandidateSource) ?? [];
    list.push(r);
    out.set(r.source as CandidateSource, list);
  }
  return out;
}

/**
 * The news rows that fill the news slots, bucket by bucket (country, interests, intl), each in the
 * database's order, and the stories met on the way that have no level version yet (to queue).
 * - D4 (engine audit): a story the buckets share (a country story is also in `intl` or `interests`)
 *   takes one slot only; the bucket goes on to its next row instead of losing the slot.
 * - D5: a row is counted only when it builds into a servable item (`newsItemV2`: a link, an outlet,
 *   text that never names the outlet), so a refused row is replaced by the next over-fetched one.
 * - Slots a bucket still cannot fill are then offered to the other buckets' remaining rows, in the
 *   same bucket order, so the news quota is met whenever enough stories are servable.
 */
export function servableNews(
  tree: TopicTree,
  req: FeedV2Request,
  plan: Pick<PlannedRequest, "newsSlots">,
  newsRows: readonly NewsCandidateRow[],
  smoothing: SmoothingConfig = CONFIG.stats,
  cfg: Pick<FeedV2Config, "newsFallbackTopic"> = CONFIG.feedV2,
): { servable: NewsCandidateRow[]; missing: string[] } {
  const servable: NewsCandidateRow[] = [];
  const missing: string[] = [];
  const seen = new Set<string>();
  const buckets: NewsBucket[] = ["country", "interests", "intl"];
  const byBucket = new Map<NewsBucket, NewsCandidateRow[]>(buckets.map((b) => [b, newsRows.filter((r) => r.bucket === b)]));
  const cursor = new Map<NewsBucket, number>();
  const take = (b: NewsBucket, want: number): number => {
    const rows = byBucket.get(b) ?? [];
    let i = cursor.get(b) ?? 0, got = 0;
    for (; i < rows.length && got < want; i++) {
      const row = rows[i];
      const id = row.original_id.toLowerCase();
      if (seen.has(id)) continue;
      if (!row.version_headline || !row.version_paragraphs?.length) {
        if (!missing.includes(row.original_id)) missing.push(row.original_id);
        continue;
      }
      seen.add(id);
      if (newsItemV2(tree, row, 0, req.language, req.level, smoothing, cfg) === null) continue;
      servable.push(row);
      got++;
    }
    cursor.set(b, i);
    return got;
  };
  let unfilled = 0;
  for (const b of buckets) unfilled += plan.newsSlots[b] - take(b, plan.newsSlots[b]);
  for (const b of buckets) {
    if (unfilled <= 0) break;
    unfilled -= take(b, unfilled);
  }
  return { servable, missing };
}

/**
 * The whole response from the database rows: pool rows and news rows (tagged `source: "news"`
 * by the caller) assembled under one set of quotas, then built into wire items. Also returns the
 * stories in the news quota that have no level version yet, for the request to queue.
 */
export function buildResponse(
  tree: TopicTree,
  req: FeedV2Request,
  plan: PlannedRequest,
  poolRows: readonly PoolCandidateRow[],
  newsRows: readonly NewsCandidateRow[],
  lexiconVersion: number | null,
  cfg: FeedV2Config = CONFIG.feedV2,
  smoothing: SmoothingConfig = CONFIG.stats,
): { response: FeedV2Response; missingVersions: string[] } {
  type AnyRow = { id: string; source_score: number; kind: "pool"; row: PoolCandidateRow } | { id: string; source_score: number; kind: "news"; row: NewsCandidateRow };
  const bySource = new Map<CandidateSource, AnyRow[]>();
  for (const [s, rows] of groupBySource(poolRows)) bySource.set(s, rows.map((row) => ({ id: `yt:${row.id}`, source_score: row.source_score, kind: "pool", row })));
  // News: learner outlets first inside each bucket is the database's order; buckets interleave by their slots.
  const { servable: newsServable, missing } = servableNews(tree, req, plan, newsRows, smoothing, cfg);
  bySource.set("news", newsServable.map((row) => ({ id: `news:${row.original_id}`, source_score: row.source_score, kind: "news", row })));
  const channelOf = (r: AnyRow) => (r.kind === "pool" ? r.row.channel_id ?? r.row.channel_title : `outlet:${r.row.outlet_id ?? ""}`);
  // Wave 5: discover pieces join after assembly (`first_open.withDiscoverItems`, which makes room);
  // their slots fill here first (as `interest`), so a short discover shelf never shortens the page.
  // The merges after assembly (official, discover, reverse) take their room with `makeRoom`, from
  // `interest` first: never from the page's tail, where news, search and vocab sit (D1).
  const quotas: Quotas = { ...plan.quotas, interest: (plan.quotas.interest ?? 0) + (plan.quotas.discover ?? 0) };
  delete quotas.discover;
  const asm = assemble(bySource, quotas, channelOf, cfg);
  const items: FeedV2Item[] = [];
  for (const c of asm.chosen) {
    const p = asm.propensity[c.source] ?? 0;
    if (c.row.kind === "pool") items.push(toFeedItemV2(tree, c.row.row, c.source, p, req.language, smoothing));
    else {
      const item = newsItemV2(tree, c.row.row, p, req.language, req.level, smoothing, cfg);
      if (item) items.push(item);
    }
  }
  const countsBySource: Partial<Record<CandidateSource, number>> = {};
  for (const it of items) countsBySource[it.origin.source] = (countsBySource[it.origin.source] ?? 0) + 1;
  return {
    response: {
      v: FEED_CONTRACT_VERSION,
      requestId: req.requestId,
      language: req.language,
      level: req.level,
      seed: req.seed,
      rankerConfigVersion: cfg.rankerConfigVersion,
      lexiconVersion,
      countsBySource,
      items,
      // Packs are FE-13's (the core-track order); none are nominated until it lands.
      packs: [],
    },
    missingVersions: missing,
  };
}

/** Validate the candidate before it takes a slot and again at the response boundary. */
export function candidateRejection(req: FeedV2Request, plan: PlannedRequest): (item: FeedV2Item) => string | null {
  const excluded = new Set(req.exclude);
  const creators = new Set(req.blocked.creators);
  const topics = new Set(plan.params.blockedTopics);
  const allowedOrigins = new Set<string>([...POOL_SOURCES, "news", "official", "discover", "reverse"]);
  return (item) => item.language !== req.language ? "wrong-language"
    : !allowedOrigins.has(item.origin.source) ? "invalid-origin"
    : !req.kinds.includes(item.kind as ContentKind) ? "wrong-kind"
    : excluded.has(item.id) ? "excluded-item"
    : [item.channelId, item.news?.sourceOutlet.id, item.official?.followRef].some((id) => id && creators.has(id)) ? "blocked-creator"
    : item.topics.some(({ id }) => topics.has(id)) ? "blocked-topic"
    : null;
}

/** Apply request exclusions again after the extra sources have been merged. */
export function finalizeFeedPage(
  req: FeedV2Request,
  plan: PlannedRequest,
  response: FeedV2Response,
): { response: FeedV2Response; rejected: Record<string, number> } {
  const rejection = candidateRejection(req, plan);
  const rejected: Record<string, number> = {};
  const items = response.items.filter((item) => {
    const reason = rejection(item);
    if (reason) rejected[reason] = (rejected[reason] ?? 0) + 1;
    return reason === null;
  });
  if (items.length === response.items.length) return { response, rejected };
  const countsBySource: FeedV2Response["countsBySource"] = {};
  for (const { origin } of items) countsBySource[origin.source] = (countsBySource[origin.source] ?? 0) + 1;
  return {
    response: {
      ...response,
      countsBySource,
      items: items.map((item) => ({ ...item, origin: { ...item.origin, propensity: round(countsBySource[item.origin.source]! / items.length) } })),
    },
    rejected,
  };
}

// ---------------------------------------------------------------------------
// Merges after assembly (official, discover, reverse)

/**
 * D1 (engine audit): which items a full page gives up to the sources merged after assembly.
 * The broad pool sources (`ROOM_BROAD`) give first, the one holding the most items each time
 * (ties in `ROOM_BROAD` order): `interest` absorbs the discover quota and every unfilled slot
 * (`assemble`'s fill), so its slack goes first, then the broad sources give evenly. Only when they
 * are empty do the others give, in `ROOM_LAST` order: the curated starter set, the learner's own
 * sources (follows, search, vocab), news, then the merged sources. Within a source its last
 * (lowest-ranked) item goes first. Never simply the page's tail, where news, search and vocab sit.
 */
export const ROOM_BROAD: readonly CandidateSource[] = ["interest", "explore", "fresh", "trending", "adjacent"];
export const ROOM_LAST: readonly CandidateSource[] = ["starter", "follows", "search", "vocab", "packs", "news", "discover", "official", "reverse"];

/** The page without `n` items, chosen as `ROOM_BROAD` / `ROOM_LAST` describe (unknown sources last); order is kept. */
export function makeRoom<T extends { origin: { source: string } }>(items: readonly T[], n: number): T[] {
  if (n <= 0) return [...items];
  if (n >= items.length) return [];
  const left = items.map((it, index) => ({ index, source: it.origin.source }));
  const drop = new Set<number>();
  const count = (s: string) => left.filter((x) => x.source === s).length;
  for (let k = 0; k < n; k++) {
    let source: string | null = null, most = 0;
    for (const s of ROOM_BROAD) {
      const c = count(s);
      if (c > most) [source, most] = [s, c];
    }
    if (source === null) source = ROOM_LAST.find((s) => count(s) > 0) ?? left[left.length - 1].source;
    let at = -1;
    for (let i = left.length - 1; i >= 0; i--) if (left[i].source === source) { at = i; break; }
    drop.add(left[at].index);
    left.splice(at, 1);
  }
  return items.filter((_, i) => !drop.has(i));
}

/** Every item's propensity (its source's share of the page) and the page's `countsBySource`, recomputed. */
export function withPagePropensities(response: FeedV2Response, items: readonly FeedV2Item[]): FeedV2Response {
  const counts: Partial<Record<CandidateSource, number>> = {};
  for (const it of items) counts[it.origin.source] = (counts[it.origin.source] ?? 0) + 1;
  return {
    ...response,
    countsBySource: counts,
    items: items.map((it) => ({ ...it, origin: { ...it.origin, propensity: round((counts[it.origin.source] ?? 0) / items.length) } })),
  };
}

/** The level-1 domains of the request's interests, for the anonymous news demand counters. */
export function demandTopics(tree: TopicTree, req: FeedV2Request, max = 5): number[] {
  const out: number[] = [];
  for (const t of [...req.topics].sort((a, b) => b.a - a.a)) {
    if (t.a <= 0) continue;
    const root = level1Of(tree, t.id);
    if (root !== null && isTasteNode(tree, root) && !out.includes(root)) out.push(root);
    if (out.length >= max) break;
  }
  return out;
}
