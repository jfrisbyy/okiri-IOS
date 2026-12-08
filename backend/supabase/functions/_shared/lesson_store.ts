// lesson_store.ts — the Supabase side of the lesson library: the `lesson_library` table and its
// RPCs (migration 0016, for review), the rejection log, and the server's own copy of a
// comprehension check's source text. Not imported by the unit tests (they use the in-memory
// ports in lesson_library.ts).
//
// Secrets: SUPADATA_API_KEY (optional: clip transcripts for comprehension checks; without it a
// clip check answers `source_unavailable`).

import { CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import type { Db } from "./runtime.ts";
import type { ItemOutcome, ItemStatus, LibraryItem, LibraryItemType, NeedSource } from "./lesson_contract.ts";
import type { Candidate } from "./lesson_fit.ts";
import type { CandidateQuery, JudgeOutcome, LessonLibraryStore, OutcomeVotes, Rejection, SourceTexts } from "./lesson_library.ts";
import type { ItemStats } from "./lesson_quality.ts";
import type { CapStore } from "./originals_ports.ts";
import { SupabaseLevelVersions } from "./originals_store.ts";
import { fetchNativeTranscript } from "./supadata.ts";
import { utcDayOf } from "./text_utils.ts";

// deno-lint-ignore no-explicit-any
function candidateFromRow(r: any): Candidate {
  const item = r.item as LibraryItem;
  item.status = r.status as ItemStatus;
  const stats: ItemStats = {
    judgeScore: Number(r.judge_score) || 0,
    n: Number(r.n) || 0,
    completed: Number(r.completed) || 0,
    answered: Number(r.answered) || 0,
    correct: Number(r.correct) || 0,
    closeEnough: Number(r.close_enough) || 0,
    retentionChecks: Number(r.retention_checks) || 0,
    retained: Number(r.retained) || 0,
    reports: Number(r.reports) || 0,
    served: Number(r.served) || 0,
  };
  return { item, stats };
}

export class SupabaseLessonLibrary implements LessonLibraryStore {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }
  async candidates(q: CandidateQuery): Promise<Candidate[]> {
    const { data, error } = await this.db.rpc("lesson_candidates", {
      p_language: q.language, p_type: q.type, p_levels: q.levels, p_concept_id: q.conceptId, p_targets: q.targets,
      p_source_ref: q.sourceRef, p_limit: q.limit,
    });
    if (error) throw new Error(`lesson_candidates failed: ${error.message}`);
    return (data ?? []).map(candidateFromRow);
  }
  async insert(item: LibraryItem, stats: ItemStats, meta: { writerModel: string; judge: JudgeOutcome }): Promise<void> {
    const { error } = await this.db.from("lesson_library").insert({
      id: item.id, type: item.type, language: item.language, native_language: item.nativeLanguage, level: item.level, concept_id: item.conceptId,
      targets: item.targets, theme: item.theme, source_ref: item.source?.ref ?? null, source_hash: item.source?.textHash ?? null,
      personal: item.personal, status: item.status, item, prompt_version: item.promptVersion, writer_model: meta.writerModel,
      judge_model: meta.judge.model, judge_score: stats.judgeScore, judge_issues: meta.judge.issues.slice(0, 20),
    });
    if (error) throw new Error(`lesson_library insert failed: ${error.message}`);
  }
  async get(id: string): Promise<Candidate | null> {
    const { data, error } = await this.db.from("lesson_library").select("*").eq("id", id).maybeSingle();
    if (error) throw new Error(`lesson_library read failed: ${error.message}`);
    return data ? candidateFromRow(data) : null;
  }
  async recordOutcome(id: string, o: ItemOutcome): Promise<Candidate | null> {
    const { data, error } = await this.db.rpc("record_lesson_outcome", {
      p_id: id, p_completed: o.completed, p_answered: o.answered, p_correct: o.correct, p_close_enough: o.closeEnough,
      p_retained: o.retained, p_report: o.report,
    });
    if (error) throw new Error(`record_lesson_outcome failed: ${error.message}`);
    const row = Array.isArray(data) ? data[0] : data;
    return row ? candidateFromRow(row) : null;
  }
  async setStatus(id: string, status: ItemStatus): Promise<void> {
    const { error } = await this.db.from("lesson_library").update({ status, updated_at: new Date().toISOString() }).eq("id", id);
    if (error) console.error(`lesson_library status write failed: ${error.message}`);
  }
  async markServed(id: string): Promise<void> {
    const { error } = await this.db.rpc("mark_lesson_served", { p_id: id });
    if (error) console.error(`mark_lesson_served failed: ${error.message}`);
  }
  async recordRejection(r: Rejection): Promise<void> {
    const max = CONFIG.lessonLibrary.judge.maxStoredChars;
    const { error } = await this.db.from("lesson_rejections").insert({
      type: r.type, language: r.language, level: r.level, concept_id: r.conceptId, stage: r.stage,
      problems: r.problems.slice(0, 40).map((p) => p.slice(0, 120)), writer_model: r.writerModel, judge_model: r.judgeModel,
      prompt_version: r.promptVersion, candidate: r.candidate.slice(0, max),
    });
    // Training data, not a gate: a failed write never blocks the learner.
    if (error) console.error(`lesson_rejections write failed: ${error.message}`);
  }
  async countShared(q: { language: string; type: LibraryItemType; conceptId: string; level: CefrBand; nativeLanguage: string | null }): Promise<number> {
    let query = this.db.from("lesson_library").select("id", { count: "exact", head: true }).eq("language", q.language).eq("type", q.type)
      .eq("concept_id", q.conceptId).eq("level", q.level).eq("personal", false).neq("status", "retired");
    query = q.nativeLanguage === null ? query.is("native_language", null) : query.eq("native_language", q.nativeLanguage);
    const { count, error } = await query;
    if (error) throw new Error(`lesson_library count failed: ${error.message}`);
    return count ?? 0;
  }
}

