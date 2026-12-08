---
name: social-ideas
description: Daily idea run for Okiri's per-language social accounts. It scouts material per language (viral clips incl. English-source, news, discover stories, film dubs, sports moments incl. English calls, pronunciation traps, the frequency-list backlog, holidays, comment questions), pitches idea cards that pass two independent language reviews, builds the evening swipe board, imports the owner's picks, auto-fills from the backlog at the cutoff, runs the midday fast lane, writes the production order with the trial-Reels plan for the Studio, and trains the taste model from picks and post performance. Use it for the evening board, the cutoff, the fast lane, or when post analytics arrive.
---

# Okiri daily ideas

Code: `marketing/ideas/` (map in `marketing/ideas/README.md`). Plan: `docs/marketing-automation-plan.md` §9–11. Constants: `marketing/config/pipeline.json` → `ideas` (times in `schedule`, owner's time zone in `schedule.timezone`). Contracts: `marketing/contracts/ideas.md`.

All commands run from `marketing/`. Without `--live` everything is a dry run (mock data, no network, state in `out/ideas-dry-run/`): use that to try things. Real runs add `--live` and write committed state to `marketing/state/ideas/`.

## Hard rules
- **Never write target-language text yourself in code, config or templates.** It comes only from pitches you write in `pitches.json` following `ideas/prompts/pitch.md`, and each pitch needs **two independent reviews** (two separate subagents, each given only `ideas/prompts/review.md` and the pitch; neither sees the other). Any fail drops the idea. When unsure, skip.
- Nothing here posts or spends. The board, the order and the trial plan only hand work to the Studio, the checks and the publisher.
- News and sensitive ideas are never auto-filled. Only the owner picks them.
- Marketing never feeds the app's lessons or feed.

## Evening (about `schedule.board_at`)
1. `node ideas/run.mjs scout --live` (add `--lang fr` to limit). Read the summary: `errors` lists scouts that failed (a missing env var, a refused host); the others still ran.
2. `node ideas/run.mjs export-pending --live` writes `out/ideas/llm/finds.json`.
3. **Pitch.** For each find, write an entry in `out/ideas/llm/pitches.json`: `{"<find id>": {"teaching_moment", "hook_line", "summary_en", "sensitivity": [...]}}` or `{"skip": "why"}`, following `ideas/prompts/pitch.md`, the engine skill's steps 3–4 and the type skill. Look at the source first when it is a clip. For pronunciation traps, first write `out/ideas/llm/traps.json` from `prompts/pronunciation-traps.md`, re-run step 1 with `--scouts pronunciation`, then pitch.
4. **Review, twice, independently.** Spawn two reviewer subagents. Each gets the pitches and `prompts/review.md` and writes `out/ideas/llm/review-<name>.json`: `{"reviewer": "<name>", "verdicts": {"<find id>": {"verdict": "pass"|"fail", "notes": ""}}}`.
5. `node ideas/run.mjs pitch --live` turns passed pitches into cards (failed ones are remembered so they are not scouted again; unreviewed ones stay pending).
6. `node ideas/run.mjs board --live` writes `out/ideas/board-<tomorrow>.html` with about 3× tomorrow's slots per curated language.
7. Give the owner the board: publish the HTML as a private page (or `node ideas/run.mjs serve --live` on a machine the phone can reach, then `/board/<day>#token=…`). Tell them the count, e.g. "Board for tomorrow: 18 ideas for 6 French slots".
   - The page sends picks to `board.picks_endpoint` (override with `?endpoint=` on the page URL). If nothing can receive them, the owner taps **Download file** or copies the JSON from the page.

## Picks (whenever they arrive, before the cutoff)
- `node ideas/run.mjs import-picks <picks-file> --live` (or `-` for stdin). Each post, star and skip trains the taste model. Resending is harmless.

## Cutoff (about `schedule.cutoff_at`)
- `node ideas/run.mjs cutoff --live` writes `state/ideas/orders/<tomorrow>.json` (and a copy in `out/ideas/`). Order per language: picked ideas, then (if short) starred backlog ideas, then the top evergreen low-risk ones; plus ~30% spares; autopilot languages get evergreen low-risk ideas only. Each of the first `trial.ideas_per_day` ideas carries 2–3 trial-Reel variants for Instagram (hook, cut, format, ending: loop vs question), sharing one narration track.
- Report `short_by` when a language could not fill its slots: the backlog is thin, so the next scout should widen.
- Hand the order to the Studio (`social-engine` and the type skills): produce in rank order, spares last. Variant B/C hooks are written from `hook_brief` and go through the two reviews too.

## Midday fast lane (about `schedule.fastlane_at`)
- `node ideas/run.mjs fastlane --live` scouts news, viral and comments, then builds `board-<today>-fast.html` with same-day news and trends only. Repeat the pitch and two-review steps for new finds before the board step. Picks posted from it go straight into today's order (lane `fast`, revision bumped).

## Performance (when analytics arrive)
- `node ideas/run.mjs perf <file> --live` with `contracts/post-performance.schema.json` records. Main posts train the taste model (each rate is ranked against the language's recent posts); `instagram_trial` records with a `variant_id` update the trial stats, so winning hooks and endings become the next control. Each post is learned once.

## Housekeeping
- `node ideas/run.mjs prune --live` daily, then `status --live`. The lead commits `marketing/state/ideas/`.
- Tests: `npm run test:ideas` (no network, no paid calls).

## A new language
Add `languages/<code>.json` (the Studio needs it anyway). Optional `ideas` block: `"mode": "curated" | "autopilot"`, `"news_queries": [...]` (reviewed target-language search terms), and `"accounts": {"tiktok": {"started_on": "YYYY-MM-DD"}}` for the new-account ramp. Optional data: `ideas/data/calendar/<code>.json`, `ideas/data/frequency/<code>.json`, `ideas/data/rhymes/<code>.json` (the Rhymes & tales backlog: the language's own rhymes, songs, fables, proverbs and tales, each with a public-domain source checked by hand; the `rhymes` scout pitches only `source.verified` items, two a day, and carries their sensitivity flags; skill `social-rhyme`). To curate it on the board, add the code to `ideas.curation.curated_languages`.
