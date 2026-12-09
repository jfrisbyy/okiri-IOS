import { type PackMediaRequest, projectPackMedia } from "./captions.ts";
import {
  reviewedSourceAnalysis,
  type ReviewedSourceDecision,
  type ReviewedSourceReference,
  reviewedSourceReference,
  supportsReviewedScript,
} from "./script_source_analysis.ts";
import { type ActiveTargetPack, packedStarterMediaTarget } from "./target_pack.ts";

export type ReviewedScriptMediaScope = Pick<PackMediaRequest, "storefront" | "playbackCountry" | "audience"> & { nowMs: number };
export type ActiveReviewedScriptLookup = (language: string) => ActiveTargetPack | undefined;

/**
 * Materialize a reviewed exercise or reading from the current pack. The
 * caller selects a source identity, but cannot supply evidence, text or keys.
 */
export function materializeReviewedScript(
  reference: ReviewedSourceReference,
  scope: ReviewedScriptMediaScope,
  lookup: ActiveReviewedScriptLookup = packedStarterMediaTarget,
): ReviewedSourceDecision {
  if (!supportsReviewedScript(reference.targetLanguage) || reference.sourceLanguage !== reference.targetLanguage) {
    return { status: "unavailable", reason: "unsupported_target" };
  }
  const pack = lookup(reference.targetLanguage);
  if (
    pack?.schemaVersion !== 1 || pack.synthetic !== false ||
    pack.target.code !== reference.targetLanguage || pack.target.capabilities.lessonStarter !== true
  ) return { status: "unavailable", reason: "inactive_pack" };
  if (pack.target.variety !== reference.variety || String(pack.contentVersion) !== reference.packVersion) {
    return { status: "unavailable", reason: "identity_mismatch" };
  }
  const { starterItemIds, sourceIds, cueIds, senseIds, probeIds } = pack.target.refs;
  const item = pack.items.find(({ id }) => id === reference.itemId);
  if (
    item?.readiness !== "playable" || !item.media || !starterItemIds.includes(item.id) || !sourceIds.includes(item.sourceId) ||
    !pack.sources.some(({ id, rights }) => id === item.sourceId && rights.status === "cleared")
  ) return { status: "unavailable", reason: "annotation_denied" };
  const { evidence, cues } = item.media;
  const cue = cues.find(({ id }) => id === reference.cueId);
  if (
    !cue || !cueIds.includes(cue.id) || evidence.revision !== item.revision || evidence.source.id !== item.sourceId ||
    evidence.sourceLanguage !== reference.sourceLanguage || cue.editionId !== reference.sourceEdition ||
    cue.language !== reference.sourceLanguage ||
    String(cue.revision) !== reference.textRevision
  ) return { status: "unavailable", reason: "identity_mismatch" };
  if (cue.scriptAnalysis === undefined) return { status: "unavailable", reason: "automatic_unavailable" };
  const rightsScope = { ...scope, targetLanguage: reference.targetLanguage };
  const projected = projectPackMedia(evidence, { ...rightsScope, use: "annotation" }, cue);
  const display = projectPackMedia(evidence, { ...rightsScope, use: "caption_overlay" }, cue);
  if (!projected.ok || !display.ok) return { status: "unavailable", reason: "annotation_denied" };
  const materialized = reviewedSourceAnalysis({ reference, text: cue.text }, cue.scriptAnalysis);
  if (materialized.status !== "available") return materialized;
  const { analysis } = materialized;
  if (
    analysis.analyzerId !== pack.target.admission?.analyzerID ||
    analysis.words.some(({ start, end, senseId, exampleProbeIds }) =>
      senseId !== undefined && (
        !senseIds.includes(senseId) || exampleProbeIds?.some((id) => !probeIds.includes(id)) ||
        !projected.annotations?.some((annotation) =>
          annotation.start === start && annotation.end === end && annotation.senseId === senseId &&
          annotation.exampleProbeIds.length === (exampleProbeIds?.length ?? 0) &&
          annotation.exampleProbeIds.every((id, index) => id === exampleProbeIds?.[index])
        )
      )
    )
  ) return { status: "unavailable", reason: "invalid_analysis" };
  return materialized;
}

/** Extra operation of the ordinary lessons handler. Other lesson operations keep their existing dispatch. */
export function handleReviewedScriptLesson(
  input: unknown,
  nowMs: number,
  lookup?: ActiveReviewedScriptLookup,
): { status: number; body: object } | null {
  if (!input || typeof input !== "object" || !("op" in input) || input.op !== "reviewedScript") return null;
  const { v, reference } = input as { v?: unknown; reference?: unknown };
  const parsed = reviewedSourceReference(reference);
  if (v !== 1 || !parsed) return { status: 400, body: { v: 1, error: "invalid_reviewed_script_ref" } };
  // The public lesson route has no verified claims for age, storefront or
  // player country. Never take them from client headers or body fields.
  const scope = { audience: "all", storefront: null, playbackCountry: null, nowMs };
  return { status: 200, body: { v: 1, ...materializeReviewedScript(parsed, scope, lookup) } };
}
