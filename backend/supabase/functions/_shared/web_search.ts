// web_search.ts — the smart search's web source (pure: no Deno or npm imports, so the unit tests import it).
//
// POST /functions/v1/web-search
//   headers: apikey + Authorization: Bearer <anon key or a session>, x-okiri-install: <install uuid>
//   { "q": "recette poulet", "language": "fr", "level": "A2", "answer": true, "webConsent": true }
// 200 → { query, language, level, results: WebResult[], answer: WebAnswer | null, cached: boolean }
//   WebResult  = { title, site, url, date | null, imageUrl | null }        (cited pages, in the search's order)
//   WebAnswer  = { label: "AI", text, language, level, sources: [{ title, site, url }] }  (never without sources)
// 400 bad request · 403 web_consent_required · 429 { error: "install_cap" | "ip_cap" | "global_cap" } · 503 { error: "no_key" | "budget" |
// "limiter_unavailable" } · 502 { error: "search_failed" }.
//
// Order of work (cheapest first; only step 6 costs money):
//   1. method, body size, JSON, query (search_normalize.ts), language (configured), level (A1…C2);
//   2. explicit web consent for this request and an install id in the header;
//   3. the shared cache by (language, level, answer flag, folded query): a hit is free and uncounted;
//   4. no OpenRouter key → 503 no_key (nothing was counted);
//   5. per-install, then per-IP (salted hash) windows, then the global daily counter `web_search`;
//   6. one Perplexity search-model call through OpenRouter (metered against the LLM day budget by the caller);
//   7. results parsed from the search's structured results; the answer kept only with ≥ 1 cited source;
//   8. the payload cached (no user id, no install id, no IP).
// Privacy: the query is stored only inside the cached payload, keyed by a hash; nothing here
// receives a user id. Search history stays on the device.

import type { CefrBand, Config } from "./config.ts";
import { CEFR_BANDS } from "./config.ts";
import type { LlmClient, LlmResponse } from "./llm.ts";
import { LEARNER_WEB_MODEL } from "./openrouter_privacy.ts";
import { normaliseQuery } from "./search_normalize.ts";
import { resolveLanguage } from "./languages.ts";
import type { AnonLimiter } from "./anon_limits.ts";
import { clientIp, consumeWindows, installIdFrom, installSubject, ipSubject, secondsLeft, windows } from "./anon_limits.ts";

export interface WebResult {
  title: string;
  /** The page's host without "www." ("lemonde.fr"). */
  site: string;
  url: string;
  /** The date the search reported for the page, as given (or null). */
  date: string | null;
  /** An image the search returned from this page (the row's thumbnail), or null. */
  imageUrl: string | null;
}

export interface WebSource {
  title: string;
  site: string;
  url: string;
}

export interface WebAnswer {
  /** Always "AI": the app labels the answer as machine-written. */
  label: "AI";
  text: string;
  language: string;
  level: CefrBand;
  /** The pages the answer cites; never empty (an answer without sources is dropped). */
  sources: WebSource[];
}

export interface WebSearchPayload {
  query: string;
  language: string;
  level: CefrBand;
  results: WebResult[];
  answer: WebAnswer | null;
}

export interface WebSearchCache {
  get(key: string, now: Date): Promise<WebSearchPayload | null>;
  put(key: string, payload: WebSearchPayload, now: Date, ttlHours: number): Promise<void>;
}

export interface WebSearchDeps {
  cfg: Config;
  /** The search-model client, or null when the OpenRouter key is not set. */
  llm: LlmClient | null;
  cache: WebSearchCache;
  limiter: AnonLimiter;
  /** Atomically takes one unit of a global daily counter; false when the cap is reached. Throws on failure. */
  consumeGlobal(kind: string, day: string, cap: number): Promise<boolean>;
  /** Salt for the IP hash (a secret; a fixed fallback is weaker but never stores an address). */
  ipSalt: string;
  now(): Date;
}

/** The global daily counter's kind. */
export const WEB_SEARCH_COUNTER = "web_search";
/** The limiter's service name. */
export const WEB_SEARCH_SERVICE = "web_search";
/** What the model answers when the results do not answer the search. */
export const NO_ANSWER = "NO_ANSWER";

const CORS = {
  "access-control-allow-origin": "*",
  "access-control-allow-headers": "authorization, apikey, content-type, x-client-info, x-okiri-install",
  "access-control-allow-methods": "POST, OPTIONS",
};

