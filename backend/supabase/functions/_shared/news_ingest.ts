// news_ingest.ts — news from Perplexity search (FE-7, owner decision 8 December 2026).
//
// There is no outlet catalogue and no article extraction. Each run plans a few
// searches (international news; the countries, followed outlets and domains
// that feed requests asked news for, counted anonymously in `news_demand`),
// asks the search model (Sonar through OpenRouter, server key) for recent
// stories with their own URLs and short sourced notes, and keeps only stories
// whose URL the search actually cited. A followed outlet narrows its search to
// the outlet's domain, and its results are held to that domain. The outlet a
// story is credited to is the domain its URL belongs to (`news_sources` records
// what results cite: that is what learners follow). Images come from the
// search's own result images, credited to the outlet; otherwise a licensed stock
// photo by topic. Each story becomes ONE shared original whose body is the
// sourced notes; the shared level versions (and paid learners' personal
// versions) are written from it later. Per-learner text is never made here.

import { CONFIG } from "./config.ts";
import type { LlmClient, LlmResponse } from "./llm.ts";
import { extractJson } from "./llm.ts";
import { BudgetExceeded } from "./metered_llm.ts";
import { isDuplicate, newsExpiry, outletDomain, tagItem, topicNodesFor, validateTopics } from "./news_tagging.ts";
import type { CapStore, OriginalsStore } from "./originals_ports.ts";
import type { OriginalImage, OriginalRow } from "./originals_types.ts";
import { hostOf, isHttpsUrl } from "./originals_types.ts";
import { isSourceLanguage } from "./languages.ts";
import { filterOutletDemand } from "./news_guard.ts";
import { newsSearchPrompt } from "./prompts.ts";
import type { NewsSearchDesk } from "./prompts.ts";
import { genericNewsImage } from "./article_image.ts";
import { pageProblem } from "./news_quality.ts";
import type { StockImageProvider } from "./stock_images.ts";
import { canonicalUrl, truncate, utcDayOf } from "./text_utils.ts";
import { TOPIC_TREE } from "./topics.ts";
import type { TopicTree } from "./topics.ts";

/** Widens `as const` literals so tests may pass other values of the same shape. */
type Widened<T> = T extends number ? number : T extends string ? string : T extends boolean ? boolean
  : { readonly [K in keyof T]: Widened<T[K]> };
export type NewsSearchConfig = Widened<typeof CONFIG.newsSearch>;

export interface NewsIngestDeps {
  store: OriginalsStore;
  /** Metered search client (BudgetExceeded stops the run). */
  llm: LlmClient;
  stock: StockImageProvider[];
  caps: CapStore;
  now: () => Date;
  /** Milliseconds left of the run's budget. */
  timeLeft: () => number;
  /** Write nothing (dry run; the searches still run). */
  dry?: boolean;
  cfg?: NewsSearchConfig;
  tree?: TopicTree;
  /**
   * Wave 5 (task #39, news_quality.ts): outlet domains the owner blocked (`news_sources.blocked`); stories from
   * them, and stories whose URL is not an article page, are never stored. Absent: the config's list only.
   */
  blockedDomains?: () => Promise<string[]>;
  /** Wave 5: leave a story with no result image imageless here; the `news_quality` job looks up the article's own image first, then stock. */
  deferStock?: boolean;
}

export interface NewsIngestStats {
  searches: number;
  stories: number;
  inserted: number;
  duplicates: number;
  uncited: number;
  offDomain: number;
  tooFewFacts: number;
  stale: number;
  resultImages: number;
  stockImages: number;
  noImage: number;
  /** Wave 5: stories whose URL is not an article page or whose outlet is blocked (never stored). */
  notArticle: number;
  stopped: "budget" | "search_cap" | "time" | null;
}

/** International desks rotate through these slugs (one per run slot), so runs do not repeat one query. */
const INTL_ANGLES: (string | null)[] = [null, "politics", "business", "science", "sports", "culture", "technology", "environment"];

/**
 * The searches of one run: international news first, then the most requested countries,
 * followed outlets (batched into domain filters) and domains, capped by `maxSearchesPerRun`.
 */
