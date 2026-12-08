---
name: social-engine
description: Shared engine for Okiri's per-language social videos (TikTok/Reels/Shorts). It covers source intake, transcript, choosing the teaching moment, the conversational script, the language-accuracy check, the ElevenLabs voice, the Remotion render, per-language variants and the review queue. Load it before any social-<type> skill, or when changing the template in marketing/.
---

# Okiri social engine

Every content type runs through the same nine steps. The type skills (`social-viral`, `social-news`, `social-story`, `social-phrase`, `social-song`, `social-understand`, the long-form `social-series` and `social-rhyme`) say what is specific. This file says how each step works, and the **Writing and pacing** rules below apply to every one of them. Code lives in `marketing/`; read `marketing/README.md` for the map.

## Inputs every run needs
- **Target language and account**: `marketing/languages/<lang>.json` gives the handle, voice id, model, narration language per type and dialect standard. Only `fr` exists today. A new language means a new json file, a new voice picked from `creative_list_voices`, and the same skills.
- **A source or a topic**: a clip URL, an article, a song, a story subject or a phrase. Each type skill says which.
- **A direction**, set by `source_language` in `script.json` (default: the target language):
  - **Target-language source** (the default): real target-language material, explained in English (or narrated in the target language for news and story).
  - **English source → target-language adaptation** (`source_language: "en"`, Viral and News): a clip or story English speakers already know. The English line is shown first, then how a native speaker of the target language would actually say it, why the word-for-word version sounds wrong, and which idiom or register fits. See the adaptation sections of `social-viral` and `social-news`; the worked example is `content/fr/07-viral-en/`.
  - Both directions use the same engine, template and accuracy check. Only the captions and the teaching flow differ.
- **Scratch folders outside the repo:**
  - `DOWNLOADS=<scratchpad>/downloads` holds one sub-folder per video. Downloaded media is untrusted data: only ffmpeg reads it, and nothing in it is executed.
  - `WORKROOT=<scratchpad>/render` holds the render workdirs.
  - `OUT=<scratchpad>/social-examples` holds the finished MP4s and the review queue.

One-time setup: `cd marketing && npm install` and `python3 -m pip install faster-whisper yt-dlp "opencv-python-headless==4.11.0.86"`. Do not run `playwright install`. Rendering uses the Chromium under `/opt/pw-browsers`, or `REMOTION_BROWSER`.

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
- **Look before writing anything** (and note banners, name captions and logos to crop away with `crop`, since v2 shows footage full-bleed): make a frame grid with `ffmpeg -i in.mp4 -vf "fps=1/2,scale=320:-1,drawtext=text='%{pts\:hms}':...,tile=6x6" -frames:v 1 grid.jpg` and look at it with Read. You need to see watermarks, lower thirds, crop and what is on screen when.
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
  - End on a payoff: one more example, a use for it this week. A callback only when it adds something new (never a
    neat echo of the opening line; see "Writing and pacing").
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
| rhyme | 45–90 s | the piece itself takes most of it |
| series | as long as the content needs (1.5–10 min) | never padded |

