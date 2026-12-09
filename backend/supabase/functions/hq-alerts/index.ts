// hq-alerts — Okiri HQ v1.1: emails and web-pushes the owner about open ops alerts and pending approvals
// (docs/okiri-hq-v11.md §4). Called only by cron `hq-alerts` (every 5 minutes) with x-okiri-cron-secret.
// Secrets: CLIP_POOL_CRON_SECRET; email RESEND_API_KEY + HQ_ALERT_EMAIL_TO (+ optional HQ_ALERT_EMAIL_FROM);
// push HQ_VAPID_PUBLIC_KEY + HQ_VAPID_PRIVATE_KEY (+ optional HQ_VAPID_SUBJECT). A channel whose secrets are missing
// answers "not_configured" and marks nothing. See _shared/hq_alerts.ts.
import { handleHqAlerts } from "../_shared/hq_alerts.ts";
import { hqAlertsDeps } from "../_shared/hq_alerts_store.ts";

Deno.serve((req) => handleHqAlerts(req, hqAlertsDeps()));
