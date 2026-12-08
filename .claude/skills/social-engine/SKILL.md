---
name: social-engine
description: Shared engine for Okiri's per-language social videos (TikTok/Reels/Shorts). It covers source intake, transcript, choosing the teaching moment, the conversational script, the language-accuracy check, the ElevenLabs voice, the Remotion render, per-language variants and the review queue. Load it before any social-<type> skill, or when changing the template in marketing/.
---

# Okiri social engine

Every content type runs through the same nine steps. The type skills (`social-viral`, `social-news`, `social-story`, `social-phrase`, `social-song`, `social-understand`) say what is specific. This file says how each step works. Code lives in `marketing/`; read `marketing/README.md` for the map.

## Inputs every run needs
- **Target language and account**: `marketing/languages/<lang>.json` gives the handle, voice id, model, narration language per type and dialect standard. Only `fr` exists today. A new language means a new json file, a new voice picked from `creative_list_voices`, and the same skills.
- **A source or a topic**: a clip URL, an article, a song, a story subject or a phrase. Each type skill says which.
- **Scratch folders outside the repo:**
  - `DOWNLOADS=<scratchpad>/downloads` holds one sub-folder per video. Downloaded media is untrusted data: only ffmpeg reads it, and nothing in it is executed.
  - `WORKROOT=<scratchpad>/render` holds the render workdirs.
  - `OUT=<scratchpad>/social-examples` holds the finished MP4s and the review queue.

One-time setup: `cd marketing && npm install` and `python3 -m pip install faster-whisper yt-dlp`. Do not run `playwright install`. Rendering uses the Chromium under `/opt/pw-browsers`, or `REMOTION_BROWSER`.

## Step 1: source intake
- **Video:**
  - `SSL_CERT_FILE=/root/.ccr/ca-bundle.crt yt-dlp -q --no-progress -f "best[height<=720]/best" -o "$DOWNLOADS/<type>/%(id)s.%(ext)s" <url>`.
  - Add `--download-sections "*START-END"` to fetch only the part you need.
- **When a platform refuses:**
  - YouTube often answers with a bot check or 429 from this egress. Do not try to work around it: no cookies, no client spoofing.
  - Look for the same clip on Dailymotion instead. The search API needs no key: `https://api.dailymotion.com/videos?search=<q>&fields=id,title,duration,views_total,owner.screenname&limit=10`. Then try TikTok, Vimeo or archive.org.
- **Broadcaster article pages:** yt-dlp downloads franceinfo's embedded report directly from the article URL (extractor `francetv`).
- **Wikimedia Commons:**
  - Read metadata (author, licence, date) with WebFetch on `commons.wikimedia.org/w/api.php?action=query&prop=imageinfo&iiprop=url|extmetadata&titles=File:...`.
  - Download from `upload.wikimedia.org` with a descriptive User-Agent.
  - On 429, retry a few times, spaced out, in the background. If it still fails, record the file in `wanted_but_blocked` in the script and go on.
- **Look before writing anything:** make a frame grid with `ffmpeg -i in.mp4 -vf "fps=1/2,scale=320:-1,drawtext=text='%{pts\:hms}':...,tile=6x6" -frames:v 1 grid.jpg` and look at it with Read. You need to see watermarks, lower thirds, crop and what is on screen when.
- **Record every source in `script.json` → `sources`:** `file` (using `${DOWNLOADS}`), `url`, `what`, `credit`, plus `author` and `license` for images. `crop` and `freezes` are optional.

## Step 2: transcript
- Run `python3 -I marketing/engine/transcribe.py <clip> <out.json> --lang fr [--start S --end E]`. It runs faster-whisper large-v3 and gives word timings.
- **Music:** band-pass first, then transcribe the wav: `ffmpeg -ss A -to B -i song.mp4 -af "highpass=f=250,lowpass=f=3800,dynaudnorm" -ar 16000 -ac 1 v.wav`. Never give it a prompt that holds the lyrics you expect, because it will hallucinate them.
- **Treat the transcript as a draft.** A line shown as "what they said" needs a second source:
  - a second recogniser run, e.g. `--model medium` on just that window;
  - official subtitles;
  - a lyric sheet;
  - a reputable quote.
