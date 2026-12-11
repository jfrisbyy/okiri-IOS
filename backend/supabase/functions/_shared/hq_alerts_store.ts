// hq_alerts_store.ts — the `hq-alerts` function's real dependencies (Deno only; not imported by the unit tests).
//
// The service-role client calls the delivery functions of migration 0081 (service role only): hq_alert_outbox,
// hq_alert_mark and hq_push_gone. The client is made on the first database call, so a request without the scheduler's
// secret is refused before anything is touched.

import type { Channel, HqAlertsDeps, MarkItem } from "./hq_alerts.ts";
import { adminClient } from "./runtime.ts";
import type { Db } from "./runtime.ts";

export function hqAlertsDeps(): HqAlertsDeps {
  let db: Db | null = null;
  const client = (): Db => (db ??= adminClient());
  return {
    env: (name) => Deno.env.get(name),
    now: () => new Date(),
    fetch: (input, init) => fetch(input, init),
    async outbox(channel: Channel): Promise<unknown> {
      const { data, error } = await client().rpc("hq_alert_outbox", { p_channel: channel });
      if (error) throw new Error(`hq_alert_outbox failed: ${error.message}`);
      return data;
    },
    async mark(channel: Channel, items: MarkItem[], ok: boolean, err: string | null): Promise<void> {
      const { error } = await client().rpc("hq_alert_mark", { p_channel: channel, p_items: items, p_ok: ok, p_error: err });
      if (error) throw new Error(`hq_alert_mark failed: ${error.message}`);
    },
    async pushGone(endpoint: string): Promise<void> {
      const { error } = await client().rpc("hq_push_gone", { p_endpoint: endpoint });
      if (error) throw new Error(`hq_push_gone failed: ${error.message}`);
    },
    async providerWatch(): Promise<unknown> {
      const { data, error } = await client().rpc("hq_provider_watch", {});
      if (error) throw new Error(`hq_provider_watch failed: ${error.message}`);
      return data;
    },
  };
}
