# 06 · Can you understand this? « poser un lapin »

**Output:** `06-understand.mp4`, about 27 s.
**Source:** *Les Bronzés font du ski* (Patrice Leconte, 1979), the scene at the ski station with Jean-Claude Dusse (Michel Blanc) and Bernard. It was uploaded to Dailymotion by info24fr: https://www.dailymotion.com/video/x96qiqg (we use 18.05–26.3 s).
**Teaching moment:** *poser un lapin à quelqu'un* = to stand someone up.

## Flow
1. Clip with FR + EN captions. The key line is shown in French only.
2. The viewer taps « poser un lapin ».
3. Freeze. The prompt asks "What does poser un lapin mean? Comment your guess", with a 3-2-1 countdown.
4. The answer card opens, then the end card.

## Accuracy pass
| French on screen | Where it comes from | Verdict |
|---|---|---|
| Tiens, tu dînes avec lui ce soir ? | Clip audio, 18.2–19.8 s, all words p ≥ 0.92 | ✅ |
| Non, je peux pas, j'ai un rendez-vous. | Clip audio, 20.0–21.1 s | ✅ EN "I've got a date" fits the context, since the date is with the hotel's owner. |
| Avec qui ? | Clip audio | ✅ |
| Avec la patronne de l'hôtel. | Clip audio, 22.4–23.8 s | ✅ *patronne* = female owner/boss. |
| Je peux pas lui poser un lapin… | Clip audio, 24.8–26.0 s | ✅ |
| Card: poser un lapin à quelqu'un = to stand someone up | Standard idiom, in every dictionary | ✅ |
| Card: Je peux pas lui poser un lapin. = I can't stand her up. | *lui* refers to the patronne | ✅ |
| Card: Literally: « to put down a rabbit » | *poser* = to put down / place | ✅ We make no claim about the idiom's origin, which is debated. |

How the key line « Je peux pas lui poser un lapin » was confirmed:
- Two independent recogniser runs heard it: large-v3 on the full clip, with p = 1.00 on every word, and medium on the 24.4–26.6 s window.
- The rest of his sentence, « …ça serait dur… », was not clear enough, so it is not shown.

**Narration:** short English only, built from voice lines 1–2, 4 and 6. Lines 0, 3 and 5 were cut to keep the video near 20 s, because the on-screen prompt already says "comment".

## Template v2 presentation (2026-12-08)
The script, the voice take and the teaching moment are unchanged. The on-screen text that v2 adds (chalk doodles, kinetic words, the split cards) introduces no new French: every item comes from a line already reviewed above.

| On screen | Comes from |
|---|---|
| Prompt with « poser un lapin » handwritten and circled | the v1 prompt, already reviewed |
| Answer card with sparkles | the v1 answer card, unchanged |

## Variant copy (variants.json, 2026-12-09)
The copy sidecar adds trial-Reel hooks, an end-card question and the post caption. All English on screen; every French span is copied from a line reviewed above (checked by `variants/cli.py copy-check`). No spoken lines, so no new voice take. Each variant built from it is checked by both language reviewers again.

| Where | Line | Verdict |
|---|---|---|
| hooks.question | « Poser un lapin »: to put down a **rabbit**? | ✅ Voice 1 verbatim, including the literal gloss. |
| hooks.bold_claim | French has a **rabbit** idiom for being stood up | ✅ Voice 4 and 6: it means to stand someone up. No new French. |
| ending_question | Has anyone ever **stood you up**? Tell us below | ✅ English only; a comment prompt. Note: card_first is never used for this type (it spoils the answer). |
| caption | Can you understand this? « Poser un lapin » / Guess first, then watch the answer. From Les Bronzés font du ski (1979). / #learnfrench #frenchlanguage #frenchlesson #frenchidioms | ✅ « Poser un lapin » is voice 1; the film title as credited on the end card. |
