# 04 · How you'd actually say it: *Nous allons au cinéma* → *On va au ciné*

**Output:** `04-phrase.mp4`, about 25 s.
**Source:** none, since this type needs no clip. There are two generic generated visuals from Higgsfield (gpt_image_2_6): a Paris cinema front and a café table. Neither shows people, faces or text.
**Teaching moment:** spoken French uses *on* for "we", with the il/elle verb form.

## Accuracy pass
| French | Claim / gloss | Verdict |
|---|---|---|
| Nous allons au cinéma. | "textbook, totally correct" | ✅ It is correct, and it is what course books teach first. |
| On va au ciné. | "what people say in a normal conversation" | ✅ *On* for *nous* dominates in speech. *Ciné* is the everyday clipping of *cinéma*. |
| « On » = the everyday « we » | | ✅ We do not claim that *nous* is never used. *Nous* survives in writing and formal speech, and as a stressed pronoun (*nous, on…*). |
| verb like il / elle: on va · on mange · on y va ? | | ✅ *On* takes third-person singular. *On y va ?* means "shall we go?" / "let's go". |
| On se voit demain ? | See you tomorrow? | ✅ Natural. |

**Pronunciation check:** the recogniser read back « nous allons au cinéma », « on va au ciné », « on va, on mange, on y va », « on se voit demain ».
**Script lesson for next time:** « we » was written inside French quotation marks, so the voice may say it like French *oui*. The two sound almost the same, and with English forced the recogniser hears "we". Next time, leave English words outside « ».

## Template v2 presentation (2026-12-08)
The script, the voice take and the teaching moment are unchanged. The on-screen text that v2 adds (chalk doodles, kinetic words, the split cards) introduces no new French: every item comes from a line already reviewed above.

| On screen | Comes from |
|---|---|
| Chalk swap « Nous allons au cinéma. » → « On va au ciné. » | the v1 card rows, already reviewed |
| Kinetic « il / elle », « on va », « on mange », « on y va ? » | narration line 5 |
| Card « **On** se voit demain ? » | the v1 « Try it » card, already reviewed |

## Variant copy (variants.json, 2026-12-09)
The copy sidecar adds trial-Reel hooks, an end-card question and the post caption. All English on screen; every French span is copied from a line reviewed above (checked by `variants/cli.py copy-check`). No spoken lines, so no new voice take. Each variant built from it is checked by both language reviewers again.

| Where | Line | Verdict |
|---|---|---|
| hooks.question | Do French people **really** say « nous allons »? | ✅ « nous allons » is copied from voice 0. The video answers it with the hedge "in a normal conversation". |
| hooks.bold_claim | In everyday French, « on » does the job of **we** | ✅ Hedged ("everyday"), matching voice 3. « on » from voice 3. |
| ending_question | Say « Nous allons au cinéma. » the everyday way | ✅ « Nous allons au cinéma. » is voice 0 verbatim; the answer « On va au ciné. » is voice 2. |
| caption | « Nous allons » → « On va » / Totally correct in class: « Nous allons au cinéma. » In a normal conversation: « On va au ciné. » / #learnfrench #frenchlanguage #frenchlesson #spokenfrench | ✅ Both French lines are voice 0 and voice 2 verbatim; "totally correct" is voice 1. |
