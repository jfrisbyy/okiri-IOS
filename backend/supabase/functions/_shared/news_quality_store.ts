// news_quality_store.ts — the `news_quality` job's store (migration 0034), the feed's line reader and
// in-memory versions for tests. Service-role client only.

import type { CefrBand } from "./config.ts";
import type { HeadlineLine, LineKind, LineRow } from "./headline_lines.ts";
import type { ImageTask, LinesTask, NewsQualityStore } from "./news_quality_job.ts";
import type { QualityVerdict, StoryForVerdict } from "./news_quality.ts";
import type { OriginalImage, OriginalRow } from "./originals_types.ts";
import type { Db } from "./runtime.ts";

/** The outlet domains the owner blocked (`news_sources.blocked`); none on a read failure (the config's list still applies). */
export async function blockedNewsDomains(db: Db): Promise<string[]> {
  const { data, error } = await db.from("news_sources").select("id").eq("blocked", true).limit(5_000);
  if (error) {
    console.error(`news_sources blocked read failed: ${error.message}`);
    return [];
  }
  return ((data ?? []) as { id: string }[]).map((r) => r.id);
}

/** The stored lines of these originals in these languages (the feed's read); none on a failure. */
export async function readHeadlineLines(db: Db, originalIds: string[], languages: string[]): Promise<LineRow[]> {
  if (originalIds.length === 0 || languages.length === 0) return [];
  const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
  const ids = originalIds.filter((id) => uuid.test(id));
  if (ids.length === 0) return [];
  try {
    const { data, error } = await db.from("original_lines").select("original_id, kind, language, text")
      .in("original_id", ids).in("language", languages).eq("status", "ready");
    if (error) {
      console.error(`original_lines read failed: ${error.message}`);
      return [];
    }
    return (data ?? []) as LineRow[];
  } catch (e) {
    console.error(`original_lines read failed: ${String(e)}`);
    return [];
  }
}

export class SupabaseNewsQuality implements NewsQualityStore {
  private readonly db: Db;
  constructor(db: Db) {
    this.db = db;
  }

