// reliability_runtime.ts — the Supabase side of the reliability layer (Deno only; not imported by the unit tests).
//
// installReliabilitySink() makes reliability.ts write each provider event to `provider_events` (migration 0037)
// and, for a status that needs the owner (401/402), raise a de-duplicated `ops_alerts` row through
// `raise_ops_alert`. A newly raised alert is also POSTed to OPS_ALERT_WEBHOOK_URL when that secret is set.
// Every write is fire-and-forget (EdgeRuntime.waitUntil when present) and never throws into the caller.

import { RELIABILITY_CONFIG } from "./config.ts";
import { adminClient } from "./runtime.ts";
import type { Db } from "./runtime.ts";
import { isAlertStatus, setReliabilitySink } from "./reliability.ts";
import type { ProviderEvent } from "./reliability.ts";

let installed = false;

/** The function's folder name (e.g. "news_ingest"), from the main module's path. */
export function functionName(): string {
  try {
    const parts = new URL(Deno.mainModule).pathname.split("/").filter(Boolean);
    const i = parts.lastIndexOf("index.ts");
    return i > 0 ? parts[i - 1] : parts.at(-1) ?? "unknown";
  } catch {
    return "unknown";
  }
}

function background(p: Promise<unknown>): void {
  const settled = p.catch((e) => console.error(`reliability: write failed: ${e instanceof Error ? e.message : String(e)}`));
  // deno-lint-ignore no-explicit-any
  const er = (globalThis as any).EdgeRuntime;
  if (er && typeof er.waitUntil === "function") er.waitUntil(settled);
}

export interface OpsAlert {
  kind: string;
  severity: "critical" | "warning";
  message: string;
  detail?: Record<string, unknown>;
  /** Alerts with the same open dedupe key are raised once until resolved. */
  dedupeKey: string;
}

/** Raises an alert; true when it is new (not already open). Posts new alerts to the owner webhook when set. */
export async function raiseOpsAlert(db: Db, a: OpsAlert): Promise<boolean> {
  const { data, error } = await db.rpc("raise_ops_alert", {
    p_kind: a.kind, p_severity: a.severity, p_message: a.message, p_detail: a.detail ?? {}, p_dedupe_key: a.dedupeKey,
  });
  if (error) throw new Error(`raise_ops_alert: ${error.message}`);
  const fresh = data === true;
  if (fresh) await notifyOwner(a);
  return fresh;
}

/** POSTs an alert to OPS_ALERT_WEBHOOK_URL (Slack-compatible `text` plus the fields). Never throws. */
export async function notifyOwner(a: OpsAlert): Promise<void> {
  const url = Deno.env.get(RELIABILITY_CONFIG.alertWebhookSecret)?.trim();
  if (!url) return;
  try {
    await fetch(url, {
      method: "POST",
      headers: { "content-type": "application/json" },
      body: JSON.stringify({ text: `[Okiri ${a.severity}] ${a.message}`, kind: a.kind, severity: a.severity, detail: a.detail ?? {} }),
      signal: AbortSignal.timeout(RELIABILITY_CONFIG.health.timeoutMs),
    });
  } catch (e) {
    console.error(`reliability: alert webhook failed: ${e instanceof Error ? e.message : String(e)}`);
  }
}

/** The alert a provider event raises, or null. */
export function alertForEvent(e: ProviderEvent): OpsAlert | null {
  if (!isAlertStatus(e.status) || e.outcome === "recovered") return null;
  const what = e.status === 402 ? "is out of credits (402)" : `refused the key (${e.status})`;
  return {
    kind: `provider_${e.status}`,
    severity: e.outcome === "failed" ? "critical" : "warning",
    message: `${e.provider} ${e.slot} key ${what}${e.outcome === "failover" ? "; the standby answered or is being tried" : "; no key left"} (${e.source})`,
    detail: { provider: e.provider, slot: e.slot, status: e.status, outcome: e.outcome, source: e.source },
    dedupeKey: `provider:${e.provider}:${e.slot}:${e.status}`,
  };
}

/** Installs the sink once per isolate. Safe to call from every runtime factory. */
export function installReliabilitySink(db?: Db): void {
  if (installed) return;
  installed = true;
  let client: Db | null = db ?? null;
  const getDb = () => (client ??= adminClient());
  setReliabilitySink({
    event(e: ProviderEvent) {
      background((async () => {
        const d = getDb();
        const { error } = await d.from("provider_events").insert({
          provider: e.provider, slot: e.slot, source: e.source, status: e.status, outcome: e.outcome,
        });
        if (error) throw new Error(`provider_events: ${error.message}`);
        const alert = alertForEvent(e);
        if (alert) await raiseOpsAlert(d, alert);
      })());
    },
  }, functionName());
}
