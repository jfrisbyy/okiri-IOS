// lang/index.ts — the registry of language plug-ins (FE-21).
//
// Adding a language: write `_shared/lang/<code>.ts`, add it here, and add its
// data to CONFIG.languages. A configured language with no plug-in gets the
// neutral one (graceful degradation, build plan §2.15).

import { fr } from "./fr.ts";
import { neutralPlugin } from "./neutral.ts";
import type {
  LanguagePlugin,
  SourceSegmentation,
  SourceSegmentationResult,
  SourceTextCue,
  SourceTextReference,
  SourceTextSpan,
} from "./plugin.ts";

export type {
  LanguagePlugin,
  SourceSegment,
  SourceSegmentation,
  SourceSegmentationResult,
  SourceTextCue,
  SourceTextReference,
  SourceTextSpan,
} from "./plugin.ts";

/** Every shipped plug-in, by language code. */
export const LANGUAGE_PLUGINS: Readonly<Record<string, LanguagePlugin>> = { fr };

/** The plug-in for `code`: its own when shipped, else the neutral fallback. */
export function languagePlugin(code: string, plugins: Readonly<Record<string, LanguagePlugin>> = LANGUAGE_PLUGINS): LanguagePlugin {
  return Object.prototype.hasOwnProperty.call(plugins, code) ? plugins[code] : neutralPlugin(code);
}

/** True when `code` has its own plug-in (not the neutral fallback). */
export function hasOwnPlugin(code: string, plugins: Readonly<Record<string, LanguagePlugin>> = LANGUAGE_PLUGINS): boolean {
  return Object.prototype.hasOwnProperty.call(plugins, code);
}

const graphemes = new Intl.Segmenter(undefined, { granularity: "grapheme" });
// In Unicode mode, a valid surrogate pair is matched as one supplementary scalar.
const unpairedSurrogate = /[\uD800-\uDFFF]/u;

function referenceFields(reference: SourceTextReference): readonly string[] {
  const { targetLanguage, itemId, cueId, textRevision, sourceLanguage } = reference;
  return [targetLanguage, itemId, cueId, textRevision, sourceLanguage];
}

function sameReference(a: SourceTextReference | undefined, b: SourceTextReference): boolean {
  if (!a || typeof a !== "object") return false;
  const fields = referenceFields(b);
  return referenceFields(a).every((value, index) =>
    typeof value === "string" && value.length > 0 && !unpairedSurrogate.test(value) && value === fields[index]
  );
}

function graphemeBoundaries(text: string): Set<number> {
  const boundaries = new Set<number>([text.length]);
  for (const { index } of graphemes.segment(text)) boundaries.add(index);
  return boundaries;
}

function isGraphemeSpan(start: number, end: number, boundaries: ReadonlySet<number>): boolean {
  // The boundary set contains only in-bounds integer offsets.
  return start < end && boundaries.has(start) && boundaries.has(end);
}

/** Resolves a selection only against its original cue and revision. */
export function sourceSpanText(cue: SourceTextCue, span: SourceTextSpan): string | undefined {
  if (span.offsetUnit !== "utf16" || !sameReference(span.reference, cue.reference) || unpairedSurrogate.test(cue.text)) return undefined;
  if (!isGraphemeSpan(span.start, span.end, graphemeBoundaries(cue.text))) return undefined;
  return cue.text.slice(span.start, span.end);
}

/** Validates imported or generated segments without reordering them or changing the source text. */
export function validateSourceSegmentation(cue: SourceTextCue, input: unknown): boolean {
  if (!input || typeof input !== "object") return false;
  const batch = input as Partial<SourceSegmentation>;
  if (
    batch.offsetUnit !== "utf16" || !sameReference(batch.reference, cue.reference) ||
    unpairedSurrogate.test(cue.text) ||
    typeof batch.segmenterId !== "string" || !batch.segmenterId ||
    (batch.granularity !== "word" && batch.granularity !== "morpheme") ||
    !Array.isArray(batch.segments) || batch.segments.length === 0
  ) return false;

  const boundaries = graphemeBoundaries(cue.text);
  let previousEnd = 0;
  for (const segment of batch.segments) {
    if (!segment || typeof segment !== "object") return false;
    const { start, end, surface } = segment;
    if (start < previousEnd || !isGraphemeSpan(start, end, boundaries) || surface !== cue.text.slice(start, end)) return false;
    previousEnd = end;
  }
  return true;
}

/** Include analyser version and analysis level in addition to the complete cue identity. */
export function sourceSegmentationCacheKey(batch: SourceSegmentation): string {
  return JSON.stringify([...referenceFields(batch.reference), batch.segmenterId, batch.granularity]);
}

/** Selects analysis by source language while retaining the target's cache namespace. */
export async function sourceSegmentation(
  cue: SourceTextCue,
  plugins: Readonly<Record<string, LanguagePlugin>> = LANGUAGE_PLUGINS,
): Promise<SourceSegmentationResult> {
  const plugin = languagePlugin(cue.reference.sourceLanguage, plugins);
  if (!plugin.segmentSource) return { status: "unavailable", reason: "no_segmenter" };
  let batch: SourceSegmentation | undefined;
  try {
    batch = await plugin.segmentSource(cue);
  } catch {
    return { status: "unavailable", reason: "segmenter_failed" };
  }
  if (!batch) return { status: "unavailable", reason: "no_segments" };
  if (!validateSourceSegmentation(cue, batch)) return { status: "unavailable", reason: "invalid_segments" };
  return { status: "available", segmentation: batch };
}
