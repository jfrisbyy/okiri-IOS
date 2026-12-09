// Deterministic projection of reviewed starter sources. The caller supplies the rights,
// review and playback decisions for an immutable revision. Withdrawal is terminal per revision.

import { sha256Hex } from "./lesson_library.ts";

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
