// tailoring.ts — validates the learner's tailoring parameters and hashes them
// for the rewrite cache. The parameters hold NO identifier and no free text:
// words and concept ids are pattern-checked, style hints come from a closed
// vocabulary, so nothing a learner typed can reach a prompt.

import { CONFIG } from "./config.ts";
import { isCefr, isNativeLanguage, isTargetLanguage } from "./languages.ts";
import type { Tailoring } from "./originals_types.ts";
import { sha256Hex, fold } from "./text_utils.ts";

const WORD = /^[\p{L}\p{M}][\p{L}\p{M}'’-]*$/u;
const CONCEPT = /^[a-z0-9][a-z0-9_.-]*$/;

export type TailoringResult = { ok: true; tailoring: Tailoring } | { ok: false; error: string };

function stringList(raw: unknown, max: number, test: (s: string) => boolean, norm: (s: string) => string): string[] | null {
  if (raw === undefined || raw === null) return [];
  if (!Array.isArray(raw)) return null;
  const out: string[] = [];
  for (const v of raw) {
    if (typeof v !== "string") return null;
    const s = norm(v.trim());
    if (s.length === 0 || s.length > CONFIG.rewrite.maxItemChars || !test(s)) return null;
    if (!out.includes(s)) out.push(s);
  }
  return out.length > max ? null : out;
}

export function validateTailoring(raw: unknown): TailoringResult {
  if (!raw || typeof raw !== "object" || Array.isArray(raw)) return { ok: false, error: "tailoring must be an object" };
  const o = raw as Record<string, unknown>;
  if (!isTargetLanguage(o.targetLanguage)) return { ok: false, error: "targetLanguage is not a supported Latin-script target language" };
  if (!isNativeLanguage(o.nativeLanguage)) return { ok: false, error: "nativeLanguage is not one of the launch native languages" };
  if (!isCefr(o.level)) return { ok: false, error: "level must be A1–C2" };
  const R = CONFIG.rewrite;
  const weak = stringList(o.weakConceptIds, R.maxWeakConcepts, (s) => CONCEPT.test(s), (s) => s.toLowerCase());
  if (!weak) return { ok: false, error: `weakConceptIds: up to ${R.maxWeakConcepts} ids like "passe_compose"` };
  const words = stringList(o.targetWords, R.maxTargetWords, (s) => WORD.test(s), (s) => s.normalize("NFC").toLowerCase());
  if (!words) return { ok: false, error: `targetWords: up to ${R.maxTargetWords} single words` };
  const style = stringList(o.styleHints, R.maxStyleHints, (s) => (R.styleHintVocabulary as readonly string[]).includes(s), (s) => s.toLowerCase());
  if (!style) return { ok: false, error: `styleHints: up to ${R.maxStyleHints} from the allowed list` };
  return {
    ok: true,
    tailoring: {
      targetLanguage: o.targetLanguage, nativeLanguage: o.nativeLanguage, level: o.level,
      weakConceptIds: weak, targetWords: words, styleHints: style,
    },
  };
}

/** Canonical form: arrays sorted, so the same tailoring in another order hashes the same. */
export function canonicalTailoring(t: Tailoring): string {
  return JSON.stringify({
    v: CONFIG.rewrite.promptVersion,
    t: t.targetLanguage,
    n: t.nativeLanguage,
    l: t.level,
    c: [...t.weakConceptIds].sort(),
    w: [...t.targetWords].map(fold).sort(),
    s: [...t.styleHints].sort(),
  });
}

export function tailoringHash(t: Tailoring): Promise<string> {
  return sha256Hex(canonicalTailoring(t));
}

/** Cache key of a rewrite: the original and the tailoring hash. No user id is part of it. */
export async function rewriteCacheKey(originalId: string, t: Tailoring): Promise<string> {
  return `${originalId}:${await tailoringHash(t)}`;
}
