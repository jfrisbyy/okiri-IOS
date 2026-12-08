---
name: social-checks
description: Quality gates, trial-Reel variants and photo carousels for Okiri's per-language social items. Runs every gate an item's type needs (two independent language reviews, two-source facts, sensitive topics with a never-auto list, rights tier and promotable flag, technical QA, duplicates, the rubric judge against the golden set) and writes a pass/fail report with reasons; derives 2-3 trial-Reel variants from a produced video; builds 5-7 slide carousels in the template v2 look; runs the monthly deep audit and format retirement. Use it after Studio makes an item, before anything reaches the review page or the publisher, and for the monthly audit or the weekly format review.
---

# Okiri social checks, variants and carousels

Code: `marketing/checks/` (gates, audit, retirement) and `marketing/variants/` (variants, carousels). Constants: `marketing/config/pipeline.json` → `checks` and `variants`. Contracts: `marketing/contracts/checks.md`. Load `social-engine` first when you also make or render the video.

Nothing here posts, spends or calls a paid API by default. Judges run in **mock** mode (offline stand-ins, never publishable). Live judges are Claude through the official `anthropic` package, with the key from the env var named in `checks.judges.key_env`; switch with `OKIRI_JUDGE_MODE=live` or `--mode live`. No ElevenLabs or Higgsfield generation happens in this skill: a variant that needs a new spoken line lists it in `needs_voice`, and the voice step of `social-engine` makes one take for that line only.

## 1. Check an item

```bash
cd marketing
python3 -I checks/cli.py check content/fr/04-phrase/script.json --workdir $WORKROOT/fr-04-phrase --video $OUT/04-phrase.mp4
python3 -I checks/cli.py check <deck.json> --slides out/slide_01.jpg ...     # a carousel
python3 -I checks/cli.py check <item.json>                                    # any descriptor (pin, Short, variant)
```
- `--pre-render` checks a script before rendering (file, loudness and frame checks are skipped and said so).
- `--json report.json` writes the full report (`contracts/check-report.schema.json`). Every run appends a compact row to `state/checks/reports.log.jsonl`; passing items leave a fingerprint for the duplicate gate. `--no-record` skips both (dry runs, experiments).
- Exit code 1 = the item failed. Read the reasons; fix the item or drop it. Never edit a gate to make an item pass.

**What the report means for the next step:**
- `publishable`: the publisher may post it. It needs `status: pass` and two **live** reviews that agree.
- `owner_review_required`: a news item or a never-auto topic (death, tragedy, politics, crime, war, violence). The owner approves it one by one; it is never auto-filled or auto-posted.
- `promotable` and `rights_tier`: only `original` or `licensed` items of a type that is not organic-only (song, news, dub, sports are organic-only) can be boosted. Music is the main blocker: see `docs/social-verification-and-promotion.md`.
- Warnings never fail an item. The review page shows them.

## 2. The gates, per type
Each type lists its gates in `checks.content_types` (viral both directions, news, story, series, rhyme, phrase, song, understand, dub, sports, pronunciation, carousel, pin, short).

| Gate | Fails when | Notes |
|---|---|---|
| language | the two reviews do not both pass, or disagree | Reviewer A (`checks/prompts/language_review_a.md`) marks every target-language line against the author's REVIEW.md. Reviewer B (`language_review_b.md`) reads cold and never sees REVIEW.md or A. On-screen text not traced to the narration, the clip or REVIEW.md is listed as a warning. The language name, handle and standard come from `languages/<code>.json`. |
| facts | a claim has fewer than 2 independent sources (2 different sites) | news, story, sports. Claims come from `claims[]`/`facts[]`, and for news from `article.facts_used` plus `article.corroboration[fact]` for the second source. |
| sensitivity | a blocked topic | Never-auto topics pass but set `owner_review_required`. Keywords are English, on English fields; per-language terms go in `languages/<code>.json` → `sensitive_terms` only after review. Live mode adds the classifier prompt. |
| rights | a source has no URL, licence or generator record, or no credit | Tiers `original < licensed < clip_commentary < copyrighted_music` (same names as the idea board). The item takes its riskiest source; carousels and Shorts inherit the parent's type. |
| pacing | AI-tell phrases (the "That's not X, that's Y" template, "Plot twist:", "Imagine…" openers, explained puns, a character agreeing then adding a fact); the point later than 3 s (short) / 10 s (long-form); a dialogue run over 8 s without new information; a measured take under 145 wpm (narrator) / 130 (characters); a visual hold over 4 s (short) / 5 s (long-form); a series or rhyme without a current editor pass that cut ≥ 20 % | Rules: `social-engine` → "Writing and pacing" and "Editor pass"; thresholds `checks.pacing`; `checks/gates/pacing.py`. Runs on the script before the voice (estimated timings) and on the takes and spec after. Softer misses (signposts like "Here's the twist", a run over 6 s, under 160 / 145 wpm, a hold over 3 s, a callback, a bed turned off) warn. |
| technical | file, size, codec, fps, duration (type range and spec), loudness (−14 LUFS ±1.5, true peak ≤ −1), black or flat sampled frames, text boxes outside the safe zones (from the render spec), captions out of sync, taps outside their caption | Softness (upscaling over 2× / 3×) only warns. Carousels: 5–7 slides, 1080×1350 or 1080×1920, JPEG/WebP ≤ 20 MB, element boxes inside the slide's safe area. Pins: 2:3, ≥ 1000 px wide. |
| duplicates | the same clip range or the same taught phrase, same language and format, within `clip_days` / `phrase_days` | An idea's variants, carousel and pin share a `group` and never count against each other. |
| rubric | mean < `pass_mean` or any criterion < `pass_min` | hook, clarity, accuracy, pacing, 1–5, against `checks/golden/<lang>.json`. A language without its own golden set uses other languages' examples of the type as structure references. |
| type | the type's own rules | rhyme: a cited public-domain text (never from memory), performed verbatim and in order by our own voice, a literal gloss per line, the meaning and an origin fact, a sung melody public domain with our own arrangement, a sensitive origin → owner review; song ≤ 2 lyric lines; news shows outlet and publish date and is ≤ 48 h old; understand hides the key line's subtitle until the reveal; credits on the end card for third-party material; pins within Pinterest limits and linking to `okiri.app`. |
| parent | a Short's parent did not pass | Shorts inherit language, facts, rights and sensitivity from the parent's report. |

