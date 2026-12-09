// feed_v2_contract.ts — the FROZEN wire format of the For you engine, v2 (FE-0).
//
// One source of truth for three lanes (backend, device, evaluation). The bytes
// both sides test against live in tests/fixtures/ (feed_v2_request*.json,
// feed_v2_response*.json, events_v2.json) with byte-identical copies under
// ios/OkiriTests/Fixtures/ and a SHA-256 MANIFEST.json kept by
// ios/tools/sync_feed_fixtures.py. The Swift side of the same shapes is
// Models/FeedWireV2.swift. Reference: docs/feed-engine-build-plan.md §2.2–2.3
// and Appendix A.
//
// Rules of the contract:
//   • Any change to a shape bumps FEED_CONTRACT_VERSION and the "v" of every
//     fixture (FE-0 acceptance). Adding an OPTIONAL field is the only change that
//     does not need a bump, and a client must ignore fields it does not know.
//   • Every request, item and event names its target language. Nothing here
//     assumes French (FE-21); the fixtures include a synthetic "xx" language.
//   • Lexical data is opaque: lemma ids and frequency BANDS only, never ranks
//     (pass-3 evening decision: the word-rank list stays on the server).
//   • Fixtures carry no target-language prose (workplan: do not invent French);
//     titles, summaries and surface forms are placeholders.
//
// This module is pure: types plus structural checkers (`…Problems`) that
// return every violation as a short string. They define what is VALID on the
// wire; FE-7's request parser clamps and defaults on top of them, and FE-8's
// Swift decoder is tolerant where these are strict (unknown kinds, unknown
// topic ids and extra fields are skipped, not fatal).

import { CEFR_BANDS } from "./config.ts";
import type { CefrBand } from "./config.ts";

/** Version of every v2 fixture and payload ("v"). */
export const FEED_CONTRACT_VERSION = 2;

/** Candidate sources (build plan §2.2), in quota order; `origin.source` on every item. */
export const CANDIDATE_SOURCES = [
  "follows", "interest", "adjacent", "trending", "fresh", "explore",
  "search", "vocab", "starter", "news", "packs",
  // Task #35: the official Okiri accounts (`_shared/official_accounts.ts`), merged after assembly on their own cap.
  "official",
  // Wave 5 (first open): Okiri's researched discover pieces and stories at the learner's level (`_shared/first_open.ts`).
  "discover",
  // Wave 5 (reverse videos): native-audio videos with checked AI target subtitles (`_shared/reverse.ts`).
  "reverse",
  // Wave 5 (source pages): an item on a source's page (`source` function, `_shared/source_page.ts`); never in a feed page.
  "source_page",
] as const;
export type CandidateSource = typeof CANDIDATE_SOURCES[number];

/** Content kinds a v2 request may ask for and a v2 response may carry. Unknown kinds are skipped by clients. */
export const CONTENT_KINDS = ["short", "clip", "news"] as const;
export type ContentKind = typeof CONTENT_KINDS[number];

/** Frequency bands of a lexical profile: 1 = ranks 1–500 … 8 = 12k+ (§2.3). Ranks never leave the server. */
export const LEX_BAND_MIN = 1;
export const LEX_BAND_MAX = 8;

/** News buckets of the news mix (§2.9). */
export const NEWS_BUCKETS = ["intl", "country", "interests"] as const;
export type NewsBucket = typeof NEWS_BUCKETS[number];
/** Wave 5 (first open): the bucket of an Okiri piece served as a summary card (not a news story). */
export const ARTICLE_BUCKETS = ["discover", "story"] as const;
export type ArticleBucket = typeof ARTICLE_BUCKETS[number];

/**
 * Who is asking (FE-7, an optional request field added without a version bump): guests and free
 * learners get the shared level version of every story; only `paid` may get per-learner rewrites.
 * The server verifies the claim (a `paid` it cannot confirm reads as `free`); absent means `guest`.
 */
export const ENTITLEMENT_TIERS = ["guest", "free", "paid"] as const;
export type EntitlementTier = typeof ENTITLEMENT_TIERS[number];

/** Where a news card's image came from (FE-7): the search result's own image, a licensed stock photo, or Wikimedia Commons. */
export const NEWS_IMAGE_ORIGINS = ["search_result", "stock", "wikimedia"] as const;

