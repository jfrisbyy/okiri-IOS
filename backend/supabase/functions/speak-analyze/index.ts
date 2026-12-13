import { withAiConsent } from "../_shared/ai_consent_runtime.ts";
import { learnerProvider } from "../_shared/openrouter_privacy.ts";
import { OpenRouterClient } from "../_shared/llm.ts";
import { MeteredLlm } from "../_shared/metered_llm.ts";
import { SupabaseCaps } from "../_shared/originals_store.ts";
import { proxyDeps } from "../_shared/proxy_runtime.ts";
import { capFrom } from "../_shared/proxy.ts";
import { adminClient, requireSecret } from "../_shared/runtime.ts";
import { CONFIG } from "../_shared/config.ts";
import { utcDay } from "../_shared/quota.ts";
import { handleSpeakAnalyze } from "../_shared/speak_analyze.ts";

Deno.serve((req) => {
  const deps = withAiConsent(proxyDeps());
  return handleSpeakAnalyze(req, deps, () =>
    new MeteredLlm(
      new OpenRouterClient(requireSecret("OPENROUTER_API_KEY"), "https://okiri.app", fetch, learnerProvider("google-vertex")),
      new SupabaseCaps(adminClient()),
      () => utcDay(deps.now()),
      capFrom(deps, "LLM_DAILY_BUDGET_MICRO_USD", CONFIG.costCaps.llmDailyBudgetMicroUsd),
    ));
});
