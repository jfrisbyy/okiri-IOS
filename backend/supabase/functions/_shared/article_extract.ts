// article_extract.ts — pulls the readable text, the lead image and the inline
// images out of an article's HTML. Pure and conservative: when it cannot find a
// clear article body it returns an empty body and the item stays excerpt-only
// (Okiri never guesses at what is the article). Only used where the outlet's
// terms allow server-side extraction (outlets.extraction_allowed).

import { collapseWhitespace, decodeEntities, stripHtml, truncate } from "./text_utils.ts";

export interface ExtractedImage {
  url: string;
  alt: string | null;
  credit: string | null;
  width: number | null;
  height: number | null;
  /** Index of the paragraph the image follows (null = before the first paragraph). */
  afterParagraph: number | null;
}

export interface ExtractedArticle {
  title: string | null;
  /** Paragraphs of the article body, boilerplate removed. */
  paragraphs: string[];
  /** Open Graph / Twitter / JSON-LD lead image, if declared. */
  leadImage: ExtractedImage | null;
  /** Images found inside the article body, in order. */
  inlineImages: ExtractedImage[];
  author: string | null;
  publishedAt: string | null;
  /** Language declared by the page (`<html lang>` / og:locale), 2-letter. */
  language: string | null;
  /** Canonical URL declared by the page. */
  canonicalUrl: string | null;
}

const BOILERPLATE = /(cookie|subscribe|newsletter|sign up|advertis|related (articles|stories)|read more|follow us|share this|all rights reserved|©)/i;

function meta(html: string, key: string): string | null {
  const re = new RegExp(`<meta\\b[^>]*\\b(?:property|name)\\s*=\\s*["']${key}["'][^>]*>`, "i");
  const tag = re.exec(html)?.[0];
  if (!tag) return null;
  const content = /\bcontent\s*=\s*"([^"]*)"|\bcontent\s*=\s*'([^']*)'/i.exec(tag);
  const v = content ? (content[1] ?? content[2]) : null;
  return v ? decodeEntities(v).trim() : null;
}

function resolveUrl(raw: string, base: string): string | null {
  try {
    const u = new URL(decodeEntities(raw).trim(), base);
    return u.protocol === "https:" || u.protocol === "http:" ? u.toString() : null;
  } catch {
    return null;
  }
}

function attr(tag: string, name: string): string | null {
  const m = new RegExp(`\\b${name}\\s*=\\s*(?:"([^"]*)"|'([^']*)')`, "i").exec(tag);
  return m ? decodeEntities(m[1] ?? m[2]) : null;
}

function jsonLdImage(html: string): string | null {
  const blocks = html.matchAll(/<script\b[^>]*application\/ld\+json[^>]*>([\s\S]*?)<\/script>/gi);
  for (const b of blocks) {
    try {
      const data = JSON.parse(b[1]);
      const stack: unknown[] = Array.isArray(data) ? [...data] : [data];
      while (stack.length) {
        const n = stack.pop();
        if (!n || typeof n !== "object") continue;
        const o = n as Record<string, unknown>;
        const img = o["image"];
        if (typeof img === "string") return img;
        if (Array.isArray(img) && typeof img[0] === "string") return img[0];
        if (img && typeof img === "object" && typeof (img as Record<string, unknown>)["url"] === "string") return (img as Record<string, string>)["url"];
        if (Array.isArray(o["@graph"])) stack.push(...(o["@graph"] as unknown[]));
      }
    } catch { /* ignore broken JSON-LD */ }
  }
  return null;
}

/** The region most likely to hold the article: <article>, else a main/content container, else <body>. */
function articleRegion(html: string): string {
  const noise = html.replace(/<(script|style|noscript|template|svg|iframe|form|nav|header|footer|aside)\b[\s\S]*?<\/\1>/gi, " ");
  const article = [...noise.matchAll(/<article\b[\s\S]*?<\/article>/gi)].map((m) => m[0]).sort((a, b) => b.length - a.length)[0];
  if (article) return article;
  const main = /<main\b[\s\S]*?<\/main>/i.exec(noise)?.[0];
  if (main) return main;
  const body = /<body\b[\s\S]*?<\/body>/i.exec(noise)?.[0];
  return body ?? noise;
}

