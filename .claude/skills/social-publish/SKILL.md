---
name: social-publish
description: Publisher, Guard and Analytics for Okiri's per-language social accounts. It schedules approved items to TikTok (videos and photo carousels), Instagram (Reels, trial Reels, carousels), YouTube Shorts and Pinterest through Upload-Post at each account's best times, within the daily caps, with the AI and brand-organic flags and idempotency keys; runs the guard (webhooks, takedowns, copyright claims, expired logins, "this is wrong" comment spikes, kill switch); pulls post analytics, picks trial-Reel winners for the grid, TikTok, Shorts and promotion, writes the Monday report with promotion proposals and the monthly strategy one-pager. Use it after the owner approves a batch, for the daily analytics run, on a guard alert, on Mondays and at month end.
---

# Okiri publisher, guard and analytics

Code: `marketing/publish/` and `marketing/analytics/` (maps in their `README.md`). Plan:
`docs/marketing-automation-plan.md` §1–5, §10–11. Vendor: `docs/social-posting-services.md` (Upload-Post).
Promotion rules: `docs/social-verification-and-promotion.md`. Constants: `marketing/config/pipeline.json` →
`publish` and `analytics`. Contracts: `marketing/contracts/publish.md`.

All commands run from `marketing/`. Without `--live` everything is a dry run: a fake Upload-Post API in memory,
no network, state in `out/publish-dry-run/`. Real runs add `--live` (needs `UPLOAD_POST_API_KEY`) and write
committed state to `marketing/state/`.

## Hard rules
- **Never post without the owner's approval** (stage 1). Stage 2 (`publish.approval.stage: 2`, only after three
  weeks of stage 1 show the checks miss almost nothing) lets `approved_by: "auto"` items post, never items with
  `owner_review_required` (news, deaths, politics …).
- Only `publishable: true` check reports post; mock-judge reports and dry-run orders never post live.
- **Never spend money.** Promotion is proposals only; the owner approves and pays on the web.
- **Never write or edit target-language text.** Captions come with the checked item (reviewed twice); the publisher
  never writes, translates or cuts them. A caption that is too long is an error to send back to the Studio.
- The music restriction is absolute: song, news, dub and sports items, licensed music and unknown music are never
  proposed for promotion.
- A paused account stays paused until its cause is fixed. Do not resume a takedown or copyright pause without
  telling the owner what happened.
- Marketing never feeds the app's lessons or feed.

## One-time setup (owner + you)
1. Owner: create the accounts, warm them up by hand, sign up to Upload-Post (Basic), add the API key and webhook
   secret through the secure forms (env `UPLOAD_POST_API_KEY`, `UPLOAD_POST_WEBHOOK_SECRET`).
2. `node publish/run.mjs profiles --live` creates `okiri-<lang>` per language and prints a connect link per
   profile (48 h). The owner opens each in a browser logged in to that language's accounts. Pinterest is not in
   Upload-Post's connect links: the owner connects it in the Upload-Post dashboard, then puts the board id in
   `languages/<code>.json` → `publish.pinterest_board_id`.
3. Record each account's start date in `languages/<code>.json` → `accounts.<platform>.started_on` (TikTok ramps
   3 → 6 videos a day over the first 14 days).
4. Deploy the webhook (`node publish/run.mjs serve --live` behind HTTPS, or port `handleWebhook` to a Supabase
   edge function) and register it in Upload-Post for `upload_completed`, `social_account_reauth_required`,
   `social_account_disconnected`, `social_account_connected` (and `comment_received` if enabled).
5. Smoke test: one request per account with `"privacy_level": "SELF_ONLY"` (TikTok) and one trial Reel; check the
   caption, the AI label and the cover in the apps; then normal requests.

## Daily: after the owner approves the batch (about 07:00)
1. The review page writes publish requests (`contracts/publish-request.schema.json`): one per item per platform,
   with the check report fields, `approved_by: "owner"`, the media URLs, the reviewed caption, `music` and
   `duration_s`. Trial variants carry `variant_id` and `dims` from the production order.
