// stock_images.ts — lead-image choice and the licensed stock fallback.
//
// A news card leads with the article's own head image when the outlet gave a
// usable one; otherwise a generic stock photo for the story's topic. Stock
// photos come from Unsplash or Pexels (both allow commercial use without a
// fee, with API rules about hotlinking and credit: see
// docs/backend-news-discover.md "Licence notes"). Providers sit behind
// `StockImageProvider` so tests use a stub and a missing key degrades to "no
// image" instead of an error.

import { CONFIG } from "./config.ts";
import type { OriginalImage } from "./originals_types.ts";
import { isHttpsUrl } from "./originals_types.ts";
import { truncate } from "./text_utils.ts";

export interface StockPhoto {
  provider: "unsplash" | "pexels" | "stub";
  id: string;
  /** Hotlinked image URL (providers require using their CDN URLs). */
  url: string;
  width: number;
  height: number;
  alt: string | null;
  photographer: string;
  photographerUrl: string | null;
  /** The photo's page on the provider (credit link target). */
  pageUrl: string;
  /** Unsplash only: call this when a photo is used (their API guideline). */
  downloadLocation: string | null;
}

export interface StockImageProvider {
  readonly name: StockPhoto["provider"];
  /** Landscape photos for a search query; may return fewer than `perPage`; throws only on transport errors. */
  search(query: string, perPage: number): Promise<StockPhoto[]>;
  /** Called once when a photo is actually attached (Unsplash's download-tracking requirement). */
  trackUse?(photo: StockPhoto): Promise<void>;
}

type Fetch = (url: string, init?: RequestInit) => Promise<Response>;

async function getJson(fetchFn: Fetch, url: string, headers: Record<string, string>, timeoutMs: number): Promise<unknown> {
  const ctl = new AbortController();
  const timer = setTimeout(() => ctl.abort(), timeoutMs);
  try {
    const res = await fetchFn(url, { headers, signal: ctl.signal });
    if (!res.ok) throw new Error(`stock provider ${res.status}`);
    return await res.json();
  } finally {
    clearTimeout(timer);
  }
}

export class UnsplashProvider implements StockImageProvider {
  readonly name = "unsplash" as const;
  private accessKey: string;
  private fetchFn: Fetch;
  constructor(accessKey: string, fetchFn: Fetch = fetch) {
    this.accessKey = accessKey;
    this.fetchFn = fetchFn;
  }

  async search(query: string, perPage: number): Promise<StockPhoto[]> {
    const u = new URL(`${CONFIG.images.unsplashBaseUrl}/search/photos`);
    u.searchParams.set("query", query);
    u.searchParams.set("per_page", String(perPage));
    u.searchParams.set("orientation", "landscape");
    u.searchParams.set("content_filter", "high");
    const data = await getJson(this.fetchFn, u.toString(), { authorization: `Client-ID ${this.accessKey}`, "accept-version": "v1" }, CONFIG.images.stockTimeoutMs);
    // deno-lint-ignore no-explicit-any
    const results: any[] = (data as any)?.results ?? [];
    const out: StockPhoto[] = [];
    for (const r of results) {
      const url = r?.urls?.regular;
      if (!isHttpsUrl(url) || !r?.user?.name || !r?.links?.html) continue;
      out.push({
        provider: "unsplash", id: String(r.id), url, width: Number(r.width) || 0, height: Number(r.height) || 0,
        alt: r.alt_description ?? r.description ?? null, photographer: String(r.user.name),
        photographerUrl: r.user?.links?.html ?? null, pageUrl: String(r.links.html), downloadLocation: r.links?.download_location ?? null,
      });
    }
    return out;
  }

  async trackUse(photo: StockPhoto): Promise<void> {
    if (!photo.downloadLocation) return;
    await getJson(this.fetchFn, photo.downloadLocation, { authorization: `Client-ID ${this.accessKey}` }, CONFIG.images.stockTimeoutMs).catch(() => {});
  }
}

export class PexelsProvider implements StockImageProvider {
  readonly name = "pexels" as const;
  private apiKey: string;
  private fetchFn: Fetch;
  constructor(apiKey: string, fetchFn: Fetch = fetch) {
    this.apiKey = apiKey;
    this.fetchFn = fetchFn;
  }

  async search(query: string, perPage: number): Promise<StockPhoto[]> {
    const u = new URL(`${CONFIG.images.pexelsBaseUrl}/search`);
    u.searchParams.set("query", query);
    u.searchParams.set("per_page", String(perPage));
    u.searchParams.set("orientation", "landscape");
    const data = await getJson(this.fetchFn, u.toString(), { authorization: this.apiKey }, CONFIG.images.stockTimeoutMs);
    // deno-lint-ignore no-explicit-any
    const photos: any[] = (data as any)?.photos ?? [];
    const out: StockPhoto[] = [];
    for (const p of photos) {
      const url = p?.src?.large2x ?? p?.src?.large;
      if (!isHttpsUrl(url) || !p?.photographer || !p?.url) continue;
      out.push({
        provider: "pexels", id: String(p.id), url, width: Number(p.width) || 0, height: Number(p.height) || 0, alt: p.alt ?? null,
        photographer: String(p.photographer), photographerUrl: p.photographer_url ?? null, pageUrl: String(p.url), downloadLocation: null,
      });
    }
    return out;
  }
}

