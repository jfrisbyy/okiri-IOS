---
name: social-viral
description: Make an Okiri "Viral moment" short (~30 s). A known or viral clip in the target language plays with target-language and English captions. A finger taps the key line, a card expands from it, and the narrator explains conversationally how people actually say it and why, then the line replays. Use it when given a clip URL or a viral moment and a target language.
---

# Viral moment (~30 s)

Load `social-engine` first. It holds the steps, commands, voice, accuracy rules and output paths. Worked example: `marketing/content/fr/01-viral/` (Nabilla, « Non mais allô, quoi », 2013).

## Inputs
- A clip that people in the target country actually know: a reality-TV line, an interview, a meme, a sports moment. The URL can come from any platform. Use the Dailymotion fallback if YouTube refuses.
- The target language, which gives the account, voice and dialect from `marketing/languages/<lang>.json`.

## Steps
1. **Intake.** Download only the part you need. Make a frame grid. Choose a `crop` that removes the uploader's frame or banners, and keep the speaker's face in the band.
2. **Transcript.**
   - Run `transcribe.py --lang <lang>` on the clip.
   - Confirm the key line with a second run (`--model medium` on that window) or a published quote.
   - Caption only what both sources agree on.
3. **Teaching moment.** Pick a line with a high-frequency spoken feature that textbooks don't teach: contractions, dropped *ne*, a filler (*quoi*, *genre*), an idiom.
4. **Script, beats and timing.**
   - **Beat `clip`:** 8–12 s of the clip with all its captions. The last caption has `id: "key"`, a `key` phrase, and `until` = 0.5 s into the explain beat.
   - **Tap:** `{"type": "tap", "caption": "key", "at": {"beat": "clip", "end": true, "dt": -0.25}}`.
   - **Card:** `origin_caption: "key"`, opening at the clip end. Fill it in this order:
     - `kicker`: "What she actually says";
     - `phrase` with `**marks**`, then `en`;
     - `rows` (textbook → real), each timed to a narration word;
     - `notes`;
     - `chip` for the cultural meaning.
   - **Beat `explain`:** the voice lines over a `freeze` of the clip, with `pad [0.75, 0.45]`.
   - **Beat `replay`:** 2–3 s of the line again, plus a `replay` event.
   - **Beat `end`:** 2.4 s, plus an `endcard` with credits.
   - Add a `hook` over the clip, e.g. "France has been quoting this since **2013**", and a `source` pill: show + channel + date.
5. **Narration.** About 15–18 s, in English with the French inside « ». You may write a longer take and use only some of the lines.
6. **Accuracy check.** Write `REVIEW.md` before you generate the voice.
7. **Run.** `engine/run.sh content/<lang>/<nn>-viral/script.json <voice.mp3> <nn>-viral`. Check the sheet and do one fix pass.

## Tone
**Good:**
> "In class, you learn « tu es », « tu as ». Out loud? They get squashed: « t'es », « t'as ». And the « ne »? In everyday speech, it just disappears."

**Good:**
> "And « Non mais allô, quoi » became the French way of saying: hello?! Are you serious?"

**Bad:**
> "T'es une fille means you are a girl. T'as means you have." This is a translation read aloud.

**Bad:**
> "This phrase uses the informal register of the second person singular." This is a grammar lecture.

**Bad:**
> "French people never say ne." This is false and absolute.

## Accuracy specifics
- Every French caption must be heard in the audio. Write its timestamp in `REVIEW.md`.
- The EN line translates meaning in context, not word for word.
- A claim about usage ("everyone says…") needs a hedge or a source.

## Outputs
- `$OUT/<nn>-viral.mp4`
- `$WORKROOT/fr-<nn>-viral/check.png`
- A queue entry
- `script.json` and `REVIEW.md` committed under `marketing/content/<lang>/<nn>-viral/`
