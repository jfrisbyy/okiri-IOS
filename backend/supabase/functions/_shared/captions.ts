// captions.ts — shared captions for pool videos (pure: no Deno or npm imports, so the unit tests import it).
//
// The problem it solves (docs/captions-for-everyone.md): a learner starts signed out, and the
// app's only caption path (`transcript-proxy`) needs a signed-in user, so a signed-out learner
// saw no captions at all — nothing to tap, nothing to learn. Meanwhile the server already pays
// once per pool video for the native transcript (`enrich`).
//
// So the timed native captions of a POOL video are stored once (`video_captions`, migration
// 0025) and served to every learner with the public project key:
//   • enrich stores the segments whenever it fetches a native transcript (storeEnrichCaptions,
//     captions_store.ts);
//   • GET /captions?videoId=&lang= serves the stored row; when a pool video has none yet (or it
//     expired) it is fetched ONCE from Supadata with enrich's own code (supadata.ts), stored and
//     served — inside a global daily cap (`captions_on_demand`, CONFIG.captions.onDemandDailyCap),
//     the shared Supadata day every on-demand caller draws from (`supadata_credits`, with
//     transcript-proxy and the lessons' clip checks; CaptionsDeps.supadataDailyCredits)
//     and per-IP limits (the owner's backfill, sent with the scheduler secret, skips the per-IP
//     limits only).
// A video id that is not in the pool (`videos` row, served state, same language) is refused:
// this is never a proxy for arbitrary videos.
//
// Answers (always JSON):
//   200 {status:"ok",   videoId, lang, trackLang, source:"native", segments:[{id,text,start,duration}], fetchedAt}
//   200 {status:"none", videoId, lang, source:"none"|"unavailable", segments:[]}   the video has no native captions
//   400 bad request · 404 {status:"not_in_pool"} · 429 {status:"rate_limited"}
//   503 {status:"cap_reached"|"unavailable"}   nothing stored and no fetch possible right now
// Segment times are seconds, as the app's TranscriptSegment (and the backend transcript reply) carries them.

import { CONFIG } from "./config.ts";
import type { Config } from "./config.ts";
import { resolveLanguage } from "./languages.ts";
import { utcDay } from "./quota.ts";
import type { TranscriptOutcome } from "./supadata.ts";
import type { TranscriptSegment } from "./types.ts";
import { reverseCaptions } from "./reverse_captions.ts";
import type { ReverseCaptionsDeps } from "./reverse_captions.ts";
import { storeModeRefusal } from "./remote_config.ts";
import { countryCode, playableIn } from "./availability.ts";
import type { RegionColumns } from "./availability.ts";
import { type ReviewedCueAnalysis, supportsReviewedScript, validReviewedCueAnalysis } from "./script_source_analysis.ts";

/** One stored caption line (`video_captions.segments`), seconds. */
export interface StoredSegment {
  start: number;
  dur: number;
  text: string;
}

const packMediaUses = ["embed", "caption_overlay", "excerpt", "annotation", "return"] as const;
export type PackMediaUse = typeof packMediaUses[number];

export interface PackMediaWindow {
  startMs: number;
  endMs: number;
}

interface MediaParty {
  id: string;
  displayName: string;
}

/** Evidence for one exact item revision. Pool admission and caption cache rows do not supply it. */
export interface PackMediaEvidence {
  itemId: string;
  revision: number;
  editionId: string;
  targetLanguage: string;
  sourceLanguage: string;
  source: { kind: "video" | "news" | "story" | "official"; id: string; canonicalUrl: string; seriesId: string | null };
  creator: MediaParty & { role: "creator" };
  publisher: MediaParty & { role: "publisher" | "outlet" };
  attribution: string;
  review: { status: "approved" | "pending" | "withdrawn"; evidence: string };
  rights: {
    status: "cleared" | "uncleared" | "withdrawn";
    licence: string;
    evidence: string;
    uses: readonly PackMediaUse[];
    storefrontBlocks: readonly string[];
    audiences: readonly string[];
    /** Null declares no expiry for that audience. An absent grant never authorizes a new use. */
    audienceGrants?: Readonly<Record<string, number | null>>;
  };
  asset: { id: string; provider: string; providerId: string; canonicalUrl: string; sha256?: string; window?: PackMediaWindow };
  playback: RegionColumns & {
    status: "verified" | "failed" | "unverified";
    assetId: string;
    providerId: string;
    durationMs: number;
    evidence: string;
  };
}

