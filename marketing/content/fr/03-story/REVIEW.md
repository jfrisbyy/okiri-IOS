# 03 · Story: Just Fontaine, 13 goals in a single World Cup

**Output:** `03-story.mp4`, about 58.7 s
**Visuals:** real images of the real player only. Nothing is generated.
- Archive photos of the 1958 World Cup and of Fontaine in later life, taken from Sudinfo's « Les belles histoires de l'oncle Philippe » #25 (https://www.dailymotion.com/video/x6l9iba). It plays muted and is credited "Archive: Sudinfo (Dailymotion)".
- The 1958-era Panini sticker on Wikimedia Commons (https://commons.wikimedia.org/wiki/File:Just_Fontaine_en_1958.jpg), tagged public domain.

**Blocked:** two CC BY-SA photos we wanted were refused with HTTP 429 at every attempt from this environment. Both are listed in `script.json` → `wanted_but_blocked` with author and licence, ready to swap in.
- André Cros, Reims 1960, CC BY-SA 4.0
- Georges Biard, 2016, CC BY-SA 3.0

**Teaching moments (3 taps):** *marquer un but* · *il se casse **la** jambe* · *toujours* = still.

## Fact check (each fact has two sources)
| Claim in narration | Sources | Verdict |
|---|---|---|
| Né en 1933 à Marrakech, au Maroc | fr.wikipedia (18 août 1933, Marrakech); Olympics.com obituary | ✅ |
| 1958, Suède, Coupe du monde, 13 buts en 6 matchs | fr.wikipedia (match by match: 3+2+1+2+1+4); FIFA « Fontaine's record 13-goal haul » | ✅ |
| La France finit troisième | fr.wikipedia (6–3 v West Germany for third place) | ✅ |
| Deux ans plus tard, il se casse la jambe ; puis encore une fois l'année suivante | fr.wikipedia: double fracture of the left leg on 20 March 1960 v Sochaux, again on 1 January 1961 v Limoges | ✅ |
| En 1962, il arrête sa carrière de joueur ; 28 ans | fr.wikipedia (last match July 1962, aged 28); FIFA | ✅ We say *carrière de joueur* because he went on to coach. |
| Son record tient toujours ; en 2026 Mbappé s'arrête à dix | DH.be and Paris Match, 20/07/2026: Mbappé top scorer of the 2026 World Cup with 10 goals | ✅ |

**Dropped:** the "borrowed boots" anecdote. Only one source carries it.

## Language check
| French | EN | Verdict |
|---|---|---|
| Treize buts. En une seule Coupe du monde. | Thirteen goals. In a single World Cup. | ✅ |
| Il s'appelle Just Fontaine. | His name is Just Fontaine. | ✅ *Just* is said /ʒyst/; the recogniser heard « Juste », which is correct. |
| Il est né en 1933, à Marrakech, au Maroc. | He was born in 1933, in Marrakech, Morocco. | ✅ |
| En 1958, il part en Suède avec l'équipe de France, pour la Coupe du monde. | In 1958, he goes to Sweden with the French team, for the World Cup. | ✅ Narrative present. |
| Et là… en six matchs, il marque treize buts. | And then… in six matches, he scores thirteen goals. | ✅ Both *matchs* and *matches* are accepted. |
| La France finit troisième. Mais lui, il entre dans l'histoire. | France finishes third. But he goes down in history. | ✅ |
| Deux ans plus tard, il se casse la jambe. Puis encore une fois, l'année suivante. | Two years later, he breaks his leg. Then again, the following year. | ✅ |
| En 1962, il arrête sa carrière de joueur. Il a seulement vingt-huit ans. | In 1962, he ends his playing career. He's only twenty-eight. | ✅ |
| Aujourd'hui, son record tient toujours. | Today, his record still stands. | ✅ *Un record tient* is idiomatic. |
| En 2026, même Kylian Mbappé s'arrête à dix buts. | In 2026, even Kylian Mbappé stopped at ten. | ✅ |
| Card: il **marque** = he scores · un but = a goal | | ✅ |
| Card: **la** jambe, not « sa jambe »: the *se* already says whose leg · je me lave **les** mains | | ✅ The definite article with a reflexive verb and a body part is the standard rule. |
| Card: toujours = still · Tu es **toujours** là ? = Are you still there? | | ✅ The example is unambiguous. We avoided « il pleut toujours », which can also mean "it always rains". |

**Note for the owner:** the image under "il se casse la jambe" is a 1958 match still. No photo of the 1960 injury was reachable. Swap in the André Cros 1960 Reims photo when Commons is reachable.

## Template v2 presentation (2026-12-08)
The script, the voice take and the teaching moment are unchanged. The on-screen text that v2 adds (chalk doodles, kinetic words, the split cards) introduces no new French: every item comes from a line already reviewed above.

| On screen | Comes from |
|---|---|
| Chalk « 13 » | narration « Treize buts » |
| Chalk « 1958 » | narration « En 1958 » |
| Chalk « 28 » | narration « vingt-huit ans » |
| Chalk « 13 > 10 » | narration « Mbappé s'arrête à dix buts » against the 13-goal record (fact table) |
| Archive crop | the Sudinfo title banner is cropped out |
| Photo of Fontaine in April 2016 (Georges Biard, CC BY-SA 3.0) under « Aujourd'hui, son record tient toujours. » | a later-life portrait of the real subject; it came through on the 2026-12-08 retry. « Aujourd'hui » refers to the record, not to the photo's date. The 1960 André Cros photo is still blocked (429) |

## Variant copy (variants.json, 2026-12-09)
The copy sidecar adds trial-Reel hooks, an end-card question and the post caption. All English on screen; every French span is copied from a line reviewed above (checked by `variants/cli.py copy-check`). No spoken lines, so no new voice take. Each variant built from it is checked by both language reviewers again.

| Where | Line | Verdict |
|---|---|---|
| hooks.question | Who scored **13** goals in one World Cup? | ✅ 13 goals in the 1958 World Cup (voice 0, 5). A question, no new French. |
| hooks.bold_claim | **13** goals in six matches. Still the World Cup record | ✅ 13 goals in six matches (voice 5); the record still stands (voice 14). "still" mirrors « tient toujours ». This item stays blocked until its single-source facts are fixed (runbook §7.6). |
| ending_question | « Toujours » usually means always. What does it mean **here**? | ✅ « Toujours » is voice 15; « still » is the gloss already reviewed for voice 14. |
| caption | Just Fontaine : 13 buts en une Coupe du monde / A true story in easy French: « marquer un but », « se casser la jambe », and « toujours » meaning still. / #learnfrench #frenchlanguage #frenchlesson #frenchstories | ✅ Title is the script title; « marquer un but » (voice 6), « se casser la jambe » (voice 11), « toujours » (voice 15). |
