# Okiri social video pipeline

This folder makes the short vertical videos that the per-language accounts post: @okirifr first, more later. Each video shows real French: a viral clip, a news story, a song or a film line. A tap opens the key phrase, and one narrator explains how people actually say it. The owner only approves batches, using the review queue.

```
marketing/
  src/                 Remotion template v2 (one full-bleed template for all six types)
    SocialVideo.jsx      layers: footage → doodle overlays → captions (+ tap) → glass cards → header → end card
    components/          Media (full-bleed camera: shots, punch-ins, Ken Burns, framed photos, transitions),
                         Captions (big FR + EN, karaoke, narrator phrases), Tap (fingertip + ripple),
                         Card (dark-glass panel that expands from the tapped word),
                         Doodle (chalk strokes: circle, underline, strike, arrow, sparkles, frames, handwriting),
                         Overlays (header, hook, swap, scribble, kinetic, prompt, countdown, number, end card)
    theme.js             colours (#FF6A1A accent), fonts, safe zones, caption sizes, motion cadence
  engine/              the shared engine, one script per step
    transcribe.py        2  word-level transcript (faster-whisper large-v3) of a clip or a voice take
    prep_media.py        1b normalise clips/images (crop, 1280 px tall, 30 fps, H.264/AAC), freeze frames
    focus.py             1c face track per clip (OpenCV Haar), so the 9:16 crop follows the subject
    align.py             6b script text ← recogniser timings for the narration take
    build_spec.py        7a beats + anchors → absolute spec.json: shots, punch-ins, transitions, SFX
    render.mjs           7b Remotion render, 1080×1920, 30 fps, H.264 + AAC
    stills.mjs           QA: render single frames before a full render
    check.sh             QA frame sheet with the safe zones drawn in
    contact_sheet.sh     batch contact sheet, N frames per video
    queue.py             9  review queue (json + html beside the videos)
    run.sh               steps 1b → 9 for one script
  assets/sfx/          pop, whoosh, tick, and our own synthesised sting and riser cues (engine/sfx_synth.py);
                       small MP3s, sources in assets/CREDITS.md
  assets/music/        beds.json: the CC0 music beds (fetched by engine/music.py, never committed)
  engine/series_*.py   long-form series: spec + voice plan + take reuse for re-edits (series_spec.py), render
                       (series_run.sh), TikTok parts and trial cut (series_cut.mjs); composition src/Series.jsx
                       (skill: social-series). Also renders "Rhymes & tales" (skill: social-rhyme)
  review/              the owner's morning review page: produced items -> approvals -> publish requests
                       (review/run.mjs build|serve|import-approvals|requests; contracts/review-batch, approvals)
  content/<lang>/<nn-type>/
    script.json          the authored video: sources (with URL, credit, licence), voice lines, beats, events
    REVIEW.md            the accuracy pass: every French line and claim, with its source and verdict
  languages/<lang>.json  per-language account settings: handle, voice, narration language per type
  ideas/               scout, evening idea board, backlog + auto-fill, taste model, trial-Reels plan (ideas/README.md;
                       daily run: .claude/skills/social-ideas; contracts: contracts/ideas.md)
  publish/             Upload-Post publisher (caps, best-time slots, AI + brand flags, idempotency) and the guard
                       (webhooks, pauses, comment spikes, kill switch); official.mjs writes live YouTube posts of
                       in-app types (rhymes) to the app as official Okiri items (publish/README.md; skill: social-publish)
  analytics/           post metrics, trial winners -> grid / TikTok / Shorts / promotion, format performance,
                       promotion proposals, Monday report, monthly one-pager (analytics/README.md; contracts/publish.md)
  checks/ variants/    per-type quality gates (incl. the writing-and-pacing gate), trial-Reel variants, carousels,
                       monthly audit, format retirement (skill: social-checks; contracts/checks.md)
  site/ newsletter/    per-language website, pins, daily phrase email (skills: social-site, social-newsletter)
  engage/              engagement digest: posts by other accounts + 3 checked brand comments each, for the owner to
                       post BY HAND (no posting code); voice per account in config/voice/<lang>.json (DRAFT)
                       (engage/README.md; skill: social-engage; contracts/engage.md)
  pipeline/            daily.mjs: one full day across every package in dry-run, offline-guarded (npm run daily);
                       live days: docs/marketing-pipeline-runbook.md
  config/pipeline.json every constant, one section per package; contracts/ the shared file shapes
  state/               small committed JSON/JSONL state, so ephemeral sessions resume (dry runs write to out/)
```

