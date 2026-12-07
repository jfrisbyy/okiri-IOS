// enrich — transcripts, clip windows and difficulty for shortlisted videos
// (pg_cron, every 10 minutes; see migration 0005).
//
// For each due candidate (curated channels first, then French audio, then the
// newest), within the Supadata daily cap and a wall-clock budget:
//   • fetch native French captions from Supadata (supadata.ts);
//   • clips: choose the window with the ClipFinder port (clip_finder.ts);
//   • rate the speech the learner will hear — the clip's window, or a Short's
//     whole transcript — with the difficulty heuristic (difficulty.ts);
//   • mark the video 'ready'.
// Outcomes without French captions follow the app's rules: a video whose audio
// is French still plays, from the fallback window, with no estimate; a video
// that was admitted only pending French captions (requires_target_transcript)
// is removed from the pool (FeedModel.prepareClip). A video the provider says
// is gone or restricted is removed. Transient failures retry with backoff.
//
// Secrets: SUPADATA_API_KEY (optional: without it only the time-based
// promotion runs), CLIP_POOL_CRON_SECRET.

import { choose, fallbackWindow } from "../_shared/clip_finder.ts";
import { bandRank, estimateDifficulty, segmentsInWindow, tokens } from "../_shared/difficulty.ts";
import { utcDay } from "../_shared/quota.ts";
import { adminClient, config, deadline, finishRun, preflight, recordSpend, runScheduled, sleep, spentToday, startRun } from "../_shared/runtime.ts";
import type { Db } from "../_shared/runtime.ts";
import { fetchNativeTranscript } from "../_shared/supadata.ts";
import type { SupadataClient } from "../_shared/supadata.ts";
import type { ClipMethod, ClipWindow, DifficultyEstimate, TranscriptSegment } from "../_shared/types.ts";

Deno.serve((req) => preflight(req) ?? runScheduled(req, "enrich", enrich));

interface QueuedVideo {
  id: string;
  kind: "short" | "clip";
  duration_seconds: number;
  requires_target_transcript: boolean;
  transcript_attempts: number;
}

