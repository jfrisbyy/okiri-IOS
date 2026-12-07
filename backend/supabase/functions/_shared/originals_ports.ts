// originals_ports.ts — the interfaces the news ingest, the discover agent and
// the rewrite endpoint depend on. Live implementations: originals_store.ts
// (Supabase); in-memory ones for tests and dry runs: originals_memory.ts.

import type { OriginalKind, OriginalRow, OriginalSummary, Outlet } from "./originals_types.ts";
import type { LlmTask } from "./llm.ts";

export interface OriginalFilter {
  kinds?: OriginalKind[];
  /** Source language of the original. */
  languages?: string[];
  topics?: string[];
  countries?: string[];
  outletIds?: string[];
  /** Only items published/fetched after this time. */
  since?: string;
  limit: number;
}

export interface OriginalsStore {
  /** Enabled outlets, least recently polled first (failing outlets backed off). */
  outletsDue(limit: number, now: Date): Promise<Outlet[]>;
  recordPoll(outletId: string, ok: boolean, now: Date): Promise<void>;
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