  async unjudged(limit: number): Promise<StoryForVerdict[]> {
    const { data, error } = await this.db.from("originals").select("id, headline, body, provenance")
      .eq("kind", "news").is("classified_at", null).gt("expires_at", new Date().toISOString())
      .order("fetched_at", { ascending: true }).limit(limit);
    if (error) throw new Error(`unjudged read failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return ((data ?? []) as any[]).map((r) => ({
      id: r.id, headline: r.headline, notes: r.body ?? "", outletName: r.provenance?.outletName ?? null, url: r.provenance?.url ?? null,
    }));
  }

  blockedDomains(): Promise<string[]> {
    return blockedNewsDomains(this.db);
  }

  async saveVerdicts(verdicts: QualityVerdict[], classifierVersion: number, _now: Date): Promise<void> {
    const { error } = await this.db.rpc("save_news_verdicts", { p: verdicts, p_version: classifierVersion });
    if (error) throw new Error(`save_news_verdicts failed: ${error.message}`);
  }

  async needingImage(limit: number, retryBefore: Date): Promise<ImageTask[]> {
    const { data, error } = await this.db.rpc("news_needing_image", { p_limit: limit, p_retry_before: retryBefore.toISOString() });
    if (error) throw new Error(`news_needing_image failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return ((data ?? []) as any[]).map((r) => ({ id: r.id, url: r.url, outletName: r.outlet_name ?? "", topics: r.topics ?? [] }));
  }

  async setImage(id: string, image: OriginalImage | null, now: Date): Promise<void> {
    const patch: Record<string, unknown> = { image_checked_at: now.toISOString() };
    if (image) patch.images = [image];
    // Only a story still without an image takes one (never overwrites an image set meanwhile).
    const { error } = await this.db.from("originals").update(patch).eq("id", id).eq("images", "[]");
    if (error) console.error(`originals image update failed: ${error.message}`);
  }

  async seedIds(language: string, level: CefrBand, kinds: string[], limit: number): Promise<string[]> {
    const { data, error } = await this.db.rpc("first_open_seed_ids", { p_language: language, p_level: level, p_kinds: kinds, p_limit: limit });
    if (error) throw new Error(`first_open_seed_ids failed: ${error.message}`);
    return ((data ?? []) as { id: string }[]).map((r) => r.id);
  }

  async queueVersions(language: string, level: CefrBand, ids: string[]): Promise<number> {
    const { data, error } = await this.db.rpc("queue_level_versions", { p_language: language, p_level: level, p_original_ids: ids });
    if (error) throw new Error(`queue_level_versions failed: ${error.message}`);
    return typeof data === "number" ? data : 0;
  }

  async linesQueue(target: string, native: string, limit: number): Promise<LinesTask[]> {
    const { data, error } = await this.db.rpc("headline_lines_queue", { p_target: target, p_native: native, p_limit: limit });
    if (error) throw new Error(`headline_lines_queue failed: ${error.message}`);
    // deno-lint-ignore no-explicit-any
    return ((data ?? []) as any[]).map((r) => ({
      id: r.id, kind: r.kind, language: r.language, headline: r.headline, body: r.body ?? "", outletName: r.outlet_name ?? null,
      missing: (r.missing ?? []) as LineKind[],
    }));
  }

  async saveLines(lines: HeadlineLine[], meta: { model: string | null; promptVersion: number; judged: boolean }): Promise<void> {
    if (lines.length === 0) return;
    const now = new Date().toISOString();
    const { error } = await this.db.from("original_lines").upsert(lines.map((l) => ({
      original_id: l.originalId, kind: l.kind, language: l.language, status: "ready", text: l.text, model: meta.model,
      prompt_version: meta.promptVersion, judged: meta.judged, last_error: null, updated_at: now,
    })), { onConflict: "original_id,kind,language" });
    if (error) throw new Error(`original_lines write failed: ${error.message}`);
  }

  async failLine(originalId: string, kind: LineKind, language: string, error: string): Promise<void> {
    const { error: e } = await this.db.rpc("fail_headline_line", { p_original_id: originalId, p_kind: kind, p_language: language, p_error: error });
    if (e) console.error(`fail_headline_line failed: ${e.message}`);
  }
}

// ---------------------------------------------------------------------------
// In memory (tests and dry runs): the same rules as the SQL of migration 0034.

interface MemoryNews extends OriginalRow {
  toneOk?: boolean | null;
  qualityOk?: boolean | null;
  classifiedAt?: string | null;
  imageCheckedAt?: string | null;
  verdict?: QualityVerdict;
}

export class MemoryNewsQuality implements NewsQualityStore {
  rows = new Map<string, MemoryNews>();
  blocked: string[] = [];
  /** (originalId|language|level) of level-version rows (any status). */
  versions = new Set<string>();
  lines = new Map<string, { text: string | null; status: "ready" | "failed"; attempts: number; judged: boolean; model: string | null }>();
  now: () => Date;

  constructor(now: () => Date = () => new Date()) {
    this.now = now;
  }

  add(row: MemoryNews): void {
    this.rows.set(row.id, structuredClone(row));
  }

  private live(r: MemoryNews): boolean {
    return r.expiresAt === null || Date.parse(r.expiresAt) > this.now().getTime();
  }

  unjudged(limit: number): Promise<StoryForVerdict[]> {
    const out = [...this.rows.values()].filter((r) => r.kind === "news" && !r.classifiedAt && this.live(r))
      .sort((a, b) => a.fetchedAt.localeCompare(b.fetchedAt)).slice(0, limit)
      .map((r) => ({ id: r.id, headline: r.headline, notes: r.body, outletName: r.provenance.outletName, url: r.provenance.url }));
    return Promise.resolve(out);
  }

  blockedDomains(): Promise<string[]> {
    return Promise.resolve([...this.blocked]);
  }

