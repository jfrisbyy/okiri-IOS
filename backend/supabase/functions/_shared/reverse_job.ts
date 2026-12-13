// reverse_job.ts — wave 5, reverse videos: one run of the scheduled `reverse` job, over injected ports
// (pure orchestration; `reverse_store.ts` wires the ports to YouTube, Supadata, the metered LLM and the
// database; the tests use fakes). Per native language with a reverse source (REVERSE_CONFIG.natives):
//
//   1. Ingest (YouTube, its own daily allowance `REVERSE_CONFIG.dailyYouTubeUnits`, ledger kind
//      `reverse`, never past the ingest share): the trending charts of the native language's regions
//      (1 unit each, every `chartIntervalHours`), then at most `searchesPerRun` due searches (100 units
//      + 1 per 50 details). Every video passes `admitReverse` (youtube.ts's rules, then the reverse
//      rules: whole-play length, no music, no song title, familiar). Ids the pool already holds (any
//      language) are skipped; at most `newVideosPerDay` new reverse videos per native language per day.
//      Rejections are NOT written to `rejected_videos` (a reason like "not target audio" is about this
//      language only and must not block another language's ingest).
//   2. Subtitles: the queue (`reverse_subtitle_work`) for every configured target language and both
//      variants. A video without native captions yet gets them first (1 Supadata credit, inside the
//      shared Supadata day `supadata_credits` and `transcriptsPerRun`), stored in `video_captions` under
//      the native language. Then each (target, variant) is made by `makeSubtitles` through the metered
//      LLM (`videosPerDay` per target language, counter `reverse_subtitles:<target>`), stored ready or
//      failed in `video_ai_subtitles`. The day's LLM budget refusing a call ends the run.

import { REVERSE_CONFIG } from "./config.ts";
import type { LanguageConfig, ReverseNativeConfig } from "./config.ts";
import type { StoredSegment } from "./captions.ts";
import { toStored } from "./captions.ts";
import type { LlmClient } from "./llm.ts";
import { BudgetExceeded } from "./metered_llm.ts";
import { admitReverse, reverseAdmitContext } from "./reverse.ts";
import type { ReverseConfig } from "./reverse.ts";
import { makeSubtitles, prepareLines } from "./reverse_subtitles.ts";
import type { TranscriptOutcome } from "./supadata.ts";
import type { FeedTopic, VideoRow, VideoSource, YTVideoItem } from "./types.ts";
import type { SearchSpec, YTResult } from "./youtube.ts";
import { batches, isValidVideoId } from "./youtube.ts";

/** One row of `reverse_subtitle_work`. */
export interface WorkRow {
  video_id: string;
  lang: string;
  variant: string;
  transcript_status: string;
}

/** A `video_ai_subtitles` row as written. */
export interface AiSubtitleWrite {
  video_id: string;
  lang: string;
  variant: string;
  native_lang: string;
  status: "ready" | "failed";
  segments: StoredSegment[];
  lines_total: number;
  lines_dropped: number;
  llm_calls: number;
  reason: string | null;
  updated_at: string;
}

