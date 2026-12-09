// lemmatise.ts — tokenisation, lemmatisation and the per-item lexical profile (FE-5; pure).
//
// Text in, opaque lemma ids and frequency bands out. Language-neutral: every
// language rule comes from the language's plug-in (`plugin.lexical`, e.g.
// French elision in `_shared/lang/fr.ts`) and every word from the lexicon
// (`LexiconView`, loaded from `lemma_forms`). Nothing here names a language
// or holds a word list (workplan: no authored target-language text).
//
// Pipeline (vocabulary plan §2.1, build plan FE-5):
//   1. tokens — whitespace split, edge punctuation stripped, letter case and
//      sentence position kept, apostrophes and Unicode hyphens normalised,
//      clitics split off by the plug-in, digits classed as numbers; the
//      plug-in's title abbreviations ("x." before a name) do not end a sentence;
//   2. readings — an elided form the lexicon lists whole ("x'y") is put back
//      together; a hyphen compound the lexicon lists stays whole, any other
//      is split at its hyphens (the plug-in's joiners dropped); lookups use
//      the lexicon key (`normaliseForm`: ligatures folded as the build tool does);
//   3. names — a capitalised word inside a sentence (not after . ! ? …) is a
//      name when it has no reading or only a rare one (CONFIG.lexicon.nameMinBand);
//      a capitalised word right after a title abbreviation is always a name;
//   4. choice — the reading with the largest share of the form, except that
//      after a determiner a noun/adjective reading and after a pronoun a
//      verb reading wins when it carries ≥ preferenceMinShare of the top share;
//      after a pronoun, a form with an object-clitic reading (objectCliticPos)
//      directly before a form with a verb reading is that clitic, and the verb
//      preference carries over to the next form ("subject + object + verb");
//   5. profile — for the PLAYED window (clips), the whole Short or an article:
//      unique lemma ids with token counts and bands, the form map (form → the
//      lemma it resolved to most often), band shares, words and syllables per
//      second, and the token classes (lemma, name, number, out-of-lexicon).

import { LEX_BAND_MAX } from "./feed_v2_contract.ts";
import type { FeedLexProfile } from "./feed_v2_contract.ts";
import type { LanguagePlugin, LexicalRules } from "./lang/plugin.ts";
import { NEUTRAL_LEXICAL_RULES } from "./lang/plugin.ts";
import { isRareBand, normaliseForm, normaliseWritten } from "./lexicon.ts";
import type { FormReading, LexiconView } from "./lexicon.ts";
import type { TranscriptSegment } from "./types.ts";

/** The lemmatiser's tunables (CONFIG.lexicon). */
export interface LemmatiseConfig {
  formMapMaxEntries: number;
  maxLemmasPerItem: number;
  nameMinBand: number;
  preferenceMinShare: number;
  nominalContextPos: readonly string[];
  nominalPos: readonly string[];
  verbalContextPos: readonly string[];
  verbalPos: readonly string[];
  /** Parts of speech of an object clitic: after a pronoun and before a verb, such a reading wins (rule 4). */
  objectCliticPos: readonly string[];
  spsMinKnownShare: number;
}

/** One token of running text. */
export interface TextToken {
  /** Lower-cased, NFC, apostrophes normalised to '. */
  form: string;
  /** The token as written (same span), for letter case. */
  surface: string;
  /** "word" (holds a letter) or "number" (digits only, with . or , separators). */
  kind: "word" | "number";
  /** First token of a sentence (start of text, or after . ! ? …). */
  sentenceInitial: boolean;
  /**
   * On the first piece of a word the plug-in split at its clitics ("d'accord" → "d'", "accord"):
   * the whole word and how many pieces follow from here (this one included). The lemmatiser
   * puts the pieces back together when the lexicon lists the whole form (rule 2).
   */
  elided?: { form: string; surface: string; pieces: number };
  /** Right after a title abbreviation of the plug-in ("x. Name"): a capitalised word here is a name (rule 3). */
  afterTitle?: boolean;
}