/** Cue text and bounds are reviewed against the same edition and asset as the item. */
export interface PackCueEvidence {
  id: string;
  itemId: string;
  itemRevision: number;
  revision: number;
  editionId: string;
  assetId: string;
  language: string;
  text: string;
  startMs: number;
  endMs: number;
  evidence: string;
  annotations?: readonly PackCueAnnotation[];
  scriptAnalysis?: ReviewedCueAnalysis;
}

export interface PackCueAnnotation {
  /** Half-open UTF-16 selection in the exact cue text. */
  start: number;
  end: number;
  senseId: string;
  exampleProbeIds: readonly string[];
}

export interface PackMediaRequest {
  targetLanguage: string;
  storefront: string | null;
  playbackCountry: string | null;
  audience: string;
  use: PackMediaUse;
  nowMs?: number;
}

type PackMediaRefusal =
  | "withdrawn" | "unreviewed" | "missing_provenance" | "rights_unverified" | "use_not_permitted" | "audience_not_permitted"
  | "audience_grant_expired" | "storefront_blocked" | "playback_unverified" | "playback_blocked" | "language_mismatch" | "cue_unverified";

export interface PackMediaLocator {
  itemId: string;
  itemRevision: number;
  editionId: string;
  assetId: string;
  providerId: string;
  assetSha256?: string;
  window: PackMediaWindow;
  cueId: string;
  cueRevision: number;
  cueRange: PackMediaWindow;
}

type PackMediaProjection = {
  ok: true;
  media: PackMediaEvidence;
  cue: PackCueEvidence | null;
  locator?: PackMediaLocator;
  annotations?: readonly PackCueAnnotation[];
  scriptAnalysis?: ReviewedCueAnalysis;
} | { ok: false; reason: PackMediaRefusal };

function validBounds({ startMs, endMs }: PackMediaWindow, limit: number): boolean {
  return Number.isSafeInteger(startMs) && Number.isSafeInteger(endMs) && startMs >= 0 && startMs < endMs && endMs <= limit;
}

function validCueAnnotations(cue: PackCueEvidence): boolean {
  if (!cue.annotations?.length) return false;
  const boundaries = new Set([...new Intl.Segmenter(undefined, { granularity: "grapheme" }).segment(cue.text)].map(({ index }) => index));
  boundaries.add(cue.text.length);
  return cue.annotations.every(({ start, end, senseId, exampleProbeIds }) =>
    start < end && boundaries.has(start) && boundaries.has(end) && senseId.trim() !== "" &&
    exampleProbeIds.every((id) => id.trim() !== "")
  );
}

/**
 * Project evidence supplied by the current, trusted pack revision for one use.
 * The audience is the requested rights scope.
 * Kids approval is decided by the Kids consumer. An embed returns no cue text.
 */
