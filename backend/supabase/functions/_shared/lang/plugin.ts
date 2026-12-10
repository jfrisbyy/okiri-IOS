// lang/plugin.ts — the per-language plug-in interface (FE-21; build plan §2.15).
//
// CONFIG.languages[code] holds a language's DATA (regions, charts, band edges);
// a plug-in holds its CODE: how text is split into tokens, which varieties it
// serves, and (FE-14) how a news summary is prompted. One file per language,
// `_shared/lang/<code>.ts`, registered in `_shared/lang/index.ts`. Engine code
// asks for `languagePlugin(code)` and never branches on a language itself.
//
// A language with no plug-in can still be configured: it then falls back to
// the language-neutral tokeniser, and its lexicon/summary features stay off
// until a plug-in lands (graceful degradation, §2.15).

export interface LanguagePlugin {
  /** ISO 639 code; equals the CONFIG.languages key. */
  code: string;
  /** Version-stamped id of the tokeniser, stored with every lexical profile (CONFIG.languages[code].tokenizerId). */
  tokenizerId: string;
  /** Lower-cased word tokens of a text, split by the language's own rules (elision, clitics…). */
  tokenize(text: string): string[];
  /**
   * The summary prompt template for Okiri news summaries in this language
   * (FE-14). Null until FE-14 writes it: summaries are then not generated.
   */
  summaryPromptTemplate: string | null;
  /**
   * FE-5: how the lemmatiser (`_shared/lemmatise.ts`) reads this language's words.
   * Absent → `NEUTRAL_LEXICAL_RULES`: no clitics, hyphen compounds split, no
   * context preference. Rules only — the words themselves come from the lexicon.
   */
  lexical?: LexicalRules;
  /** Optional source analysis. Lexical tokens do not supply source ranges. */
  segmentSource?(cue: SourceTextCue): SourceSegmentation | undefined | Promise<SourceSegmentation | undefined>;
}

/** Identifies an immutable cue text revision within a target and item. */
export interface SourceTextReference {
  readonly targetLanguage: string;
  readonly itemId: string;
  readonly cueId: string;
  readonly textRevision: string;
  /** Language of the exact display text, including when it differs from the target. */
  readonly sourceLanguage: string;
}

export interface SourceTextCue {
  readonly reference: SourceTextReference;
  readonly text: string;
}

/** Nonempty, half-open UTF-16 code-unit bounds in logical order over the exact original text. */
export interface SourceTextSpan {
  readonly reference: SourceTextReference;
  readonly offsetUnit: "utf16";
  readonly start: number;
  readonly end: number;
}

export interface SourceSegment {
  readonly start: number;
  readonly end: number;
  readonly surface: string;
}

/** A batch of ordered, disjoint linguistic ranges at a single level of analysis. */
export interface SourceSegmentation {
  readonly reference: SourceTextReference;
  readonly offsetUnit: "utf16";
  /** Versioned identifier of the analyser and its data. */
  readonly segmenterId: string;
  readonly granularity: "word" | "morpheme";
  readonly segments: readonly SourceSegment[];
}

export type SourceSegmentationResult =
  | { readonly status: "available"; readonly segmentation: SourceSegmentation }
  | { readonly status: "unavailable"; readonly reason: "no_segmenter" | "no_segments" | "invalid_segments" | "segmenter_failed" };

/** A language's word-splitting rules for the lemmatiser (FE-5). Classification of closed grammatical classes only. */
export interface LexicalRules {
  /**
   * Splits one lower-cased word at the language's clitic boundaries ("x'y" → ["x'", "y"] for
   * French elision). The pieces must concatenate back to the input (apostrophes normalised to ').
   */
  splitClitics(token: string): string[];
  /** Hyphen-compound parts that only join (French euphonic "t" in "a-t-il"): dropped, never looked up. */
  hyphenJoiners: readonly string[];
  /** Whether a determiner or pronoun before a form picks between its readings (vocabulary plan §2.1). */
  contextPreference: boolean;
  /** Whether the script has letter case, so a capital inside a sentence can mark a name. */
  hasCase: boolean;
  /**
   * Title abbreviations written before a name (lower case, without the dot): capitalised, they do
   * not end a sentence, and the capitalised word after one is a name. A closed class.
   */
  titleAbbreviations?: readonly string[];
}

/** The rules of a language with no lexical plug-in yet. */
export const NEUTRAL_LEXICAL_RULES: LexicalRules = {
  splitClitics: (token: string) => [token],
  hyphenJoiners: [],
  contextPreference: false,
  hasCase: true,
};
