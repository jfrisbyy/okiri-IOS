// Deterministic projection of reviewed starter sources. The caller supplies the rights,
// review and playback decisions for an immutable revision. Withdrawal is terminal per revision.

import { sha256Hex } from "./lesson_library.ts";
import { projectPackMedia } from "./captions.ts";
import type { PackCueEvidence, PackMediaEvidence, PackMediaLocator, PackMediaRequest } from "./captions.ts";
import { packedStarterMediaTarget } from "./target_pack.ts";
import { type ActiveReviewedScriptLookup, materializeReviewedScript } from "./lesson_reviewed_script.ts";

interface LocalizedReference {
  id: string;
  labels: Record<string, string>;
}

export interface StarterSourceRevision {
  sourceId: string;
  revisionId: string;
  target: string;
  level: "A1" | "A2";
  audience: "adult" | "all" | "kids";
  story: LocalizedReference;
  series?: LocalizedReference;
  topics: readonly (LocalizedReference & { taxonomyId?: number })[];
  attribution: {
    sourceUrl: string;
    credits: readonly { name: string; role: string }[];
    licence: string;
    licenceUrl: string;
    evidenceUrl: string;
  };
  review: { approved: boolean; playable: boolean; mayExcerpt: boolean; evidence: string };
  /** Each asset is one complete page recording. Duration is the checked asset duration. */
  pages: readonly { page: number; caption: string; audioUrl: string; audioSha256: string; durationMs: number }[];
}

export type StarterSourceEvent =
  | { kind: "import"; source: StarterSourceRevision }
  | { kind: "withdraw"; sourceId: string; revisionId: string; target: string };

const recipe = { id: "captioned-page-excerpt", version: 1, checkerVersion: 1 } as const;

function canonicalJson(value: unknown): string {
  return JSON.stringify(value, (_, item: unknown) => {
    if (item === null || typeof item !== "object" || Array.isArray(item)) return item;
    return Object.fromEntries(Object.entries(item).sort(([a], [b]) => a < b ? -1 : a > b ? 1 : 0));
  });
}

export interface StarterMediaBundle {
  evidence: PackMediaEvidence;
  cues: readonly PackCueEvidence[];
}

export interface StarterMediaReference extends PackMediaLocator {
  sourceId: string;
  targetLanguage: string;
  assetSha256: string;
  audience: string;
}

type StarterMediaScope = Omit<PackMediaRequest, "use" | "nowMs">;

/** Build the excerpt on the reviewed asset window and apply each affordance separately. */
export function projectStarterMediaExcerpt(
  bundle: StarterMediaBundle,
  cueId: string,
  scope: StarterMediaScope & { nowMs: number },
) {
  const { evidence, cues } = bundle;
  const { asset, rights } = evidence;
  const cue = cues.find(({ id }) => id === cueId);
  if (
    !cue || !asset.window || !asset.sha256 || !/^[0-9a-f]{64}$/.test(asset.sha256) ||
    !rights.audienceGrants || !Number.isSafeInteger(scope.nowMs) || scope.nowMs < 0
  ) return null;
  const excerpt = projectPackMedia(evidence, { ...scope, use: "excerpt" }, cue);
  if (!excerpt.ok || !excerpt.locator) return null;

  const overlay = projectPackMedia(evidence, { ...scope, use: "caption_overlay" }, cue);
  const annotation = projectPackMedia(evidence, { ...scope, use: "annotation" }, cue);
  const revisit = projectPackMedia(evidence, { ...scope, use: "return" }, cue);
  const reference: StarterMediaReference = {
    ...excerpt.locator,
    sourceId: evidence.source.id,
    targetLanguage: evidence.targetLanguage,
    assetSha256: asset.sha256,
    audience: scope.audience,
  };
  return {
    reference,
    audience: scope.audience,
    sourceLanguage: evidence.sourceLanguage,
    source: evidence.source,
    attribution: evidence.attribution,
    creator: evidence.creator,
    publisher: evidence.publisher,
    provenance: {
      licence: rights.licence,
      rightsEvidence: rights.evidence,
      reviewEvidence: evidence.review.evidence,
      playbackEvidence: evidence.playback.evidence,
      cueEvidence: cue.evidence,
    },
    permissions: { overlay: overlay.ok, annotation: annotation.ok, return: revisit.ok },
    displayCue: overlay.ok ? overlay.cue : null,
    annotations: annotation.ok ? annotation.annotations ?? [] : [],
    returnTarget: revisit.ok ? revisit.locator ?? null : null,
  };
}

/** The data needed from the trusted active export. Legacy rows omit media. */
export interface ActiveStarterMediaPack {
  synthetic: boolean;
  target: {
    code: string;
    capabilities: { lessonStarter: boolean };
    refs: {
      starterItemIds: readonly string[];
      sourceIds: readonly string[];
      cueIds: readonly string[];
      senseIds: readonly string[];
      probeIds: readonly string[];
    };
  };
  sources: readonly { id: string; rights: { status: string } }[];
  items: readonly { id: string; revision: number; sourceId: string; readiness: string; media?: StarterMediaBundle }[];
}