/** Pack kinds (§2.7). */
export const PACK_KINDS = ["word", "phrase", "scenario"] as const;
export type PackKind = typeof PACK_KINDS[number];

/** Most topic nodes per item (§2.3; Tuning.feedTopicsMaxPerItem in FE-4). */
export const MAX_TOPICS_PER_ITEM = 3;
/** Wave 5 (the headline sandwich): longest `nativeHeadline` and `targetLine`, characters. */
export const MAX_NATIVE_HEADLINE_CHARS = 200;
export const MAX_TARGET_LINE_CHARS = 160;
/** Most topic affinities per request (§2.2). */
export const MAX_REQUEST_TOPICS = 20;
/** Most learning lemma ids per request: words being learned, never the known set (§2.2, design §11). */
export const MAX_LEARNING_LEMMAS = 20;

// ---------------------------------------------------------------------------
// Request (POST /functions/v1/feed with "v": 2)

/** A topic-tree node with the learner's merged affinity (−1…1). */
export interface TopicAffinity { id: number; a: number }
/** A topic-tree node with a weight (item tags: weights sum to 1; profile priors: 0…1). */
export interface TopicWeight { id: number; w: number }

export interface FeedV2Follows {
  /** YouTube channel ids. */
  channels: string[];
  /** Outlet catalogue ids. */
  outlets: string[];
  /** Topic-tree node ids. */
  topics: number[];
}

export interface FeedV2NewsPrefs {
  /** The news mix, each 0…1, summing to 1 (±0.01). */
  intl: number;
  country: number;
  interests: number;
  /** ISO 3166-1 alpha-2 country for the `country` bucket; null when unknown. */
  countryCode: string | null;
  /** The learner's chosen outlets (catalogue ids), any source language. */
  outlets: string[];
}

export interface FeedV2Request {
  v: 2;
  /** UUID; echoed in the response and in `feed_request` / `feed_card_view` events. */
  requestId: string;
  /** Target language code (ISO 639); selects every per-language table and config. */
  language: string;
  /** The learner's own language: glosses and UI only, never ranking. */
  nativeLanguage: string;
  level: CefrBand;
  stretch: boolean;
  kinds: ContentKind[];
  follows: FeedV2Follows;
  /** ≤ 20 nodes, long-term and session affinity merged. */
  topics: TopicAffinity[];
  /** Level-1 domain slug → the device's bandit sample 0…1. */
  domainSamples: Record<string, number>;
  blocked: { topics: number[]; creators: string[] };
  /** Nodes from the device's searches of the last 7 days. */
  searchTopics: number[];
  /** Declared interests, Kiri facts and news-preference interests, weighted. */
  profileTopics: TopicWeight[];
  /** ≤ 20 lemma ids currently being learned (never the known set). */
  learningLemmaIds: number[];
  news: FeedV2NewsPrefs;
  /** True for the designed first sessions (§2.8; wave 5): the first-open mix (`FIRST_OPEN_CONFIG.stageShares`). */
  starter: boolean;
  /** Recently seen item ids not yet synced to `user_seen`, most important first (held cards, then newest seen):
   *  the server keeps the first `maxExclude` (D18). */
  exclude: string[];
  limit: number;
  seed: number;
  /** Experiment arms (FE-19). */
  arms: Record<string, string | number | boolean>;
  /** Optional (FE-7): the learner's tier as the app knows it; absent = guest. Verified by the server. */
  entitlement?: EntitlementTier;
  /**
   * Optional (0026, no version bump): where the learner is (ISO 3166-1 alpha-2), for region
   * availability. Absent = the server uses `news.countryCode`, then a platform country header.
   */
  country?: string | null;
  /**
   * Optional (wave 5, first open; no version bump): which first session a `starter: true` request
   * is (0 = the very first, absent = 0). The mix widens with the stage (`FIRST_OPEN_CONFIG`).
   */
  starterStage?: number;
  /**
   * Optional (wave 5, reverse videos; no version bump): the learner's reverse share of the video slots
   * (0…1), adjusted on the device by their skips and likes. The server bounds it (`REVERSE_CONFIG.feed`);
   * absent = the level's default.
   */
  reverseShare?: number;
}

// ---------------------------------------------------------------------------
// Response

