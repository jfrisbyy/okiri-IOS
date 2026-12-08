---
name: social-viral
description: Make an Okiri "Viral moment" short (~30–45 s). A known or viral clip plays with captions. A finger taps the key line, a card expands from it, and the narrator explains conversationally how people actually say it and why, then the line replays. Two directions. Target-language source (default): a clip in the target language, explained. English source (`source_language: en`): a famous English clip whose key line is adapted into the target language, showing what a native speaker would actually say and why word-for-word sounds wrong. Use it when given a clip URL or a viral moment and a target language.
---

# Viral moment (~30 s)

Load `social-engine` first. It holds the steps, commands, voice, accuracy rules and output paths. Worked example: `marketing/content/fr/01-viral/` (Nabilla, « Non mais allô, quoi », 2013).

Its **Writing and pacing** rules and the **editor pass** (before the voice) apply here too: the point on screen by 3 s, every line teaches, advances or lands, no AI-tell punchlines; `checks/cli.py check <script> --pre-render` runs the pacing gate.

## Inputs
- A clip that people in the target country actually know: a reality-TV line, an interview, a meme, a sports moment. The URL can come from any platform. Use the Dailymotion fallback if YouTube refuses.
- The target language, which gives the account, voice and dialect from `marketing/languages/<lang>.json`.
- `source_language` (optional, default = the target language). Set it to `en` for the **adaptation mode** below: the clip is an English moment our English-speaking viewers already know.

## Adaptation mode (`source_language: en`)
The viewer sees something familiar adapted: the English line, then how a native speaker of the target language would naturally say it. Worked example: `marketing/content/fr/07-viral-en/` (Sweet Brown, "Ain't nobody got time for that" → « J'ai pas que ça à faire ! »).
- **Pick the clip** for an instantly recognisable English line whose natural rendering in the target language is *not* the word-for-word one: an idiom, a register shift, slang, a set phrase. If the literal version is also what people say, there is nothing to teach; pick another line.
- **Captions.** While the clip plays, the English line is the main caption (use `text`, plus an optional `sub`). The key English line has `id: "key"` and is tapped. In the replay, the English stays on top and the adaptation sits under it as `sub`, marked "≈".
- **The adaptation is revealed big, in chalk.** Use a `swap` (`layout: "stack"`, `label: ["Word for word", "What you'd actually hear"]`): the literal version is handwritten, struck through, and the natural one is written in orange when the narrator says it. Close on a `scribble` of the natural line. Use `\n` in the text to break a long line.
- **Narration** in English with the target language inside « », covering three points, each in one or two lines:
  1. what a native speaker would actually say;
  2. why the word-for-word version sounds wrong. Be fair: if it is grammatical, say it is correct but sounds translated, stiff or like a subtitle;
  3. the idiom or register that fits, e.g. a dropped « ne » that matches the speaker's casual "ain't".
- **Accuracy is critical.** Every target-language rendering and every claim goes through the same independent native-level review in `REVIEW.md` (step 5 of `social-engine`). That covers: the natural rendering, the literal one, the literal back-gloss, any register claim, and the replay sub-line. Hedge words must match reality ("sounds translated", not "is wrong"). Also confirm the English source line with a second source, as for any clip.
- Credit the broadcaster or creator of the English clip as for any clip. Never use an AI likeness of the person.

## Steps
1. **Intake.** Download only the part you need. Make a frame grid. Choose a `crop` that removes the uploader's frame or banners. The video is shown full-bleed and the crop follows the face (`focus.py`); hand-set `focus` if the speaker is not the largest face.
2. **Transcript.**
   - Run `transcribe.py --lang <lang>` on the clip.
   - Confirm the key line with a second run (`--model medium` on that window) or a published quote.
   - Caption only what both sources agree on.
3. **Teaching moment.** Pick a line with a high-frequency spoken feature that textbooks don't teach: contractions, dropped *ne*, a filler (*quoi*, *genre*), an idiom.
4. **Script, beats and timing.**
   - **Beat `clip`:** 8–12 s of the clip with all its captions. The last caption has `id: "key"`, a `key` phrase, and `until` = 0.5 s into the explain beat.
   - **Tap:** `{"type": "tap", "caption": "key", "at": {"beat": "clip", "end": true, "dt": -0.25}}`.
   - **Explain as a sequence of 2–4 s moments, not one long card** (template v2):
     1. a `card` with `origin_caption: "key"`, opening at the clip end: `kicker` "What she actually says", `phrase` with `**marks**`, `en`. It closes when the narrator starts the textbook form;
     2. a chalk `swap` of the textbook → real forms, each item timed to its narration words (« tu es » → « t'es »);
     3. a short `card` with one `row` for the next point (no « ne »: tu n'as pas → t'as pas);
     4. a `card` with `variant: "reveal"` for the cultural meaning or catchphrase.
   - **Beat `explain`:** the voice lines over a *list* of muted clip segments that change on the narration (`at` word anchors), with `pad [0.75, 0.45]`. The footage keeps moving behind the cards; do not use a freeze here.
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
