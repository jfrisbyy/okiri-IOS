# marketing/publish: Publisher and Guard

Plan: `docs/marketing-automation-plan.md` §1 (Publisher, Guard), §2 (daily cycle), §10 (volumes). Vendor:
Upload-Post (`docs/social-posting-services.md` §3.1). Promotion rules: `docs/social-verification-and-promotion.md`.
The daily run is the `social-publish` skill. Constants: `config/pipeline.json` → `publish`. Nothing here is
language-specific: every account comes from `languages/<code>.json`.

```
publish/
  run.mjs         CLI: enqueue | schedule | sync | status | kill | pause | resume | incident | comments | profiles | serve | prune
  uploadpost.mjs  the Upload-Post adapter: request builders (pure), client, live + dry-run transports, MockUploadPost
  publisher.mjs   queue -> gates -> caps -> slots -> scheduled jobs; status sync; profiles + connect links
  caps.mjs        caps per platform per account per day (+ TikTok new-account ramp, trial-Reel capacity, rolling limits)
  planner.mjs     slots at each account's best times, even spread for pins and trial Reels, staggered across accounts
  guard.mjs       webhook handler, incidents (pause + alert), comment-spike detector, kill switch
  official.mjs    in-app official items: a live YouTube post of an in-app type (rhyme) -> rpc/upsert_official_item
                  (contract backend/migrations/0023_official_items.sql; dry-run logs publisher/official; takedown -> withdrawn)
  accounts.mjs    account pause/resume and the kill switch state
  notify.mjs      alert notifier (file by default; webhook URL from an env var in live mode)
  server.mjs      the webhook as a tiny node:http server
  context.mjs     config + languages + store + clock + client in one object
  test/           node --test (npm run test:publish)
```

## Modes
- **dry-run (default):** the transport is an in-memory fake of the Upload-Post API (`MockUploadPost`): it honours
  idempotency keys, scheduled jobs, cancel, status, profiles, connect links, analytics and comments, and nothing
  leaves the machine. State goes to `out/publish-dry-run/state` (gitignored), so dry-run posts never reach
  committed state. The fake lives per process, so `sync` in a later dry-run process cannot see earlier jobs.
- **live (`--live`):** needs `UPLOAD_POST_API_KEY`. State goes to `state/` (committed). Live never posts a
  mock-judge report or an item from a dry-run production order.

## Language config (optional `publish` block in `languages/<code>.json`)
```json
"accounts": { "tiktok": { "started_on": "YYYY-MM-DD" }, "instagram": { "started_on": "YYYY-MM-DD" } },
"publish": { "profile": "okiri-xx", "timezone": "America/New_York", "pinterest_board_id": "<board id>",
             "platforms": ["tiktok", "instagram", "instagram_trial", "youtube_shorts", "pinterest"] },
"guard": { "wrong_terms": [] }
```
Defaults: profile `okiri-<code>`, the config time zone, all five platforms. `guard.wrong_terms` are target-language
"this is wrong" phrases for the comment-spike detector; add them only after the two-review language check.

## What a post gets (Upload-Post fields)
| Platform | Endpoint | Fields we set |
|---|---|---|
| TikTok video | `/api/upload` | `tiktok_title` (caption), `privacy_level` PUBLIC_TO_EVERYONE, `post_mode` DIRECT_POST, `is_aigc`, `brand_organic_toggle`, `disclose_commercial` |
| TikTok photo carousel | `/api/upload_photos` | `photos[]`, `tiktok_title` (≤ 90), `tiktok_description`, `auto_add_music=false`, `photo_cover_index` |
| Instagram Reel | `/api/upload` | `media_type` REELS, `share_mode` CUSTOM, `share_to_feed`, `is_ai_generated`, `instagram_description` |
| Instagram trial Reel | `/api/upload` | `media_type` REELS, `share_mode` TRIAL_REELS_DONT_SHARE_TO_FOLLOWERS (config), `is_ai_generated` |
| Instagram carousel | `/api/upload_photos` | `media_type` IMAGE, `is_ai_generated`, `instagram_alt_text` |
| YouTube Short | `/api/upload` | `youtube_title`, `youtube_description`, `privacyStatus`, `containsSyntheticMedia`, `categoryId` 27, `selfDeclaredMadeForKids=false` |
| Pinterest pin | `/api/upload_photos` | `pinterest_board_id`, `pinterest_title`, `pinterest_description`, `pinterest_link`, `pinterest_alt_text` |