export interface ReverseJobPorts {
  now(): Date;
  /** Milliseconds left of the run's time budget. */
  timeLeft(): number;
  /** YouTube units this run may spend (the reverse allowance less today's reverse spend, within the ingest share). */
  youtubeAllowance(): Promise<number>;
  chartPage(categoryId: string | null, regionCode: string, maxResults: number): Promise<YTResult<{ items?: YTVideoItem[] }>>;
  searchIds(spec: SearchSpec): Promise<YTResult<string[]>>;
  videosByIds(ids: string[]): Promise<YTResult<{ items?: YTVideoItem[] }>>;
  recordYouTube(units: number, calls: number): Promise<void>;
  /** When a chart or search key last ran in a region (`chart_state`), or null. */
  lastRun(key: string, region: string): Promise<string | null>;
  markRun(key: string, region: string, count: number): Promise<void>;
  /** The ids among `ids` the pool already holds, any language. */
  knownIds(ids: string[]): Promise<Set<string>>;
  rejectedChannels(): Promise<Set<string>>;
  /** Reverse videos of `native` first fetched today (UTC). */
  admittedToday(native: string): Promise<number>;
  /** Inserts new reverse rows (pool_role 'reverse'); returns how many were stored. */
  storeReverse(rows: VideoRow[]): Promise<number>;
  work(p: { native: string; targets: string[]; variants: string[]; retryDays: number; limit: number }): Promise<WorkRow[]>;
  /** The stored native captions of a video (`video_captions`, native language), or null. */
  nativeCaptions(videoId: string, native: string): Promise<StoredSegment[] | null>;
  /** Supadata native transcript, or null when no key is configured. */
  fetchTranscript: ((videoId: string, language: string) => Promise<TranscriptOutcome>) | null;
  /** Atomically takes one unit of a daily counter; false at the cap. */
  consume(kind: string, day: string, cap: number): Promise<boolean>;
  /** The shared Supadata day's cap (counter `supadata_credits`). */
  supadataDailyCredits: number;
  recordSupadata(credits: number, calls: number): Promise<void>;
  /** Keeps a transcript outcome: `video_captions` (native language) and the video's transcript state. */
  saveTranscript(videoId: string, native: string, outcome: TranscriptOutcome): Promise<void>;
  /** Resolves only once the row is stored. A failed write stays eligible on the next run. */
  saveSubtitles(row: AiSubtitleWrite): Promise<void>;
  /** The metered LLM, or null when no key is configured (subtitles wait). */
  llm: LlmClient | null;
  /**
   * FE-19 store mode (remote config, migration 0032): true while YouTube caption text may not be fetched or turned
   * into subtitles. The subtitle stage is skipped then; a read failure counts as on (fail closed). Absent: off.
   */
  storeMode?(): Promise<boolean>;
}

export interface ReverseJobInput {
  natives: ReverseNativeConfig[];
  /** Every configured target language (each gets subtitles; the native itself is skipped). */
  targets: LanguageConfig[];
  cfg?: ReverseConfig;
  /** CONFIG.quota costs. */
  listCost: number;
  searchCost: number;
  safeSearch: "strict" | "moderate";
}

const utcDay = (d: Date) => d.toISOString().slice(0, 10);

/** One run; returns its stats. Never throws for a single video's failure; BudgetExceeded ends the run early. */
export async function runReverseJob(ports: ReverseJobPorts, input: ReverseJobInput): Promise<Record<string, number | string | boolean>> {
  const cfg = input.cfg ?? (REVERSE_CONFIG as unknown as ReverseConfig);
  const stats: Record<string, number | string | boolean> = {
    units: 0, charts: 0, searches: 0, admitted: 0, stored: 0, rejected: 0,
    subtitleWork: 0, cachedTranscripts: 0, transcripts: 0, noCaptions: 0, transcriptCapReached: false,
    subtitled: 0, subtitleFailures: 0, subtitleWriteErrors: 0, llmCalls: 0, llmErrors: 0, budgetStop: false,
  };
  let units = 0, ytCalls = 0, allowance = 0;
  try {
    allowance = Math.max(0, await ports.youtubeAllowance());
  } catch (e) {
    console.error(`reverse: allowance read failed: ${e instanceof Error ? e.message : String(e)}`);
  }
  const spend = (n: number) => {
    if (units + n > allowance) return false;
    units += n;
    ytCalls++;
    return true;
  };

  for (const native of input.natives) {
    if (ports.timeLeft() <= 0) break;
    try {
      await ingest(ports, native, cfg, input, spend, stats);
    } catch (e) {
      console.error(`reverse ingest ${native.code} failed: ${e instanceof Error ? e.message : String(e)}`);
      stats.ingestError = true;
    }
  }
  if (units > 0) await ports.recordYouTube(units, ytCalls);
  stats.units = units;

  let storeMode = false;
  if (ports.storeMode) {
    try {
      storeMode = await ports.storeMode();
    } catch (e) {
      console.error(`reverse: store mode read failed: ${e instanceof Error ? e.message : String(e)}`);
      storeMode = true;
      stats.configError = true;
    }
  }
  if (storeMode) {
    stats.note = "store mode: subtitles paused";
    return stats;
  }
  for (const native of input.natives) {
    if (ports.timeLeft() <= 0 || stats.budgetStop === true) break;
    await subtitles(ports, native, cfg, input, stats);
  }
  return stats;
}