/** Opaque lexical profile of the played window (clip), whole Short, or summary. Parallel arrays. */
export interface FeedLexProfile {
  lemmaIds: number[];
  /** Token count per lemma, same order. */
  counts: number[];
  /** Frequency band 1…8 per lemma, same order. Never a rank. */
  bands: number[];
  /** Surface form (lower-cased) → lemma id, for this window's tokens: subtitle taps resolve on device. */
  forms: Record<string, number>;
  /** Words per second; null when unknown (news). */
  wps: number | null;
  /** Syllables per second; null until syllables exist (FE-5). */
  sps: number | null;
}

/** Smoothed engagement rates for the learner's band (aggregates across learners, never per user). */
export interface FeedItemPriors {
  complete: number;
  like: number;
  save: number;
  share: number;
  fastSkip: number;
  notInterested: number;
  /** Evidence count behind the rates. */
  n: number;
}

/** Which source nominated the item, its within-source score, and the source's share of the request's slots. */
export interface FeedOrigin {
  source: CandidateSource;
  score: number;
  /** 0…1: the share of the request's slots the source held (unbiased replay later, design §8). */
  propensity: number;
}

export interface FeedV2Video {
  videoId: string;
  durationSeconds: number;
  clipStart: number | null;
  clipEnd: number | null;
  isShort: boolean;
  thumbnailUrl: string;
  isTargetLanguageAudio: boolean;
  requiresTargetTranscript: boolean;
}

/**
 * An Okiri summary of a story from any outlet, written in the target language at
 * `summaryLevel` (§2.9). The app builds the label "Okiri summary · source: <name>"
 * from `sourceOutlet.name`; the generated text never names the outlet, and the
 * item's `source` is Okiri, never the outlet.
 */
export interface FeedNewsSummary {
  storyId: string;
  summary: string;
  summaryLevel: CefrBand;
  sourceOutlet: { id: string; name: string };
  originalUrl: string;
  /** The story's own language (any). */
  sourceLanguage: string;
  /** The outlet's headline in its own language, shown only if the owner wants it. */
  sourceHeadline: string | null;
  /** A news bucket, or (wave 5) `discover` / `story` for an Okiri piece served as a summary card. */
  bucket: NewsBucket | ArticleBucket;
  countryCodes: string[];
  /** Optional (FE-7): the card's lead image with its credit, which the app shows; null or absent when none. */
  image?: FeedNewsImage | null;
}

/** A news card's image: hotlinked, always credited (the app renders `credit`, linked to `creditUrl`). */
export interface FeedNewsImage {
  url: string;
  credit: string;
  creditUrl: string | null;
  origin: typeof NEWS_IMAGE_ORIGINS[number];
  /** Licence short name: "source" (the outlet's own image), "unsplash", "pexels", "cc-by-sa-4.0", … */
  license: string;
}

/** One candidate, FeedItem-shaped (FE-8 decodes it into FeedItem). */
export interface FeedV2Item {
  v: 2;
  /** "yt:<videoId>" for videos, "news:<storyId>:<language>:<level>" for summaries. */
  id: string;
  /** A ContentKind; any other string is a future kind clients skip. */
  kind: string;
  language: string;
  /** Level-1 node as the FeedTopic raw value (back-compatibility). */
  topic: string;
  /** ≤ 3 nodes, weights summing to 1 (empty when untagged). */
  topics: TopicWeight[];
  level: CefrBand | null;
  levelIsEstimate: boolean;
  title: string;
  source: { creator: string; platform: "youtube" | "news" | "okiri"; url: string | null };
  publishedAt: string | null;
  video?: FeedV2Video;
  news?: FeedNewsSummary;
  difficulty?: { score: number; wordsPerSecond: number | null } | null;
  lex: FeedLexProfile | null;
  priors: FeedItemPriors | null;
  origin: FeedOrigin;
  starterBand: CefrBand | null;
  sensitive: boolean;
  channelId: string | null;
  learnerFriendly: boolean;
  /** Task #35: set on an official Okiri account's item (its `source.creator` is the account's name); absent otherwise. */
  official?: FeedOfficialAccount;
  /**
   * Optional (wave 5, the headline sandwich; no version bump): the headline in the request's
   * `nativeLanguage`, written by the news pipeline. The app leads with it for beginners
   * (`HeadlineSandwich`); null or absent when there is none (never translated on the device).
   */
  nativeHeadline?: string | null;
  /** Optional (wave 5): one short A1 line in the target language under the native headline; null or absent when none. */
  targetLine?: string | null;
}