2. `node publish/run.mjs enqueue <requests.json> --live`
3. `node publish/run.mjs schedule --live` (today in `publish.schedule.timezone`; `--day` to choose). Read the
   summary: `scheduled` (with times), `deferred` (over a cap: they wait for tomorrow), `held` (waiting for approval
   or a paused account), `blocked` (with the reason: fix and re-enqueue), `errors` (also alerted).
4. Tell the owner in one line, e.g. "Scheduled 31 posts across fr/es: 12 TikTok, 4 Reels, 10 trial Reels, 5 pins;
   3 deferred (caps)".
5. Later in the day (or rely on the webhook): `node publish/run.mjs sync --live` and
   `node publish/run.mjs comments --live`.
6. **In-app official items** (`publish/official.mjs`; contract `backend/migrations/0023_official_items.sql`): when a
   YouTube post whose request carries `official: {in_app: true, title, level, topics}` is confirmed live, the
   publisher writes it to the app through `rpc/upsert_official_item` (live: `OKIRI_SUPABASE_URL` and
   `OKIRI_SUPABASE_SERVICE_ROLE_KEY`; dry-run: the store log `publisher/official`). Only types in
   `publish.official.in_app_types` (rhyme today) are written automatically; a takedown re-writes the row as
   withdrawn; `node publish/run.mjs official <post_id> --live` retries one after an `official_item_failed` alert.

## Daily: analytics (evening, before the idea board)
1. `node analytics/run.mjs daily --live`: collects metrics, decides trial winners, routes winners to the grid and
   TikTok (new queue entries for tomorrow), updates trial-Reel capacity (10 → 35) and best posting times, writes
   the post-performance file.
2. Feed the ideas package: `node ideas/run.mjs perf <the perf file from step 1> --live`.
3. The Shorts package reads `state/analytics/winners.json` → `shorts` (at most 2 per account, 1–2 days after the
   parent) and hands back youtube_shorts publish requests with `parent_published_at`.

## When an alert arrives
- Alerts are in `state/guard/alerts.log.jsonl` and `ALERTS.md` (or the owner's notifier). `node publish/run.mjs
  status --live` shows paused accounts and the kill switch.
- **Expired login / disconnected:** send the owner the account's connect link (`profiles`); the account resumes
  itself when Upload-Post reports it reconnected.
- **Takedown / copyright claim:** find the item (post id = `<item_id>~<platform>`), tell the owner what was claimed
  and the item's rights tier; resume only after the owner decides (`resume <lang> <platform>`). If the item's
  rights tier was wrong, the checks need tightening: say so.
- **Comment spike:** read the comments, check the item's `REVIEW.md`. If the content is wrong, tell the owner and
  propose deleting the post; the account stays paused until then.
- **Something is going badly wrong across accounts:** `node publish/run.mjs kill on "<reason>" --live
  --cancel-scheduled`. `kill off` once fixed.
- A takedown or claim seen elsewhere (an email): `node publish/run.mjs incident takedown|copyright <post id> "<what>" --live`.

## Mondays
1. `node analytics/run.mjs weekly --live` (last full ISO week) writes `state/analytics/reports/weekly-<week>.md`
   and `.html`, the format rows for `checks/retire.py`, and the promotion proposals.
2. Publish the HTML as a private page and give the owner the link with a three-line summary: best account and type,
   the promotion proposals with their total per day, anything paused.
3. The owner approves spends; record what they approved (status `approved` in
   `state/analytics/promotion/<week>.json`) and remind them to pay on the web.

## Month end
`node analytics/run.mjs monthly --live` writes the one-pager (`monthly-<YYYY-MM>.md/.html`): what grew, what didn't,
cost per install by channel (once the app's funnel docs exist), recommendations. Publish it as a private page.

## Housekeeping
`node publish/run.mjs prune --live` weekly keeps the committed state small. Commit `marketing/state/` changes
after each live run (the lead commits; never commit secrets).
