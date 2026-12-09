# Reliability layer (24-hour push, session 4)

What exists, how to turn each part on, and what the owner must do. Code: `backend/supabase/functions/_shared/reliability*.ts`,
`_shared/health_smoke.ts`, `health_smoke/`, migration `0037_reliability.sql`. Constants: `RELIABILITY_CONFIG` in `_shared/config.ts`.

## 1. Standby keys (same provider account)

Every provider secret `NAME` may have a second key in `NAME_STANDBY`. Calls use the primary first and move to the standby
when the primary is refused for a reason a second key can fix: 401, 402, 403, 408, 429, any 5xx, a network failure or a
timeout. A 400/404/413/422 is the request's fault and never fails over.

| Secret (primary) | Standby secret | Used by |
|---|---|---|
| `OPENROUTER_API_KEY` | `OPENROUTER_API_KEY_STANDBY` | llm-proxy (and its moderation pass, on the key that answered); every backend job via `rawLlm()` (news, discover, lessons, packs, level versions, rewrite, reverse, news quality, web search) |
| `ELEVENLABS_API_KEY` | `ELEVENLABS_API_KEY_STANDBY` | tts-proxy (legacy and routed), stt-proxy |

**Owner action:** after rotating the leaked keys, create a second key in the same OpenRouter account and in the same
ElevenLabs account, and save them as the `_STANDBY` secrets (Supabase → Edge Functions → Secrets). Give the OpenRouter
standby its own credit limit so one runaway key cannot drain both. Without a standby set, everything behaves as before.

A per-isolate circuit breaker tries a slot last for 2 minutes after 3 failover-worthy failures in a row, so a dead primary
stops adding its timeout to every request. It never drops a slot.

## 2. Second provider (LLM)

`RELIABILITY_CONFIG.llmFallbacks` lists OpenAI-compatible endpoints tried after every OpenRouter key by the **backend jobs**
(not llm-proxy). It is **empty**: privacy policy §6 allows only providers that neither keep nor train on prompts, so the owner
must pick a vendor with a zero-retention agreement first (owner decision). Entry: `{ name, baseUrl, secret, models: { writer, judge, research? } }`.
OpenRouter itself already falls back across upstream model providers; the fallback list covers the OpenRouter account
being down or out of credit. TTS/STT: the owner keeps ElevenLabs only; the standby key is the fallback, and the app's
on-device voice is the free last resort.

## 3. Events and alerts

- `provider_events`: one row per failover, final failure or recovery (provider, slot, function, status). Never a key, a user or a prompt.
- `ops_alerts`: de-duplicated owner alerts (one open row per `dedupe_key`, `seen_count` bumps while open).
  - A 401 or 402 from any provider raises `provider:<provider>:<slot>:<status>` at once (critical when no key is left).
  - The health smoke raises `health:<check>` and resolves it when the check passes again; a healthy key check resolves that key's provider alerts.
- **Owner notification:** set the secret `OPS_ALERT_WEBHOOK_URL` to any URL that accepts a JSON POST (a Slack incoming
  webhook works as-is: the body has `text`). Each new alert is posted once. Okiri HQ can list open `ops_alerts`.

## 4. Hourly health smoke

Cron `ops-health-smoke` (:11 every hour) calls the `health_smoke` function with the cron secret. No generation and no spend:
- OpenRouter `GET /api/v1/key` per key: answers, and `limit_remaining` ≥ $2 (`openRouterMinCreditUsd`).
- ElevenLabs `GET /v1/user/subscription` per key: characters left ≥ 50,000 (a key without `user_read` is noted, not failed).
- `remote-config` answers 200.
- `ops_health_snapshot()`: runs still open after 90 min (crashed), runs that errored in the last hour, failed cron jobs,
  provider calls that failed on every key (> 20/h), and LLM calls reserved but never settled since the previous run
  (`llm_ledger.settled_calls`, new in 0037) — the 9 Dec pattern where OpenRouter 402s after the budget reservation.

Results: `health_checks` (14 days). Manual run: `POST /functions/v1/health_smoke?wait=1` with `x-okiri-cron-secret`.

## 5. Drills (before launch)

1. Set `OPENROUTER_API_KEY` to a revoked key with a valid standby: llm-proxy and a `news_ingest?wait=1` still answer; a
   `provider:openrouter:primary:401` alert opens; the next smoke marks `openrouter_key_primary` failing.
2. Same for `ELEVENLABS_API_KEY` with tts-proxy.
3. Point both OpenRouter secrets at a zero-credit key and run `pack_pregen?wait=1`: its stats show `failedByReason: {"llm_error:402": …}`, and the next smoke fails `llm_settle` (reserved, never settled) and both key checks.
4. Kill a run mid-flight: `runs_open` fails after 90 minutes.
Each drill ends by restoring the secret and checking that the alerts resolve on the next smoke.

## 6. Not done here

- Supadata standby (its 429 is the account's daily cap: a second key on the same account does not help).
- Key-expiry warnings: OpenRouter and ElevenLabs keys do not expire; the Apple client secret is generated per call.
- Supabase point-in-time recovery: a dashboard setting (owner, paid add-on).