/** One resolved token. */
export interface ResolvedToken {
  form: string;
  kind: "lemma" | "name" | "number" | "oov";
  /** The chosen reading (kind "lemma"). */
  reading?: FormReading;
}

const SENTENCE_END = /[.!?…]+["»”’)\]]*$/u;
const EDGE = /^[^\p{L}\p{N}]+|[^\p{L}\p{N}]+$/gu;
const HAS_WORD = /[\p{L}\p{N}]/u;
const HAS_LETTER = /\p{L}/u;
const UPPER_START = /^\p{Lu}/u;

/** The plug-in's lexical rules, or the neutral ones. */
export function lexicalRules(plugin: LanguagePlugin): LexicalRules {
  return plugin.lexical ?? NEUTRAL_LEXICAL_RULES;
}

/**
 * Tokens of a run of texts (caption lines in order, or an article's paragraphs). Sentence
 * position carries across lines: captions break mid-sentence.
 */
export function textTokens(texts: readonly string[], rules: LexicalRules): TextToken[] {
  const out: TextToken[] = [];
  const titles = rules.titleAbbreviations ?? [];
  let atSentenceStart = true;
  let afterTitle = false;
  for (const text of texts) {
    for (const raw of text.split(/\s+/u)) {
      if (raw === "") continue;
      const stripped = raw.replace(EDGE, "");
      // A capitalised title abbreviation ("x." before a name) is not the end of a sentence.
      const isTitle = stripped !== "" && UPPER_START.test(stripped) && titles.includes(normaliseWritten(stripped)) &&
        /^[^\p{L}\p{N}]*[\p{L}]+\.?$/u.test(raw);
      const endsSentence = !isTitle && SENTENCE_END.test(raw);
      if (stripped !== "" && HAS_WORD.test(stripped)) {
        const lower = normaliseWritten(stripped);
        const title = afterTitle ? { afterTitle: true } : {};
        if (!HAS_LETTER.test(lower)) {
          out.push({ form: lower, surface: stripped, kind: "number", sentenceInitial: atSentenceStart, ...title });
        } else {
          // Clitic pieces concatenate back to the token, so the written span of each is a slice.
          const pieces = rules.splitClitics(lower);
          const kept = pieces.filter((p) => p !== "").length;
          let offset = 0, first = true;
          pieces.forEach((piece, i) => {
            const surface = stripped.slice(offset, offset + piece.length);
            offset += piece.length;
            if (piece === "") return;
            const token: TextToken = { form: piece, surface, kind: "word", sentenceInitial: atSentenceStart && i === 0 };
            if (first) {
              if (kept > 1) token.elided = { form: lower, surface: stripped, pieces: kept };
              if (afterTitle) token.afterTitle = true;
            }
            first = false;
            out.push(token);
          });
        }
        atSentenceStart = false;
        afterTitle = isTitle;
      }
      if (endsSentence) atSentenceStart = true;
    }
  }
  return out;
}

/** Every distinct lexicon key a lookup needs for these tokens: whole forms, whole elided forms and hyphen parts. */
export function lookupForms(tokens: readonly TextToken[], rules: LexicalRules): string[] {
  const forms = new Set<string>();
  for (const t of tokens) {
    if (t.kind !== "word") continue;
    forms.add(normaliseForm(t.form));
    if (t.elided) forms.add(normaliseForm(t.elided.form));
    if (t.form.includes("-")) for (const part of hyphenParts(t.form, rules)) forms.add(normaliseForm(part));
  }
  return [...forms];
}

function hyphenParts(form: string, rules: LexicalRules): string[] {
  return form.split("-").filter((p) => p !== "" && !rules.hyphenJoiners.includes(p));
}

/** Puts back together the clitic pieces of a word whose whole form the lexicon lists ("d'accord"; rule 2). */
export function joinListedElisions(tokens: readonly TextToken[], lexicon: LexiconView): TextToken[] {
  const out: TextToken[] = [];
  for (let i = 0; i < tokens.length; i++) {
    const t = tokens[i];
    const e = t.elided;
    if (e && e.pieces > 1 && i + e.pieces <= tokens.length && lexicon.readings(e.form).length > 0) {
      const joined: TextToken = { form: e.form, surface: e.surface, kind: "word", sentenceInitial: t.sentenceInitial };
      if (t.afterTitle) joined.afterTitle = true;
      out.push(joined);
      i += e.pieces - 1;
      continue;
    }
    out.push(t);
  }
  return out;
}

/** Splits word tokens the lexicon does not list whole at their hyphens, after joining listed elisions (rule 2). */
export function expandCompounds(tokens: readonly TextToken[], lexicon: LexiconView, rules: LexicalRules): TextToken[] {
  const out: TextToken[] = [];
  for (const t of joinListedElisions(tokens, lexicon)) {
    if (t.kind !== "word" || !t.form.includes("-") || lexicon.readings(t.form).length > 0) {
      out.push(t);
      continue;
    }
    // Surfaces follow the parts in order (case of each part's own first letter).
    const surfaces = t.surface.split(/[-‐‑]/u);
    const forms = t.form.split("-");
    forms.forEach((part, i) => {
      if (part === "" || rules.hyphenJoiners.includes(part) || !HAS_WORD.test(part)) return;
      const piece: TextToken = { form: part, surface: surfaces[i] ?? part, kind: HAS_LETTER.test(part) ? "word" : "number", sentenceInitial: t.sentenceInitial && i === 0 };
      if (t.afterTitle && i === 0) piece.afterTitle = true;
      out.push(piece);
    });
  }
  return out;
}

/** Chooses a form's reading (rule 4); null when the form has none. */
export function chooseReading(
  readings: readonly FormReading[],
  previousPos: string | null,
  rules: LexicalRules,
  cfg: LemmatiseConfig,
): FormReading | null {
  if (readings.length === 0) return null;
  const top = readings.reduce((best, r) => (r.share > best.share || (r.share === best.share && r.lemmaId < best.lemmaId) ? r : best));
  if (!rules.contextPreference || previousPos === null) return top;
  let preferred: readonly string[] | null = null;
  if (cfg.nominalContextPos.includes(previousPos)) preferred = cfg.nominalPos;
  else if (cfg.verbalContextPos.includes(previousPos)) preferred = cfg.verbalPos;
  if (!preferred) return top;
  const floor = top.share * cfg.preferenceMinShare;
  let best: FormReading | null = null;
  for (const r of readings) {
    if (!preferred.includes(r.pos) || r.share < floor) continue;
    if (!best || r.share > best.share || (r.share === best.share && r.lemmaId < best.lemmaId)) best = r;
  }
  return best ?? top;
}

/**
 * The object-clitic reading of a form (rule 4), or null: after a pronoun (verbalContextPos), a form
 * whose chosen reading is not already verbal, that has an `objectCliticPos` reading carrying
 * ≥ preferenceMinShare of its top share, and that comes directly before a form with such a verb
 * reading, is the clitic ("on le fait": le is the object, fait the verb).
 */
export function objectCliticReading(
  readings: readonly FormReading[],
  chosen: FormReading | null,
  previousPos: string | null,
  nextReadings: readonly FormReading[],
  rules: LexicalRules,
  cfg: LemmatiseConfig,
): FormReading | null {
  if (!rules.contextPreference || previousPos === null || !cfg.verbalContextPos.includes(previousPos)) return null;
  if (!chosen || cfg.verbalPos.includes(chosen.pos) || cfg.objectCliticPos.includes(chosen.pos)) return null;
  const shareFloor = (rs: readonly FormReading[]) => Math.max(...rs.map((r) => r.share)) * cfg.preferenceMinShare;
  if (nextReadings.length === 0) return null;
  const nextFloor = shareFloor(nextReadings);
  if (!nextReadings.some((r) => cfg.verbalPos.includes(r.pos) && r.share >= nextFloor)) return null;
  const floor = shareFloor(readings);
  let best: FormReading | null = null;
  for (const r of readings) {
    if (!cfg.objectCliticPos.includes(r.pos) || r.share < floor) continue;
    if (!best || r.share > best.share || (r.share === best.share && r.lemmaId < best.lemmaId)) best = r;
  }
  return best;
}

/** Resolves tokens to lemmas, names, numbers and out-of-lexicon words (rules 2–4). */
export function resolveTokens(tokens: readonly TextToken[], lexicon: LexiconView, rules: LexicalRules, cfg: LemmatiseConfig): ResolvedToken[] {
  const out: ResolvedToken[] = [];
  let previousPos: string | null = null;
  const expanded = expandCompounds(tokens, lexicon, rules);
  for (let i = 0; i < expanded.length; i++) {
    const t = expanded[i];
    if (t.kind === "number") {
      out.push({ form: t.form, kind: "number" });
      previousPos = null;
      continue;
    }
    const readings = lexicon.readings(t.form);
    if (rules.hasCase && t.afterTitle && UPPER_START.test(t.surface)) {
      out.push({ form: t.form, kind: "name" });
      previousPos = null;
      continue;
    }
    const capitalisedInside = rules.hasCase && !t.sentenceInitial && UPPER_START.test(t.surface);
    if (capitalisedInside) {
      const commonest = readings.reduce((m, r) => Math.min(m, r.band), Number.POSITIVE_INFINITY);
      if (readings.length === 0 || commonest >= cfg.nameMinBand) {
        out.push({ form: t.form, kind: "name" });
        previousPos = null;
        continue;
      }
    }
    const chosen: FormReading | null = chooseReading(readings, previousPos, rules, cfg);
    const next = expanded[i + 1];
    const nextReadings = next && next.kind === "word" ? lexicon.readings(next.form) : [];
    // An object clitic reads as a pronoun, so the verb preference carries over to the next form.
    const reading: FormReading | null = objectCliticReading(readings, chosen, previousPos, nextReadings, rules, cfg) ?? chosen;
    if (!reading) {
      out.push({ form: t.form, kind: "oov" });
      previousPos = null;
      continue;
    }
    out.push({ form: t.form, kind: "lemma", reading });
    previousPos = reading.pos;
  }
  return out;
}

/** Counts of each token class in a profile (coverage inputs the wire does not carry; stored as `videos.lex_stats`). */
export interface LexTokenStats {
  /** Word and number tokens. */
  words: number;
  /** Tokens resolved to a lemma. */
  lemmas: number;
  /** Tokens read as names (counted as known for coverage, as the research does). */
  names: number;
  /** Digit tokens. */
  numbers: number;
  /** Word tokens with no reading that are not names: out of the lexicon (rare, foreign or misspelt). */
  oov: number;
  /** Words per second over the span (null for text). */
  wps: number | null;
}

/** A lexical profile, server side: the wire fields plus what is stored beside them. */
export interface LexicalProfile {
  lemmaIds: number[];
  counts: number[];
  bands: number[];
  forms: Record<string, number>;
  /** Share of lemma + out-of-lexicon tokens per band 1…8 (out-of-lexicon counts in band 8); all 0 with no such tokens. */
  bandShares: number[];
  /** Lemma tokens per band 1…8 (every lemma token, kept or truncated; out-of-lexicon tokens not included). */
  bandTokens: number[];
  stats: LexTokenStats;
  /** Syllables per second; null without a span or with too few syllable counts. */
  sps: number | null;
  /** Lemmas and forms dropped by the size caps (0 normally). */
  truncated: { lemmas: number; forms: number };
}

/** Options of one profile. */
export interface ProfileOptions {
  plugin: LanguagePlugin;
  cfg: LemmatiseConfig;
  /** Seconds of speech the tokens span (null for an article). */
  spanSeconds: number | null;
}

/** The profile of resolved tokens (rule 5). */
export function profileOfResolved(resolved: readonly ResolvedToken[], opts: { cfg: LemmatiseConfig; spanSeconds: number | null }): LexicalProfile {
  const { cfg, spanSeconds } = opts;
  const byLemma = new Map<number, { count: number; band: number; firstSeen: number }>();
  const formVotes = new Map<string, Map<number, number>>();
  const formTokens = new Map<string, number>();
  const bandTokens = new Array<number>(LEX_BAND_MAX).fill(0);
  const stats: LexTokenStats = { words: 0, lemmas: 0, names: 0, numbers: 0, oov: 0, wps: null };
  let syllables = 0;
  let syllableTokens = 0;
  let wordTokens = 0;

  resolved.forEach((t, index) => {
    stats.words++;
    if (t.kind === "number") { stats.numbers++; return; }
    wordTokens++;
    if (t.kind === "name") { stats.names++; return; }
    if (t.kind === "oov" || !t.reading) { stats.oov++; return; }
    const r = t.reading;
    stats.lemmas++;
    bandTokens[r.band - 1]++;
    if (r.syllables !== null && r.syllables > 0) { syllables += r.syllables; syllableTokens++; }
    const entry = byLemma.get(r.lemmaId) ?? { count: 0, band: r.band, firstSeen: index };
    entry.count++;
    byLemma.set(r.lemmaId, entry);
    const votes = formVotes.get(t.form) ?? new Map<number, number>();
    votes.set(r.lemmaId, (votes.get(r.lemmaId) ?? 0) + 1);
    formVotes.set(t.form, votes);
    formTokens.set(t.form, (formTokens.get(t.form) ?? 0) + 1);
  });

  // Lemmas: most frequent first (ties: first heard), capped.
  const lemmas = [...byLemma.entries()].sort((a, b) => b[1].count - a[1].count || a[1].firstSeen - b[1].firstSeen);
  const kept = lemmas.slice(0, Math.max(0, cfg.maxLemmasPerItem));
  const keptIds = new Set(kept.map(([id]) => id));

  // Forms: each to the lemma it resolved to most often (ties: the smaller id), most frequent forms first, capped.
  const formEntries: Array<[string, number, number]> = [];
  for (const [form, votes] of formVotes) {
    let bestId = -1, bestVotes = -1;
    for (const [id, n] of votes) if (n > bestVotes || (n === bestVotes && id < bestId)) { bestId = id; bestVotes = n; }
    if (keptIds.has(bestId)) formEntries.push([form, bestId, formTokens.get(form) ?? 0]);
  }
  formEntries.sort((a, b) => b[2] - a[2] || (a[0] < b[0] ? -1 : a[0] > b[0] ? 1 : 0));
  const keptForms = formEntries.slice(0, Math.max(0, cfg.formMapMaxEntries));
  const forms: Record<string, number> = {};
  for (const [form, id] of keptForms) forms[form] = id;

  const banded = stats.lemmas + stats.oov;
  const span = spanSeconds !== null && spanSeconds > 0 ? spanSeconds : null;
  stats.wps = span === null ? null : stats.words / span;
  const sps = span !== null && wordTokens > 0 && syllableTokens / wordTokens >= cfg.spsMinKnownShare
    // Unknown tokens are counted at the known tokens' mean syllable count.
    ? (syllables / syllableTokens) * wordTokens / span
    : null;

  return {
    lemmaIds: kept.map(([id]) => id),
    counts: kept.map(([, e]) => e.count),
    bands: kept.map(([, e]) => e.band),
    forms,
    bandShares: bandTokens.map((n, i) => (banded > 0 ? (n + (i === LEX_BAND_MAX - 1 ? stats.oov : 0)) / banded : 0)),
    bandTokens,
    stats,
    sps,
    truncated: { lemmas: lemmas.length - kept.length, forms: formEntries.length - keptForms.length },
  };
}

/** The lexical profile of a run of texts (an article, or caption lines already cut to the window). */
export function lexicalProfile(texts: readonly string[], lexicon: LexiconView, opts: ProfileOptions): LexicalProfile {
  const rules = lexicalRules(opts.plugin);
  const resolved = resolveTokens(textTokens(texts, rules), lexicon, rules, opts.cfg);
  return profileOfResolved(resolved, { cfg: opts.cfg, spanSeconds: opts.spanSeconds });
}

/** Seconds the segments span (first start to last end), or null when empty. */
export function segmentSpan(segments: readonly TranscriptSegment[]): number | null {
  if (segments.length === 0) return null;
  const start = Math.min(...segments.map((s) => s.start));
  const end = Math.max(...segments.map((s) => s.start + Math.max(0, s.duration)));
  return end > start ? end - start : null;
}

/** The lexical profile of transcript segments (the played window of a clip, or a whole Short). */
export function segmentsProfile(segments: readonly TranscriptSegment[], lexicon: LexiconView, opts: Omit<ProfileOptions, "spanSeconds">): LexicalProfile {
  const lines = segments.filter((s) => s.text.trim() !== "");
  return lexicalProfile(lines.map((s) => s.text), lexicon, { ...opts, spanSeconds: segmentSpan(lines) });
}

/** The lookup forms of transcript segments (what a `LexiconView` must hold before `segmentsProfile`). */
export function segmentsLookupForms(segments: readonly TranscriptSegment[], plugin: LanguagePlugin): string[] {
  const rules = lexicalRules(plugin);
  return lookupForms(textTokens(segments.map((s) => s.text), rules), rules);
}

/** The wire `lex` of a profile (feed_v2_contract FeedLexProfile): ids, counts, bands, forms, rates. Never a rank. */
export function toWireLex(profile: LexicalProfile): FeedLexProfile {
  return {
    lemmaIds: [...profile.lemmaIds],
    counts: [...profile.counts],
    bands: [...profile.bands],
    forms: { ...profile.forms },
    wps: profile.stats.wps,
    sps: profile.sps,
  };
}

/**
 * Share of rare tokens for the difficulty estimate (FE-5: rarity reads lemma bands): lemma tokens
 * in bands above the rank threshold's band, plus out-of-lexicon tokens, over lemma and
 * out-of-lexicon tokens (names and numbers are not rated). Null with no such tokens.
 */
export function rareShareOf(profile: LexicalProfile, thresholdRank: number, edges: readonly number[]): number | null {
  const denominator = profile.stats.lemmas + profile.stats.oov;
  if (denominator === 0) return null;
  let rare = profile.stats.oov;
  profile.bandTokens.forEach((n, i) => {
    if (isRareBand(i + 1, thresholdRank, edges)) rare += n;
  });
  return rare / denominator;
}

/** The `videos` columns of a profile (migration 0010). */
export function profileColumns(profile: LexicalProfile, lexiconVersion: number): Record<string, unknown> {
  return {
    lemma_ids: profile.lemmaIds,
    lemma_counts: profile.counts.map((c) => Math.min(c, 32_767)),
    lemma_bands: profile.bands,
    form_map: profile.forms,
    freq_profile: profile.bandShares,
    syllables_per_second: profile.sps,
    lex_stats: profile.stats,
    lexicon_version: lexiconVersion,
  };
}

/** Byte length of the gzip-compressed JSON of a wire `lex` (acceptance: ≤ CONFIG.lexicon.itemPayloadMaxGzipBytes). */
export async function wireLexGzipBytes(lex: FeedLexProfile): Promise<number> {
  const stream = new Blob([JSON.stringify(lex)]).stream().pipeThrough(new CompressionStream("gzip"));
  return (await new Response(stream).arrayBuffer()).byteLength;
}
