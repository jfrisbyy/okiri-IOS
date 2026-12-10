// health_smoke — the hourly live smoke test of the reliability layer (cron 'ops-health-smoke', migration 0037).
// Scheduler only (x-okiri-cron-secret). Reads the free key/usage endpoints of OpenRouter and ElevenLabs (no
// generation, no spend), probes the public functions, and reads ops_health_snapshot(). Writes one health_checks
// row per check, raises de-duplicated ops_alerts (posted to OPS_ALERT_WEBHOOK_URL when set) and resolves the
// alerts whose check passes again. `?wait=1` answers with the results (manual runs).
// Secrets: CLIP_POOL_CRON_SECRET; OPENROUTER_API_KEY(_STANDBY), ELEVENLABS_API_KEY(_STANDBY); optional OPS_ALERT_WEBHOOK_URL.

import { adminClient, runScheduled } from "../_shared/runtime.ts";
import { RELIABILITY_CONFIG } from "../_shared/config.ts";
import { alertKey, runHealthSmoke } from "../_shared/health_smoke.ts";
import type { HealthSnapshot, LlmCounts } from "../_shared/health_smoke.ts";
import { raiseOpsAlert } from "../_shared/reliability_runtime.ts";

Deno.serve((req) =>
  runScheduled(req, "health_smoke", async () => {
    const db = adminClient();
    const runId = crypto.randomUUID();
    const checks = await runHealthSmoke({
      secret: (n) => Deno.env.get(n),
      fetch: (input, init) => fetch(input, init),
      projectUrl: Deno.env.get("SUPABASE_URL")?.trim().replace(/\/+$/, "") || null,
      async snapshot() {
        const { data, error } = await db.rpc("ops_health_snapshot", { p_open_run_minutes: RELIABILITY_CONFIG.health.openRunMinutes });
        if (error) throw new Error(error.message);
        return data as HealthSnapshot;
      },
      async previousLlm() {
        const { data, error } = await db.from("health_checks").select("detail").eq("name", "llm_settle")
          .order("at", { ascending: false }).limit(1).maybeSingle();
        if (error) throw new Error(error.message);
        const d = data?.detail as (LlmCounts & Record<string, unknown>) | undefined;
        return d && d.backend && d.proxy ? { day: String(d.day), backend: d.backend, proxy: d.proxy } : null;
      },
    });

    const { error: insertError } = await db.from("health_checks").insert(
      checks.map((c) => ({ run_id: runId, name: c.name, ok: c.ok, detail: { ...c.detail, message: c.message } })),
    );
    if (insertError) console.error(`health_checks insert failed: ${insertError.message}`);

    const failing = checks.filter((c) => !c.ok);
    let raised = 0;
    for (const c of failing) {
      try {
        if (await raiseOpsAlert(db, { kind: `health_${c.name}`, severity: c.severity, message: c.message, detail: c.detail, dedupeKey: alertKey(c) })) raised++;
      } catch (e) {
        console.error(`health_smoke: alert failed: ${e instanceof Error ? e.message : String(e)}`);
      }
    }
    // Resolve health alerts that pass again, and provider alerts whose provider/slot key check now passes.
    const { data: resolved, error: resolveError } = await db.rpc("resolve_ops_alerts", { p_prefix: "health:", p_still_failing: failing.map(alertKey) });
    if (resolveError) console.error(`resolve_ops_alerts failed: ${resolveError.message}`);
    let resolvedProviders = 0;
    for (const c of checks) {
      const m = /^(openrouter|elevenlabs)_key_(.+)$/.exec(c.name);
      if (!m || !c.ok) continue;
      const { data: n } = await db.rpc("resolve_ops_alerts", { p_prefix: `provider:${m[1]}:${m[2]}:`, p_still_failing: [] });
      resolvedProviders += Number(n) || 0;
    }

    if (failing.length) console.warn(`health_smoke: ${failing.length} failing: ${failing.map((c) => c.name).join(", ")}`);
    return {
      runId, checks: checks.length, failing: failing.map((c) => ({ name: c.name, severity: c.severity, message: c.message })),
      alertsRaised: raised, alertsResolved: (Number(resolved) || 0) + resolvedProviders,
    };
  })
);