export function projectPackMedia(
  media: PackMediaEvidence,
  request: PackMediaRequest,
  cue: PackCueEvidence | null,
): PackMediaProjection {
  const { rights, review, asset, playback, source, creator, publisher } = media;
  if (rights.status === "withdrawn" || review.status === "withdrawn") return { ok: false, reason: "withdrawn" };
  if (review.status !== "approved" || !review.evidence.trim()) return { ok: false, reason: "unreviewed" };
  if (media.targetLanguage !== request.targetLanguage) return { ok: false, reason: "language_mismatch" };
  if (
    !Number.isSafeInteger(media.revision) || media.revision < 1 ||
    ![
      media.itemId, media.editionId, media.targetLanguage, media.sourceLanguage, source.id, source.canonicalUrl,
      creator.id, creator.displayName, publisher.id, publisher.displayName, media.attribution, asset.id, asset.provider, asset.providerId,
      asset.canonicalUrl,
    ].every((value) => value.trim())
  ) return { ok: false, reason: "missing_provenance" };
  if (rights.status !== "cleared" || !rights.licence.trim() || !rights.evidence.trim()) return { ok: false, reason: "rights_unverified" };
  if (!packMediaUses.includes(request.use) || !rights.uses.includes(request.use)) return { ok: false, reason: "use_not_permitted" };
  if (!rights.audiences.includes(request.audience)) return { ok: false, reason: "audience_not_permitted" };
  if (rights.audienceGrants || request.use === "return" || request.use === "annotation") {
    const grants = rights.audienceGrants;
    if (!grants || !Object.hasOwn(grants, request.audience)) return { ok: false, reason: "audience_not_permitted" };
    const expiry = grants[request.audience];
    const now = request.nowMs;
    if (expiry !== null && (!Number.isSafeInteger(expiry) || now === undefined || !Number.isSafeInteger(now) || now < 0 || expiry <= now)) {
      return { ok: false, reason: "audience_grant_expired" };
    }
  }
  const storefront = countryCode(request.storefront);
  if (rights.storefrontBlocks.some((block) => !countryCode(block) || storefront === null || countryCode(block) === storefront)) {
    return { ok: false, reason: "storefront_blocked" };
  }
  if (
    playback.status !== "verified" || playback.assetId !== asset.id || playback.providerId !== asset.providerId || !playback.evidence.trim() ||
    !Number.isSafeInteger(playback.durationMs) || playback.durationMs <= 0
  ) return { ok: false, reason: "playback_unverified" };
  const window = asset.window ?? { startMs: 0, endMs: playback.durationMs };
  if (!validBounds(window, playback.durationMs)) return { ok: false, reason: "playback_unverified" };
  const country = countryCode(request.playbackCountry);
  if (
    (country === null && (playback.region_allowed !== null || playback.region_blocked?.length)) || !playableIn(playback, country)
  ) return { ok: false, reason: "playback_blocked" };
  if (request.use === "embed") return { ok: true, media, cue: null };
  if (
    !cue || cue.itemId !== media.itemId || cue.itemRevision !== media.revision || cue.editionId !== media.editionId || cue.assetId !== asset.id ||
    !cue.id.trim() || !Number.isSafeInteger(cue.revision) || cue.revision < 1 || !cue.evidence.trim() || !cue.text.trim() ||
    !validBounds(cue, window.endMs) || cue.startMs < window.startMs
  ) return { ok: false, reason: "cue_unverified" };
  if (cue.language !== request.targetLanguage) return { ok: false, reason: "language_mismatch" };
  const locator = asset.window && {
    itemId: media.itemId,
    itemRevision: media.revision,
    editionId: media.editionId,
    assetId: asset.id,
    providerId: asset.providerId,
    ...(asset.sha256 ? { assetSha256: asset.sha256 } : {}),
    window,
    cueId: cue.id,
    cueRevision: cue.revision,
    cueRange: { startMs: cue.startMs, endMs: cue.endMs },
  };
  if (request.use === "annotation") {
    const validScript = supportsReviewedScript(cue.language) && validReviewedCueAnalysis({
      reference: {
        itemId: cue.itemId, cueId: cue.id, textRevision: String(cue.revision),
        sourceLanguage: media.sourceLanguage, targetLanguage: request.targetLanguage,
      },
      text: cue.text,
    }, cue.scriptAnalysis);
    return locator && (validCueAnnotations(cue) || validScript)
      ? { ok: true, media, cue: null, locator, annotations: cue.annotations }
      : { ok: false, reason: "cue_unverified" };
  }
  if (request.use === "return" || (request.use === "excerpt" && (locator || !rights.uses.includes("caption_overlay")))) {
    return locator ? { ok: true, media, cue: null, locator } : { ok: false, reason: "playback_unverified" };
  }
  const { annotations: _annotations, scriptAnalysis: _scriptAnalysis, ...displayCue } = cue;
  return { ok: true, media, cue: displayCue, ...(locator ? { locator } : {}) };
}

export type CaptionSource = "native" | "none" | "unavailable";

