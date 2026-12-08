---
name: social-engage
description: Daily engagement digest for Okiri's per-language social accounts. For each account it finds 15-25 posts by other accounts (owner-pasted TikTok/Instagram links, Instagram Graph API hashtag search within the 30-hashtags-per-7-days budget, and the Scout's finds), skips possible minors, sensitive, political and pile-on posts, drafts 3 funny brand-voice comments per post, checks them (no links or promo, no claims about competitors, never mocking the poster, no reused lines, platform length caps, two independent language reviews for target-language lines), puts them on the review page for the owner to post BY HAND, records picks, edits, posted and skipped marks, and trains the taste models. Use it after the evening Scout, when the owner pastes links, when decisions arrive, or to edit the brand voice.
---

# Okiri engagement digest

Code: `marketing/engage/` (map in `marketing/engage/README.md`). Plan: `docs/marketing-automation-plan.md` §14. Constants: `marketing/config/pipeline.json` → `engage`. Brand voice: `marketing/config/voice/_default.json` and `<lang>.json` (DRAFT until the owner approves). Contracts: `marketing/contracts/engage.md`.

All commands run from `marketing/`. Without `--live` everything is a dry run (Instagram fixture, mock drafts, mock reviews, no network, state in `out/engage-dry-run/`). Real runs add `--live` and write committed state to `marketing/state/engage/`.

## Hard rules
- **A person posts every comment.** Never write code that posts, comments, likes or follows; never automate a browser; never use an unofficial TikTok or Instagram API; never scrape TikTok search or open post pages from code. Instagram's API cannot comment on other accounts' media, TikTok has no comment API, and bot activity gets new accounts banned.
- **Discovery only through:** owner-pasted links (`state/engage/links/<lang>.txt`), the Instagram Graph API hashtag search (`ig_hashtag_search`, `top_media`, `recent_media`; the budget in `engage/budget.mjs` is never bypassed), and what the Scout already found (`marketing/ideas` state).
- **Never write target-language text yourself in code or config.** It comes only from drafts you write in `drafts.json`, and every target-language line passes **two independent reviews** (two separate subagents, or the live checks reviewers). English-only lines skip that step. When unsure, skip.
- Skip posts by people who may be under 18, sensitive or tragic topics, politics, and anything where a comment would pile on a person. When unsure, skip.

## Daily (after the evening Scout, about `engage.schedule.digest_at`)
1. `node engage/run.mjs gather --live` (add `--lang fr`). Read the summary per account: candidates, safe, the quota per category, skip counts, and each source's note (`instagram: not configured` means the token or `accounts.instagram.ig_user_id` is missing; no call was made).
2. `node engage/run.mjs export-pending --live` writes `out/engage/llm/targets.json`.
3. **Draft.** For each target write `out/engage/llm/drafts.json`: `{"<target id>": {"options": [{"text", "lang": "en"|"target"|"mixed", "style", "gloss_en", "review_note"}], "skip": null}}` or `{"skip": "why"}`, following `engage/prompts/draft.md` and the account's voice file. 3 options, each a different angle, under the platform cap (TikTok 150). Do not copy the example bank. Skip anything you would not want the brand on.
4. **Review target-language options, twice, independently.** Spawn two reviewer subagents; each gets only the options whose `lang` is not `en` (id = `<target id>~o<n>`, in draft order), their glosses and the language's `standard`, and writes `out/engage/llm/review-<name>.json`: `{"reviewer": "<name>", "verdicts": {"<option id>": {"verdict": "pass"|"fail", "notes": ""}}}`. Then use `--reviews file`. (With `ANTHROPIC_API_KEY` and `OKIRI_JUDGE_MODE=live`, the default `bridge` adapter runs the checks package's live reviewers instead.)
5. `node engage/run.mjs draft --live [--reviews file]` → `out/engage/digest-<day>.json` and `engage-<day>.html`. Report per account: targets (15–25), `short_by`, dropped options with their reasons (they tell the owner how the voice should change).
6. The morning review page shows the section per account (`node review/run.mjs build … --live` picks up the digest; `serve` adds `/engage/<day>` and `POST /engage`). Tell the owner, e.g. "French: 20 posts to comment on, ~10–15 min".

## Owner-pasted links
`node engage/run.mjs paste fr https://www.tiktok.com/@user/video/123 "complains the owl guilt-tripped them"` (optional `--category meme`). The note is all the drafter sees: the code never opens the link. Pasted links go first in the next digest.

## Decisions (whenever they arrive)
- The page posts to `/engage` on the review server; the download fallback is `node engage/run.mjs import-decisions <file> --live`. Resending is harmless.
- Posted lines join `engage/history-<lang>` (never offered again, exact or near-duplicate). Picks, edits and skips train `engage/taste-targets` and `engage/taste-options` (same model as the idea board, own weights). An edit that breaks a rule is recorded with a warning.

## Attribution
`node engage/run.mjs attribution <file> --live` with `contracts/engage-attribution.schema.json` records. The daily analytics step calls the hook (`collectAttribution`), which reads `analytics/engage-attribution/<day>` docs; until analytics writes them it reports "not connected".

## Brand voice
Edit `config/voice/<lang>.json` (persona, per-category guidance, examples, banned phrases, emoji). It is validated against `contracts/engage-voice.schema.json` on every run. Keep `status: "draft"` until the owner signs it off. Examples are style references, never posted as they are (the checker refuses copies).

## Housekeeping and tests
- `node engage/run.mjs prune --live` daily, then `status --live`. Commit `marketing/state/engage/`.
- Tests: `npm run test:engage` (no network, no paid calls). The whole day in dry-run: `npm run daily -- --fast` (stages `engage`, `engage:decisions`, `engage:attribution`).
