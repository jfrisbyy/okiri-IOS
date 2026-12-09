# Okiri HQ v1: the owner console

Okiri HQ is the owner-only dashboard at **https://okiri.app/hq/**. It implements v1 of `docs/launch-handoff.md` §11 and row 11 of `docs/plan-24h.md` (Revision 1). It was built on branch `claude/p24-hq`.

## What v1 shows

| Tab | Contents | Source |
|---|---|---|
| Overview | Accounts (total, anonymous, new in 1/7/30 days, signed in within 7 days); DAU/WAU/MAU (distinct users or installs in `events`); first opens; activity by target language; entitlements by tier and status; revenue proceeds over 30 days (sandbox excluded); open AI reports; pending deletions; unplayable videos | `hq_overview()` |
| Usage | Daily active (chart); events by name; signed-in proxy calls per service per day (`proxy_usage`); guest calls (`anon_usage`); live searches | `hq_usage(days)` |
| Spend | Today against every daily cap (backend LLM $5, learner LLM $20, TTS 500k characters, Supadata 100 overall and 60 for proxy + lessons, YouTube 10k units); LLM dollars per day and per task (`llm_ledger`); `quota_ledger` per provider and kind; TTS characters and Supadata credits (`daily_counters`, per-user counters folded into `tts_chars:*`); lesson rejections by stage | `hq_spend(days)` + `web/hq/config.js` `COSTS` |
| Content | Per language: language flags (enabled, feed_ready, lexicon version); videos by pool status, with shorts, native transcripts and lexicon-profiled counts; transcripts; captions; originals by kind; level versions; lesson library; lexicon size; official items | `hq_content()` |
| Health | `ingest_runs` per job (runs, ok, partial, failed, **stuck** = no `finished_at` after 30 min, last status and stats); recent runs that were not ok; pg_cron jobs (runs, succeeded, failed, last); pg_net response codes; **Edge Function errors** per function with redacted samples | `hq_jobs(hours, stuck_minutes)` + the `hq-logs` function |
| Controls | Every `remote_config` switch. **Store mode** is a prominent card. Kill switches, `player_identity` and `features` flags; the last 50 audit rows | `hq_config()`; the only write is `hq_set_config(...)` |

On live data, the Health tab today immediately shows the audit's open problems. `news_ingest` has 10 stuck runs and `discover_agent` has 1, because both crash on the OpenRouter 402 without closing their row. `enrich` is `partial`.

## How it is protected

- **Who gets in:** HQ requires a user with a non-revoked row in `public.hq_admins` **and** a session that passed TOTP MFA (JWT `aal = 'aal2'`). Anonymous Supabase users are refused even if they have a row.
  - The rule lives in one place: `hq_is_admin()` in migration 0080.
  - Every RPC and the `hq-logs` function ask it. The `hq-logs` function asks it as the caller, never with the service role.
- **Who can add an admin:** rows are added only in the SQL editor. `hq_admins` and `hq_audit_log` have RLS on and no grants to `anon` or `authenticated`.
- **What leaves the database:** the RPCs return aggregates only. They never return an email, a user id or learner text.
- **The one write path:** `hq_set_config(key, value, reason, expected_updated_at)`.
  - It changes only an existing key.
  - The new value must keep the key's type. `player_identity` must be `"honest"` or `"legacy_origin"`. `features` must be an object of booleans with names matching `^[a-z][a-z0-9_]{0,63}$`.
  - A reason is required.
  - It uses optimistic concurrency and returns `40001` if someone else changed the value first.
  - It writes the `hq_audit_log` row (actor, aal, old value, new value, reason) in the same transaction.
  - Not even the service role can insert, update or delete audit rows.
- **The page:**
  - It holds only the publishable key.
  - It has its own strict CSP: scripts and styles from the site only, and connections only to the Supabase project.
  - It sets `noindex`, `no-store` and `DENY` framing.
  - It vendors supabase-js 2.119.2, with the sha256 recorded in `web/hq/vendor/README.md`.
  - It signs out after 30 minutes idle.
  - Store mode needs a typed reason plus the word STORE.
