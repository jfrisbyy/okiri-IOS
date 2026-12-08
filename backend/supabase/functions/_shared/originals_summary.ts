// originals_summary.ts — the public (body-free) view of an original.

import type { OriginalRow, OriginalSummary } from "./originals_types.ts";

export function summarise(r: OriginalRow): OriginalSummary {
  return {
    id: r.id,
    kind: r.kind,
    language: r.language,
    headline: r.headline,
    excerpt: r.excerpt,
    lead: r.images.find((i) => i.lead) ?? null,
    topics: r.topics,
    topicIds: r.topicIds,
    countries: r.countries,
    genre: r.genre,
    outletId: r.provenance.outletId,
    outletName: r.provenance.outletName,
    url: r.provenance.url,
    publishedAt: r.publishedAt,
    hasFullText: r.fullText,
  };
}
