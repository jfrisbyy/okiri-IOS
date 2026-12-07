// rss.ts — tolerant RSS 2.0 / RSS 1.0 (RDF) / Atom parsing. Pure: no DOM, no
// network. Handles CDATA, entities, bad dates, missing images and HTML in
// summaries. Output items carry what the ingest needs for discovery: link,
// title, excerpt, published time, categories and an image hint.

import { collapseWhitespace, decodeEntities, stripHtml, truncate } from "./text_utils.ts";

export interface FeedImageHint {
  url: string;
  width: number | null;
  height: number | null;
  credit: string | null;
}

export interface FeedItem {
  link: string;
  title: string;
  /** Plain-text excerpt (HTML removed). */
  excerpt: string;
  /** ISO timestamp, or null when the feed's date was missing or unparseable. */
  publishedAt: string | null;
  categories: string[];
  image: FeedImageHint | null;
  /** Feed-supplied author, if any. */
  author: string | null;
  /** Language of the item, when the feed says (dc:language / xml:lang). */
  language: string | null;
}

export interface ParsedFeed {
  format: "rss" | "atom" | "rdf" | "unknown";
  title: string | null;
  language: string | null;
  items: FeedItem[];
}

interface Node {
  name: string;
  attrs: Record<string, string>;
  /** Raw inner text (CDATA unwrapped, children excluded for leaves). */
  text: string;
  children: Node[];
}