/** A `video_captions` row. */
export interface CaptionRow {
  video_id: string;
  lang: string;
  segments: StoredSegment[];
  source: CaptionSource;
  /** The track's reported language ("fr", "fr-CA"); null when there is no track. */
  track_lang: string | null;
  fetched_at: string;
  expires_at: string | null;
}

/** The `videos` columns the pool check reads. */
export interface PoolVideo {
  id: string;
  language: string;
  pool_status: string;
  transcript_status: string | null;
}

export interface CaptionsDeps {
  cfg: Config;
  /** The pool row of a video, or null when there is none. Throws when the read fails. */
  pool(videoId: string): Promise<PoolVideo | null>;
  /** The stored row (expired or not), or null. Throws when the read fails. */
  cached(videoId: string, lang: string): Promise<CaptionRow | null>;
  /** Upserts a row; never throws (a failed write costs only the cache). */
  store(row: CaptionRow): Promise<void>;
  /** Atomically takes one unit of a daily counter (`consume_daily_counter`); false at the cap. Throws when the counter fails. */
  consume(kind: string, day: string, cap: number): Promise<boolean>;
  /** Native transcript from Supadata (enrich's fetchNativeTranscript), or null when no key is configured. */
  fetchTranscript: ((videoId: string, lang: string) => Promise<TranscriptOutcome>) | null;
  /**
   * The shared Supadata day's cap (counter `supadata_credits`, also taken by transcript-proxy and the lessons'
   * clip checks): CONFIG.proxy.transcript.globalDailyCredits, or its secret SUPADATA_PROXY_DAILY_CREDITS.
   */
  supadataDailyCredits: number;
  /** Adds credits to the Supadata ledger (`quota_ledger`, kind `captions`); never throws. */
  recordSpend(day: string, credits: number, calls: number): Promise<void>;
  /** True for the owner's backfill (the scheduler's x-okiri-cron-secret): no per-IP limits, the global cap still applies. */
  trusted(req: Request): boolean;
  now(): Date;
  /** Wave 5 (reverse videos): reads for `&variant=` requests (AI target subtitles); absent = such requests get 404. */
  reverse?: ReverseCaptionsDeps;
  /** FE-19 store mode (migration 0032): false = this YouTube video's caption text must not be served or fetched. Absent: allowed. */
  allowsCaptions?(videoId: string): Promise<boolean>;
}

/** Global daily counter of on-demand fetches. */
export const ON_DEMAND_COUNTER = "captions_on_demand";
/** The shared Supadata day (wave 4's C1 cap): one credit per native transcript, whoever fetches it on demand. */
export const SHARED_SUPADATA_COUNTER = "supadata_credits";
/** Prefix of the per-IP counters (`daily_counters.kind`), pruned daily by migration 0025's job. */
export const IP_COUNTER_PREFIX = "captions_ip:";

const VIDEO_ID = /^[A-Za-z0-9_-]{11}$/;

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info",
  "access-control-allow-methods": "GET, OPTIONS",
};

function reply(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS, ...extra },
  });
}

const round3 = (n: number) => Math.round(n * 1000) / 1000;

/** Segments as stored: seconds rounded to the millisecond, empty lines dropped. */
export function toStored(segments: readonly TranscriptSegment[]): StoredSegment[] {
  return segments.flatMap((s) => {
    const text = (s.text ?? "").trim();
    if (!text) return [];
    return [{ start: round3(Math.max(0, s.start)), dur: round3(Math.max(0, s.duration)), text }];
  });
}

/** A row for a fetch outcome at `now` (expiry from CONFIG.captions); null for outcomes that are not stored. */
export function rowFor(
  videoId: string, lang: string, outcome: TranscriptOutcome, now: Date, cfg: Pick<Config, "captions"> = CONFIG,
): CaptionRow | null {
  const c = cfg.captions;
  const at = (ms: number) => new Date(now.getTime() + ms).toISOString();
  const base = { video_id: videoId, lang, fetched_at: now.toISOString() };
  switch (outcome.kind) {
    case "segments":
      return { ...base, segments: toStored(outcome.segments), source: "native", track_lang: outcome.lang, expires_at: at(c.cacheTtlDays * 86_400_000) };
    case "none":
      return { ...base, segments: [], source: "none", track_lang: null, expires_at: at(c.noneTtlDays * 86_400_000) };
    case "gone":
    case "restricted":
      return { ...base, segments: [], source: "unavailable", track_lang: null, expires_at: at(c.unavailableTtlHours * 3_600_000) };
    default:
      return null;
  }
}

