// discover_agent.ts — the personal discovery engine's server half.
//
// From AGGREGATED interest buckets (topic + learner count + weight; no user
// ids, no personal data; buckets under the k-anonymity floor are ignored;
// while too few real buckets exist, an editorial cold-start seed from config
// tops the run up, after the real buckets) it:
//   1. ideates evergreen subjects (recipes, history snippets, places,
//      inventions, trivia) per interest topic, avoiding subjects already covered;
//   2. researches each through a web-search model (Perplexity via OpenRouter);
//   3. gathers sources and images (freely licensed research images, else the
//      search's own result image credited to its page, else a licensed stock photo);
//   4. writes Okiri's OWN short piece from the notes, with an overlap check
//      against the notes and a faithfulness judge (dropped on doubt);
//   5. optionally writes an original short story in a genre (sci-fi, …);
//   6. stores each as a shared original with provenance.
// Per-learner tailoring happens later, at delivery (rewrite endpoint).
//
// Every LLM call is behind an interface (llm.ts / research.ts) with a stub.

import { CONFIG } from "./config.ts";
import { extractJson } from "./llm.ts";
import type { LlmClient } from "./llm.ts";
import { BudgetExceeded } from "./metered_llm.ts";
import type { CapStore, InterestBucket, JudgeLog, OriginalsStore } from "./originals_ports.ts";
import type { OriginalImage, OriginalRow, OriginalSource } from "./originals_types.ts";
import { hostOf, isHttpsUrl } from "./originals_types.ts";
import { ideatePrompt, judgePrompt, piecePrompt, storyPrompt } from "./prompts.ts";
import type { WebResearch, ResearchResult } from "./research.ts";
import { overlapMetrics } from "./rewrite_checks.ts";
import { pickStockImage, stockQuery, stockQueryForGenre } from "./stock_images.ts";
import type { StockImageProvider } from "./stock_images.ts";
import { fold, titleSimilarity, truncate, utcDayOf, wordCount } from "./text_utils.ts";
import { topicNodesFor } from "./news_tagging.ts";

export interface DiscoverDeps {
  store: OriginalsStore;
  research: WebResearch;
  /** Metered writer/judge client. */
  llm: LlmClient;
  stock: StockImageProvider[];
  resolveImages?: (hints: OriginalImage[]) => Promise<OriginalImage[]>;
  caps: CapStore;
  now: () => Date;
  /** Deterministic randomness for genre choice (tests pass a fixed one). */
  random: () => number;
  dry?: boolean;
  /** Where faithfulness verdicts are kept (training data, FE-7); optional. */
  judgeLog?: JudgeLog;
}

export interface DiscoverStats {
  buckets: number;
  ignoredSmallBuckets: number;
  /** Editorial cold-start seed buckets added this run (not derived from learners). */
  seedBuckets: number;
  subjects: number;
  researched: number;
  pieces: number;
  stories: number;
  droppedOverlap: number;
  droppedUnsupported: number;
  droppedFewSources: number;
  droppedDuplicate: number;
  stopped: "budget" | "piece_cap" | "research_cap" | null;
}

/** Buckets that may drive research: above the k-anonymity floor, heaviest first. Validates topic/genre ids against the closed lists. */
export function usableBuckets(buckets: InterestBucket[]): { usable: InterestBucket[]; ignored: number } {
  const topics = new Set<string>(CONFIG.newsTagging.topics);
  const genres = new Set<string>(CONFIG.discover.storyGenres);
  let ignored = 0;
  const usable: InterestBucket[] = [];
  for (const b of buckets) {
    if (!topics.has(b.topic) || (b.storyGenre !== null && !genres.has(b.storyGenre))) continue;
    if (b.learners < CONFIG.discover.minLearnersPerBucket) {
      ignored++;
      continue;
    }
    usable.push(b);
  }
  usable.sort((a, b) => b.weight - a.weight || b.learners - a.learners);
  return { usable: usable.slice(0, CONFIG.discover.maxBucketsPerRun), ignored };
}

export interface ColdStartOptions {
  /** Below this many real buckets the seed tops the run up (0 = off). */
  whenBelow: number;
  /** Real + seed buckets the top-up aims for. */
  topUpTo: number;
  /** Weight given to seed buckets. */
  weight: number;
  /** Seed per target language. */
  seed: Record<string, { topic: string; storyGenre: string | null }[]>;
  /** Target languages whose seed is used. */
  languages: string[];
}

