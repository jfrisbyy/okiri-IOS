// reliability.ts — the provider reliability layer (launch-roadmap §4, plan-24h session 4).
//
//   • Key chains: every provider secret NAME may have a standby key in NAME_STANDBY (same provider account, a
//     second key). Calls use the primary first and move to the standby when the primary is refused for a reason a
//     second key can fix (401/402/403, 429, 5xx, network or timeout). A 400 is the request's own fault: no failover.
//   • A circuit breaker per (provider, slot), per isolate: after `openAfterFailures` failover-worthy failures in a
//     row the slot is tried last for `cooldownMs`, so a dead primary does not add its timeout to every request.
//     An open slot is never skipped outright: when everything is open the chain still runs in order.
//   • Events: each failover or final failure is reported to a sink (reliability_runtime.ts writes `provider_events`
//     and raises an `ops_alerts` row on 401/402, which `health_smoke` and Okiri HQ read). Reporting never throws
//     and never delays the caller beyond the sink's own fire-and-forget write.
//
// Pure apart from the module-level breaker and sink, so the unit tests drive it with fake fetches and clocks.
// No secret value ever leaves this module in an event: only the provider, the slot name and the status.

import { RELIABILITY_CONFIG as R } from "./config.ts";
import { LlmError } from "./llm.ts";
import type { LlmClient, LlmRequest, LlmResponse } from "./llm.ts";

export type KeySlot = { slot: string; key: string };

export interface ProviderEvent {
  provider: string;
  slot: string;
  /** The function or job that made the call (e.g. "llm-proxy", "news_ingest"). */
  source: string;
  /** The upstream HTTP status; null for a network failure or timeout. */
  status: number | null;
  /** failover: this slot failed and the next one was tried; failed: the last slot failed; recovered: a later slot answered. */
  outcome: "failover" | "failed" | "recovered";
}

export interface ReliabilitySink {
  event(e: ProviderEvent): void;
}

let sink: ReliabilitySink | null = null;
let defaultSource = "unknown";

/** Installs the event sink for this isolate (reliability_runtime.ts); null removes it. */
export function setReliabilitySink(s: ReliabilitySink | null, source?: string): void {
  sink = s;
  if (source) defaultSource = source;
}

export function reliabilitySource(): string {
  return defaultSource;
}

/** Reports one event. Never throws. */
export function reportProviderEvent(e: Omit<ProviderEvent, "source"> & { source?: string }): void {
  const ev: ProviderEvent = { ...e, source: e.source ?? defaultSource };
  if (ev.outcome !== "recovered") {
    console.warn(`reliability: ${ev.provider}/${ev.slot} ${ev.status ?? "network"} → ${ev.outcome} (${ev.source})`);
  }
  try {
    sink?.event(ev);
  } catch (err) {
    console.error(`reliability: sink failed: ${err instanceof Error ? err.message : String(err)}`);
  }
}

/** The keys for a secret name, primary first, then NAME_STANDBY. Blank and duplicate values are dropped. */
export function keyChain(secret: (name: string) => string | undefined, name: string): KeySlot[] {
  const out: KeySlot[] = [];
  const add = (slot: string, raw: string | undefined) => {
    const key = raw?.trim();
    if (key && !out.some((k) => k.key === key)) out.push({ slot, key });
  };
  add("primary", secret(name));
  add("standby", secret(`${name}${R.standbySuffix}`));
  return out;
}

/** True when another key or provider might succeed where this status failed. */
export function isFailoverStatus(status: number | null): boolean {
  if (status === null) return true; // network failure or timeout
  return R.failoverStatuses.includes(status) || status >= 500;
}

/** True when the status means the key or the account needs the owner (bad key, no credits). */
export function isAlertStatus(status: number | null): boolean {
  return status !== null && R.alertStatuses.includes(status);
}

// ---------------------------------------------------------------------------
// Circuit breaker (per isolate).

export class CircuitBreaker {
  private failures = new Map<string, number>();
  private openUntil = new Map<string, number>();
  private openAfter: number;
  private cooldownMs: number;
  constructor(openAfter: number = R.breaker.openAfterFailures, cooldownMs: number = R.breaker.cooldownMs) {
    this.openAfter = openAfter;
    this.cooldownMs = cooldownMs;
  }

  isOpen(id: string, nowMs: number): boolean {
    const until = this.openUntil.get(id);
    return until !== undefined && until > nowMs;
  }

  record(id: string, ok: boolean, nowMs: number): void {
    if (ok) {
      this.failures.delete(id);
      this.openUntil.delete(id);
      return;
    }
    const n = (this.failures.get(id) ?? 0) + 1;
    this.failures.set(id, n);
    if (n >= this.openAfter) this.openUntil.set(id, nowMs + this.cooldownMs);
  }

  reset(): void {
    this.failures.clear();
    this.openUntil.clear();
  }
}

export const breaker = new CircuitBreaker();

