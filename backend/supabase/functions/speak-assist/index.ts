import { CONFIG } from "../_shared/config.ts";
import { languagePlugin } from "../_shared/lang/index.ts";
import { languageConfig } from "../_shared/languages.ts";
import { answerForms, answerLookupForms } from "../_shared/lexicon_api.ts";
import { LexiconCache, lexiconReady } from "../_shared/lexicon_store.ts";
import { learnerProvider } from "../_shared/openrouter_privacy.ts";
import { OpenRouterClient } from "../_shared/llm.ts";
import { MeteredLlm } from "../_shared/metered_llm.ts";
import { SupabaseCaps } from "../_shared/originals_store.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";
import { withAiConsent } from "../_shared/ai_consent_runtime.ts";
import { adminClient, config, requireSecret } from "../_shared/runtime.ts";
import { handleSpeakAssist } from "../_shared/speak_assist.ts";
import { utcDayOf } from "../_shared/text_utils.ts";

Deno.serve((req) => {
  const deps = withAiConsent(proxyDeps());
  const db = adminClient();
  return handleSpeakAssist(req, {
    ...deps,
    async complete(system, user, signal) {
      const upstream = new OpenRouterClient(
        requireSecret("OPENROUTER_API_KEY"),
        "https://okiri.app",
        (url, init) =>
          deps.fetch(url, {
            ...init,
            signal: AbortSignal.any([signal, AbortSignal.timeout(CONFIG.speak.assist.timeoutMs)]),
          }),
        learnerProvider("google-vertex"),
      );
      const llm = new MeteredLlm(upstream, new SupabaseCaps(db), () => utcDayOf(deps.now()));
      const result = await llm.complete({
        task: "rewrite",
        model: CONFIG.speak.assist.model,
        json: true,
        system,
        user,
      });
      return result.text;
    },
    async lookup(language, forms) {
      const cfg = config();
      const lang = languageConfig(cfg, language);
      if (!lang || !(await lexiconReady(db, lang))) return [];
      const plugin = languagePlugin(lang.code);
      const cache = new LexiconCache(db, lang.code, cfg.lexicon.lookupBatchSize);
      await cache.ensure(answerLookupForms(forms, plugin));
      return answerForms(forms, cache, plugin, cfg.lexicon);
    },
  });
});