export async function planNewsSearches(store: OriginalsStore, now: Date, cfg: NewsSearchConfig = CONFIG.newsSearch, tree: TopicTree = TOPIC_TREE): Promise<NewsSearchDesk[]> {
  const desks: NewsSearchDesk[] = [];
  const hour = now.getUTCHours();
  for (let i = 0; i < cfg.intlSearchesPerRun; i++) {
    const angle = INTL_ANGLES[(hour * cfg.intlSearchesPerRun + i) % INTL_ANGLES.length];
    const node = angle === null ? null : CONFIG.newsTopicTree.map[angle];
    desks.push({ kind: "intl", country: null, topicLabel: node === undefined || node === null ? null : tree.nodes.get(node)?.label ?? null, domains: [] });
  }
  for (const c of await store.newsDemand("country", cfg.demandWindowDays, cfg.maxCountrySearchesPerRun)) {
    if (/^[A-Z]{2}$/.test(c.ref)) desks.push({ kind: "country", country: c.ref, topicLabel: null, domains: [] });
  }
  const requested = (await store.newsDemand("outlet", cfg.demandWindowDays, cfg.maxOutletSearchesPerRun * cfg.maxDomainsPerSearch))
    .map((o) => o.ref).filter((d) => /^[a-z0-9][a-z0-9.-]{0,98}[a-z0-9]$/.test(d) && d.includes("."));
  // H5 (security audit): demand alone never makes an outlet searchable; only approved or organically cited ones.
  const outlets = await filterOutletDemand(store, requested);
  for (let i = 0; i < outlets.length; i += cfg.maxDomainsPerSearch) {
    desks.push({ kind: "outlet", country: null, topicLabel: null, domains: outlets.slice(i, i + cfg.maxDomainsPerSearch) });
  }
  for (const t of await store.newsDemand("topic", cfg.demandWindowDays, cfg.maxTopicSearchesPerRun)) {
    const label = tree.nodes.get(Number(t.ref))?.label;
    if (label) desks.push({ kind: "topic", country: null, topicLabel: label, domains: [] });
  }
  return desks.slice(0, cfg.maxSearchesPerRun);
}

/** One story a search returned, validated. */
export interface NewsHit {
  headline: string;
  url: string;
  canonical: string;
  outletId: string;
  outletName: string;
  publishedAt: string | null;
  countries: string[];
  language: string;
  topics: string[];
  topicIds: number[];
  facts: string[];
  image: OriginalImage | null;
}

export type HitProblem = "uncited" | "off_domain" | "too_few_facts" | "stale" | "malformed";

/** Is `domain` (an outlet id) one of the allowed outlet domains, or below one? */
function inDomains(domain: string, allowed: readonly string[]): boolean {
  return allowed.some((d) => domain === d || domain.endsWith(`.${d}`));
}

/**
 * The stories of one search reply, each checked: its URL must be one the search cited, on the
 * desk's domains for a followed-outlet search, recent, and with enough sourced notes. Problems are
 * counted, never served.
 */
