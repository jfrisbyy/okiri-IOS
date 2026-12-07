// languages.ts — language scope of the originals / rewrite stack. No code here
// names a language: the lists live in CONFIG.languages (owner-editable).

import { CONFIG } from "./config.ts";
import type { CefrBand } from "./config.ts";
import { CEFR_BANDS } from "./config.ts";

/** A target language the learner can learn: Latin script, listed in CONFIG.languages.targets. */
export function isTargetLanguage(code: unknown): code is string {
  return typeof code === "string" && Object.prototype.hasOwnProperty.call(CONFIG.languages.targets, code);
}

/** A launch native language (the 15 most widely spoken). */
export function isNativeLanguage(code: unknown): code is string {
  return typeof code === "string" && Object.prototype.hasOwnProperty.call(CONFIG.languages.natives, code);
}

export function targetName(code: string): string {
  return (CONFIG.languages.targets as Record<string, string>)[code] ?? code;
}

export function nativeName(code: string): string {
  return (CONFIG.languages.natives as Record<string, string>)[code] ?? code;
}

export function isRtlNative(code: string): boolean {
  return (CONFIG.languages.rtlNatives as readonly string[]).includes(code);
}

export function isSourceLanguage(code: unknown): code is string {
  return typeof code === "string" && new RegExp(CONFIG.languages.sourceLanguagePattern).test(code);
}

export function isCefr(value: unknown): value is CefrBand {
  return typeof value === "string" && (CEFR_BANDS as readonly string[]).includes(value);
}

/** True for C1 and C2 ("advanced"): text closest to a paraphrase of the source, strictest overlap rules. */
export function isAdvanced(level: CefrBand): boolean {
  return level === "C1" || level === "C2";
}