/** Deterministic provider for tests and for running without keys. */
export class StubStockProvider implements StockImageProvider {
  readonly name = "stub" as const;
  calls: string[] = [];
  used: string[] = [];
  private count: number;
  constructor(count = 3) {
    this.count = count;
  }
  search(query: string, perPage: number): Promise<StockPhoto[]> {
    this.calls.push(query);
    const slug = query.replace(/\W+/g, "-");
    return Promise.resolve(Array.from({ length: Math.min(this.count, perPage) }, (_, i) => ({
      provider: "stub" as const, id: `${slug}-${i}`, url: `https://images.example.test/${slug}/${i}.jpg`, width: 2000, height: 1200,
      alt: query, photographer: `Stub Photographer ${i}`, photographerUrl: "https://example.test/p", pageUrl: `https://example.test/photo/${slug}-${i}`,
      downloadLocation: null,
    })));
  }
  trackUse(photo: StockPhoto): Promise<void> {
    this.used.push(photo.id);
    return Promise.resolve();
  }
}

/** Credit line the licence asks for. Unsplash and Pexels both ask for photographer + provider. */
export function stockCredit(photo: StockPhoto): string {
  const provider = photo.provider === "unsplash" ? "Unsplash" : photo.provider === "pexels" ? "Pexels" : "Stock";
  return truncate(`Photo: ${photo.photographer} / ${provider}`, 200);
}

export function stockToImage(photo: StockPhoto, lead: boolean): OriginalImage {
  return {
    url: photo.url, lead, afterParagraph: null, credit: stockCredit(photo), creditUrl: photo.pageUrl, alt: photo.alt,
    width: photo.width || null, height: photo.height || null, origin: "stock", license: photo.provider,
  };
}

/** Is an outlet-supplied image acceptable as a lead (https, wide enough, not a logo/placeholder)? */
export function usableLead(img: { url: string; width: number | null; height: number | null }): boolean {
  if (!isHttpsUrl(img.url)) return false;
  if (/(logo|placeholder|default[-_]?image|favicon|sprite|1x1|blank)/i.test(img.url)) return false;
  if (img.width !== null && img.width < CONFIG.images.minLeadWidth) return false;
  if (img.width !== null && img.height !== null && img.height > img.width * 1.6) return false;
  return true;
}

/** The stock search words for a topic list (first topic with a mapping; generic fallback). */
export function stockQuery(topics: string[]): string {
  for (const t of topics) {
    const q = CONFIG.images.stockQueryByTopic[t];
    if (q) return q;
  }
  return "newspaper";
}

/** Stock search words for a story genre. */
export function stockQueryForGenre(genre: string): string {
  return CONFIG.images.stockQueryByGenre[genre] ?? "open book";
}

/**
 * Picks a stock photo for an item. Rotates through the search results by a
 * stable seed (the original's id) so two stories on one topic don't share the
 * same picture. Returns null when no provider has a result.
 */
export async function pickStockImage(providers: StockImageProvider[], query: string, seed: string): Promise<{ image: OriginalImage; photo: StockPhoto } | null> {
  for (const p of providers) {
    let photos: StockPhoto[];
    try {
      photos = await p.search(query, CONFIG.images.stockResultsPerQuery);
    } catch {
      continue;
    }
    const good = photos.filter((ph) => ph.width >= CONFIG.images.minLeadWidth && ph.width >= ph.height);
    if (good.length === 0) continue;
    let h = 0;
    for (const ch of seed) h = (h * 31 + ch.charCodeAt(0)) >>> 0;
    const photo = good[h % good.length];
    await p.trackUse?.(photo);
    return { image: stockToImage(photo, true), photo };
  }
  return null;
}

/** Wraps a provider with a persistent cache (stock_cache) so repeats cost no API budget. */
export class CachedStockProvider implements StockImageProvider {
  readonly name: StockPhoto["provider"];
  private inner: StockImageProvider;
  private get: (provider: string, query: string) => Promise<unknown[] | null>;
  private put: (provider: string, query: string, photos: unknown[]) => Promise<void>;
  constructor(
    inner: StockImageProvider,
    get: (provider: string, query: string) => Promise<unknown[] | null>,
    put: (provider: string, query: string, photos: unknown[]) => Promise<void>,
  ) {
    this.inner = inner;
    this.name = inner.name;
    this.get = get;
    this.put = put;
  }
  async search(query: string, perPage: number): Promise<StockPhoto[]> {
    const hit = await this.get(this.inner.name, query);
    if (hit && hit.length > 0) return hit as StockPhoto[];
    const photos = await this.inner.search(query, perPage);
    if (photos.length > 0) await this.put(this.inner.name, query, photos);
    return photos;
  }
  trackUse(photo: StockPhoto): Promise<void> {
    return this.inner.trackUse?.(photo) ?? Promise.resolve();
  }
}