async function enrich(): Promise<Record<string, unknown>> {
  const cfg = config();
  const db = adminClient();
  const now = new Date();
  const day = utcDay(now);
  const timeLeft = deadline(cfg.enrich.runTimeBudgetMs);
  const runId = await startRun(db, "enrich");
  const stats: Record<string, number | string | boolean> = {
    processed: 0, ready: 0, readyNoTranscript: 0, removed: 0, retried: 0, credits: 0, promotedWithoutTranscript: 0,
  };
  let credits = 0;
  let status: "ok" | "partial" | "error" = "ok";
  let stopRun = false;

  try {
    // Shorts are not transcribed when switched off: they are ready as they are.
    if (!cfg.enrich.enrichShorts) {
      const { count } = await db.from("videos")
        .update({ pool_status: "ready", transcript_status: "skipped" }, { count: "exact" })
        .eq("pool_status", "candidate").eq("kind", "short").eq("audio_match", "target");
      stats.shortsSkipped = count ?? 0;
    }
    // French-audio candidates that waited too long are served without a window (the app cuts it on device).
    const promoteBefore = new Date(now.getTime() - cfg.enrich.readyWithoutTranscriptAfterHours * 3_600_000).toISOString();
    const { count: promoted } = await db.from("videos")
      .update({ pool_status: "ready", transcript_status: "skipped" }, { count: "exact" })
      .eq("pool_status", "candidate").eq("requires_target_transcript", false)
      .in("transcript_status", ["pending", "retry"]).lt("fetched_at", promoteBefore);
    stats.promotedWithoutTranscript = promoted ?? 0;

    const key = Deno.env.get("SUPADATA_API_KEY")?.trim();
    if (!key) {
      stats.note = "SUPADATA_API_KEY not set: transcripts skipped";
      status = "partial";
      return stats;
    }
    const client: SupadataClient = { key, timeoutMs: cfg.enrich.requestTimeoutMs };
    const spentCredits = (await spentToday(db, day, "supadata")).transcript ?? 0;
    let creditsLeft = cfg.enrich.dailyTranscriptCap - spentCredits;
    stats.creditsLeftAtStart = creditsLeft;
    if (creditsLeft <= 0) return stats;

    const hasFrequencyList = await frequencyListLoaded(db, cfg.language.code);
    const { data: queue, error } = await db.rpc("enrich_queue", {
      p_limit: cfg.enrich.maxVideosPerRun,
      p_include_shorts: cfg.enrich.enrichShorts,
    });
    if (error) throw new Error(`enrich_queue failed: ${error.message}`);

    for (const v of (queue ?? []) as QueuedVideo[]) {
      // A French-variant retry can cost a second credit.
      if (timeLeft() <= 0 || creditsLeft < 2) { status = "partial"; break; }
      const outcome = await fetchNativeTranscript(client, v.id, cfg.language.code);
      credits += outcome.credits;
      creditsLeft -= outcome.credits;
      stats.processed = Number(stats.processed) + 1;
      const checkedAt = new Date().toISOString();

      switch (outcome.kind) {
        case "segments": {
          const rankOf = hasFrequencyList ? await frequencyRanks(db, cfg.language.code, outcome.segments) : undefined;
          const result = analyse(v, outcome.segments, rankOf, cfg);
          await update(db, v.id, {
            pool_status: "ready",
            requires_target_transcript: false,
            transcript_status: "native",
            transcript_lang: outcome.lang,
            transcript_attempts: v.transcript_attempts + 1,
            transcript_checked_at: checkedAt,
            transcript_error: null,
            ...windowColumns(v, result.window, result.method),
            ...difficultyColumns(result.difficulty),
          });
          stats.ready = Number(stats.ready) + 1;
          break;
        }
        case "none": {
          if (v.requires_target_transcript) {
            await removeVideo(db, v.id, "no_target_transcript");
            stats.removed = Number(stats.removed) + 1;
          } else {
            await update(db, v.id, {
              pool_status: "ready",
              transcript_status: "none",
              transcript_attempts: v.transcript_attempts + 1,
              transcript_checked_at: checkedAt,
              ...windowColumns(v, fallbackWindow(v.duration_seconds, cfg.clip), "fallback"),
            });
            stats.readyNoTranscript = Number(stats.readyNoTranscript) + 1;
          }
          break;
        }
        case "gone":
        case "restricted": {
          await removeVideo(db, v.id, outcome.kind === "gone" ? "gone" : "not_public");
          stats.removed = Number(stats.removed) + 1;
          break;
        }
        case "transient": {
          const attempts = v.transcript_attempts + 1;
          if (attempts >= cfg.enrich.maxAttempts) {
            if (v.requires_target_transcript) {
              await removeVideo(db, v.id, "no_target_transcript");
              stats.removed = Number(stats.removed) + 1;
            } else {
              await update(db, v.id, {
                pool_status: "ready",
                transcript_status: "failed",
                transcript_attempts: attempts,
                transcript_checked_at: checkedAt,
                transcript_error: outcome.reason,
                ...windowColumns(v, fallbackWindow(v.duration_seconds, cfg.clip), "fallback"),
              });
              stats.readyNoTranscript = Number(stats.readyNoTranscript) + 1;
            }
          } else {
            const backoffHours = cfg.enrich.retryBaseHours * 2 ** (attempts - 1);
            await update(db, v.id, {
              transcript_status: "retry",
              transcript_attempts: attempts,
              transcript_checked_at: checkedAt,
              transcript_error: outcome.reason,
              next_transcript_attempt_at: new Date(Date.now() + backoffHours * 3_600_000).toISOString(),
            });
            stats.retried = Number(stats.retried) + 1;
          }
          // Rate limited: stop this run; the next one picks up where it left off.
          if (outcome.reason === "rate_limited") { stopRun = true; status = "partial"; }
          break;
        }
        case "fatal": {
          // A configuration problem (bad key, plan expired): stop, leave the video as it was.
          stats.fatal = outcome.reason;
          status = "error";
          break;
        }
      }
      if (status === "error" || stopRun) break;
      await sleep(cfg.enrich.requestSpacingMs);
    }
  } finally {
    stats.credits = credits;
    await recordSpend(db, day, "supadata", { transcript: credits }, { transcript: Number(stats.processed) });
    await finishRun(db, runId, status, stats);
  }
  return stats;
}

