// news_tagging.ts — topic and country tags, dedupe and freshness for news
// originals. Rules first (section words, keywords, ccTLD); the LLM classifier
// (llm_tasks.ts) only handles items the rules leave untagged. Pure.

import { CONFIG } from "./config.ts";
import { fold, tokenize, titleSimilarity } from "./text_utils.ts";
import { hostOf } from "./originals_types.ts";
import type { Outlet } from "./originals_types.ts";

const T = CONFIG.newsTagging;
const TOPIC_IDS = new Set<string>(T.topics);

/** Keyword rules per topic (English + a few international stems; the LLM classifier covers other languages). */
const KEYWORDS: Record<string, string[]> = {
  politics: ["president", "minister", "parliament", "senate", "election", "government", "congress", "vote", "policy", "legislation"],
  business: ["economy", "market", "stocks", "inflation", "company", "shares", "profit", "bank", "trade", "revenue", "startup"],
  technology: ["software", "ai", "artificial", "robot", "smartphone", "app", "internet", "cyber", "chip", "computer", "tech"],
  science: ["scientists", "study", "research", "space", "nasa", "planet", "physics", "species", "discovery", "telescope"],
  health: ["health", "hospital", "disease", "vaccine", "doctor", "patients", "virus", "medical", "cancer", "nutrition"],
  sports: ["match", "league", "goal", "coach", "tournament", "championship", "player", "season", "olympic", "playoffs", "cup"],
  entertainment: ["film", "movie", "actor", "series", "festival", "album", "celebrity", "box office", "streaming"],
  culture: ["museum", "exhibition", "novel", "theatre", "theater", "art", "heritage", "literature"],
  travel: ["tourism", "tourist", "airline", "flight", "destination", "hotel", "trip", "airport"],
  food: ["recipe", "restaurant", "chef", "cuisine", "dish", "cooking", "menu", "bakery"],
  environment: ["climate", "emissions", "wildfire", "renewable", "pollution", "biodiversity", "drought", "flood"],
  education: ["school", "students", "university", "teachers", "exam", "curriculum"],
  history: ["ancient", "century", "archaeologists", "historic", "empire", "medieval", "ruins"],
  animals: ["dog", "cat", "wildlife", "species", "zoo", "elephant", "whale", "birds"],
  music: ["concert", "singer", "band", "tour", "song", "orchestra", "festival"],
};

export interface TagInput {
  headline: string;
  excerpt: string;
  categories: string[];
  url: string;
  outlet: Pick<Outlet, "topics" | "countries" | "scope">;
}

export interface Tags {
  topics: string[];
  countries: string[];
  /** True when the rules found no topic and the classifier should be asked. */
  needsClassifier: boolean;
}

/** Section words from the feed categories and the URL path. */
export function sectionTopics(categories: string[], url: string): string[] {
  const words: string[] = [];
  for (const c of categories) words.push(...tokenize(fold(c)));
  try {
    for (const seg of new URL(url).pathname.split("/")) words.push(...tokenize(fold(seg)));
  } catch { /* no path words */ }
  const out: string[] = [];
  for (const w of words) {
    const topic = T.sectionMap[w];
    if (topic && TOPIC_IDS.has(topic) && !out.includes(topic)) out.push(topic);
  }
  return out;
}

export function keywordTopics(text: string): string[] {
  const tokens = new Set(tokenize(fold(text)));
  const scored: [string, number][] = [];
  for (const [topic, words] of Object.entries(KEYWORDS)) {
    if (!TOPIC_IDS.has(topic)) continue;
    let hits = 0;
    for (const w of words) if (tokens.has(w)) hits++;
    if (hits >= T.minKeywordHits) scored.push([topic, hits]);
  }
  return scored.sort((a, b) => b[1] - a[1]).map(([t]) => t);
}

/** ccTLD country hint for a URL ("example.co.uk" → GB); null for generic TLDs. */
export function countryFromUrl(url: string): string | null {
  const tld = hostOf(url).split(".").pop() ?? "";
  return T.ccTldCountries[tld] ?? null;
}

export function tagItem(input: TagInput, maxTopics: number = CONFIG.originals.maxTopics): Tags {
  const topics: string[] = [];
  const add = (t: string) => {
    if (TOPIC_IDS.has(t) && !topics.includes(t) && topics.length < maxTopics) topics.push(t);
  };
  for (const t of sectionTopics(input.categories, input.url)) add(t);
  for (const t of keywordTopics(`${input.headline} ${input.excerpt}`)) add(t);
  // A topical outlet's own topics are a weak prior (only when nothing else matched).
  if (topics.length === 0 && input.outlet.scope === "topical") for (const t of input.outlet.topics) add(t);
  if (topics.length === 0) add("world");
  const hasEvidence = topics.length > 0 && !(topics.length === 1 && topics[0] === "world" && sectionTopics(input.categories, input.url).length === 0);
  const countries = [...input.outlet.countries];
  if (countries.length === 0 && input.outlet.scope === "country") {
    const c = countryFromUrl(input.url);
    if (c) countries.push(c);
  }
  return { topics, countries, needsClassifier: !hasEvidence };
}

/** Keeps only ids from the topic list, at most `max`, preserving order. Validates classifier output. */
export function validateTopics(raw: unknown, max: number = CONFIG.originals.maxTopics): string[] {
  if (!Array.isArray(raw)) return [];
  const out: string[] = [];
  for (const v of raw) {
    if (typeof v === "string" && TOPIC_IDS.has(v) && !out.includes(v)) out.push(v);
    if (out.length >= max) break;
  }
  return out;
}

export interface DedupeCandidate {
  canonicalUrl: string | null;
  headline: string;
  publishedAt: string | null;
}

/** Is `item` already known — same canonical URL, or a near-identical headline within the window? */
export function isDuplicate(item: DedupeCandidate, known: DedupeCandidate[], threshold: number = CONFIG.newsIngest.dedupeTitleSimilarity,
  windowDays: number = CONFIG.newsIngest.dedupeWindowDays): boolean {
  const itemTime = item.publishedAt ? Date.parse(item.publishedAt) : null;
  for (const k of known) {
    if (item.canonicalUrl && k.canonicalUrl && item.canonicalUrl === k.canonicalUrl) return true;
    if (itemTime !== null && k.publishedAt) {
      const gap = Math.abs(itemTime - Date.parse(k.publishedAt)) / 86_400_000;
      if (gap > windowDays) continue;
    }
    if (titleSimilarity(item.headline, k.headline) >= threshold) return true;
  }
  return false;
}

/** Expiry timestamp of a news item: `maxAgeDays` after publication (or after fetch when undated). */
export function newsExpiry(publishedAt: string | null, fetchedAt: Date, maxAgeDays: number = CONFIG.originals.newsMaxAgeDays): string {
  const base = publishedAt ? Date.parse(publishedAt) : fetchedAt.getTime();
  return new Date(Math.max(base, fetchedAt.getTime() - 86_400_000) + maxAgeDays * 86_400_000).toISOString();
}

/** Freshness weight in (0, 1]: halves every `freshnessHalfLifeHours`. Evergreen items (no date) weigh 0.5 flat. */
export function freshness(publishedAt: string | null, now: Date, halfLifeHours: number = CONFIG.originals.freshnessHalfLifeHours): number {
  if (!publishedAt) return 0.5;
  const ageH = Math.max(0, (now.getTime() - Date.parse(publishedAt)) / 3_600_000);
  return Math.pow(0.5, ageH / halfLifeHours);
}
