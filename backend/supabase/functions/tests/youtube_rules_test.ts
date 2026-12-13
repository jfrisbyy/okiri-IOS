// YouTube admission rules and request parameters (no network).
// Mirrors the app's FeedSourceService mapping tests, plus the pool's additions
// (public-only, too-long, uncertain audio, approved channels, rejected channels).

import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG } from "../_shared/config.ts";
import {
  admit, audioMatch, batches, chartParams, isoDurationSeconds, matchesLanguage, refreshColumns, searchParams, stillAllowed,
  topicForCategory, uploadsPlaylistFor,
} from "../_shared/youtube.ts";
import type { AdmitContext } from "../_shared/youtube.ts";
import type { YTVideoItem } from "../_shared/types.ts";

const CHANNEL = "UC" + "a".repeat(22);

function item(over: { id?: string; duration?: string; audio?: string; lang?: string; category?: string; embeddable?: boolean; privacy?: string; rating?: string; live?: string; channel?: string } = {}): YTVideoItem {
  return {
    id: over.id ?? "abcdefghijk",
    snippet: {
      title: "t", channelId: over.channel ?? CHANNEL, channelTitle: "c", categoryId: over.category ?? "27",
      defaultAudioLanguage: over.audio, defaultLanguage: over.lang, publishedAt: "2026-12-01T09:30:00Z",
      liveBroadcastContent: over.live ?? "none",
    },
    contentDetails: { duration: over.duration ?? "PT10M", contentRating: over.rating ? { ytRating: over.rating } : {} },
    statistics: { viewCount: "1200" },
    status: { embeddable: over.embeddable ?? true, privacyStatus: over.privacy ?? "public" },
  };
}

function ctx(over: Partial<AdmitContext> = {}): AdmitContext {
  return {
    language: "fr", source: "chart", sourceRef: "chart:27", fallbackTopic: null,
    approvedTargetChannels: new Set(), rejectedChannels: new Set(), now: "2026-12-07T12:00:00Z",
    admitUncertainAudioClips: true, durations: CONFIG.durations, descriptionMaxChars: 5000, ...over,
  };
}

Deno.test("ISO durations", () => {
  assertEquals(isoDurationSeconds("PT1H2M3S"), 3723);
  assertEquals(isoDurationSeconds("PT45S"), 45);
  assertEquals(isoDurationSeconds("P1DT1S"), 86401);
  assertEquals(isoDurationSeconds("P0D"), 0);
  assertEquals(isoDurationSeconds(undefined), 0);
  assertEquals(isoDurationSeconds("garbage"), 0);
});

Deno.test("language tags and audio match", () => {
  assert(matchesLanguage("fr", "fr"));
  assert(matchesLanguage("fr-CA", "fr"));
  assert(matchesLanguage("FR_be", "fr"));
  assert(!matchesLanguage("fra", "fr"));
  assert(!matchesLanguage("", "fr"));
  assertEquals(audioMatch(item({ audio: "fr-FR" }), "fr"), "target");
  assertEquals(audioMatch(item({ audio: "en", lang: "fr" }), "fr"), "other", "the audio tag wins over the default language");
  assertEquals(audioMatch(item({ lang: "fr" }), "fr"), "target");
  assertEquals(audioMatch(item({}), "fr"), "unknown");
});

Deno.test("a French Short and a French clip source are admitted", () => {
  const short = admit(item({ duration: "PT45S", audio: "fr" }), ctx());
  assert(short.ok);
  if (short.ok) {
    assertEquals(short.row.kind, "short");
    assertEquals(short.row.is_short, true);
    assertEquals(short.row.topic, "education");
    assertEquals(short.requiresTargetTranscript, false);
  }
  const clip = admit(item({ duration: "PT10M", audio: "fr" }), ctx());
  assert(clip.ok && clip.row.kind === "clip" && clip.row.duration_seconds === 600);
});

