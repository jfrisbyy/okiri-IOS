---
name: social-understand
description: Make an Okiri "Can you understand this?" short (~20–25 s). A real clip plays with target-language captions; the key line is shown in the target language only. It pauses, a tap marks the phrase, the viewer is asked to comment what it means, a 3-2-1 countdown runs, then the answer card reveals the meaning. Use it when given a clip or an idiom and a target language.
---

# Can you understand this? (~20–25 s)

Load `social-engine` first. Worked example: `marketing/content/fr/06-understand/`, *Les Bronzés font du ski* (1979), « Je peux pas lui poser un lapin ».

Its **Writing and pacing** rules and the **editor pass** (before the voice) apply here too: the point on screen by 3 s, every line teaches, advances or lands, no AI-tell punchlines; `checks/cli.py check <script> --pre-render` runs the pacing gate.

## Inputs
- A clip where someone uses an idiom or expression whose literal meaning is misleading, so a learner guesses wrong. Examples: *poser un lapin*, *avoir le cafard*, *coûter les yeux de la tête*. Film scenes, interviews and reality TV all work.
- The target language.

## Steps
1. **Intake and transcript.**
   - Download the clip and make a frame grid.
   - Transcribe it, then confirm the key line with a second recogniser run on just that window.
   - Show only words both runs agree on. Cut the sentence with « … » if the rest is unclear.
2. **Beats.**
   - **`clip`:** about 8 s, from a couple of lines of context up to the key line.
     - Context captions show FR + EN.
     - The **key caption has no `en`.** That is the point: the viewer must guess.
     - Give it `id: "key"`, `key` = the idiom, and `until` = end of the `ask` beat.
   - **Tap** on the key line at the clip end.
   - **`ask`:** the voice asks the question over the clip continuing muted (not a freeze), with:
     - a `dim`;
     - a `prompt` overlay at top 470, with `text: "What does **<idiom>** mean?"` and `sub: "Comment your guess before the answer ↓"`. The idiom is handwritten in orange chalk and circled.
   - **`count`:** 2.6 s with no voice, and a chalk `countdown` (top ≈ 1000). Each number ticks.
   - **`reveal`:** the voice gives the meaning. A `card` with `variant: "reveal"` (sparkles) and `kicker: "Answer"` gives the idiom with `**marks**` and the meaning in `en`, plus notes:
     - the clip line with its EN meaning;
     - "Literally: « … »".
   - **`end`:** the end card, "Got it right? Follow for **one** a day.", with the film or show credit.
   - Add a `hook` over the clip: "Can you understand this?", with `sub` = source and year.
3. **Narration.** Minimal English, in two short bursts: the question (about 5 s) and the answer with a playful closing line (about 7 s). Drop any line the overlays already say.
4. **Accuracy check.**
   - Confirm the idiom's meaning in a dictionary.
   - Make no claim about where it comes from unless it is solidly sourced.
   - Write `REVIEW.md`, then voice, then `run.sh`.

## Tone
- **Good, playful ending:**
  > "So in French, you don't stand someone up… you put down a rabbit."
- **Good, inviting a comment:**
  > "« Poser un lapin »… to put down a rabbit? What do you think it means?"
- **Bad, spoils the guess:** an EN subtitle on the key line during the clip.
- **Bad:** "The expression poser un lapin dates from 19th-century slang meaning…". This is unsourced trivia, and long.

## Outputs
- `$OUT/<nn>-understand.mp4`
- A queue entry
- `script.json` (with `transcript_check`) and `REVIEW.md` in `marketing/content/<lang>/<nn>-understand/`