/** The window, its method and the difficulty of the speech inside it. */
function analyse(
  v: QueuedVideo,
  segments: TranscriptSegment[],
  rankOf: ((w: string) => number | undefined) | undefined,
  cfg: ReturnType<typeof config>,
): { window: ClipWindow | null; method: ClipMethod | null; difficulty: DifficultyEstimate } {
  if (v.kind === "short") {
    return { window: null, method: null, difficulty: estimateDifficulty(segments, rankOf, cfg.difficulty) };
  }
  const choice = choose(segments, v.duration_seconds, cfg.clip);
  let difficulty = estimateDifficulty(segmentsInWindow(segments, choice.window.start, choice.window.end), rankOf, cfg.difficulty);
  // Too little speech inside the window to judge (e.g. the fallback window): rate the whole video.
  if (difficulty.band === null) difficulty = estimateDifficulty(segments, rankOf, cfg.difficulty);
  return { window: choice.window, method: choice.method, difficulty };
}

function windowColumns(v: QueuedVideo, window: ClipWindow | null, method: ClipMethod | null) {
  if (v.kind === "short" || !window) return { clip_start: null, clip_end: null, clip_method: null };
  return { clip_start: window.start, clip_end: window.end, clip_method: method };
}

function difficultyColumns(d: DifficultyEstimate) {
  return {
    difficulty_version: d.version,
    transcript_words: d.words,
    words_per_second: d.speechRate,
    mean_sentence_words: d.meanSentenceWords,
    rare_word_share: d.rareShare,
    rarity_proxy: d.rarityProxy,
    difficulty_score: d.score,
    estimated_band: d.band,
    band_rank: d.band ? bandRank(d.band) : null,
  };
}

async function update(db: Db, id: string, columns: Record<string, unknown>): Promise<void> {
  const { error } = await db.from("videos").update(columns).eq("id", id);
  if (error) console.error(`videos update ${id} failed: ${error.message}`);
}

async function removeVideo(db: Db, id: string, reason: string): Promise<void> {
  await db.from("rejected_videos").upsert({ id, reason, source: "enrich", rejected_at: new Date().toISOString() }, { onConflict: "id" });
  const { error } = await db.from("videos").delete().eq("id", id);
  if (error) console.error(`videos delete ${id} failed: ${error.message}`);
}

async function frequencyListLoaded(db: Db, language: string): Promise<boolean> {
  const { data, error } = await db.from("word_frequency").select("word").eq("language", language).limit(1);
  return !error && (data?.length ?? 0) > 0;
}

/** Ranks of the transcript's distinct words, from the owner's frequency list. */
async function frequencyRanks(db: Db, language: string, segments: TranscriptSegment[]): Promise<(w: string) => number | undefined> {
  const words = [...new Set(segments.flatMap((s) => tokens(s.text)))];
  const ranks = new Map<string, number>();
  for (let i = 0; i < words.length; i += 200) {
    const { data, error } = await db.from("word_frequency").select("word, rank").eq("language", language).in("word", words.slice(i, i + 200));
    if (error) throw new Error(`word_frequency read failed: ${error.message}`);
    for (const r of data ?? []) ranks.set(r.word, r.rank);
  }
  return (w) => ranks.get(w);
}
