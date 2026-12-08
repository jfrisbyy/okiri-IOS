---
name: social-news
description: Make an Okiri "News in <language>" short (30–45 s). A real, current news story is retold simply in the target language at A2–B1 level, with target-language captions and English subtitles. It uses the outlet's own article photo (credited "Image: <outlet>") and real footage of the event, shows the outlet and the article's publish date, and taps one key word. With `source_language: en`, an English news story the viewers already know is adapted instead: its English headline or quote is shown, then how the target-language press or a native speaker would put it. Use it when given a target language, optionally with a topic or an article URL.
---

# News in French (30–45 s)

Load `social-engine` first. Worked example: `marketing/content/fr/02-news/`, franceinfo, Notre-Dame's new stained-glass windows, published 07/12/2026.

Its **Writing and pacing** rules and the **editor pass** (before the voice) apply here too: the point on screen by 3 s, every line teaches, advances or lands, no AI-tell punchlines; `checks/cli.py check <script> --pre-render` runs the pacing gate.

## Inputs
- The target language.
- Optionally a topic or an article URL. With neither, find a story from the last 48 hours.
- `source_language` (optional, default = the target language). Set it to `en` for the **adaptation mode** below.

## Adaptation mode (`source_language: en`)
An English-language story the viewers already know (a big UK/US headline, a famous quote from a press conference) is shown in English, then adapted.
- **Source:** the English outlet's article (outlet and publish date shown, as usual) and real footage. Credit both.
- **Captions:** the English headline or quote is the main line while it is on screen (`text`, optional `sub`). Then one or two sentences retell the story in simple target-language narration with `caption: "target"` and EN subtitles, exactly as in the default mode.
- **The teaching moment is the adaptation of one English phrase from the story:** how the target-language press would write the headline, or how a native speaker would say the quote. Typical cases: an English idiom with no literal equivalent, a headline word that changes register, a false friend.
  - Reveal it big with a chalk `swap` (word for word → what you'd read or hear) and explain it in two or three short lines.
  - Say why the literal version sounds wrong, fairly: "correct but sounds translated" when it is grammatical.
- **Accuracy:** every target-language rendering, the literal version, the back-gloss and every claim about usage go through the independent native-level review in `REVIEW.md`. Facts still need the article (and a second source for anything not in it). Never present our adaptation as a quote from a target-language outlet unless one actually wrote it. If one did, cite it.

## Steps
1. **Find the article.**
   - Run WebSearch for "<outlet> actualité <today's date>". Prefer franceinfo, Le Monde, 20 Minutes, France 24 or Le Parisien, and a story that is visual, not tragic, and easy to tell.
   - Fetch the page HTML with curl and read the `article:published_time`, `og:image` and `og:title` meta, plus the byline.
   - The date on screen is **the publish date**, as `Publié le DD/MM/YYYY`. It is never the date you fetched the page.
2. **Images, which must be real.**
   - Download the outlet's own `og:image` and credit it `"Image: <outlet>"`.
   - For real footage of the event, try `yt-dlp <article URL>`. It works for the franceinfo/France TV embeds (HLS AES-128 is fine; ffmpeg handles it).
   - Use the footage **muted** and credit it as `"Vidéo: <channel> / <outlet>"`.
   - Make a timestamped frame grid and pick 5–7 shots that match the sentences.
   - Never generate images of the event or of the people in it.
3. **Facts.** List the 4–6 facts you will use in `script.json` → `article.facts_used`. Each must come from this article. Leave out anything you only found elsewhere.
4. **Narration** in the target language, A2–B1:
   - Short sentences in the present or passé composé, with common words.
   - **Paraphrase. Never copy a sentence from the article.**
   - One voice line per caption. Split long sentences across two lines; about 45 characters or fewer reads well (captions auto-shrink after 34 characters).
   - Each line has `caption: "target"`, `en`, and optionally `key` + `id` for the tapped word.
   - Add a spoken repetition of the tapped word as its own line with `caption: "none"`, e.g. « Un vitrail… des vitraux. ». The card opens over it.
   - End with a question to the viewer: « Et vous, vous les trouvez comment ? ».
5. **Beats.**
   - Crop the report's banner and name captions away with the source `crop` (v2 shows footage full-bleed).
   - `open` lasts 2.3 s on the article photo, `fit: "framed"`. Add a `hook` such as "Les infos, en **français facile**" and a `sub` with the headline.
   - Next come one beat per one to three lines. Each beat's `media` is a list of two or three matching footage shots with `volume: 0`, changing on narration words (`at`), so the picture changes every 2–3 s.
   - Mark a number in the story with a chalk `number` (« six » → 6).
   - The last beat goes back on the photo (framed), followed by the `endcard`.
   - The credits name the article title, outlet, publish date, image and video.
   - Add a `source` event that runs the whole video, with `outlet` and `text: "Publié le …"`.
6. **One tap.**
   - Choose the key word in the first caption. Pick something useful with a pattern: irregular plural, gender trap, false friend.
   - Its card has `kicker: "Le mot"`, `phrase` with `**marks**`, `en`, and at most one note.
7. **Accuracy check.** In `REVIEW.md`, put each sentence beside the article fact it rests on and the language verdict. Then generate the voice and run `run.sh`.

## Tone
- **Good, simple and alive:**
  > « Mais ces vitraux ne plaisent pas à tout le monde : depuis des mois, ils font polémique. »
- **Good, closing on a question:**
  > « Et vous, vous les trouvez comment ? »
- **Bad, copied from the article:**
  > « Leur création, qui mêle techniques traditionnelles et art contemporain, avait suscité la polémique… »
- **Bad, too hard:**
  > « Les associations patrimoniales dénoncent un fait du prince. »
- **Bad, editorialising:** "These ugly windows…". We report; we don't judge.

## Accuracy specifics
- Every number, date and name must match the article.
- The EN subtitle carries the same meaning as the French.
- Check agreements and articles (*de nouveaux vitraux*, *qui les a imaginés*).

## Outputs
- `$OUT/<nn>-news.mp4`
- A queue entry
- `script.json` (with an `article` block) and `REVIEW.md` in `marketing/content/<lang>/<nn>-news/`
