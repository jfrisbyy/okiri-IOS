import { type SourceSegment, type SourceTextCue, type SourceTextReference, validateSourceSegmentation } from "./lang/index.ts";

export interface ReviewedSourceReference extends SourceTextReference {
  readonly variety: string;
  readonly packVersion: string;
  readonly sourceEdition: string;
}

export interface ReviewedMorpheme extends SourceSegment {
  readonly lemma?: string;
}

export interface ReviewedWord extends SourceSegment {
  readonly lemma?: string;
  readonly morphemes?: readonly ReviewedMorpheme[];
  readonly reading?: string;
  readonly senseId?: string;
  readonly exampleProbeIds?: readonly string[];
}

/** Versioned cue annotation data stored in the authoritative target pack. */
export interface ReviewedCueAnalysis {
  readonly version: 1;
  readonly analyzerId: string;
  readonly words: readonly ReviewedWord[];
  readonly reading?: string;
  readonly answers?: { readonly canonical: string; readonly accepted: readonly string[] };
}

/** Runtime projection. The exact text and authority identity are part of the annotation. */
export interface ReviewedSourceAnalysis extends Omit<ReviewedCueAnalysis, "version"> {
  readonly schemaVersion: 1;
  readonly provenance: "reviewed";
  readonly reference: ReviewedSourceReference;
  readonly sourceText: string;
  readonly offsetUnit: "utf16";
}

export type ReviewedSourceDecision =
  | { readonly status: "available"; readonly analysis: ReviewedSourceAnalysis }
  | { readonly status: "unavailable"; readonly reason: ReviewedSourceUnavailable };

export type ReviewedSourceUnavailable =
  | "unsupported_target"
  | "automatic_unavailable"
  | "inactive_pack"
  | "identity_mismatch"
  | "annotation_denied"
  | "invalid_analysis";

const analyzerPattern = /^[A-Za-z0-9][A-Za-z0-9._:-]{0,127}$/;
const invalidScalar = /[\u0000\uD800-\uDFFF]/u;

function reviewedText(input: unknown): input is string {
  return typeof input === "string" && Boolean(input.trim()) && !invalidScalar.test(input);
}

function validOptional(input: unknown): boolean {
  return input === undefined || reviewedText(input);
}

export function supportsReviewedScript(language: string): boolean {
  return language === "ko" || language === "ru";
}

export function validReviewedCueAnalysis(cue: SourceTextCue, input: unknown): input is ReviewedCueAnalysis {
  if (!input || typeof input !== "object") return false;
  const row = input as ReviewedCueAnalysis;
  if (
    row.version !== 1 || typeof row.analyzerId !== "string" || !analyzerPattern.test(row.analyzerId) ||
    !Array.isArray(row.words) || !row.words.length || !validOptional(row.reading) ||
    !validateSourceSegmentation(cue, {
      reference: cue.reference,
      offsetUnit: "utf16",
      segmenterId: row.analyzerId,
      granularity: "word",
      segments: row.words,
    })
  ) return false;

  const words: readonly ReviewedWord[] = row.words;
  for (const word of words) {
    if (
      !validOptional(word.lemma) || !validOptional(word.reading) || !validOptional(word.senseId) ||
      (word.exampleProbeIds !== undefined &&
        (!reviewedText(word.senseId) || !Array.isArray(word.exampleProbeIds) || !word.exampleProbeIds.every(reviewedText)))
    ) return false;
    if (word.morphemes !== undefined) {
      if (
        !validateSourceSegmentation(cue, {
          reference: cue.reference,
          offsetUnit: "utf16",
          segmenterId: row.analyzerId,
          granularity: "morpheme",
          segments: word.morphemes,
        }) ||
        !word.morphemes.every((part) => part.start >= word.start && part.end <= word.end && validOptional(part.lemma))
      ) return false;
    }
  }

  const answers = row.answers;
  if (answers === undefined) return true;
  return Boolean(
    answers && typeof answers === "object" && reviewedText(answers.canonical) &&
      Array.isArray(answers.accepted) && answers.accepted.every(reviewedText) &&
      new Set([answers.canonical, ...answers.accepted]).size === 1 + answers.accepted.length,
  );
}

export function reviewedSourceReference(input: unknown): ReviewedSourceReference | null {
  if (!input || typeof input !== "object") return null;
  const { targetLanguage, sourceLanguage, itemId, cueId, textRevision, variety, packVersion, sourceEdition } =
    input as ReviewedSourceReference;
  if (
    ![targetLanguage, sourceLanguage, itemId, cueId, textRevision, variety, packVersion, sourceEdition]
      .every((value) => reviewedText(value) && value.length <= 256)
  ) return null;
  return { targetLanguage, sourceLanguage, itemId, cueId, textRevision, variety, packVersion, sourceEdition };
}

export function reviewedSourceAnalysis(
  cue: SourceTextCue & { reference: ReviewedSourceReference },
  input: unknown,
): ReviewedSourceDecision {
  if (!supportsReviewedScript(cue.reference.targetLanguage) || cue.reference.sourceLanguage !== cue.reference.targetLanguage) {
    return { status: "unavailable", reason: "unsupported_target" };
  }
  if (!reviewedSourceReference(cue.reference)) return { status: "unavailable", reason: "identity_mismatch" };
  if (input === undefined) return { status: "unavailable", reason: "automatic_unavailable" };
  if (!validReviewedCueAnalysis(cue, input)) return { status: "unavailable", reason: "invalid_analysis" };
  const { analyzerId, words, reading, answers } = input;
  return {
    status: "available",
    analysis: {
      schemaVersion: 1,
      provenance: "reviewed",
      analyzerId,
      offsetUnit: "utf16",
      reference: { ...cue.reference },
      sourceText: cue.text,
      words: words.map(({ start, end, surface, lemma, morphemes, reading, senseId, exampleProbeIds }) => ({
        start,
        end,
        surface,
        lemma,
        reading,
        senseId,
        morphemes: morphemes?.map(({ start, end, surface, lemma }) => ({ start, end, surface, lemma })),
        exampleProbeIds: exampleProbeIds && [...exampleProbeIds],
      })),
      reading,
      answers: answers && { canonical: answers.canonical, accepted: [...answers.accepted] },
    },
  };
}
