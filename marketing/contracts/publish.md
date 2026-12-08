# Contracts owned by marketing/publish and marketing/analytics

| File | Written by | Read by |
|---|---|---|
| `publish-request.schema.json` | review page (approvals), Shorts, pins, analytics routing | publisher (`publish/run.mjs enqueue`, store `publisher/queue`) |
| `published-item.schema.json` (owned by checks) | publisher, when a post is confirmed live | checks (`checks/audit.py`) |
| `guard-alert.schema.json` | guard | review page, Monday report, trial capacity |
| `comment-question.schema.json` (owned by ideas) | guard (comments with a question) | ideas (comments scout) |
| `post-performance.schema.json` (owned by ideas) | analytics (`analytics/run.mjs perf`) | ideas (`ideas/run.mjs perf`) |
| `format-weekly.schema.json` (owned by checks) | analytics (`formats`, `weekly`) | checks (`checks/retire.py`) |
| `winners.schema.json` | analytics (`winners`) | Shorts package, analytics routing, promotion, ideas, Monday report |
| `promotion-proposals.schema.json` | analytics (`promote`, `weekly`) | Monday report, review page (owner approves spend) |
| `funnel-weekly.schema.json` | the app's analytics (later) | Monday report, monthly one-pager, promotion (cost per install) |

Shared names: platforms `tiktok instagram instagram_trial youtube_shorts pinterest`; account key `<lang>/<platform>`;
post id `<item_id>~<platform>` (also the Upload-Post `external_id`); Upload-Post profile `okiri-<lang>` unless
`languages/<code>.json` `publish.profile` says otherwise; rights tiers and promotable rules from config `checks.rights`.

Inputs the publisher trusts from other packages: the check report's `publishable`, `owner_review_required`,
`promotable` and `rights_tier` (copied into the request's `report`), and the production order's trial
`variant_id`/`dims` (copied into the request). Captions are reviewed target-language text that comes with the
item; the publisher never writes, translates or cuts them.

Store: the async interface of `marketing/ideas/store.mjs` rooted at `marketing/state` (live) or
`out/publish-dry-run/state` (dry-run); names are listed in `state/publisher/README.md`.
