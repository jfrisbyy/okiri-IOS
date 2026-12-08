---
name: social-series
description: Make an Okiri long-form series episode (4–10 min, faceless, vertical) for a per-language account, as an explainer ("Why French is like that": a language origin told with funny dialogue between countries and people) or a story ("History in French": a true story with a cliffhanger, in parts). Covers the script with chapters, a cast of ElevenLabs voices speaking their own languages with subtitles, a language beat with a tapped card every 45–60 s, the "5 phrases" recap, real archival images for real people, generic AI scenes, the CC0 music bed, the Remotion "Series" render, the TikTok part files, the 60–90 s trial-Reel cut and the contact sheet. Load social-engine first.
---

# Okiri long-form series

Plan: `docs/marketing-automation-plan.md` §12 (owner decisions: faceless; one explainer and one story format).
Pilots: `marketing/content/fr/series/01-quatre-vingts/` (explainer) and `02-haiti-part1/` (story). Code:
`engine/series_spec.py`, `engine/series_run.sh`, `engine/series_cut.mjs`, `src/Series.jsx`, `engine/music.py`.

## The look
- **Vertical 1080×1920**, one render serves YouTube (full episode), TikTok (parts) and Reels (trial cut).
- **Series banner**: a persistent red/orange band under the app tabs (y 220–338) with the series name and the
  episode title; the current chapter as a chip under it. Part files add a `PART n/m` chip.
- **Visual panel**: full-bleed stills that change every 2–4 s (each line's visuals share its time; a long slot is
  re-framed with a new Ken Burns move; cuts within a still, a 0.25 s crossfade between stills). Portraits of real
  people are `"fit": "framed"`: shown whole in a paper frame over a dark backdrop. Stills are pre-cropped and
  pre-scaled by `series_spec.py prep`, so the render uses no blur filters (renders are long).
- **Big centred captions**: narrator subtitles word by word (target language in the accent colour); a
  character's line as a big caption in their language with English under it and a coloured speaker tag
  (`FRANCE · FR`, `KREYÒL`, `FR · dramatized`).
- **Language beat every 45–60 s**: a character line carries `key`; a card (`cards[]`, `after: <take>`) opens from
  the tapped word with rows and notes. Check the printed beat times after `build`.
- **Chalk diagrams** (`fx[]`: `scribble`, `number`, `kinetic`) anchored to narration words, e.g. « 4 × 20 + 10 + 7 ».
- **Chapters**: a title card on each chapter change (not on the cold open); one whoosh per chapter at most, never
  closer than 15 s.
- **Recap**: "5 phrases from this episode/story" fills in as the narrator reads them.
- **End card** with credits; the full credit list goes in the YouTube description.
- **Music**: CC0 bed per format (`assets/music/beds.json`: `series_explainer`, `series_story`), ducked ~24 dB
  under every voice. Never copyrighted music.

## Script (`content/<lang>/series/<nn-slug>/script.json`)
- `cast`: one entry per speaker with `voice_id` (from `creative_list_voices` only), `lang` (`en`, `fr`, `ht`…),
  `color`, `langTag`. Personified countries are fine for comedy; a generic character ("A planter") is labelled
  dramatized. **Never** put invented words in a real person's mouth: real people speak only through real quotes
  (two sources) or not at all.
- `chapters`, then `takes`: one take = one ElevenLabs generation = a run of narrator lines or one character line.
  Each line has `text`, optional `en` (subtitle for non-English lines), `key` (the tapped phrase) and `v` (visual
  ids; a line without `v` continues the previous list).
- `cards`, `fx`, `recap`, `endcard`, `parts` (`end_after` + `cliff` text, 2–3 parts), `trial` (take ranges for a
  60–90 s cut), `visuals` (file, kind `archival` | `generated`, author, licence, url, `fit`, `focus`).
- Narration: English with French in « » for explainers and story-time; no English inside « ».

## Steps
1. **Facts** (two sources each, read in this session; say which ones could not be reached) and **French** (every
   line, card and recap item) in `REVIEW.md`, then a second cold pass as a native-level teacher, **before any
   voice credit**. Any other language (e.g. Haitian Creole) keeps lines minimal and well attested (proverbs,
   documented texts), with a ⚠ in `REVIEW.md` until a native reviewer confirms; the ⚠ keeps the item blocked.
2. **Voices**: `python3 -I engine/series_spec.py voice-plan <script>` lists each take, voice and character count
   (= credits on `eleven_v4`). Create one flow per episode and call `creative_generate_speech` once per take with
   `generations_count: 1`; **never retry a paid call**. Poll several sessions at once
   (`creative_get_flow_run_status` takes up to 20) and download each `media[].url` into the scratchpad.
   Budget: about 3–3.5k credits per 4–5 minute episode.
3. **Time the takes**: transcribe each take once (one model load for all: `faster-whisper base`), then
   `series_spec.py import-take <script> <work> <take> <mp3> <transcript.json>`. Words the recogniser misses
   (numbers become digits, other languages) are spread over the voiced audio (`repair_timing`).
4. **Visuals**: real people and places from Wikimedia Commons (licence and author from the API, shown on the
   panel); generic scenes from Higgsfield (no real person's likeness, no readable text; at most ~15 a pilot pair).
   Downloads stay under `$DOWNLOADS/series/`, never in git. The Commons API rate-limits this egress (429): fetch
   slowly, in the background, honouring Retry-After.
5. **Render**: `DOWNLOADS=… OUT=… WORKROOT=… engine/series_run.sh <script> <nn-series-…>` → prep, build (prints
   duration, panels, beat times, parts and trial length), render, finish, cuts, check sheet. Then a contact sheet:
   `engine/contact_sheet.sh $OUT/series-contact-sheet.png "$OUT/08-series-explainer.mp4@…" …`.
6. **Look and fix once**: `engine/stills.mjs <work> <dir> t…` at the hook, a tap/card, a framed portrait, the
   recap and each part end.
7. **Check**: `python3 -I checks/cli.py check <script> --video <mp4> --workdir <work>`; story episodes on
   death, slavery, war or violence are always `owner_review_required`.

## Rules
- Faceless: no host, no mascot, no AI likeness of a real person.
- Two-source facts, hedged where historians disagree ("according to tradition", "historians still debate").
- No invented French: every French line passes the language gate and the independent native-level review.
- One take per segment, no retries; record credits spent in the report.
