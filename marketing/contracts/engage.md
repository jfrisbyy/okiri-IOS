# Contracts owned by marketing/engage

| File | Written by | Read by |
|---|---|---|
| `engage-voice.schema.json` | the owner (`config/voice/_default.json`, `config/voice/<lang>.json`) | engage (drafter prompt, checker banned phrases and example copies) |
| `engage-digest.schema.json` | engage (`out/engage/digest-<day>.json`, store doc `engage/digests/<day>`) | the review page's engagement section |
| `engage-decisions.schema.json` | the review page (POST `/engage`) or its download fallback | engage (decisions, comment history, taste models) |
| `engage-attribution.schema.json` | analytics, later (store docs `analytics/engage-attribution/<day>`), or a file | engage (taste models) |

Rules the shapes carry:
- There is no posting contract. Comments on other accounts' posts are posted by a person, from the account's app.
- `open_url` is the only link the owner taps; for Scout leads found off-platform it is a TikTok search link, never fetched by code.
- Owner-pasted links: `marketing/state/engage/links/<lang>.txt`, one `<url> | <English note>` per line.
- Comment history (no-reuse): store log `engage/history-<lang>` (posted lines only).
- Hashtag budget: store log `engage/hashtag-queries-<lang>` (one row per Graph API hashtag query).

Storage: the same async store interface as ideas (`marketing/ideas/store.mjs`); live state under `marketing/state/engage/`, dry runs under `marketing/out/engage-dry-run/state`.