function respond(body: unknown, status = 200, extra: Record<string, string> = {}): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...CORS, ...extra },
  });
}

export interface ParsedWebRequest {
  query: string;
  cacheKey: string;
  language: string;
  languageName: string;
  level: CefrBand;
  answer: boolean;
}

/** Validates a request body; nothing here costs anything. */
export function parseWebRequest(body: unknown, cfg: Config): { ok: true; value: ParsedWebRequest } | { ok: false; error: string } {
  if (!body || typeof body !== "object" || Array.isArray(body)) return { ok: false, error: "body must be a JSON object" };
  const b = body as Record<string, unknown>;
  if (typeof b.q !== "string") return { ok: false, error: "q must be a string" };
  const normalised = normaliseQuery(b.q, cfg.search.minQueryChars, cfg.search.maxQueryChars);
  if (!normalised.ok) return { ok: false, error: `query ${normalised.reason}` };
  const lang = resolveLanguage(b.language, cfg);
  if (!lang.ok) return { ok: false, error: lang.error };
  const level = String(b.level ?? "").toUpperCase() as CefrBand;
  if (!CEFR_BANDS.includes(level)) return { ok: false, error: "level must be one of A1…C2" };
  const answer = b.answer === undefined ? true : b.answer === true;
  return {
    ok: true,
    value: {
      query: normalised.value.query, cacheKey: normalised.value.query, language: lang.value.code,
      languageName: lang.value.displayName, level, answer,
    },
  };
}

/** The shared cache key: a hash of everything the answer depends on (no user, install or IP). */
export async function webCacheKey(r: Pick<ParsedWebRequest, "language" | "level" | "answer" | "cacheKey">): Promise<string> {
  // A legacy accent-folded key could return a different query. Isolate those cached payloads.
  const bytes = new TextEncoder().encode(`web-v2|${r.language}|${r.level}|${r.answer ? 1 : 0}|${r.cacheKey}`);
  const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", bytes));
  return Array.from(digest, (b) => b.toString(16).padStart(2, "0")).join("");
}

/** The search model's system prompt: target-language pages, then a short level-fitted answer with [n] citations. */
export function webSystemPrompt(r: Pick<ParsedWebRequest, "languageName" | "level" | "answer">, cfg: Config): string {
  const lines = [
    `You are the web search of a language-learning app. The learner is learning ${r.languageName} at CEFR level ${r.level}.`,
    `Search the web for pages WRITTEN IN ${r.languageName} that match the learner's search. Prefer reputable, readable pages ` +
    `(articles, guides, recipes, encyclopedia entries, news). Do not use pages in another language when a ${r.languageName} page exists.`,
  ];
  if (r.answer) {
    lines.push(
      `Then write a short answer IN ${r.languageName} for a ${r.level} learner: at most ${cfg.smartSearch.webAnswerMaxSentences} short ` +
      `sentences, vocabulary a ${r.level} learner knows, plain text with no markdown, no lists, no links and no title. ` +
      `Cite the search results you used with [1], [2] markers. Use only facts from those results.`,
      `If the results do not answer the search, reply with exactly: ${NO_ANSWER}`,
    );
  } else {
    lines.push(`Reply with exactly: ${NO_ANSWER}`);
  }
  return lines.join("\n");
}

/** "https://www.lemonde.fr/x" → "lemonde.fr"; null for anything but an http(s) URL. */
export function siteOf(url: string): string | null {
  try {
    const u = new URL(url);
    if (u.protocol !== "https:" && u.protocol !== "http:") return null;
    return u.hostname.toLowerCase().replace(/^www\./, "") || null;
  } catch {
    return null;
  }
}

/** A URL as a dedupe key: no fragment, no trailing slash, lower-case host. */
function urlKey(url: string): string {
  try {
    const u = new URL(url);
    u.hash = "";
    return `${u.protocol}//${u.hostname.toLowerCase()}${u.pathname.replace(/\/+$/, "")}${u.search}`;
  } catch {
    return url;
  }
}

function clip(text: string, max: number): string {
  const t = text.replace(/\s+/g, " ").trim();
  return Array.from(t).length <= max ? t : `${Array.from(t).slice(0, Math.max(1, max - 1)).join("").trimEnd()}…`;
}