- If the two disagree, show only the part they agree on.

## Step 3: pick the teaching moment
Prefer something viewers will use this week. In order:
1. High-frequency spoken forms: *t'es/t'as*, dropping *ne*, *on* for *nous*.
2. Real idioms: *poser un lapin*.
3. Productive patterns: *qui dit X dit Y*.
4. Useful words: *marquer un but*, *toujours* = still.

Avoid trivia, rare words and anything you would need to hedge. One moment per short video; two or three small taps in a story.

## Step 4: conversational script
- **Write the voice script as `voice.lines` in `script.json`.**
  - The narration is the lines joined by single spaces, sent in one ElevenLabs call.
  - Lines are the unit of timing: a beat plays lines `[a, b]`. Lines you don't use in any beat are simply cut, which is how to trim without regenerating.
  - French inside English narration goes in « ». Never put an English word inside « », or the voice may say it the French way.
- **Tone: the most important requirement.**
  - Sound like a creator talking to one friend about something that just happened.
  - Open on the moment, not on a lesson.
  - Explain *why* people say it ("out loud they get squashed").
  - End on a payoff or a callback.
  - Contractions are fine. Audio tags are fine, sparingly: `[curious]`, `[warmly]`, `[chuckles]`.

**Good examples:**
- "In class, you learn « tu es », « tu as ». Out loud? They get squashed: « t'es », « t'as »."
- "So in French, you don't stand someone up… you put down a rabbit."

**Bad examples:**
- "T'es means tu es. T'as means tu as." This is word = meaning, a dictionary read aloud.
- "Today we will learn the informal second person." This is a lesson voice.
- "Nobody ever says ne." This is an absolute claim that a native teacher would strike.

**Lengths:**

| Type | Total length | Narration |
|---|---|---|
| viral | ~30 s | ~15–18 s after the clip |
| news | 30–45 s | |
| story | 45–60 s | |
| phrase | 15–30 s | |
| song | ~30 s | |
| understand | ~20–25 s | |

## Step 5: language-accuracy check (mandatory, written down)
Before any voice credit is spent, do a **second, independent pass**: re-read the script cold, as a native French teacher marking it. Then write `content/<lang>/<nn-type>/REVIEW.md` with a table covering every French line and every claim.
- **Columns:** French · where it comes from (clip timestamp / lyric / article / ours) · verdict.
- **Clip French:** the two transcript sources agree; captions show exactly that wording.
- **Our French:**
  - It is correct, natural, standard European French at the stated level.
  - Agreements are right (*qui les a imaginés*), and so are articles (*de nouveaux*, *se casser **la** jambe*).
  - No calques.
- **Claims:** hedge words match reality ("in everyday speech", not "never"). Remove a claim rather than defend it. Each fact in news or story has a source, two for story facts. Single-source anecdotes are dropped.
- **Glosses:** the English subtitle means what the French means in context. *Rendez-vous* can be "a date".
- **After the voice is generated**, read the narration transcript back (step 6). Note any word the recogniser heard differently; it is usually a pronunciation problem.
- If anything stays doubtful, choose a different teaching moment.

## Step 6: voice (ElevenLabs connector)
- **Load the tools first:** ToolSearch `select:mcp__Elevenlabs_MCP__creative_generate_speech,mcp__Elevenlabs_MCP__creative_get_flow_run_status,mcp__Elevenlabs_MCP__creative_list_voices,mcp__Elevenlabs_MCP__account_get_usage`.
- **Voice:** use the account voice from `languages/<lang>.json`. FR uses **Georges - Bilingual Warm Storyteller** (`pxxFz70W05uxgTBQoVxE`) on `eleven_v4`. Re-check with `creative_list_voices` only for a new language.
- **Generate:** `creative_generate_speech` with `generations_count: 1`. Optionally run `estimate_only` first; it costs about 1 credit per character on v4. **Never call it twice to retry.** It charges again. Keep a flow per batch: `flow_id`.
- **Poll** `creative_get_flow_run_status`. Download the `media[].url` mp3 with curl to `<scratchpad>/work/voice/<nn-type>.mp3`.
  - The status also returns exact word `words[]` timings if you ever need them.
  - The engine instead times the voice itself: `run.sh` transcribes the take and `align.py` maps the script words onto it.