/** Recheck a saved excerpt against current, validated pack evidence before any use. */
export function readActiveStarterMediaExcerpt(
  saved: StarterMediaReference,
  scope: StarterMediaScope & { nowMs?: number },
  lookup: ActiveReviewedScriptLookup = packedStarterMediaTarget,
) {
  if (saved.targetLanguage !== scope.targetLanguage || saved.audience !== scope.audience) return null;
  const active = lookup(scope.targetLanguage);
  if (active?.synthetic !== false || active.target.code !== scope.targetLanguage || active.target.capabilities.lessonStarter !== true) {
    return null;
  }
  const { starterItemIds, sourceIds, cueIds, senseIds, probeIds } = active.target.refs;
  if (!starterItemIds.includes(saved.itemId) || !sourceIds.includes(saved.sourceId) || !cueIds.includes(saved.cueId)) return null;
  const item = active.items.find(({ id }) => id === saved.itemId);
  if (
    item?.readiness !== "playable" || !item.media || item.revision !== saved.itemRevision || item.sourceId !== saved.sourceId ||
    !active.sources.some(({ id, rights }) => id === item.sourceId && rights.status === "cleared")
  ) return null;
  const nowMs = scope.nowMs ?? Date.now();
  const projected = projectStarterMediaExcerpt(item.media, saved.cueId, { ...scope, nowMs });
  if (!projected || canonicalJson(projected.reference) !== canonicalJson(saved)) return null;
  const annotations = projected.annotations.filter(({ senseId, exampleProbeIds }) =>
    senseIds.includes(senseId) && exampleProbeIds.every((id) => probeIds.includes(id))
  );
  const reviewed = projected.displayCue && materializeReviewedScript({
    targetLanguage: saved.targetLanguage,
    sourceLanguage: projected.sourceLanguage,
    itemId: saved.itemId,
    cueId: saved.cueId,
    textRevision: String(saved.cueRevision),
    variety: active.target.variety,
    packVersion: String(active.contentVersion),
    sourceEdition: saved.editionId,
  }, { ...scope, nowMs }, (language) => language === active.target.code ? active : undefined);
  const reviewedScriptLocator = reviewed?.status === "available"
    ? { assetId: saved.assetId, cues: [{ reference: reviewed.analysis.reference, analyzerId: reviewed.analysis.analyzerId }] }
    : undefined;
  return { ...projected, annotations, reviewedScriptLocator, permissions: { ...projected.permissions, annotation: annotations.length > 0 } };
}

const revisionKey = ({ sourceId, revisionId, target }: { sourceId: string; revisionId: string; target: string }) =>
  JSON.stringify([sourceId, revisionId, target]);

function validPage(page: StarterSourceRevision["pages"][number]): boolean {
  return Number.isSafeInteger(page.page) && page.page > 0 && page.caption.trim().length > 0 &&
    Number.isSafeInteger(page.durationMs) && page.durationMs > 0 &&
    page.audioUrl.startsWith("https://") && /^[0-9a-f]{64}$/.test(page.audioSha256);
}

async function excerpts(source: StarterSourceRevision, withdrawn: boolean) {
  if (
    !source.review.approved || !source.review.playable || !source.review.mayExcerpt || !source.review.evidence.trim() ||
    !source.attribution.licence.trim() || !source.attribution.licenceUrl.startsWith("https://") ||
    !source.attribution.evidenceUrl.startsWith("https://") || !source.attribution.sourceUrl.startsWith("https://") ||
    source.attribution.credits.length === 0 || source.attribution.credits.some((c) => !c.name.trim() || !c.role.trim())
  ) {
    return [];
  }

  const { sourceId, revisionId, target, level, audience, story, series, topics, attribution } = source;
  const pageNumbers = new Set<number>();
  for (const page of source.pages) {
    if (pageNumbers.has(page.page)) throw new Error(`duplicate page in ${sourceId} revision ${revisionId}`);
    pageNumbers.add(page.page);
  }
  const rows = [];
  for (const page of source.pages) {
    if (!validPage(page)) continue;
    const range = { page: page.page, startMs: 0, endMs: page.durationMs };
    const hash = await sha256Hex(canonicalJson([sourceId, revisionId, target, recipe, range]));
    rows.push({
      id: `excerpt.${hash}`,
      sourceId,
      revisionId,
      target,
      level,
      audience,
      story,
      series,
      topics,
      range,
      recipe,
      attribution: { ...attribution, changeNote: "Page excerpt with source caption" },
      checks: { captionPresent: true, audioRangeValid: true, sourceReviewApproved: true, excerptAllowed: true },
      sourceReviewEvidence: source.review.evidence,
      eligible: !withdrawn,
      payload: withdrawn ? null : { caption: page.caption, audioUrl: page.audioUrl, audioSha256: page.audioSha256 },
    });
  }
  return rows;
}

/** Builds the catalog audit rows and the only projection suitable for a starter consumer. */
export async function replayStarterCatalog(events: readonly StarterSourceEvent[]) {
  const imported = new Map<string, StarterSourceRevision>();
  const withdrawn = new Set<string>();
  for (const event of events) {
    if (event.kind === "withdraw") {
      withdrawn.add(revisionKey(event));
      continue;
    }
    const key = revisionKey(event.source);
    const existing = imported.get(key);
    if (existing && canonicalJson(existing) !== canonicalJson(event.source)) {
      throw new Error(`conflicting source revision: ${key}`);
    }
    if (!existing) imported.set(key, structuredClone(event.source));
  }

  const catalog = [];
  for (const [key, source] of imported) catalog.push(...await excerpts(source, withdrawn.has(key)));
  catalog.sort((a, b) => a.id < b.id ? -1 : a.id > b.id ? 1 : 0);
  return { catalog, eligible: catalog.filter((row) => row.eligible) };
}
