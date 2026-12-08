---
name: social-song
description: Make an Okiri "What are they singing?" short (~30 s). A clip of a well-known song in the target language plays with at most two lyric lines captioned. A tap on the line opens a card, and the narrator breaks down one pattern or slang word conversationally. Use it when given a song (or artist) and a target language.
---

# What are they singing? (~30 s)

Load `social-engine` first. Worked example: `marketing/content/fr/05-song/`, Stromae « Alors on danse », « Qui dit études dit travail ».

Its **Writing and pacing** rules and the **editor pass** (before the voice) apply here too: the point on screen by 3 s, every line teaches, advances or lands, no AI-tell punchlines; `checks/cli.py check <script> --pre-render` runs the pacing gate.

## Inputs
- A song that viewers already know or will recognise: big hits, TikTok-viral tracks.
- The target language.

## Steps
1. **Intake.**
   - Find the official video. If YouTube refuses, use a Dailymotion upload, even one showing only the cover art.
   - Download only the first ~75 s, or the section you need, with `--download-sections`.
   - Record what the upload actually is in `sources.<id>.what`.
2. **Find the line.**
   - Band-pass the vocals and transcribe a 10 s window at a time (see `social-engine`, step 2). Never prompt the recogniser with the lyrics.
   - Locate two consecutive lines and their timestamps.
   - Check the wording against a published lyric source. If the recogniser and the published wording differ, show the published wording, mark ⚠️ in `REVIEW.md`, and keep the teaching away from the doubtful word.
3. **Hard limit: at most two lyric lines on screen in the whole video, card included.** Put them in `lyrics_shown`.
4. **Teaching moment.** Pick a reusable pattern (*qui dit X dit Y*) or slang that people really use (*taf*, *thunes*). Don't pick poetic one-offs.
5. **Beats.**
   - **`clip`:** about 6–8 s ending right after line 2.
     - Captions for both lines: line 1 with an EN gloss, line 2 with `id: "key"`, `key` = the whole line, `until` into explain.
     - Volume keyframes fade the song in and out.
   - **Tap** at the clip end.
   - **Explain as short moments (template v2), each on its narration words:**
     - a `card` from the tapped line: `kicker: "The pattern"`, line 1 with `**marks**` on the pattern, `en`;
     - a chalk `scribble` of the bare pattern (« Qui dit X, dit Y »);
     - `kinetic` words for the word-for-word gloss;
     - a second `card` for your own natural example sentence;
     - a `swap` with `strike: false` for the slang (« le taf » → work, « les thunes » → money);
     - a closing `scribble` of the title line.
   - **`explain`:** the narration over the continuing song at volume about 0.07, as a list of segments that alternate `framed` (the cover art or video in a drawn frame) and full-bleed.
   - **`end`:** about 2.4 s of the chorus with the end card. Credit the artist, song and year.
   - Add a `hook`: "What is Stromae **actually** saying?", with `sub` = song and year.
6. **Narration.** English with the French inside « ». About 20–24 s. You may drop the intro lines if the hook already says it.
7. **Accuracy check.** Write `REVIEW.md` covering the lyric timing, the wording source, the song facts and the claims. Then voice, then `run.sh`.

## Tone
- **Good:**
  > "« Qui dit… dit… » is a real French pattern. Word for word: who says studies, says work. In other words: studies mean work. You'll hear it all the time: « Qui dit vacances dit soleil. »"
- **Good, callback ending:**
  > "So… alors, on danse."
- **Bad:** reading out the whole verse, or translating it line by line.
- **Bad:**
  > "Taf: work. Thunes: money. Qui: who. Dit: says." This is a word list.

## Outputs
- `$OUT/<nn>-song.mp4`
- A queue entry
- `script.json` (`lyrics_shown`, `lyrics_check`) and `REVIEW.md` in `marketing/content/<lang>/<nn>-song/`