How to make a video, and the tone rules, are in the Claude Code skills:
- `.claude/skills/social-engine/SKILL.md`, shared by all types
- `.claude/skills/social-{viral,news,story,phrase,song,understand,series,rhyme}/SKILL.md`, one per type
- Writing and pacing (every format): `social-engine` → "Writing and pacing" and "Editor pass", checked by
  `checks/gates/pacing.py`

## Quick start

```bash
cd marketing && npm install          # remotion 4.0.250, react 18.3.1, @fontsource/inter + caveat
python3 -m pip install faster-whisper yt-dlp "opencv-python-headless==4.11.0.86"   # OpenCV 5 dropped the Haar cascades
export DOWNLOADS=/abs/scratch/downloads OUT=/abs/scratch/social-examples WORKROOT=/abs/scratch/render
engine/run.sh content/fr/01-viral/script.json /abs/scratch/voice/01-viral.mp3 01-viral
```

- Rendering uses the local headless Chromium (`/opt/pw-browsers/...`, or set `REMOTION_BROWSER`).
- A 30 s video takes about 3 min on 4 cores.
- `node engine/stills.mjs <workdir> <outdir> 4.0 10.6 …` renders single frames, so you can check a layout before the full render.
- `npx remotion studio src/index.jsx` previews the template. Pass a `spec.json` as props.

## Two directions
- **Target-language source** (the default): real French material, explained.
- **English source → French adaptation** (`"source_language": "en"` in `script.json`, Viral and News): a line English speakers already know, shown in English. Then comes what a French speaker would actually say, revealed big in chalk, with why the word-for-word version sounds wrong. Example: `content/fr/07-viral-en/`.

Both directions use the same engine and the same accuracy review. In the adaptation direction, the French is ours, so every rendering and every claim goes in `REVIEW.md`.

## The look (template v2)
The full rules, with the reasons for them, are in `.claude/skills/social-engine/SKILL.md` → "Template v2 style rules". In short:
- **Full-bleed.** Footage fills 1080×1920 edge to edge. A virtual camera crops landscape sources to 9:16 and follows the face (`focus.py`), or a hand-set `focus` per segment. `fit: "framed"` puts a photo or a very low-res clip in a hand-drawn frame over a blurred copy of itself. There are no empty bands.
- **Something changes every 1.5–3 s:** a cut to another framing (wide / mid / tight), a punch-in on an emphasis word, a Ken Burns move on stills, or a whip, flash or zoom between footage segments. `build_spec.py` derives all of it from the beats and word timings and prints the longest hold.
- **The tap and the card sit over the footage.** The finger lands on the caption word, a chalk circle draws round it, and a dark-glass card expands from it. The footage keeps moving behind, darkened and blurred.
- **Chalk doodles in sync with the words:** circle, underline, strike-through, arrow, sparkles, frames, and handwritten phrases (`swap`, `scribble`, `number`, `kinetic`, chalk `countdown`). They are white, with the accent #FF6A1A on the key item.
- **Captions** are big, bold and centred in the lower-middle, with a dark stroke. The target language is the main line and English sits smaller beneath. Word-by-word highlighting where word times exist.
- **Safe zones** (`theme.safe`): nothing we write goes above y 220, below y 1490 or right of x 948 (the action column). The header (brand, title chip, source, credit) is small and stacked top-left.
- **Sound:** a quiet pop on taps and a tick on countdowns; a whoosh only on big moments (at most one per 15 s); a soft sting when a card opens and a riser on reveals (our own sounds, at most one cue per 8 s); a CC0 music bed always on, ducked ~24 dB under the voice, for news, story, phrase, the long-form series and rhymes, never for viral, song or understand (`engine/music.py`, `assets/music/beds.json`).

## Rules that are not negotiable
- **French is never invented.** On-screen French comes from the clip's audio, a real lyric, a real quote, or our own narration. Our own narration must pass the accuracy check written in `REVIEW.md`.
- **News** shows the outlet and the article's publish date, never the date we fetched it. The narration paraphrases the article and never copies it.
- **Songs** show at most two lyric lines.
- **No mascot.** No AI likeness of a real person. Story and News use real images of the real subject, with credits. Generated visuals are only for subjects that are not real, as in the phrase type.
- **Nothing heavy goes in git.** Downloads, renders, voice takes and music beds live outside the repo; see `.gitignore`. The only binaries in git are the small SFX in `assets/sfx/` (under 20 KB each).

## Licence note
Remotion is free for individuals and for companies of up to 3 people. Larger companies need a Remotion company licence. Check this before the team grows.
