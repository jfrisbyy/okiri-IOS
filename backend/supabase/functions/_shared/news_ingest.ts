// news_ingest.ts — discovery through outlet feeds, then the article text.
//
// For each outlet due: fetch the RSS/Atom feed, parse it, drop what is already
// known (canonical URL or near-identical headline), and — only where the owner
// has marked the outlet `extraction_allowed` and robots.txt permits — fetch the
// article page and extract the text and images. Pick a lead image (outlet's
// own where `images_allowed`, else a licensed stock photo by topic), tag topics
// and countries, and store ONE shared original. Per-learner rewrites are never
// made here.

import { CONFIG } from "./config.ts";
import { extractArticle, robotsAllows } from "./article_extract.ts";
import type { ExtractedArticle } from "./article_extract.ts";
import type { LlmClient } from "./llm.ts";
import { extractJson } from "./llm.ts";
import { classifyPrompt } from "./prompts.ts";
import { parseFeed } from "./rss.ts";
import type { FeedItem } from "./rss.ts";
import { isDuplicate, newsExpiry, tagItem, validateTopics } from "./news_tagging.ts";
import type { CapStore, OriginalsStore } from "./originals_ports.ts";
import type { OriginalImage, Outlet, OriginalRow } from "./originals_types.ts";
import { hostOf, isHttpsUrl } from "./originals_types.ts";
import { isSourceLanguage } from "./languages.ts";
import { pickStockImage, stockQuery, usableLead } from "./stock_images.ts";
import type { StockImageProvider } from "./stock_images.ts";
import { canonicalUrl, truncate, utcDayOf } from "./text_utils.ts";

export interface HttpResult {
  ok: boolean;
  status: number;
  text: string;
  /** Final URL after redirects. */
  url: string;
}

export interface HttpFetcher {
  get(url: string, opts: { maxBytes: number; accept: string }): Promise<HttpResult>;
}

/** Live fetcher: polite User-Agent, timeout, byte cap. */
export class FetchHttp implements HttpFetcher {
  private userAgent: string;
  private fetchFn: (url: string, init?: RequestInit) => Promise<Response>;
  constructor(contactUrl: string, fetchFn: (url: string, init?: RequestInit) => Promise<Response> = fetch) {
    this.userAgent = `${CONFIG.newsIngest.userAgentName} (+${contactUrl})`;
    this.fetchFn = fetchFn;
  }
  async get(url: string, opts: { maxBytes: number; accept: string }): Promise<HttpResult> {
    const ctl = new AbortController();
    const timer = setTimeout(() => ctl.abort(), CONFIG.newsIngest.fetchTimeoutMs);
    try {
      const res = await this.fetchFn(url, { headers: { "user-agent": this.userAgent, accept: opts.accept }, signal: ctl.signal, redirect: "follow" });
      const reader = res.body?.getReader();
      let text = "";
      if (reader) {
        const dec = new TextDecoder();
        let bytes = 0;
        for (;;) {
          const { done, value } = await reader.read();
          if (done) break;
          bytes += value.length;
          text += dec.decode(value, { stream: true });
          if (bytes > opts.maxBytes) {
            await reader.cancel();
            break;
          }
        }
      } else {
        text = (await res.text()).slice(0, opts.maxBytes);
      }
      return { ok: res.ok, status: res.status, text, url: res.url || url };
    } finally {
      clearTimeout(timer);
    }
  }
}

export interface NewsIngestDeps {
  store: OriginalsStore;
  http: HttpFetcher;
  stock: StockImageProvider[];
  /** Metered classifier client; null disables the LLM fallback. */
  llm: LlmClient | null;
  caps: CapStore;
  now: () => Date;
  sleep: (ms: number) => Promise<void>;
  /** Milliseconds left of the run's budget. */
  timeLeft: () => number;
  /** Write nothing (dry run). */
  dry?: boolean;
}

export interface NewsIngestStats {
  outlets: number;
  feedErrors: number;
  seen: number;
  duplicates: number;
  inserted: number;
  articleFetches: number;
  extractionSkipped: number;
  robotsBlocked: number;
  stockImages: number;
  classified: number;
  noImage: number;
}