  saveVerdicts(verdicts: QualityVerdict[], _v: number, now: Date): Promise<void> {
    for (const v of verdicts) {
      const r = this.rows.get(v.id);
      if (!r || r.kind !== "news") continue;
      r.toneOk = v.toneOk;
      r.qualityOk = v.qualityOk;
      r.classifiedAt = now.toISOString();
      r.verdict = v;
      if (!v.qualityOk) r.expiresAt = now.toISOString();
    }
    return Promise.resolve();
  }

  needingImage(limit: number, retryBefore: Date): Promise<ImageTask[]> {
    const out = [...this.rows.values()].filter((r) =>
      r.kind === "news" && r.qualityOk === true && this.live(r) && r.images.length === 0 && (r.provenance.url ?? "").startsWith("https://") &&
      (!r.imageCheckedAt || Date.parse(r.imageCheckedAt) < retryBefore.getTime())
    ).slice(0, limit).map((r) => ({ id: r.id, url: r.provenance.url!, outletName: r.provenance.outletName ?? r.provenance.outletId ?? "", topics: r.topics }));
    return Promise.resolve(out);
  }

  setImage(id: string, image: OriginalImage | null, now: Date): Promise<void> {
    const r = this.rows.get(id);
    if (r) {
      r.imageCheckedAt = now.toISOString();
      if (image && r.images.length === 0) r.images = [image];
    }
    return Promise.resolve();
  }

  seedIds(language: string, level: CefrBand, kinds: string[], limit: number): Promise<string[]> {
    const out = [...this.rows.values()].filter((r) =>
      kinds.includes(r.kind) && this.live(r) &&
      (r.kind !== "news" || (r.qualityOk === true && (level !== "A1" || r.toneOk === true))) &&
      !this.versions.has(`${r.id}|${language}|${level}`)
    ).slice(0, limit).map((r) => r.id);
    return Promise.resolve(out);
  }

  queueVersions(language: string, level: CefrBand, ids: string[]): Promise<number> {
    let n = 0;
    for (const id of ids) {
      const k = `${id}|${language}|${level}`;
      if (!this.versions.has(k) && this.rows.has(id)) {
        this.versions.add(k);
        n++;
      }
    }
    return Promise.resolve(n);
  }

  private lineDone(id: string, kind: LineKind, language: string): boolean {
    const l = this.lines.get(`${id}|${kind}|${language}`);
    return !!l && (l.status === "ready" || l.attempts >= 3);
  }

  linesQueue(target: string, native: string, limit: number): Promise<LinesTask[]> {
    const out: LinesTask[] = [];
    for (const r of this.rows.values()) {
      if (!this.live(r) || (r.kind === "news" && r.qualityOk !== true)) continue;
      const missing: LineKind[] = [];
      if (!this.lineDone(r.id, "native_headline", native)) missing.push("native_headline");
      if (!this.lineDone(r.id, "target_line", target)) missing.push("target_line");
      if (missing.length === 0) continue;
      out.push({ id: r.id, kind: r.kind, language: r.language, headline: r.headline, body: r.body, outletName: r.provenance.outletName, missing });
      if (out.length >= limit) break;
    }
    return Promise.resolve(out);
  }

  saveLines(lines: HeadlineLine[], meta: { model: string | null; promptVersion: number; judged: boolean }): Promise<void> {
    for (const l of lines) {
      this.lines.set(`${l.originalId}|${l.kind}|${l.language}`, { text: l.text, status: "ready", attempts: 0, judged: meta.judged, model: meta.model });
    }
    return Promise.resolve();
  }

  failLine(originalId: string, kind: LineKind, language: string, _error: string): Promise<void> {
    const k = `${originalId}|${kind}|${language}`;
    const l = this.lines.get(k);
    if (!l) this.lines.set(k, { text: null, status: "failed", attempts: 1, judged: false, model: null });
    else if (l.status === "failed") l.attempts++;
    return Promise.resolve();
  }

  /** The stored ready lines as the feed reads them. */
  lineRows(): LineRow[] {
    const out: LineRow[] = [];
    for (const [k, v] of this.lines) {
      if (v.status !== "ready" || !v.text) continue;
      const [original_id, kind, language] = k.split("|");
      out.push({ original_id, kind, language, text: v.text });
    }
    return out;
  }
}
