// rewrite_service.ts — the two versions of a shared original a learner can read
// (FE-7, owner decision 8 December 2026: "free means not committed yet").
//
//  * The SHARED LEVEL VERSION: one per original per (target language, level),
//    written once and served to every guest and free learner at that level (and
//    to the feed's news cards for every tier). Stored in `original_level_versions`;
//    written on demand within a global daily cap, or by the `level_versions` job
//    from the queue that feed requests fill.
//  * The PERSONAL REWRITE: tailored to one learner (target words, weak concepts,
//    style) — a paid feature only. The caller verifies the tier; this module never
//    sees a guest. Not stored as shared content; a short-lived, user-free cache
//    (original + tailoring hash) stops a retry or re-open being paid for twice.
//
// Both are never word for word, carry the source's credit and link as structured
// fields (never inside the text), never name the outlet, and pass the
// faithfulness judge (CONFIG.rewrite.judgeFaithfulness; CONFIG.judgeLog.sampleRate
// of them, 1 = every one). Every verdict is recorded (`judge_verdicts`) as
// training data and to decide the switch to sampled audits.

import { CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import type { FeedLexProfile } from "./feed_v2_contract.ts";
import { extractJson } from "./llm.ts";
import type { LlmClient } from "./llm.ts";
import { BudgetExceeded } from "./metered_llm.ts";
import type { CapStore, JudgeLog, LevelVersionStore, OriginalsStore, RewriteCache, StoredLevelVersion } from "./originals_ports.ts";
import type { OriginalImage, OriginalRow, Rewrite, Tailoring } from "./originals_types.ts";
import { judgePrompt, rewritePrompt } from "./prompts.ts";
import { blockingProblems, checkRewrite, simplifiedNote, stripCopiedQuotes, targetWordsIn, validateRewritePayload } from "./rewrite_checks.ts";
import type { RewriteProblem } from "./rewrite_checks.ts";
import { rewriteCacheKey, tailoringHash } from "./tailoring.ts";
import { truncate, utcDayOf } from "./text_utils.ts";

export type RewriteFailure =
  | "not_found" | "expired" | "user_cap" | "global_cap" | "budget" | "too_close_to_source" | "unsupported" | "generation_failed";

export type RewriteOutcome =
  | { ok: true; rewrite: Rewrite; cached: boolean }
  | { ok: false; error: RewriteFailure; detail?: string };

/** The lexical profile of a level version's text (FE-5's lexicon), or null when the language has none. */
/** `oov`: the text's out-of-lexicon word tokens, which the wire `lex` does not carry (lesson coverage counts them unknown). */
export type LexProfiler = (language: string, texts: string[]) => Promise<{ lex: FeedLexProfile; lexiconVersion: number; oov?: number } | null>;

export interface RewriteDeps {
  store: Pick<OriginalsStore, "get">;
  cache: RewriteCache;
  caps: CapStore;
  /** Already metered (BudgetExceeded surfaces as the "budget" failure). */
  llm: LlmClient;
  now: () => Date;
  /** Where every faithfulness verdict is kept; optional in tests. */
  judgeLog?: JudgeLog;
  /** The sampling draw for the judge (CONFIG.judgeLog.sampleRate); Math.random when absent. */
  random?: () => number;
}

export interface LevelDeps extends RewriteDeps {
  levels: LevelVersionStore;
  lexProfile?: LexProfiler;
}

export interface RewriteRequest {
  originalId: string;
  tailoring: Tailoring;
  /** "u:<uuid>" of the signed-in, paid learner. Used only for the cap; never reaches a prompt or the cache. */
  subject: string;
}

/** Maps inline-image positions from the original's paragraphs onto the rewrite's paragraphs, proportionally. */
export function remapImages(images: OriginalImage[], originalParagraphs: number, newParagraphs: number): OriginalImage[] {
  return images.map((img) => {
    if (img.lead || img.afterParagraph === null) return img;
    const ratio = originalParagraphs > 0 ? (img.afterParagraph + 1) / originalParagraphs : 1;
    const idx = Math.min(newParagraphs - 1, Math.max(0, Math.round(ratio * newParagraphs) - 1));
    return { ...img, afterParagraph: idx };
  });
}

function creditFor(row: OriginalRow): Rewrite["credit"] {
  return {
    kind: row.kind === "news" ? "okiri_summary" : row.kind === "story" ? "okiri_story" : "okiri_piece",
    outletName: row.provenance.outletName,
    url: row.provenance.url,
    sources: row.provenance.sources,
    shareAlikeNotice: row.provenance.sources.some((s) => s.shareAlike),
  };
}

/** The text a version is written from: the body (sourced notes, a piece or a story), else the excerpt. */
export function sourceTextOf(row: OriginalRow): string {
  return row.body.trim() ? row.body : (row.excerpt ?? "");
}

/** Whether this rewrite is judged: the master switch, then the sampling rate (1 = every rewrite). */
export function judgeThis(random: () => number, cfg: { enabled: boolean; sampleRate: number } = { enabled: CONFIG.rewrite.judgeFaithfulness, sampleRate: CONFIG.judgeLog.sampleRate }): boolean {
  if (!cfg.enabled || cfg.sampleRate <= 0) return false;
  return cfg.sampleRate >= 1 || random() < cfg.sampleRate;
}

/**
 * Whether the recorded pass rate allows switching the judge to sampled audits (owner decision:
 * "once accuracy holds at about 90%+"). Reported, never switched automatically.
 */
export function readyForSampledAudits(verdicts: number, passRate: number, cfg = CONFIG.judgeLog): boolean {
  return verdicts >= cfg.minVerdictsForSwitch && passRate >= cfg.switchPassRate;
}

function load(row: OriginalRow | null, now: Date): RewriteOutcome | null {
  if (!row) return { ok: false, error: "not_found" };
  if (row.expiresAt && Date.parse(row.expiresAt) < now.getTime()) return { ok: false, error: "expired" };
  return null;
}

/** The personal rewrite (paid learners only; the caller has verified the tier). */
export async function rewriteOriginal(deps: RewriteDeps, req: RewriteRequest): Promise<RewriteOutcome> {
  const now = deps.now();
  const row = await deps.store.get(req.originalId);
  const refused = load(row, now);
  if (refused) return refused;

  const key = await rewriteCacheKey(row!.id, req.tailoring);
  const hit = await deps.cache.get(key, now);
  if (hit) return { ok: true, rewrite: hit.payload as Rewrite, cached: true };

  const day = utcDayOf(now);
  if (!(await deps.caps.consumeRewrite(req.subject, day, CONFIG.costCaps.rewriteUserDaily))) return { ok: false, error: "user_cap" };
  if (!(await deps.caps.consumeGlobal("rewrite_global", day, CONFIG.costCaps.rewriteGlobalDaily))) {
    await deps.caps.refundRewrite(req.subject, day);
    return { ok: false, error: "global_cap" };
  }
  try {
    const outcome = await generate(deps, row!, req.tailoring, now, "personal", await tailoringHash(req.tailoring));
    if (!outcome.ok) {
      await deps.caps.refundRewrite(req.subject, day);
      return outcome;
    }
    await deps.cache.put(key, outcome.rewrite, now, CONFIG.rewrite.cacheTtlHours);
    return { ok: true, rewrite: outcome.rewrite, cached: false };
  } catch (e) {
    await deps.caps.refundRewrite(req.subject, day);
    if (e instanceof BudgetExceeded) return { ok: false, error: "budget" };
    return { ok: false, error: "generation_failed", detail: e instanceof Error ? e.message : String(e) };
  }
}

/** The tailoring of a shared level version: the level alone, nothing about any learner. */
export function levelTailoring(targetLanguage: string, level: CefrBand): Tailoring {
  return { targetLanguage, nativeLanguage: null, level, weakConceptIds: [], targetWords: [], styleHints: [] };
}

function fromStored(row: OriginalRow, v: StoredLevelVersion): Rewrite {
  const origParas = row.body.split(/\n{2,}/).filter((s) => s.trim()).length;
  return {
    originalId: row.id,
    version: "level",
    targetLanguage: v.language,
    nativeLanguage: null,
    level: v.level,
    headline: v.headline,
    paragraphs: v.paragraphs,
    images: remapImages(row.images, origParas, v.paragraphs.length),
    credit: creditFor(row),
    notes: simplifiedNote(v.level),
    targetWordsUsed: [],
    publishedAt: row.publishedAt,
    generatedAt: v.createdAt,
  };
}

/**
 * The shared level version of an original: the stored one, else (when `generate`) a new one
 * written within the global daily cap and stored for every later learner at that level.
 */
export async function levelVersion(
  deps: LevelDeps,
  req: { originalId: string; language: string; level: CefrBand },
  opts: { generate: boolean } = { generate: true },
): Promise<RewriteOutcome> {
  const now = deps.now();
  const row = await deps.store.get(req.originalId);
  const refused = load(row, now);
  if (refused) return refused;
  const stored = await deps.levels.get(row!.id, req.language, req.level);
  if (stored) return { ok: true, rewrite: fromStored(row!, stored), cached: true };
  if (!opts.generate) return { ok: false, error: "not_found" };

  const day = utcDayOf(now);
  if (!(await deps.caps.consumeGlobal("level_version", day, CONFIG.levelVersions.dailyCap))) return { ok: false, error: "global_cap" };
  try {
    const outcome = await generate(deps, row!, levelTailoring(req.language, req.level), now, "level", null);
    if (!outcome.ok) {
      await deps.levels.fail(row!.id, req.language, req.level, `${outcome.error}${outcome.detail ? `: ${outcome.detail}` : ""}`, CONFIG.levelVersions.maxAttempts);
      return outcome;
    }
    const w = outcome.rewrite;
    const profile = deps.lexProfile ? await deps.lexProfile(req.language, [w.headline, ...w.paragraphs]) : null;
    const v: StoredLevelVersion = {
      originalId: row!.id, language: req.language, level: req.level, headline: w.headline, paragraphs: w.paragraphs,
      lex: profile?.lex ?? null, lexiconVersion: profile?.lexiconVersion ?? null, model: outcome.model, promptVersion: CONFIG.levelVersions.promptVersion,
      judged: outcome.judged, createdAt: now.toISOString(),
    };
    await deps.levels.save(v, outcome.checks);
    return { ok: true, rewrite: fromStored(row!, v), cached: false };
  } catch (e) {
    const message = e instanceof Error ? e.message : String(e);
    await deps.levels.fail(row!.id, req.language, req.level, message, CONFIG.levelVersions.maxAttempts);
    if (e instanceof BudgetExceeded) return { ok: false, error: "budget" };
    return { ok: false, error: "generation_failed", detail: message };
  }
}

/** Drains the level-version queue (the `level_versions` job). */
export async function runLevelVersions(deps: LevelDeps, timeLeft: () => number): Promise<{ written: number; failed: number; stopped: string | null }> {
  const stats = { written: 0, failed: 0, stopped: null as string | null };
  const queue = await deps.levels.queue(CONFIG.levelVersions.maxPerRun, CONFIG.levelVersions.maxAttempts);
  for (const q of queue) {
    if (timeLeft() < 15_000) {
      stats.stopped = "time";
      break;
    }
    const r = await levelVersion(deps, q);
    if (r.ok) stats.written++;
    else {
      stats.failed++;
      if (r.error === "budget" || r.error === "global_cap") {
        stats.stopped = r.error;
        break;
      }
    }
  }
  return stats;
}

type Generated =
  | { ok: true; rewrite: Rewrite; model: string; judged: boolean; checks: Record<string, unknown> }
  | { ok: false; error: RewriteFailure; detail?: string };

async function generate(deps: RewriteDeps, row: OriginalRow, t: Tailoring, now: Date, version: Rewrite["version"], hash: string | null): Promise<Generated> {
  const source = sourceTextOf(row);
  let lastProblems: RewriteProblem[] = [];
  for (let attempt = 1; attempt <= CONFIG.rewrite.maxAttempts; attempt++) {
    const p = rewritePrompt({ headline: row.headline, body: source, sourceLanguage: row.language, kind: row.kind, tailoring: t, attempt });
    const res = await deps.llm.complete({ task: "rewrite", system: p.system, user: p.user, json: true });
    const payload = validateRewritePayload(extractJson(res.text));
    if (!payload) {
      lastProblems = ["empty"];
      continue;
    }
    let paragraphs = payload.paragraphs;
    if (row.kind === "news") paragraphs = paragraphs.map((x) => stripCopiedQuotes(x, source)).filter(Boolean);
    const headline = row.kind === "news" ? stripCopiedQuotes(payload.headline, source) : payload.headline;
    const check = checkRewrite({ headline, paragraphs }, source, t.level, row.provenance.outletName);
    const blocking = blockingProblems(check.problems);
    if (blocking.length > 0) {
      lastProblems = blocking;
      continue;
    }
    const candidate = `${headline}\n${paragraphs.join("\n")}`;
    let judged = false;
    if (source.trim() && judgeThis(deps.random ?? Math.random)) {
      const jp = judgePrompt(source, candidate);
      const jr = await deps.llm.complete({ task: "judge", system: jp.system, user: jp.user, json: true });
      const verdict = extractJson(jr.text);
      const supported = verdict?.supported === true;
      const issues = Array.isArray(verdict?.issues) ? (verdict!.issues as unknown[]).map(String) : [];
      judged = true;
      await deps.judgeLog?.record({
        task: version === "level" ? "level_version" : "personal_rewrite", originalId: row.id, targetLanguage: t.targetLanguage, level: t.level,
        sourceLanguage: row.language, writerModel: res.model, judgeModel: jr.model,
        promptVersion: version === "level" ? CONFIG.levelVersions.promptVersion : CONFIG.rewrite.promptVersion, supported, issues,
        sampled: CONFIG.judgeLog.sampleRate < 1, sourceText: source, candidateText: candidate, tailoringHash: hash,
      });
      if (!supported) return { ok: false, error: "unsupported", detail: truncate(JSON.stringify(issues), 300) };
    }
    const origParas = row.body.split(/\n{2,}/).filter((s) => s.trim()).length;
    return {
      ok: true,
      model: res.model,
      judged,
      checks: { ...check.metrics, problems: check.problems, attempt },
      rewrite: {
        originalId: row.id,
        version,
        targetLanguage: t.targetLanguage,
        nativeLanguage: t.nativeLanguage,
        level: t.level,
        headline,
        paragraphs,
        images: remapImages(row.images, origParas, paragraphs.length),
        credit: creditFor(row),
        notes: simplifiedNote(t.level),
        targetWordsUsed: targetWordsIn(paragraphs, t.targetWords),
        publishedAt: row.publishedAt,
        generatedAt: now.toISOString(),
      },
    };
  }
  const copyish = lastProblems.some((p) => p === "too_close_to_source" || p === "copied_run");
  return { ok: false, error: copyish ? "too_close_to_source" : "generation_failed", detail: lastProblems.join(",") };
}
