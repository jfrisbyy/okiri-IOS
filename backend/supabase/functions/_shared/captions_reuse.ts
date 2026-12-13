// captions_reuse.ts — wave 5 (source pages: "the paid work runs only the first time a video is played, then
// is shared"). The first play of a page video asks `captions` for its native captions, which fetches them
// ONCE (1 Supadata credit) and stores them in `video_captions` (migration 0025). Enrich then reads that row
// instead of paying for the same transcript again (pure: no Deno or npm imports, so the unit tests import it).

import { type CaptionRow, remainingLifetime } from "./captions.ts";
import { CONFIG } from "./config.ts";
import type { TranscriptOutcome } from "./supadata.ts";

/**
 * The stored captions of a pool video as a transcript outcome that cost nothing, or null when enrich must
 * fetch: no row, an expired row, or a row that is not an answer (`unavailable` is retried by enrich's own rules).
 */
export function storedTranscript(row: CaptionRow | null, now: Date): TranscriptOutcome | null {
  if (!row || remainingLifetime(row, CONFIG, now) <= 0) return null;
  if (row.expires_at !== null && !(Date.parse(row.expires_at) > now.getTime())) return null;
  if (row.source === "native") {
    const segments = row.segments.filter((s) => s.text.trim() !== "").map((s) => ({ text: s.text, start: s.start, duration: s.dur }));
    return segments.length > 0 ? { kind: "segments", segments, lang: row.track_lang ?? row.lang, credits: 0 } : null;
  }
  if (row.source === "none") return { kind: "none", availableLangs: [], credits: 0 };
  return null;
}
