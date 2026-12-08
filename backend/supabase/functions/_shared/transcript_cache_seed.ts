// transcript_cache_seed.ts — enrich seeds transcript-proxy's shared cache (wave 4 integration).
//
// The security hotfix (C1) gave transcript-proxy a shared `transcript_cache` (migration 0020) and a small
// Supadata day. enrich already pays for every pool video's native target-language captions; writing them
// into the same cache, in the shape the app reads from the proxy (Supadata's reply: `lang`, `content` with
// millisecond `offset`/`duration`, `availableLangs`), means the app's first view of a pool video is a cache
// hit that costs no credit and no per-user allowance.
//
// Pure except `seedTranscriptCache`, which takes the port it writes through. A failure never fails enrich.

import { CONFIG } from "./config.ts";
import type { TranscriptSegment } from "./types.ts";

/** The cache body for these segments: the provider reply the app decodes (TranscriptService.ProviderResponse). */
export function transcriptCacheBody(segments: readonly TranscriptSegment[], replyLang: string): string {
  return JSON.stringify({
    lang: replyLang,
    content: segments.map((s) => ({
      text: s.text,
      offset: Math.max(0, Math.round(s.start * 1000)),
      duration: Math.max(0, Math.round(s.duration * 1000)),
    })),
    availableLangs: [replyLang],
  });
}

/** The cache key's language: what the app asks the proxy for (the language's primary subtag), or null. */
export function transcriptCacheLang(languageCode: string): string | null {
  const primary = languageCode.trim().toLowerCase().split(/[-_]/)[0] ?? "";
  return /^[a-z]{2,3}$/.test(primary) ? primary : null;
}

export interface TranscriptCacheWriter {
  upsertTranscriptCache(row: { endpoint: "transcript"; video_id: string; lang: string; status: 200; body: string; fetched_at: string }): Promise<void>;
}

/** Writes one video's native captions into the shared cache. Returns whether a row was written; never throws. */
export async function seedTranscriptCache(
  writer: TranscriptCacheWriter,
  videoId: string,
  languageCode: string,
  segments: readonly TranscriptSegment[],
  replyLang: string,
  now: Date,
): Promise<boolean> {
  const lang = transcriptCacheLang(languageCode);
  if (!lang || segments.length === 0 || !/^[A-Za-z0-9_-]{11}$/.test(videoId)) return false;
  const body = transcriptCacheBody(segments, replyLang);
  if (body.length > CONFIG.proxy.transcript.maxCachedBytes) return false;
  try {
    await writer.upsertTranscriptCache({ endpoint: "transcript", video_id: videoId, lang, status: 200, body, fetched_at: now.toISOString() });
    return true;
  } catch (e) {
    console.error(`enrich: transcript cache seed failed: ${e instanceof Error ? e.message : String(e)}`);
    return false;
  }
}
