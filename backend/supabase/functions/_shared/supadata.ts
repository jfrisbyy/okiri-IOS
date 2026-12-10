// supadata.ts — French transcripts from Supadata, for enrich.
//
// Ports the first stage of ios/Okiri/Services/TranscriptService.swift
// (native French captions), which is the only stage that says anything about
// the difficulty of the SPEECH: provider-translated or AI-translated captions
// describe a translation, not what the learner hears, so the backend never
// rates them.
//
// Kept from the app:
//  • the reply counts only when its reported language IS the one asked for —
//    the provider answers with its first available track otherwise
//    (CaptionLanguage.matches, talkmedia-10-1);
//  • when French was empty but a French variant ("fr-CA") is listed in
//    availableLangs, that variant is asked for once;
//  • caption text is cleaned of tags and entities (TranscriptText.cleanHTML);
//    offsets and durations arrive in milliseconds.
// Changed: the universal endpoint `/v1/transcript?url=…&mode=native` instead of
// the legacy `/v1/youtube/transcript?videoId=…` the app calls; `mode=native`
// guarantees Supadata never generates (and bills per minute for) an AI
// transcript. Status codes: 206 = no transcript, 404 = video gone/private,
// 403 = restricted, 202 = async job (not expected in native mode; retried later).

import { CONFIG } from "./config.ts";
import { reportProviderEvent } from "./reliability.ts";
import type { TranscriptSegment } from "./types.ts";

export type TranscriptOutcome =
  | { kind: "segments"; segments: TranscriptSegment[]; lang: string; credits: number }
  | { kind: "none"; availableLangs: string[]; credits: number }       // answered: no French captions
  | { kind: "gone"; credits: number }                                 // 404: video does not exist / private
  | { kind: "restricted"; credits: number }                           // 403
  | { kind: "transient"; reason: string; credits: number }            // 202, 429, 5xx, network: retry later
  | { kind: "fatal"; reason: string; credits: number };               // 401 etc.: configuration problem

interface ProviderReply {
  content?: Array<{ text?: string; offset?: number; duration?: number; lang?: string }>;
  lang?: string;
  availableLangs?: string[];
}

/** CaptionLanguage.matches: same primary subtag ("fr-CA" is "fr"); unreported is no match. */
export function captionLanguageMatches(reported: string | undefined | null, requested: string): boolean {
  const primary = (code: string | undefined | null) =>
    (code ?? "").trim().toLowerCase().split(/[-_]/)[0] || null;
  const a = primary(reported);
  const b = primary(requested);
  return a !== null && b !== null && a === b;
}

/** TranscriptText.cleanHTML: tags and common entities removed, newlines to spaces, trimmed. */
export function cleanCaptionText(raw: string): string {
  let text = raw.replace(/<[^>]*>/g, "");
  const entities: Array<[string, string]> = [
    ["&amp;", "&"], ["&lt;", "<"], ["&gt;", ">"], ["&quot;", "\""],
    ["&#39;", "'"], ["&#x27;", "'"], ["&#x2F;", "/"], ["&apos;", "'"], ["&nbsp;", " "],
  ];
  for (const [entity, replacement] of entities) text = text.split(entity).join(replacement);
  return text.replace(/\n/g, " ").trim();
}

/**
 * A provider reply read for the requested language (TranscriptService.providerReply):
 * segments only when the reply's language is the requested one.
 */
export function readReply(reply: ProviderReply, requested: string): { segments: TranscriptSegment[]; lang: string | null; availableLangs: string[] } {
  const matches = captionLanguageMatches(reply.lang, requested);
  const segments = matches
    ? (reply.content ?? []).flatMap((item) => {
      const text = cleanCaptionText(item.text ?? "");
      if (text === "") return [];
      return [{ text, start: (item.offset ?? 0) / 1000, duration: (item.duration ?? 0) / 1000 }];
    })
    : [];
  return { segments, lang: reply.lang ?? null, availableLangs: reply.availableLangs ?? [] };
}

export interface SupadataClient {
  key: string;
  timeoutMs: number;
  fetchFn?: typeof fetch;
}

type RawOutcome =
  | { ok: true; reply: ProviderReply }
  | { ok: false; outcome: Exclude<TranscriptOutcome, { kind: "segments" }> };

async function request(client: SupadataClient, videoId: string, lang: string): Promise<RawOutcome> {
  const url = new URL(CONFIG.supadata.transcriptUrl);
  url.searchParams.set("url", `https://www.youtube.com/watch?v=${videoId}`);
  url.searchParams.set("lang", lang);
  url.searchParams.set("text", "false");
  url.searchParams.set("mode", CONFIG.supadata.mode);
  const doFetch = client.fetchFn ?? fetch;
  try {
    const res = await doFetch(url, {
      headers: { "x-api-key": client.key, accept: "application/json" },
      signal: AbortSignal.timeout(client.timeoutMs),
    });
    // 5xx are not charged; everything else is assumed to cost one credit (206 is billed per the pricing page).
    if (res.status === 206) return { ok: false, outcome: { kind: "none", availableLangs: [], credits: 1 } };
    if (res.status === 404) return { ok: false, outcome: { kind: "gone", credits: 1 } };
    if (res.status === 403) return { ok: false, outcome: { kind: "restricted", credits: 1 } };
    if (res.status === 202) return { ok: false, outcome: { kind: "transient", reason: "async_job", credits: 0 } };
    if (res.status === 429) {
      // Make the rate limit visible: provider_events feeds hq_provider_watch(), which raises the owner's
      // 'provider:supadata:429' alert (a day of silent rate-limiting is what HQ v1.1 exists to end).
      reportProviderEvent({ provider: "supadata", slot: "primary", status: 429, outcome: "failed" });
      return { ok: false, outcome: { kind: "transient", reason: "rate_limited", credits: 0 } };
    }
    if (res.status >= 500) return { ok: false, outcome: { kind: "transient", reason: `http_${res.status}`, credits: 0 } };
    if (!res.ok) return { ok: false, outcome: { kind: "fatal", reason: `http_${res.status}`, credits: 0 } };
    return { ok: true, reply: (await res.json()) as ProviderReply };
  } catch (e) {
    return { ok: false, outcome: { kind: "transient", reason: e instanceof Error ? e.name : "network", credits: 0 } };
  }
}

/** Native French captions for a video, with the credits the attempt cost. */
export async function fetchNativeTranscript(client: SupadataClient, videoId: string, language: string): Promise<TranscriptOutcome> {
  const first = await request(client, videoId, language);
  if (!first.ok) return first.outcome;
  let credits = 1;
  const read = readReply(first.reply, language);
  if (read.segments.length > 0) return { kind: "segments", segments: read.segments, lang: read.lang ?? language, credits };
  // Requested French was empty but a French variant may exist (TranscriptService.nativeFrench).
  const variant = read.availableLangs.find((l) => captionLanguageMatches(l, language) && l.toLowerCase() !== language);
  if (variant) {
    const second = await request(client, videoId, variant);
    if (!second.ok) {
      return second.outcome.kind === "none" ? { kind: "none", availableLangs: read.availableLangs, credits: credits + second.outcome.credits } : second.outcome;
    }
    credits += 1;
    const retry = readReply(second.reply, variant);
    if (retry.segments.length > 0) return { kind: "segments", segments: retry.segments, lang: retry.lang ?? variant, credits };
  }
  return { kind: "none", availableLangs: read.availableLangs, credits };
}
