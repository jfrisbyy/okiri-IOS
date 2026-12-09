// script_text.ts — the per-language writing-system text policy for the "languages B" set
// (docs/writing-systems.md §3). Pure functions, no I/O, no language branching in callers:
// callers pass a language code and read the policy table below.
//
// What it gives:
//   • `normalizeText`  — NFC, one apostrophe, invisible bidi controls removed, spaces collapsed.
//   • `lowerFor`       — case folding with the language's own casing rules (Turkish İ/ı).
//   • `comparisonKey`  — the key two spellings must share to be the SAME answer (silent folds only).
//   • `looseKey`       — the key with every diacritic and special letter reduced to its base: two
//                        answers that share it differ only in marks.
//   • `compareSpelling`— exact / accepted with a note / wrong marks / different, by the policy.
//   • `wordTokens`     — word tokens that keep combining marks (Devanagari matras, harakat, tone
//                        marks), unlike `text_utils.tokenize`, which splits at every \p{M}.
//
// It does NOT do what needs a dictionary or a model: context restoration of missing marks
// (vi, tr, pl, cs, sk), traditional→simplified Chinese (OpenCC), kana/kanji equivalence,
// segmentation of no-space scripts, Amharic homophone rows, Latin→Cyrillic homoglyphs. Those stay
// with the per-script normalisers of docs/non-latin-foundation.md §7 and the lang-nlp service (§5).
//
// Nothing calls this module yet (docs/writing-systems.md, gap list). The Swift grader must mirror
// the table (docs/writing-systems.md §3.3); tests/script_text_test.ts is the shared fixture list.
// All non-ASCII characters in this file are written as \u escapes on purpose: several are
// invisible (bidi controls, ZWJ, combining marks).

/**
 * How the language's diacritics and special letters are graded.
 * - `graded`: they spell different words. A formal task needs them exactly. A chat task accepts an
 *   answer typed with NO marks at all (with a note: the learner's keyboard), never a wrong mark.
 * - `chatLenient`: a formal task needs them; a chat task accepts any mark difference with a note.
 * - `lenient`: any mark difference is accepted with a note in every task (variable orthography).
 * - `silent`: marks are not part of the comparison at all (folded without a note).
 * - `script`: a non-Latin script; only the silent folds below apply, and the per-script normaliser
 *   of non-latin-foundation.md §7 decides the rest. `compareSpelling` then reports exact,
 *   a listed note swap, or different.
 */
export type MarkPolicy = "graded" | "chatLenient" | "lenient" | "silent" | "script";

export type TaskKind = "formal" | "chat";

export interface ScriptTextPolicy {
  readonly code: string;
  /** ISO 15924 script of the taught orthography. */
  readonly script: string;
  /** BCP 47 tag set on every text run of the language (Han unification needs it for ja, zh). */
  readonly textTag: string;
  readonly rtl: boolean;
  /** False: tap targets and counts need a segmenter, never spaces. */
  readonly usesSpaces: boolean;
  /** Locale for case mapping; "tr" is the one that changes results among these languages. */
  readonly casingLocale: string;
  readonly marks: MarkPolicy;
  /** Compare under NFKC (full-width forms, compatibility characters, presentation forms). */
  readonly nfkc?: boolean;
  /** Characters removed (from the NFD form) before comparison, beyond the bidi controls every language drops. */
  readonly drop?: string;
  /** Look-alike or legacy code points mapped to the canonical letter, silently. */
  readonly lookalikes?: Readonly<Record<string, string>>;
  /** Silent folds applied after case folding (accepted variants that are not errors). */
  readonly silentFolds?: Readonly<Record<string, string>>;
  /** Swaps accepted WITH a note in every task: each maps to a canonical spelling on both sides. */
  readonly noteSwaps?: Readonly<Record<string, string>>;
  /** Special letters that are not base letter + combining mark: their base, for `looseKey`. */
  readonly baseOf?: Readonly<Record<string, string>>;
  /** A1 learners get `lenient` marks (ht judgement call 6). */
  readonly lenientAtA1?: boolean;
  /**
   * Tone marks that may sit on either vowel of a syllable (Vietnamese old and new placement: h\u00F2a and
   * ho\u00E0). For comparison each word's tone mark is moved to the end of the word, so placement never
   * matters and the tone itself still does.
   */
  readonly toneMarks?: string;
  /** In chat tasks a digit standing for a letter inside a word ("y3" for "yɛ"). */
  readonly chatDigitLetters?: Readonly<Record<string, string>>;
  /** Id of the per-script normaliser (non-latin-foundation.md §7) or of the Latin policy. */
  readonly normaliserId: string;
}