/** Task #35: which official Okiri account an item comes from, and the ref a learner follows it by (an `outlet` follow). */
export interface FeedOfficialAccount {
  account: string;
  name: string;
  followRef: string;
}

/** A learning pack the core track (or a scenario match) offers; not media, listed apart from items. */
export interface FeedV2Pack {
  packId: string;
  kind: PackKind;
  band: CefrBand;
  topics: TopicWeight[];
  origin: FeedOrigin;
}

export interface FeedV2Response {
  v: 2;
  requestId: string;
  language: string;
  level: CefrBand;
  seed: number;
  /** The `ranker_config` version the server's quotas came from (FE-19). */
  rankerConfigVersion: number;
  /** The lexicon version the lexical profiles were built with; null when the language has none yet. */
  lexiconVersion: number | null;
  /** Items per source in this response (unknown kinds included). */
  countsBySource: Partial<Record<CandidateSource, number>>;
  items: FeedV2Item[];
  packs: FeedV2Pack[];
}

// ---------------------------------------------------------------------------
// Structural checkers (pure). Each returns every problem found; [] means valid.

const LANGUAGE_CODE = /^[a-z]{2,3}$/;
const COUNTRY_CODE = /^[A-Z]{2}$/;
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const SUM_TOLERANCE = 0.011;

function isObject(v: unknown): v is Record<string, unknown> {
  return typeof v === "object" && v !== null && !Array.isArray(v);
}
const isFiniteNumber = (v: unknown): v is number => typeof v === "number" && Number.isFinite(v);
const isInt = (v: unknown): v is number => Number.isInteger(v);
const isString = (v: unknown): v is string => typeof v === "string";
const isBand = (v: unknown): v is CefrBand => typeof v === "string" && (CEFR_BANDS as readonly string[]).includes(v);
const unit = (v: unknown) => isFiniteNumber(v) && v >= 0 && v <= 1;

/** True for a target-language code the contract accepts ("fr", "xx"). Whether it is CONFIGURED is FE-21's check. */
export function isLanguageCode(v: unknown): v is string {
  return typeof v === "string" && LANGUAGE_CODE.test(v);
}

function topicWeightsProblems(path: string, v: unknown, max: number, sumToOne: boolean): string[] {
  if (!Array.isArray(v)) return [`${path}: not an array`];
  const out: string[] = [];
  if (v.length > max) out.push(`${path}: more than ${max} entries`);
  let sum = 0;
  v.forEach((t, i) => {
    if (!isObject(t) || !isInt(t.id) || !unit(t.w)) out.push(`${path}[${i}]: expected {id: integer, w: 0…1}`);
    else sum += t.w as number;
  });
  if (sumToOne && v.length > 0 && Math.abs(sum - 1) > SUM_TOLERANCE) out.push(`${path}: weights sum to ${sum}, not 1`);
  return out;
}