## 3. Trial-Reel variants
From one produced video, 2–3 variants that each change one or two axes; they reuse the narration take.

```bash
python3 -I variants/cli.py derive content/fr/01-viral/script.json --out $OUT/variants/fr-01-viral \
  [--trial idea-entry.json]       # the production order's trial plan (variant_id, dims, changes)
python3 -I variants/cli.py build $OUT/variants/fr-01-viral/<id> --parent-workdir $WORKROOT/fr-01-viral \
  --out-workdir $WORKROOT/<id> [--take hook.mp3 --take-words hook.words.json] [--render $OUT/<id>.mp4]
```
- Axes (values match `ideas.trial.dimensions`): hook `cold_open` (opens on the clip's key line) · `question` / `bold_claim` (another hook line) · cut `fast` (tighter shots, same build_spec) · format `card_first` (opens on the key card; never for understand) · `carousel` · ending `loop` (no end card, returns to the first frame; credits move to `caption_credits` for the post caption) · `question` (the end card asks a comment question). `split_screen` is skipped: template v2 has no split layout.
- New lines (alternative hooks, the ending question) come from the copy sidecar `content/<lang>/<nn-type>/variants.json`, written with `variants/prompts/variant_copy.md`. Never write them into code. Without the sidecar, those axes are skipped and said so.
- Build links the parent workdir and runs `engine/build_spec.py` unchanged. A new spoken line needs its own take, aligned with `engine/align.py`; build appends it to the parent take.
- Then check every variant (`checks/cli.py check $WORKROOT/<id>/item.json`) like any item. Post with its `variant_id` so performance reaches the idea board.

## 4. Carousels
```bash
python3 -I variants/cli.py carousel content/fr/04-phrase/script.json --out $OUT/carousels    # one deck per size
node variants/carousel/render.mjs $OUT/carousels/<deck>.json $OUT/carousels/<deck> [$WORKROOT/<id>]
python3 -I checks/cli.py check $OUT/carousels/<deck>.json --slides $OUT/carousels/<deck>/slide_*.jpg
```
- Every slide line is copied from the parent script: hook, key line and gloss, swap, cards, kinetic examples, reveal, end card, handle. A script with fewer than 5 such moments gets no carousel (understand usually).
- The renderer uses the v2 components (`src/theme.js`, `Card.Marked`, `Doodle`), fully drawn. The layout boxes in the deck are what renders and what the technical gate checks.
- Look at a contact sheet before handing them on: `ffmpeg -i slide_%02d.jpg -vf "scale=360:-1,tile=4x2" -frames:v 1 sheet.jpg`.

## 5. Monthly deep audit (first Monday of the month)
```bash
python3 -I checks/cli.py audit 2026-11 [--lang fr] --mode live --apply --md $OUT/audit-2026-11.md
```
- Samples up to 20 published pieces per language from `state/publisher/published.log.jsonl` (or passing reports before the publisher runs), seeded by month, and re-checks them in depth: more frames, deep judges, sources re-fetched where a fetcher exists.
- A miss is a published piece that fails now. `--apply` tightens the numeric gate behind it, within the bounds in `checks.audit.tightening` (`state/checks/overrides.json`). Language, fact, sensitivity and rights misses go to the owner in the report: a prompt or an intake rule needs work, and the missed lines belong in the golden set.

## 6. Format retirement (weekly, after analytics)
`python3 -I checks/cli.py retire` reads `analytics/format_weekly` rows (`contracts/format-weekly.schema.json`) and updates `state/checks/formats.json`. A format scoring under 0.6 of the median format for 2 weeks goes on probation; after 4 weeks and 12+ posts it is retired; after 42 days it comes back as `retest` (trial Reels only). Protected formats and the minimum number of active formats are in `checks.retirement`. The idea board reads the status.

## 7. Tests
```bash
cd marketing
python3 -m unittest discover -s checks/tests -t . && python3 -m unittest discover -s variants/tests -t .
node --test variants/tests/carousel.test.mjs          # RENDER_SMOKE=1 also renders real JPEGs
```
Tests use French content plus a Spanish test config (`checks/tests/fixtures/languages/es.json`), scripted judges, an in-memory store and tiny ffmpeg-made media. They never call an API.

## Rules
- Marketing stays separate from the app: nothing here feeds the app's lessons or feed.
- No target-language text in code, prompts or templates. It comes from reviewed scripts and passes the language gate.
- Re-seed the golden set only from owner-approved items: `python3 -I checks/cli.py golden-seed <lang>` (whole content folder) or `checks.golden.add` for one approved item.

## Integration notes
- Put the post caption in the check item (`caption`: title, text, alt, hashtags) so both reviewers see it; the publisher sends captions as given.
- Mock runs (the default) write to `out/checks-dry-run/state`, never to the committed `state/`; set `OKIRI_STATE_DIR` to choose another folder.
- The whole day across packages, in dry-run: `npm run daily -- --fast` (see `docs/marketing-pipeline-runbook.md`).
