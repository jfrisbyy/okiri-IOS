// originals_types.ts — shapes shared by the news ingest, the discover agent,
// the originals store and the rewrite endpoint. Pure types plus small helpers.

import type { CefrBand } from "./config.ts";

export type OriginalKind = "news" | "discover" | "story";

/** Where an image came from; decides what credit text is mandatory. */
export type ImageOrigin = "article" | "feed" | "stock" | "wikimedia" | "source_page";

export interface OriginalImage {
  /** Absolute https URL of the image file (hotlinked; stock providers require hotlinking). */
  url: string;
  /** Lead image of the card and article top (exactly one per original). */
  lead: boolean;
  /** Where in the body an inline image sits: the index of the paragraph it follows; null for the lead. */
  afterParagraph: number | null;
  /** Credit line shown with the image ("Photo: Jane Doe / Unsplash"). Required. */
  credit: string;
  /** Page where the image can be found / the licence landing page (Unsplash or Pexels photo page, article URL). */
  creditUrl: string | null;
  /** Alt text, in the source language. */
  alt: string | null;
  width: number | null;
  height: number | null;
  origin: ImageOrigin;
  /** Licence short name: "outlet", "unsplash", "pexels", "cc-by-sa-4.0", … */
  license: string;
}

export interface OriginalSource {
  /** Page the facts came from. */
  url: string;
  title: string | null;
  /** Host name, e.g. "en.wikipedia.org". */
  host: string;
  /** True when this source is share-alike licensed text (attribution notice required). */
  shareAlike: boolean;
}

/** Where an original came from. Shown to the learner as "Okiri summary · source: X" and never as the outlet's own words. */
export interface Provenance {
  /** news: the outlet's article; discover: web research; story: Okiri's own fiction. */
  origin: "outlet_article" | "web_research" | "okiri_story";
  outletId: string | null;
  outletName: string | null;
  /** Link to the original article (news) — null for Okiri's own stories. */
  url: string | null;
  sources: OriginalSource[];
  /** Model that wrote Okiri's own text (discover/story). */
  model: string | null;
  /** The generation inputs worth auditing (topic, genre); never a learner's data. */
  params: Record<string, string | number | null>;
}

export interface OriginalRow {
  id: string;
  kind: OriginalKind;
  /** Language of `body` (the source language). */
  language: string;
  headline: string;
  /** Feed excerpt or Okiri's blurb; never the full article. */
  excerpt: string | null;
  /** Article text, research piece or story. Empty when the outlet does not allow extraction. */
  body: string;
  /** True when `body` is the full article / piece rather than only an excerpt. */
  fullText: boolean;
  images: OriginalImage[];
  topics: string[];
  /** ISO 3166-1 alpha-2 codes the item concerns (news); empty for evergreen. */
  countries: string[];
  /** Story genre or piece genre (discover/story). */
  genre: string | null;
  /** Approximate level of the source text, when known (stories are written plain). */
  provenance: Provenance;
  /** Normalised URL for dedupe (news). */
  canonicalUrl: string | null;
  publishedAt: string | null;
  fetchedAt: string;
  /** After this the original is deleted (news: 7 days). */
  expiresAt: string | null;
}

/** What the app (and the rewrite) is allowed to see about an original: no body. */
export interface OriginalSummary {
  id: string;
  kind: OriginalKind;
  language: string;
  headline: string;
  excerpt: string | null;
  lead: OriginalImage | null;
  topics: string[];
  countries: string[];
  genre: string | null;
  outletId: string | null;
  outletName: string | null;
  url: string | null;
  publishedAt: string | null;
  hasFullText: boolean;
}

export interface Outlet {
  id: string;
  name: string;
  homeUrl: string;
  feedUrls: string[];
  language: string;
  scope: "international" | "country" | "topical";
  countries: string[];
  topics: string[];
  /** Owner's reading of the outlet's terms: may the server fetch and store article text? */
  extractionAllowed: boolean;
  /** Owner's reading of the outlet's terms: may the feed's and article's own images be hotlinked on cards? When false, stock images are used. */
  imagesAllowed: boolean;
  enabled: boolean;
  /** Feed polling state. */
  lastPolledAt: string | null;
  consecutiveFailures: number;
}

/** The tailoring parameters the rewrite takes. No identifiers, no free text about the person. */
export interface Tailoring {
  targetLanguage: string;
  nativeLanguage: string;
  level: CefrBand;
  /** Concept ids the learner is weak on (opaque ids, e.g. "passe_compose"). */
  weakConceptIds: string[];
  /** Words (any Latin-script lemma) the learner is close to knowing or must learn. */
  targetWords: string[];
  /** Short speaking-style hints from a closed vocabulary, e.g. "idioms", "literal", "short_sentences". */
  styleHints: string[];
}

/** One rewrite as returned to the learner (made at delivery; not stored as shared content). */
export interface Rewrite {
  originalId: string;
  targetLanguage: string;
  nativeLanguage: string;
  level: CefrBand;
  headline: string;
  /** Paragraphs in the target language. */
  paragraphs: string[];
  /** Images with credits, kept from the original; inline ones carry the paragraph they follow. */
  images: OriginalImage[];
  /** Structured credit: the app builds "Okiri summary · source: X" from this, never from generated text. */
  credit: {
    kind: "okiri_summary" | "okiri_piece" | "okiri_story";
    outletName: string | null;
    url: string | null;
    sources: OriginalSource[];
    /** Attribution notice required for share-alike sources (CC BY-SA). */
    shareAlikeNotice: boolean;
  };
  /** Notes the app localises into the native language from the code. */
  notes: { code: "simplified_for_level"; defaultText: string }[];
  /** Target words that appear in the text (so the app can highlight them). */
  targetWordsUsed: string[];
  generatedAt: string;
}

export function hostOf(url: string): string {
  try {
    return new URL(url).hostname.toLowerCase().replace(/^www\./, "");
  } catch {
    return "";
  }
}

/** True for an absolute https URL (images and links are never http or relative in the store). */
export function isHttpsUrl(value: unknown): value is string {
  if (typeof value !== "string" || value.length > 2048) return false;
  try {
    return new URL(value).protocol === "https:";
  } catch {
    return false;
  }
}