/**
 * The server's own source text for a comprehension check: an article's shared level version at
 * the learner's level, or a clip window cut from the video's native captions (Supadata, within
 * CONFIG.lessonLibrary.comprehension.transcriptDailyCap fetches a day). The device's copy is never
 * trusted for a shared item.
 *
 * Security (audit H3, M1): a clip must be a ready pool video (never an arbitrary YouTube id), and each
 * fetch also spends one credit of the shared Supadata day (`supadata_credits`, with transcript-proxy)
 * and is booked in `quota_ledger` (kind `lessons`), where enrich counts the day's spend. Guests never
 * reach this (lesson_library.ts matches their checks on the source ref alone).
 */
export class SupabaseSourceTexts implements SourceTexts {
  private db: Db;
  private caps: CapStore;
  private now: () => Date;
  constructor(db: Db, caps: CapStore, now: () => Date) {
    this.db = db;
    this.caps = caps;
    this.now = now;
  }
  async text(source: NeedSource, language: string, level: CefrBand): Promise<string | null> {
    if (source.kind === "article") {
      const v = await new SupabaseLevelVersions(this.db).get(source.originalId, language, level);
      return v ? [v.headline, ...v.paragraphs].join("\n") : null;
    }
    const key = Deno.env.get("SUPADATA_API_KEY")?.trim();
    if (!key) return null;
    const cfg = CONFIG.lessonLibrary.comprehension;
    const { data: pooled, error } = await this.db.from("videos").select("id").eq("id", source.videoId).eq("pool_status", "ready").maybeSingle();
    if (error) throw new Error(`videos read failed: ${error.message}`);
    if (!pooled) return null;
    const day = utcDayOf(this.now());
    if (!(await this.caps.consumeGlobal("lesson_transcript", day, cfg.transcriptDailyCap))) return null;
    if (!(await this.caps.consumeGlobal("supadata_credits", day, CONFIG.proxy.transcript.globalDailyCredits))) return null;
    const { error: booked } = await this.db.rpc("record_quota_usage", { p_day: day, p_provider: "supadata", p_kind: "lessons", p_units: 1, p_calls: 1 });
    if (booked) console.error(`record_quota_usage failed for supadata/lessons: ${booked.message}`);
    const outcome = await fetchNativeTranscript({ key, timeoutMs: CONFIG.enrich.requestTimeoutMs }, source.videoId, language);
    if (outcome.kind !== "segments") return null;
    const lines = outcome.segments
      .filter((s) => s.start + s.duration > source.start && s.start < source.end)
      .map((s) => s.text.trim())
      .filter(Boolean);
    return lines.length ? lines.join(" ") : null;
  }
}

/** H4: the once-per-learner outcome claim (`claim_lesson_outcome`, migration 0020). */
export class SupabaseOutcomeVotes implements OutcomeVotes {
  private db: Db;
  constructor(db: Db) {
    this.db = db;
  }
  async claim(itemId: string, userId: string): Promise<boolean> {
    const { data, error } = await this.db.rpc("claim_lesson_outcome", { p_item_id: itemId, p_user_id: userId });
    if (error) throw new Error(`claim_lesson_outcome failed: ${error.message}`);
    return data === true;
  }
}
