# 24-hour push: status (session 11, hq, `claude/p24-hq`)

## Status lines

- 9 Dec: started. Base: `origin/main` a3355e0. Production was read with SELECT only.
- 9 Dec: migration 0080, its pg-check, the `hq-logs` function and `web/hq/` built and tested. WIP pushed.
- 9 Dec: **handover ready** (below).

## Handover: Okiri HQ v1

**What:** an owner-only dashboard at `okiri.app/hq/`. It needs Supabase Auth, an `hq_admins` row and TOTP MFA (aal2). It shows:
- users and activity;
- usage;
- LLM, TTS, Supadata and YouTube spend against the caps;
- content per language;
- job health: `ingest_runs` with stuck-run detection, pg_cron, pg_net;
- Edge Function errors;
- every remote-config switch, including the **store mode toggle**.

There is exactly one write path: `hq_set_config`. It is owner-only, typed, needs a reason, is concurrency-checked and is audited in the same transaction. Full design, security model and file list: **`docs/okiri-hq.md`**.

**Checks:**

| Check | Result |
|---|---|
| `bash backend/tools/pg-check/run_hq_check.sh` | OK (chain 0002→0080, re-apply, coverage clean, about 60 assertions) |
| Node shim, all backend tests | 663 passed, 0 failed (652 existing + 11 new) |
| `deno check` (2.5.6) on the new TS files | clean |
| `node web/test.mjs` | 9/9 |
| `node web/hq/test/smoke.mjs` (headless Chromium, fake Supabase) | 10/10 |
| RPC query fragments, read-only, on production | run; numbers match the audit |

The iOS harness was not run: no Swift changed.

**For session 1 (landing):**
- New files only, apart from these small additive edits:
  - a `HQ_LOGS_CONFIG` block appended to the end of `_shared/config.ts`;
  - the `web/build.mjs` HQ copy and `/hq/*` headers;
  - new tests in `web/test.mjs`.
- No hot file was touched. **Please add to `backend/supabase/config.toml`:**
  ```toml
  [functions.hq-logs]
  verify_jwt = false
  ```
- Also add `hq-logs/index.ts` to the `deno.json` check list if functions are listed there.
- The migration is numbered **0080** because the reserved 0057–0058 are used by the school branches. No branch uses 0080.

**For session 4 (deploy):**
- Apply `backend/migrations/0080_okiri_hq.sql`. It is additive and idempotent: new tables and functions only, and no existing object changes.
- Deploy `hq-logs`.
- Nothing else is needed. The page is static and ships with the okiri.app Cloudflare Pages build.

**For the owner (after deploy):**
1. In the SQL editor, run:
   ```sql
   insert into public.hq_admins (user_id, note) select id, 'owner' from auth.users where email = '<your email>';
   ```
2. In Auth, add the redirect URL `https://okiri.app/hq/` and check that TOTP MFA is enabled.
3. Optional: set the Edge Function secret `HQ_MANAGEMENT_TOKEN` (a Supabase personal access token) to turn on the Function errors panel.
4. Sign in at `/hq/`. The first sign-in enrols the authenticator.

Store mode stays **off** until the owner flips it in HQ (plan Revision 1).

**Known limits and next steps:**
- The `hq-logs` Management API log SQL (`function_edge_logs` / `function_logs` field paths) follows Supabase's documented schema, but it could not be run here. If the panel shows "management api 400" after deploy, adjust `countsSql` / `samplesSql` in `_shared/hq_logs.ts`. Nothing else depends on it.
- Budgets and prices in `web/hq/config.js` mirror code constants in `config.ts` and `costs-and-pricing.md`. Keep them in step until the caps become remote config.
- Not in v1 (launch-handoff §11):
  - revenue from App Store Connect;
  - per-plan unit economics;
  - per-language and per-app switches and rollout percentages;
  - provider routing;
  - marketing, CRM, newsletters and support;
  - the approvals queue;
  - alerts with push;
  - "Ask".
