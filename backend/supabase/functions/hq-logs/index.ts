// hq-logs — Okiri HQ: Edge Function errors over the last N hours, from Supabase's log store (Management API).
// Owner only: hq_is_admin() asked as the caller (an hq_admins row + an aal2 session). See _shared/hq_logs.ts.
// Secrets: HQ_MANAGEMENT_TOKEN (a personal access token; unset = {"connected":false}), optional HQ_PROJECT_REF,
// optional HQ_ALLOW_LOCALHOST=1 (CORS for local development of the HQ page).
import { handleHqLogs } from "../_shared/hq_logs.ts";
import { hqLogsDeps } from "../_shared/hq_logs_store.ts";

Deno.serve((req) => handleHqLogs(req, hqLogsDeps()));
