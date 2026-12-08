// originals_store.ts — Supabase-backed implementations of the ports in
// originals_ports.ts (service-role client only; migrations 0011 and 0014).

import { CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import type {
  CachedRewrite, CapStore, EntitlementSource, InterestBucket, JudgeLog, JudgeVerdict, LevelVersionStore, OriginalFilter, OriginalsStore,
  RewriteCache, StoredLevelVersion,
} from "./originals_ports.ts";
import type { NewsSource, OriginalRow, OriginalSummary } from "./originals_types.ts";
import { summarise } from "./originals_summary.ts";
import type { Db } from "./runtime.ts";
import type { LlmTask } from "./llm.ts";

// deno-lint-ignore no-explicit-any
function originalFromRow(r: any): OriginalRow {
  return {
    id: r.id, kind: r.kind, language: r.language, headline: r.headline, excerpt: r.excerpt ?? null, body: r.body ?? "", fullText: !!r.full_text,
    images: r.images ?? [], topics: r.topics ?? [], topicIds: r.topic_ids ?? [], countries: r.countries ?? [], genre: r.genre ?? null, provenance: r.provenance,
    canonicalUrl: r.canonical_url ?? null, publishedAt: r.published_at ?? null, fetchedAt: r.fetched_at, expiresAt: r.expires_at ?? null,
  };
}

const LIST_COLUMNS = "id, kind, language, headline, excerpt, images, topics, topic_ids, countries, genre, provenance, published_at, fetched_at, full_text";

export class SupabaseOriginals implements OriginalsStore {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }

  async recordSource(id: string, name: string): Promise<void> {
    const { error } = await this.db.rpc("record_news_source", { p_id: id, p_name: name });
    if (error) console.error(`record_news_source failed: ${error.message}`);
  }

  async sources(limit: number): Promise<NewsSource[]> {
    const { data, error } = await this.db.from("news_sources").select("id, name, stories, last_seen").order("stories", { ascending: false }).limit(limit);
    if (error) throw new Error(`news_sources read failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return (data ?? []).map((r: any) => ({ id: r.id, name: r.name, stories: Number(r.stories), lastSeen: r.last_seen }));
  }

  async outletStanding(ids: string[]): Promise<{ id: string; stories: number; approved: boolean }[]> {
    if (ids.length === 0) return [];
    const { data, error } = await this.db.from("news_sources").select("id, stories, approved").in("id", ids);
    if (error) throw new Error(`news_sources standing read failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return (data ?? []).map((r: any) => ({ id: String(r.id), stories: Number(r.stories) || 0, approved: r.approved === true }));
  }

  async newsDemand(kind: "country" | "outlet" | "topic", sinceDays: number, limit: number): Promise<{ ref: string; hits: number }[]> {
    const { data, error } = await this.db.rpc("news_demand_top", { p_since_days: sinceDays, p_kind: kind, p_limit: limit });
    if (error) throw new Error(`news_demand_top failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return (data ?? []).map((r: any) => ({ ref: String(r.ref), hits: Number(r.hits) }));
  }

  async recentForDedupe(kind: OriginalRow["kind"], sinceDays: number, now: Date) {
    const since = new Date(now.getTime() - sinceDays * 86_400_000).toISOString();
    const { data, error } = await this.db.from("originals").select("canonical_url, headline, published_at").eq("kind", kind).gte("fetched_at", since)
      .order("fetched_at", { ascending: false }).limit(3000);
    if (error) throw new Error(`originals dedupe read failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return (data ?? []).map((r: any) => ({ canonicalUrl: r.canonical_url ?? null, headline: r.headline, publishedAt: r.published_at ?? null }));
  }

  async insert(row: Omit<OriginalRow, "id">): Promise<string | null> {
    const { data, error } = await this.db.from("originals").insert({
      kind: row.kind, language: row.language, headline: row.headline, excerpt: row.excerpt, body: row.body, full_text: row.fullText, images: row.images,
      topics: row.topics, topic_ids: row.topicIds, countries: row.countries, genre: row.genre, provenance: row.provenance, outlet_id: row.provenance.outletId,
      canonical_url: row.canonicalUrl, published_at: row.publishedAt, fetched_at: row.fetchedAt, expires_at: row.expiresAt,
    }).select("id").single();
    if (error) {
      if (error.code === "23505") return null; // canonical URL already stored
      throw new Error(`originals insert failed: ${error.message}`);
    }
    return data.id as string;
  }

  async get(id: string): Promise<OriginalRow | null> {
    const { data, error } = await this.db.from("originals").select("*").eq("id", id).maybeSingle();
    if (error) throw new Error(`originals read failed: ${error.message}`);
    return data ? originalFromRow(data) : null;
  }

  async list(f: OriginalFilter): Promise<OriginalSummary[]> {
    let q = this.db.from("originals").select(LIST_COLUMNS);
    if (f.kinds?.length) q = q.in("kind", f.kinds);
    if (f.languages?.length) q = q.in("language", f.languages);
    if (f.topics?.length) q = q.overlaps("topics", f.topics);
    if (f.topicIds?.length) q = q.overlaps("topic_ids", f.topicIds);
    if (f.countries?.length) q = q.overlaps("countries", f.countries);
    if (f.outletIds?.length) q = q.in("outlet_id", f.outletIds);
    if (f.since) q = q.gte("published_at", f.since);
    q = q.or(`expires_at.is.null,expires_at.gt.${new Date().toISOString()}`);
    const { data, error } = await q.order("published_at", { ascending: false, nullsFirst: false }).limit(f.limit);
    if (error) throw new Error(`originals list failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return (data ?? []).map((r: any) => summarise(originalFromRow({ ...r, body: "" })));
  }

  async purgeExpired(now: Date): Promise<number> {
    const cutoff = new Date(now.getTime() - CONFIG.originals.purgeGraceDays * 86_400_000).toISOString();
    const { data, error } = await this.db.from("originals").delete().lt("expires_at", cutoff).select("id");
    if (error) {
      console.error(`originals purge failed: ${error.message}`);
      return 0;
    }
    return data?.length ?? 0;
  }

  async interestBuckets(): Promise<InterestBucket[]> {
    const { data, error } = await this.db.from("interest_aggregates").select("topic, story_genre, learners, weight");
    if (error) throw new Error(`interest_aggregates read failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return (data ?? []).map((r: any) => ({ topic: r.topic, storyGenre: r.story_genre ? r.story_genre : null, learners: Number(r.learners), weight: Number(r.weight) }));
  }

  async stockCacheGet(provider: string, query: string, now: Date): Promise<unknown[] | null> {
    const { data } = await this.db.from("stock_cache").select("photos, fetched_at").eq("provider", provider).eq("query", query).maybeSingle();
    if (!data) return null;
    if (now.getTime() - Date.parse(data.fetched_at) > CONFIG.images.stockCacheDays * 86_400_000) return null;
    return data.photos as unknown[];
  }

  async stockCachePut(provider: string, query: string, photos: unknown[], now: Date): Promise<void> {
    const { error } = await this.db.from("stock_cache").upsert({ provider, query, photos, fetched_at: now.toISOString() });
    if (error) console.error(`stock_cache write failed: ${error.message}`);
  }
}

export class SupabaseCaps implements CapStore {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }
  async consumeRewrite(subject: string, day: string, limit: number): Promise<boolean> {
    const { data, error } = await this.db.rpc("consume_rewrite_allowance", { p_subject: subject, p_day: day, p_cap: limit });
    if (error) throw new Error(`consume_rewrite_allowance failed: ${error.message}`);
    return data === true;
  }
  async refundRewrite(subject: string, day: string): Promise<void> {
    const { error } = await this.db.rpc("refund_rewrite_allowance", { p_subject: subject, p_day: day });
    if (error) console.error(`refund_rewrite_allowance failed: ${error.message}`);
  }
  async consumeGlobal(kind: string, day: string, limit: number): Promise<boolean> {
    const { data, error } = await this.db.rpc("consume_daily_counter", { p_kind: kind, p_day: day, p_cap: limit });
    if (error) throw new Error(`consume_daily_counter failed: ${error.message}`);
    return data === true;
  }
  async spentMicroUsd(day: string): Promise<number> {
    const { data, error } = await this.db.rpc("llm_spent_micro_usd", { p_day: day });
    if (error) throw new Error(`llm_spent_micro_usd failed: ${error.message}`);
    return Number(data ?? 0);
  }
  async recordLlm(day: string, task: LlmTask, microUsd: number, promptTokens: number, completionTokens: number): Promise<void> {
    const { error } = await this.db.rpc("record_llm_usage", {
      p_day: day, p_task: task, p_micro_usd: microUsd, p_prompt_tokens: promptTokens, p_completion_tokens: completionTokens,
    });
    if (error) console.error(`record_llm_usage failed: ${error.message}`);
  }
  async reserveLlm(day: string, task: LlmTask, microUsd: number, budget: number): Promise<boolean> {
    const { data, error } = await this.db.rpc("try_reserve_llm_spend", { p_day: day, p_task: task, p_micro_usd: microUsd, p_budget: budget });
    if (error) throw new Error(`try_reserve_llm_spend failed: ${error.message}`);
    return data === true;
  }
  async settleLlm(day: string, task: LlmTask, deltaMicroUsd: number, promptTokens: number, completionTokens: number): Promise<void> {
    const { error } = await this.db.rpc("settle_llm_spend", {
      p_day: day, p_task: task, p_delta_micro_usd: deltaMicroUsd, p_prompt_tokens: promptTokens, p_completion_tokens: completionTokens,
    });
    if (error) console.error(`settle_llm_spend failed: ${error.message}`);
  }
}

export class SupabaseRewriteCache implements RewriteCache {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }
  async get(key: string, now: Date): Promise<CachedRewrite | null> {
    const { data } = await this.db.from("rewrite_cache").select("payload, created_at").eq("cache_key", key).gt("expires_at", now.toISOString()).maybeSingle();
    return data ? { payload: data.payload, createdAt: data.created_at } : null;
  }
  async put(key: string, payload: unknown, now: Date, ttlHours: number): Promise<void> {
    const { error } = await this.db.from("rewrite_cache").upsert({
      cache_key: key, payload, created_at: now.toISOString(), expires_at: new Date(now.getTime() + ttlHours * 3_600_000).toISOString(),
    });
    if (error) console.error(`rewrite_cache write failed: ${error.message}`);
  }
}

// deno-lint-ignore no-explicit-any
function levelVersionFromRow(r: any): StoredLevelVersion {
  return {
    originalId: r.original_id, language: r.language, level: r.level, headline: r.headline, paragraphs: r.paragraphs ?? [], lex: r.lex ?? null,
    lexiconVersion: r.lexicon_version ?? null, model: r.model ?? null, promptVersion: r.prompt_version ?? 0, judged: !!r.judged,
    createdAt: r.created_at,
  };
}

export class SupabaseLevelVersions implements LevelVersionStore {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }
  async get(originalId: string, language: string, level: CefrBand): Promise<StoredLevelVersion | null> {
    const { data, error } = await this.db.from("original_level_versions").select("*").eq("original_id", originalId).eq("language", language)
      .eq("level", level).eq("status", "ready").maybeSingle();
    if (error) throw new Error(`original_level_versions read failed: ${error.message}`);
    return data ? levelVersionFromRow(data) : null;
  }
  async save(v: StoredLevelVersion, checks: Record<string, unknown>): Promise<void> {
    const { error } = await this.db.from("original_level_versions").upsert({
      original_id: v.originalId, language: v.language, level: v.level, status: "ready", headline: v.headline, paragraphs: v.paragraphs,
      lex: v.lex, lexicon_version: v.lexiconVersion, model: v.model, prompt_version: v.promptVersion, judged: v.judged, checks,
      last_error: null, updated_at: new Date().toISOString(),
    });
    if (error) throw new Error(`original_level_versions write failed: ${error.message}`);
  }
  async fail(originalId: string, language: string, level: CefrBand, message: string, maxAttempts: number): Promise<void> {
    const { data } = await this.db.from("original_level_versions").select("attempts, status").eq("original_id", originalId).eq("language", language)
      .eq("level", level).maybeSingle();
    if (data?.status === "ready") return;
    const attempts = Number(data?.attempts ?? 0) + 1;
    const { error } = await this.db.from("original_level_versions").upsert({
      original_id: originalId, language, level, status: attempts >= maxAttempts ? "failed" : "queued", attempts, last_error: message.slice(0, 300),
      updated_at: new Date().toISOString(),
    });
    if (error) console.error(`original_level_versions fail write failed: ${error.message}`);
  }
  async queue(limit: number, maxAttempts: number): Promise<{ originalId: string; language: string; level: CefrBand }[]> {
    const { data, error } = await this.db.rpc("level_version_queue", { p_limit: limit, p_max_attempts: maxAttempts });
    if (error) throw new Error(`level_version_queue failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return (data ?? []).map((r: any) => ({ originalId: r.original_id, language: r.language, level: r.level }));
  }
}

export class SupabaseJudgeLog implements JudgeLog {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }
  async record(v: JudgeVerdict): Promise<void> {
    const max = CONFIG.judgeLog.maxStoredChars;
    const { error } = await this.db.from("judge_verdicts").insert({
      task: v.task, original_id: v.originalId, target_language: v.targetLanguage, level: v.level, source_language: v.sourceLanguage,
      writer_model: v.writerModel, judge_model: v.judgeModel, prompt_version: v.promptVersion, supported: v.supported,
      issues: v.issues.slice(0, 20).map((i) => i.slice(0, 300)), sampled: v.sampled, source_text: v.sourceText.slice(0, max),
      candidate_text: v.candidateText.slice(0, max), tailoring_hash: v.tailoringHash,
    });
    // The verdict is training data, not a gate: a failed write never blocks the learner.
    if (error) console.error(`judge_verdicts write failed: ${error.message}`);
  }
}

export class SupabaseEntitlements implements EntitlementSource {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }
  async tierOf(userId: string | null): Promise<"guest" | "free" | "paid"> {
    if (userId === null) return "guest";
    const { data, error } = await this.db.rpc("entitlement_tier", { p_user_id: userId });
    if (error) {
      console.error(`entitlement_tier failed: ${error.message}`);
      return "free"; // never grant paid on an error
    }
    return data === "paid" ? "paid" : "free";
  }
}