/** Every way `input` breaks the v2 request contract. */
export function feedV2RequestProblems(input: unknown): string[] {
  if (!isObject(input)) return ["request: not an object"];
  const r = input;
  const out: string[] = [];
  if (r.v !== FEED_CONTRACT_VERSION) out.push(`v: expected ${FEED_CONTRACT_VERSION}`);
  if (!isString(r.requestId) || !UUID.test(r.requestId)) out.push("requestId: not a UUID");
  if (!isLanguageCode(r.language)) out.push("language: not a language code");
  if (!isLanguageCode(r.nativeLanguage)) out.push("nativeLanguage: not a language code");
  if (isLanguageCode(r.language) && r.language === r.nativeLanguage) out.push("nativeLanguage: equals the target language");
  if (!isBand(r.level)) out.push("level: not a CEFR band");
  if (typeof r.stretch !== "boolean") out.push("stretch: not a boolean");
  if (!Array.isArray(r.kinds) || r.kinds.length === 0 || !r.kinds.every((k) => (CONTENT_KINDS as readonly unknown[]).includes(k))) {
    out.push(`kinds: a non-empty subset of ${CONTENT_KINDS.join("/")}`);
  }
  const f = r.follows;
  if (!isObject(f) || !Array.isArray(f.channels) || !f.channels.every(isString) || !Array.isArray(f.outlets) ||
    !f.outlets.every(isString) || !Array.isArray(f.topics) || !f.topics.every(isInt)) {
    out.push("follows: expected {channels: string[], outlets: string[], topics: integer[]}");
  }
  if (!Array.isArray(r.topics)) out.push("topics: not an array");
  else {
    if (r.topics.length > MAX_REQUEST_TOPICS) out.push(`topics: more than ${MAX_REQUEST_TOPICS}`);
    r.topics.forEach((t, i) => {
      if (!isObject(t) || !isInt(t.id) || !isFiniteNumber(t.a) || t.a < -1 || t.a > 1) out.push(`topics[${i}]: expected {id, a: −1…1}`);
    });
  }
  if (!isObject(r.domainSamples) || !Object.values(r.domainSamples).every(unit)) out.push("domainSamples: expected {slug: 0…1}");
  const b = r.blocked;
  if (!isObject(b) || !Array.isArray(b.topics) || !b.topics.every(isInt) || !Array.isArray(b.creators) || !b.creators.every(isString)) {
    out.push("blocked: expected {topics: integer[], creators: string[]}");
  }
  if (!Array.isArray(r.searchTopics) || !r.searchTopics.every(isInt)) out.push("searchTopics: expected integer[]");
  out.push(...topicWeightsProblems("profileTopics", r.profileTopics, MAX_REQUEST_TOPICS, false));
  if (!Array.isArray(r.learningLemmaIds) || !r.learningLemmaIds.every(isInt)) out.push("learningLemmaIds: expected integer[]");
  else if (r.learningLemmaIds.length > MAX_LEARNING_LEMMAS) out.push(`learningLemmaIds: more than ${MAX_LEARNING_LEMMAS}`);
  const n = r.news;
  if (!isObject(n)) out.push("news: not an object");
  else {
    if (!unit(n.intl) || !unit(n.country) || !unit(n.interests)) out.push("news: mix shares must be 0…1");
    else if (Math.abs((n.intl as number) + (n.country as number) + (n.interests as number) - 1) > SUM_TOLERANCE) {
      out.push("news: mix must sum to 1");
    }
    if (!(n.countryCode === null || (isString(n.countryCode) && COUNTRY_CODE.test(n.countryCode)))) out.push("news.countryCode: ISO 3166 alpha-2 or null");
    if (!Array.isArray(n.outlets) || !n.outlets.every(isString)) out.push("news.outlets: expected string[]");
  }
  if (typeof r.starter !== "boolean") out.push("starter: not a boolean");
  if (!Array.isArray(r.exclude) || !r.exclude.every(isString)) out.push("exclude: expected string[]");
  if (!isInt(r.limit) || (r.limit as number) < 1) out.push("limit: a positive integer");
  if (!isInt(r.seed)) out.push("seed: an integer");
  if (!isObject(r.arms) || !Object.values(r.arms).every((x) => ["string", "number", "boolean"].includes(typeof x))) {
    out.push("arms: a flat object of scalars");
  }
  if ("entitlement" in r && !(ENTITLEMENT_TIERS as readonly unknown[]).includes(r.entitlement)) {
    out.push(`entitlement: one of ${ENTITLEMENT_TIERS.join("/")} (or absent)`);
  }
  if ("country" in r && !(r.country === null || (isString(r.country) && COUNTRY_CODE.test(r.country)))) {
    out.push("country: ISO 3166 alpha-2, null or absent");
  }
  if ("starterStage" in r && !(isInt(r.starterStage) && (r.starterStage as number) >= 0)) out.push("starterStage: a non-negative integer (or absent)");
  if ("reverseShare" in r && !unit(r.reverseShare)) out.push("reverseShare: a number 0…1 (or absent)");
  return out;
}

function originProblems(path: string, o: unknown): string[] {
  if (!isObject(o)) return [`${path}: not an object`];
  const out: string[] = [];
  if (!(CANDIDATE_SOURCES as readonly unknown[]).includes(o.source)) out.push(`${path}.source: not a candidate source`);
  if (!isFiniteNumber(o.score)) out.push(`${path}.score: not a number`);
  if (!unit(o.propensity)) out.push(`${path}.propensity: not 0…1`);
  return out;
}

