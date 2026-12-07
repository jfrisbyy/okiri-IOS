// llm.ts — every LLM call goes through these interfaces. `OpenRouterClient`
// is the live implementation (server-side key); `StubLlm` and `StubResearch`
// are deterministic stand-ins for tests and for running without a key.
//
// Privacy rule: prompt builders (prompts.ts) take typed parameters that hold
// no user identifier; nothing in this file ever receives a user id.

import { CONFIG } from "./config.ts";

export type LlmTask = "rewrite" | "piece" | "story" | "research" | "ideate" | "judge" | "classify";

export interface LlmRequest {
  task: LlmTask;
  system: string;
  user: string;
  /** Ask for a JSON object back (response_format json_object where supported). */
  json?: boolean;
  /** Override the task's default model. */
  model?: string;
}

export interface LlmResponse {
  text: string;
  model: string;
  /** Source URLs a web-search model cited (research only). */
  citations: string[];
  usage: { promptTokens: number; completionTokens: number };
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

export class OpenRouterClient implements LlmClient {
  private apiKey: string;
  private referer: string;
  private fetchFn: Fetch;
  constructor(apiKey: string, referer: string, fetchFn: Fetch = fetch) {
    this.apiKey = apiKey;
    this.referer = referer;
    this.fetchFn = fetchFn;
  }

  async complete(req: LlmRequest): Promise<LlmResponse> {
    const model = modelFor(req.task, req.model);
    const body: Record<string, unknown> = {
      model,
      messages: [{ role: "system", content: req.system }, { role: "user", content: req.user }],
      temperature: CONFIG.llm.temperature[req.task],
      max_tokens: CONFIG.llm.maxTokens[req.task],
    };
    // Search models do not take response_format; their JSON is requested in the prompt.
    if (req.json && req.task !== "research") body.response_format = { type: "json_object" };
    const ctl = new AbortController();
    const timer = setTimeout(() => ctl.abort(), CONFIG.llm.requestTimeoutMs);
    try {
      const res = await this.fetchFn(`${CONFIG.llm.baseUrl}/chat/completions`, {
        method: "POST",
        headers: {
          authorization: `Bearer ${this.apiKey}`,
          "content-type": "application/json",
          "http-referer": this.referer,
          "x-title": CONFIG.llm.appTitle,
        },
        body: JSON.stringify(body),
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
  return {
    text,
    model: typeof d?.model === "string" ? d.model : model,
    citations: [...new Set(urls)],
    usage: { promptTokens: Number(d?.usage?.prompt_tokens) || 0, completionTokens: Number(d?.usage?.completion_tokens) || 0 },
  };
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
export class StubLlm implements LlmClient {
  calls: LlmRequest[] = [];
  private script: Partial<Record<LlmTask, string | ((req: LlmRequest, n: number) => string)>>;
  private counts: Partial<Record<LlmTask, number>> = {};
  constructor(script: StubLlm["script"] = {}) {
    this.script = script;
  }
  complete(req: LlmRequest): Promise<LlmResponse> {
    this.calls.push(req);
    const n = (this.counts[req.task] = (this.counts[req.task] ?? 0) + 1);
    const entry = this.script[req.task];
    const text = typeof entry === "function" ? entry(req, n) : entry ?? defaultReply(req.task);
    return Promise.resolve({ text, model: `stub/${req.task}`, citations: [], usage: { promptTokens: 100, completionTokens: 100 } });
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
    case "rewrite":
      return JSON.stringify({ headline: "Stub headline", paragraphs: ["Stub paragraph one is short.", "Stub paragraph two is short."], targetWordsUsed: [] });
    case "piece":
    case "story":
      return JSON.stringify({ headline: "Stub title", paragraphs: ["Stub body one.", "Stub body two."], excerpt: "Stub excerpt." });
    case "research":
      return JSON.stringify({ summary: "Stub research summary.", facts: ["Fact one", "Fact two"], images: [] });
  }
}
