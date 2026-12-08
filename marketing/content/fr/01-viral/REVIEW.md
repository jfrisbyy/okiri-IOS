# 01 · Viral moment — « Non mais allô, quoi » (Nabilla, 2013)

**Output:** `01-viral.mp4`, about 33 s · **Source:** https://www.dailymotion.com/video/xy7vfy. It is the Le Figaro "Zapping télé" re-upload of *Les Anges de la téléréalité 5* (NRJ 12, early March 2013). The lower third reads 06/03/13 and is cropped out.
**Teaching moment:** *t'es / t'as*, which is how *tu es / tu as* sound in speech, plus the dropped *ne*.

## Flow
Clip with FR + EN captions, 10.75 s → tap on « T'es une fille, t'as pas de shampoing ? » → card → narration, 17 s → replay of the line → end card.
Voice lines 0–1 ("This is Nabilla…", "Listen: …") were generated but cut from the timeline to keep it near 30 s. The hook text carries that context.

## Accuracy pass (second, independent read, as a native teacher would check it)

| # | French on screen / in voice | Where it comes from | Verdict |
|---|---|---|---|
| 1 | Allô ? Non mais allô, quoi ? | Clip audio, 5.2–7.4 s. Two recogniser runs agree, and the press quotes it (ozap, purebreak). | ✅ |
| 2 | T'es une fille, t'as pas de shampoing ? | Clip audio, 7.8–9.8 s and 14.4–15.7 s. *Shampoing* is spelled as in her INPI trademark filing. | ✅ |
| 3 | Allô ? Allô ? | Clip audio | ✅ |
| 4 | Je sais pas, vous me recevez ? | Clip audio, 12.4–14.0 s | ✅ "can you hear me?" is the right sense: radio-style "do you read me". |
| 5 | Card: tu es → t'es, tu as → t'as | Our explanation | ✅ The elision of *tu* before a vowel is standard in informal speech and non-standard in careful writing. We do not claim it is "wrong". |
| 6 | Card: tu **n'**as pas → t'as pas | Our explanation | ✅ Dropping *ne* is the norm in spoken French. The narration says "in everyday speech", not "never". |
| 7 | Chip: Non mais allô, quoi ! ≈ Hello?! Are you serious? | Our gloss | ✅ The line became a national catchphrase for "are you kidding me?" about something obvious. |
| 8 | Hook: "France has been quoting this since 2013" | Our claim | ✅ It is documented as a meme: parodies, a trademark filing in 2013, a shampoo brand in 2018. |

**Claims I removed during review:** "Nobody says *ne*" was too absolute. It is now "In everyday speech, it just disappears."
**Pronunciation check:** the recogniser read the narrator's French back correctly: "T'es une fille, t'as pas de shampoing", "tu es, tu as", "t'es, t'as", "non mais allô quoi".

## Narration (as generated, eleven_v4, voice Georges)
> [curious] This is Nabilla, French reality TV, 2013… and France still quotes it. Listen: « T'es une fille, t'as pas de shampoing ? » In class, you learn « tu es », « tu as ». Out loud? They get squashed: « t'es », « t'as ». And the « ne »? In everyday speech, it just disappears. [chuckles] And « Non mais allô, quoi » became the French way of saying: hello?! Are you serious?

## Template v2 presentation (2026-12-08)
The script, the voice take and the teaching moment are unchanged. The on-screen text that v2 adds (chalk doodles, kinetic words, the split cards) introduces no new French: every item comes from a line already reviewed above.

| On screen | Comes from |
|---|---|
| Card « **T'es** une fille, **t'as** pas de shampoing ? » | the clip line (unchanged) |
| Chalk swap « tu es » → « t'es », « tu as » → « t'as » | narration line 3–4 |
| Card « No **ne** »; row « tu n'as pas » → « t'as pas » | the v1 card note, already reviewed |
| Card « Non mais allô, quoi ! » | the v1 chip, already reviewed |

## Variant copy (variants.json, 2026-12-09)
The copy sidecar adds trial-Reel hooks, an end-card question and the post caption. All English on screen; every French span is copied from a line reviewed above (checked by `variants/cli.py copy-check`). No spoken lines, so no new voice take. Each variant built from it is checked by both language reviewers again.

| Where | Line | Verdict |
|---|---|---|
| hooks.question | Why does France **still** quote this line? | ✅ The script says France still quotes it (voice 0). Question form, no new French. |
| hooks.bold_claim | This 2013 TV line became a French **catchphrase** | ✅ « Non mais allô, quoi » is a well-known catchphrase (voice 5 says it became the French way of saying "are you serious?"). No new French. |
| ending_question | How would you say « tu es » out loud? | ✅ « tu es » is copied from voice 2; the answer (« t'es ») is in voice 3. |
| caption | « Non mais allô, quoi » and the squashed « t'es » / In class you learn « tu es », « tu as ». Out loud they get squashed: « t'es », « t'as ». The line France has quoted since 2013. / #learnfrench #frenchlanguage #frenchlesson #spokenfrench | ✅ Every French span is copied from voice 1–3; "since 2013" matches the hook and voice 0. |
