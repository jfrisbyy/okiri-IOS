import { assert, assertEquals } from "jsr:@std/assert@1.0.13";
import { CONFIG, loadConfig } from "../_shared/config.ts";
import { extractJson, LlmError, OpenRouterClient, parseCompletion, StubLlm } from "../_shared/llm.ts";
import { parseResearch, SearchModelResearch, StubResearch } from "../_shared/research.ts";
import { MeteredLlm } from "../_shared/metered_llm.ts";
import { MemoryCaps } from "../_shared/originals_memory.ts";

Deno.test("OpenRouter request: model per task, json mode for writers but not for search models, key and title headers", async () => {
  const seen: { url: string; body: Record<string, unknown>; headers: Record<string, string> }[] = [];
  const fetchFn = (url: string, init?: RequestInit) => {
    seen.push({ url, body: JSON.parse(String(init?.body)), headers: init?.headers as Record<string, string> });
    return Promise.resolve(new Response(JSON.stringify({ model: "m", choices: [{ message: { content: "{}" } }], usage: { prompt_tokens: 5, completion_tokens: 7 }, citations: ["https://a.example.test/1"] })));
  };
  const c = new OpenRouterClient("SECRET", "https://okiri.example.test", fetchFn);
  const r = await c.complete({ task: "rewrite", system: "s", user: "u", json: true });
  assertEquals(seen[0].url, "https://openrouter.ai/api/v1/chat/completions");
  assertEquals(seen[0].body.model, CONFIG.llm.writerModel);
  assertEquals(seen[0].body.response_format, { type: "json_object" });
  assertEquals(seen[0].headers["authorization"], "Bearer SECRET");
  assertEquals(r.usage, { promptTokens: 5, completionTokens: 7 });
  await c.complete({ task: "research", system: "s", user: "u", json: true });
  assertEquals(seen[1].body.model, CONFIG.llm.researchModel);
  assertEquals(seen[1].body.response_format, undefined);
});

Deno.test("errors: HTTP failures and empty completions are LlmErrors", async () => {
  const bad = new OpenRouterClient("k", "r", () => Promise.resolve(new Response("x", { status: 429 })));
  let e: unknown;
  try {
    await bad.complete({ task: "judge", system: "", user: "" });
  } catch (x) {
    e = x;
  }
  assert(e instanceof LlmError && e.status === 429);
  let empty = false;
  try {
    parseCompletion({ choices: [{ message: { content: "" } }] }, "m");
  } catch {
    empty = true;
  }
  assert(empty);
});

Deno.test("Perplexity citations and url_citation annotations are collected and de-duplicated", () => {
  const r = parseCompletion({ choices: [{ message: { content: "x", annotations: [{ url_citation: { url: "https://b.example.test/2" } }, { url_citation: { url: "https://a.example.test/1" } }] } }], citations: ["https://a.example.test/1"] }, "m");
  assertEquals(r.citations, ["https://a.example.test/1", "https://b.example.test/2"]);
});

Deno.test("extractJson tolerates fences and prose", () => {
  assertEquals(extractJson('```json\n{"a":1}\n```'), { a: 1 });
  assertEquals(extractJson('Sure! {"a":{"b":2}} hope that helps'), { a: { b: 2 } });
  assertEquals(extractJson("no json"), null);
  assertEquals(extractJson("[1,2]"), null);
});

Deno.test("research parsing: only https sources, capped; the deep model is tried when sources are thin", async () => {
  const r = parseResearch("t", JSON.stringify({ facts: ["a", "b"], sources: [{ url: "http://insecure.example.test", title: "x" }], images: [{ url: "https://upload.wikimedia.org/a.jpg", credit: "c", license: "cc-by-sa-4.0" }, { url: "not a url" }] }), ["https://a.example.test/1"], "m");
  assertEquals(r.sources.map((s) => s.url), ["https://a.example.test/1"]);
  assertEquals(r.images.length, 1);
  const models: (string | undefined)[] = [];
  const llm = new StubLlm({
    research: (req) => {
      models.push(req.model);
      return JSON.stringify({ facts: ["f"], sources: models.length > 1 ? [{ url: "https://a.example.test/1" }, { url: "https://b.example.test/2" }] : [] });
    },
  });
  const res = await new SearchModelResearch(llm).research({ topic: "t", genre: "trivia", language: "en" });
  assertEquals(models, [undefined, CONFIG.llm.researchDeepModel]);
  assertEquals(res.sources.length, 2);
  assertEquals((await new StubResearch().research({ topic: "x y", genre: "g", language: "en" })).sources.length, 3);
});

