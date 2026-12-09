// concept_briefs.ts — what a concept id means, for the lesson writer and judge (session 6,
// 9 December 2026). Before this the writer saw only an opaque slug ("definite-articles") and had
// to guess what to teach. The briefs are copied verbatim from the course maps by
// `backend/tools/concept_briefs/build.py` (French: ios/Okiri/Models/ConceptTaxonomy.swift; every
// other language: docs/curriculum/<code>.md); no text is written here. Re-run the builder after
// any map change; `concept_briefs_test.ts` fails while the JSON is stale.

import data from "./concept_briefs.json" with { type: "json" };

export type ConceptCategory = "grammar" | "vocabulary" | "pronunciation" | "phrasing" | "register";

export interface ConceptBrief {
  id: string;
  name: string;
  level: string;
  category: ConceptCategory;
  description: string;
}

type Raw = { languages: Record<string, Record<string, [string, string, string, string]>> };

/** Config target codes whose course map is filed under another code. */
const MAP_ALIASES: Record<string, string> = { pt: "pt-BR", no: "nb" };

function mapFor(language: string): Record<string, [string, string, string, string]> | null {
  const langs = (data as unknown as Raw).languages;
  return langs[language] ?? langs[MAP_ALIASES[language] ?? ""] ?? null;
}

/** The brief of `conceptId` in `language`'s map, or null when the map does not have it. */
export function conceptBrief(language: string, conceptId: string): ConceptBrief | null {
  const row = mapFor(language)?.[conceptId];
  if (!row) return null;
  return { id: conceptId, name: row[0], level: row[1], category: row[2] as ConceptCategory, description: row[3] };
}

/** Whether `language` has a course map at all (a language without one cannot be taught by concept). */
export function hasConceptMap(language: string): boolean {
  return mapFor(language) !== null;
}

/** Every language code with a map (tests). */
export function mappedLanguages(): string[] {
  return Object.keys((data as unknown as Raw).languages);
}
