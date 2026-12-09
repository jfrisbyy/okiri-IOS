// article_image.ts — wave 5, task #39: a news story's lead image from the article itself
// (docs/news-quality.md, "Images").
//
// The choice, and why it is defensible: Okiri uses the image the OUTLET published for link
// previews (`og:image`, else `twitter:image`, else `<link rel="image_src">`) — the same image
// every chat app, social network and search engine shows next to a shared link. It is
// HOTLINKED, never copied or stored: the app loads it from the outlet's own server, so the
// outlet keeps control (a removed or changed image disappears from Okiri too). It is always
// credited "Image: <outlet>" and linked to the article, and it only ever sits on Okiri's own
// summary of that article, which itself links to the outlet. Okiri:
//   * obeys robots.txt (the group for its own agent, else `*`) for the article's path, with an
//     honest user agent (`NEWS_QUALITY_CONFIG.image.userAgent`), never a browser's;
//   * skips the image when the page says `noimageindex` or `max-image-preview:none` (the outlet's
//     own signal that it does not want its images previewed elsewhere);
//   * reads only the page's <head> (at most `maxHtmlBytes`), once per story, never the article text;
//   * checks the image loads WITHOUT a Referer (as the app requests it), so an outlet's hotlink
//     protection is respected rather than worked around;
//   * never stores the image bytes (no thumbnail copies), so no copy of the outlet's work is kept.
// When any check fails the card falls back to licensed stock (`stock_images.ts`) or no image.
// The owner should still confirm this use per market before launch (not legal advice).

import { CONFIG, NEWS_QUALITY_CONFIG } from "./config.ts";
import type { NewsQualityConfig } from "./news_quality.ts";
import type { OriginalImage } from "./originals_types.ts";
import { isHttpsUrl } from "./originals_types.ts";
import { canonicalUrl, decodeEntities } from "./text_utils.ts";

export type FetchLike = (input: string, init?: RequestInit) => Promise<Response>;

export type ImageMiss =
  | "robots_disallow" | "page_unavailable" | "not_html" | "no_image_meta" | "noimageindex" | "image_not_https" | "image_unavailable"
  | "image_too_small";

export type ImageLookup = { ok: true; image: OriginalImage } | { ok: false; miss: ImageMiss };

// ---------------------------------------------------------------------------
// robots.txt (pure)

interface RobotsGroup {
  agents: string[];
  rules: { allow: boolean; path: string }[];
}

