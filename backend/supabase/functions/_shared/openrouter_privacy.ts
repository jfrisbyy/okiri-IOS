// openrouter_privacy.ts — the provider-routing preferences every OpenRouter request carries
// (privacy policy §6: the AI providers OpenRouter routes our requests to may not train on learner words or
// keep them beyond short-term abuse monitoring).
//
// OpenRouter's documented request field: `provider: { data_collection: "deny" }` routes only to providers
// that do not store user data non-transiently or train on it; `provider.zdr: true` further restricts to
// Zero-Data-Retention endpoints. Both live in PRIVACY_CONFIG.openRouter; the secrets named in
// PRIVACY_CONFIG.overrideSecrets switch them for shared jobs. Personal traffic has a fixed, stricter policy.
//
// Every call path uses this: OpenRouterClient (llm.ts: the metered backend client, web-search, discover, news,
// lessons, rewrite, level versions), llm-proxy and its moderation pass (proxy.ts). A client can never set or
// weaken it: llm-proxy rebuilds the body from an allow-list and adds `provider` itself.
//
// Pure (no Deno or npm imports at module level), so the unit tests import it.

import { PRIVACY_CONFIG } from "./config.ts";

/** The `provider` object sent to OpenRouter (only the fields that restrict routing). */
export interface ProviderPreferences {
  data_collection?: "deny";
  zdr?: true;
  only?: string[];
  allow_fallbacks?: false;
}

/** Keep the learner-search disclosure and approved endpoint in sync, even if a job changes model. */
export const LEARNER_WEB_MODEL = "perplexity/sonar";

/** Learner prompts may only reach the named host through OpenRouter. Never relax this to retry a failure. */
export function learnerProvider(host: "openai" | "google-vertex" | "perplexity"): ProviderPreferences {
  return { data_collection: "deny", zdr: true, only: [host], allow_fallbacks: false };
}

export type SecretReader = (name: string) => string | undefined;

type RoutingConfig = { dataCollection: "deny" | "allow"; zdr: boolean };

/**
 * The preferences for one request: the config, unless a run-time override says otherwise. null when nothing
 * restricts routing (dataCollection "allow" and no ZDR): the request then carries no `provider` field.
 */
export function openRouterProvider(read: SecretReader = envSecret, cfg: RoutingConfig = PRIVACY_CONFIG.openRouter): ProviderPreferences | null {
  const names = PRIVACY_CONFIG.overrideSecrets;
  const dcRaw = safeRead(read, names.dataCollection)?.trim().toLowerCase();
  const dataCollection = dcRaw === "allow" || dcRaw === "deny" ? dcRaw : cfg.dataCollection;
  const zdrRaw = safeRead(read, names.zdr)?.trim().toLowerCase();
  const zdr = zdrRaw === "1" || zdrRaw === "true" ? true : zdrRaw === "0" || zdrRaw === "false" ? false : cfg.zdr;
  const prefs: ProviderPreferences = {};
  if (dataCollection === "deny") prefs.data_collection = "deny";
  if (zdr) prefs.zdr = true;
  return Object.keys(prefs).length > 0 ? prefs : null;
}

/** `body` with the routing preferences added as `provider` (replacing any the body carried). */
export function withPrivacyRouting(body: Record<string, unknown>, prefs: ProviderPreferences | null): Record<string, unknown> {
  const out: Record<string, unknown> = { ...body };
  delete out.provider;
  if (prefs) out.provider = { ...prefs };
  return out;
}

function safeRead(read: SecretReader, name: string): string | undefined {
  try {
    return read(name);
  } catch {
    return undefined;
  }
}

/** Reads an environment secret when the runtime allows it (tests run without env access: undefined). */
function envSecret(name: string): string | undefined {
  // deno-lint-ignore no-explicit-any
  const deno = (globalThis as any).Deno;
  try {
    const state = deno?.permissions?.querySync?.({ name: "env", variable: name })?.state;
    if (state !== undefined && state !== "granted") return undefined;
    return deno?.env?.get?.(name) ?? undefined;
  } catch {
    return undefined;
  }
}