Every post: `user=<profile>`, `external_id=<post id>`, `scheduled_date` (the account's local wall time) + `timezone`,
and the `Idempotency-Key` header (`okiri-<hash(post id)>-<attempt>`; post id = `<item_id>~<platform>`), so a retry
after a timeout returns the same job instead of posting twice. Captions are never cut: too long is an error.

**Trial Reels:** Upload-Post exposes them (`share_mode`, videos only). We default to "don't share to followers" so
the analytics decide what reaches the grid (`analytics/winners.mjs` re-posts the winner as a normal Reel). The
alternative `TRIAL_REELS_SHARE_TO_FOLLOWERS_IF_LIKED` lets Instagram graduate it instead; switch in config.

## Caps (per account per day, `publish.platforms.<p>.kinds`)
TikTok 6 videos (new accounts 3 → 6 over 14 days from `accounts.tiktok.started_on`) + 2 carousels, ≤ 15 in all ·
Instagram 3 Reels + 1 carousel, trial Reels 10 → 35 from `analytics/trial_capacity`, ≤ 50 per rolling 24 h ·
Shorts 2, only 1–2 days after the parent · Pinterest 10, spread. Over-cap requests stay queued for the next day.

## Scheduling
Each account's best times (learned: `analytics/best_times`; else config) then an even grid over the window
(`schedule.window`, local time), a deterministic jitter (±7 min), 45 min between an account's main posts,
20 min between trial Reels, at least 4 min between different accounts on the same platform (relaxed to 1 min
only when a day is full), never sooner than 20 min from now.

## Guard webhook (spec)
`POST /webhooks/upload-post` (`node publish/run.mjs serve`; port and path in `publish.guard.server`). Register it
with `POST /api/uploadposts/users/notifications` (`webhook_url`, events below). Behind HTTPS in production, or
ported to a Supabase edge function (`handleWebhook({headers, rawBody}) -> {status, body}` is transport-free).

- **Auth:** `X-Upload-Post-Signature: sha256=<hex>` = HMAC-SHA256 over `<X-Upload-Post-Timestamp>.<raw body>` with
  the webhook secret; timestamps older than 300 s are rejected; constant-time compare; old and new secrets both
  accepted during rotation (`UPLOAD_POST_WEBHOOK_SECRET`, `UPLOAD_POST_WEBHOOK_SECRET_PREVIOUS`). Live mode
  without a secret answers 503. Bad signature 401, bad JSON 400, body > 256 KB 413.
- **Dedup:** `X-Upload-Post-Delivery` (same on every retry) is logged in `guard/deliveries`; a repeat answers 200.
- **Events:**

| Event | Action |
|---|---|
| `upload_completed` success | post → published (url, platform post id); one line in `publisher/published` (the audit reads it) |
| `upload_completed` failure | post → failed; error text classified: copyright / takedown → pause that account; login words → pause the login's accounts; else a warning only |
| `social_account_reauth_required`, `social_account_disconnected` | pause every account on that login (Instagram includes trial Reels), critical alert with the fix |
| `social_account_connected` | resume accounts paused for the login (never a takedown or claim pause) |
| `comment_received` (opt-in) | store the comment, questions to `state/comments/<lang>.jsonl`, run the spike check |
| `post_removed`, `copyright_claim` (our own signed events, e.g. a mail rule) | mark the post, pause the account, alert |

Answers are 2xx for everything handled or deliberately ignored, so Upload-Post does not retry them.

**Comment spike:** in the last 6 h of a post's comments, at least 3 "this is wrong" comments and at least 15 % of
them → a warning; 6 → pause the account and a critical alert. English patterns match `text_en` (or the text);
per-language terms come only from `languages/<code>.json` `guard.wrong_terms`. Comments arrive by webhook or by
`node publish/run.mjs comments` (polls posts of the last 48 h; Pinterest has no comments API).

**Kill switch:** `node publish/run.mjs kill on "<reason>" [--cancel-scheduled]` (store doc `guard/kill`), or the env
var `OKIRI_PUBLISH_KILL=1`. Nothing schedules while it is on; `--cancel-scheduled` also cancels every scheduled job
at Upload-Post. `kill off` lifts it. Accounts: `pause <lang> <platform|*> "<reason>"`, `resume <lang> <platform>`.

**Alerts** go to the store log `guard/alerts` (`contracts/guard-alert.schema.json`) and to the notifier:
`out/.../ALERTS.md` by default, or a POST to the URL in `OKIRI_ALERT_WEBHOOK_URL` (`guard.notifier.adapter: webhook`).

## Env vars (live only)
`UPLOAD_POST_API_KEY` · `UPLOAD_POST_WEBHOOK_SECRET` (+ `_PREVIOUS` during rotation) · `OKIRI_ALERT_WEBHOOK_URL`
(optional) · `OKIRI_PUBLISH_KILL` (kill switch). Never in code or config values.