/** The groups of a robots.txt file (agents lower case; rules in file order). */
export function parseRobots(text: string): RobotsGroup[] {
  const groups: RobotsGroup[] = [];
  let current: RobotsGroup | null = null;
  let lastWasAgent = false;
  for (const raw of text.split(/\r?\n/)) {
    const line = raw.replace(/#.*$/, "").trim();
    if (!line) continue;
    const m = /^([A-Za-z-]+)\s*:\s*(.*)$/.exec(line);
    if (!m) continue;
    const key = m[1].toLowerCase();
    const value = m[2].trim();
    if (key === "user-agent") {
      if (!current || !lastWasAgent) {
        current = { agents: [], rules: [] };
        groups.push(current);
      }
      current.agents.push(value.toLowerCase());
      lastWasAgent = true;
    } else if ((key === "allow" || key === "disallow") && current) {
      lastWasAgent = false;
      if (key === "disallow" && value === "") continue; // "Disallow:" with nothing allows everything
      current.rules.push({ allow: key === "allow", path: value });
    } else {
      lastWasAgent = false;
    }
  }
  return groups;
}

/** Does a robots path pattern (with `*` and a trailing `$`) match `path`? */
function robotsMatch(pattern: string, path: string): boolean {
  const anchored = pattern.endsWith("$");
  const body = (anchored ? pattern.slice(0, -1) : pattern).split("*").map((s) => s.replace(/[.+?^${}()|[\]\\]/g, "\\$&")).join(".*");
  return new RegExp(`^${body}${anchored ? "$" : ""}`).test(path);
}

/**
 * Whether `agent` may fetch `path` (RFC 9309): the most specific group (the agent's own, else `*`),
 * the longest matching rule, `allow` winning a tie. No group at all allows.
 */
export function robotsAllows(robots: string, agent: string, path: string): boolean {
  const groups = parseRobots(robots);
  const a = agent.toLowerCase();
  const own = groups.filter((g) => g.agents.some((x) => x !== "*" && a.includes(x)));
  const chosen = own.length > 0 ? own : groups.filter((g) => g.agents.includes("*"));
  let best: { allow: boolean; len: number } | null = null;
  for (const g of chosen) {
    for (const r of g.rules) {
      if (!robotsMatch(r.path, path)) continue;
      const len = r.path.length;
      if (!best || len > best.len || (len === best.len && r.allow && !best.allow)) best = { allow: r.allow, len };
    }
  }
  return best === null ? true : best.allow;
}

// ---------------------------------------------------------------------------
// The page's head (pure)

/** The attributes of every tag named `tag` in `html` (names lower case, values entity-decoded). */
function tags(html: string, tag: string): Record<string, string>[] {
  const out: Record<string, string>[] = [];
  const re = new RegExp(`<${tag}\\b([^>]*)>`, "gi");
  for (const m of html.matchAll(re)) {
    const attrs: Record<string, string> = {};
    for (const a of m[1].matchAll(/([a-zA-Z_:.-]+)\s*=\s*("([^"]*)"|'([^']*)'|([^\s"'>]+))/g)) {
      attrs[a[1].toLowerCase()] = decodeEntities(a[3] ?? a[4] ?? a[5] ?? "").trim();
    }
    out.push(attrs);
  }
  return out;
}

export interface HeadImage {
  url: string;
  width: number | null;
  height: number | null;
  alt: string | null;
}

/** Whether the page's robots meta tags forbid previewing its images. */
export function forbidsImages(html: string): boolean {
  for (const t of tags(html, "meta")) {
    const name = (t.name ?? "").toLowerCase();
    if (name !== "robots" && name !== "googlebot" && name !== "okiribot") continue;
    const c = (t.content ?? "").toLowerCase();
    if (/\bnoimageindex\b/.test(c) || /max-image-preview\s*:\s*none/.test(c)) return true;
  }
  return false;
}

/**
 * The page's preview image: `og:image` (or `og:image:secure_url`), else `twitter:image`, else
 * `<link rel="image_src">`, resolved against the page URL; with its declared size and alt text.
 */
export function genericNewsImage(url: string): boolean {
  try {
    const path = new URL(url).pathname.toLowerCase();
    return /(?:^|[\/_.-])(?:logo|favicon|placeholder|default|generic|no[-_]?image|news[-_]story|tech_software)(?:[\/_.-]|$)/.test(path);
  } catch { return true; }
}

/** Only use an article's structured photo when the object identifies this very article. */
function structuredPhoto(html: string, pageUrl: string): string | null {
  const page = canonicalUrl(pageUrl);
  for (const script of html.matchAll(/<script\b[^>]*\btype\s*=\s*["']application\/ld\+json["'][^>]*>([\s\S]*?)<\/script>/gi)) {
    let root;
    try { root = JSON.parse(script[1]); } catch { continue; }
    const nodes = Array.isArray(root) ? root : (root?.["@graph"] ?? [root]);
    if (!Array.isArray(nodes)) continue;
    for (const node of nodes) {
      const types = [node?.["@type"]].flat();
      if (!types.some(t => typeof t === "string" && /(?:NewsArticle|ReportageNewsArticle|Article)$/.test(t))) continue;
      const identity = node.mainEntityOfPage?.["@id"] ?? node.mainEntityOfPage?.url ??
        (typeof node.mainEntityOfPage === "string" ? node.mainEntityOfPage : node.url ?? node["@id"]);
      if (typeof identity !== "string") continue;
      try { if (canonicalUrl(new URL(identity, pageUrl).href) !== page) continue; } catch { continue; }
      for (const photo of [node.image].flat()) {
        const raw = typeof photo === "string" ? photo : photo?.contentUrl ?? photo?.url;
        if (typeof raw !== "string") continue;
        try {
          const url = new URL(raw, pageUrl);
          if (url.protocol === "https:" && !genericNewsImage(url.href)) return url.href;
        } catch { continue; }
      }
    }
  }
  return null;
}

export function headImage(html: string, pageUrl: string): HeadImage | null {
  const metas = tags(html, "meta");
  const prop = (k: string) => metas.find((t) => (t.property ?? t.name ?? "").toLowerCase() === k)?.content ?? null;
  const declaredPage = prop("og:url") ?? tags(html, "link").find(t => t.rel?.toLowerCase() === "canonical")?.href;
  if (declaredPage) {
    try {
      if (canonicalUrl(new URL(declaredPage, pageUrl).href) !== canonicalUrl(pageUrl)) return null;
    } catch { return null; }
  }
  const articlePhoto = structuredPhoto(html, pageUrl);
  if (articlePhoto) return { url: articlePhoto, width: null, height: null, alt: null };
  const candidates = [prop("og:image:secure_url"), prop("og:image"), prop("og:image:url"), prop("twitter:image"),
    prop("twitter:image:src"), tags(html, "link").find(t => t.rel?.toLowerCase() === "image_src")?.href];
  let url: string | null = null;
  for (const raw of candidates) {
    if (!raw) continue;
    try {
      const candidate = new URL(raw, pageUrl);
      if (genericNewsImage(candidate.href)) continue;
      if (candidate.protocol === "https:") { url = candidate.href; break; }
      url ??= candidate.href;
    } catch { continue; }
  }
  if (!url) return null;
  const num = (k: string) => {
    const v = Number(prop(k));
    return Number.isFinite(v) && v > 0 ? Math.round(v) : null;
  };
  return { url, width: num("og:image:width"), height: num("og:image:height"), alt: prop("og:image:alt") ?? prop("twitter:image:alt") };
}

// ---------------------------------------------------------------------------
// The lookup (network through an injected fetch)

/** Reads at most `max` bytes of a response body as text. */
async function readCapped(res: Response, max: number): Promise<string> {
  if (!res.body) return "";
  const reader = res.body.getReader();
  const chunks: Uint8Array[] = [];
  let n = 0;
  try {
    while (n < max) {
      const { done, value } = await reader.read();
      if (done || !value) break;
      chunks.push(value);
      n += value.length;
    }
  } finally {
    await reader.cancel().catch(() => {});
  }
  const all = new Uint8Array(Math.min(n, max));
  let off = 0;
  for (const c of chunks) {
    const take = Math.min(c.length, all.length - off);
    all.set(c.subarray(0, take), off);
    off += take;
    if (off >= all.length) break;
  }
  return new TextDecoder().decode(all);
}

/** Robots files fetched in one run, per origin (a run looks up a few dozen stories). */
export class RobotsCache {
  private readonly files = new Map<string, Promise<string>>();
  get(origin: string, load: () => Promise<string>): Promise<string> {
    let p = this.files.get(origin);
    if (!p) {
      p = load();
      this.files.set(origin, p);
    }
    return p;
  }
}

/**
 * The article's own lead image for a story, credited to the outlet, or why there is none. Never
 * throws: every network failure is a miss.
 */
export async function articleImage(
  fetchFn: FetchLike,
  storyUrl: string,
  outletName: string,
  robots: RobotsCache = new RobotsCache(),
  cfg: NewsQualityConfig = NEWS_QUALITY_CONFIG,
): Promise<ImageLookup> {
  const c = cfg.image;
  const headers = { "user-agent": c.userAgent, accept: "text/html,application/xhtml+xml" };
  const timed = (url: string, init: RequestInit = {}) => fetchFn(url, { ...init, redirect: "follow", signal: AbortSignal.timeout(c.fetchTimeoutMs) });
  let page: URL;
  try {
    page = new URL(storyUrl);
  } catch {
    return { ok: false, miss: "page_unavailable" };
  }
  try {
    const robotsText = await robots.get(page.origin, async () => {
      try {
        const r = await timed(`${page.origin}/robots.txt`, { headers: { "user-agent": c.userAgent } });
        if (r.status >= 400 && r.status < 500) return ""; // no robots file: everything allowed (RFC 9309 §2.3.1.3)
        if (!r.ok) return "User-agent: *\nDisallow: /"; // unreachable: treat as disallowed
        return await readCapped(r, c.maxRobotsBytes);
      } catch {
        return "User-agent: *\nDisallow: /";
      }
    });
    if (!robotsAllows(robotsText, c.robotsAgent, page.pathname + page.search)) return { ok: false, miss: "robots_disallow" };
    const res = await timed(storyUrl, { headers });
    if (!res.ok) {
      await res.body?.cancel().catch(() => {});
      return { ok: false, miss: "page_unavailable" };
    }
    if (!/html/i.test(res.headers.get("content-type") ?? "text/html")) {
      await res.body?.cancel().catch(() => {});
      return { ok: false, miss: "not_html" };
    }
    const html = await readCapped(res, c.maxHtmlBytes);
    const head = html.split(/<\/head>/i)[0];
    if (forbidsImages(head)) return { ok: false, miss: "noimageindex" };
    if (res.url && canonicalUrl(res.url) !== canonicalUrl(storyUrl)) return { ok: false, miss: "no_image_meta" };
    // A digest has multiple unrelated stories, so its page-wide photo cannot identify this one.
    if (/(?:international-news-briefs|daily-news-roundup|news-round-up)-/i.test(page.pathname)) return { ok: false, miss: "no_image_meta" };
    const img = headImage(head, res.url || storyUrl);
    if (!img) return { ok: false, miss: "no_image_meta" };
    if (!isHttpsUrl(img.url)) return { ok: false, miss: "image_not_https" };
    if (img.width !== null && img.width < CONFIG.images.minLeadWidth) return { ok: false, miss: "image_too_small" };
    if (c.verifyImage) {
      // As the app will load it: no Referer, no cookies. A HEAD some servers refuse falls back to a 1-byte GET.
      let ok = false;
      try {
        const h = await timed(img.url, { method: "HEAD", headers: { "user-agent": c.userAgent }, referrerPolicy: "no-referrer" });
        ok = h.ok && /^image\//i.test(h.headers.get("content-type") ?? "");
        if (!ok && (h.status === 405 || h.status === 403 || h.status === 501)) {
          const g = await timed(img.url, { headers: { "user-agent": c.userAgent, range: "bytes=0-0" }, referrerPolicy: "no-referrer" });
          ok = (g.ok || g.status === 206) && /^image\//i.test(g.headers.get("content-type") ?? "");
          await g.body?.cancel().catch(() => {});
        }
      } catch {
        ok = false;
      }
      if (!ok) return { ok: false, miss: "image_unavailable" };
    }
    return {
      ok: true,
      image: {
        url: img.url, lead: true, afterParagraph: null, credit: `Image: ${outletName}`, creditUrl: storyUrl,
        alt: img.alt ? img.alt.slice(0, 300) : null, width: img.width, height: img.height, origin: "article", license: "source",
      },
    };
  } catch {
    return { ok: false, miss: "page_unavailable" };
  }
}
