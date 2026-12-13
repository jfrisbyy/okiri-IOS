// enrich — transcripts, clip windows and difficulty for shortlisted videos
// (pg_cron, every 10 minutes; see migration 0005).
//
// For each due candidate (curated channels first, then French audio, then the
// newest), within the Supadata daily cap and a wall-clock budget:
//   • fetch native French captions from Supadata (supadata.ts);
//   • clips: choose the window with the ClipFinder port (clip_finder.ts);
//   • rate the speech the learner will hear — the clip's window, or a Short's
//     whole transcript — with the difficulty heuristic (difficulty.ts);
//   • FE-5: profile the words of the speech the learner will hear (the played
//     window, or a Short's whole transcript) against the language's lexicon:
//     lemma ids, counts, bands and the form map (lemmatise.ts); difficulty's
//     rarity then reads lemma bands. Without a loaded lexicon nothing changes;
//   • mark the video 'ready'.
// After the queue, when a new lexicon version is loaded, ready items with a
// native transcript and an older (or no) profile are re-profiled within the
// same Supadata cap (lexicon_backfill_queue, migration 0010).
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
import { errorMessage } from "../_shared/run_log.ts";
import type { Db } from "../_shared/runtime.ts";
import { fetchNativeTranscript } from "../_shared/supadata.ts";
import type { SupadataClient } from "../_shared/supadata.ts";
import type { ClipMethod, ClipWindow, DifficultyEstimate, TranscriptSegment } from "../_shared/types.ts";
import { jobLanguageOrThrow } from "../_shared/languages.ts";
import type { LanguageConfig } from "../_shared/config.ts";
// FE-4: topic tagging hook (item_topics, migration 0009).
import { configuredTopicClassifier, transcriptHead } from "../_shared/topic_classifier.ts";
import { runTopicTagging } from "../_shared/topic_store.ts";
import { TOPIC_TREE } from "../_shared/topics.ts";
// FE-5: the server lexicon and per-item lexical profiles (migration 0010).
import { languagePlugin } from "../_shared/lang/index.ts";
import type { LanguagePlugin } from "../_shared/lang/index.ts";
import { profileColumns, rareShareOf, segmentsLookupForms, segmentsProfile } from "../_shared/lemmatise.ts";
import type { LexicalProfile } from "../_shared/lemmatise.ts";
import { LexiconCache, lexiconReady } from "../_shared/lexicon_store.ts";
import type { RarityInput } from "../_shared/difficulty.ts";
import { seedTranscriptCache } from "../_shared/transcript_cache_seed.ts";
import type { TranscriptCacheWriter } from "../_shared/transcript_cache_seed.ts";
// Shared captions: keep the native segments enrich paid for, served to everyone (migration 0025).
import { storeEnrichCaptions } from "../_shared/captions_store.ts";
import { storedTranscript } from "../_shared/captions_reuse.ts";
import type { CaptionRow } from "../_shared/captions.ts";
// Engine v3 item 2: content-derived priors (migration 0072).
import { refreshItemPriors, snapshotItemFeatures } from "../_shared/item_prior_store.ts";
// Engine v3 item 8: the live topic classifier (owner decision D4), metered like every backend LLM call.
import { ENGINE_V3_CONFIG } from "../_shared/config.ts";
import { meteredLlm } from "../_shared/originals_runtime.ts";
import { storeModeCaptionsGuard } from "../_shared/remote_config_store.ts";
import { taggingSetup, tagFirstIds } from "../_shared/topic_classifier.ts";

// FE-21: `?language=<code>` picks the target language (pg_cron sends none: the default);
// an unconfigured language throws inside the job, which records the error and does nothing.
// Engine v3 item 8: `?tagFirst=<id>,<id>,…` tags those pool videos before the rest of the queue (for scoring a golden set).
Deno.serve((req) =>
  preflight(req) ?? runScheduled(req, "enrich", () =>
    enrich(jobLanguageOrThrow(req.url, config()), { tagFirst: tagFirstIds(new URL(req.url).searchParams.get("tagFirst")) }))
);

interface QueuedVideo {
  id: string;
  kind: "short" | "clip";
  duration_seconds: number;
  requires_target_transcript: boolean;
  transcript_attempts: number;
}