export function extractArticle(html: string, pageUrl: string, opts: { minParagraphChars?: number } = {}): ExtractedArticle {
  const minPara = opts.minParagraphChars ?? 40;
  const title = meta(html, "og:title") ?? (/<title[^>]*>([\s\S]*?)<\/title>/i.exec(html)?.[1] ? stripHtml(/<title[^>]*>([\s\S]*?)<\/title>/i.exec(html)![1]) : null);
  const lang = (/<html\b[^>]*\blang\s*=\s*["']([A-Za-z-]+)["']/i.exec(html)?.[1] ?? meta(html, "og:locale") ?? "").toLowerCase().slice(0, 2);
  const leadRaw = meta(html, "og:image") ?? meta(html, "twitter:image") ?? jsonLdImage(html);
  const leadUrl = leadRaw ? resolveUrl(leadRaw, pageUrl) : null;
  const lead: ExtractedImage | null = leadUrl
    ? {
      url: leadUrl, alt: meta(html, "og:image:alt") ?? meta(html, "twitter:image:alt"), credit: null,
      width: Number(meta(html, "og:image:width")) || null, height: Number(meta(html, "og:image:height")) || null, afterParagraph: null,
    }
    : null;

  const region = articleRegion(html);
  const paragraphs: string[] = [];
  const inline: ExtractedImage[] = [];
  const seenImages = new Set<string>(leadUrl ? [leadUrl] : []);
  // Walk <p> and <figure>/<img> in document order.
  const re = /<p\b[^>]*>([\s\S]*?)<\/p>|<figure\b[^>]*>([\s\S]*?)<\/figure>|<img\b[^>]*>/gi;
  let m: RegExpExecArray | null;
  const seenPara = new Set<string>();
  while ((m = re.exec(region)) !== null) {
    if (m[1] !== undefined) {
      const text = collapseWhitespace(stripHtml(m[1]));
      if (text.length < minPara || BOILERPLATE.test(text) || seenPara.has(text)) continue;
      seenPara.add(text);
      paragraphs.push(text);
    } else {
      const fig = m[2] ?? m[0];
      const imgTag = /<img\b[^>]*>/i.exec(fig)?.[0];
      if (!imgTag) continue;
      const srcRaw = attr(imgTag, "src") ?? attr(imgTag, "data-src") ?? (attr(imgTag, "srcset")?.split(",").pop()?.trim().split(/\s+/)[0] ?? null);
      const url = srcRaw ? resolveUrl(srcRaw, pageUrl) : null;
      if (!url || seenImages.has(url) || /(pixel|tracking|logo|icon|sprite|avatar|spacer)/i.test(url)) continue;
      const w = Number(attr(imgTag, "width")) || null;
      const h = Number(attr(imgTag, "height")) || null;
      if ((w && w < 200) || (h && h < 120)) continue;
      const cap = /<figcaption[^>]*>([\s\S]*?)<\/figcaption>/i.exec(fig)?.[1];
      const caption = cap ? collapseWhitespace(stripHtml(cap)) : null;
      seenImages.add(url);
      inline.push({
        url, alt: attr(imgTag, "alt") || caption, credit: caption ? truncate(caption, 200) : null, width: w, height: h,
        afterParagraph: paragraphs.length === 0 ? null : paragraphs.length - 1,
      });
    }
  }
  const author = meta(html, "author") ?? meta(html, "article:author");
  const published = meta(html, "article:published_time") ?? meta(html, "og:published_time");
  const canonical = /<link\b[^>]*rel\s*=\s*["']canonical["'][^>]*>/i.exec(html)?.[0];
  const canonicalHref = canonical ? attr(canonical, "href") : null;
  return {
    title: title ? collapseWhitespace(title) : null,
    paragraphs,
    leadImage: lead,
    inlineImages: inline,
    author,
    publishedAt: published,
    language: /^[a-z]{2}$/.test(lang) ? lang : null,
    canonicalUrl: canonicalHref ? resolveUrl(canonicalHref, pageUrl) : null,
  };
}

/** Minimal robots.txt reader: may `userAgentName` fetch `path`? Longest matching rule wins; Allow beats Disallow on ties. */
export function robotsAllows(robotsTxt: string, userAgentName: string, path: string): boolean {
  const ua = userAgentName.toLowerCase().split("/")[0];
  const groups: { agents: string[]; rules: { allow: boolean; path: string }[] }[] = [];
  let current: (typeof groups)[number] | null = null;
  let lastWasAgent = false;
  for (const raw of robotsTxt.split(/\r?\n/)) {
    const line = raw.replace(/#.*$/, "").trim();
    if (!line) continue;
    const idx = line.indexOf(":");
    if (idx < 0) continue;
    const field = line.slice(0, idx).trim().toLowerCase();
    const value = line.slice(idx + 1).trim();
    if (field === "user-agent") {
      if (!current || !lastWasAgent) {
        current = { agents: [], rules: [] };
        groups.push(current);
      }
      current.agents.push(value.toLowerCase());
      lastWasAgent = true;
    } else if ((field === "allow" || field === "disallow") && current) {
      lastWasAgent = false;
      if (value) current.rules.push({ allow: field === "allow", path: value });
    } else {
      lastWasAgent = false;
    }
  }
  const specific = groups.filter((g) => g.agents.some((a) => a !== "*" && ua.includes(a)));
  const chosen = specific.length ? specific : groups.filter((g) => g.agents.includes("*"));
  let best: { allow: boolean; len: number } | null = null;
  for (const g of chosen) {
    for (const r of g.rules) {
      const pattern = r.path.replace(/[.+?^${}()|[\]\\]/g, "\\$&").replace(/\*/g, ".*").replace(/\\\$$/, "$");
      if (new RegExp("^" + pattern).test(path)) {
        const len = r.path.length;
        if (!best || len > best.len || (len === best.len && r.allow)) best = { allow: r.allow, len };
      }
    }
  }
  return best ? best.allow : true;
}