/** The wire body of a stored row (segments in the app's TranscriptSegment shape, seconds). */
export function bodyOf(row: CaptionRow, stale = false): Record<string, unknown> {
  const segments = row.source === "native"
    ? row.segments.map((s, i) => ({ id: `captions-${row.video_id}-${i}`, text: s.text, start: s.start, duration: s.dur }))
    : [];
  return {
    status: segments.length > 0 ? "ok" : "none",
    videoId: row.video_id,
    lang: row.lang,
    trackLang: row.track_lang,
    source: row.source,
    segments,
    fetchedAt: row.fetched_at,
    ...(stale ? { stale: true } : {}),
  };
}

// A short cache expiry can trigger a retry. The age of the original fetch is a hard stop,
// even for legacy rows without expires_at and even when the provider is down.
export function remainingLifetime(row: CaptionRow, cfg: Config, now: Date): number {
  const age = now.getTime() - Date.parse(row.fetched_at);
  return Number.isFinite(age) && age >= 0 ? Math.max(0, cfg.refresh.metadataHardLimitDays * 86_400_000 - age) : 0;
}

function served(row: CaptionRow, cfg: Config, now: Date, stale = false): Response {
  const body = bodyOf(row, stale);
  const seconds = Math.min(cfg.captions.clientCacheSeconds, Math.floor(remainingLifetime(row, cfg, now) / 1000));
  const cache = body.status === "ok" && !stale && seconds > 0 ? `public, max-age=${seconds}` : "no-store";
  return reply(body, 200, { "cache-control": cache });
}

/** The caller's address (first x-forwarded-for hop), or "unknown". */
export function clientIp(req: Request): string {
  const forwarded = req.headers.get("x-forwarded-for")?.split(",")[0]?.trim();
  return forwarded || req.headers.get("cf-connecting-ip")?.trim() || req.headers.get("x-real-ip")?.trim() || "unknown";
}

/** A short, day-salted hash of the caller's IP: the counters never hold an address. */
export async function ipKey(ip: string, day: string): Promise<string> {
  const digest = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(`okiri-captions:${day}:${ip}`));
  return [...new Uint8Array(digest)].slice(0, 8).map((b) => b.toString(16).padStart(2, "0")).join("");
}

function rateLimited(now: Date, windowSeconds: number): Response {
  const into = Math.floor((now.getTime() / 1000) % windowSeconds);
  return reply({ status: "rate_limited" }, 429, { "retry-after": String(Math.max(1, windowSeconds - into)) });
}

