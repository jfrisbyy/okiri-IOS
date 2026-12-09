import { replayStarterCatalog } from "../../_shared/starter_transforms.ts";
import type { StarterSourceRevision } from "../../_shared/starter_transforms.ts";

// Synthetic review, rights and playback inputs. Source and media URLs use a reserved domain.
const sourceUrl = "https://example.invalid/starter/starlings";

export const frenchStory: StarterSourceRevision = {
  sourceId: "synthetic.starlings",
  revisionId: "revision-1",
  target: "fr",
  level: "A1",
  audience: "all",
  story: { id: "synthetic.starlings", labels: { fr: "La danse des étourneaux", en: "The starlings' dance" } },
  series: { id: "synthetic.wildlife", labels: { fr: "Petits récits de la nature", en: "Short stories from nature" } },
  topics: [{ id: "wildlife", taxonomyId: 4502, labels: { fr: "Faune sauvage", en: "Wildlife" } }],
  attribution: {
    sourceUrl,
    licence: "CC BY 3.0",
    licenceUrl: "https://creativecommons.org/licenses/by/3.0/",
    evidenceUrl: sourceUrl + "/licence",
    credits: [
      { name: "Fixture writer", role: "author" },
      { name: "Fixture reader", role: "narrator" },
      { name: "Fixture press", role: "publisher" },
    ],
  },
  review: { approved: true, playable: true, mayExcerpt: true, evidence: "Synthetic product review" },
  pages: [
    {
      page: 1,
      caption: "Un étourneau regarde le ciel.",
      audioUrl: sourceUrl + "/01.mp3",
      audioSha256: "1".repeat(64),
      durationMs: 2000,
    },
    {
      page: 2,
      caption: "Le vent pousse les feuilles vers le chemin.",
      audioUrl: sourceUrl + "/02.mp3",
      audioSha256: "2".repeat(64),
      durationMs: 3000,
    },
  ],
};

export const imported = { kind: "import", source: frenchStory } as const;
export const withdrawn = {
  kind: "withdraw",
  sourceId: frenchStory.sourceId,
  revisionId: frenchStory.revisionId,
  target: frenchStory.target,
} as const;

// A second, independently identified source uses the same reviewed topic.
export const sameTag = {
  kind: "import",
  source: {
    ...frenchStory,
    sourceId: "synthetic.marmot",
    story: { id: "synthetic.marmot", labels: { fr: "Le retour de la marmotte", en: "The marmot returns" } },
    attribution: {
      ...frenchStory.attribution,
      sourceUrl: "https://example.invalid/starter/marmot",
      evidenceUrl: "https://example.invalid/starter/marmot/licence",
      credits: [{ name: "Fixture books", role: "publisher" }],
    },
    pages: [{
      page: 1,
      caption: "La marmotte ferme un œil au soleil.",
      audioUrl: "https://example.invalid/starter/marmot/01.mp3",
      audioSha256: "3".repeat(64),
      durationMs: 4000,
    }],
  },
} as const;

function discoverySnapshot(rows: Awaited<ReturnType<typeof replayStarterCatalog>>["catalog"]) {
  return {
    tags: [{ tag: "#faunesauvage", aliases: ["#wildlife"], topicId: 4502, title: "Faune sauvage", personalFollow: false }],
    records: rows.map((row) => ({
      language: row.target,
      visibility: { kind: "personal" },
      rights: row.eligible ? "allowed" : "denied",
      availability: row.eligible ? "available" : "withdrawn",
      target: { kind: "story", id: row.id },
      title: `${row.story.labels[row.target]} · p. ${row.range.page}`,
      topicIds: row.topics.flatMap((topic) => topic.taxonomyId === undefined ? [] : [topic.taxonomyId]),
    })),
  };
}

if (import.meta.main) {
  const approved = await replayStarterCatalog([imported, imported, sameTag]);
  const afterWithdrawal = await replayStarterCatalog([imported, sameTag, withdrawn, imported]);
  console.log(JSON.stringify(
    {
      evidenceMode: "isolated synthetic data; source media, rights and product review simulated",
      approved,
      withdrawn: afterWithdrawal,
      discovery: { approved: discoverySnapshot(approved.catalog), withdrawn: discoverySnapshot(afterWithdrawal.catalog) },
    },
    null,
    2,
  ));
}