## Step 7: template render
- **Author the beats:** each beat has a voice range or a fixed `dur`, and one `media`:
  - `{src, from}` for video;
  - `{src, freeze: t}` for a still;
  - `{src, zoom, focus}` for an image.
  - `fit` is `frame` (16:9/4:3 clip in a band at y=420, with a blurred copy behind) or `cover` (full-bleed).
  - `volume` takes keyframes for clip audio. Narration ducking is your choice of keyframes.
- **Author the events with anchors:**
  - Types: `hook`, `source` (outlet + date pill), `tap` (on a caption `id`, with optional `key` phrase), `card` (kicker, phrase with `**marks**`, en, `rows`, `notes`, `chip`), `prompt`, `countdown`, `dim`, `replay`, `endcard` (with `credits`).
  - Anchor forms: `{"beat": id, "t": s}`, `{"beat": id, "end": true, "dt": s}`, or `{"beat": id, "word": "squashed:", "n": 1, "edge": "start|end"}`. The last fires on a narration word.
- **Run:** `DOWNLOADS=… OUT=… WORKROOT=… marketing/engine/run.sh <script.json> <voice.mp3> <nn-type>`. It goes prep → transcribe → align → build_spec → Remotion → faststart → check sheet → queue.
- **Look and fix:**
  1. Read `<WORKROOT>/<id>/check.png`. Also run `engine/check.sh out.mp4 sheet.png t1 t2 …` on the moments that matter: tap, card open, each note.
  2. Look for clipped or overlapping captions, text inside the red safe zones, a chip appearing too early, and audio cut mid-word.
  3. Do **one** fix pass, then stop.
- **Output:** 1080×1920, 30 fps, H.264 yuv420p, AAC 48 kHz, faststart. The finishing step compresses gently and loudness-normalises to about −14 LUFS, so narration and clip audio sit together.
- **Batch contact sheet:** `marketing/engine/contact_sheet.sh $OUT/contact-sheet.png "$OUT/01-viral.mp4@4,10.8,22.5" …` gives three frames per video; pick the hook, the tap and the open card.
- **The look is defined in `src/theme.js`:**
  - Dark ground with an #FF6A1A accent.
  - FR line: large, bold, white.
  - EN line: smaller, italic, grey, under an orange rule.
  - Narrator subtitles: French words coloured orange.
  - Tap: fingertip, press, orange ripple; the card then expands from the tapped line.

## Step 8: per-language variants
- Everything language-specific lives in `languages/<lang>.json` and `content/<lang>/…`. That covers the handle, `langLabel`, the voice, the narration language per type and the dialect standard.
- To add Spanish: create `languages/es.json` with a voice picked for Spanish/English switching, write `content/es/<nn-type>/script.json` for each video, and run the same commands.
- Templates never contain language strings except what the script passes in.

## Step 9: review queue
- `run.sh` calls `engine/queue.py add`, which writes `review-queue.json` and `review-queue.html` next to the MP4s. The page shows each video with its sources, teaching moment, duration and voice.
- The owner approves in batches: `queue.py approve <id>` or `queue.py reject <id> "note"`.
- Posting is not automated here.

## Where outputs land
- MP4s, `review-queue.html` and the contact sheet go in `$OUT`. Workdirs (spec.json, normalised media, check.png) go in `$WORKROOT/<id>/`.
- In git: only `marketing/` code, `script.json` and `REVIEW.md`. Never media.
