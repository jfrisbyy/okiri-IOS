# marketing/analytics: metrics, winners, format performance, promotion, reports

Plan: `docs/marketing-automation-plan.md` §3 (weekly), §4 (monthly), §5 (analytics map), §11 (trial Reels as the
format lab). Constants: `config/pipeline.json` → `analytics`. Same store, adapter and modes as `publish/`.

```
analytics/
  run.mjs        CLI: daily | collect | winners | route | capacity | best-times | perf | formats | promote | weekly | monthly
  collect.mjs    per-post metrics from Upload-Post (cached bulk endpoint, then live reads by request id, rate-limited)
  metrics.mjs    normalise fields, join with posts (idea, type, hook variant, language), score vs the account median
  winners.mjs    per-idea trial winners and their routes; Shorts candidates; routing winners to the grid and TikTok
  tuning.mjs     trial Reels per day (10 -> 35) and best posting hours per account
  formats.mjs    weekly rows per format (checks/retire.py reads them) and the post-performance file (ideas reads it)
  promotion.mjs  promotion proposals: only promotable posts, music restriction, platform minimums, budget
  report.mjs     the Monday report and the monthly one-pager (Markdown + HTML)
  test/          node --test (npm run test:publish)
```

## Score
A post's score is its weighted rates (completion 0.4, shares 0.25, saves 0.2, follows 0.15 per view) over the
median of the same language and platform in the last 28 days; 1.0 = median. Missing rates (Instagram has no
completion rate) are left out, not counted as zero. Posts under 200 views are not scored yet.

## Winners (trial Reels → grid / TikTok / Shorts / promotion)
An idea is decided once every variant is at least 24 h old with 300+ views. The best variant wins only if it beats
the runner-up by 10 %; then routes by its score: ≥ 1.15 the Instagram grid, ≥ 1.1 TikTok, ≥ 1.2 Shorts, ≥ 1.3 and
promotable → promotion. `route` re-queues the winning trial Reel's publish request (same checked item, same owner
approval) for the grid and TikTok. Shorts candidates (≤ 2 per account per day) are winners and main-feed posts with
score ≥ 1.2 whose first post was 1–2 days ago; the Shorts package cuts and checks them, the publisher re-checks the age.

## Feedback to other packages
- `analytics/format_weekly` rows → `checks/retire.py` (format retirement).
- `perf` → `out/.../perf/post-performance-<day>.json` → `node ideas/run.mjs perf <file>` (taste model, trial stats).
- `analytics/winners` → the Shorts package; `analytics/trial_capacity` and `analytics/best_times` → the publisher.

## Promotion proposals
Only promotable posts (check report, rights tier, not song/news/dub/sports, music original / none / Commercial Music
Library / Sound Collection; Instagram Reels ≤ 90 s and never shared to Facebook; TikTok videos only; live posts on
active accounts) that beat their account median. Top 3 per account, 3 accounts at most, within $15/day; Instagram
Boost and TikTok Promote at $3/day each (Meta's floor is $1/day; TikTok Promote's practical floor about $3/day).
A Spark Ads ad group needs more than $20/day, so it is only suggested as an alternate-week option. The owner
approves every spend; nothing here spends.

## Funnel
App Store page views, installs, sign-ups, trials and paid users arrive later from the app's analytics as store docs
`analytics/funnel/<week>` (`contracts/funnel-weekly.schema.json`). Until then the report says "Not connected yet".
