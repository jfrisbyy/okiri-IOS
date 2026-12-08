// research.ts — web research for the discover agent, behind an interface.
// Live: Perplexity search models through OpenRouter. Stub: deterministic.

import { CONFIG } from "./config.ts";
import type { LlmClient, SearchImageRef } from "./llm.ts";
import { extractJson } from "./llm.ts";
import { researchPrompt } from "./prompts.ts";
import { isHttpsUrl, hostOf } from "./originals_types.ts";

export interface ResearchSource {
  url: string;
  title: string | null;
  host: string;
}

export interface ResearchImageHint {
  url: string;
  /** Page the image is on (credit link). */
  pageUrl: string | null;
  credit: string | null;
  license: string | null;
  /** True for an image the search API itself returned with its results (FE-7); false for one the model listed. */
  fromSearch?: boolean;
  width?: number | null;
}

export interface ResearchResult {
  topic: string;
  /** Plain-language notes: facts to write from (never published as-is). */
  facts: string[];
  sources: ResearchSource[];
  images: ResearchImageHint[];
  model: string;
}

export interface WebResearch {
  research(req: { topic: string; genre: string; language: string }): Promise<ResearchResult>;
}

export class SearchModelResearch implements WebResearch {
  private llm: LlmClient;
  constructor(llm: LlmClient) {
    this.llm = llm;
  }

  async research(req: { topic: string; genre: string; language: string }): Promise<ResearchResult> {
    const p = researchPrompt(req);
    const search = { images: true, contextSize: "medium" };
    let res = await this.llm.complete({ task: "research", system: p.system, user: p.user, json: true, search });
    let parsed = parseResearch(req.topic, res.text, res.citations, res.model, res.images ?? []);
    // Too few sources: one retry on the heavier search model.
    if (parsed.sources.length < CONFIG.discover.minSources) {
      res = await this.llm.complete({ task: "research", system: p.system, user: p.user, json: true, model: CONFIG.llm.researchDeepModel, search });
      parsed = parseResearch(req.topic, res.text, res.citations, res.model, res.images ?? []);
    }
    return parsed;
  }
}

export function parseResearch(topic: string, text: string, citations: string[], model: string, apiImages: SearchImageRef[] = []): ResearchResult {
  const obj = extractJson(text);
  const facts = Array.isArray(obj?.facts) ? (obj!.facts as unknown[]).filter((f): f is string => typeof f === "string" && f.trim().length > 0).slice(0, 20) : [];
  if (facts.length === 0 && typeof obj?.summary === "string") facts.push(obj.summary);
  const urls = new Map<string, string | null>();
  for (const c of citations) if (isHttpsUrl(c)) urls.set(c, null);
  if (Array.isArray(obj?.sources)) {
    for (const s of obj!.sources as unknown[]) {
      const o = s as Record<string, unknown>;
      if (isHttpsUrl(o?.url)) urls.set(o.url as string, typeof o.title === "string" ? o.title : null);
    }
  }
  const sources: ResearchSource[] = [...urls].slice(0, CONFIG.discover.maxSources).map(([url, title]) => ({ url, title, host: hostOf(url) }));
  const images: ResearchImageHint[] = [];
  // The search's own result images first (trusted: the API returned them with the pages it read).
  for (const i of apiImages) {
    if (isHttpsUrl(i.imageUrl)) {
      images.push({ url: i.imageUrl, pageUrl: isHttpsUrl(i.originUrl) ? i.originUrl : null, credit: null, license: null, fromSearch: true, width: i.width });
    }
  }
  if (Array.isArray(obj?.images)) {
    for (const i of obj!.images as unknown[]) {
      const o = i as Record<string, unknown>;
      if (isHttpsUrl(o?.url)) {
        images.push({
          url: o.url as string, pageUrl: isHttpsUrl(o.pageUrl) ? (o.pageUrl as string) : null,
          credit: typeof o.credit === "string" ? o.credit : null, license: typeof o.license === "string" ? o.license : null,
        });
      }
    }
  }
  return { topic, facts, sources, images: images.slice(0, CONFIG.discover.maxImages * 2), model };
}

/** Deterministic research for tests. */
export class StubResearch implements WebResearch {
  calls: { topic: string; genre: string; language: string }[] = [];
  private sourceCount: number;
  constructor(sourceCount = 3) {
    this.sourceCount = sourceCount;
  }
  research(req: { topic: string; genre: string; language: string }): Promise<ResearchResult> {
    this.calls.push(req);
    const slug = req.topic.replace(/\W+/g, "_");
    return Promise.resolve({
      topic: req.topic,
      facts: [`${req.topic} has a long and interesting history.`, `People often describe ${req.topic} as surprising.`, `A well-known detail about ${req.topic} is its origin.`],
      sources: Array.from({ length: this.sourceCount }, (_, i) => ({
        url: `https://${i === 0 ? "en.wikipedia.org/wiki" : `source${i}.example.test`}/${slug}`, title: `${req.topic} (${i})`,
        host: i === 0 ? "en.wikipedia.org" : `source${i}.example.test`,
      })),
      images: [{ url: `https://upload.wikimedia.org/${slug}.jpg`, pageUrl: `https://commons.wikimedia.org/wiki/File:${slug}.jpg`, credit: "Photo: A. Photographer / Wikimedia Commons", license: "cc-by-sa-4.0" }],
      model: "stub/research",
    });
  }
}
