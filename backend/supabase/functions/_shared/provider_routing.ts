// provider_routing.ts — Okiri HQ v1.1 provider routing (docs/okiri-hq-v11.md §2): which key slot (primary or
// standby) the owner wants each provider to try first, read from `public.ops_provider_routing` (migration 0081).
//
// Self-contained and compatible with session 4's reliability layer (`reliability.ts`: KeySlot = {slot, key},
// keyChain()). The integration is two lines at each keyChain() caller:
//
//   import { preferSlot, sharedRoutingReader } from "./provider_routing.ts";
//   const keys = preferSlot(keyChain(secret, "OPENROUTER_API_KEY"), await sharedRoutingReader().preferred("openrouter"));
//
// The reader FAILS OPEN to "primary": any error, a timeout (1.5 s), a missing row or an unknown value gives
// "primary", and a failure is cached for the TTL like a success, so a broken database never slows every call.

export type ProviderSlot = "primary" | "standby";

export const PROVIDER_ROUTING_CONFIG = {
  /** The table, read through PostgREST with the service key (service_role has select only). */
  path: "/rest/v1/ops_provider_routing?select=provider,preferred_slot",
  /** Milliseconds an answer (or a failure) is kept. */
  ttlMs: 60_000,
  /** Milliseconds the read may take before it counts as a failure. */
  timeoutMs: 1_500,
  slots: ["primary", "standby"] as readonly string[],
} as const;

/**
 * The chain with the slot named `preferred` moved to the front, the others in their order. When `preferred` is not
 * in the chain (or is already first) the chain is returned as it was (a copy). The chain is `{slot, key}[]`.
 */
export function preferSlot<T extends { slot: string }>(chain: readonly T[], preferred: string): T[] {
  const i = chain.findIndex((c) => c.slot === preferred);
  if (i <= 0) return [...chain];
  return [chain[i], ...chain.slice(0, i), ...chain.slice(i + 1)];
}

export interface RoutingReaderOptions {
  fetch: (input: string, init?: RequestInit) => Promise<Response>;
  /** The project URL (SUPABASE_URL), without a trailing slash (one is tolerated). */
  url: string;
  /** The service key (sent as `apikey` and `Authorization: Bearer`). */
  serviceKey: string;
  ttlMs?: number;
  /** Milliseconds since the epoch (tests pass a fake clock). */
  now?: () => number;
  timeoutMs?: number;
}

export interface RoutingReader {
  /** The slot the owner prefers for `provider`; "primary" whenever it cannot be known. */
  preferred(provider: string): Promise<ProviderSlot>;
}

function parseRows(body: unknown): Map<string, ProviderSlot> {
  const out = new Map<string, ProviderSlot>();
  if (!Array.isArray(body)) return out;
  for (const row of body) {
    if (!row || typeof row !== "object") continue;
    const { provider, preferred_slot } = row as { provider?: unknown; preferred_slot?: unknown };
    if (typeof provider === "string" && (preferred_slot === "primary" || preferred_slot === "standby")) {
      out.set(provider, preferred_slot);
    }
  }
  return out;
}

/** A cached reader of `ops_provider_routing` (one request answers every provider). */
export function createRoutingReader(opts: RoutingReaderOptions): RoutingReader {
  const ttlMs = opts.ttlMs ?? PROVIDER_ROUTING_CONFIG.ttlMs;
  const timeoutMs = opts.timeoutMs ?? PROVIDER_ROUTING_CONFIG.timeoutMs;
  const now = opts.now ?? (() => Date.now());
  const endpoint = opts.url.replace(/\/+$/, "") + PROVIDER_ROUTING_CONFIG.path;
  let cache: { at: number; rows: Map<string, ProviderSlot> } | null = null;
  let inFlight: Promise<Map<string, ProviderSlot>> | null = null;

  async function load(): Promise<Map<string, ProviderSlot>> {
    const controller = new AbortController();
    let timer: ReturnType<typeof setTimeout> | undefined;
    const timeout = new Promise<never>((_, reject) => {
      timer = setTimeout(() => {
        controller.abort();
        reject(new Error("timeout"));
      }, timeoutMs);
    });
    try {
      const res = await Promise.race([
        opts.fetch(endpoint, {
          method: "GET",
          headers: { apikey: opts.serviceKey, authorization: `Bearer ${opts.serviceKey}`, accept: "application/json" },
          signal: controller.signal,
        }),
        timeout,
      ]);
      if (!res.ok) {
        await res.body?.cancel().catch(() => {});
        throw new Error(`status ${res.status}`);
      }
      return parseRows(await Promise.race([res.json(), timeout]));
    } finally {
      if (timer !== undefined) clearTimeout(timer);
    }
  }

  function rows(): Promise<Map<string, ProviderSlot>> {
    const t = now();
    if (cache && t - cache.at < ttlMs && t >= cache.at) return Promise.resolve(cache.rows);
    if (!inFlight) {
      inFlight = load()
        .catch(() => new Map<string, ProviderSlot>()) // fail open; the empty answer is cached like a success
        .then((r) => {
          cache = { at: now(), rows: r };
          return r;
        })
        .finally(() => {
          inFlight = null;
        });
    }
    return inFlight;
  }

  return {
    async preferred(provider: string): Promise<ProviderSlot> {
      try {
        return (await rows()).get(provider) ?? "primary";
      } catch {
        return "primary";
      }
    },
  };
}

const ALWAYS_PRIMARY: RoutingReader = { preferred: () => Promise.resolve("primary") };
let shared: RoutingReader | null = null;

/**
 * The per-instance reader for the Edge Functions: SUPABASE_URL and the service key (SUPABASE_SECRET_KEYS.default,
 * else SUPABASE_SERVICE_ROLE_KEY) from the environment, the global fetch. Without them every answer is "primary".
 * `env` is for tests; the first call fixes the instance.
 */
export function sharedRoutingReader(env?: (name: string) => string | undefined): RoutingReader {
  if (shared) return shared;
  const get = env ?? ((name: string) => (globalThis as { Deno?: { env: { get(n: string): string | undefined } } }).Deno?.env.get(name));
  const url = get("SUPABASE_URL")?.trim();
  let key = "";
  const keys = get("SUPABASE_SECRET_KEYS");
  if (keys) {
    try {
      const v = JSON.parse(keys)?.default;
      if (typeof v === "string") key = v.trim();
    } catch { /* the legacy key below */ }
  }
  if (!key) key = get("SUPABASE_SERVICE_ROLE_KEY")?.trim() ?? "";
  shared = url && key ? createRoutingReader({ fetch: (i, init) => fetch(i, init), url, serviceKey: key }) : ALWAYS_PRIMARY;
  return shared;
}

/** Tests only: forget the shared reader. */
export function resetSharedRoutingReader(): void {
  shared = null;
}