/** The cited pages, in the search's order: structured results first, bare citations after; deduped and capped. */
export function webResults(res: Pick<LlmResponse, "citations" | "searchResults" | "images">, cfg: Config): WebResult[] {
  const out: WebResult[] = [];
  const seen = new Set<string>();
  const imageByPage = new Map<string, string>();
  for (const img of res.images ?? []) {
    if (img.originUrl && /^https:\/\//.test(img.imageUrl)) imageByPage.set(urlKey(img.originUrl), img.imageUrl);
  }
  const add = (url: string, title: string | null, date: string | null) => {
    const site = siteOf(url);
    if (!site) return;
    const key = urlKey(url);
    if (seen.has(key) || out.length >= cfg.smartSearch.webMaxResults) return;
    seen.add(key);
    const cleanTitle = title && title.trim() ? clip(title, cfg.smartSearch.webMaxTitleChars) : site;
    out.push({ title: cleanTitle, site, url, date: date && date.trim() ? date.trim() : null, imageUrl: imageByPage.get(key) ?? null });
  };
  for (const r of res.searchResults ?? []) add(r.url, r.title, r.date);
  for (const url of res.citations ?? []) add(url, null, null);
  return out;
}

/**
 * The answer, or null. Kept only when it is a real answer (not NO_ANSWER, not empty) and at
 * least one [n] marker points at a cited page: an AI answer is never shown without sources.
 * The markers are removed from the text; the sources list carries them instead.
 */
export function webAnswer(
  text: string,
  res: Pick<LlmResponse, "citations" | "searchResults">,
  results: WebResult[],
  r: Pick<ParsedWebRequest, "language" | "level">,
  cfg: Config,
): WebAnswer | null {
  const raw = (text ?? "").trim();
  if (!raw || raw.toUpperCase().startsWith(NO_ANSWER)) return null;
  const citations = res.citations ?? [];
  const cited: number[] = [];
  for (const m of raw.matchAll(/\[(\d{1,2})\]/g)) {
    const n = Number(m[1]);
    if (n >= 1 && n <= citations.length && !cited.includes(n)) cited.push(n);
  }
  const sources: WebSource[] = [];
  const seen = new Set<string>();
  for (const n of cited) {
    const url = citations[n - 1];
    const site = siteOf(url);
    if (!site || seen.has(urlKey(url))) continue;
    seen.add(urlKey(url));
    const known = results.find((x) => urlKey(x.url) === urlKey(url));
    const titled = (res.searchResults ?? []).find((x) => urlKey(x.url) === urlKey(url))?.title;
    sources.push({ title: known?.title ?? (titled ? clip(titled, cfg.smartSearch.webMaxTitleChars) : site), site, url });
  }
  if (sources.length === 0) return null;
  const clean = raw
    .replace(/\[\d{1,2}\]/g, "")
    .replace(/\*\*|__|`|#+\s/g, "")
    .replace(/\(https?:\/\/[^)]*\)/g, "")
    .replace(/\s+([.,;:!?])/g, "$1")
    .replace(/\s+/g, " ")
    .trim();
  if (!clean) return null;
  return { label: "AI", text: clipSentences(clean, cfg.smartSearch.webAnswerMaxChars), language: r.language, level: r.level, sources };
}

/** Text cut at the last sentence end within `max` characters (or hard-cut with "…" when none). */
function clipSentences(text: string, max: number): string {
  if (Array.from(text).length <= max) return text;
  const head = Array.from(text).slice(0, max).join("");
  const end = Math.max(head.lastIndexOf(". "), head.lastIndexOf("! "), head.lastIndexOf("? "));
  return end > 0 ? head.slice(0, end + 1) : clip(text, max);
}

function secondsToUtcMidnight(now: Date): number {
  return secondsLeft(now, 86_400);
}

/** The whole request: see the header comment for the order of work. */
export async function handleWebSearch(req: Request, deps: WebSearchDeps): Promise<Response> {
  if (req.method === "OPTIONS") return new Response(null, { status: 204, headers: CORS });
  if (req.method !== "POST") return respond({ error: "method not allowed" }, 405);
  const cfg = deps.cfg;
  const declared = Number(req.headers.get("content-length") ?? 0);
  if (declared > cfg.smartSearch.maxBodyBytes) return respond({ error: "body too large" }, 413);
  const bytes = new Uint8Array(await req.arrayBuffer());
  if (bytes.length > cfg.smartSearch.maxBodyBytes) return respond({ error: "body too large" }, 413);
  let body: unknown;
  try {
    body = JSON.parse(new TextDecoder().decode(bytes));
  } catch {
    return respond({ error: "body must be JSON" }, 400);
  }
  const parsed = parseWebRequest(body, cfg);
  if (!parsed.ok) return respond({ error: parsed.error }, 400);
  // An older client or a request without an explicit opt-in cannot reach even the shared cache.
  if ((body as Record<string, unknown>).webConsent !== true) return respond({ error: "web_consent_required" }, 403);
  const r = parsed.value;
  const installId = installIdFrom(req);
  if (!installId) return respond({ error: "install id required" }, 400);

  const now = deps.now();
  const key = await webCacheKey(r);
  let cached: WebSearchPayload | null = null;
  try {
    cached = await deps.cache.get(key, now);
  } catch (e) {
    console.error(`web_search cache read failed: ${e instanceof Error ? e.message : String(e)}`);
  }
  if (cached && cached.query === r.query && cached.language === r.language && cached.level === r.level) {
    return respond({ ...cached, cached: true });
  }

  if (!deps.llm) return respond({ error: "no_key" }, 503, { "retry-after": "3600" });

  if (cfg.smartSearch.webModel !== LEARNER_WEB_MODEL) return respond({ error: "route_unavailable" }, 503);
  const ip = clientIp(req);
  if (!ip) return respond({ error: "limiter_unavailable" }, 503, { "retry-after": "60" });

  // Per install, then per IP, then the day's global counter. Each refusal says which.
  const perInstall = await consumeWindows(deps.limiter, installSubject(installId), WEB_SEARCH_SERVICE,
    windows(cfg.smartSearch.webInstallPerMinute, cfg.smartSearch.webInstallDailyCap), now);
  if (!perInstall.ok) return limitResponse(perInstall, "install_cap");
  const perIp = await consumeWindows(deps.limiter, await ipSubject(ip, deps.ipSalt), WEB_SEARCH_SERVICE,
    windows(cfg.smartSearch.webIpPerMinute, cfg.smartSearch.webIpDailyCap), now);
  if (!perIp.ok) return limitResponse(perIp, "ip_cap");
  let globalOk: boolean;
  try {
    globalOk = await deps.consumeGlobal(WEB_SEARCH_COUNTER, now.toISOString().slice(0, 10), cfg.smartSearch.webGlobalDailyCap);
  } catch (e) {
    console.error(`web_search global counter failed: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "limiter_unavailable" }, 503, { "retry-after": "60" });
  }
  if (!globalOk) return respond({ error: "global_cap" }, 429, { "retry-after": String(secondsToUtcMidnight(now)) });

  let res: LlmResponse;
  try {
    res = await deps.llm.complete({
      task: "research",
      learnerWebSearch: true,
      model: cfg.smartSearch.webModel,
      system: webSystemPrompt(r, cfg),
      user: `Search: ${r.query}`,
      search: { contextSize: cfg.smartSearch.webContextSize, images: cfg.smartSearch.webReturnImages },
    });
  } catch (e) {
    const name = e instanceof Error ? e.name : "";
    if (name === "BudgetExceeded") return respond({ error: "budget" }, 503, { "retry-after": "3600" });
    console.error(`web_search upstream failed: ${e instanceof Error ? e.message : String(e)}`);
    return respond({ error: "search_failed" }, 502, { "retry-after": "60" });
  }
  const results = webResults(res, cfg);
  const answer = r.answer ? webAnswer(res.text, res, results, r, cfg) : null;
  const payload: WebSearchPayload = { query: r.query, language: r.language, level: r.level, results, answer };
  try {
    await deps.cache.put(key, payload, now, cfg.smartSearch.webCacheTtlHours);
  } catch (e) {
    console.error(`web_search cache write failed: ${e instanceof Error ? e.message : String(e)}`);
  }
  return respond({ ...payload, cached: false });
}

function limitResponse(outcome: { reason: "limited" | "unavailable"; retryAfterSeconds: number }, cap: string): Response {
  if (outcome.reason === "unavailable") return respond({ error: "limiter_unavailable" }, 503, { "retry-after": "60" });
  return respond({ error: cap }, 429, { "retry-after": String(outcome.retryAfterSeconds) });
}
