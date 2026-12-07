// originals_store.ts — Supabase-backed implementations of the ports in
// originals_ports.ts (service-role client only; migration 0007).

import { CONFIG } from "./config.ts";
import type { CachedRewrite, CapStore, InterestBucket, OriginalFilter, OriginalsStore, RewriteCache } from "./originals_ports.ts";
import type { OriginalRow, OriginalSummary, Outlet } from "./originals_types.ts";
import { summarise } from "./originals_summary.ts";
import type { Db } from "./runtime.ts";
import type { LlmTask } from "./llm.ts";

// deno-lint-ignore no-explicit-any
function outletFromRow(r: any): Outlet {
  return {
    id: r.id, name: r.name, homeUrl: r.home_url, feedUrls: r.feed_urls ?? [], language: r.language, scope: r.scope,
    countries: r.countries ?? [], topics: r.topics ?? [], extractionAllowed: !!r.extraction_allowed, imagesAllowed: !!r.images_allowed,
    enabled: !!r.enabled, lastPolledAt: r.last_polled_at ?? null, consecutiveFailures: r.consecutive_failures ?? 0,
  };
}

// deno-lint-ignore no-explicit-any
function originalFromRow(r: any): OriginalRow {
  return {
    id: r.id, kind: r.kind, language: r.language, headline: r.headline, excerpt: r.excerpt ?? null, body: r.body ?? "", fullText: !!r.full_text,
    images: r.images ?? [], topics: r.topics ?? [], countries: r.countries ?? [], genre: r.genre ?? null, provenance: r.provenance,
    canonicalUrl: r.canonical_url ?? null, publishedAt: r.published_at ?? null, fetchedAt: r.fetched_at, expiresAt: r.expires_at ?? null,
  };
}

const LIST_COLUMNS = "id, kind, language, headline, excerpt, images, topics, countries, genre, provenance, published_at, fetched_at, full_text";

export class SupabaseOriginals implements OriginalsStore {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }

  async outletsDue(limit: number): Promise<Outlet[]> {
    const { data, error } = await this.db.rpc("news_outlets_due", { p_limit: limit, p_max_failures: CONFIG.newsIngest.maxConsecutiveFailures });
    if (error) throw new Error(`news_outlets_due failed: ${error.message}`);
    return (data ?? []).map(outletFromRow);
  }

  async recordPoll(outletId: string, ok: boolean, now: Date): Promise<void> {
    const { data } = await this.db.from("news_outlets").select("consecutive_failures").eq("id", outletId).maybeSingle();
    const failures = ok ? 0 : (data?.consecutive_failures ?? 0) + 1;
    const { error } = await this.db.from("news_outlets").update({ last_polled_at: now.toISOString(), consecutive_failures: failures }).eq("id", outletId);
    if (error) console.error(`recordPoll failed for ${outletId}: ${error.message}`);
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
      topics: row.topics, countries: row.countries, genre: row.genre, provenance: row.provenance, outlet_id: row.provenance.outletId,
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
