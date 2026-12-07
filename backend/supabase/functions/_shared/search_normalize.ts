// search_normalize.ts — learner search queries, normalised (pure).
//
// Two forms come out of one typed query:
//  • `query`: what is sent to YouTube and to the pool's full-text search —
//    Unicode NFC, typographic apostrophes and dashes unified, control
//    characters and stray punctuation removed, whitespace collapsed, lower
//    case. Accents are KEPT ("où" and "ou" differ).
//  • `cacheKey`: the shared-cache key — `query` with diacritics folded, so
//    "pâtes" and "pates" share one cached YouTube answer (YouTube's own search
//    folds accents too).
//
// Privacy (docs/redesign-pass3-notes.md, smart search): search history stays
// on the device. The backend stores only the normalised query in the shared
// cache, never with a user id.

export interface NormalisedQuery {
  query: string;
  cacheKey: string;
}

export type NormaliseResult =
  | { ok: true; value: NormalisedQuery }
  | { ok: false; reason: "empty" | "too_short" | "too_long" };

const APOSTROPHES = /[‘’ʼ`´]/gu; // ‘ ’ ʼ ` ´ → '
const DASHES = /[‐-―−]/gu;                  // ‐ ‑ ‒ – — ― − → -
const CONTROL = /[\p{Cc}\p{Cf}]/gu;
// Keep letters, numbers, marks, whitespace, apostrophes, hyphens and a few query characters.
const DISALLOWED = /[^\p{L}\p{M}\p{N}\s'\-+#&]/gu;

/** Normalise a typed query; a query outside the length limits is refused. */
export function normaliseQuery(raw: string, minChars: number, maxChars: number): NormaliseResult {
  let q = (raw ?? "").normalize("NFC");
  q = q.replace(APOSTROPHES, "'").replace(DASHES, "-").replace(CONTROL, " ");
  q = q.replace(DISALLOWED, " ");
  // A lone apostrophe or hyphen between spaces carries nothing.
  q = q.replace(/(^|\s)['\-]+(?=\s|$)/gu, " ");
  q = q.replace(/\s+/gu, " ").trim().toLocaleLowerCase("fr");
  if (q === "") return { ok: false, reason: "empty" };
  if (Array.from(q).length < minChars) return { ok: false, reason: "too_short" };
  if (Array.from(q).length > maxChars) return { ok: false, reason: "too_long" };
  return { ok: true, value: { query: q, cacheKey: foldDiacritics(q) } };
}

/** Diacritics removed ("é" → "e", "œ" kept as is: it is a letter, not an accent). */
export function foldDiacritics(text: string): string {
  return text.normalize("NFD").replace(/\p{M}+/gu, "").normalize("NFC");
}
