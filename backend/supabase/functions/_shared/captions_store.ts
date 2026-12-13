// captions_store.ts — the shared captions' real dependencies (Deno only; not imported by the unit tests).
//
//   • captionsDeps(): wires the `captions` function (captions.ts) to `videos`, `video_captions`
//     (migration 0025), the daily counters (`consume_daily_counter`, 0011; the shared Supadata day
//     `supadata_credits` included), the Supadata ledger
//     (`record_quota_usage`, 0002) and enrich's own Supadata client (supadata.ts).
//   • storeEnrichCaptions(): the one call enrich makes after it fetched a native transcript, so
//     the segments it already paid for are kept and served to everyone. Never throws.

import { rowFor } from "./captions.ts";
import type { CaptionRow, CaptionsDeps, PoolVideo } from "./captions.ts";
import { capFrom } from "./proxy.ts";
import { adminClient, config, isScheduler, recordSpend } from "./runtime.ts";
import type { Db } from "./runtime.ts";
import { fetchNativeTranscript } from "./supadata.ts";
import type { TranscriptSegment } from "./types.ts";
import type { AiSubtitleRow, ReversePoolVideo } from "./reverse_captions.ts";
import { storeModeCaptionsGuard } from "./remote_config_store.ts";

/** Upserts a `video_captions` row; logs and swallows a failure (the cache is an optimisation). */
async function upsertRow(db: Db, row: CaptionRow): Promise<void> {
  const { error } = await db.from("video_captions").upsert(row, { onConflict: "video_id,lang" });
  if (error) console.error(`video_captions upsert ${row.video_id}/${row.lang} failed: ${error.message}`);
}

/**
 * Enrich hook: keep the native transcript enrich just fetched for a pool video. `trackLang` is
 * the track's reported language (Supadata's `lang`, e.g. "fr-CA"); `language` is the pool's.
 */
export async function storeEnrichCaptions(
  db: Db, videoId: string, language: string, trackLang: string, segments: TranscriptSegment[], now: Date = new Date(),
): Promise<void> {
  try {
    const row = rowFor(videoId, language, { kind: "segments", segments, lang: trackLang, credits: 0 }, now, config());
    if (row) await upsertRow(db, row);
  } catch (e) {
    console.error(`storeEnrichCaptions ${videoId} failed: ${e instanceof Error ? e.message : String(e)}`);
  }
}

export function captionsDeps(): CaptionsDeps {
  const db = adminClient();
  const cfg = config();
  // The service role bypasses RLS. Check eligibility before either caption cache is read.
  const publicVideo = (id: string) => db.from("videos")
    .select("id, language, pool_status, transcript_status, pool_role")
    .eq("id", id).eq("privacy_status", "public").eq("is_embeddable", true)
    .eq("is_age_restricted", false).not("made_for_kids", "is", true).or("region_allowed.is.null,region_allowed.neq.{}")
    .lte("metadata_refreshed_at", new Date().toISOString())
    .gt("metadata_refreshed_at", new Date(Date.now() - cfg.refresh.metadataHardLimitDays * 86_400_000).toISOString());
  const key = Deno.env.get("SUPADATA_API_KEY")?.trim();
  return {
    cfg,
    async pool(videoId) {
      const { data, error } = await publicVideo(videoId).eq("pool_role", "target").maybeSingle();
      if (error) throw new Error(`videos read failed: ${error.message}`);
      return (data as PoolVideo | null) ?? null;
    },
    async cached(videoId, lang) {
      const { data, error } = await db.from("video_captions")
        .select("video_id, lang, segments, source, track_lang, fetched_at, expires_at")
        .eq("video_id", videoId).eq("lang", lang).maybeSingle();
      if (error) throw new Error(`video_captions read failed: ${error.message}`);
      return (data as CaptionRow | null) ?? null;
    },
    store: (row) => upsertRow(db, row),
    async consume(kind, day, cap) {
      const { data, error } = await db.rpc("consume_daily_counter", { p_kind: kind, p_day: day, p_cap: cap });
      if (error) throw new Error(`consume_daily_counter failed: ${error.message}`);
      return data === true;
    },
    fetchTranscript: key
      ? (videoId, lang) => fetchNativeTranscript({ key, timeoutMs: cfg.captions.requestTimeoutMs }, videoId, lang)
      : null,
    // Wave 4's shared Supadata day (with transcript-proxy and the lessons), and its secret override.
    supadataDailyCredits: capFrom({ secret: (name) => Deno.env.get(name) }, cfg.security.proxyCapSecrets.supadataCredits,
      cfg.proxy.transcript.globalDailyCredits),
    async recordSpend(day, credits, calls) {
      try {
        await recordSpend(db, day, "supadata", { captions: credits }, { captions: calls });
      } catch (e) {
        console.error(`captions ledger write failed: ${e instanceof Error ? e.message : String(e)}`);
      }
    },
    trusted: (req) => isScheduler(req),
    now: () => new Date(),
    // FE-19 store mode (migration 0032): `store_mode_allows_captions`.
    allowsCaptions: storeModeCaptionsGuard(db).allowsCaptions,
    // Wave 5 (reverse videos): the reverse pool row and its AI subtitles (migration 0030).
    reverse: {
      async pool(videoId) {
        const { data, error } = await publicVideo(videoId).eq("pool_role", "reverse").eq("pool_status", "ready").maybeSingle();
        if (error) throw new Error(`videos read failed: ${error.message}`);
        return (data as ReversePoolVideo | null) ?? null;
      },
      async subtitles(videoId, lang) {
        const { data, error } = await db.from("video_ai_subtitles").select("video_id, lang, variant, status, segments")
          .eq("video_id", videoId).eq("lang", lang)
          .gt("updated_at", new Date(Date.now() - cfg.refresh.metadataHardLimitDays * 86_400_000).toISOString())
          .lte("updated_at", new Date().toISOString());
        if (error) throw new Error(`video_ai_subtitles read failed: ${error.message}`);
        return (data ?? []) as AiSubtitleRow[];
      },
    },
  };
}
