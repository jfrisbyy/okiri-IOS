// Shared fixtures for the originals tests.

import type { OriginalRow, Outlet, Tailoring } from "../_shared/originals_types.ts";

export const SOURCE_PARAGRAPHS = [
  "The city council of Port Alder voted on Tuesday to rebuild the old harbour market, ending a decade of argument about its future.",
  "Fishermen and shop owners packed the public gallery, and many of them cheered when the final count of eight votes to three was read out.",
  "The new market will keep the original stone arches but add a glass roof, a cold storage hall for fish and a small museum about the harbour.",
  "Mayor Elena Costa said the project will cost forty million euros, paid partly by the national government and partly by a tourism fee on cruise ships.",
  "Building work should start next spring and the first stalls are expected to open in the autumn of the following year.",
  "Critics warn that rents for traders could rise, and the council promised a fund to protect the oldest family businesses.",
];

export const SOURCE_BODY = SOURCE_PARAGRAPHS.join("\n\n");

export const TAILORING: Tailoring = {
  targetLanguage: "fr", nativeLanguage: "hi", level: "B1", weakConceptIds: ["passe_compose"], targetWords: ["marché", "conseil"], styleHints: ["idioms"],
};

export function outlet(over: Partial<Outlet> = {}): Outlet {
  return {
    id: "harbour-times", name: "Harbour Times", homeUrl: "https://harbourtimes.example.test", feedUrls: ["https://harbourtimes.example.test/rss.xml"],
    language: "en", scope: "international", countries: [], topics: [], extractionAllowed: true, imagesAllowed: true, enabled: true,
    lastPolledAt: null, consecutiveFailures: 0, ...over,
  };
}

export function original(over: Partial<OriginalRow> = {}): Omit<OriginalRow, "id"> {
  return {
    kind: "news", language: "en", headline: "Port Alder votes to rebuild its harbour market", excerpt: "The council ended a decade of argument.",
    body: SOURCE_BODY, fullText: true,
    images: [
      { url: "https://img.harbourtimes.example.test/lead.jpg", lead: true, afterParagraph: null, credit: "Image: Harbour Times", creditUrl: "https://harbourtimes.example.test/a1", alt: "The old market", width: 1600, height: 900, origin: "article", license: "outlet" },
      { url: "https://img.harbourtimes.example.test/arches.jpg", lead: false, afterParagraph: 2, credit: "Arches in 2019", creditUrl: "https://harbourtimes.example.test/a1", alt: null, width: 1200, height: 800, origin: "article", license: "outlet" },
    ],
    topics: ["politics"], countries: ["IT"], genre: null,
    provenance: {
      origin: "outlet_article", outletId: "harbour-times", outletName: "Harbour Times", url: "https://harbourtimes.example.test/a1",
      sources: [{ url: "https://harbourtimes.example.test/a1", title: "Port Alder votes", host: "harbourtimes.example.test", shareAlike: false }], model: null, params: {},
    },
    canonicalUrl: "https://harbourtimes.example.test/a1", publishedAt: "2026-12-07T08:00:00.000Z", fetchedAt: "2026-12-07T09:00:00.000Z",
    expiresAt: "2026-12-14T08:00:00.000Z", ...over,
  };
}

/** A French rewrite that shares no word sequences with the English source. */
export const GOOD_REWRITE = JSON.stringify({
  headline: "Le port retrouve son grand marché",
  paragraphs: [
    "Hier, les élus de la ville ont décidé de refaire le vieux marché près de l'eau. Cette question divisait les habitants depuis dix ans.",
    "Les pêcheurs étaient très contents. Le conseil a voté huit contre trois.",
    "Le nouveau marché gardera ses arches en pierre. Il aura un toit en verre et un petit musée.",
    "Le projet coûtera quarante millions d'euros. Les travaux commenceront au printemps.",
  ],
  targetWordsUsed: ["marché", "conseil"],
});