- **Function-error samples** are redacted: emails, JWTs, bearer tokens, Supabase keys and the management token are removed, and each sample is cut to 200 characters.

## Files

| Path | What |
|---|---|
| `backend/migrations/0080_okiri_hq.sql` | Tables, `hq_is_admin`, `hq_whoami`, the read RPCs and `hq_set_config`. Additive and idempotent. |
| `backend/tools/pg-check/run_hq_check.sh`, `hq_check.sql`, `hq_stubs.sql` | The whole migration chain plus 0080 applied twice on Postgres 17. About 60 assertions cover the admin rule, privileges, every RPC's shape, the write rules and the audit trail. |
| `backend/supabase/functions/hq-logs/`, `_shared/hq_logs.ts`, `_shared/hq_logs_store.ts` | Edge Function errors from the Management API log store. |
| `_shared/config.ts` (`HQ_LOGS_CONFIG`) | Its constants. |
| `backend/supabase/functions/tests/hq_logs_test.ts` | 11 unit tests. |
| `web/hq/` | The page: `index.html`, `hq.js`, `hq.css`, `config.js` (URL, publishable key, cost constants with sources), `vendor/`. |
| `web/hq/test/smoke.mjs`, `fixtures.json` | A headless Chromium walk-through against a fake Supabase, 10 checks. |
| `web/build.mjs`, `web/test.mjs` | Copy `web/hq` to `dist/hq`; the `/hq/*` header block; `robots.txt` disallow. 3 new build tests. |

## To go live (in order)

1. **Session 1** lands `claude/p24-hq` on main and adds this to `backend/supabase/config.toml` (a hot file, not edited here):
   ```toml
   [functions.hq-logs]
   verify_jwt = false
   ```
   Every function authorises in code. The publishable key is not a JWT the gateway accepts.
2. **Session 4** applies `0080_okiri_hq.sql` and deploys `hq-logs`.
3. **Owner:**
   1. In the SQL editor, add your admin row:
      ```sql
      insert into public.hq_admins (user_id, note) select id, 'owner' from auth.users where email = '<your email>';
      ```
      Production has one auth user today.
   2. Under Auth → URL configuration → Redirect URLs, add `https://okiri.app/hq/` (for the email link).
   3. Check that TOTP MFA is enabled.
   4. Optional, to get the Function errors panel: create a Supabase personal access token and set it as the Edge Function secret `HQ_MANAGEMENT_TOKEN`. Without it the panel says "Not connected" and nothing else is affected.
4. **The okiri.app deploy** (Cloudflare Pages, `node web/build.mjs`) publishes `/hq/` with the site. The first sign-in enrols the authenticator.

## Checks run (9 Dec)

- `bash backend/tools/pg-check/run_hq_check.sh`: **pg-check: 0080 Okiri HQ OK** (full chain 0002 → 0080, re-apply, coverage clean).
- The main query fragments (accounts, active users, cron and ingest aggregation, lessons, lexicon, captions, counters) were run read-only against production: they run, and the live numbers match the audit.
- `node backend/tools/node-test-shim/run.mjs backend/supabase/functions/tests`: **663 passed, 0 failed**. That is the 652 already on main plus 11 new.
- `deno check` (2.5.6) on the 4 new TypeScript files: clean.
- `node web/test.mjs`: 9/9.
- `node web/hq/test/smoke.mjs`: 10/10.

## After v1 (from §11, not built yet)

- Revenue and MRR from App Store Connect.
- Unit economics per user and per plan.
- Per-language and per-app kill switches, and rollout percentages.
- Budget caps as editable config. They are code constants today, and HQ mirrors them in `config.js`.
- Provider routing.
- Marketing, CRM, newsletter, support and review inboxes.
- The approvals queue.
- The alerts feed with push.
- The "Ask" box.

Each new switch should go through `hq_set_config`, or a sibling RPC with the same audit pattern. Never give the page a service key.