function defaultColdStart(): ColdStartOptions {
  const D = CONFIG.discover;
  return {
    whenBelow: D.coldStartWhenBucketsBelow, topUpTo: D.coldStartTopUpTo, weight: D.coldStartSeedWeight, seed: D.coldStartSeed,
    languages: Object.keys(CONFIG.languages),
  };
}

/**
 * Editorial seed buckets to add after the real (k-anonymous) ones, or none when enough real buckets exist.
 * Seed buckets carry no learner count (they are not derived from learners) and a weight below any real one.
 * The window rotates by run slot (runEveryHours), so successive runs cover different topics.
 */
export function coldStartBuckets(real: InterestBucket[], now: Date, opts: ColdStartOptions = defaultColdStart()): InterestBucket[] {
  if (opts.whenBelow <= 0 || real.length >= opts.whenBelow) return [];
  const need = Math.min(opts.topUpTo, CONFIG.discover.maxBucketsPerRun) - real.length;
  if (need <= 0) return [];
  const topics = new Set<string>(CONFIG.newsTagging.topics);
  const genres = new Set<string>(CONFIG.discover.storyGenres);
  const key = (b: { topic: string; storyGenre: string | null }) => `${b.topic}|${b.storyGenre ?? ""}`;
  const seen = new Set<string>();
  const pool: { topic: string; storyGenre: string | null }[] = [];
  for (const lang of opts.languages) {
    for (const s of opts.seed[lang] ?? []) {
      if (!topics.has(s.topic) || (s.storyGenre !== null && !genres.has(s.storyGenre)) || seen.has(key(s))) continue;
      seen.add(key(s));
      pool.push(s);
    }
  }
  if (pool.length === 0) return [];
  const taken = new Set(real.map(key));
  const slot = Math.floor(now.getTime() / (CONFIG.discover.runEveryHours * 3_600_000));
  const start = (slot * Math.max(opts.topUpTo, 1)) % pool.length;
  const out: InterestBucket[] = [];
  for (let i = 0; i < pool.length && out.length < need; i++) {
    const s = pool[(start + i) % pool.length];
    if (taken.has(key(s))) continue;
    out.push({ topic: s.topic, storyGenre: s.storyGenre, learners: 0, weight: opts.weight });
  }
  return out;
}

/** Provenance tag: whether a row came from real (aggregated) learner interest or the editorial cold-start seed. */
function interestOf(b: InterestBucket): string {
  return b.learners > 0 ? "learners" : "cold_start_seed";
}

/** Piece genre for a topic (rotates through the closed list; stable per subject index). */
export function pieceGenreFor(topic: string, index: number): string {
  const byTopic: Record<string, string[]> = {
    food: ["recipe", "trivia"], history: ["history", "biography"], sports: ["sport_history", "biography"], places: ["place", "trivia"],
    travel: ["place", "trivia"], science: ["science", "invention"], technology: ["invention", "science"], culture: ["culture", "history"],
    music: ["biography", "culture"], animals: ["science", "trivia"],
  };
  const options = byTopic[topic] ?? CONFIG.discover.pieceGenres;
  return options[index % options.length];
}

function toSources(r: ResearchResult): OriginalSource[] {
  return r.sources.slice(0, CONFIG.discover.maxSources).map((s) => ({
    url: s.url, title: s.title, host: s.host || hostOf(s.url),
    shareAlike: CONFIG.discover.shareAlikeHosts.some((h) => (s.host || hostOf(s.url)).endsWith(h)),
  }));
}

/**
 * The search's own result image for a piece (FE-7: "images come from the search result's images
 * where available"), credited to the page it is on; null when the search returned none usable.
 */
export function searchResultImage(r: ResearchResult): OriginalImage | null {
  for (const i of r.images) {
    if (!i.fromSearch || !isHttpsUrl(i.url) || !i.pageUrl) continue;
    if (typeof i.width === "number" && i.width < CONFIG.images.minLeadWidth) continue;
    return {
      url: i.url, lead: true, afterParagraph: null, credit: `Image: ${hostOf(i.pageUrl)}`, creditUrl: i.pageUrl, alt: null,
      width: i.width ?? null, height: null, origin: "search_result", license: "source",
    };
  }
  return null;
}

/** Research images that are freely licensed and credited; everything else is ignored. */
export function licensedResearchImages(r: ResearchResult): OriginalImage[] {
  const out: OriginalImage[] = [];
  for (const i of r.images) {
    if (i.fromSearch) continue;
    if (!isHttpsUrl(i.url) || !CONFIG.images.freelyLicensedImageHosts.includes(hostOf(i.url))) continue;
    if (!i.credit || !i.license) continue;
    out.push({
      url: i.url, lead: out.length === 0, afterParagraph: out.length === 0 ? null : out.length, credit: truncate(i.credit, 200),
      creditUrl: i.pageUrl, alt: null, width: null, height: null, origin: "wikimedia", license: i.license,
    });
    if (out.length >= CONFIG.discover.maxImages) break;
  }
  return out;
}