async function ingest(
  ports: ReverseJobPorts, native: ReverseNativeConfig, cfg: ReverseConfig, input: ReverseJobInput,
  spend: (n: number) => boolean, stats: Record<string, number | string | boolean>,
): Promise<void> {
  const now = ports.now();
  const nowIso = now.toISOString();
  const room = cfg.newVideosPerDay - await ports.admittedToday(native.code);
  if (room <= 0) return;
  const rejected = await ports.rejectedChannels();
  const found: Array<{ item: YTVideoItem; source: VideoSource; ref: string; topic: FeedTopic | null }> = [];
  const due = async (key: string, region: string, hours: number) => {
    const last = await ports.lastRun(key, region);
    return !last || now.getTime() - Date.parse(last) >= hours * 3_600_000;
  };

  // 1. Charts, region by region.
  for (const region of native.regionCodes) {
    for (const category of native.chartCategoryIds) {
      if (ports.timeLeft() <= 0) break;
      const key = `reverse:${category ?? "all"}`;
      if (!(await due(key, region, cfg.chartIntervalHours))) continue;
      if (!spend(input.listCost)) return finish();
      const r = await ports.chartPage(category, region, cfg.chartPageSize);
      if (!r.ok) {
        console.error(`reverse chart ${region}/${key}: ${r.reason}`);
        if (r.quotaExceeded) return finish();
        continue;
      }
      const items = r.value.items ?? [];
      stats.charts = Number(stats.charts) + 1;
      for (const item of items) found.push({ item, source: "chart", ref: `reverse:${region}:${category ?? "all"}`, topic: null });
      await ports.markRun(key, region, items.length);
    }
  }

  // 2. Searches: the due ones, in order, at most `searchesPerRun` (100 units each, plus details).
  let searched = 0;
  for (const [index, search] of native.searches.entries()) {
    if (searched >= cfg.searchesPerRun || ports.timeLeft() <= 0) break;
    const region = native.regionCodes[index % Math.max(1, native.regionCodes.length)];
    const key = `reverse-search:${index}`;
    if (!region || !(await due(key, region, cfg.searchIntervalHours))) continue;
    if (!spend(input.searchCost)) break;
    const r = await ports.searchIds({
      q: search.q, regionCode: region, relevanceLanguage: native.relevanceLanguage, safeSearch: input.safeSearch,
      maxResults: cfg.searchPageSize, videoDuration: "short",
    });
    searched++;
    if (!r.ok) {
      console.error(`reverse search ${key}: ${r.reason}`);
      if (r.quotaExceeded) break;
      continue;
    }
    stats.searches = Number(stats.searches) + 1;
    await ports.markRun(key, region, r.value.length);
    const known = await ports.knownIds(r.value);
    for (const batch of batches(r.value.filter((id) => !known.has(id)))) {
      if (!spend(input.listCost)) break;
      const d = await ports.videosByIds(batch);
      if (!d.ok) continue;
      for (const item of d.value.items ?? []) found.push({ item, source: "search_bank", ref: `reverse-search:${index}`, topic: search.topic as FeedTopic });
    }
  }
  return finish();

  async function finish(): Promise<void> {
    const ids = [...new Set(found.map((f) => f.item.id).filter(isValidVideoId))];
    const known = await ports.knownIds(ids);
    const rows: VideoRow[] = [];
    const taken = new Set<string>();
    for (const f of found) {
      const id = f.item.id;
      if (!id || known.has(id) || taken.has(id)) continue;
      const ctx = reverseAdmitContext(native, f.source, f.ref, f.topic, rejected, nowIso, cfg);
      const a = admitReverse(f.item, ctx, native, cfg);
      if (!a.ok) {
        stats.rejected = Number(stats.rejected) + 1;
        continue;
      }
      taken.add(id);
      rows.push(a.row);
      if (rows.length >= room) break;
    }
    stats.admitted = Number(stats.admitted) + rows.length;
    if (rows.length > 0) stats.stored = Number(stats.stored) + await ports.storeReverse(rows);
    found.length = 0;
  }
}

