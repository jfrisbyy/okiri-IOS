# marketing/ideas: scout, idea board, backlog, auto-fill, taste model, trial-Reels plan

Plan: `docs/marketing-automation-plan.md` sections 9-11. The daily run is the `social-ideas` skill
(`.claude/skills/social-ideas/SKILL.md`). Constants are in `config/pipeline.json` → `ideas`.
Nothing here is language-specific: every language comes from `languages/<code>.json`.

```
ideas/
  run.mjs          CLI: evening | scout | pitch | board | fastlane | cutoff | import-picks | perf | prune | status | serve | export-pending
  pipeline.mjs     the steps, all through the store
  scouts/          one adapter per source (mock in dry-run, read-only HTTP or local files live)
    viral (incl. English-source), news (app backend), discover (app backend), dubs, sports (incl. English calls),
    pronunciation (LLM-proposed), frequency (list + cursor), calendar (data/calendar/<lang>.json), comments (state/comments/<lang>.jsonl)
  llm.mjs          pitch + the two-review language check; adapters mock | file | anthropic
  prompts/         pitch.md, review.md, pronunciation-traps.md
  card.mjs         idea cards: expiry, rights, promotable, sensitivity, validation
  taste.mjs        the editorial taste model (AdaGrad logistic regression, explainable)
  trials.mjs       trial-Reels variants per idea + variant stats
  board.mjs        the static swipe page
  server.mjs       the tiny local picks endpoint
  store.mjs        storage interface: FileStore (state/ideas, committed) and MemoryStore (tests)
  schema.mjs       checks payloads against ../contracts/*.schema.json
  data/            language-neutral catalogues (dubs, sports) and per-language calendars / frequency lists
  test/            node --test (npm run test:ideas)
```

## Modes
- **dry-run (default):** every scout returns deterministic mock finds with English placeholders, every HTTP call throws, the LLM is mocked, and state goes to `out/ideas-dry-run/state` (gitignored), so mock cards never reach committed state.
- **live (`--live`):** scouts make read-only GETs (Dailymotion search, the app backend's news and discover endpoints) and read local files. Pitches come from the `file` adapter (the agent session writes them) or `anthropic`. State goes to `state/ideas/` (committed). Nothing in this package posts anywhere or spends money except the optional `anthropic` adapter.

## Rules it enforces
- Target-language text only from the pitcher, and only after two independent passing reviews (or reused from a script already covered by a `REVIEW.md`). Code and templates hold English only.
- Board: about 3× tomorrow's slots per curated language (TikTok videos, ramping 3 → 6 for new accounts), at most 40% of one type.
- Expiry: news 48 h from publish, trends 72 h (or the event), evergreen never.
- Auto-fill at the cutoff: picked first, then starred, then top evergreen low-risk; news and sensitive never; autopilot languages take evergreen low-risk only; ~30% spares.
- Promotable only with original audio and a low-risk rights tier (no third-party audio, no copyrighted music).

## Env vars (live only, all optional until used)
`OKIRI_NEWS_SEARCH_URL` / `OKIRI_NEWS_SEARCH_TOKEN`, `OKIRI_DISCOVER_URL` / `OKIRI_DISCOVER_TOKEN`, `OKIRI_IDEAS_PICKS_TOKEN` (local endpoint), `ANTHROPIC_API_KEY` (anthropic adapter only).