/** Minimal XML reader: enough for feeds. Not a validating parser. */
function parseXml(xml: string): Node {
  const root: Node = { name: "#root", attrs: {}, text: "", children: [] };
  const stack: Node[] = [root];
  const re = /<!\[CDATA\[([\s\S]*?)\]\]>|<!--[\s\S]*?-->|<\?[\s\S]*?\?>|<!DOCTYPE[^>]*>|<(\/?)([A-Za-z_][\w:.-]*)((?:\s+[^\s=>\/]+(?:\s*=\s*(?:"[^"]*"|'[^']*'|[^\s>]+))?)*)\s*(\/?)>|([^<]+)/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(xml)) !== null) {
    const top = stack[stack.length - 1];
    if (m[1] !== undefined) {
      top.text += m[1];
    } else if (m[3] !== undefined) {
      const closing = m[2] === "/";
      const name = m[3].toLowerCase();
      if (closing) {
        // Pop to the matching open element (tolerates unclosed children).
        for (let i = stack.length - 1; i > 0; i--) {
          if (stack[i].name === name) {
            stack.length = i;
            break;
          }
        }
      } else {
        const node: Node = { name, attrs: parseAttrs(m[4] ?? ""), text: "", children: [] };
        top.children.push(node);
        if (m[5] !== "/") stack.push(node);
      }
    } else if (m[6] !== undefined) {
      top.text += decodeEntities(m[6]);
    }
  }
  return root;
}

function parseAttrs(s: string): Record<string, string> {
  const out: Record<string, string> = {};
  const re = /([^\s=]+)\s*=\s*(?:"([^"]*)"|'([^']*)'|([^\s>]+))/g;
  let m: RegExpExecArray | null;
  while ((m = re.exec(s)) !== null) out[m[1].toLowerCase()] = decodeEntities(m[2] ?? m[3] ?? m[4] ?? "");
  return out;
}

function find(node: Node, ...names: string[]): Node | undefined {
  return node.children.find((c) => names.includes(c.name));
}

function findAll(node: Node, ...names: string[]): Node[] {
  return node.children.filter((c) => names.includes(c.name));
}

function descend(node: Node, name: string, out: Node[] = []): Node[] {
  for (const c of node.children) {
    if (c.name === name) out.push(c);
    descend(c, name, out);
  }
  return out;
}

function textOf(node: Node | undefined): string {
  return node ? collapseWhitespace(node.text) : "";
}

/** Parses RFC 822 / RFC 3339 / loose dates to ISO; null when unparseable or absurd. */
export function parseFeedDate(raw: string | undefined | null, now: Date = new Date()): string | null {
  if (!raw) return null;
  const s = raw.trim();
  if (!s) return null;
  let t = Date.parse(s);
  if (Number.isNaN(t)) {
    // "Mon, 07 Dec 2026 10:00:00 EST" style zones JS may reject.
    const cleaned = s.replace(/\b(EST|EDT|CST|CDT|MST|MDT|PST|PDT)\b/, (z) => ({ EST: "-0500", EDT: "-0400", CST: "-0600", CDT: "-0500", MST: "-0700", MDT: "-0600", PST: "-0800", PDT: "-0700" } as Record<string, string>)[z]);
    t = Date.parse(cleaned);
  }
  if (Number.isNaN(t)) return null;
  // A feed date more than a day in the future is a bug in the feed.
  if (t > now.getTime() + 86_400_000) return null;
  if (t < Date.UTC(1990, 0, 1)) return null;
  return new Date(t).toISOString();
}

function imageFromHtml(html: string): FeedImageHint | null {
  const m = /<img\b[^>]*\bsrc\s*=\s*["']([^"']+)["']/i.exec(html);
  if (!m) return null;
  const url = decodeEntities(m[1]);
  const w = /\bwidth\s*=\s*["']?(\d+)/i.exec(m[0]);
  const h = /\bheight\s*=\s*["']?(\d+)/i.exec(m[0]);
  return { url, width: w ? Number(w[1]) : null, height: h ? Number(h[1]) : null, credit: null };
}

function intOrNull(v: string | undefined): number | null {
  if (!v) return null;
  const n = parseInt(v, 10);
  return Number.isFinite(n) && n > 0 ? n : null;
}

function itemImage(item: Node, rawHtml: string): FeedImageHint | null {
  const candidates: FeedImageHint[] = [];
  for (const n of [...descend(item, "media:content"), ...descend(item, "media:thumbnail")]) {
    const url = n.attrs["url"];
    if (!url) continue;
    const medium = n.attrs["medium"] ?? "";
    const type = n.attrs["type"] ?? "";
    if (n.name === "media:content" && (medium && medium !== "image" || type && !type.startsWith("image/"))) continue;
    const credit = textOf(find(n, "media:credit")) || textOf(find(item, "media:credit")) || null;
    candidates.push({ url, width: intOrNull(n.attrs["width"]), height: intOrNull(n.attrs["height"]), credit });
  }
  for (const n of findAll(item, "enclosure")) {
    if ((n.attrs["type"] ?? "").startsWith("image/") && n.attrs["url"]) {
      candidates.push({ url: n.attrs["url"], width: null, height: null, credit: null });
    }
  }
  for (const n of findAll(item, "link")) {
    if (n.attrs["rel"] === "enclosure" && (n.attrs["type"] ?? "").startsWith("image/") && n.attrs["href"]) {
      candidates.push({ url: n.attrs["href"], width: null, height: null, credit: null });
    }
  }
  const fromHtml = imageFromHtml(rawHtml);
  if (fromHtml) candidates.push(fromHtml);
  // Largest declared width first; undeclared sizes keep feed order.
  candidates.sort((a, b) => (b.width ?? 0) - (a.width ?? 0));
  return candidates[0] ?? null;
}

export interface ParseOptions {
  maxItems?: number;
  excerptMaxChars?: number;
  now?: Date;
}

export function parseFeed(xml: string, opts: ParseOptions = {}): ParsedFeed {
  const maxItems = opts.maxItems ?? 50;
  const excerptMax = opts.excerptMaxChars ?? 600;
  const tree = parseXml(xml);
  const rss = find(tree, "rss");
  const atom = find(tree, "feed");
  const rdf = find(tree, "rdf:rdf");
  let format: ParsedFeed["format"] = "unknown";
  let container: Node | undefined;
  let entries: Node[] = [];
  if (rss) {
    format = "rss";
    container = find(rss, "channel") ?? rss;
    entries = findAll(container, "item");
  } else if (atom) {
    format = "atom";
    container = atom;
    entries = findAll(atom, "entry");
  } else if (rdf) {
    format = "rdf";
    container = find(rdf, "channel") ?? rdf;
    entries = findAll(rdf, "item");
  }
  if (!container) return { format, title: null, language: null, items: [] };

  const feedLang = textOf(find(container, "language", "dc:language")) || (atom?.attrs["xml:lang"] ?? "") || null;
  const items: FeedItem[] = [];
  for (const e of entries) {
    if (items.length >= maxItems) break;
    let link = "";
    if (format === "atom") {
      const links = findAll(e, "link");
      const alt = links.find((l) => !l.attrs["rel"] || l.attrs["rel"] === "alternate") ?? links[0];
      link = alt?.attrs["href"] ?? "";
    } else {
      link = textOf(find(e, "link")) || textOf(find(e, "guid")).replace(/^(?!https?:).*$/, "");
    }
    link = decodeEntities(link).trim();
    if (!/^https?:\/\//i.test(link)) continue;
    const title = stripHtml(textOf(find(e, "title")));
    if (!title) continue;
    const rawSummary = find(e, "description", "summary", "content:encoded", "content");
    const rawHtml = rawSummary?.text ?? "";
    const html = (find(e, "content:encoded")?.text ?? rawHtml);
    const excerpt = truncate(collapseWhitespace(stripHtml(rawHtml || html)), excerptMax);
    const published = parseFeedDate(textOf(find(e, "pubdate", "published", "updated", "dc:date")), opts.now);
    const categories = [...findAll(e, "category", "dc:subject")]
      .map((c) => collapseWhitespace(c.attrs["term"] ?? c.text).toLowerCase())
      .filter(Boolean);
    const author = textOf(find(e, "dc:creator", "author")) || textOf(find(find(e, "author") ?? e, "name")) || null;
    items.push({
      link,
      title,
      excerpt,
      publishedAt: published,
      categories,
      image: itemImage(e, html || rawHtml),
      author: author ? stripHtml(author) : null,
      language: textOf(find(e, "dc:language")) || e.attrs["xml:lang"] || null,
    });
  }
  return { format, title: stripHtml(textOf(find(container, "title"))) || null, language: feedLang ? feedLang.toLowerCase().slice(0, 2) : null, items };
}
