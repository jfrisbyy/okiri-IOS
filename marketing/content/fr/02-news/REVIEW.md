# 02 · News in French: Notre-Dame's six new stained-glass windows

**Output:** `02-news.mp4`, about 38.5 s
**Article:** franceinfo, « Les nouveaux vitraux de Notre-Dame de Paris dévoilés en présence d'Emmanuel Macron ». **Publié le 07/12/2026 at 16:35** (`article:published_time` 2026-12-07T16:35:47+01:00). The date on screen is this publish date, not the date we fetched it.
**URL:** https://www.franceinfo.fr/culture/patrimoine/incendie-de-notre-dame-de-paris/reouverture/les-nouveaux-vitraux-de-notre-dame-de-paris-devoiles-en-presence-d-emmanuel-macron_8318520.html
**Visuals:**
- The article's own lead image, credited "Image: franceinfo".
- The France 2 JT 13h report embedded in the article, played muted as event footage and credited "Vidéo: France 2 / franceinfo".
**Teaching moment:** *un vitrail → des vitraux*, tapped on the first caption.

## Paraphrase, not copy
Every narration sentence is our own A2-level wording of facts in the article. No sentence of the article is reused.

| # | Narration (FR) | EN subtitle | Fact in article | Verdict |
|---|---|---|---|---|
| 1 | À Paris, Notre-Dame a de nouveaux vitraux. | In Paris, Notre-Dame has new stained-glass windows. | six nouveaux vitraux dévoilés | ✅ *de* before a plural adjective is correct. |
| 2 | Un vitrail… des vitraux. | (card) | — | ✅ |
| 3 | Il y en a six. | There are six of them. | six | ✅ |
| 4 | Ils ont été dévoilés lundi 7 décembre, | They were unveiled on Monday, 7 December, | dévoilés lundi 7 décembre | ✅ |
| 5 | et le président Emmanuel Macron était là. | and President Emmanuel Macron was there. | « en présence d'Emmanuel Macron », the first to see them | ✅ |
| 6 | C'est l'artiste française Claire Tabouret qui les a imaginés. | The French artist Claire Tabouret designed them. | og:image alt: « Imaginés par l'artiste Claire Tabouret » | ✅ The agreement *imaginés* (masculine plural, COD placed before) is correct. |
| 7 | Ensemble, ils racontent une histoire de la Bible : la Pentecôte. | Together, they tell a story from the Bible: Pentecost. | six tableaux qui racontent la Pentecôte | ✅ |
| 8 | Mais ces vitraux ne plaisent pas à tout le monde : | But not everyone likes these windows: | polémique | ✅ |
| 9 | depuis des mois, ils font polémique. | they've been controversial for months. | « avait suscité la polémique pendant plusieurs mois ». France 24 the same day: « suscitent la controverse ». | ✅ *faire polémique* is idiomatic. |
| 10 | Et vous, vous les trouvez comment ? | And you, what do you make of them? | — | ✅ Natural spoken question. |
| Card | un vitr**ail** → des vitr**aux** · un trav**ail** → des trav**aux** | | | ✅ We present this as a small family of words, not as a rule, because most *-ail* nouns take *-s* (détails). |

**Dropped during review:**
- "120 m²": true, but one number too many for 35 s at learner level.
- "they replace Viollet-le-Duc windows": that comes from France 24, not from the franceinfo article on screen.

**Pronunciation check:** the recogniser read back the whole narration word for word.

## Template v2 presentation (2026-12-08)
The script, the voice take and the teaching moment are unchanged. The on-screen text that v2 adds (chalk doodles, kinetic words, the split cards) introduces no new French: every item comes from a line already reviewed above.

| On screen | Comes from |
|---|---|
| Chalk number « 6 » | narration « Il y en a six. » |
| Chalk « ? » | punctuation only, over « Et vous, vous les trouvez comment ? » |
| Report crop | the France 2 banner and Claire Tabouret's name caption are cropped out; her name stays in our own caption |

## Variant copy (variants.json, 2026-12-09)
The copy sidecar adds trial-Reel hooks, an end-card question and the post caption. All English on screen; every French span is copied from a line reviewed above (checked by `variants/cli.py copy-check`). No spoken lines, so no new voice take. Each variant built from it is checked by both language reviewers again.

| Where | Line | Verdict |
|---|---|---|
| hooks.question | Why are Notre-Dame's new windows **controversial**? | ✅ Supported by voice 7–8 (« ils font polémique »). It does not say why, so it claims nothing new. |
| hooks.bold_claim | Notre-Dame just unveiled **six** new stained-glass windows | ✅ Six windows, unveiled on 7 December (voice 2–3, franceinfo). "just" is true for a post within 48 h; news expires in 24–48 h anyway. |
| ending_question | « Un vitrail »… and two of them? Write the plural | ✅ « Un vitrail » is copied from voice 1; the answer « des vitraux » is in voice 1. |
| caption | Notre-Dame : six nouveaux vitraux / The news in easy French: « un vitrail », « des vitraux ». Source: franceinfo, 07/12/2026. / #learnfrench #frenchlanguage #frenchlesson #frenchnews | ✅ Title is the reviewed script title; « un vitrail », « des vitraux » from voice 1; source and date as on screen. |
