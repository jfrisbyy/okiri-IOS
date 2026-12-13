// llm.ts — every LLM call goes through these interfaces. `OpenRouterClient`
// is the live implementation (server-side key); `StubLlm` and `StubResearch`
// are deterministic stand-ins for tests and for running without a key.
//
// Privacy rule: prompt builders (prompts.ts) take typed parameters that hold
// no user identifier; nothing in this file ever receives a user id.

import { CONFIG } from "./config.ts";
import { LEARNER_WEB_MODEL, learnerProvider, openRouterProvider } from "./openrouter_privacy.ts";
import type { ProviderPreferences } from "./openrouter_privacy.ts";

export type LlmTask = "rewrite" | "piece" | "story" | "research" | "ideate" | "judge" | "classify" | "speakAnalyze";

export interface LlmRequest {
  task: LlmTask;
  /** Set by the web handler only. A learner's query must never take a content job's fallback. */
  learnerWebSearch?: true;
  system: string;
  user: string;
  /** Ask for a JSON object back (response_format json_object where supported). */
  json?: boolean;
  /** Server-owned provider response schema for a bounded structured task. */
  jsonSchema?: { name: string; schema: Record<string, unknown> };
  timeoutMs?: number;
  /** Override the task's default model. */
  model?: string;
  /**
   * Web-search options for a search model (FE-7: news and discover come from Perplexity Sonar
   * through OpenRouter). Sent as Perplexity's own parameters; OpenRouter passes provider
   * parameters through (verify live). The caller still enforces `domains` on the results.
   */
  search?: {
    /** Only these domains (a followed outlet narrows its searches to its domain). */
    domains?: string[];
    /** "hour" | "day" | "week" | "month". */
    recency?: string;
    /** Ask for result images. */
    images?: boolean;
    /** "low" | "medium" | "high". */
    contextSize?: string;
  };
}

/** One search result a search model reports (Perplexity `search_results`). */
export interface SearchResultRef {
  url: string;
  title: string | null;
  date: string | null;
}

/** One image a search model returns with its results (Perplexity `images`). */
export interface SearchImageRef {
  imageUrl: string;
  /** The page the image is on. */
  originUrl: string | null;
  width: number | null;
  height: number | null;
}

export interface LlmResponse {
  text: string;
  model: string;
  /** Source URLs a web-search model cited (research only). */
  citations: string[];
  /** Search results with titles and dates, when the search model reports them. */
  searchResults?: SearchResultRef[];
  /** Result images, when asked for and returned. */
  images?: SearchImageRef[];
  /** Tokens, and the real cost when the provider reports it (OpenRouter `usage.cost`, asked for with `usage.include`; M2). */
  usage: { promptTokens: number; completionTokens: number; costMicroUsd?: number };
}

export interface LlmClient {
  complete(req: LlmRequest): Promise<LlmResponse>;
}

export class LlmError extends Error {
  status: number | null;
  constructor(message: string, status: number | null = null) {
    super(message);
    this.name = "LlmError";
    this.status = status;
  }
}

export function modelFor(task: LlmTask, override?: string): string {
  if (override) return override;
  if (task === "research") return CONFIG.llm.researchModel;
  if (task === "judge" || task === "classify") return CONFIG.llm.judgeModel;
  return CONFIG.llm.writerModel;
}

type Fetch = (url: string, init?: RequestInit) => Promise<Response>;

/**
 * Reliability layer: the same client can talk to another OpenAI-compatible endpoint (a fallback provider,
 * RELIABILITY_CONFIG.llmFallbacks). `models` maps the task's role to that provider's model name; a task with
 * no model there throws LlmError(null) so FailoverLlm moves on. `openRouterExtras: false` drops the
 * OpenRouter-only fields (usage.include, provider routing, Perplexity search parameters).
 */
export interface LlmEndpoint {
  baseUrl: string;
  openRouterExtras: boolean;
  models?: { writer: string; judge: string; research?: string };
}

export class OpenRouterClient implements LlmClient {
  private apiKey: string;
  private referer: string;
  private fetchFn: Fetch;
  /** Privacy routing sent on every request (openrouter_privacy.ts); null sends none. */
  private provider: ProviderPreferences | null;
  private endpoint: LlmEndpoint;
  constructor(
    apiKey: string, referer: string, fetchFn: Fetch = fetch, provider: ProviderPreferences | null = openRouterProvider(),
    endpoint: LlmEndpoint = { baseUrl: CONFIG.llm.baseUrl, openRouterExtras: true },
  ) {
    this.apiKey = apiKey;
    this.referer = referer;
    this.fetchFn = fetchFn;
    this.provider = provider;
    this.endpoint = endpoint;
  }

