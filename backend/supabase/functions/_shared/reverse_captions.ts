// reverse_captions.ts — wave 5, reverse videos: the `captions` function's AI-subtitle answer (pure).
//
// GET /captions?videoId=&lang=<target>&variant=simple|natural serves the checked target-language
// subtitles of a REVERSE pool video (`video_ai_subtitles`, migration 0030; made once per video by the
// `reverse` job, `reverse_subtitles.ts`). Nothing is generated here and nothing is fetched: a version
// that is not ready yet answers "none" and the app drops the card (a reverse video never plays without
// its target subtitles). A `natural` request falls back to a ready `simple` version (easier, never
// harder); `simple` never falls back. Lines carry their own timings, as any caption does.
//
// Answers (always JSON; the caller already applied the per-IP request limit):
//   200 {status:"ok", videoId, lang, trackLang: lang, source:"ai", variant, label, segments:[{id,text,start,duration}]}
//   200 {status:"none", videoId, lang, source:"ai", variant, segments:[]}     not subtitled (yet) in this language
//   400 bad variant · 404 {status:"not_in_pool"} (not a reverse video, or its audio is this language) · 503 unavailable

import { REVERSE_CONFIG } from "./config.ts";
import type { StoredSegment } from "./captions.ts";

/** The `videos` columns the reverse check reads. */
export interface ReversePoolVideo {
  id: string;
  /** The native language of its audio. */
  language: string;
  pool_role: string | null;
}

/** One `video_ai_subtitles` row. */
export interface AiSubtitleRow {
  video_id: string;
  lang: string;
  variant: string;
  status: string;
  segments: StoredSegment[];
}

export interface ReverseCaptionsDeps {
  /** The reverse-relevant pool row of a video, or null. Throws when the read fails. */
  pool(videoId: string): Promise<ReversePoolVideo | null>;
  /** The AI subtitle rows of a video in one target language (any variant). Throws when the read fails. */
  subtitles(videoId: string, lang: string): Promise<AiSubtitleRow[]>;
}

/** The variant order a request is served from: itself, then (natural only) the simple version. */
export function servedVariants(variant: string, variants: readonly string[] = REVERSE_CONFIG.subtitles.variants): string[] {
  if (!variants.includes(variant)) return [];
  const simplest = variants[0];
  return variant === simplest ? [variant] : [variant, simplest];
}

/** A ready row must contain usable timed lines, even when read from an older cache. */
function usableTrack(row: AiSubtitleRow): boolean {
  return row.status === "ready" && Array.isArray(row.segments) && row.segments.length > 0 &&
    row.segments.every((s) => s && typeof s.text === "string" && /\p{L}/u.test(s.text) &&
      Number.isFinite(s.start) && s.start >= 0 && Number.isFinite(s.dur) && s.dur > 0);
}

/** The ready row to serve, or null. */
export function pickSubtitles(rows: readonly AiSubtitleRow[], variant: string, variants: readonly string[] = REVERSE_CONFIG.subtitles.variants): AiSubtitleRow | null {
  for (const v of servedVariants(variant, variants)) {
    const row = rows.find((r) => r.variant === v && usableTrack(r));
    if (row) return row;
  }
  return null;
}

/** The wire body of a served row (the app's TranscriptSegment shape, seconds). */
export function aiSubtitlesBody(videoId: string, lang: string, requested: string, row: AiSubtitleRow | null): Record<string, unknown> {
  if (!row) return { status: "none", videoId, lang, trackLang: null, source: "ai", variant: requested, segments: [] };
  return {
    status: "ok",
    videoId,
    lang,
    trackLang: lang,
    source: "ai",
    variant: row.variant,
    label: REVERSE_CONFIG.subtitles.label,
    segments: row.segments.map((s, i) => ({ id: `ai-${videoId}-${row.variant}-${i}`, text: s.text, start: s.start, duration: s.dur })),
  };
}

/**
 * The status and body for a reverse-subtitle request. `lang` is an already-resolved target language.
 * A video whose audio IS the requested language is not a reverse video for it (404).
 */
export async function reverseCaptions(
  deps: ReverseCaptionsDeps, videoId: string, lang: string, variant: string,
): Promise<{ status: number; body: Record<string, unknown> }> {
  if (servedVariants(variant).length === 0) {
    return { status: 400, body: { error: `variant must be one of ${REVERSE_CONFIG.subtitles.variants.join("/")}` } };
  }
  try {
    const video = await deps.pool(videoId);
    if (!video || video.id !== videoId || video.pool_role !== "reverse" || video.language === lang) {
      return { status: 404, body: { status: "not_in_pool" } };
    }
    const rows = await deps.subtitles(videoId, lang);
    const row = pickSubtitles(rows.filter((r) => r.video_id === videoId && r.lang === lang), variant);
    return { status: 200, body: aiSubtitlesBody(videoId, lang, variant, row) };
  } catch (e) {
    console.error(`captions (reverse): read failed: ${e instanceof Error ? e.message : String(e)}`);
    return { status: 503, body: { status: "unavailable" } };
  }
}