async function judged(deps: DiscoverDeps, notes: string, text: string, writerModel: string, language: string): Promise<boolean> {
  if (!CONFIG.discover.judgeFaithfulness) return true;
  const p = judgePrompt(notes, text);
  const res = await deps.llm.complete({ task: "judge", system: p.system, user: p.user, json: true });
  const v = extractJson(res.text);
  const supported = v?.supported === true;
  await deps.judgeLog?.record({
    task: "discover_piece", originalId: null, targetLanguage: null, level: null, sourceLanguage: language, writerModel, judgeModel: res.model,
    promptVersion: null, supported, issues: Array.isArray(v?.issues) ? (v!.issues as unknown[]).map(String) : [], sampled: false,
    sourceText: notes, candidateText: text, tailoringHash: null,
  });
  return supported;
}

function parsePiece(text: string): { headline: string; excerpt: string | null; paragraphs: string[] } | null {
  const o = extractJson(text);
  const headline = typeof o?.headline === "string" ? o.headline.trim() : "";
  const paragraphs = Array.isArray(o?.paragraphs) ? (o!.paragraphs as unknown[]).filter((p): p is string => typeof p === "string").map((p) => p.trim()).filter(Boolean) : [];
  if (!headline || paragraphs.length < 2) return null;
  return { headline: truncate(headline, CONFIG.originals.maxHeadlineChars), excerpt: typeof o?.excerpt === "string" ? truncate(o.excerpt.trim(), CONFIG.originals.maxExcerptChars) : null, paragraphs };
}