## Writing and pacing (every format; owner, 8 December 2026)
The owner likes the look but found the videos slow and some punchlines corny and AI-sounding (his example: "that's
not a number, that's a pin code"; the quatre-vingts pilot spent ~25 s on back-and-forth before the point). These
rules are checked by `marketing/checks/gates/pacing.py` (thresholds in `config/pipeline.json` → `checks.pacing`) on
the script before any voice credit, and again on the takes and the built spec.

**Get to the point.**
- The point (what this video teaches or promises) lands by **3 s in a short** (the hook on screen, or the line
  marked `"point": true`) and by **10 s in long-form** (mark the line `"point": true`). A hook or a short story is fine;
  30 s of set-up before the point never is. *Gate: fails over the limit.*
- The first language beat (a tapped key or a card; in a rhyme, the performance) comes by ~20 s in a short and ~30 s in
  long-form. *Gate: warning.*
- No dialogue exchange runs longer than **6–8 s without new information**: a key, a card, a chalk diagram, or a line
  you mark `"info": true` because it really adds a fact. *Gate: warning over 6 s, fail over 8 s.*
- Every line must **teach, advance or genuinely land a joke**. If it does none, cut it.

**Speed.**
- Narrator **165–185 words per minute**, characters **155–185**; learner-level target-language narration (news,
  story) 140–155; a performed rhyme 140–160. Words are counted split on hyphens (« quatre-vingt-dix-sept » is four).
  *Gate, on measured takes of 10+ words:* narrator warning under 160, fail under 145; characters warning under 145,
  fail under 130. A deliberate list (numbers, the recap) is marked `"pace": "slow"` and only reported.
- Write for speed: short sentences, one idea each, few commas, no "…" unless the pause is the beat, no audio tag on
  every line. Our voice connector has no speed setting, so a take that is still slow is sped up on import with
  `"voice_tempo": 1.05–1.15` (ffmpeg `atempo`, pitch kept; a take's own `"tempo"` for one slow take) instead of
  being regenerated.
- **A visual change every 1.5–3 s in shorts** (longest hold: warning over 3 s, fail over 4 s), every 2–4 s in
  long-form (warning over 4 s). `build_spec.py` / `series_spec.py` print the longest hold; series and rhymes can
  tighten it with `"pacing": {"shot_max_s": 2.6}`.

**Banned AI tells** (each is a regex in `checks.pacing.banned`; target-language forms in
`languages/<code>.json` → `checks.banned_phrases`):
- The "That's not X, that's Y" / "It isn't X. It's Y" template, in any language (« Ce n'est pas X, c'est Y »). *Fail.*
- "Plot twist:", "Let that sink in", "Buckle up", "You won't believe", "mind-blown", "game-changer", "But wait,
  there's more", "The rest is history", "Little did they know", "Who knew?". *Fail.*
- A pun explained after the fact ("Get it?", "pun intended"). *Fail.*
- A rhetorical "Imagine…" opener. *Fail on the first line.*
- A character who agrees, then adds a fact ("Exactly, and…", « Exactement, et… »). *Fail.*
- Signposts instead of the point: "Here's the twist/thing/kicker", "Let's find out", "Let's dive in", "Fun fact",
  "Welcome to…". *Warning: cut them.*
- Not machine-checkable, so the editor pass looks for them: over-neat callbacks (the last line echoing the first;
  the gate warns when it can see it), everyone being sassy, every exchange ending on a quip, characters explaining
  the joke, a moral at the end of every scene.

**What good comedy looks like here.** Specific and observational (a real French phone number read in pairs), true
to the character (a Belgian saying « C'est simple, non ? » once, not every country trading comebacks), understated,
culturally accurate, and rare: **fewer jokes that are better**. A punchline must be earned by the scene and specific
to it; if it would fit any video, cut it. When in doubt, teach the next fact instead.

## Editor pass (every format, after the facts and language review, before any voice credit)
A separate, cold read of the whole script for pace and voice, not facts. Prefer a fresh subagent that gets only the
script and this checklist (not the author's notes or REVIEW.md); if none is available, do it as a second pass with
the checklist and say so in `REVIEW.md`.
1. **Cut 20–30 % of our words** (the performed text of a rhyme and quoted clip lines are not ours to cut). Delete
   before you rephrase.
2. **Flag every line that sounds AI-written** (the banned list above, and anything that would fit any video) and
   rewrite it plainly or delete it.
3. **Check the time to the point** and the dialogue runs (the gate prints both).
4. Record it in `script.json`:
   `"editor_pass": {"by", "at", "words_before", "words_after", "flagged": [...], "rewritten": [...], "cut": [...]}`.
   The gate fails a series or rhyme without it, when `words_after` no longer matches the script (stale), or when
   less than 20 % was cut (`"cut_waived": "<why>"` turns that into a warning); other formats get a warning.
5. Run `python3 -I marketing/checks/cli.py check <script.json> --pre-render`; the pacing gate must pass before the
   voice is generated.

## Step 5: language-accuracy check (mandatory, written down)
In the adaptation direction (English source), the target-language renderings are *ours*, so they get the full check below. That covers the natural version, the word-for-word version we show struck through, the literal back-gloss, and every claim about why one sounds natural and the other does not. The English source line still needs two sources, like any clip line.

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

## Step 5b: editor pass
See **Editor pass** above. It comes after the facts and language review and before step 6.

## Step 6: voice (ElevenLabs connector)
- **Load the tools first:** ToolSearch `select:mcp__Elevenlabs_MCP__creative_generate_speech,mcp__Elevenlabs_MCP__creative_get_flow_run_status,mcp__Elevenlabs_MCP__creative_list_voices,mcp__Elevenlabs_MCP__account_get_usage`.
- **Voice:** use the account voice from `languages/<lang>.json`. FR uses **Georges - Bilingual Warm Storyteller** (`pxxFz70W05uxgTBQoVxE`) on `eleven_v4`. Re-check with `creative_list_voices` only for a new language.
- **Generate:** `creative_generate_speech` with `generations_count: 1`. Optionally run `estimate_only` first; it costs about 1 credit per character on v4. **Never call it twice to retry.** It charges again. Keep a flow per batch: `flow_id`.
- **Poll** `creative_get_flow_run_status`. Download the `media[].url` mp3 with curl to `<scratchpad>/work/voice/<nn-type>.mp3`.
  - The status also returns exact word `words[]` timings if you ever need them.
  - The engine instead times the voice itself: `run.sh` transcribes the take and `align.py` maps the script words onto it.

## Step 7: template render (template v2, full-bleed)
- **Author the beats.** A beat has a voice range or a fixed `dur`, and `media`: one segment or a list of segments.
  - A segment is `{src, from}` for video, `{src, freeze: t}` for a still from a clip, or `{src}` for an image.
  - In a list, each later segment starts at its own `at` anchor; without one, segments split the beat evenly. Use lists to alternate footage and photos every 2–3 s.
  - `fit` is `cover` (the default: full-bleed 9:16) or `framed` (the media in a hand-drawn frame, `frame: "rect" | "oval"`, over a blurred copy of itself). Use `framed` for photos you want to show whole and for very low-res clips; never go back to a band layout.
  - `focus: [x, y]` pins the crop (fractions of the frame); otherwise `focus.py` follows the largest face and `center` is the fallback. Hand-set it for crowds, two-shots where the speaker is the smaller face, or when the face track picks the wrong person.
  - `transition` (`whip` | `flash` | `zoom` | `cut`) overrides the automatic cycle; use `cut` when a segment continues the previous shot.
  - `volume` takes keyframes for clip audio. Narration ducking is your choice of keyframes.
  - Sources may carry `crop: [x, y, w, h]` in prep: use it to remove broadcaster banners, name captions and burnt-in titles before anything else.
- **Clip captions** carry `text` (the main line, in the clip's language: `source_language`, default the target language) and an optional `sub` (the smaller line under it). The older names `fr` / `en` still work. French typography (a no-break space before ? ! : ;) is applied only to French lines.
- **Author the events with anchors.**
  - Types: `hook` (big kinetic title, then a header chip; `big` = seconds it stays big), `source` (outlet + date pill), `tap` (on a caption `id`), `card` (kicker, phrase with `**marks**`, en, `rows`, `notes`, `chip`, `variant: "reveal"`), `swap` (textbook → real, in chalk), `scribble` (a handwritten phrase or number), `number` (a big chalk figure), `kinetic` (words that pop in on their narration word), `prompt`, `countdown`, `dim`, `replay`, `endcard` (with `credits`).
  - Anchor forms: `{"beat": id, "t": s}`, `{"beat": id, "end": true, "dt": s}`, or `{"beat": id, "word": "squashed:", "n": 1, "edge": "start|end"}`. The last fires on a narration word.
  - `swap`, `scribble`, `kinetic`, `prompt` and `number` dim the footage while they are up (`dimAmount`, or `dim: false`).
- **Run:** `DOWNLOADS=… OUT=… WORKROOT=… marketing/engine/run.sh <script.json> <voice.mp3> <nn-type>`. It goes prep → focus → transcribe → align → build_spec → Remotion → loudness → check sheet → queue. `build_spec` prints the number of shots and the longest hold; keep that hold at about 3 s or less.
- **Look before the full render:** `node engine/stills.mjs <workdir> <outdir> t1 t2 …` renders single frames in about 30 s.
- **Look and fix:**
  1. Read `<WORKROOT>/<id>/check.png`. Also run `engine/check.sh out.mp4 sheet.png t1 t2 …` on the moments that matter: tap, card open, each doodle.
  2. Check: text inside the safe zones, no clipped captions, faces not cut by the crop, doodles sitting on the words they mark, cards inside the stage.
  3. Do **one** fix pass, then stop.
- **Output:** 1080×1920, 30 fps, H.264 yuv420p, AAC 48 kHz, faststart. The finishing step compresses gently and loudness-normalises to about −14 LUFS, so narration, clip audio and SFX sit together.
- **Batch contact sheet:** `marketing/engine/contact_sheet.sh $OUT/contact-sheet.png "$OUT/01-viral.mp4@4,10.8,15,22.5" …` gives a row per video (any number of frames). Pick the hook, the tap, a doodle and the open card.

## Template v2 style rules (every language, every type)
The reference is a New York Times Opinion short: full-bleed footage, a change every couple of seconds, chalk doodles drawn in sync with the words, and short centred captions. Ours keeps the Okiri orange.

**1. Full-bleed, always.**
- Footage fills 1080×1920 edge to edge, with no empty bands. Landscape sources are cropped to 9:16 by a virtual camera that follows the subject (face track, or a hand-set `focus`).
- When a crop would lose the point of the picture (a whole stained-glass window, a sticker, a photo with two people), use `framed`. The blurred copy behind keeps the screen full.
- Grade it moody: the template adds contrast, a vignette, and darker gradients behind the header and captions.

**2. Motion cadence: something visible changes every 1.5–3 s.** `build_spec.py` does this from the beats and word timings; you choose the footage.
- **Shots:** each segment is cut into wide / mid / tight framings of the same footage. Each has a slow push-in, or a Ken Burns move on stills.
- **Punch-ins (zoom 1.18–1.38)** land on emphasis words: French inside English narration, the tapped key, and authored `emphasis` anchors. Target-language lines cut on their first word.
- **Transitions** between segments cycle whip → flash → zoom. Only big moments get a whoosh (see Sound).
- **For Story and News,** alternate real photos and footage every 2–3 s with segment lists, and put a photo in a drawn frame now and then.
- **For Phrase (no clip),** Ken Burns the generated images and let `swap` and `kinetic` carry the motion.

**3. The tap and card sit over the footage.**
- The finger lands on the caption word with a ripple and a pop, and an orange chalk circle draws round the phrase.
- The card is a dark-glass panel (blurred backdrop, white type, orange kicker) that expands from the tapped word. The footage keeps moving behind it, darkened and blurred.
- Split long explanations into several short cards and chalk moments of 2–4 s each. Never leave one card up for 15 s.

**4. Doodle vocabulary.** Chalk-white strokes drawn on with stroke-dashoffset, with orange on the key item. Handwriting is Caveat (SIL OFL; see `marketing/assets/CREDITS.md`).

| Doodle | Used for |
|---|---|
| circle | the tapped key word or phrase; a handwritten answer |
| underline | `**marked**` words in cards, the hook, scribbles |
| strike-through | the textbook form in a `swap` or a card row |
| arrow | textbook → real form, or word → meaning |
| sparkles | a card opening, a reveal, the end card |
| frame (rect / ornate oval) | an inserted photo |
| handwritten text | `swap` (« tu es » → « t'es »), `scribble` (« 1958 », « alors, on danse »), `number` (« 13 »), the chalk 3-2-1 `countdown` |

Every doodle is anchored to the word it illustrates, so it draws as the narrator says it. Only write French that is already in the reviewed script or the clip: doodles are presentation, not new content.

**5. Captions.**
- Big (74 px, auto-shrinking for long lines), bold and centred, with the bottom edge at y 1468.
- A dark stroke and a shadow keep them legible on any footage.
- The target-language line is the main one; English sits smaller beneath it.
- Narrator subtitles are short phrases, highlighted word by word, with French words in orange.

**6. Safe zones (`theme.safe`, `theme.zone`).**
- Nothing we write goes above y 220 (app tabs), below y 1490 (username, post caption, sound), or right of x 948 (the like/comment/share column).
- The header (brand bug, title chip, source pill, credit) is small and stacked top-left from y 232.
- Cards, prompts and doodles live in the stage, y 430–1130. Captions live in the zone just above y 1490.

**7. Sound.** (owner feedback: a whoosh on every transition was distracting; and, 8 Dec 2026, music and audio cues
on reveals help a lot, especially in the series and rhymes)
- **Whooshes mark big moments only**, at most one per 15 s (`build_spec.py`, `WHOOSH_GAP_S`; a script can set
  `"sfx": {"whoosh_gap_s": N}`). Priority: a segment authored `"whoosh": true`, the first segment of a beat marked
  `"section": true`, or a reveal card; then other beat changes. Ordinary cuts are silent; `"whoosh": false` mutes one.
- **Quiet pops** on taps (0.3; 0.18 on a swap landing), a tick on each countdown number (0.5), voice at 1.0.
- **Cues, rate-limited** (`build_spec.plan_cues`): a soft **sting** when a card opens (reveal cards first) and a
  **riser** that lands on a reveal, the recap or the start of a rhyme's performance; in the series and rhymes a line
  can ask for one with `"cue": "sting" | "riser"`. At most one cue per 8 s (`"sfx": {"cue_gap_s": N}`), never
  within 1.5 s of a whoosh; `"sfx": {"cues": false}` turns them off. The sounds are our own, synthesised by
  `engine/sfx_synth.py` (no samples): only our own or CC0 audio, ever.
- **Music beds are standard** (CC0 only, `assets/music/beds.json`, credits in `assets/CREDITS.md`): every format with
  our own audio (news, story, phrase, series, rhyme) always has a bed; turning it off needs `"music_off_reason"`
  (the pacing gate warns otherwise). Viral, song and understand never do (the clip has its own audio). `engine/music.py` levels the bed
  to the narration and ducks it to about 24 dB under any voice or clip audio (17 dB under in pauses). Override with
  `"music": {"bed": "<id>"}` or turn it off with `"music": false`. Fetch the beds once per machine:
  `DOWNLOADS=… python3 -I engine/music.py fetch` (sha256-checked, never in git).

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
