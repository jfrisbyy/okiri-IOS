Committed state of marketing/engage (live runs only; dry runs write to out/engage-dry-run/).
- `links/<lang>.txt` owner-pasted links, one `<url> | <English note>` per line (`node engage/run.mjs paste ...`)
- `engage/targets/<day>.json` the picker's targets; `engage/digests/<day>.json` the digest (contracts/engage-digest.schema.json)
- `engage/decisions-<day>.json` the owner's picks, edits, posted and skipped marks
- `engage/history-<lang>.log.jsonl` comments the owner posted (the no-reuse check reads it)
- `engage/hashtag-queries-<lang>.log.jsonl` every Instagram hashtag query (the 30-per-7-days budget); `engage/hashtag-ids.json`
- `engage/seen.jsonl` posts already targeted or skipped; `engage/taste-targets.json`, `engage/taste-options.json` the taste models
- `engage/decisions.log.jsonl`, `engage/attribution.log.jsonl`, `engage/attr-baseline.json`
`node engage/run.mjs prune --live` keeps it small (retention in config engage.retention).
