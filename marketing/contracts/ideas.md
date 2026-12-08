# Contracts owned by marketing/ideas

| File | Written by | Read by |
|---|---|---|
| `idea-card.schema.json` | ideas | Studio (inside the production order), checks |
| `production-order.schema.json` | ideas, at the cutoff and on fast-lane picks | Studio, variants (trial plan), publisher |
| `picks.schema.json` | the board page / local endpoint | ideas |
| `post-performance.schema.json` | publisher / analytics | ideas (taste model, trial stats) |
| `comment-question.schema.json` | listener / publisher | ideas (comments scout) |

Where things live:
- Production orders: `marketing/state/ideas/orders/<day>.json` (live runs, committed) and a copy in `marketing/out/ideas/production-order-<day>.json`. Dry-run orders (mode `dry-run`, mock cards) live only under `marketing/out/ideas-dry-run/`.
- Comment questions: `marketing/state/comments/<lang>.jsonl`.
- Shared names: rights tiers are `original < licensed < clip_commentary < copyrighted_music` (config `ideas.rights.tiers`); trial axes and values are config `ideas.trial.dimensions`.

Storage: ideas keeps its state behind the async store interface in `marketing/ideas/store.mjs` (keyed collections, single docs, append-only logs); `FileStore` writes JSONL/JSON under `marketing/state/ideas/`, so a Supabase adapter with the same methods can replace it.