async function enrich(lang: LanguageConfig, opts: { tagFirst: string[] } = { tagFirst: [] }): Promise<Record<string, unknown>> {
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
  const topicHeads = new Map<string, string>(); // FE-4: transcript heads for the topic classifier

  try {
    // Engine v3 item 2: priors for the videos that are due (content only; needs no transcript and no key).
    const priors = await refreshItemPriors(db, lang.code, cfg, timeLeft);
    stats.priorsDue = priors.due;
    stats.priorsStored = priors.stored;
    if (priors.error) stats.priorsError = priors.error.slice(0, 200);
    // Engine v3 item 1 (0071): feature snapshots that outlive the 30-day item row.
    const snapshots = await snapshotItemFeatures(db, lang.code);
    stats.featureSnapshots = snapshots.stored;
    if (snapshots.error) stats.featureSnapshotsError = snapshots.error.slice(0, 200);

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
    // M1 (security audit): every kind counts (transcript-proxy books `proxy`, the lessons' checks `lessons`).
    const spentCredits = Object.values(await spentToday(db, day, "supadata")).reduce((a, n) => a + Math.max(0, Number(n) || 0), 0);
    let creditsLeft = cfg.enrich.dailyTranscriptCap - spentCredits;
    stats.creditsLeftAtStart = creditsLeft;
    if (creditsLeft <= 0) return stats;

    // FE-5: the lexicon, when the language's configured version is loaded; else the legacy list or the proxy.
    const lex = await lexContext(db, lang, cfg);
    const hasFrequencyList = !lex && await frequencyListLoaded(db, lang.code);
    const { data: queue, error } = await db.rpc("enrich_queue", {
      p_limit: cfg.enrich.maxVideosPerRun,
      p_include_shorts: cfg.enrich.enrichShorts,
    });
    if (error) throw new Error(`enrich_queue failed: ${error.message}`);

    for (const v of (queue ?? []) as QueuedVideo[]) {
      // A French-variant retry can cost a second credit.
      if (timeLeft() <= 0 || creditsLeft < 2) { status = "partial"; break; }
      // Wave 5 (source pages): captions already fetched on a first play are read, never paid for twice.
      const cached = await storedCaptions(db, v.id, lang.code);
      const outcome = cached ?? await fetchNativeTranscript(client, v.id, lang.code);
      credits += outcome.credits;
      creditsLeft -= outcome.credits;
      stats.processed = Number(stats.processed) + 1;
      const checkedAt = new Date().toISOString();

      switch (outcome.kind) {
        case "segments": {
          const rankOf = hasFrequencyList ? await frequencyRanks(db, lang.code, outcome.segments) : undefined;
          const result = await analyse(v, outcome.segments, rankOf, cfg, lex);
          topicHeads.set(v.id, transcriptHead(outcome.segments, cfg.topics.classifierTranscriptWords)); // FE-4
          // Reprocessing a first-play cache hit is not a fresh fetch. Rewriting either
          // store here would grant an additional 30 days to the original transcript.
          if (!cached) {
            const fetchedAt = new Date(checkedAt);
            await seedTranscriptCache(cacheWriter(db), v.id, lang.code, outcome.segments, outcome.lang, fetchedAt);
            await storeEnrichCaptions(db, v.id, lang.code, outcome.lang, outcome.segments, fetchedAt);
          }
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
            ...(result.profile && lex ? profileColumns(result.profile, lex.version) : {}),
          });
          stats.ready = Number(stats.ready) + 1;
          if (result.profile) stats.lexProfiled = Number(stats.lexProfiled ?? 0) + 1;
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

    // FE-5: re-profile ready items after a new lexicon version, inside the same cap and budget.
    if (lex && status !== "error" && !stopRun && timeLeft() > 0 && creditsLeft >= 2) {
      const backfill = await backfillProfiles(db, client, timeLeft, creditsLeft, lang, cfg, lex);
      credits += backfill.credits;
      creditsLeft -= backfill.credits;
      stats.processed = Number(stats.processed) + backfill.processed;
      stats.lexBackfilled = backfill.profiled;
      if (backfill.removed) stats.removed = Number(stats.removed) + backfill.removed;
      if (backfill.partial) status = "partial";
    }
  } catch (e) {
    // R3: a run that throws closes its row as 'error', the message in stats.
    status = "error";
    stats.error = errorMessage(e);
    throw e;
  } finally {
    stats.credits = credits;
    await recordSpend(db, day, "supadata", { transcript: credits }, { transcript: Number(stats.processed) });
    // FE-4: tag topics (runs with or without a Supadata key; never fails the run).
    try {
      // Engine v3 item 8: with a live classifier the pool is re-tagged at the tagger's version, within its daily cap;
      // without one (switched off, or no key) the settings and the tags are FE-4's, unchanged.
      const classifier = configuredTopicClassifier((name) => Deno.env.get(name), () => meteredLlm(db, () => new Date()).llm);
      const setup = taggingSetup(cfg.topics, classifier !== null);
      stats.topics = JSON.stringify(await runTopicTagging(db, {
        tree: TOPIC_TREE, lang, cfg: setup.cfg, day, heads: topicHeads, timeLeft: deadline(setup.timeBudgetMs),
        classifier,
        preferIds: opts.tagFirst,
        // Store mode: a third-party video's transcript is not read (title and description only).
        allowsTranscript: (videoId) => storeModeCaptionsGuard(db).allowsCaptions(videoId),
        classifierLeads: setup.classifierLeads,
        maxConsecutiveFailures: ENGINE_V3_CONFIG.tagger.maxConsecutiveFailures,
        waitForClassifier: classifier !== null,
      }));
    } catch (e) {
      stats.topics = `error: ${e instanceof Error ? e.message : String(e)}`;
    }
    await finishRun(db, runId, status, stats);
  }
  return stats;
}

/** The shared transcript cache (migration 0020), written through the service-role client. */
function cacheWriter(db: Db): TranscriptCacheWriter {
  return {
    async upsertTranscriptCache(row) {
      const { error } = await db.from("transcript_cache").upsert(row, { onConflict: "endpoint,video_id,lang" });
      if (error) throw new Error(error.message);
    },
  };
}

/** FE-5: a language's loaded lexicon, as enrich uses it. */
interface LexContext {
  cache: LexiconCache;
  plugin: LanguagePlugin;
  version: number;
  bandEdges: readonly number[];
}

async function lexContext(db: Db, lang: LanguageConfig, cfg: ReturnType<typeof config>): Promise<LexContext | null> {
  if (lang.lexiconVersion === null || !(await lexiconReady(db, lang))) return null;
  return {
    cache: new LexiconCache(db, lang.code, cfg.lexicon.lookupBatchSize),
    plugin: languagePlugin(lang.code),
    version: lang.lexiconVersion,
    bandEdges: lang.bandEdges,
  };
}

/**
 * The lexical profile of some segments (their forms are fetched first), or null when the lookup
 * fails: a lexicon outage costs the item its profile (a later backfill adds it), never the run.
 */
async function profileOf(lex: LexContext, segments: TranscriptSegment[], cfg: ReturnType<typeof config>): Promise<LexicalProfile | null> {
  try {
    await lex.cache.ensure(segmentsLookupForms(segments, lex.plugin));
  } catch (e) {
    console.error(`lexical profile skipped: ${e instanceof Error ? e.message : "lookup failed"}`);
    return null;
  }
  return segmentsProfile(segments, lex.cache, { plugin: lex.plugin, cfg: cfg.lexicon });
}

/** Difficulty's rarity input: the profile's band-based rare share when there is a profile, else the legacy ranks. */
function rarityFor(profile: LexicalProfile | null, rankOf: RarityInput | undefined, lex: LexContext | null, cfg: ReturnType<typeof config>): RarityInput | undefined {
  if (!profile || !lex) return rankOf;
  return { lexiconRareShare: rareShareOf(profile, cfg.difficulty.rareRankThreshold, lex.bandEdges) };
}

/**
 * The window, its method, the difficulty of the speech inside it and (FE-5) its lexical profile.
 * `fixed` keeps an already-served window (the backfill re-profiles, it does not re-cut).
 */
async function analyse(
  v: Pick<QueuedVideo, "kind" | "duration_seconds">,
  segments: TranscriptSegment[],
  rankOf: RarityInput | undefined,
  cfg: ReturnType<typeof config>,
  lex: LexContext | null,
  fixed?: { window: ClipWindow | null; method: ClipMethod | null },
): Promise<{ window: ClipWindow | null; method: ClipMethod | null; difficulty: DifficultyEstimate; profile: LexicalProfile | null }> {
  let window: ClipWindow | null = null;
  let method: ClipMethod | null = null;
  if (fixed) {
    ({ window, method } = fixed);
  } else if (v.kind !== "short") {
    const choice = choose(segments, v.duration_seconds, cfg.clip);
    ({ window, method } = choice);
  }
  // The speech the learner hears: the played window of a clip, or the whole Short.
  const played = v.kind === "short" || !window ? segments : segmentsInWindow(segments, window.start, window.end);
  const profile = lex ? await profileOf(lex, played, cfg) : null;
  let difficulty = estimateDifficulty(played, rarityFor(profile, rankOf, lex, cfg), cfg.difficulty);
  // Too little speech inside the window to judge (e.g. the fallback window): rate the whole video.
  if (difficulty.band === null && played !== segments) {
    const whole = lex ? await profileOf(lex, segments, cfg) : null;
    difficulty = estimateDifficulty(segments, rarityFor(whole, rankOf, lex, cfg), cfg.difficulty);
  }
  return { window, method, difficulty, profile };
}

/** A ready item due a new profile (lexicon_backfill_queue). */
interface BackfillVideo {
  id: string;
  kind: "short" | "clip";
  duration_seconds: number;
  clip_start: number | null;
  clip_end: number | null;
  clip_method: ClipMethod | null;
}

/**
 * FE-5 backfill: re-fetch the native transcript of ready items whose profile predates the
 * loaded lexicon (or that have none), and store a profile for the window already served.
 * Every attempt is stamped (`lexicon_backfill_at`), so an item without a usable transcript
 * waits CONFIG.lexicon.backfillRetryDays before it is tried again.
 */
async function backfillProfiles(
  db: Db, client: SupadataClient, timeLeft: () => number, creditsLeft: number,
  lang: LanguageConfig, cfg: ReturnType<typeof config>, lex: LexContext,
): Promise<{ processed: number; profiled: number; removed: number; credits: number; partial: boolean }> {
  const out = { processed: 0, profiled: 0, removed: 0, credits: 0, partial: false };
  const { data, error } = await db.rpc("lexicon_backfill_queue", {
    p_language: lang.code,
    p_version: lex.version,
    p_limit: cfg.lexicon.backfillPerRun,
    p_include_shorts: cfg.enrich.enrichShorts,
    p_retry_days: cfg.lexicon.backfillRetryDays,
  });
  if (error) {
    console.error(`lexicon_backfill_queue failed: ${error.message}`);
    return out;
  }
  for (const v of (Array.isArray(data) ? data : []) as BackfillVideo[]) {
    if (timeLeft() <= 0 || creditsLeft - out.credits < 2) { out.partial = true; break; }
    const outcome = await fetchNativeTranscript(client, v.id, lang.code);
    out.credits += outcome.credits;
    out.processed++;
    const attemptedAt = new Date().toISOString();
    if (outcome.kind === "segments") {
      const window = v.clip_start !== null && v.clip_end !== null ? { start: v.clip_start, end: v.clip_end } : null;
      const result = await analyse(v, outcome.segments, undefined, cfg, lex, { window, method: v.clip_method });
      await seedTranscriptCache(cacheWriter(db), v.id, lang.code, outcome.segments, outcome.lang, new Date()); // C1
      await storeEnrichCaptions(db, v.id, lang.code, outcome.lang, outcome.segments); // shared captions
      await update(db, v.id, {
        lexicon_backfill_at: attemptedAt,
        ...difficultyColumns(result.difficulty),
        ...(result.profile ? profileColumns(result.profile, lex.version) : {}),
      });
      if (result.profile) out.profiled++;
    } else if (outcome.kind === "gone" || outcome.kind === "restricted") {
      await removeVideo(db, v.id, outcome.kind === "gone" ? "gone" : "not_public");
      out.removed++;
    } else {
      await update(db, v.id, { lexicon_backfill_at: attemptedAt });
      if (outcome.kind === "fatal" || (outcome.kind === "transient" && outcome.reason === "rate_limited")) { out.partial = true; break; }
    }
    await sleep(cfg.enrich.requestSpacingMs);
  }
  return out;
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

/** Wave 5 (source pages): the video's stored native captions as a free outcome, or null (read failures fetch as before). */
async function storedCaptions(db: Db, videoId: string, language: string) {
  const { data, error } = await db.from("video_captions")
    .select("video_id, lang, segments, source, track_lang, fetched_at, expires_at").eq("video_id", videoId).eq("lang", language).maybeSingle();
  if (error) return null;
  return storedTranscript((data as CaptionRow | null) ?? null, new Date());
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