Deno.test("duration bands", () => {
  assertEquals(admit(item({ duration: "PT3M", audio: "fr" }), ctx()).ok, true, "180 s is still a Short");
  const between = admit(item({ duration: "PT3M30S", audio: "fr" }), ctx());
  assertEquals(between.ok ? null : between.reason, "between_bands");
  assertEquals(admit(item({ duration: "PT4M", audio: "fr" }), ctx()).ok, true, "240 s is a clip source");
  const long = admit(item({ duration: "PT4H", audio: "fr" }), ctx());
  assertEquals(long.ok ? null : long.reason, "too_long");
  const live = admit(item({ duration: "P0D", audio: "fr", live: "live" }), ctx());
  assertEquals(live.ok ? null : live.reason, "live_or_no_duration");
});

Deno.test("safety: embeddable, public, not age-restricted", () => {
  const reason = (i: YTVideoItem) => {
    const a = admit(i, ctx());
    return a.ok ? null : a.reason;
  };
  assertEquals(reason(item({ audio: "fr", embeddable: false })), "not_embeddable");
  assertEquals(reason({ ...item({ audio: "fr" }), status: { privacyStatus: "public" } }), "not_embeddable");
  assertEquals(reason({ ...item({ audio: "fr" }), status: { embeddable: true } }), "not_public");
  assertEquals(reason(item({ audio: "fr", privacy: "unlisted" })), "not_public");
  assertEquals(reason(item({ audio: "fr", rating: "ytAgeRestricted" })), "age_restricted");
  assertEquals(reason(item({ id: "short-id", audio: "fr" })), "invalid_id");
});

Deno.test("Shorts need French audio; clips may wait for French captions", () => {
  const unknownShort = admit(item({ duration: "PT30S" }), ctx());
  assertEquals(unknownShort.ok ? null : unknownShort.reason, "short_not_target_audio");
  const englishClip = admit(item({ audio: "en" }), ctx());
  assert(englishClip.ok && englishClip.requiresTargetTranscript, "allowed only pending French captions");
  const strict = admit(item({ audio: "en" }), ctx({ admitUncertainAudioClips: false }));
  assertEquals(strict.ok ? null : strict.reason, "uncertain_audio_not_admitted");
});

Deno.test("an approved French channel vouches for untagged audio; a rejected channel blocks", () => {
  const approved = ctx({ approvedTargetChannels: new Set([CHANNEL]) });
  const short = admit(item({ duration: "PT30S" }), approved);
  assert(short.ok && short.row.audio_match === "target");
  const tagged = admit(item({ duration: "PT30S", audio: "en" }), approved);
  assertEquals(tagged.ok ? null : tagged.reason, "short_not_target_audio", "an explicit other-language tag still counts");
  const rejected = admit(item({ audio: "fr" }), ctx({ rejectedChannels: new Set([CHANNEL]) }));
  assertEquals(rejected.ok ? null : rejected.reason, "channel_rejected");
});

Deno.test("topics: category first, then the source's topic, then entertainment", () => {
  assertEquals(topicForCategory("10"), "music");
  assertEquals(topicForCategory("22"), "lifestyle");
  assertEquals(topicForCategory("99"), null);
  const viaFallback = admit(item({ audio: "fr", category: "99" }), ctx({ fallbackTopic: "news" }));
  assert(viaFallback.ok && viaFallback.row.topic === "news");
  const viaDefault = admit(item({ audio: "fr", category: "99" }), ctx());
  assert(viaDefault.ok && viaDefault.row.topic === "entertainment");
});

Deno.test("refresh keeps only what is still served and allowed", () => {
  assertEquals(stillAllowed(undefined), { ok: false, reason: "gone" });
  assertEquals(stillAllowed({ ...item(), status: { embeddable: true } }), { ok: false, reason: "incomplete_status" });
  assertEquals(stillAllowed({ ...item(), status: { privacyStatus: "public" } }), { ok: false, reason: "incomplete_status" });
  assertEquals(stillAllowed(item({ privacy: "private" })), { ok: false, reason: "not_public" });
  assertEquals(stillAllowed(item({ rating: "ytAgeRestricted" })), { ok: false, reason: "age_restricted" });
  assertEquals(stillAllowed(item({ embeddable: false })), { ok: false, reason: "not_embeddable" });
  assertEquals(stillAllowed(item({})), { ok: true });
  const cols = refreshColumns(item({}), "2026-12-07T00:00:00Z", 10);
  assertEquals(cols.metadata_refreshed_at, "2026-12-07T00:00:00Z");
  assertEquals(cols.view_count, 1200);
});

