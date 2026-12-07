// text_utils.ts — small pure text helpers shared by RSS parsing, extraction,
// dedupe and the overlap checks. Works on any Latin-script language (and
// tolerates others): tokens are runs of letters/digits in any script.

const NAMED_ENTITIES: Record<string, string> = {
  amp: "&", lt: "<", gt: ">", quot: '"', apos: "'", nbsp: " ", ndash: "–", mdash: "—", hellip: "…", lsquo: "‘", rsquo: "’",
  ldquo: "“", rdquo: "”", laquo: "«", raquo: "»", eacute: "é", egrave: "è", agrave: "à", ccedil: "ç", ouml: "ö", uuml: "ü", auml: "ä",
};

export function decodeEntities(s: string): string {
  return s.replace(/&(#x[0-9a-f]+|#\d+|[a-z]+);/gi, (m, e: string) => {
    if (e[0] === "#") {
      const code = e[1].toLowerCase() === "x" ? parseInt(e.slice(2), 16) : parseInt(e.slice(1), 10);
      if (!Number.isFinite(code) || code <= 0 || code > 0x10ffff) return "";
      try {
        return String.fromCodePoint(code);
      } catch {
        return "";
      }
    }
    return NAMED_ENTITIES[e.toLowerCase()] ?? m;
  });
}

/** Removes tags, decodes entities and collapses whitespace. */
export function stripHtml(html: string): string {
  const noScript = html.replace(/<(script|style|noscript|template)\b[\s\S]*?<\/\1>/gi, " ");
  const withBreaks = noScript.replace(/<\/(p|div|li|h[1-6]|br)>|<br\s*\/?>/gi, "\n");
  return decodeEntities(withBreaks.replace(/<[^>]*>/g, "")).replace(/[ \t\f\v ]+/g, " ").replace(/\s*\n\s*/g, "\n").trim();
}

export function collapseWhitespace(s: string): string {
  return s.replace(/\s+/g, " ").trim();
}

/** Lower-cased word tokens (letters, digits, inner apostrophes/hyphens) in any script. */
export function tokenize(s: string): string[] {
  const out = s.toLowerCase().normalize("NFC").match(/[\p{L}\p{N}]+(?:['’\-][\p{L}\p{N}]+)*/gu);
  return out ?? [];
}

/** Word n-grams as joined strings. */
export function ngrams(tokens: string[], n: number): string[] {
  const out: string[] = [];
  for (let i = 0; i + n <= tokens.length; i++) out.push(tokens.slice(i, i + n).join(" "));
  return out;
}

/** Folds accents and case, for similarity and dedupe only. */
export function fold(s: string): string {
  return s.normalize("NFD").replace(/\p{M}+/gu, "").toLowerCase();
}

/** Token-set Jaccard similarity of two titles (accent- and case-insensitive); short stop-words ignored. */
export function titleSimilarity(a: string, b: string): number {
  const toSet = (s: string) => new Set(tokenize(fold(s)).filter((t) => t.length > 2));
  const sa = toSet(a);
  const sb = toSet(b);
  if (sa.size === 0 || sb.size === 0) return 0;
  let inter = 0;
  for (const t of sa) if (sb.has(t)) inter++;
  return inter / (sa.size + sb.size - inter);
}

export function truncate(s: string, max: number): string {
  if (s.length <= max) return s;
  const cut = s.slice(0, max - 1);
  const space = cut.lastIndexOf(" ");
  return (space > max * 0.6 ? cut.slice(0, space) : cut).trimEnd() + "…";
}

export function wordCount(s: string): number {
  return tokenize(s).length;
}

/** SHA-256 hex of a string (Web Crypto: Deno and Node 22). */
export async function sha256Hex(s: string): Promise<string> {
  const buf = await crypto.subtle.digest("SHA-256", new TextEncoder().encode(s));
  return [...new Uint8Array(buf)].map((b) => b.toString(16).padStart(2, "0")).join("");
}

/** A URL with tracking noise removed, for dedupe: lower-case host without www, no fragment, no utm_* / fbclid / etc, no trailing slash. */
export function canonicalUrl(raw: string): string | null {
  try {
    const u = new URL(raw);
    if (u.protocol !== "https:" && u.protocol !== "http:") return null;
    u.hash = "";
    u.hostname = u.hostname.toLowerCase().replace(/^www\./, "");
    const drop = [...u.searchParams.keys()].filter((k) => /^(utm_|fbclid|gclid|mc_|ref$|ref_|cmpid|ocid|taid|xtor)/i.test(k));
    for (const k of drop) u.searchParams.delete(k);
    u.searchParams.sort();
    let path = u.pathname.replace(/\/+$/, "");
    if (path === "") path = "";
    return `${u.protocol === "http:" ? "https:" : u.protocol}//${u.host}${path}${u.search}`;
  } catch {
    return null;
  }
}

/** The UTC calendar day of a date, "YYYY-MM-DD" (the day caps and ledgers use). */
export function utcDayOf(d: Date): string {
  return d.toISOString().slice(0, 10);
}
