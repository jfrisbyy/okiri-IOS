---
name: social-phrase
description: Make an Okiri "How you'd actually say it" short (15–30 s) with no source clip. The textbook version is shown and struck through, the real everyday version replaces it, and the narrator explains why, then gives one more example to try. It uses simple generic visuals (Higgsfield images allowed: no real people, places or text). Use it when given a phrase or topic and a target language.
---

# How you'd actually say it (15–30 s)

Load `social-engine` first. Worked example: `marketing/content/fr/04-phrase/`, *Nous allons au cinéma* → *On va au ciné*.

## Inputs
- A real-usage gap, i.e. what natives say instead of the textbook form. Examples: *on* for *nous*, *ça* for *cela*, *chais pas*, *il caille*, *t'inquiète*, *c'est chaud*.
- The target language.

## Steps
1. **Choose the gap.**
   - It must be truly high-frequency. Check this in your own knowledge plus one source: a dictionary usage note, Le Robert, or a corpus-based article.
   - Avoid slang that is regional, dated or vulgar unless the account wants that.
   - Avoid absolute claims. Textbook forms are usually not *wrong*, just formal.
2. **Visuals.**
   - Use one or two generic images, generated with Higgsfield. Load the tools first: ToolSearch `select:mcp__Higgsfield__generate_image,mcp__Higgsfield__jobs_wait`.
   - Call `generate_image` with `{model: "auto", aspect_ratio: "9:16", count: 1}`. Ask for "no people, no faces, no readable text", and describe a scene tied to the phrase.
   - Download the result URL with curl into `$DOWNLOADS/phrase/`.
   - Keep generations few, one per image. Never generate a real person's likeness.
3. **Narration** in English, with the French inside « ». Write about six lines:
   - the textbook version, "Totally correct.";
   - the real version;
   - why, in one idea;
   - how it behaves, with two or three tiny examples;
   - "So next time, try this: « … »".

   Never put an English word inside « ».
4. **Beats and card.**
   - Images use `fit: "cover"` with Ken Burns.
   - **Card 1** opens 0.15 s into the video and stays open through the explanation. It has:
     - `rows: [{stack: true, label: "Textbook", from: "...", at: <word>, toLabel: "Real life", to: "**On** va au **ciné**.", toAt: <word>}]`. The textbook line is struck through when the real one lands.
     - notes timed to the narration.
   - **Card 2**, "Try it", holds the take-home phrase and its EN gloss on the second image.
   - Add a `hook`: "How French people **actually** say « we »".
   - End with the `endcard`; its credit says the visuals are generated.
5. **Accuracy check.** Write `REVIEW.md`, then voice, then `run.sh`.

## Tone
- **Good:**
  > "At school, you learned: « Nous allons au cinéma. » Totally correct. But in a normal conversation, French people say: « On va au ciné. »"
- **Good:**
  > "And the verb works like « il » or « elle »: « on va », « on mange », « on y va ? »"
- **Bad:**
  > "Nous = we. On = we. Use on." This is word = meaning.
- **Bad:**
  > "Never say nous, it sounds stupid." This is false and preachy.

## Outputs
- `$OUT/<nn>-phrase.mp4`
- A queue entry
- `script.json` (generator job ids in `sources`) and `REVIEW.md` in `marketing/content/<lang>/<nn>-phrase/`