  private modelForEndpoint(req: LlmRequest): string | null {
    const m = this.endpoint.models;
    if (!m) return modelFor(req.task, req.model);
    if (req.task === "research") return m.research ?? null;
    if (req.task === "judge" || req.task === "classify") return m.judge;
    return m.writer;
  }

  async complete(req: LlmRequest): Promise<LlmResponse> {
    const model = this.modelForEndpoint(req);
    if (!model) throw new LlmError(`no ${req.task} model at ${this.endpoint.baseUrl}`, null);
    const extras = this.endpoint.openRouterExtras;
    if (req.learnerWebSearch && (!extras || this.endpoint.baseUrl !== "https://openrouter.ai/api/v1"
      || req.task !== "research" || model !== LEARNER_WEB_MODEL)) {
      throw new LlmError("unapproved learner search route", 403);
    }
    const provider = req.learnerWebSearch ? learnerProvider("perplexity") : this.provider;
    const body: Record<string, unknown> = {
      model,
      messages: [{ role: "system", content: req.system }, { role: "user", content: req.user }],
      temperature: CONFIG.llm.temperature[req.task],
      max_tokens: CONFIG.llm.maxTokens[req.task],
    };
    // M2: the reply carries the call's real cost, which MeteredLlm books instead of the estimate.
    if (extras) body.usage = { include: true };
    // Search models do not take response_format; their JSON is requested in the prompt.
    if (req.jsonSchema) {
      body.response_format = { type: "json_schema", json_schema: { ...req.jsonSchema, strict: true } };
    } else if (req.json && req.task !== "research") {
      body.response_format = { type: "json_object" };
    }
    if (req.search && extras) {
      if (req.search.domains?.length) body.search_domain_filter = req.search.domains;
      if (req.search.recency) body.search_recency_filter = req.search.recency;
      if (req.search.images) body.return_images = true;
      if (req.search.contextSize) body.web_search_options = { search_context_size: req.search.contextSize };
    }
    // Privacy policy §6: only providers that neither keep nor train on the prompt (PRIVACY_CONFIG.openRouter).
    if (provider && extras) body.provider = { ...provider };
    const ctl = new AbortController();
    const timer = setTimeout(() => ctl.abort(), req.timeoutMs ?? CONFIG.llm.requestTimeoutMs);
    try {
      const res = await this.fetchFn(`${this.endpoint.baseUrl}/chat/completions`, {
        method: "POST",
        headers: {
          authorization: `Bearer ${this.apiKey}`,
          "content-type": "application/json",
          "http-referer": this.referer,
          "x-title": CONFIG.llm.appTitle,
        },
        body: JSON.stringify(body),
        ...(provider?.only ? { redirect: "error" as const } : {}),
        signal: ctl.signal,
      });
      if (!res.ok) throw new LlmError(`openrouter ${res.status}`, res.status);
      return parseCompletion(await res.json(), model);
    } catch (e) {
      if (e instanceof LlmError) throw e;
      throw new LlmError(e instanceof Error ? e.message : String(e));
    } finally {
      clearTimeout(timer);
    }
  }
}

/** Reads an OpenRouter chat-completion body, including Perplexity's `citations` and url_citation annotations. */
export function parseCompletion(data: unknown, model: string): LlmResponse {
  // deno-lint-ignore no-explicit-any
  const d = data as any;
  const msg = d?.choices?.[0]?.message;
  const text = typeof msg?.content === "string" ? msg.content : "";
  if (!text) throw new LlmError("empty completion");
  const urls: string[] = [];
  if (Array.isArray(d?.citations)) for (const c of d.citations) if (typeof c === "string") urls.push(c);
  if (Array.isArray(msg?.annotations)) {
    for (const a of msg.annotations) {
      const u = a?.url_citation?.url;
      if (typeof u === "string") urls.push(u);
    }
  }
  const searchResults: SearchResultRef[] = [];
  if (Array.isArray(d?.search_results)) {
    for (const r of d.search_results) {
      if (typeof r?.url !== "string") continue;
      urls.push(r.url);
      searchResults.push({ url: r.url, title: typeof r.title === "string" ? r.title : null, date: typeof r.date === "string" ? r.date : null });
    }
  }
  const images: SearchImageRef[] = [];
  if (Array.isArray(d?.images)) {
    for (const i of d.images) {
      const url = typeof i === "string" ? i : i?.image_url;
      if (typeof url !== "string") continue;
      images.push({
        imageUrl: url,
        originUrl: typeof i?.origin_url === "string" ? i.origin_url : null,
        width: Number.isFinite(Number(i?.width)) && i?.width !== undefined ? Number(i.width) : null,
        height: Number.isFinite(Number(i?.height)) && i?.height !== undefined ? Number(i.height) : null,
      });
    }
  }
  return {
    text,
    model: typeof d?.model === "string" ? d.model : model,
    citations: [...new Set(urls)],
    searchResults,
    images,
    usage: replyTokens(d?.usage),
  };
}