// ---------------------------------------------------------------------------------------------
// Shared tables

/** Apostrophe look-alikes, folded to U+0027 for comparison (the display keeps the original). */
const APOSTROPHES = /[\u2019\u2018\u02BC`\u00B4\u201B\u2032]/gu;
/** Bidi controls and marks: never part of a spelling (LRM, RLM, ALM, embeddings, isolates). */
const BIDI_CONTROLS = /[\u200E\u200F\u061C\u202A-\u202E\u2066-\u2069]/gu;
/** Sentence punctuation that carries no meaning at the END of a typed answer, in every script here. */
const TRAILING_PUNCT = /[\s.!?\u2026\u0964\u0965\u1362\u1367\u061F\u3002\uFF01\uFF1F;]+$/u;

/** Open e / open o look-alikes measured in Twi text (docs/languages/tw.md §1). */
const OPEN_VOWEL_LOOKALIKES: Readonly<Record<string, string>> = {
  "\u03B5": "\u025B", // Greek epsilon -> open e
  "\u025C": "\u025B", // reversed open e -> open e
  "\u2107": "\u0190", // Euler constant sign -> capital open e
  "\u2184": "\u0254", // reversed c -> open o
  "\u1D10": "\u0254", // small capital open o -> open o
  "\u2183": "\u0186", // capital reversed c -> capital open o
};

/** Letters with no canonical decomposition, reduced to their base in `looseKey`. */
const SPECIAL_BASES: Readonly<Record<string, string>> = {
  "\u0131": "i", // dotless i
  "\u0111": "d", // d with stroke
  "\u0142": "l", // l with stroke
  "\u0253": "b", // b with hook
  "\u0257": "d", // d with hook
  "\u0199": "k", // k with hook
  "\u01B4": "y", // y with hook
  "\u025B": "e", // open e
  "\u0254": "o", // open o
  "\u014B": "n", // eng
};

const LATIN_DEFAULT = { script: "Latn", rtl: false, usesSpaces: true, casingLocale: "und" } as const;

/** The policy for each of the 28 languages B (docs/writing-systems.md §2). */
export const SCRIPT_TEXT_POLICIES: Readonly<Record<string, ScriptTextPolicy>> = {
  // Slavic, Greek, Turkish
  pl: { ...LATIN_DEFAULT, code: "pl", textTag: "pl", marks: "graded", baseOf: SPECIAL_BASES, normaliserId: "latn-graded-v1" },
  cs: { ...LATIN_DEFAULT, code: "cs", textTag: "cs", marks: "graded", normaliserId: "latn-graded-v1" },
  sk: { ...LATIN_DEFAULT, code: "sk", textTag: "sk", marks: "graded", normaliserId: "latn-graded-v1" },
  hr: {
    ...LATIN_DEFAULT, code: "hr", textTag: "hr", marks: "graded", baseOf: SPECIAL_BASES, normaliserId: "latn-graded-v1",
    // The Unicode digraph letters (DZ/LJ/NJ with caron) are two letters each (docs/languages/hr.md §2.3).
    lookalikes: {
      "\u01C4": "D\u017D", "\u01C5": "D\u017E", "\u01C6": "d\u017E", "\u01C7": "LJ", "\u01C8": "Lj", "\u01C9": "lj",
      "\u01CA": "NJ", "\u01CB": "Nj", "\u01CC": "nj",
    },
    // c-caron typed for c-acute, and d-z-caron for d-stroke: accepted with a note (hr.md §1). The old
    // ASCII "dj" for d-stroke is NOT a character swap ("gdje", "djeca" are standard ijekavian spellings):
    // it belongs in a word-level variant table.
    noteSwaps: { "\u0107": "\u010D", "\u0111": "d\u017E" },
  },
  tr: { ...LATIN_DEFAULT, code: "tr", textTag: "tr", casingLocale: "tr", marks: "graded", baseOf: SPECIAL_BASES, normaliserId: "latn-graded-tr-v1" },
  ru: {
    code: "ru", script: "Cyrl", textTag: "ru", rtl: false, usesSpaces: true, casingLocale: "ru", marks: "script",
    drop: "\u0301\u0300", silentFolds: { "\u0451": "\u0435" }, normaliserId: "ru-cyrl-v1",
  },
  el: {
    code: "el", script: "Grek", textTag: "el", rtl: false, usesSpaces: true, casingLocale: "el", marks: "graded",
    silentFolds: { "\u03C2": "\u03C3" }, normaliserId: "el-grek-v1",
  },
  // Asian
  ja: { code: "ja", script: "Jpan", textTag: "ja", rtl: false, usesSpaces: false, casingLocale: "und", marks: "script", nfkc: true, normaliserId: "ja-jpan-v1" },
  ko: { code: "ko", script: "Kore", textTag: "ko", rtl: false, usesSpaces: true, casingLocale: "und", marks: "script", normaliserId: "ko-hang-v1" },
  zh: { code: "zh", script: "Hans", textTag: "zh-Hans", rtl: false, usesSpaces: false, casingLocale: "und", marks: "script", nfkc: true, normaliserId: "zh-hans-v1" },
  hi: {
    code: "hi", script: "Deva", textTag: "hi", rtl: false, usesSpaces: true, casingLocale: "und", marks: "script",
    drop: "\u200C\u200D", normaliserId: "hi-deva-v1",
  },
  ar: {
    code: "ar", script: "Arab", textTag: "ar", rtl: true, usesSpaces: true, casingLocale: "und", marks: "script", nfkc: true,
    // Tatweel, ZWNJ, ZWJ and the harakat (fathatan..sukun, dagger alef) go silently. The hamza on a seat
    // is NOT a haraka here: it is not dropped, so the alef fold below gives a note (foundation §7.2).
    drop: "\u0640\u200C\u200D\u064B\u064C\u064D\u064E\u064F\u0650\u0651\u0652\u0670",
    lookalikes: {
      "\u0660": "0", "\u0661": "1", "\u0662": "2", "\u0663": "3", "\u0664": "4", "\u0665": "5", "\u0666": "6", "\u0667": "7", "\u0668": "8", "\u0669": "9",
      "\u06F0": "0", "\u06F1": "1", "\u06F2": "2", "\u06F3": "3", "\u06F4": "4", "\u06F5": "5", "\u06F6": "6", "\u06F7": "7", "\u06F8": "8", "\u06F9": "9",
      "\u060C": ",", "\u061B": ";",
    },
    noteSwaps: {
      "\u0623": "\u0627", "\u0625": "\u0627", "\u0622": "\u0627", "\u0671": "\u0627", // alef forms
      "\u0649": "\u064A", "\u0629": "\u0647", // final alef maqsura / ya, ta marbuta / ha
      "\u06CC": "\u064A", "\u06A9": "\u0643", "\u06BE": "\u0647", // Persian/Urdu keyboard letters
    },
    normaliserId: "ar-arab-v1",
  },
  id: { ...LATIN_DEFAULT, code: "id", textTag: "id", marks: "silent", normaliserId: "latn-silent-v1" },
  ms: { ...LATIN_DEFAULT, code: "ms", textTag: "ms", marks: "silent", normaliserId: "latn-silent-v1" },
  vi: { ...LATIN_DEFAULT, code: "vi", textTag: "vi", marks: "graded", baseOf: SPECIAL_BASES,
    // grave, acute, tilde, hook above, dot below: the five written tones (vi.md §2.3).
    toneMarks: "\u0300\u0301\u0303\u0309\u0323", normaliserId: "latn-graded-vi-v1" },
  tl: { ...LATIN_DEFAULT, code: "tl", textTag: "tl", marks: "silent", normaliserId: "latn-silent-v1" },
  ceb: { ...LATIN_DEFAULT, code: "ceb", textTag: "ceb", marks: "silent", normaliserId: "latn-silent-v1" },
  // African and Creole
  sw: { ...LATIN_DEFAULT, code: "sw", textTag: "sw", marks: "silent", normaliserId: "latn-silent-v1" },
  ln: {
    ...LATIN_DEFAULT, code: "ln", textTag: "ln", marks: "silent", lookalikes: OPEN_VOWEL_LOOKALIKES,
    silentFolds: { "\u025B": "e", "\u0254": "o" }, normaliserId: "latn-silent-ln-v1",
  },
  ht: { ...LATIN_DEFAULT, code: "ht", textTag: "ht", marks: "graded", lenientAtA1: true, normaliserId: "latn-graded-v1" },
  jam: { ...LATIN_DEFAULT, code: "jam", textTag: "jam", marks: "silent", normaliserId: "latn-silent-v1" },
  pcm: { ...LATIN_DEFAULT, code: "pcm", textTag: "pcm", marks: "silent", normaliserId: "latn-silent-v1" },
  so: { ...LATIN_DEFAULT, code: "so", textTag: "so", marks: "silent", normaliserId: "latn-silent-v1" },
  tw: {
    ...LATIN_DEFAULT, code: "tw", textTag: "ak", marks: "chatLenient", lookalikes: OPEN_VOWEL_LOOKALIKES, baseOf: SPECIAL_BASES,
    chatDigitLetters: { "3": "\u025B" }, normaliserId: "latn-open-vowels-v1",
  },
  kea: { ...LATIN_DEFAULT, code: "kea", textTag: "kea", marks: "lenient", normaliserId: "latn-lenient-v1" },
  ha: {
    ...LATIN_DEFAULT, code: "ha", textTag: "ha", marks: "chatLenient", baseOf: SPECIAL_BASES,
    // Every glottal-y spelling is one letter: y-hook (Niger, BBC) and 'y (Nigeria) (docs/languages/ha.md §1).
    lookalikes: { "\u01B4": "'y", "\u01B3": "'Y" }, normaliserId: "latn-hooks-ha-v1",
  },
  am: {
    code: "am", script: "Ethi", textTag: "am", rtl: false, usesSpaces: true, casingLocale: "und", marks: "script",
    drop: "\u135D\u135E\u135F\u200C\u200D", // gemination and vowel-length marks (am.md \u00A7E.3)
    lookalikes: { "\u1362": ".", "\u1363": ",", "\u1364": ";", "\u1367": "?", "\u1361": " " },
    normaliserId: "am-ethi-v1",
  },
  zu: { ...LATIN_DEFAULT, code: "zu", textTag: "zu", marks: "silent", normaliserId: "latn-silent-v1" },
};

/** The neutral policy for a code with no entry: NFC, default casing, marks graded. */
export function scriptTextPolicy(code: string): ScriptTextPolicy {
  return Object.prototype.hasOwnProperty.call(SCRIPT_TEXT_POLICIES, code)
    ? SCRIPT_TEXT_POLICIES[code]
    : { ...LATIN_DEFAULT, code, textTag: code, marks: "graded", normaliserId: "latn-graded-v1" };
}

// ---------------------------------------------------------------------------------------------
// Functions

function mapChars(s: string, table: Readonly<Record<string, string>> | undefined): string {
  if (!table) return s;
  let out = s;
  // Longest keys first, so a multi-character key wins over a one-character key.
  for (const key of Object.keys(table).sort((a, b) => b.length - a.length)) out = out.split(key).join(table[key]);
  return out;
}

function dropChars(s: string, chars: string | undefined): string {
  if (!chars) return s;
  return Array.from(s).filter((c) => !chars.includes(c)).join("");
}

/** Each word's tone marks moved to the end of the word (NFD in, NFC out); other marks stay in place. */
function toneMarksToWordEnd(s: string, tones: string): string {
  return s.normalize("NFD").replace(/[\p{L}\p{M}]+/gu, (word) => {
    const letters = Array.from(word);
    return letters.filter((c) => !tones.includes(c)).join("") + letters.filter((c) => tones.includes(c)).join("");
  }).normalize("NFC");
}

/** NFC, one apostrophe, no bidi controls, single spaces, trimmed. The display form is never this. */
export function normalizeText(s: string): string {
  return (s ?? "").normalize("NFC").replace(APOSTROPHES, "'").replace(BIDI_CONTROLS, "").replace(/\s+/gu, " ").trim();
}

/** Lower case with the language's own casing: Turkish I-dot -> i and I -> dotless i, never i + U+0307. */
export function lowerFor(code: string, s: string): string {
  const policy = scriptTextPolicy(code);
  const lowered = policy.casingLocale === "und" ? s.toLowerCase() : s.toLocaleLowerCase(policy.casingLocale);
  let out = lowered.normalize("NFC");
  // A stray combining dot above after i is what locale-blind code leaves from I-dot (tr.md §2.3).
  if (policy.casingLocale === "tr") out = out.replace(/i\u0307/gu, "i");
  return out;
}

/** Upper case with the language's own casing (titles, buttons): Turkish i -> I-dot; Greek drops the tonos. */
export function upperFor(code: string, s: string): string {
  const policy = scriptTextPolicy(code);
  return (policy.casingLocale === "und" ? s.toUpperCase() : s.toLocaleUpperCase(policy.casingLocale)).normalize("NFC");
}

/**
 * The key two spellings must share to be the SAME answer: normalised text, look-alikes mapped,
 * dropped characters removed, cased, silent folds applied, trailing sentence punctuation removed.
 * Marks are kept unless the policy is `silent`.
 */
export function comparisonKey(code: string, s: string, task: TaskKind = "formal"): string {
  const policy = scriptTextPolicy(code);
  let t = normalizeText(s);
  if (policy.nfkc) t = t.normalize("NFKC");
  t = mapChars(t, policy.lookalikes);
  if (task === "chat" && policy.chatDigitLetters) {
    for (const [digit, letter] of Object.entries(policy.chatDigitLetters)) {
      t = t.replace(new RegExp(`(?<=\\p{L})${digit}|${digit}(?=\\p{L})`, "gu"), letter);
    }
  }
  t = dropChars(t.normalize("NFD"), policy.drop).normalize("NFC");
  t = lowerFor(code, t);
  t = mapChars(t, policy.silentFolds);
  if (policy.toneMarks) t = toneMarksToWordEnd(t, policy.toneMarks);
  if (policy.marks === "silent") t = t.normalize("NFD").replace(/\p{M}+/gu, "").normalize("NFC");
  return t.replace(TRAILING_PUNCT, "").trim();
}

/** `comparisonKey` with every mark removed and every special letter reduced to its base. */
export function looseKey(code: string, s: string, task: TaskKind = "formal"): string {
  const policy = scriptTextPolicy(code);
  const stripped = comparisonKey(code, s, task).normalize("NFD").replace(/\p{M}+/gu, "").normalize("NFC");
  return mapChars(stripped, policy.baseOf);
}

/** True when a comparison key carries any mark or special letter (an answer "typed with its accents"). */
export function hasMarks(code: string, key: string): boolean {
  const policy = scriptTextPolicy(code);
  if (/\p{M}/u.test(key.normalize("NFD"))) return true;
  return Object.keys(policy.baseOf ?? {}).some((c) => key.includes(c));
}

export type SpellingVerdict =
  | { readonly verdict: "exact" }
  | { readonly verdict: "acceptedWithNote"; readonly note: "marksMissing" | "marksDiffer" | "variantSpelling" }
  | { readonly verdict: "wrongMarks" }
  | { readonly verdict: "different" };

/**
 * Compares a typed answer with ONE expected spelling under the language's policy. Callers loop over
 * the accepted forms. A wrong mark is never "close" in a `graded` language (vi má is not mà).
 * `level` is the learner's CEFR level ("A1"…), used only by `lenientAtA1`.
 */
export function compareSpelling(
  code: string, expected: string, typed: string, task: TaskKind = "formal", level?: string,
): SpellingVerdict {
  const policy = scriptTextPolicy(code);
  const ke = comparisonKey(code, expected, task);
  const kt = comparisonKey(code, typed, task);
  if (kt === "") return { verdict: "different" };
  if (ke === kt) return { verdict: "exact" };
  if (policy.noteSwaps && mapChars(ke, policy.noteSwaps) === mapChars(kt, policy.noteSwaps)) {
    return { verdict: "acceptedWithNote", note: "variantSpelling" };
  }
  if (policy.marks === "script" || policy.marks === "silent") return { verdict: "different" };
  if (looseKey(code, expected, task) !== looseKey(code, typed, task)) return { verdict: "different" };
  // Same letters; only marks or special letters differ.
  const marks: MarkPolicy = policy.lenientAtA1 && level === "A1" ? "lenient" : policy.marks;
  const note = hasMarks(code, kt) ? "marksDiffer" : "marksMissing";
  switch (marks) {
    case "lenient":
      return { verdict: "acceptedWithNote", note };
    case "chatLenient":
      return task === "chat" ? { verdict: "acceptedWithNote", note } : { verdict: "wrongMarks" };
    default: // graded
      return task === "chat" && note === "marksMissing" ? { verdict: "acceptedWithNote", note } : { verdict: "wrongMarks" };
  }
}

/** True when tap targets and counts in this language must come from a segmenter, never spaces. */
export function needsSegmenter(code: string): boolean {
  return !scriptTextPolicy(code).usesSpaces;
}

/**
 * Lower-cased word tokens that KEEP combining marks (matras, harakat, tone marks), with inner
 * apostrophes and hyphens joined, and a leading 'y kept for Hausa. For a no-space script
 * (`needsSegmenter`) the result is runs of script, not words: callers must use segments instead.
 */
export function wordTokens(code: string, s: string): string[] {
  const t = lowerFor(code, normalizeText(s));
  const lead = code === "ha" ? "(?:'(?=y))?" : "";
  const word = new RegExp(`${lead}[\\p{L}\\p{N}][\\p{L}\\p{M}\\p{N}]*(?:['\\-][\\p{L}\\p{N}][\\p{L}\\p{M}\\p{N}]*)*`, "gu");
  return t.match(word) ?? [];
}