/** Every way a lexical profile breaks the contract (parallel arrays, bands 1…8, forms point into lemmaIds). */
export function lexProblems(path: string, lex: unknown): string[] {
  if (lex === null) return [];
  if (!isObject(lex)) return [`${path}: not an object or null`];
  const out: string[] = [];
  const { lemmaIds, counts, bands, forms, wps, sps } = lex;
  if (!Array.isArray(lemmaIds) || !lemmaIds.every(isInt)) out.push(`${path}.lemmaIds: expected integer[]`);
  if (!Array.isArray(counts) || !counts.every((c) => isInt(c) && (c as number) > 0)) out.push(`${path}.counts: expected positive integers`);
  if (!Array.isArray(bands) || !bands.every((x) => isInt(x) && (x as number) >= LEX_BAND_MIN && (x as number) <= LEX_BAND_MAX)) {
    out.push(`${path}.bands: expected integers ${LEX_BAND_MIN}…${LEX_BAND_MAX}`);
  }
  if (Array.isArray(lemmaIds) && Array.isArray(counts) && Array.isArray(bands) &&
    !(lemmaIds.length === counts.length && counts.length === bands.length)) {
    out.push(`${path}: lemmaIds, counts and bands differ in length`);
  }
  if (Array.isArray(lemmaIds) && new Set(lemmaIds).size !== lemmaIds.length) out.push(`${path}.lemmaIds: duplicates`);
  if (!isObject(forms)) out.push(`${path}.forms: not an object`);
  else if (Array.isArray(lemmaIds)) {
    const ids = new Set(lemmaIds);
    for (const [form, id] of Object.entries(forms)) {
      if (!ids.has(id)) out.push(`${path}.forms["${form}"]: points outside lemmaIds`);
      if (form !== form.toLowerCase()) out.push(`${path}.forms["${form}"]: not lower-cased`);
    }
  }
  if (!(wps === null || isFiniteNumber(wps))) out.push(`${path}.wps: number or null`);
  if (!(sps === null || isFiniteNumber(sps))) out.push(`${path}.sps: number or null`);
  // The rank list stays on the server (pass-3 evening decision).
  for (const k of ["ranks", "rank", "frequencyRanks"]) if (k in lex) out.push(`${path}.${k}: ranks never leave the server`);
  return out;
}

function priorsProblems(path: string, p: unknown): string[] {
  if (p === null) return [];
  if (!isObject(p)) return [`${path}: not an object or null`];
  const out: string[] = [];
  for (const k of ["complete", "like", "save", "share", "fastSkip", "notInterested"]) if (!unit(p[k])) out.push(`${path}.${k}: not 0…1`);
  if (!isInt(p.n) || (p.n as number) < 0) out.push(`${path}.n: not a count`);
  return out;
}

/**
 * Every way an item breaks the contract. An item of an unknown kind is checked
 * only for its envelope (id, kind, language, origin): clients skip it.
 */
