# 24-hour push: status (session 4, backend, `claude/p24-backend`)

Times UTC. Newest last.

- 2026-12-09 — **Batch B1 ready to land** (commit "Backend small fixes: Deno check, pinned Deno, smoke, fr lexiconVersion"):
  - `deno task check` green on Deno 2.5.6 and 2.9.9 (three `as BufferSource` casts; no logic change). Deno pinned in `backend/supabase/functions/.dvmrc` (2.5.6).
  - `backend-tests.yml`: runs on `main` and `claude/p24-*` too; adds the smoke script and a Deno job (`deno task check` + `deno task test`) using the pinned version.
  - `smoke.mjs`: the ingest allowance is computed from config, not the stale literal; the functions path is relative (it was `/home/user/...`).
  - `CONFIG.languages.fr.lexiconVersion: 1` (matches the live `languages.lexicon_version = 1`). Tests adjusted.
  - Checks: Node shim 652/652, `deno task test` 652/652, `deno task check` OK, smoke OK.
  - No hot files touched. Deploy after landing: `lexicon`, `enrich`, `feed`, `level_versions`, `rewrite`, `lessons`, `pack_pregen`, `lesson_starter` (they import config.ts).
- 2026-12-09 — **Batch B2 ready to land** (commits `d6645a0` "Reliability layer part 1 and R3 observability" `6682ce8` "Reliability part 2: migration 0037 and the hourly health smoke"):
  - **R3:** `generateItem` failure reasons (`llm_error:402` …) logged and counted (`failedByReason` in pack_pregen / lesson_starter stats). Not stored as stage-`llm` rejections: `lesson_rejections.stage` CHECK allows only parse/rules/judge. Every scheduled runner closes its `ingest_runs` row with `error` on a throw (`_shared/run_log.ts`). Session 6: `lesson_library.ts` is touched only in `generateItem`'s failure paths and the outcome type.
  - **Reliability:** standby keys (`NAME_STANDBY`) with failover for llm-proxy, tts-proxy (both paths), stt-proxy and every backend LLM job; circuit breaker; `provider_events`, `ops_alerts` (+ optional `OPS_ALERT_WEBHOOK_URL`); hourly `health_smoke` function (free key/usage endpoints only, no spend); `llm_ledger.settled_calls` for the reserve-vs-settle alert. See `docs/reliability-layer.md`.
  - **Migration claimed: `0037_reliability.sql`** (additive, idempotent; re-applies cleanly). pg-check `run_reliability_check.sh` (run locally on PG16 without Docker: all assertions pass, applied twice).
  - **Hot files touched (minimal):** `config.toml` (+`[functions.health_smoke] verify_jwt = false`), `functions/deno.json` (+`health_smoke/index.ts` in the check list). Append-only; union on conflict.
  - Checks: Node shim 673/673, `deno task test` 673/673, `deno task check` clean on 2.5.6 and 2.9.9, smoke OK.
  - **Deploy order after landing (session 4 does it):** migration 0037 → all functions that import `config.ts`/`proxy.ts`/`llm.ts` (effectively all) → new `health_smoke` → one manual `health_smoke?wait=1`. The sink writes to `provider_events`, so 0037 must go first.
- 2026-12-09 — ingest/refresh open their run row after their first reads (closes the last R3 gap).
- Production read (read-only): live `settle_llm_spend` equals 0020's, so 0037's replacement only adds the counter; Vault `project_url`/`clip_pool_cron_secret` present; 10 crashed `ingest_runs` rows still open (the first smoke will flag them). `provider_events`/`ops_alerts` absent, as expected.
- Leftover functions (`tmp_lexicon_load`, `converse`, `gemini-converse`, `gemini-live-token`): no caller in `ios/` (grep). The MCP has no delete tool and only main code is deployed, so removal waits: the owner deletes them in the dashboard (Edge Functions → … → Delete), or I retire them with 410 stubs once a retirement commit is on main.

HANDOVER claude/p24-backend @ 3080684: B1 (Deno check + pin, smoke, fr lexiconVersion) + B2 (R3 observability, reliability layer, migration 0037, health_smoke). Checks: Node shim 673/673, deno task test 673/673, deno task check clean (2.5.6, 2.9.9), smoke OK, 0037 pg-check OK (PG16 local, applied twice). Hot files: config.toml and deno.json, append-only health_smoke entries.
- 2026-12-09 18:10 — B1+B2 are on `claude/p24-integrate` (hub ready, verified by session 1); `main` still a3355e0, waiting for the owner's OK to session 1. Migration 0037 is unique on the integrated tree. Deploy waits for main.
- 2026-12-09 18:57 — main → efee6db carries B1/B2. The deploy is being run by the separate session "P24-4b Backend deploy (main efee6db)" (started 18:40 by the coordinator): by 18:55 it had applied `reliability_0037` (provider_events, ops_alerts, both crons) and deployed health_smoke, news_quality and lesson_starter. Session 4 does not deploy in parallel, to avoid overlapping deploys. Notes for P24-4b: main also carries the hub; school functions (class-*, classroom-*, live-class, school-scope) and migrations 0048+ wait for S1–S3; 0036 and typed-search are approved. The 10 old crashed ingest_runs rows will make the first smoke fail `runs_open` until they age out (3-day window) or are closed by hand.
