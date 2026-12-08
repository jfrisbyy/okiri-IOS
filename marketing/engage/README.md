# marketing/engage: the engagement digest

Each day, per language account, 15–25 posts by **other** accounts on TikTok and Instagram, each with up to 3 drafted
comments in the account's brand voice, for the owner to post **by hand**. Plan: `docs/marketing-automation-plan.md`
§14. Daily run: `.claude/skills/social-engage/SKILL.md`. Constants: `config/pipeline.json` → `engage`. Brand voice:
`config/voice/<lang>.json` (DRAFT, owner-editable). Contracts: `contracts/engage.md`.

**A person posts every comment.** There is no posting code here and there must never be: Instagram's API cannot
comment on other accounts' media, TikTok has no API for commenting on others' videos, and posting through browser
bots or unofficial APIs breaks both platforms' terms and gets new accounts banned. No browser automation, no
unofficial TikTok/Instagram APIs, no scraping of TikTok search.

```
engage/
  run.mjs          CLI: digest | gather | export-pending | draft | page | import-decisions | paste | attribution | status | prune
  pipeline.mjs     gather -> draft -> digest -> decisions -> history + taste -> attribution, all through the store
  sources/         pasted (owner links, state/engage/links/<lang>.txt) · instagram (official Graph API hashtag search,
                   dry-run fixture) · scout (the ideas package's finds; off-platform clips become TikTok search leads)
  budget.mjs       30 unique Instagram hashtags per rolling 7 days per account (minus a spare), enforced on every query
  picker.mjs       safety skips (possible minors, sensitive/tragic, political, pile-ons), categories, mix quota, ranking
  llm.mjs          drafter: mock | file (the session writes drafts.json from prompts/draft.md) | anthropic (ideas adapter)
  checker.mjs      the comment rules (links, promo, competitor claims, mocking the poster, reuse, length, ...)
  langcheck.mjs    two independent language reviews for target-language lines (checks bridge, or reviewer files)
  learn.mjs        taste models (ideas/taste.mjs): targets and options, from picks, edits, skips and attribution
  voice.mjs        loads config/voice/_default.json + <lang>.json and validates them
  page.mjs         the review page's "Comments to post by hand" section, and the same section on its own page
  fixtures/        instagram.json: dry-run hashtag media (English captions, example.invalid links)
  test/            node --test (npm run test:engage)
```

## Modes
- **dry-run (default):** Instagram reads the fixture (through the hashtag budget), the pasted source makes two mock
  links if the file is missing, the drafter is mocked (English only), language reviews use the checks package in
  mock mode, every HTTP call throws, and state goes to `out/engage-dry-run/state`.
- **live (`--live`):** Instagram calls only `ig_hashtag_search` and `/<hashtag-id>/top_media|recent_media`, read-only,
  and only when `OKIRI_IG_GRAPH_TOKEN` and `languages/<code>.json` → `accounts.instagram.ig_user_id` are set. Drafts
  come from the `file` adapter (the session) or `anthropic`; target-language options need two **live** reviews.
  State goes to `state/engage/` (committed).

## The day
1. `gather`: sources → picker. Owner-pasted links first, then the category mix (`engage.mix`), Scout leads capped,
   plus a reserve. Skipped: possible minors (when unsure, skip), sensitive or tragic topics, politics, pile-ons
   (keywords or a ratio'd post), posts with nothing to judge, posts older than 72 h, posts already targeted.
2. `draft`: 3 options per post in the persona → the checker → two language reviews for target-language lines →
   the digest (`out/engage/digest-<day>.json`, `engage-<day>.html`). A post whose options all fail is replaced from
   the reserve.
3. The owner, on the review page (or `engage-<day>.html`): tap an option, edit it, Copy, Open in TikTok/Instagram,
   post it in the app, tap Posted; or Skip. About 10–15 minutes.
4. Decisions (`POST /engage` on the review server, or `import-decisions`): posted lines join the comment history
   (no-reuse), and picks, edits and skips train the taste models.
5. Attribution: when analytics can credit profile visits or follows to a comment, `attribution <file>` (or the hook
   in the daily analytics step) trains the models. Not connected yet.

## Env vars (live only)
`OKIRI_IG_GRAPH_TOKEN` (Instagram Graph API token for the business account; read-only hashtag search, no comment
permission is needed or used); `ANTHROPIC_API_KEY` + `OKIRI_JUDGE_MODE=live` for live reviewers or the anthropic drafter.
