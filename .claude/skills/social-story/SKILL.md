---
name: social-story
description: Make an Okiri "Story" short (45–60 s). An interesting true story, such as a football legend's career, is narrated in the target language at learner level with target captions and English subtitles, over REAL photos and archive footage of the actual subject with credits, and has 2–3 tapped words. Use it when given a subject (person, event, place) and a target language.
---

# Story (45–60 s)

Load `social-engine` first. Worked example: `marketing/content/fr/03-story/`, Just Fontaine, 13 goals at the 1958 World Cup.

**Writing and pacing** (`social-engine` → "Writing and pacing") apply: the hook on screen and the first line by 3 s,
a change of picture every 1.5–3 s, no line that neither tells the story nor teaches, no stock lines ("Plot twist:",
"Little did he know", "The rest is history"), and an **editor pass** before the voice.

## Inputs
- A subject: a person, an event or a place with a story arc. That means a hook number or fact, a rise, a twist, and today.
- The target language.

## Steps
1. **Facts.**
   - Use the target-language Wikipedia page plus one more independent source: FIFA, an obituary, a national paper.
   - Every claim in the narration needs two sources. Single-source anecdotes are dropped, however good.
   - For "still stands" or "today" claims, check the most recent event. Example: the top scorer of the latest World Cup.
   - Write `facts` with their sources into `script.json`.
2. **Real images only.**
   - **First, Wikimedia Commons.**
     - Search: `commons.wikimedia.org/w/api.php?action=query&list=search&srsearch=<name>&srnamespace=6`.
     - Read the metadata: `prop=imageinfo&iiprop=url|extmetadata`, giving Artist, LicenseShortName and DateTimeOriginal.
     - Store `url`, `author`, `license` and a `credit` string per image, e.g. "Photo: André Cros / Wikimedia Commons, CC BY-SA 4.0".
     - If `upload.wikimedia.org` answers 429, retry spaced out. If it keeps failing, list the files under `wanted_but_blocked` and use other real material.
   - **Then archive video.** A Dailymotion or YouTube search for "<name> <year>" finds documentary or archive clips. Use them muted and credit the uploader or channel.
   - **Never generate** a face, a likeness or a "re-creation" of a real person or of a real event.
   - If an image does not match a beat exactly, e.g. a 1958 still under a 1960 sentence, say so in `REVIEW.md` so the owner can decide.
3. **Narration** in the target language, learner level:
   - 12–16 short lines in the narrative present.
   - Open on the hook: « Treize buts. En une seule Coupe du monde. ».
   - Close with the "today" payoff: « Aujourd'hui, son record tient toujours. »
   - One caption per line (`caption: "target"`, `en`). Split long sentences.
4. **Two or three taps on useful words.**
   - Choose useful verbs and phrases with a trap: *marquer un but*; *se casser **la** jambe*, where English says "his leg"; *toujours* = still.
   - For each tap:
     - the line carries a `key` + `id`;
     - the next voice line repeats the word or phrase with `caption: "none"`;
     - a `card` opens over that repetition, with `kicker: "Le mot"`, the phrase, `en` and one note with an unambiguous example.
5. **Beats.** One beat per one or two lines, each with matching real media.
   - Each beat's `media` is a list that cuts between real photos and archive footage every 2–3 s (`at` anchors on narration words).
   - Archive clips use `{src, from, volume: 0}` (full-bleed); crop burnt-in titles away with the source `crop`.
   - Photos use `{src}` for full-bleed Ken Burns, or `{src, fit: "framed", frame: "oval"}` for a portrait in a drawn frame. Use the frame now and then, not every time.
   - Stills taken from video use `freeze`.
   - Write the story's numbers in chalk: a `number` for the headline figure (13), `scribble` for dates and ages (« 1958 », 28) on their narration word.
   - Add a `hook` over the first two beats, in English, curiosity-led: "The record **nobody** has beaten since 1958". Its `sub` should promise French: "Une histoire en français facile".
   - The `endcard` credits list every image's author and licence, or the archive channel.
6. **Accuracy check.** Write `REVIEW.md` with a fact table (claim → sources) and a language table (FR → EN → verdict).
7. **Editor pass** (`social-engine` → "Editor pass"): a separate cold read that cuts 20–30 % of the words, rewrites or
   deletes anything that sounds AI-written, and checks the time to the point; record `editor_pass` in `script.json`
   and run `checks/cli.py check <script> --pre-render` (pacing gate). Then voice, then `run.sh`. The music bed is
   always on; a sting marks a card opening (rate-limited, automatic).

## Tone
- **Good:**
  > « Deux ans plus tard, il se casse la jambe. Puis encore une fois, l'année suivante. »
  This is plain and dramatic through the facts.
- **Good:**
  > « En 2026, même Kylian Mbappé s'arrête à dix buts. »
  This gives a modern payoff the viewer recognises.
- **Bad:**
  > « Just Fontaine, né le 18 août 1933 à Marrakech, alors sous protectorat français, rejoint l'USM Casablanca… »
  This is an encyclopedia entry, too dense for a learner.
- **Bad:**
  > "He was the GOAT, the best ever." This is unverifiable hype.

## Outputs
- `$OUT/<nn>-story.mp4`
- A queue entry
- `script.json` (with `facts`, sources, licences) and `REVIEW.md` in `marketing/content/<lang>/<nn>-story/`
