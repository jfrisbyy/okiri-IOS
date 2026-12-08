# Contracts owned by marketing/checks and marketing/variants

| File | Written by | Read by |
|---|---|---|
| `check-item.schema.json` | Studio, variants, pins, Shorts | checks |
| `check-report.schema.json` | checks (`checks/run.py`) | review page, publisher, ideas, audit |
| `variant.schema.json` | variants (`variants/derive.py`) | Studio, checks, publisher, ideas |
| `carousel-deck.schema.json` | variants (`variants/carousel.py`) | `variants/carousel/render.mjs`, checks, publisher, site, pins |
| `format-weekly.schema.json` | analytics | checks (`checks/retire.py`) |
| `format-status.schema.json` | checks (`checks/retire.py`) | ideas, mix tuning, Monday report |
| `published-item.schema.json` | publisher | checks (`checks/audit.py`) |

Inputs from other packages: the production order's `entry.trial` (ideas, `production-order.schema.json`) is the variant plan (`variants/derive.py plan_from_order`).

Shared names, same as `ideas.md`: rights tiers `original < licensed < clip_commentary < copyrighted_music`; trial axes and values from config `ideas.trial.dimensions` (variants supports hook `cold_open | question | bold_claim`, cut `fast`, format `card_first | carousel`, ending `loop | question`; `split_screen` is skipped: template v2 has no split layout). Content types: `viral news story series rhyme phrase song understand dub sports pronunciation carousel pin short`. Gates: `language facts sensitivity rights pacing technical duplicates rubric type parent` (pacing: `checks/gates/pacing.py`, thresholds `checks.pacing`).

Publishing rules the report encodes:
- Publish only `publishable: true` items. Mock-judge reports are never publishable.
- `owner_review_required: true`: never auto-approved, auto-filled or auto-posted (news, deaths, tragedy, politics, crime, war, violence).
- Promote only `promotable: true` items.

State (`checks/store.py`, a Python twin of the ideas store's file layout, so one Supabase adapter can serve both):

| Store name | File | Kind |
|---|---|---|
| `checks/reports` | `state/checks/reports.log.jsonl` | append-only, one compact report row per run |
| `checks/fingerprints` | `state/checks/fingerprints.log.jsonl` | append-only, clips and phrase keys of passing items (duplicate gate) |
| `checks/overrides` | `state/checks/overrides.json` | audit tightenings merged over config `checks` |
| `checks/formats` | `state/checks/formats.json` | format status (retirement) |
| `checks/audits/<YYYY-MM>` | `state/checks/audits/<YYYY-MM>.json` | monthly audit result |
| `analytics/format_weekly` | `state/analytics/format_weekly.log.jsonl` | read only |
| `publisher/published` | `state/publisher/published.log.jsonl` | read only |

Logs are pruned with `Store.prune` (fingerprints older than the longest duplicate window are no longer needed).

Integration rules (added by the integration pass):
- **Captions are checked with the item.** A check item may carry `caption` ({title, text, alt, hashtags}); both language reviewers see it (texts `post:<field>`). The publisher never writes or checks captions, so whoever writes publish requests (the review page) puts the caption into the check item first. A type without its own language gate (a Short) gets one when the item carries a caption or extra texts.
- **Listed claims are always fact-checked.** A type that is not fact-based (e.g. an English-source viral clip) still runs the facts gate when its script lists `facts[]` / `claims[]`.
- **Mock runs never write committed state.** With mock judges and no `OKIRI_STATE_DIR`, `run_checks` reads committed state but writes to `out/checks-dry-run/state` (`store.DryRunStore`). `OKIRI_LANGUAGES_DIR` overrides the languages folder (the dry-run day adds fixture languages with it).
- Per-language linter input: `languages/<code>.json` → `checks.allowed_doubled_words` (correct doubled words for the offline structure linter); nothing language-specific stays in code.
