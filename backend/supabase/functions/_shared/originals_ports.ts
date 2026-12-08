// originals_ports.ts — the interfaces the news ingest, the discover agent and
// the rewrite endpoint depend on. Live implementations: originals_store.ts
// (Supabase); in-memory ones for tests and dry runs: originals_memory.ts.

import type { CefrBand } from "./config.ts";
import type { NewsSource, OriginalKind, OriginalRow, OriginalSummary } from "./originals_types.ts";
import type { LlmTask } from "./llm.ts";
import type { OutletStanding } from "./news_guard.ts";

export interface OriginalFilter {
  kinds?: OriginalKind[];
  /** Source language of the original. */
  languages?: string[];
  topics?: string[];
  /** FE-4 tree nodes (any of). */
  topicIds?: number[];
  countries?: string[];
  outletIds?: string[];
  /** Only items published/fetched after this time. */
  since?: string;
  limit: number;
}

export interface OriginalsStore {
  /** Counts one more story cited from an outlet (its domain), keeping the name results give it. */
  recordSource(id: string, name: string): Promise<void>;
  /** Outlets seen in results, most cited first (the follow picker; FE-7, no curated catalogue). */
  sources(limit: number): Promise<NewsSource[]>;
  /** H5: what Okiri knows of these outlet domains (stories cited, the owner's approval); unknown ids are left out. */
  outletStanding?(ids: string[]): Promise<OutletStanding[]>;
  /** Anonymous request demand for news (feed v2 counts it): the most requested refs of a kind. */
  newsDemand(kind: "country" | "outlet" | "topic", sinceDays: number, limit: number): Promise<{ ref: string; hits: number }[]>;
  /** Canonical URLs + headlines of non-expired originals of a kind, for dedupe. */
  recentForDedupe(kind: OriginalKind, sinceDays: number, now: Date): Promise<{ canonicalUrl: string | null; headline: string; publishedAt: string | null }[]>;
  /** Inserts an original; returns its id, or null when the canonical URL already exists. */
  insert(row: Omit<OriginalRow, "id">): Promise<string | null>;
  get(id: string): Promise<OriginalRow | null>;
  /** Public metadata (no body) for the list endpoint. */
  list(filter: OriginalFilter): Promise<OriginalSummary[]>;
  /** Deletes originals past their expiry (plus grace); returns how many. */
  purgeExpired(now: Date): Promise<number>;
  /** Aggregated interest buckets (no per-user rows). */
  interestBuckets(): Promise<InterestBucket[]>;
  /** Cached stock search result for a query, if still fresh. */
  stockCacheGet(provider: string, query: string, now: Date): Promise<unknown[] | null>;
  stockCachePut(provider: string, query: string, photos: unknown[], now: Date): Promise<void>;
}

/** One aggregated interest: how many learners lean to it, and the weight. No identifiers. */
export interface InterestBucket {
  /** Topic id (the closed topic list). */
  topic: string;
  /** Optional preferred story genre from the closed list. */
  storyGenre: string | null;
  /** Learners behind the bucket; buckets under the k-anonymity floor are ignored by the agent. */
  learners: number;
  /** Relative weight 0–1. */
  weight: number;
}

export interface CapStore {
  /** Atomically takes one rewrite from a subject's day allowance; false when the cap is reached. Subject is "u:<uuid>" or "i:<uuid>". */
  consumeRewrite(subject: string, day: string, limit: number): Promise<boolean>;
  /** Gives one back (the rewrite failed after the allowance was taken). */
  refundRewrite(subject: string, day: string): Promise<void>;
  /** Atomically takes one unit of a global daily counter (kinds: rewrite_global, discover_piece, research, classifier). */
  consumeGlobal(kind: string, day: string, limit: number): Promise<boolean>;
  /** Estimated LLM spend so far today, micro-USD. */
  spentMicroUsd(day: string): Promise<number>;
  /** Adds a call to the LLM ledger. */
  recordLlm(day: string, task: LlmTask, microUsd: number, promptTokens: number, completionTokens: number): Promise<void>;
  /** M2 (security audit): atomically books `microUsd` for one call when the day's backend spend stays within `budget`;
   *  false when it would not. MeteredLlm uses it when present (check-then-spend otherwise). Throws on failure. */
  reserveLlm?(day: string, task: LlmTask, microUsd: number, budget: number): Promise<boolean>;
  /** M2: corrects a reservation to the real cost (`deltaMicroUsd` may be negative) and adds the tokens. */
  settleLlm?(day: string, task: LlmTask, deltaMicroUsd: number, promptTokens: number, completionTokens: number): Promise<void>;
}

export interface CachedRewrite {
  payload: unknown;
  createdAt: string;
}

/** Short-lived cache of finished rewrites by (original, tailoring hash). Holds no user id. */
export interface RewriteCache {
  get(key: string, now: Date): Promise<CachedRewrite | null>;
  put(key: string, payload: unknown, now: Date, ttlHours: number): Promise<void>;
}

/** A shared level version as stored: one per original per (target language, level). */
export interface StoredLevelVersion {
  originalId: string;
  language: string;
  level: CefrBand;
  headline: string;
  paragraphs: string[];
  /** The wire lex of the version (ids, counts, bands, forms) when the language has a lexicon. */
  lex: unknown | null;
  lexiconVersion: number | null;
  model: string | null;
  promptVersion: number;
  judged: boolean;
  createdAt: string;
}

/** The shared level versions (migration 0014 `original_level_versions`). */
export interface LevelVersionStore {
  get(originalId: string, language: string, level: CefrBand): Promise<StoredLevelVersion | null>;
  save(v: StoredLevelVersion, checks: Record<string, unknown>): Promise<void>;
  /** Records a failed attempt; the row is given up after `maxAttempts`. */
  fail(originalId: string, language: string, level: CefrBand, error: string, maxAttempts: number): Promise<void>;
  /** Queued versions to write, most requested first. */
  queue(limit: number, maxAttempts: number): Promise<{ originalId: string; language: string; level: CefrBand }[]>;
}

/** One faithfulness verdict, kept as training data (no user id: a personal rewrite carries its tailoring hash only). */
export interface JudgeVerdict {
  task: "level_version" | "personal_rewrite" | "discover_piece";
  originalId: string | null;
  targetLanguage: string | null;
  level: CefrBand | null;
  sourceLanguage: string | null;
  writerModel: string | null;
  judgeModel: string | null;
  promptVersion: number | null;
  supported: boolean;
  issues: string[];
  sampled: boolean;
  sourceText: string;
  candidateText: string;
  tailoringHash: string | null;
}

export interface JudgeLog {
  record(v: JudgeVerdict): Promise<void>;
}

/** The tier the server believes for a caller (`entitlement_tier`, migration 0014). */
export interface EntitlementSource {
  tierOf(userId: string | null): Promise<"guest" | "free" | "paid">;
}
