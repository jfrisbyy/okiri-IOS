---
name: social-news
description: Make an Okiri "News in <language>" short (30–45 s). A real, current news story is retold simply in the target language at A2–B1 level, with target-language captions and English subtitles. It uses the outlet's own article photo (credited "Image: <outlet>") and real footage of the event, shows the outlet and the article's publish date, and taps one key word. Use it when given a target language, optionally with a topic or an article URL.
---

# News in French (30–45 s)

Load `social-engine` first. Worked example: `marketing/content/fr/02-news/`, franceinfo, Notre-Dame's new stained-glass windows, published 07/12/2026.

## Inputs
- The target language.
- Optionally a topic or an article URL. With neither, find a story from the last 48 hours.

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
   - One voice line per caption. Split long sentences across two lines; about 45 characters or fewer reads well at caption size 54.
   - Each line has `caption: "target"`, `en`, and optionally `key` + `id` for the tapped word.
   - Add a spoken repetition of the tapped word as its own line with `caption: "none"`, e.g. « Un vitrail… des vitraux. ». The card opens over it.
   - End with a question to the viewer: « Et vous, vous les trouvez comment ? ».
5. **Beats.**
   - `open` lasts 2.3 s on the article photo. Add a `hook` such as "Les infos, en **français facile**" and a `sub` with the headline.
   - Next come one beat per one to three lines, each over a matching footage shot with `volume: 0`.
   - The last beat goes back on the photo, followed by the `endcard`.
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