Deno.test("MeteredLlm records every call in the ledger and enforces the budget", async () => {
  const caps = new MemoryCaps();
  const m = new MeteredLlm(new StubLlm(), caps, () => "2026-12-07", 1_000);
  await m.complete({ task: "judge", system: "", user: "" });
  assertEquals(caps.llmCalls, [{ task: "judge", microUsd: CONFIG.llm.estimatedMicroUsd.judge }]);
  let blocked = false;
  try {
    await new MeteredLlm(new StubLlm(), caps, () => "2026-12-07", 100).complete({ task: "research", system: "", user: "" });
  } catch {
    blocked = true;
  }
  assert(blocked);
});

Deno.test("owner overrides for the caps come from secrets; junk is ignored", () => {
  const cfg = loadConfig((n) => ({ REWRITE_USER_DAILY_CAP: "5", REWRITE_GLOBAL_DAILY_CAP: "-3", DISCOVER_DAILY_PIECE_CAP: "abc", LLM_DAILY_BUDGET_MICRO_USD: "9000000" } as Record<string, string>)[n]);
  assertEquals(cfg.costCaps.rewriteUserDaily, 5);
  assertEquals(cfg.costCaps.rewriteGlobalDaily, CONFIG.costCaps.rewriteGlobalDaily);
  assertEquals(cfg.costCaps.discoverDailyPieces, CONFIG.costCaps.discoverDailyPieces);
  assertEquals(cfg.costCaps.llmDailyBudgetMicroUsd, 9_000_000);
});

Deno.test("FE-7: search options become Perplexity parameters; search results and images are read back", async () => {
  const seen: Record<string, unknown>[] = [];
  const fetchFn = (_url: string, init?: RequestInit) => {
    seen.push(JSON.parse(String(init?.body)));
    return Promise.resolve(new Response(JSON.stringify({
      model: "perplexity/sonar", choices: [{ message: { content: "{}" } }], usage: {},
      search_results: [{ title: "T", url: "https://espn.com/a", date: "2026-12-07" }, { title: 3 }],
      images: [{ image_url: "https://img.espn.com/a.jpg", origin_url: "https://espn.com/a", width: 1200, height: 800 }, "https://img.example.test/b.jpg"],
    })));
  };
  const c = new OpenRouterClient("SECRET", "https://okiri.example.test", fetchFn);
  const r = await c.complete({ task: "research", system: "s", user: "u", json: true, search: { domains: ["espn.com"], recency: "day", images: true, contextSize: "medium" } });
  assertEquals(seen[0].search_domain_filter, ["espn.com"]);
  assertEquals(seen[0].search_recency_filter, "day");
  assertEquals(seen[0].return_images, true);
  assertEquals(seen[0].web_search_options, { search_context_size: "medium" });
  assertEquals(r.searchResults, [{ url: "https://espn.com/a", title: "T", date: "2026-12-07" }]);
  assert(r.citations.includes("https://espn.com/a"), "search results count as citations");
  assertEquals(r.images, [
    { imageUrl: "https://img.espn.com/a.jpg", originUrl: "https://espn.com/a", width: 1200, height: 800 },
    { imageUrl: "https://img.example.test/b.jpg", originUrl: null, width: null, height: null },
  ]);
  await c.complete({ task: "rewrite", system: "s", user: "u" });
  assertEquals("search_domain_filter" in seen[1], false, "no search parameters unless asked");
});

Deno.test("FE-7: research keeps the search's own images first, flagged as such", () => {
  const r = parseResearch("t", JSON.stringify({ facts: ["f"], images: [] }), ["https://a.example.test/1"], "m", [
    { imageUrl: "https://img.example.test/1.jpg", originUrl: "https://a.example.test/1", width: 900, height: 600 },
  ]);
  assertEquals(r.images[0].fromSearch, true);
  assertEquals(r.images[0].pageUrl, "https://a.example.test/1");
});