function outletImage(item: FeedItem, article: ExtractedArticle | null, outlet: Outlet): OriginalImage | null {
  if (!outlet.imagesAllowed) return null;
  const candidates: { url: string; width: number | null; height: number | null; credit: string | null; alt: string | null }[] = [];
  if (article?.leadImage) candidates.push({ ...article.leadImage });
  if (item.image) candidates.push({ ...item.image, alt: null });
  for (const c of candidates) {
    if (!usableLead(c)) continue;
    return {
      url: c.url, lead: true, afterParagraph: null, credit: c.credit ? truncate(c.credit, 200) : `Image: ${outlet.name}`, creditUrl: item.link,
      alt: c.alt, width: c.width, height: c.height, origin: article?.leadImage?.url === c.url ? "article" : "feed", license: "outlet",
    };
  }
  return null;
}

function inlineImages(article: ExtractedArticle | null, outlet: Outlet, link: string, leadUrl: string | null): OriginalImage[] {
  if (!article || !outlet.imagesAllowed) return [];
  return article.inlineImages
    .filter((i) => isHttpsUrl(i.url) && i.url !== leadUrl)
    .slice(0, CONFIG.originals.maxImages - 1)
    .map((i) => ({
      url: i.url, lead: false, afterParagraph: i.afterParagraph, credit: i.credit ?? `Image: ${outlet.name}`, creditUrl: link, alt: i.alt,
      width: i.width, height: i.height, origin: "article" as const, license: "outlet",
    }));
}