export function feedV2ItemProblems(item: unknown, path = "item"): string[] {
  if (!isObject(item)) return [`${path}: not an object`];
  const it = item;
  const out: string[] = [];
  if (it.v !== FEED_CONTRACT_VERSION) out.push(`${path}.v: expected ${FEED_CONTRACT_VERSION}`);
  if (!isString(it.id) || it.id === "") out.push(`${path}.id: empty`);
  if (!isString(it.kind) || it.kind === "") out.push(`${path}.kind: empty`);
  if (!isLanguageCode(it.language)) out.push(`${path}.language: not a language code`);
  out.push(...originProblems(`${path}.origin`, it.origin));
  if (!(CONTENT_KINDS as readonly unknown[]).includes(it.kind)) return out;

  if (!isString(it.topic) || it.topic === "") out.push(`${path}.topic: empty`);
  out.push(...topicWeightsProblems(`${path}.topics`, it.topics, MAX_TOPICS_PER_ITEM, true));
  if (!(it.level === null || isBand(it.level))) out.push(`${path}.level: band or null`);
  if (typeof it.levelIsEstimate !== "boolean") out.push(`${path}.levelIsEstimate: not a boolean`);
  if (!isString(it.title)) out.push(`${path}.title: not a string`);
  const s = it.source;
  if (!isObject(s) || !isString(s.creator) || !["youtube", "news", "okiri"].includes(s.platform as string) ||
    !(s.url === null || isString(s.url))) {
    out.push(`${path}.source: expected {creator, platform: youtube/news/okiri, url}`);
  }
  if (!(it.publishedAt === null || (isString(it.publishedAt) && Number.isFinite(Date.parse(it.publishedAt))))) {
    out.push(`${path}.publishedAt: ISO date or null`);
  }
  out.push(...lexProblems(`${path}.lex`, it.lex));
  out.push(...priorsProblems(`${path}.priors`, it.priors));
  if (!(it.starterBand === null || isBand(it.starterBand))) out.push(`${path}.starterBand: band or null`);
  for (const k of ["sensitive", "learnerFriendly"]) if (typeof it[k] !== "boolean") out.push(`${path}.${k}: not a boolean`);
  if (!(it.channelId === null || isString(it.channelId))) out.push(`${path}.channelId: string or null`);

  if (it.kind === "short" || it.kind === "clip") {
    const v = it.video;
    if (!isObject(v)) out.push(`${path}.video: required for ${it.kind}`);
    else {
      if (!isString(v.videoId) || !/^[A-Za-z0-9_-]{11}$/.test(v.videoId)) out.push(`${path}.video.videoId: not a YouTube id`);
      if (!isInt(v.durationSeconds) || (v.durationSeconds as number) <= 0) out.push(`${path}.video.durationSeconds: positive integer`);
      if (v.isShort !== (it.kind === "short")) out.push(`${path}.video.isShort: disagrees with kind`);
      if (it.kind === "short" && (v.clipStart !== null || v.clipEnd !== null)) out.push(`${path}.video: a Short plays whole (no window)`);
      if ((v.clipStart === null) !== (v.clipEnd === null)) out.push(`${path}.video: clipStart and clipEnd come together`);
      if (isFiniteNumber(v.clipStart) && isFiniteNumber(v.clipEnd) && v.clipEnd <= v.clipStart) out.push(`${path}.video: empty window`);
      for (const k of ["isTargetLanguageAudio", "requiresTargetTranscript"]) if (typeof v[k] !== "boolean") out.push(`${path}.video.${k}: not a boolean`);
      if (!isString(v.thumbnailUrl)) out.push(`${path}.video.thumbnailUrl: not a string`);
    }
    if (it.id !== `yt:${isObject(v) ? v.videoId : ""}`) out.push(`${path}.id: expected "yt:<videoId>"`);
  }
  if (it.kind === "news") {
    const n = it.news;
    if (!isObject(n)) out.push(`${path}.news: required for news`);
    else {
      for (const k of ["storyId", "summary", "originalUrl"]) if (!isString(n[k]) || n[k] === "") out.push(`${path}.news.${k}: empty`);
      if (!isBand(n.summaryLevel)) out.push(`${path}.news.summaryLevel: not a band`);
      const o = n.sourceOutlet;
      if (!isObject(o) || !isString(o.id) || !isString(o.name) || o.name === "") out.push(`${path}.news.sourceOutlet: expected {id, name}`);
      if (!isLanguageCode(n.sourceLanguage)) out.push(`${path}.news.sourceLanguage: not a language code`);
      if (![...NEWS_BUCKETS, ...ARTICLE_BUCKETS].includes(n.bucket as NewsBucket)) out.push(`${path}.news.bucket: not ${[...NEWS_BUCKETS, ...ARTICLE_BUCKETS].join("/")}`);
      if (!Array.isArray(n.countryCodes) || !n.countryCodes.every((c) => isString(c) && COUNTRY_CODE.test(c))) out.push(`${path}.news.countryCodes: alpha-2 codes`);
      if (!(n.sourceHeadline === null || isString(n.sourceHeadline))) out.push(`${path}.news.sourceHeadline: string or null`);
      if ("image" in n && n.image !== null) {
        const im = n.image;
        if (!isObject(im) || !isString(im.url) || !/^https:\/\//.test(im.url) || !isString(im.credit) || im.credit === "" ||
          !(im.creditUrl === null || isString(im.creditUrl)) || !(NEWS_IMAGE_ORIGINS as readonly unknown[]).includes(im.origin) || !isString(im.license)) {
          out.push(`${path}.news.image: expected {url: https, credit, creditUrl, origin, license} or null`);
        }
      }
      // Honesty (workplan): generated text is never attributed to the outlet.
      if (isObject(s) && isObject(o) && s.creator === o.name) out.push(`${path}.source.creator: a summary is Okiri's, never the outlet's`);
      if (isObject(s) && s.platform !== "okiri") out.push(`${path}.source.platform: a summary's platform is okiri`);
      if (isString(n.summary) && isObject(o) && isString(o.name) && o.name !== "" && n.summary.includes(o.name)) {
        out.push(`${path}.news.summary: names the outlet (the label is built by the app)`);
      }
      if (it.id !== `news:${n.storyId}:${it.language}:${n.summaryLevel}`) out.push(`${path}.id: expected "news:<storyId>:<language>:<level>"`);
    }
  }
  out.push(...headlineSandwichProblems(path, it));
  return out;
}

