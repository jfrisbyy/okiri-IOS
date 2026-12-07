// lexicon_api.ts — the `lexicon` Edge Function's request and answer (FE-5; pure).
//
//   POST /functions/v1/lexicon  { "language": "<code>", "forms": ["…", …] }
//   →    { "language": "<code>", "lexiconVersion": 1 | null,
//          "items": [{ "form": "…", "lemmaId": 123 | null, "band": 1…8 | null }] }
//
// Used only where a word reaches the device without a clip's `lex.forms`
// (build plan FE-5): a captured word outside a clip (tap-to-learn on news,
// the translator, search) and stamping Okiri's own foundation items at build
// time (ios/tools/stamp_foundation_lemmas.py). It answers ids and BANDS only —
// never ranks — and stores and logs nothing about the forms.
//
// A form is one written word as the learner met it. A clitic written onto it
// is split off and the word itself is answered (the language plug-in's rules);
// a hyphen compound the lexicon does not list is answered by its last part;
// anything with a space (a phrase) is not a lemma and is answered null.

import type { LanguagePlugin } from "./lang/plugin.ts";
import { lexicalRules, lookupForms, resolveTokens, textTokens } from "./lemmatise.ts";
import type { LemmatiseConfig } from "./lemmatise.ts";
import type { LexiconView } from "./lexicon.ts";

/** One answered form. */
export interface LexiconAnswerItem {
  /** The form exactly as the request sent it. */
  form: string;
  /** Its lemma's opaque id; null when the lexicon has no reading (or the language no lexicon). */
  lemmaId: number | null;
  /** Its lemma's frequency band 1…8; null with the id. */
  band: number | null;
}

/** The function's limits (CONFIG.lexicon). */
export interface LexiconApiLimits {
  functionMaxForms: number;
  functionMaxFormChars: number;
}

export type LexiconRequestParse =
  | { ok: true; value: { language: unknown; forms: string[] } }
  | { ok: false; error: string };

/** Validates a request body: `forms` is 1…max strings of 1…maxChars characters; `language` is resolved by the caller. */
export function parseLexiconRequest(body: unknown, limits: LexiconApiLimits): LexiconRequestParse {
  if (typeof body !== "object" || body === null || Array.isArray(body)) return { ok: false, error: "body must be an object" };
  const { forms, language } = body as Record<string, unknown>;
  if (!Array.isArray(forms) || forms.length === 0) return { ok: false, error: "forms must be a non-empty array" };
  if (forms.length > limits.functionMaxForms) return { ok: false, error: `at most ${limits.functionMaxForms} forms` };
  for (const f of forms) {
    if (typeof f !== "string" || f.trim() === "") return { ok: false, error: "every form must be a non-empty string" };
    if ([...f].length > limits.functionMaxFormChars) return { ok: false, error: `forms are at most ${limits.functionMaxFormChars} characters` };
  }
  return { ok: true, value: { language, forms: forms as string[] } };
}

/** The forms a lexicon must hold before `answerForms` (clitic pieces, whole compounds and their parts). */
export function answerLookupForms(forms: readonly string[], plugin: LanguagePlugin): string[] {
  const rules = lexicalRules(plugin);
  const out = new Set<string>();
  for (const f of forms) if (!/\s/u.test(f.trim())) for (const x of lookupForms(textTokens([f.trim()], rules), rules)) out.add(x);
  return [...out];
}

/** Answers each form (see the header for the rules). */
export function answerForms(forms: readonly string[], lexicon: LexiconView | null, plugin: LanguagePlugin, cfg: LemmatiseConfig): LexiconAnswerItem[] {
  const rules = lexicalRules(plugin);
  return forms.map((form) => {
    const none = { form, lemmaId: null, band: null };
    const trimmed = form.trim();
    if (!lexicon || /\s/u.test(trimmed)) return none;
    // One written word: a lone token is never "inside a sentence", so no name rule applies.
    const resolved = resolveTokens(textTokens([trimmed], rules), lexicon, rules, cfg);
    for (let i = resolved.length - 1; i >= 0; i--) {
      const r = resolved[i];
      if (r.kind === "lemma" && r.reading) return { form, lemmaId: r.reading.lemmaId, band: r.reading.band };
      if (r.kind === "oov" || r.kind === "name") return none; // the word itself is unknown: never fall back to its clitic
    }
    return none;
  });
}