Deno.test("search parameters are always safe, French and embeddable", () => {
  const p = searchParams({ q: "x", regionCode: "FR", relevanceLanguage: "fr", safeSearch: "strict", maxResults: 50, videoDuration: "short" });
  assertEquals(p.safeSearch, "strict");
  assertEquals(p.relevanceLanguage, "fr");
  assertEquals(p.regionCode, "FR");
  assertEquals(p.type, "video");
  assertEquals(p.videoEmbeddable, "true");
  assertEquals(p.videoDuration, "short");
  // deno-lint-ignore no-explicit-any
  assertEquals(searchParams({ q: "x", regionCode: "FR", relevanceLanguage: "fr", safeSearch: "anything" as any, maxResults: 5 }).safeSearch, "strict");
  assert(!("videoDuration" in searchParams({ q: "x", regionCode: "FR", relevanceLanguage: "fr", safeSearch: "moderate", maxResults: 5, videoDuration: "any" })));
  assert(!Object.values(p).some((v) => /key/i.test(v)), "the API key never goes in parameters");
});

Deno.test("chart parameters, batching and uploads playlists", () => {
  const all = chartParams(null, "FR", 50);
  assertEquals(all.chart, "mostPopular");
  assert(!("videoCategoryId" in all));
  assertEquals(chartParams("27", "FR", 50, "tok").pageToken, "tok");
  assertEquals(batches([1, 2, 3, 4, 5], 2), [[1, 2], [3, 4], [5]]);
  assertEquals(uploadsPlaylistFor(CHANNEL), "UU" + "a".repeat(22));
  assertEquals(uploadsPlaylistFor("not-a-channel"), null);
});

// AS-7 Y9 (YouTube Developer Policies III.E.4.j): made-for-kids videos are excluded at ingest, in live
// search (both go through admit) and at the refresh (stillAllowed), in French and the synthetic "xx".
function madeForKids(base: YTVideoItem, value: boolean | undefined): YTVideoItem {
  return { ...base, status: { ...base.status, madeForKids: value } };
}

Deno.test("made-for-kids videos never enter the pool and leave it at the refresh (fr, xx)", () => {
  for (const language of ["fr", "xx"]) {
    const clip = item({ duration: "PT10M", audio: language });
    const short = item({ duration: "PT45S", audio: language });
    const c = ctx({ language, source: "user_search", sourceRef: null }); // live search admits through the same rules
    assertEquals(admit(madeForKids(clip, true), c), { ok: false, id: "abcdefghijk", reason: "made_for_kids" });
    assertEquals(admit(madeForKids(short, true), c), { ok: false, id: "abcdefghijk", reason: "made_for_kids" });
    // false or absent (YouTube omits it for some videos) is admitted as before
    const admitted = admit(madeForKids(clip, false), c);
    assert(admitted.ok);
    if (admitted.ok) assertEquals(admitted.row.made_for_kids, false);
    assert(admit(madeForKids(clip, undefined), c).ok);
    // an approved channel does not vouch for made-for-kids content
    const approved = ctx({ language, approvedTargetChannels: new Set([CHANNEL]) });
    assertEquals(admit(madeForKids(item({ duration: "PT45S" }), true), approved).ok, false);
    // the refresh drops a stored video that YouTube now marks made-for-kids
    assertEquals(stillAllowed(madeForKids(clip, true)), { ok: false, reason: "made_for_kids" });
    assertEquals(stillAllowed(madeForKids(clip, false)), { ok: true });
  }
});
