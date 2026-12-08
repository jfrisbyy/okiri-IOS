// Alert notifier. Every alert is first written to the store log guard/alerts (the source of truth,
// shown on the review page and in the Monday report). The notifier then tells the owner:
//   file     (default) appends a line to <outDir>/ALERTS.md
//   webhook  live only: POSTs {text, alert} to the URL in the env var named by
//            config publish.guard.notifier.webhook_url_env (e.g. an ntfy or Slack incoming webhook)
// Tests pass their own notifier.

import fs from "node:fs";
import path from "node:path";

export function alertText(a) {
  return `[${a.severity}] ${a.kind}${a.account ? ` ${a.account}` : ""}: ${a.message}${a.action ? ` (${a.action})` : ""}`;
}

export function makeNotifier(ctx) {
  const n = ctx.pcfg.guard.notifier;
  if (n.adapter === "webhook" && ctx.mode === "live") {
    const url = ctx.env[n.webhook_url_env];
    if (url) {
      return {
        async send(alert) {
          try {
            await fetch(url, { method: "POST", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ text: alertText(alert), alert }), signal: AbortSignal.timeout(10_000) });
          } catch (e) {
            ctx.log(`notifier failed: ${e.message}`);
          }
        },
      };
    }
  }
  return {
    async send(alert) {
      fs.mkdirSync(ctx.outDir, { recursive: true });
      fs.appendFileSync(path.join(ctx.outDir, "ALERTS.md"), `- ${alert.at} ${alertText(alert)}\n`);
    },
  };
}
