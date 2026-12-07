// originals_memory.ts — in-memory implementations of the ports, for the unit
// tests and for dry runs (`?dry=1` on the scheduled functions never writes).

import { CONFIG } from "./config.ts";
import type { CapStore, CachedRewrite, InterestBucket, OriginalFilter, OriginalsStore, RewriteCache } from "./originals_ports.ts";
import type { OriginalRow, OriginalSummary, Outlet } from "./originals_types.ts";
import { summarise } from "./originals_summary.ts";
import { freshness } from "./news_tagging.ts";

export class MemoryOriginals implements OriginalsStore {
  outlets: Outlet[] = [];
  rows = new Map<string, OriginalRow>();
  polls: { id: string; ok: boolean }[] = [];
  buckets: InterestBucket[] = [];
  stockCache = new Map<string, unknown[]>();
  private n = 0;

  outletsDue(limit: number): Promise<Outlet[]> {
    return Promise.resolve(this.outlets.filter((o) => o.enabled).slice(0, limit));
  }
  recordPoll(outletId: string, ok: boolean): Promise<void> {
    this.polls.push({ id: outletId, ok });
    return Promise.resolve();
  }
  recentForDedupe(kind: OriginalRow["kind"]): Promise<{ canonicalUrl: string | null; headline: string; publishedAt: string | null }[]> {
    return Promise.resolve([...this.rows.values()].filter((r) => r.kind === kind).map((r) => ({ canonicalUrl: r.canonicalUrl, headline: r.headline, publishedAt: r.publishedAt })));
  }
  insert(row: Omit<OriginalRow, "id">): Promise<string | null> {
    if (row.canonicalUrl && [...this.rows.values()].some((r) => r.canonicalUrl === row.canonicalUrl)) return Promise.resolve(null);
    const id = `00000000-0000-4000-8000-${String(++this.n).padStart(12, "0")}`;
    this.rows.set(id, { ...row, id });
    return Promise.resolve(id);
  }
  get(id: string): Promise<OriginalRow | null> {
    return Promise.resolve(this.rows.get(id) ?? null);
  }
  list(f: OriginalFilter): Promise<OriginalSummary[]> {
    const now = new Date();
    const rows = [...this.rows.values()].filter((r) =>
      (!f.kinds || f.kinds.includes(r.kind)) && (!f.languages || f.languages.includes(r.language)) &&
      (!f.topics || r.topics.some((t) => f.topics!.includes(t))) && (!f.countries || r.countries.some((c) => f.countries!.includes(c))) &&
      (!f.outletIds || (r.provenance.outletId !== null && f.outletIds.includes(r.provenance.outletId))) &&
      (!f.since || (r.publishedAt ?? r.fetchedAt) >= f.since)
    );
    rows.sort((a, b) => freshness(b.publishedAt, now) - freshness(a.publishedAt, now));
    return Promise.resolve(rows.slice(0, f.limit).map(summarise));
  }
  purgeExpired(now: Date): Promise<number> {
    let n = 0;
    for (const [id, r] of this.rows) {
      if (r.expiresAt && Date.parse(r.expiresAt) + CONFIG.originals.purgeGraceDays * 86_400_000 < now.getTime()) {
        this.rows.delete(id);
        n++;
      }
    }
    return Promise.resolve(n);
  }
  interestBuckets(): Promise<InterestBucket[]> {
    return Promise.resolve(this.buckets);
  }
  stockCacheGet(provider: string, query: string): Promise<unknown[] | null> {
    return Promise.resolve(this.stockCache.get(`${provider}|${query}`) ?? null);
  }
  stockCachePut(provider: string, query: string, photos: unknown[]): Promise<void> {
    this.stockCache.set(`${provider}|${query}`, photos);
    return Promise.resolve();
  }
}

export class MemoryCaps implements CapStore {
  rewrites = new Map<string, number>();
  globals = new Map<string, number>();
  spent = 0;
  llmCalls: { task: string; microUsd: number }[] = [];
  consumeRewrite(subject: string, day: string, limit: number): Promise<boolean> {
    const k = `${subject}|${day}`;
    const used = this.rewrites.get(k) ?? 0;
    if (used >= limit) return Promise.resolve(false);
    this.rewrites.set(k, used + 1);
    return Promise.resolve(true);
  }
  refundRewrite(subject: string, day: string): Promise<void> {
    const k = `${subject}|${day}`;
    this.rewrites.set(k, Math.max(0, (this.rewrites.get(k) ?? 0) - 1));
    return Promise.resolve();
  }
  consumeGlobal(kind: string, day: string, limit: number): Promise<boolean> {
    const k = `${kind}|${day}`;
    const used = this.globals.get(k) ?? 0;
    if (used >= limit) return Promise.resolve(false);
    this.globals.set(k, used + 1);
    return Promise.resolve(true);
  }
  spentMicroUsd(): Promise<number> {
    return Promise.resolve(this.spent);
  }
  recordLlm(_day: string, task: string, microUsd: number): Promise<void> {
    this.spent += microUsd;
    this.llmCalls.push({ task, microUsd });
    return Promise.resolve();
  }
}

export class MemoryRewriteCache implements RewriteCache {
  entries = new Map<string, { payload: unknown; createdAt: string; expires: number }>();
  get(key: string, now: Date): Promise<CachedRewrite | null> {
    const e = this.entries.get(key);
    if (!e || e.expires < now.getTime()) return Promise.resolve(null);
    return Promise.resolve({ payload: e.payload, createdAt: e.createdAt });
  }
  put(key: string, payload: unknown, now: Date, ttlHours: number): Promise<void> {
    this.entries.set(key, { payload, createdAt: now.toISOString(), expires: now.getTime() + ttlHours * 3_600_000 });
    return Promise.resolve();
  }
}
