// news_quality_job.ts — the `news_quality` job (wave 5, task #39; docs/news-quality.md). Every
// `NEWS_QUALITY_CONFIG.job.runEveryMinutes`, in four bounded steps:
//
//  1. Judge: stories not judged yet get a page-shape check and, when it passes, a classifier
//     verdict (kind, tone, relevance; `news_quality.ts`). A story that is not served is expired at
//     once (`expires_at = now()`), so nothing downstream ever sees it.
//  2. Images: served stories with no image get the article's own lead image (`article_image.ts`),
//     else licensed stock by topic, else none (tried again after `image.retryHours`).
//  3. Seed: the first-open level versions (A1 and A2 of every configured feed language) are queued
//     for live stories, discover pieces and stories before anyone asks; the `level_versions` job
//     writes them. A1 news is queued only for stories judged `tone_ok`.
//  4. Lines: the headline sandwich's `native_headline` and `target_line` (`headline_lines.ts`).
//
// Each step stops at its own per-run limit, the run's time budget, its daily counter and the
// daily LLM budget (BudgetExceeded ends the run). Pure apart from the injected ports.

import { CONFIG, NEWS_QUALITY_CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import { articleImage, RobotsCache } from "./article_image.ts";
import type { FetchLike, ImageMiss } from "./article_image.ts";
import { lineProblems, linesPrompt, ownHeadlineServes, parseLines, TARGET_LINE_LEVEL } from "./headline_lines.ts";
import type { HeadlineLine, LineKind, LineSource } from "./headline_lines.ts";
import type { LlmClient } from "./llm.ts";
import { extractJson } from "./llm.ts";
import { BudgetExceeded } from "./metered_llm.ts";
import { classifyPrompt, pageProblem, parseVerdicts, shapeVerdict } from "./news_quality.ts";
import type { NewsQualityConfig, QualityVerdict, StoryForVerdict } from "./news_quality.ts";
import type { CapStore, JudgeLog } from "./originals_ports.ts";
import type { OriginalImage } from "./originals_types.ts";
import { judgePrompt } from "./prompts.ts";
import { pickStockImage, stockQuery } from "./stock_images.ts";
import type { StockImageProvider } from "./stock_images.ts";
import { truncate, utcDayOf } from "./text_utils.ts";

/** A story waiting for an image. */
export interface ImageTask {
  id: string;
  url: string;
  outletName: string;
  topics: string[];
}

/** An original waiting for lines, with the line kinds it lacks for one (target, native) pair. */
export interface LinesTask extends LineSource {
  missing: LineKind[];
}

/** The store side of the job (Supabase: `SupabaseNewsQuality`; tests: `MemoryNewsQuality`). */
export interface NewsQualityStore {
  /** News stories not judged yet (live, oldest first). */
  unjudged(limit: number): Promise<StoryForVerdict[]>;
  /** Outlet domains the owner blocked (`news_sources.blocked`). */
  blockedDomains(): Promise<string[]>;
  /** Stores verdicts; a story that is not served is expired at once. */
  saveVerdicts(verdicts: QualityVerdict[], classifierVersion: number, now: Date): Promise<void>;
  /** Served news stories with no image whose last lookup is older than `retryBefore` (or never ran). */
  needingImage(limit: number, retryBefore: Date): Promise<ImageTask[]>;
  /** Records a lookup: the lead image found, or none (only the lookup time is stamped). */
  setImage(id: string, image: OriginalImage | null, now: Date): Promise<void>;
  /** Live originals of these kinds with no level version row at all at (language, level); A1 news only when `tone_ok`. */
  seedIds(language: string, level: CefrBand, kinds: string[], limit: number): Promise<string[]>;
  /** Queues shared level versions (`queue_level_versions`); returns how many rows were queued. */
  queueVersions(language: string, level: CefrBand, ids: string[]): Promise<number>;
  /** Live originals lacking a target line in `target` or a native headline in `native` (failed rows past their attempts excluded). */
  linesQueue(target: string, native: string, limit: number): Promise<LinesTask[]>;
  /** Stores ready lines. */
  saveLines(lines: HeadlineLine[], meta: { model: string | null; promptVersion: number; judged: boolean }): Promise<void>;
  /** Records a failed attempt at a line. */
  failLine(originalId: string, kind: LineKind, language: string, error: string): Promise<void>;
}

export interface NewsQualityDeps {
  store: NewsQualityStore;
  /** Metered (BudgetExceeded stops the run). */
  llm: LlmClient;
  caps: CapStore;
  fetch: FetchLike;
  stock: StockImageProvider[];
  now: () => Date;
  judgeLog?: JudgeLog;
  cfg?: NewsQualityConfig;
  /** Target languages to seed and write lines for; default: every configured feed language (CONFIG.languages). */
  targets?: string[];
}

export interface NewsQualityStats {
  judged: number;
  rejectedShape: number;
  rejectedClassifier: number;
  gentle: number;
  unparsed: number;
  articleImages: number;
  stockImages: number;
  noImage: number;
  imageMisses: Partial<Record<ImageMiss, number>>;
  seeded: number;
  lines: number;
  ownHeadlines: number;
  lineFailures: number;
  stopped: "budget" | "time" | "classify_cap" | "lines_cap" | null;
}

/** Runs `fn` over `items` with at most `n` in flight; results in input order. */
async function pool<T, R>(items: readonly T[], n: number, fn: (x: T) => Promise<R>): Promise<R[]> {
  const out: R[] = new Array(items.length);
  let next = 0;
  const workers = Array.from({ length: Math.max(1, Math.min(n, items.length)) }, async () => {
    while (next < items.length) {
      const i = next++;
      out[i] = await fn(items[i]);
    }
  });
  await Promise.all(workers);
  return out;
}

export async function runNewsQuality(deps: NewsQualityDeps, timeLeft: () => number): Promise<NewsQualityStats> {
  const cfg = deps.cfg ?? NEWS_QUALITY_CONFIG;
  const stats: NewsQualityStats = {
    judged: 0, rejectedShape: 0, rejectedClassifier: 0, gentle: 0, unparsed: 0, articleImages: 0, stockImages: 0, noImage: 0, imageMisses: {},
    seeded: 0, lines: 0, ownHeadlines: 0, lineFailures: 0, stopped: null,
  };
  try {
    await judgeStep(deps, cfg, stats, timeLeft);
    if (stats.stopped === null || stats.stopped === "classify_cap") await imageStep(deps, cfg, stats, timeLeft);
    if (stats.stopped === null || stats.stopped === "classify_cap") await seedStep(deps, cfg, stats);
    if (stats.stopped === null || stats.stopped === "classify_cap") await linesStep(deps, cfg, stats, timeLeft);
  } catch (e) {
    if (e instanceof BudgetExceeded) stats.stopped = "budget";
    else throw e;
  }
  return stats;
}

async function judgeStep(deps: NewsQualityDeps, cfg: NewsQualityConfig, stats: NewsQualityStats, timeLeft: () => number): Promise<void> {
  const now = deps.now();
  const stories = await deps.store.unjudged(cfg.classifier.maxPerRun);
  if (stories.length === 0) return;
  const blocked = await deps.store.blockedDomains();
  const verdicts: QualityVerdict[] = [];
  const toClassify: StoryForVerdict[] = [];
  for (const s of stories) {
    const problem = s.url ? pageProblem(s.url, blocked, cfg) : "not_https";
    if (problem) {
      verdicts.push(shapeVerdict(s.id, problem));
      stats.rejectedShape++;
    } else {
      toClassify.push(s);
    }
  }
  const day = utcDayOf(now);
  try {
    for (let i = 0; i < toClassify.length; i += cfg.classifier.batchSize) {
      if (timeLeft() < 20_000) {
        stats.stopped = "time";
        break;
      }
      if (!(await deps.caps.consumeGlobal("news_classify", day, cfg.classifier.dailyCap))) {
        stats.stopped = "classify_cap";
        break;
      }
      const batch = toClassify.slice(i, i + cfg.classifier.batchSize);
      const p = classifyPrompt(batch, cfg);
      const res = await deps.llm.complete({ task: "classify", system: p.system, user: p.user, json: true });
      const got = parseVerdicts(res.text, batch, cfg);
      stats.unparsed += batch.length - got.length;
      for (const v of got) {
        verdicts.push(v);
        if (!v.qualityOk) stats.rejectedClassifier++;
        else if (v.toneOk) stats.gentle++;
      }
    }
  } finally {
    // Whatever was judged before a stop is kept.
    if (verdicts.length > 0) {
      await deps.store.saveVerdicts(verdicts, cfg.classifierVersion, now);
      stats.judged += verdicts.length;
    }
  }
}

async function imageStep(deps: NewsQualityDeps, cfg: NewsQualityConfig, stats: NewsQualityStats, timeLeft: () => number): Promise<void> {
  const now = deps.now();
  const tasks = await deps.store.needingImage(cfg.image.maxPerRun, new Date(now.getTime() - cfg.image.retryHours * 3_600_000));
  const robots = new RobotsCache();
  await pool(tasks, cfg.image.concurrency, async (t) => {
    if (timeLeft() < 15_000) return;
    const found = await articleImage(deps.fetch, t.url, t.outletName, robots, cfg);
    let image: OriginalImage | null = null;
    if (found.ok) {
      image = found.image;
      stats.articleImages++;
    } else {
      stats.imageMisses[found.miss] = (stats.imageMisses[found.miss] ?? 0) + 1;
      const stock = deps.stock.length > 0 ? await pickStockImage(deps.stock, stockQuery(t.topics), t.url).catch(() => null) : null;
      if (stock) {
        image = stock.image;
        stats.stockImages++;
      } else {
        stats.noImage++;
      }
    }
    await deps.store.setImage(t.id, image, deps.now());
  });
}

function targetsOf(deps: NewsQualityDeps): string[] {
  return deps.targets ?? Object.keys(CONFIG.languages);
}

async function seedStep(deps: NewsQualityDeps, cfg: NewsQualityConfig, stats: NewsQualityStats): Promise<void> {
  for (const language of targetsOf(deps)) {
    for (const level of cfg.seed.levels as readonly CefrBand[]) {
      const ids = await deps.store.seedIds(language, level, [...cfg.seed.kinds], cfg.seed.maxPerRun);
      if (ids.length > 0) stats.seeded += await deps.store.queueVersions(language, level, ids);
    }
  }
}

async function linesStep(deps: NewsQualityDeps, cfg: NewsQualityConfig, stats: NewsQualityStats, timeLeft: () => number): Promise<void> {
  const day = utcDayOf(deps.now());
  let budget = cfg.lines.maxPerRun;
  for (const target of targetsOf(deps)) {
    for (const native of cfg.lines.natives) {
      if (native === target || budget <= 0) continue;
      const queue = await deps.store.linesQueue(target, native, budget);
      for (const task of queue) {
        if (budget <= 0) return;
        if (timeLeft() < 15_000) {
          stats.stopped = "time";
          return;
        }
        budget--;
        const wantNative = task.missing.includes("native_headline");
        const wantTarget = task.missing.includes("target_line");
        const ready: HeadlineLine[] = [];
        let needModelNative = wantNative;
        if (wantNative && ownHeadlineServes(task, native)) {
          ready.push({ originalId: task.id, kind: "native_headline", language: native, text: task.headline.trim() });
          stats.ownHeadlines++;
          needModelNative = false;
        }
        if (needModelNative || wantTarget) {
          if (!(await deps.caps.consumeGlobal("headline_lines", day, cfg.lines.dailyCap))) {
            if (ready.length > 0) await deps.store.saveLines(ready, { model: null, promptVersion: cfg.lines.promptVersion, judged: false });
            stats.stopped = "lines_cap";
            return;
          }
          const made = await writeLines(deps, cfg, task, target, native, needModelNative);
          if (made.ok) {
            ready.push(...made.lines);
            if (ready.length > 0) await deps.store.saveLines(ready, { model: made.model, promptVersion: cfg.lines.promptVersion, judged: made.judged });
          } else {
            if (ready.length > 0) await deps.store.saveLines(ready, { model: null, promptVersion: cfg.lines.promptVersion, judged: false });
            stats.lineFailures++;
            if (needModelNative) await deps.store.failLine(task.id, "native_headline", native, made.error);
            if (wantTarget) await deps.store.failLine(task.id, "target_line", target, made.error);
            continue;
          }
        } else if (ready.length > 0) {
          await deps.store.saveLines(ready, { model: null, promptVersion: cfg.lines.promptVersion, judged: false });
        }
        stats.lines += ready.length;
      }
    }
  }
}

type Written = { ok: true; lines: HeadlineLine[]; model: string; judged: boolean } | { ok: false; error: string };

/** One original's model-written lines: up to two attempts, the checks, then the faithfulness judge. */
async function writeLines(
  deps: NewsQualityDeps, cfg: NewsQualityConfig, task: LinesTask, target: string, native: string, needNative: boolean,
): Promise<Written> {
  let last = "empty";
  for (let attempt = 1; attempt <= 2; attempt++) {
    const p = linesPrompt(task, target, native, needNative, cfg);
    const res = await deps.llm.complete({ task: "rewrite", system: p.system, user: p.user, json: true });
    const parsed = parseLines(res.text);
    const lines: HeadlineLine[] = [];
    const problems: string[] = [];
    if (needNative) {
      if (parsed.nativeHeadline === null) problems.push("native:empty");
      else {
        const pr = lineProblems(parsed.nativeHeadline, "native_headline", task, cfg);
        if (pr.length) problems.push(...pr.map((x) => `native:${x}`));
        else lines.push({ originalId: task.id, kind: "native_headline", language: native, text: parsed.nativeHeadline });
      }
    }
    if (task.missing.includes("target_line")) {
      if (parsed.targetLine === null) problems.push("target:empty");
      else {
        const pr = lineProblems(parsed.targetLine, "target_line", task, cfg);
        if (pr.length) problems.push(...pr.map((x) => `target:${x}`));
        else lines.push({ originalId: task.id, kind: "target_line", language: target, text: parsed.targetLine });
      }
    }
    if (problems.length > 0) {
      last = problems.join(",");
      continue;
    }
    let judged = false;
    if (cfg.lines.judge && CONFIG.rewrite.judgeFaithfulness) {
      const source = `${task.headline}\n${task.body}`;
      const candidate = lines.map((l) => l.text).join("\n");
      const jp = judgePrompt(truncate(source, 6000), candidate);
      const jr = await deps.llm.complete({ task: "judge", system: jp.system, user: jp.user, json: true });
      const verdict = extractJson(jr.text);
      const supported = verdict?.supported === true;
      const issues = Array.isArray(verdict?.issues) ? (verdict!.issues as unknown[]).map(String) : [];
      judged = true;
      await deps.judgeLog?.record({
        task: "level_version", originalId: task.id, targetLanguage: target, level: TARGET_LINE_LEVEL, sourceLanguage: task.language,
        writerModel: res.model, judgeModel: jr.model, promptVersion: cfg.lines.promptVersion, supported, issues, sampled: false,
        sourceText: source, candidateText: candidate, tailoringHash: null,
      });
      if (!supported) return { ok: false, error: `unsupported: ${truncate(JSON.stringify(issues), 200)}` };
    }
    return { ok: true, lines, model: res.model, judged };
  }
  return { ok: false, error: last };
}