export function parseNewsSearch(
  res: Pick<LlmResponse, "text" | "citations" | "searchResults" | "images">,
  desk: NewsSearchDesk,
  now: Date,
  cfg: NewsSearchConfig = CONFIG.newsSearch,
): { hits: NewsHit[]; problems: HitProblem[] } {
  const obj = extractJson(res.text);
  const raw = Array.isArray(obj?.stories) ? obj!.stories as unknown[] : [];
  const cited = new Set<string>();
  for (const u of [...res.citations, ...(res.searchResults ?? []).map((r) => r.url)]) {
    const c = canonicalUrl(u);
    if (c) cited.add(c);
  }
  const sourceTitles = new Map((res.searchResults ?? []).map(r => [canonicalUrl(r.url), r.title] as const));
  const hits: NewsHit[] = [];
  const problems: HitProblem[] = [];
  const maxAge = CONFIG.originals.newsMaxAgeDays * 86_400_000;
  for (const r of raw.slice(0, cfg.storiesPerSearch * 2)) {
    const o = r as Record<string, unknown>;
    const headline = typeof o?.headline === "string" ? o.headline.trim() : "";
    const url = typeof o?.url === "string" ? o.url.trim() : "";
    const canonical = isHttpsUrl(url) ? canonicalUrl(url) : null;
    const outletId = canonical ? outletDomain(url) : null;
    if (!headline || !canonical || !outletId) {
      problems.push("malformed");
      continue;
    }
    // Never invent: the story's own page must be one the search cited.
    const sourceTitle = sourceTitles.get(canonical);
    if (!cited.has(canonical) || (sourceTitle && !matchesSourceTitle(headline, sourceTitle))) {
      problems.push("uncited");
      continue;
    }
    if (desk.kind === "outlet" && !inDomains(outletId, desk.domains)) {
      problems.push("off_domain");
      continue;
    }
    const facts = Array.isArray(o.facts)
      ? [...new Set((o.facts as unknown[]).filter((f): f is string => typeof f === "string").map((f) => truncate(f.trim(), 400)).filter(Boolean))]
      : [];
    if (facts.length < cfg.minFactsPerStory) {
      problems.push("too_few_facts");
      continue;
    }
    const t = typeof o.publishedAt === "string" ? Date.parse(o.publishedAt) : NaN;
    const publishedAt = Number.isFinite(t) && t <= now.getTime() + 3_600_000 ? new Date(t).toISOString() : null;
    if (publishedAt && now.getTime() - Date.parse(publishedAt) > maxAge) {
      problems.push("stale");
      continue;
    }
    const modelCountries = Array.isArray(o.countries)
      ? (o.countries as unknown[]).filter((c): c is string => typeof c === "string").map((c) => c.trim().toUpperCase()).filter((c) => /^[A-Z]{2}$/.test(c))
      : [];
    const tags = tagItem({
      headline, excerpt: facts.join(" "), categories: [], url,
      countries: [...(desk.country ? [desk.country] : []), ...modelCountries],
    }, CONFIG.originals.maxTopics);
    const modelTopics = validateTopics(o.topics);
    const topics = modelTopics.length > 0 ? modelTopics : tags.topics;
    const outletName = typeof o.outlet === "string" && o.outlet.trim() ? truncate(o.outlet.trim(), cfg.maxOutletNameChars) : outletId;
    const lang = typeof o.language === "string" ? o.language.trim().toLowerCase() : "";
    hits.push({
      headline: truncate(headline, CONFIG.originals.maxHeadlineChars),
      url,
      canonical,
      outletId,
      outletName,
      publishedAt,
      countries: tags.countries,
      language: isSourceLanguage(lang) ? lang : cfg.defaultSourceLanguage,
      topics,
      topicIds: topicNodesFor(topics, CONFIG.newsTopicTree.fallbackNode),
      facts: facts.slice(0, cfg.maxFactsPerStory),
      image: resultImage(res.images ?? [], url, outletName),
    });
    if (hits.length >= cfg.storiesPerSearch) break;
  }
  return { hits, problems };
}

/** Compare the source-language headline to the title returned for the same search URL. */
function matchesSourceTitle(headline: string, source: string): boolean {
  const words = (s: string) => s.normalize("NFKC").toLowerCase().match(/[\p{L}\p{N}]+/gu) ?? [];
  const a = words(headline), b = words(source);
  if (!a.length || !b.length) return false;
  const plainA = a.join(" "), plainB = b.join(" ");
  if (plainB.includes(plainA) || plainA.includes(plainB) && b.length >= 3) return true;
  const significant = new Set(a.filter(word => word.length > 2));
  const matching = new Set(b.filter(word => significant.has(word)));
  return matching.size >= 2 && matching.size >= significant.size * 0.55;
}

/** The search's own image for a story's page, credited to the outlet; null when none fits. */
export function resultImage(images: NonNullable<LlmResponse["images"]>, storyUrl: string, outletName: string): OriginalImage | null {
  const page = canonicalUrl(storyUrl);
  if (!page) return null;
  for (const i of images) {
    if (!isHttpsUrl(i.imageUrl) || !i.originUrl) continue;
    const samePage = canonicalUrl(i.originUrl) === page;
    if (!samePage || genericNewsImage(i.imageUrl)) continue;
    if (i.width !== null && i.width < CONFIG.images.minLeadWidth) continue;
    return {
      url: i.imageUrl, lead: true, afterParagraph: null, credit: `Image: ${outletName}`, creditUrl: storyUrl, alt: null,
      width: i.width, height: i.height, origin: "search_result", license: "source",
    };
  }
  return null;
}