async function subtitles(
  ports: ReverseJobPorts, native: ReverseNativeConfig, cfg: ReverseConfig, input: ReverseJobInput,
  stats: Record<string, number | string | boolean>,
): Promise<void> {
  const targets = input.targets.filter((t) => t.code !== native.code);
  if (targets.length === 0) return;
  const variants = [...cfg.subtitles.variants];
  const work = await ports.work({
    native: native.code, targets: targets.map((t) => t.code), variants, retryDays: cfg.subtitles.failedRetryDays,
    limit: cfg.subtitles.videosPerRun * targets.length * variants.length * 3,
  });
  stats.subtitleWork = Number(stats.subtitleWork) + work.length;
  if (!work.length) return;
  if (!ports.llm) {
    stats.note = "no LLM key: subtitles wait";
    stats.missingLlm = true;
    return;
  }
  const byVideo = new Map<string, WorkRow[]>();
  for (const w of work) byVideo.set(w.video_id, [...(byVideo.get(w.video_id) ?? []), w]);
  const day = utcDay(ports.now());
  let videos = 0, transcripts = 0;
  for (const [videoId, rows] of byVideo) {
    if (videos >= cfg.subtitles.videosPerRun || ports.timeLeft() <= 0) break;
    let lines: StoredSegment[] | null = null;
    if (rows[0].transcript_status === "native") {
      lines = await ports.nativeCaptions(videoId, native.code);
      if (lines) stats.cachedTranscripts = Number(stats.cachedTranscripts) + 1;
    }
    if (!lines) {
      // The queue is newest first. A pending video must not block later work with a stored transcript.
      if (!ports.fetchTranscript) {
        stats.missingTranscriptProvider = true;
        continue;
      }
      if (transcripts >= cfg.subtitles.transcriptsPerRun || stats.transcriptCapReached) continue;
      if (ports.supadataDailyCredits <= 0 || !(await ports.consume("supadata_credits", day, ports.supadataDailyCredits))) {
        stats.transcriptCapReached = true;
        continue;
      }
      transcripts++;
      const outcome = await ports.fetchTranscript(videoId, native.code);
      await ports.recordSupadata(outcome.credits, 1);
      await ports.saveTranscript(videoId, native.code, outcome);
      stats.transcripts = Number(stats.transcripts) + 1;
      if (outcome.kind !== "segments") {
        stats.noCaptions = Number(stats.noCaptions) + 1;
        continue;
      }
      lines = toStored(outcome.segments);
    }
    videos++;
    const prepared = prepareLines(lines, cfg.subtitles);
    const nowIso = ports.now().toISOString();
    const write = (w: WorkRow, ok: boolean, segments: StoredSegment[], dropped: number, calls: number, reason: string | null): AiSubtitleWrite => ({
      video_id: videoId, lang: w.lang, variant: w.variant, native_lang: native.code, status: ok ? "ready" : "failed",
      segments, lines_total: prepared?.length ?? lines!.length, lines_dropped: dropped, llm_calls: calls, reason, updated_at: nowIso,
    });
    if (!prepared) {
      for (const w of rows) await persist(write(w, false, [], 0, 0, "lines_out_of_range"));
      continue;
    }
    // SQL sorts variant names alphabetically. Make simple first because both levels can use it.
    rows.sort((a, b) => variants.indexOf(a.variant) - variants.indexOf(b.variant));
    const counted = new Set<string>();
    for (const w of rows) {
      if (ports.timeLeft() <= 0) return;
      const target = targets.find((t) => t.code === w.lang);
      if (!target) continue;
      if (!counted.has(w.lang)) {
        if (cfg.subtitles.videosPerDay <= 0 ||
            !(await ports.consume(`reverse_subtitles:${w.lang}`, day, cfg.subtitles.videosPerDay))) {
          stats.subtitleCapReached = true;
          continue;
        }
        counted.add(w.lang);
      }
      try {
        const out = await makeSubtitles(ports.llm, {
          videoId, nativeName: native.displayName, targetName: target.displayName, variant: w.variant, lines: prepared,
        }, cfg.subtitles);
        stats.llmCalls = Number(stats.llmCalls) + out.calls;
        if (out.ok) {
          await persist(write(w, true, out.segments, out.dropped, out.calls, null));
        } else {
          await persist(write(w, false, [], prepared.length, out.calls, out.reason));
        }
      } catch (e) {
        if (e instanceof BudgetExceeded) {
          stats.budgetStop = true;
          return;
        }
        // A transport failure is not the video's fault: nothing is stored, a later run tries again.
        console.error(`reverse subtitles ${videoId}/${w.lang}/${w.variant}: ${e instanceof Error ? e.message : String(e)}`);
        stats.llmErrors = Number(stats.llmErrors) + 1;
      }
    }
  }

  async function persist(row: AiSubtitleWrite): Promise<void> {
    try {
      await ports.saveSubtitles(row);
      const key = row.status === "ready" ? "subtitled" : "subtitleFailures";
      stats[key] = Number(stats[key]) + 1;
    } catch (e) {
      console.error("reverse subtitle write failed", row.video_id, row.lang, row.variant, e instanceof Error ? e.message : String(e));
      stats.subtitleWriteErrors = Number(stats.subtitleWriteErrors) + 1;
    }
  }
}
