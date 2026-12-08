Committed state of marketing/ideas (live runs only; dry runs write to out/ideas-dry-run/).
- `ideas.jsonl` the idea pool and backlog (one card per line, contracts/idea-card.schema.json)
- `finds.jsonl` finds waiting for a pitch or reviews
- `seen.jsonl` de-duplication keys of rejected, expired and dropped ideas
- `taste.json` the taste model; `trial-stats.json` trial-variant stats; `perf-baseline.json`
- `boards/<day>.json`, `orders/<day>.json` (contracts/production-order.schema.json)
- `picks.log.jsonl`, `performance.log.jsonl` append-only
`node ideas/run.mjs prune --live` keeps it small (retention in config ideas.backlog).
