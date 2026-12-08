# Okiri social video pipeline

This folder makes the short vertical videos that the per-language accounts post: @okirifr first, more later. Each video shows real French: a viral clip, a news story, a song or a film line. A tap opens the key phrase, and one narrator explains how people actually say it. The owner only approves batches, using the review queue.

```
marketing/
  src/                 Remotion template (one template for all six types)
    SocialVideo.jsx      layers: media → credits → overlays → captions → cards → brand → end card
    components/          Media (frame/cover, Ken Burns), Captions (FR+EN, narrator subs),
                         Tap (fingertip + ripple), Card (expands from the tapped line), Overlays
    theme.js             colours (#FF6A1A accent on #0D0D0F), type sizes, TikTok/Reels safe zone
  engine/              the shared engine, one script per step
    transcribe.py        2  word-level transcript (faster-whisper large-v3) of a clip or a voice take
    prep_media.py        1b normalise clips/images (crop, 1080 wide, 30 fps, H.264/AAC), freeze frames
    align.py             6b script text ← recogniser timings for the narration take
    build_spec.py        7a beats + anchors → absolute spec.json
    render.mjs           7b Remotion render, 1080×1920, 30 fps, H.264 + AAC
    check.sh             QA frame sheet with the safe zone drawn in
    contact_sheet.sh     batch contact sheet, 3 frames per video
    queue.py             9  review queue (json + html beside the videos)
    run.sh               steps 1b → 9 for one script
  content/<lang>/<nn-type>/
    script.json          the authored video: sources (with URL, credit, licence), voice lines, beats, events
    REVIEW.md            the accuracy pass: every French line and claim, with its source and verdict
  languages/<lang>.json  per-language account settings: handle, voice, narration language per type
```

How to make a video, and the tone rules, are in the Claude Code skills:
- `.claude/skills/social-engine/SKILL.md`, shared by all types
- `.claude/skills/social-{viral,news,story,phrase,song,understand}/SKILL.md`, one per type

## Quick start

```bash
cd marketing && npm install          # remotion 4.0.250, react 18.3.1, @fontsource/inter
python3 -m pip install faster-whisper yt-dlp
export DOWNLOADS=/abs/scratch/downloads OUT=/abs/scratch/social-examples WORKROOT=/abs/scratch/render
engine/run.sh content/fr/01-viral/script.json /abs/scratch/voice/01-viral.mp3 01-viral
```

- Rendering uses the local headless Chromium (`/opt/pw-browsers/...`, or set `REMOTION_BROWSER`).
- A 30 s video takes about 2.5 min on 4 cores.
- `npx remotion studio src/index.jsx` previews the template. Pass a `spec.json` as props.

## Rules that are not negotiable
- **French is never invented.** On-screen French comes from the clip's audio, a real lyric, a real quote, or our own narration. Our own narration must pass the accuracy check written in `REVIEW.md`.
- **News** shows the outlet and the article's publish date, never the date we fetched it. The narration paraphrases the article and never copies it.
- **Songs** show at most two lyric lines.
- **No mascot.** No AI likeness of a real person. Story and News use real images of the real subject, with credits. Generated visuals are only for subjects that are not real, as in the phrase type.
- **Nothing heavy goes in git.** Downloads, renders and voice takes live outside the repo; see `.gitignore`.

## Licence note
Remotion is free for individuals and for companies of up to 3 people. Larger companies need a Remotion company licence. Check this before the team grows.
