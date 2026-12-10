# The main @okiri account: content plan

Owner discussion, 10 Dec 2026. Status: **planned, not started.** The business side is on hold. When it resumes, this is one session (Fable 5.1, medium) or a Codex package.

## Purpose
The main account does not teach one language. It sells **the idea of Okiri**: you learn a language from the real world (clips, news, stories, conversation), not from drills. It also routes people to the per-language accounts (@okiri.french, @okiri.spanish and so on). Classic "download our app" ads tend to flop on TikTok and Reels; here the product is the content.

## Six pillars and their share of posts

1. **The app in action (~30%).** Short, satisfying screen moments, not feature tours.
   - "POV: you understood your first French joke": a real clip, a tap on a word, the meaning pops up.
   - Kiri catching a mistake mid-sentence.
   - The same news story flipping from A1 to C1.

   Source: real app screen recordings from the macOS CI (UI-test recordings, simulator captures) once the native UI from the kit has landed.
2. **One idea, many languages (~25%).** The format only the main account can do; it shows off all 44 languages.
   - "How 10 languages say 'I'm starving'".
   - "Words that don't exist in English".
   - "The same idiom in 8 countries".
   - "False friends that will embarrass you".

   Every target-language line goes through the two independent language reviews (social-checks). Each post ends with "follow @okiri.<language>".
3. **Our data, as stories (~15%).** Built from our own frequency lexicons (Codex C1: 42 languages; French Lexique 4.15).
   - "1,000 words cover 88% of everyday French; here are the first 10" (French coverage@1000 = 88.5%).
   - "Which language needs the most words to follow a film?"
   - "The most common word in 20 languages".
4. **The method and the myths (~10%).**
   - Why 500-day streaks don't get you through a film.
   - "Comprehensible input" in 30 seconds.
   - Why learning from clips beats flashcards.

   Criticise the category; **never name competitors**; no unsourced statistics.
5. **A learning journey series (~10%).** "Learning French from zero using only Okiri, day 1 to day 90." A real person (the owner or a hired creator) gives it the most trust; a faceless screen-and-voiceover version also works.
6. **Hub and launch moments (~10%).**
   - The week's best across the language accounts.
   - "Spanish is now live" drops.
   - The launch countdown and building in public.

**Rhythm:** about one post a day. A typical week: 2 app-in-action, 2 many-languages, 1 data story, 1 method or journey, 1 hub roundup.

## Guardrails (the same as every account)
- No fake reviews or testimonials.
- Ratings and user counts appear only once they are real.
- Label AI voices.
- No AI likeness of real people.
- No bought followers.
- All target-language text is reviewed.

## Pipeline work needed (when the business side resumes)
New formats, each a skill alongside the per-language skills in `.claude/skills/`:
- **social-app-moment:** screen recording, then hook, caption and CTA.
- **social-many-languages:** a grid or montage across N languages, with per-language review gates.
- **social-data-story:** a chart or countdown built from the lexicon reports.

Also needed:
- **Cross-posting rules:** the main account links to and reposts the best of the language accounts.
- **Pilots:** one of each new format, for the owner's review before scheduling.