/** GET /captions?videoId=&lang= — see the header. */
export async function handleCaptions(req: Request, deps: CaptionsDeps): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "GET") return reply({ error: "method not allowed" }, 405);
  const cfg = deps.cfg;
  const c = cfg.captions;

  const params = new URL(req.url).searchParams;
  const videoId = (params.get("videoId") ?? "").trim();
  if (!VIDEO_ID.test(videoId)) return reply({ error: "videoId must be an 11-character YouTube id" }, 400);
  const language = resolveLanguage(params.get("lang") ?? undefined, cfg);
  if (!language.ok) return reply({ error: language.error }, 400);
  const lang = language.value.code;

  const now = deps.now();
  const day = utcDay(now);
  const ip = await ipKey(clientIp(req), day);
  // The owner's backfill (scheduler secret) skips the per-IP limits; the global cap still applies.
  const trusted = deps.trusted(req);

  // Per-IP request limit (cache hits included). It fails OPEN: a counter outage must not take
  // captions away from every learner, and the costly path below has its own limits that fail closed.
  try {
    const hour = String(now.getUTCHours()).padStart(2, "0");
    if (!trusted && !(await deps.consume(`${IP_COUNTER_PREFIX}${ip}:h${hour}`, day, c.perIpHourlyRequests))) {
      return rateLimited(now, 3_600);
    }
  } catch (e) {
    console.error(`captions: request limiter failed: ${e instanceof Error ? e.message : String(e)}`);
  }

  // FE-19 store mode: no caption text of a YouTube video that is not Okiri's own (AI subtitles included: they are
  // made from YouTube captions). The app stops asking in store mode; this is the server's half.
  if (deps.allowsCaptions && await storeModeRefusal(videoId, { allowsCaptions: deps.allowsCaptions })) {
    return reply({ status: "store_mode" }, 404);
  }

  // Wave 5 (reverse videos): `&variant=` asks for a reverse video's checked AI subtitles in `lang`
  // (reverse_captions.ts). Stored rows only: nothing is fetched or generated on this path.
  const variant = params.get("variant");
  if (variant !== null) {
    if (!deps.reverse) return reply({ status: "not_in_pool" }, 404);
    const r = await reverseCaptions(deps.reverse, videoId, lang, variant.trim());
    // Recheck the track and the active variant on each request, including after a withdrawal.
    return reply(r.body, r.status);
  }

  // Pool only: never a proxy for arbitrary video ids.
  let read: { video: PoolVideo | null; row: CaptionRow | null };
  try {
    const found = await deps.pool(videoId);
    const inPool = found !== null && c.servedPoolStatuses.includes(found.pool_status) && found.language === lang;
    read = { video: inPool ? found : null, row: inPool ? await deps.cached(videoId, lang) : null };
  } catch (e) {
    console.error(`captions: read failed: ${e instanceof Error ? e.message : String(e)}`);
    return reply({ status: "unavailable" }, 503);
  }
  const { video } = read;
  const row = read.row && remainingLifetime(read.row, cfg, now) > 0 ? read.row : null;
  if (!video) return reply({ status: "not_in_pool" }, 404);

  const fresh = row !== null && (row.expires_at === null || Date.parse(row.expires_at) > now.getTime());
  if (row && fresh) return served(row, cfg, now);
  // Stale beats nothing whenever a refetch cannot run.
  const fallback = (status: number, body: Record<string, unknown>) => (row ? served(row, cfg, now, true) : reply(body, status));

  // Enrich already asked and found no native captions: spend nothing.
  if (!row && video.transcript_status !== null && c.noFetchTranscriptStatuses.includes(video.transcript_status)) {
    return reply({ status: "none", videoId, lang, trackLang: null, source: "none", segments: [] });
  }
  if (!deps.fetchTranscript) return fallback(503, { status: "unavailable" });

  // The costly path: per-IP daily allowance, then the global daily cap. Both fail CLOSED.
  try {
    if (!trusted && !(await deps.consume(`${IP_COUNTER_PREFIX}${ip}:fetch`, day, c.perIpDailyOnDemand))) {
      return row ? served(row, cfg, now, true) : rateLimited(now, 86_400);
    }
    if (!(await deps.consume(ON_DEMAND_COUNTER, day, c.onDemandDailyCap))) return fallback(503, { status: "cap_reached" });
    // A native transcript costs one credit of the shared Supadata day, so the shared captions cannot spend past
    // the global cap transcript-proxy and the lessons respect (the ledger below records it for enrich too).
    if (!(await deps.consume(SHARED_SUPADATA_COUNTER, day, deps.supadataDailyCredits))) return fallback(503, { status: "cap_reached" });
  } catch (e) {
    console.error(`captions: cap counter failed: ${e instanceof Error ? e.message : String(e)}`);
    return fallback(503, { status: "unavailable" });
  }

  const outcome = await deps.fetchTranscript(videoId, lang);
  await deps.recordSpend(day, outcome.credits, 1);
  const fetched = rowFor(videoId, lang, outcome, now, cfg);
  if (!fetched) {
    console.error(`captions: fetch for ${videoId} failed: ${"reason" in outcome ? outcome.reason : outcome.kind}`);
    return fallback(503, { status: "unavailable" });
  }
  await deps.store(fetched);
  return served(fetched, cfg, now);
}
