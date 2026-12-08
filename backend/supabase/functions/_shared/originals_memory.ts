// originals_memory.ts — in-memory implementations of the ports, for the unit
// tests and for dry runs (`?dry=1` on the scheduled functions never writes).

import { CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import type {
  CapStore, CachedRewrite, EntitlementSource, InterestBucket, JudgeLog, JudgeVerdict, LevelVersionStore, OriginalFilter, OriginalsStore,
  RewriteCache, StoredLevelVersion,
} from "./originals_ports.ts";
import type { NewsSource, OriginalRow, OriginalSummary } from "./originals_types.ts";
import { summarise } from "./originals_summary.ts";
import { freshness } from "./news_tagging.ts";

export class MemoryOriginals implements OriginalsStore {
  rows = new Map<string, OriginalRow>();
  buckets: InterestBucket[] = [];
  stockCache = new Map<string, unknown[]>();
  newsSources = new Map<string, NewsSource>();
  /** H5: outlets the owner approved (`news_sources.approved`). */
  approvedOutlets = new Set<string>();
  /** Demand counters by kind: ref → hits. */
  demand: Record<"country" | "outlet" | "topic", Map<string, number>> = { country: new Map(), outlet: new Map(), topic: new Map() };
  private n = 0;

  recordSource(id: string, name: string): Promise<void> {
    const s = this.newsSources.get(id);
    this.newsSources.set(id, { id, name: s?.name ?? name, stories: (s?.stories ?? 0) + 1, lastSeen: new Date().toISOString() });
    return Promise.resolve();
  }
  sources(limit: number): Promise<NewsSource[]> {
    return Promise.resolve([...this.newsSources.values()].sort((a, b) => b.stories - a.stories || a.id.localeCompare(b.id)).slice(0, limit));
  }
  outletStanding(ids: string[]): Promise<{ id: string; stories: number; approved: boolean }[]> {
    return Promise.resolve(ids.filter((id) => this.newsSources.has(id) || this.approvedOutlets.has(id))
      .map((id) => ({ id, stories: this.newsSources.get(id)?.stories ?? 0, approved: this.approvedOutlets.has(id) })));
  }
  newsDemand(kind: "country" | "outlet" | "topic", _sinceDays: number, limit: number): Promise<{ ref: string; hits: number }[]> {
    return Promise.resolve([...this.demand[kind].entries()].map(([ref, hits]) => ({ ref, hits }))
      .sort((a, b) => b.hits - a.hits || a.ref.localeCompare(b.ref)).slice(0, limit));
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
      (!f.topicIds || r.topicIds.some((t) => f.topicIds!.includes(t))) &&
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
  /** M2: the atomic reservation (one pool here: tests set `spent` to exhaust it). */
  reserveLlm(_day: string, task: string, microUsd: number, budget: number): Promise<boolean> {
    if (this.spent + microUsd > budget) return Promise.resolve(false);
    this.spent += microUsd;
    this.llmCalls.push({ task, microUsd });
    return Promise.resolve(true);
  }
  settleLlm(_day: string, task: string, deltaMicroUsd: number): Promise<void> {
    this.spent = Math.max(0, this.spent + deltaMicroUsd);
    const last = [...this.llmCalls].reverse().find((c) => c.task === task);
    if (last) last.microUsd = Math.max(0, last.microUsd + deltaMicroUsd);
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

export class MemoryLevelVersions implements LevelVersionStore {
  versions = new Map<string, StoredLevelVersion>();
  queued: { originalId: string; language: string; level: CefrBand; attempts: number; error: string | null }[] = [];
  checks = new Map<string, Record<string, unknown>>();
  private key(id: string, language: string, level: string) {
    return `${id}|${language}|${level}`;
  }
  get(originalId: string, language: string, level: CefrBand): Promise<StoredLevelVersion | null> {
    return Promise.resolve(this.versions.get(this.key(originalId, language, level)) ?? null);
  }
  save(v: StoredLevelVersion, checks: Record<string, unknown>): Promise<void> {
    const k = this.key(v.originalId, v.language, v.level);
    this.versions.set(k, v);
    this.checks.set(k, checks);
    this.queued = this.queued.filter((q) => this.key(q.originalId, q.language, q.level) !== k);
    return Promise.resolve();
  }
  fail(originalId: string, language: string, level: CefrBand, error: string): Promise<void> {
    const q = this.queued.find((x) => x.originalId === originalId && x.language === language && x.level === level);
    if (q) {
      q.attempts++;
      q.error = error;
    } else {
      this.queued.push({ originalId, language, level, attempts: 1, error });
    }
    return Promise.resolve();
  }
  queue(limit: number, maxAttempts: number): Promise<{ originalId: string; language: string; level: CefrBand }[]> {
    return Promise.resolve(this.queued.filter((q) => q.attempts < maxAttempts).slice(0, limit)
      .map(({ originalId, language, level }) => ({ originalId, language, level })));
  }
}

export class MemoryJudgeLog implements JudgeLog {
  verdicts: JudgeVerdict[] = [];
  record(v: JudgeVerdict): Promise<void> {
    this.verdicts.push(v);
    return Promise.resolve();
  }
}

export class MemoryEntitlements implements EntitlementSource {
  tiers = new Map<string, "free" | "paid">();
  tierOf(userId: string | null): Promise<"guest" | "free" | "paid"> {
    return Promise.resolve(userId === null ? "guest" : this.tiers.get(userId) ?? "free");
  }
}