/** Wave 5: the optional headline-sandwich fields, each a non-empty string within its length, null or absent. */
function headlineSandwichProblems(path: string, it: Record<string, unknown>): string[] {
  const out: string[] = [];
  const limits: [string, number][] = [["nativeHeadline", MAX_NATIVE_HEADLINE_CHARS], ["targetLine", MAX_TARGET_LINE_CHARS]];
  for (const [k, max] of limits) {
    if (!(k in it) || it[k] === null) continue;
    const v = it[k];
    if (!isString(v) || v.trim() === "" || v.length > max) out.push(`${path}.${k}: a non-empty string of at most ${max} characters, null or absent`);
  }
  return out;
}

/** Every way a response breaks the contract, items and packs included. */
export function feedV2ResponseProblems(input: unknown): string[] {
  if (!isObject(input)) return ["response: not an object"];
  const r = input;
  const out: string[] = [];
  if (r.v !== FEED_CONTRACT_VERSION) out.push(`v: expected ${FEED_CONTRACT_VERSION}`);
  if (!isString(r.requestId) || !UUID.test(r.requestId)) out.push("requestId: not a UUID");
  if (!isLanguageCode(r.language)) out.push("language: not a language code");
  if (!isBand(r.level)) out.push("level: not a band");
  if (!isInt(r.seed)) out.push("seed: not an integer");
  if (!isInt(r.rankerConfigVersion)) out.push("rankerConfigVersion: not an integer");
  if (!(r.lexiconVersion === null || isInt(r.lexiconVersion))) out.push("lexiconVersion: integer or null");
  if (!Array.isArray(r.items)) return [...out, "items: not an array"];
  r.items.forEach((it, i) => {
    out.push(...feedV2ItemProblems(it, `items[${i}]`));
    if (isObject(it) && it.language !== r.language) out.push(`items[${i}].language: differs from the response`);
  });
  const ids = r.items.map((it) => (isObject(it) ? it.id : undefined));
  if (new Set(ids).size !== ids.length) out.push("items: duplicate ids");
  if (!isObject(r.countsBySource)) out.push("countsBySource: not an object");
  else {
    const counted: Record<string, number> = {};
    for (const it of r.items) if (isObject(it) && isObject(it.origin)) counted[String(it.origin.source)] = (counted[String(it.origin.source)] ?? 0) + 1;
    for (const [k, v] of Object.entries(r.countsBySource)) {
      if (!(CANDIDATE_SOURCES as readonly string[]).includes(k)) out.push(`countsBySource.${k}: not a source`);
      if (v !== (counted[k] ?? 0)) out.push(`countsBySource.${k}: ${v}, but ${counted[k] ?? 0} items`);
    }
    for (const k of Object.keys(counted)) if (!(k in r.countsBySource)) out.push(`countsBySource.${k}: missing`);
  }
  if (!Array.isArray(r.packs)) out.push("packs: not an array");
  else {
    r.packs.forEach((p, i) => {
      if (!isObject(p)) return out.push(`packs[${i}]: not an object`);
      if (!isString(p.packId) || p.packId === "") out.push(`packs[${i}].packId: empty`);
      if (!(PACK_KINDS as readonly unknown[]).includes(p.kind)) out.push(`packs[${i}].kind: not ${PACK_KINDS.join("/")}`);
      if (!isBand(p.band)) out.push(`packs[${i}].band: not a band`);
      out.push(...topicWeightsProblems(`packs[${i}].topics`, p.topics, MAX_TOPICS_PER_ITEM, true));
      out.push(...originProblems(`packs[${i}].origin`, p.origin));
      if (isObject(p.origin) && p.origin.source !== "packs") out.push(`packs[${i}].origin.source: must be packs`);
    });
  }
  return out;
}