/** Token counts and, when present, the real cost in micro-USD (`usage.cost` is in USD credits). */
function replyTokens(
  // deno-lint-ignore no-explicit-any
  u: any,
): LlmResponse["usage"] {
  const usage: LlmResponse["usage"] = { promptTokens: Number(u?.prompt_tokens) || 0, completionTokens: Number(u?.completion_tokens) || 0 };
  const cost = u?.cost === undefined || u?.cost === null ? NaN : Number(u.cost);
  if (Number.isFinite(cost) && cost >= 0) usage.costMicroUsd = Math.round(cost * 1_000_000);
  return usage;
}

/** Pulls a JSON object out of a model reply (fenced or surrounded by prose). Returns null when none parses. */
export function extractJson(text: string): Record<string, unknown> | null {
  const candidates: string[] = [];
  const fenced = /```(?:json)?\s*([\s\S]*?)```/i.exec(text);
  if (fenced) candidates.push(fenced[1]);
  const start = text.indexOf("{");
  const end = text.lastIndexOf("}");
  if (start >= 0 && end > start) candidates.push(text.slice(start, end + 1));
  candidates.push(text);
  for (const c of candidates) {
    try {
      const v = JSON.parse(c.trim());
      if (v && typeof v === "object" && !Array.isArray(v)) return v as Record<string, unknown>;
    } catch { /* try next */ }
  }
  return null;
}

/**
 * Deterministic stand-in. `script` maps a task to a reply (string or function of
 * the request); unscripted tasks get a harmless default. Every request is kept
 * in `calls` so tests can assert what was (and was not) sent.
 */
/** A scripted reply: the text alone, or the text with what a search model would also return. */
export type StubReply = string | { text: string; citations?: string[]; searchResults?: SearchResultRef[]; images?: SearchImageRef[] };

export class StubLlm implements LlmClient {
  calls: LlmRequest[] = [];
  private script: Partial<Record<LlmTask, StubReply | ((req: LlmRequest, n: number) => StubReply)>>;
  private counts: Partial<Record<LlmTask, number>> = {};
  constructor(script: StubLlm["script"] = {}) {
    this.script = script;
  }
  complete(req: LlmRequest): Promise<LlmResponse> {
    this.calls.push(req);
    const n = (this.counts[req.task] = (this.counts[req.task] ?? 0) + 1);
    const entry = this.script[req.task];
    const reply = typeof entry === "function" ? entry(req, n) : entry ?? defaultReply(req.task);
    const r = typeof reply === "string" ? { text: reply } : reply;
    return Promise.resolve({
      text: r.text, model: `stub/${req.task}`, citations: r.citations ?? [], searchResults: r.searchResults ?? [], images: r.images ?? [],
      usage: { promptTokens: 100, completionTokens: 100 },
    });
  }
}

function defaultReply(task: LlmTask): string {
  switch (task) {
    case "judge":
      return JSON.stringify({ supported: true, issues: [] });
    case "ideate":
      return JSON.stringify({ subjects: ["Stub subject one", "Stub subject two"] });
    case "classify":
      return JSON.stringify({ topics: ["world"] });
    case "speakAnalyze":
      return JSON.stringify({ issues: [], switches: [], uses: [], wentWell: [] });
    case "rewrite":
      return JSON.stringify({ headline: "Stub headline", paragraphs: ["Stub paragraph one is short.", "Stub paragraph two is short."], targetWordsUsed: [] });
    case "piece":
    case "story":
      return JSON.stringify({ headline: "Stub title", paragraphs: ["Stub body one.", "Stub body two."], excerpt: "Stub excerpt." });
    case "research":
      return JSON.stringify({ summary: "Stub research summary.", facts: ["Fact one", "Fact two"], images: [] });
  }
}
