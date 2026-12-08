Committed state of marketing/publish and marketing/analytics (live runs only; dry runs write to out/publish-dry-run/state).
Store names (marketing/ideas/store.mjs interface, rooted at marketing/state):
- `publisher/queue.jsonl` publish requests (contracts/publish-request.schema.json)
- `publisher/posts.jsonl` one compact record per post (no media, no caption body); pruned after publish.retention_days.posts
- `publisher/published.log.jsonl` append-only, contracts/published-item.schema.json (checks/audit.py reads it)
- `publisher/accounts.json` paused / active per <lang>/<platform>
- `guard/kill.json` the kill switch; `guard/alerts.log.jsonl` (contracts/guard-alert.schema.json); `guard/deliveries.log.jsonl`, `guard/comments.log.jsonl` (pruned)
- `comments/<lang>.jsonl` viewer questions for the ideas package (contracts/comment-question.schema.json)
- `analytics/post_metrics.jsonl` latest metrics per post; `analytics/format_weekly.log.jsonl` (contracts/format-weekly.schema.json)
- `analytics/winners.json`, `analytics/trial_capacity.json`, `analytics/best_times.json`, `analytics/promotion/<week>.json`
- `analytics/funnel/<week>.json` written later by the app's analytics; `analytics/reports/` the Monday report and monthly one-pager
`node publish/run.mjs prune --live` keeps it small.