export async function runNewsIngest(deps: NewsIngestDeps): Promise<NewsIngestStats> {
  const cfg = deps.cfg ?? CONFIG.newsSearch;
  const now = deps.now();
  const day = utcDayOf(now);
  const stats: NewsIngestStats = {
    searches: 0, stories: 0, inserted: 0, duplicates: 0, uncited: 0, offDomain: 0, tooFewFacts: 0, stale: 0, resultImages: 0, stockImages: 0,
    noImage: 0, notArticle: 0, stopped: null,
  };
  const blocked = deps.blockedDomains ? await deps.blockedDomains().catch(() => [] as string[]) : [];
  const known = await deps.store.recentForDedupe("news", CONFIG.newsIngest.dedupeWindowDays + CONFIG.originals.newsMaxAgeDays, now);
  const desks = await planNewsSearches(deps.store, now, cfg, deps.tree ?? TOPIC_TREE);
  try {
    for (const desk of desks) {
      if (deps.timeLeft() < 10_000) {
        stats.stopped = "time";
        break;
      }
      if (!(await deps.caps.consumeGlobal("news_search", day, cfg.dailySearchCap))) {
        stats.stopped = "search_cap";
        break;
      }
      const p = newsSearchPrompt(desk, cfg.storiesPerSearch, cfg.minFactsPerStory, cfg.maxFactsPerStory);
      const res = await deps.llm.complete({
        task: "research", model: cfg.model, system: p.system, user: p.user, json: true,
        search: { domains: desk.domains.length ? desk.domains : undefined, recency: cfg.recency, images: cfg.returnImages, contextSize: cfg.searchContextSize },
      });
      stats.searches++;
      const { hits, problems } = parseNewsSearch(res, desk, now, cfg);
      stats.uncited += problems.filter((x) => x === "uncited").length;
      stats.offDomain += problems.filter((x) => x === "off_domain").length;
      stats.tooFewFacts += problems.filter((x) => x === "too_few_facts").length;
      stats.stale += problems.filter((x) => x === "stale").length;
      for (const hit of hits) {
        stats.stories++;
        if (pageProblem(hit.url, blocked)) {
          stats.notArticle++;
          continue;
        }
        const candidate = { canonicalUrl: hit.canonical, headline: hit.headline, publishedAt: hit.publishedAt };
        if (isDuplicate(candidate, known)) {
          stats.duplicates++;
          continue;
        }
        const images: OriginalImage[] = [];
        if (hit.image) {
          images.push(hit.image);
          stats.resultImages++;
        } else {
          stats.noImage++;
        }
        const row: Omit<OriginalRow, "id"> = {
          kind: "news",
          language: hit.language,
          headline: hit.headline,
          excerpt: truncate(hit.facts[0], CONFIG.originals.maxExcerptChars),
          body: hit.facts.join("\n").slice(0, CONFIG.originals.maxBodyChars),
          fullText: true,
          images,
          topics: hit.topics,
          topicIds: hit.topicIds,
          countries: hit.countries,
          genre: null,
          provenance: {
            origin: "web_search", outletId: hit.outletId, outletName: hit.outletName, url: hit.url,
            sources: [{ url: hit.url, title: hit.headline, host: hostOf(hit.url), shareAlike: false }], model: res.model,
            params: { desk: desk.kind, country: desk.country, topic: desk.topicLabel, domains: desk.domains.join(",") || null },
          },
          canonicalUrl: hit.canonical,
          publishedAt: hit.publishedAt,
          fetchedAt: now.toISOString(),
          expiresAt: newsExpiry(hit.publishedAt, now),
        };
        known.push(candidate);
        if (deps.dry) {
          stats.inserted++;
          continue;
        }
        const id = await deps.store.insert(row);
        if (id) {
          stats.inserted++;
          await deps.store.recordSource(hit.outletId, hit.outletName);
        } else {
          stats.duplicates++;
        }
      }
    }
  } catch (e) {
    if (e instanceof BudgetExceeded) stats.stopped = "budget";
    else throw e;
  }
  if (!deps.dry) await deps.store.purgeExpired(now);
  return stats;
}