/** The chain with open-circuit slots moved to the end (in their original order). */
export function orderByHealth<T extends { slot: string }>(provider: string, chain: T[], nowMs: number, b: CircuitBreaker = breaker): T[] {
  const closed = chain.filter((k) => !b.isOpen(`${provider}/${k.slot}`, nowMs));
  const open = chain.filter((k) => b.isOpen(`${provider}/${k.slot}`, nowMs));
  return [...closed, ...open];
}

// ---------------------------------------------------------------------------
// HTTP calls with a key chain (the key proxies, TTS routing, health checks).

export interface KeyedResult {
  /** The last response; null when the last attempt was a network failure or timeout. */
  res: Response | null;
  /** The slot whose response this is. */
  slot: string;
  /** That slot's key (for a follow-up call on the same key, e.g. llm-proxy's moderation pass). */
  key: string;
}

/**
 * Calls `attempt(key)` for each key in turn until one answers with a status that is not failover-worthy.
 * `attempt` returns the upstream Response, or null for a network failure or timeout (the proxies' `upstream`).
 * The chain must not be empty.
 */
export async function fetchWithKeys(
  provider: string,
  chain: KeySlot[],
  attempt: (key: string) => Promise<Response | null>,
  opts: { source?: string; now?: () => number; breaker?: CircuitBreaker } = {},
): Promise<KeyedResult> {
  if (!chain.length) throw new Error("fetchWithKeys: empty key chain");
  const now = opts.now ?? (() => Date.now());
  const b = opts.breaker ?? breaker;
  const ordered = orderByHealth(provider, chain, now(), b);
  let failedBefore = false;
  for (let i = 0; i < ordered.length; i++) {
    const { slot, key } = ordered[i];
    const res = await attempt(key);
    const status = res ? res.status : null;
    const worthFailover = res === null || (!res.ok && isFailoverStatus(status));
    b.record(`${provider}/${slot}`, !worthFailover, now());
    const last = i === ordered.length - 1;
    if (!worthFailover) {
      if (failedBefore) reportProviderEvent({ provider, slot, status, outcome: "recovered", source: opts.source });
      return { res, slot, key };
    }
    reportProviderEvent({ provider, slot, status, outcome: last ? "failed" : "failover", source: opts.source });
    failedBefore = true;
    if (last) return { res, slot, key };
    // Discard the failed body so the connection is released before the next attempt.
    try {
      await res?.body?.cancel();
    } catch { /* already consumed */ }
  }
  throw new Error("unreachable");
}

// ---------------------------------------------------------------------------
// LLM clients with failover (the backend jobs: news, discover, lessons, packs, level versions…).

export interface NamedLlm {
  provider: string;
  slot: string;
  client: LlmClient;
}

/**
 * Tries each client in order; moves on only for an LlmError whose status is failover-worthy (a 400 or an
 * unreadable reply is the request's fault and is thrown at once). Budget errors are not LlmErrors and pass through.
 * MeteredLlm wraps this, so one logical call reserves its budget once however many clients are tried.
 */
export class FailoverLlm implements LlmClient {
  private clients: NamedLlm[];
  private opts: { source?: string; now?: () => number; breaker?: CircuitBreaker };
  constructor(clients: NamedLlm[], opts: { source?: string; now?: () => number; breaker?: CircuitBreaker } = {}) {
    if (!clients.length) throw new Error("FailoverLlm: no clients");
    this.clients = clients;
    this.opts = opts;
  }

  async complete(req: LlmRequest): Promise<LlmResponse> {
    const now = this.opts.now ?? (() => Date.now());
    const b = this.opts.breaker ?? breaker;
    // A learner may authorize Perplexity through OpenRouter without authorizing any
    // of the alternate research vendors. A standby key at the same host is still safe.
    const clients = req.learnerWebSearch ? this.clients.filter((c) => c.provider === "openrouter") : this.clients;
    const ordered = clients.filter((c) => !b.isOpen(`${c.provider}/${c.slot}`, now()))
      .concat(clients.filter((c) => b.isOpen(`${c.provider}/${c.slot}`, now())));
    let failedBefore = false;
    for (let i = 0; i < ordered.length; i++) {
      const c = ordered[i];
      const last = i === ordered.length - 1;
      try {
        const res = await c.client.complete(req);
        b.record(`${c.provider}/${c.slot}`, true, now());
        if (failedBefore) reportProviderEvent({ provider: c.provider, slot: c.slot, status: 200, outcome: "recovered", source: this.opts.source });
        return res;
      } catch (e) {
        if (!(e instanceof LlmError) || !isFailoverStatus(e.status) || isEmptyCompletion(e)) throw e;
        b.record(`${c.provider}/${c.slot}`, false, now());
        reportProviderEvent({ provider: c.provider, slot: c.slot, status: e.status, outcome: last ? "failed" : "failover", source: this.opts.source });
        failedBefore = true;
        if (last) throw e;
      }
    }
    throw new LlmError("no llm client answered");
  }
}

/** An empty or unreadable completion is the model's answer, not the provider's outage: another key will not help. */
function isEmptyCompletion(e: LlmError): boolean {
  return e.status === null && e.message === "empty completion";
}
