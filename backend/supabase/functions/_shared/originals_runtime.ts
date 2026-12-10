// originals_runtime.ts — Deno glue for the originals functions: builds the
// live LLM, research and stock clients from secrets (by NAME only) and the
// stores from the service-role client. Not imported by the unit tests.
//
// Secrets: OPENROUTER_API_KEY (required for generation), UNSPLASH_ACCESS_KEY and
// PEXELS_API_KEY (optional: stock images; either, both or none), NEWS_BOT_CONTACT_URL
// (required to fetch outlets: the contact URL placed in the bot's User-Agent),
// OKIRI_PUBLIC_URL (optional: OpenRouter's HTTP-Referer), CLIP_POOL_CRON_SECRET
// (scheduler; the same secret as the clip-pool functions).

import { OpenRouterClient } from "./llm.ts";
import type { LlmClient } from "./llm.ts";
import { MeteredLlm } from "./metered_llm.ts";
import { SupabaseCaps, SupabaseOriginals } from "./originals_store.ts";
import { SearchModelResearch } from "./research.ts";
import { CachedStockProvider, PexelsProvider, UnsplashProvider } from "./stock_images.ts";
import type { StockImageProvider } from "./stock_images.ts";
import { requireSecret } from "./runtime.ts";
import type { Db } from "./runtime.ts";
import { CONFIG, RELIABILITY_CONFIG } from "./config.ts";
import { FailoverLlm, keyChain } from "./reliability.ts";
import type { NamedLlm } from "./reliability.ts";
import { installReliabilitySink } from "./reliability_runtime.ts";
import { utcDayOf } from "./text_utils.ts";
import { languageConfig } from "./languages.ts";
import { languagePlugin } from "./lang/index.ts";
import { lexicalProfile, lexicalRules, lookupForms, textTokens, toWireLex } from "./lemmatise.ts";
import { LexiconCache, lexiconReady } from "./lexicon_store.ts";
import type { LexProfiler } from "./rewrite_service.ts";

/**
 * The backend jobs' LLM: every OpenRouter key (primary, then OPENROUTER_API_KEY_STANDBY), then any configured
 * fallback provider (RELIABILITY_CONFIG.llmFallbacks, empty until the owner picks one), behind FailoverLlm.
 * Throws like requireSecret when no OpenRouter key is set at all.
 */
export function rawLlm(): LlmClient {
  const referer = Deno.env.get("OKIRI_PUBLIC_URL")?.trim() || "https://okiri.app";
  const env = (n: string) => Deno.env.get(n);
  const keys = keyChain(env, "OPENROUTER_API_KEY");
  if (!keys.length) requireSecret("OPENROUTER_API_KEY");
  const clients: NamedLlm[] = keys.map((k) => ({ provider: "openrouter", slot: k.slot, client: new OpenRouterClient(k.key, referer) }));
  for (const f of RELIABILITY_CONFIG.llmFallbacks) {
    for (const k of keyChain(env, f.secret)) {
      clients.push({
        provider: f.name, slot: k.slot,
        client: new OpenRouterClient(k.key, referer, fetch, null, { baseUrl: f.baseUrl, openRouterExtras: false, models: f.models }),
      });
    }
  }
  installReliabilitySink();
  return clients.length === 1 ? clients[0].client : new FailoverLlm(clients);
}

export function meteredLlm(db: Db, now: () => Date): { llm: MeteredLlm; caps: SupabaseCaps } {
  const caps = new SupabaseCaps(db);
  return { llm: new MeteredLlm(rawLlm(), caps, () => utcDayOf(now()), loadBudget()), caps };
}

function loadBudget(): number {
  const raw = Number(Deno.env.get("LLM_DAILY_BUDGET_MICRO_USD"));
  return Number.isFinite(raw) && raw > 0 ? Math.floor(raw) : CONFIG.costCaps.llmDailyBudgetMicroUsd;
}

export function researchClient(llm: LlmClient): SearchModelResearch {
  return new SearchModelResearch(llm);
}

/** Stock providers for the keys that exist, in CONFIG.images.stockProviders order, each behind the shared search cache. */
export function stockProviders(store: SupabaseOriginals, now: () => Date): StockImageProvider[] {
  const out: StockImageProvider[] = [];
  for (const name of CONFIG.images.stockProviders) {
    let p: StockImageProvider | null = null;
    if (name === "unsplash") {
      const key = Deno.env.get("UNSPLASH_ACCESS_KEY")?.trim();
      if (key) p = new UnsplashProvider(key);
    } else if (name === "pexels") {
      const key = Deno.env.get("PEXELS_API_KEY")?.trim();
      if (key) p = new PexelsProvider(key);
    }
    if (p) out.push(new CachedStockProvider(p, (prov, q) => store.stockCacheGet(prov, q, now()), (prov, q, photos) => store.stockCachePut(prov, q, photos, now())));
  }
  return out;
}

/**
 * The lexical profile of a level version (FE-5's lexicon) for a configured feed language whose
 * lexicon is loaded; null otherwise (the version is served with `lex: null`).
 */
export function lexProfiler(db: Db): LexProfiler {
  return async (language, texts) => {
    const lang = languageConfig(CONFIG, language);
    if (!lang || lang.lexiconVersion === null || !(await lexiconReady(db, lang))) return null;
    const plugin = languagePlugin(language);
    const cache = new LexiconCache(db, language, CONFIG.lexicon.lookupBatchSize);
    const rules = lexicalRules(plugin);
    await cache.ensure(lookupForms(textTokens(texts, rules), rules));
    const profile = lexicalProfile(texts, cache, { plugin, cfg: CONFIG.lexicon, spanSeconds: null });
    return { lex: toWireLex(profile), lexiconVersion: lang.lexiconVersion, oov: profile.stats.oov };
  };
}