export async function runDiscover(deps: DiscoverDeps): Promise<DiscoverStats> {
  const D = CONFIG.discover;
  const now = deps.now();
  const day = utcDayOf(now);
  const stats: DiscoverStats = {
    buckets: 0, ignoredSmallBuckets: 0, seedBuckets: 0, subjects: 0, researched: 0, pieces: 0, stories: 0, droppedOverlap: 0, droppedUnsupported: 0,
    droppedFewSources: 0, droppedDuplicate: 0, stopped: null,
  };
  const { usable, ignored } = usableBuckets(await deps.store.interestBuckets());
  stats.buckets = usable.length;
  stats.ignoredSmallBuckets = ignored;
  // Real interest first; the editorial seed only fills in behind it while there are too few real buckets.
  const seed = coldStartBuckets(usable, now);
  stats.seedBuckets = seed.length;
  const runBuckets = [...usable, ...seed];
  if (runBuckets.length === 0) return stats;

  const recent = [
    ...(await deps.store.recentForDedupe("discover", D.repeatWindowDays, now)),
    ...(await deps.store.recentForDedupe("story", D.repeatWindowDays, now)),
  ];
  const titles = recent.map((r) => r.headline);
  let written = 0;
  const maxPieces = Math.min(D.maxPiecesPerRun, CONFIG.costCaps.discoverDailyPieces);
  const language = D.defaultSourceLanguage;

  const takePiece = async (): Promise<boolean> => {
    if (written >= maxPieces) return false;
    if (!(await deps.caps.consumeGlobal("discover_piece", day, CONFIG.costCaps.discoverDailyPieces))) {
      stats.stopped = "piece_cap";
      return false;
    }
    return true;
  };

  try {
    for (const bucket of runBuckets) {
      if (written >= maxPieces || stats.stopped) break;
      const wantStory = bucket.storyGenre !== null && deps.random() < Math.max(D.storyShare, 0);
      if (wantStory) {
        if (!(await takePiece())) break;
        const genre = bucket.storyGenre!;
        const p = storyPrompt({ genre, language, theme: bucket.topic });
        const res = await deps.llm.complete({ task: "story", system: p.system, user: p.user, json: true });
        const story = parsePiece(res.text);
        const words = story ? wordCount(story.paragraphs.join(" ")) : 0;
        if (!story || words < D.storyWords[0] * 0.5 || titles.some((t) => titleSimilarity(t, story.headline) >= D.dedupeTitleSimilarity)) {
          stats.droppedDuplicate++;
          continue;
        }
        const stock = deps.dry ? null : await pickStockImage(deps.stock, stockQueryForGenre(genre), story.headline);
        const row: Omit<OriginalRow, "id"> = {
          kind: "story", language, headline: story.headline, excerpt: story.excerpt, body: story.paragraphs.join("\n\n").slice(0, CONFIG.originals.maxBodyChars),
          fullText: true, images: stock ? [stock.image] : [], topics: [bucket.topic], topicIds: topicNodesFor([bucket.topic]), countries: [], genre,
          provenance: { origin: "okiri_story", outletId: null, outletName: null, url: null, sources: [], model: res.model, params: { genre, theme: bucket.topic, interest: interestOf(bucket) } },
          canonicalUrl: null, publishedAt: now.toISOString(), fetchedAt: now.toISOString(),
          expiresAt: new Date(now.getTime() + CONFIG.originals.storyMaxAgeDays * 86_400_000).toISOString(),
        };
        if (!deps.dry) await deps.store.insert(row);
        titles.push(story.headline);
        stats.stories++;
        written++;
        continue;
      }

      // Evergreen research pieces for this topic.
      const genre = pieceGenreFor(bucket.topic, written);
      const ip = ideatePrompt(bucket.topic, genre, titles, 2, language);
      const subjects = ((extractJson((await deps.llm.complete({ task: "ideate", system: ip.system, user: ip.user, json: true })).text)?.subjects) ?? []) as unknown[];
      for (const s of subjects.filter((x): x is string => typeof x === "string").slice(0, 2)) {
        if (written >= maxPieces || stats.stopped) break;
        const subject = truncate(s.trim(), 120);
        stats.subjects++;
        if (!subject || titles.some((t) => titleSimilarity(t, subject) >= D.dedupeTitleSimilarity)) {
          stats.droppedDuplicate++;
          continue;
        }
        if (!(await deps.caps.consumeGlobal("research", day, CONFIG.costCaps.researchDailyCalls))) {
          stats.stopped = "research_cap";
          break;
        }
        if (!(await takePiece())) break;
        const research = await deps.research.research({ topic: subject, genre, language });
        stats.researched++;
        if (research.sources.length < D.minSources || research.facts.length === 0) {
          stats.droppedFewSources++;
          continue;
        }
        const pp = piecePrompt({ topic: subject, genre, language, facts: research.facts, sources: research.sources });
        const res = await deps.llm.complete({ task: "piece", system: pp.system, user: pp.user, json: true });
        const piece = parsePiece(res.text);
        if (!piece || titles.some((t) => titleSimilarity(t, piece.headline) >= D.dedupeTitleSimilarity)) {
          stats.droppedDuplicate++;
          continue;
        }
        const text = piece.paragraphs.join("\n\n");
        const notes = research.facts.join("\n");
        const m = overlapMetrics(text, notes);
        if (m.trigramShare > D.maxTrigramShare || m.longestRun > D.maxCopiedRunWords) {
          stats.droppedOverlap++;
          continue;
        }
        if (!(await judged(deps, notes, `${piece.headline}\n${text}`, res.model, language))) {
          stats.droppedUnsupported++;
          continue;
        }
        let images = await deps.resolveImages?.(licensedResearchImages(research)) ?? [];
        const fromSearch = images.length === 0 ? searchResultImage(research) : null;
        if (fromSearch) images = [fromSearch];
        if (images.length === 0 && !deps.dry) {
          const stock = await pickStockImage(deps.stock, stockQuery([bucket.topic]), subject);
          if (stock) images = [stock.image];
        }
        const sources = toSources(research);
        const row: Omit<OriginalRow, "id"> = {
          kind: "discover", language, headline: piece.headline, excerpt: piece.excerpt, body: text.slice(0, CONFIG.originals.maxBodyChars), fullText: true,
          images, topics: [bucket.topic], topicIds: topicNodesFor([bucket.topic]), countries: [], genre,
          provenance: {
            origin: "web_research", outletId: null, outletName: null, url: sources[0]?.url ?? null, sources, model: res.model,
            params: { subject: fold(subject), genre, topic: bucket.topic, researchModel: research.model, interest: interestOf(bucket) },
          },
          canonicalUrl: null, publishedAt: now.toISOString(), fetchedAt: now.toISOString(),
          expiresAt: new Date(now.getTime() + CONFIG.originals.discoverMaxAgeDays * 86_400_000).toISOString(),
        };
        if (!deps.dry) await deps.store.insert(row);
        titles.push(piece.headline, subject);
        stats.pieces++;
        written++;
      }
    }
  } catch (e) {
    if (e instanceof BudgetExceeded) stats.stopped = "budget";
    else throw e;
  }
  return stats;
}