export async function runNewsIngest(deps: NewsIngestDeps): Promise<NewsIngestStats> {
  const C = CONFIG.newsIngest;
  const now = deps.now();
  const stats: NewsIngestStats = {
    outlets: 0, feedErrors: 0, seen: 0, duplicates: 0, inserted: 0, articleFetches: 0, extractionSkipped: 0, robotsBlocked: 0,
    stockImages: 0, classified: 0, noImage: 0,
  };
  const known = await deps.store.recentForDedupe("news", C.dedupeWindowDays + CONFIG.originals.newsMaxAgeDays, now);
  const outlets = await deps.store.outletsDue(C.maxOutletsPerRun, now);
  const robotsCache = new Map<string, string | null>();
  const lastHit = new Map<string, number>();

  const politeGet = async (url: string, opts: { maxBytes: number; accept: string }): Promise<HttpResult> => {
    const host = hostOf(url);
    const wait = (lastHit.get(host) ?? 0) + C.perHostDelayMs - Date.now();
    if (wait > 0) await deps.sleep(wait);
    lastHit.set(host, Date.now());
    return await deps.http.get(url, opts);
  };

  const robotsOk = async (url: string): Promise<boolean> => {
    if (!CONFIG.newsIngest.respectRobots) return true;
    const u = new URL(url);
    if (!robotsCache.has(u.host)) {
      try {
        const r = await politeGet(`${u.protocol}//${u.host}/robots.txt`, { maxBytes: 200_000, accept: "text/plain" });
        robotsCache.set(u.host, r.ok ? r.text : null);
      } catch {
        robotsCache.set(u.host, null);
      }
    }
    const txt = robotsCache.get(u.host);
    return txt === null || txt === undefined ? true : robotsAllows(txt, C.userAgentName, u.pathname + u.search);
  };

  for (const outlet of outlets) {
    if (deps.timeLeft() < 5_000) break;
    stats.outlets++;
    let items: FeedItem[] = [];
    let feedLang: string | null = null;
    let ok = false;
    for (const feedUrl of outlet.feedUrls) {
      try {
        const res = await politeGet(feedUrl, { maxBytes: C.maxFeedBytes, accept: "application/rss+xml, application/atom+xml, application/xml, text/xml" });
        if (!res.ok) continue;
        const parsed = parseFeed(res.text, { maxItems: C.maxItemsPerFeed, excerptMaxChars: CONFIG.originals.maxExcerptChars, now: now });
        items.push(...parsed.items);
        feedLang = feedLang ?? parsed.language;
        ok = true;
      } catch { /* try the next feed URL */ }
    }
    if (!deps.dry) await deps.store.recordPoll(outlet.id, ok, now);
    if (!ok) {
      stats.feedErrors++;
      continue;
    }
    // Newest first, capped per outlet across its feeds.
    items = items.sort((a, b) => (b.publishedAt ?? "").localeCompare(a.publishedAt ?? "")).slice(0, C.maxItemsPerFeed);

    for (const item of items) {
      stats.seen++;
      const canon = canonicalUrl(item.link);
      const candidate = { canonicalUrl: canon, headline: item.title, publishedAt: item.publishedAt };
      if (!canon || isDuplicate(candidate, known)) {
        stats.duplicates++;
        continue;
      }
      // Items older than the news window are not worth storing.
      if (item.publishedAt && now.getTime() - Date.parse(item.publishedAt) > CONFIG.originals.newsMaxAgeDays * 86_400_000) continue;

      let article: ExtractedArticle | null = null;
      if (outlet.extractionAllowed) {
        if (stats.articleFetches >= C.maxArticleFetchesPerRun || deps.timeLeft() < 10_000) {
          stats.extractionSkipped++;
        } else if (!(await robotsOk(item.link))) {
          stats.robotsBlocked++;
        } else {
          stats.articleFetches++;
          try {
            const page = await politeGet(item.link, { maxBytes: C.maxArticleBytes, accept: "text/html" });
            if (page.ok) article = extractArticle(page.text, page.url);
          } catch { /* excerpt-only */ }
        }
      }
      const bodyText = (article?.paragraphs ?? []).join("\n\n").slice(0, CONFIG.originals.maxBodyChars);
      const fullText = bodyText.length >= CONFIG.originals.minFullTextChars;
      const body = fullText ? bodyText : "";

      let tags = tagItem({ headline: item.title, excerpt: item.excerpt, categories: item.categories, url: item.link, outlet }, CONFIG.originals.maxTopics);
      if (tags.needsClassifier && deps.llm && !deps.dry && (await deps.caps.consumeGlobal("classifier", utcDayOf(now), CONFIG.newsTagging.classifierDailyCap))) {
        try {
          const p = classifyPrompt(item.title, item.excerpt);
          const r = await deps.llm.complete({ task: "classify", system: p.system, user: p.user, json: true });
          const topics = validateTopics(extractJson(r.text)?.topics);
          if (topics.length) {
            tags = { ...tags, topics };
            stats.classified++;
          }
        } catch { /* keep the rule-based tags */ }
      }

      const images: OriginalImage[] = [];
      const lead = outletImage(item, article, outlet);
      if (lead) {
        images.push(lead, ...inlineImages(article, outlet, item.link, lead.url));
      } else if (!deps.dry) {
        const stock = await pickStockImage(deps.stock, stockQuery(tags.topics), canon);
        if (stock) {
          images.push(stock.image);
          stats.stockImages++;
        } else {
          stats.noImage++;
        }
      }

      const language = [item.language, article?.language, feedLang, outlet.language].map((l) => l?.toLowerCase().slice(0, 3)).find((l) => isSourceLanguage(l)) ?? outlet.language;
      const row: Omit<OriginalRow, "id"> = {
        kind: "news",
        language,
        headline: truncate(item.title, CONFIG.originals.maxHeadlineChars),
        excerpt: item.excerpt ? truncate(item.excerpt, CONFIG.originals.maxExcerptChars) : null,
        body,
        fullText,
        images: images.slice(0, CONFIG.originals.maxImages),
        topics: tags.topics,
        countries: tags.countries,
        genre: null,
        provenance: {
          origin: "outlet_article", outletId: outlet.id, outletName: outlet.name, url: item.link,
          sources: [{ url: item.link, title: item.title, host: hostOf(item.link), shareAlike: false }], model: null, params: {},
        },
        canonicalUrl: canon,
        publishedAt: item.publishedAt,
        fetchedAt: now.toISOString(),
        expiresAt: newsExpiry(item.publishedAt, now),
      };
      if (deps.dry) {
        stats.inserted++;
        known.push(candidate);
        continue;
      }
      const id = await deps.store.insert(row);
      if (id) {
        stats.inserted++;
        known.push(candidate);
      } else {
        stats.duplicates++;
      }
    }
  }
  if (!deps.dry) await deps.store.purgeExpired(now);
  return stats;
}
