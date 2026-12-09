// languages.ts — which target language a request or job is for (FE-21; pure).
//
// Okiri is multi-language and French is only the first configuration
// (build plan §2.15). Every function resolves its language here and reads
// per-language facts from the returned LanguageConfig — never from a literal.
//
//   • A request that NAMES a language gets it only if it is configured in
//     CONFIG.languages, and is refused otherwise: a language without a config
//     has no pool, no lexicon and no sources, so serving "something" would be
//     serving the wrong language.
//   • A v1 request (no `language` field) and a pg_cron job (no `?language=`)
//     predate languages and get CONFIG.defaultLanguage, which keeps today's
//     behaviour identical.

import type { CefrBand, Config, LanguageConfig, TargetAdmissionProfile } from "./config.ts";
import { CEFR_BANDS, CONFIG } from "./config.ts";
import { isLanguageCode } from "./feed_v2_contract.ts";

export type LanguageResolution =
  | { ok: true; value: LanguageConfig }
  | { ok: false; error: string };

/** The configured languages' codes, sorted. */
export function configuredLanguages(cfg: Pick<Config, "languages">): string[] {
  return Object.keys(cfg.languages).sort();
}

/** The config of `code`, or null when the language is not configured. */
export function languageConfig(cfg: Pick<Config, "languages">, code: string): LanguageConfig | null {
  if (!Object.prototype.hasOwnProperty.call(cfg.languages, code)) return null;
  return cfg.languages[code] ?? null;
}

/** Pack inventory for a registered target. Route configuration and reviewed status are separate. */
export function targetAdmissionProfile(
  cfg: Pick<Config, "languages">,
  code: string,
): TargetAdmissionProfile | null {
  const profile = languageConfig(cfg, code)?.targetProfile;
  return profile?.code === code ? profile : null;
}

/**
 * The language a request asks for: `raw` is the request's `language` field
 * (body or query string). Absent → the default language (v1 requests); present
 * but malformed or not configured → refused.
 */
export function resolveLanguage(raw: unknown, cfg: Pick<Config, "languages" | "defaultLanguage">): LanguageResolution {
  if (raw === undefined || raw === null || raw === "") {
    const fallback = languageConfig(cfg, cfg.defaultLanguage);
    return fallback ? { ok: true, value: fallback } : { ok: false, error: "no default language configured" };
  }
  const code = typeof raw === "string" ? raw.trim().toLowerCase() : "";
  if (!isLanguageCode(code)) return { ok: false, error: "language must be an ISO 639 code" };
  const config = languageConfig(cfg, code);
  return config ? { ok: true, value: config } : { ok: false, error: `language ${code} is not configured` };
}

/** A scheduled job's language, from its URL (`?language=xx`); absent → the default. */
export function resolveJobLanguage(url: string, cfg: Pick<Config, "languages" | "defaultLanguage">): LanguageResolution {
  let raw: string | null = null;
  try {
    raw = new URL(url).searchParams.get("language");
  } catch {
    return { ok: false, error: "bad url" };
  }
  return resolveLanguage(raw, cfg);
}

/** Thrown by a scheduled job asked to run for a language with no config (logged by runScheduled). */
export class UnknownLanguage extends Error {
  constructor(message: string) {
    super(message);
    this.name = "UnknownLanguage";
  }
}

/** A scheduled job's language, or throws UnknownLanguage (the job then records the error and does nothing). */
export function jobLanguageOrThrow(url: string, cfg: Pick<Config, "languages" | "defaultLanguage">): LanguageConfig {
  const r = resolveJobLanguage(url, cfg);
  if (!r.ok) throw new UnknownLanguage(r.error);
  return r.value;
}

// ---------------------------------------------------------------------------
// Originals / rewrite language scope (discover-agent). These read
// CONFIG.originalsLanguages — the languages a rewrite may target or explain in —
// which is wider than the configured feed languages above. No code here names
// a language either.

/** A target language the learner can learn: Latin script, listed in CONFIG.originalsLanguages.targets. */
export function isTargetLanguage(code: unknown): code is string {
  return typeof code === "string" && Object.prototype.hasOwnProperty.call(CONFIG.originalsLanguages.targets, code);
}

/** A launch native language (the 15 most widely spoken). */
export function isNativeLanguage(code: unknown): code is string {
  return typeof code === "string" && Object.prototype.hasOwnProperty.call(CONFIG.originalsLanguages.natives, code);
}

export function targetName(code: string): string {
  return (CONFIG.originalsLanguages.targets as Record<string, string>)[code] ?? code;
}

export function nativeName(code: string): string {
  return (CONFIG.originalsLanguages.natives as Record<string, string>)[code] ?? code;
}

export function isRtlNative(code: string): boolean {
  return (CONFIG.originalsLanguages.rtlNatives as readonly string[]).includes(code);
}

export function isSourceLanguage(code: unknown): code is string {
  return typeof code === "string" && new RegExp(CONFIG.originalsLanguages.sourceLanguagePattern).test(code);
}

export function isCefr(value: unknown): value is CefrBand {
  return typeof value === "string" && (CEFR_BANDS as readonly string[]).includes(value);
}

/** True for C1 and C2 ("advanced"): text closest to a paraphrase of the source, strictest overlap rules. */
export function isAdvanced(level: CefrBand): boolean {
  return level === "C1" || level === "C2";
}
