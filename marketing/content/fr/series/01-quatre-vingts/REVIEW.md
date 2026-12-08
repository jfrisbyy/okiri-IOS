# Series · Why French is like that · Ep. 1: *Why French counts 4×20* (revision 2)

**Output:** `08-series-explainer.mp4` (full episode), 2 TikTok parts, a trial-Reel cut.
**Format:** explainer (faceless), English narration with French in « », French character lines with English subtitles.
**Cast (ElevenLabs, one take per take id):** narrator Georges (account voice), France (fr-parisian), Belgium
(fr-belgian), Switzerland (fr-swiss). The Learner character of revision 1 is cut. Countries are personified;
nothing is presented as a quote from a real person.
**Teaching moments:** 70–99 in France (*soixante-dix, quatre-vingts, quatre-vingt-dix-sept*), Belgian and Swiss
*septante / nonante* (*huitante* in Vaud), *soixante et onze* vs *quatre-vingt-un*.
**Standard:** standard European French (France). *Septante, nonante, huitante* appear only as what Belgian and Swiss
speakers say, which is the point of the episode (`languages/fr.json` standard allows it when the content is about it).

## Revision 2 (owner feedback, 8 December 2026)

The owner liked the look but found the episode slow, with ~25 s of back-and-forth before the point and corny,
AI-sounding punchlines. Revision 2 applies the new rules (`.claude/skills/social-engine/SKILL.md`, "Writing and
pacing", and the editor pass); `checks/gates/pacing.py` now enforces the measurable ones.

| | Revision 1 | Revision 2 |
|---|---|---|
| Duration | 243 s (rendered) | ≈ 131 s (spec built from the reused takes at 1.1× and planning-rate placeholders for the 4 new takes) |
| Spoken words | 516 | 307 (−40 %) |
| Time to the point | 48.9 s to the first teaching beat; the episode's question at ≈ 25 s | 8.2 s: the number explained at ≈ 3.6 s, the question (`point: true`) at 8.2 s |
| First language beat (card) | 49.7 s | 18 s |
| Longest dialogue run with no new information | 10.6 s (t01–t03), 9.8 s (t15–t17) | 2.8 s |
| Takes / chapters / cards | 31 / 7 / 6 | 24 / 6 / 5 |
| Longest visual hold | 5.0 s | 3.6 s (`pacing.shot_max_s` 2.8) |
| Speaking rate | narrator 107–199 wpm (5 takes under 130) | every take ≥ 145 wpm except the number list (t05, `pace: slow`) and the recap list |
| Audio | bed + whooshes | bed + whooshes + a soft sting on each card and on the *huitante* line (rate-limited, our own sound) |

**What was cut, and why** (the editor pass, recorded in `script.json` → `editor_pass`):
- **The slow open.** Learner "Okay. Your phone number. I'm ready." → France reads the number → Learner "Wait. Four…
  twenty… ten… seven?" → narrator "Welcome to French numbers." Now France reads the number (the hook, 3 s) and the
  narrator explains it at once, then asks the episode's question.
- **"In French, ninety-seven isn't one word. It's a little maths problem."** The "That's not X, that's Y" template
  the owner flagged (his example was "that's not a number, that's a pin code"; that exact line is not in the committed
  revision 1, but this one is the same pattern and the gate now fails both). Rewritten as a plain teaching line.
- **Quips with no information:** "Which is how a phone number turns into a maths test", Learner "Okay. Weird, but I
  can live with that", France "Huitante ? Jamais de la vie", Belgium "Pas besoin de calculatrice", France "On garde
  quatre-vingts. C'est plus élégant" / Learner "It is not more elegant", and the closing callback "Zero six…
  ninety-seven… seventy-eight. Got it!". Everyone was being sassy; one understated, character-true line is kept
  (Belgium: « C'est simple, non ? »).
- **Signposts:** "Let's find out.", "Here's the twist:", "Honestly… nobody knows for sure", "One last trap before you
  go", "Now, let's try that phone number again".
- **The chapter "Why France kept it".** We have no two sources for *why* the Paris forms won, so it only repeated the
  map; its card (*on garde*) went with it.
- **The decades list** (« vingt », « trente » … « soixante ») and the duplicate septante/nonante narration: the card and
  one new line (« One word each, like « trente » or « quarante » ») carry it.

## Revision 2b: independent editor pass (cold read, 8 December 2026)

A fresh-context editor read the script before this file, as a viewer scrolling TikTok, then applied the
`social-engine` checklist. It found revision 2 at ≈ 131 s, with the hook and point fine (the phone number at 0.3 s,
« quatre-vingt-dix-sept » explained at 3.6 s, the question at 8.2 s). The drag was later: a slow walk through
60 → 80 that re-explained the opener, transitions that only announced the next line, and an 11-second hedge on the
Gauls. Revision 2b: **307 → 236 words (−23.1 %), ≈ 131 s → ≈ 108 s**; the time to the point is unchanged (8.2 s measured, 8.9 s by the planning estimate) and
the first card is at 15 s (was 18 s).

| Line (revision 2) | Why | Now |
|---|---|---|
| t03 "Up to sixty, French is perfectly normal." | Throwaway set-up, a little glib; the chapter card already marks the turn. | Cut: chapter c2 opens on France's « Soixante-dix. ». |
| t06 "And then… eighty." | A drumroll pause; France's line and its subtitle land it. | Cut. |
| t09 "Now cross the border into Belgium." | A signpost the chapter card and the map already give. | Cut: the map moves to Belgium's line. |
| t11 "One word each, like « trente » or « quarante »." | It explains Belgium's « C'est simple, non ? » right after she says it. The card shows *septante · nonante* while Switzerland goes straight on to *huitante*. | Cut (it was a new take: −47 credits). |
| t13 "In France you'll hear « quatre-vingt-dix-sept ». In Brussels or Lausanne, « nonante-sept »." | A mid-episode summary that echoes the opener's number; the end recap does this job. | Cut: part 1 now ends on Switzerland's *huitante* line with its sting. |
| t18 "Where the twenties came from is less clear." | It announces what the next line says. | Cut (new take: −43 credits). |
| t19 "One popular theory points to the Gauls, the Celtic people who lived here before the Romans: Celtic languages count in twenties. But nobody can prove it, and linguists still argue about it." | 11 s, the longest line; two hedges saying the same thing read like a committee. | Rewritten, same hedge: "One popular theory points to the Gauls: Celtic languages count in twenties. Nobody has proved it." (new take t19; the Lincoln line is now its own reused take t19b) |
| t24 "[warmly] Follow for more episodes of Why French Is Like That." | A generic CTA; the end card carries the brand. | Cut. |

**Kept on purpose:** the point line (careful hedge: Belgium keeps *quatre-vingts*, hence "more simply"); « C'est simple,
non ? » (the one character-true line); "sixty-ten … sixty-nineteen" (specific and genuinely funny, not a quip);
t08 "And ninety?" (a self-answered question, but short, reused, and the only spoken 90); t14 "Counting in twenties is
old." (t15's "it" needs it); the Lincoln line (a hook for English speakers, with its chalk sum).
**No French changed.** *trente · quarante* left the script with t11; no card or recap used them. *nonante-sept* left with t13 (it was
on no card). Every other French line, card and recap item below is unchanged. Part break: after t13 → after t12.
Trial cut: `[t09, t13]` → `[t10, t12]`. Pacing gate: pass (cut 23.1 %). The longest dialogue run is under 3.5 s; every narrator take is ≥ 145 wpm apart from the two deliberate lists (t05, the recap; `pace: slow`), and t08 is at 146 (a warning).

## Voice: reuse, speed and credits (no credits spent in this task)
- **Revision 2: 20 of 24 takes reused revision 1's audio**, cut word-exactly from the old takes and sped up 1.1× with ffmpeg
  `atempo` (pitch kept; t08 1.15×): `python3 -I engine/series_spec.py reuse-takes <this script> <revision 1 script>
  <old workdir> <new workdir>`. Revision 1's script is in git (`git show c7bb07a:marketing/content/fr/series/01-quatre-vingts/script.json`)
  and its takes are on disk in this session's scratchpad (`render/fr-s01-quatre-vingts/takes/`); they are not in git,
  so a later session without them must regenerate every take (1,863 characters ≈ 1.9k credits).
- **Revision 2b: 15 of 18 takes reuse revision 1's audio** (checked with `reuse-takes` against
  `git show c7bb07a:…/script.json` and cut locally into `<scratchpad>/render/qv-r3/takes/`, no credits).
  **3 new takes, 289 characters ≈ 289 credits** (narrator voice): t02 (164), t14 (28), t19 (97, the rewritten Gauls
  line). t11 and t18 are no longer needed. The earlier list (t02, t11, t14, t18: 282) is superseded. Without the old
  takes on disk, regenerating all of revision 2b costs 1,438 characters ≈ 1.4k credits. Generate them
  with `generations_count: 1`, import with `series_spec.py import-take` (voice_tempo 1.1 applies), then `series_run.sh`.

## Accuracy pass: every French line
| French | Where | Verdict |
|---|---|---|
| Zéro six, quatre-vingt-dix-sept, soixante-dix-huit… | t01 (France) | ✅ French phone numbers are read in pairs; 06 = mobile prefix; 97 and 78 correct. |
| quatre-vingt-dix-sept | t02, t23 (narration; t13 cut in revision 2b) | ✅ 97 = 4×20+10+7. Hyphens correct. Capitalised at the start of t02 only. |
| Soixante-dix. | t04 (France) | ✅ 70. Gloss "Sixty-ten" is the literal reading. |
| soixante et onze · soixante-douze · soixante-dix-neuf | t05 | ✅ 71 takes « et »; 72 and 79 hyphenated. |
| Quatre-vingts. | t07 (France) | ✅ « s » because nothing follows. |
| quatre-vingt-dix | t08 | ✅ 90, no « s » (a number follows). |
| Septante, nonante. C'est simple, non ? | t10 (Belgium) | ✅ Natural spoken French; question by intonation with « non ? ». |
| Et chez nous, dans le canton de Vaud, quatre-vingts, c'est huitante. | t12 (Switzerland) | ✅ Spoken dislocation (« quatre-vingts, c'est huitante ») is natural. Gloss fits. |
| Les Quinze-Vingts. Quinze fois vingt : trois cents. | t16 (France) | ✅ Name of the hospital (capitalised, hyphen); « trois cents » with « s » (nothing follows). French spacing before « : ». |
| vingt et un · soixante et onze | t20 | ✅ |
| Quatre-vingt-un. Sans « et ». | t21 (France) | ✅ 81 has no « et » and no « s » on vingt. |
| quatre-vingt-onze | t22 | ✅ 91, no « et ». |
| Cards: soixante-dix (71, 72, 79 rows); quatre-vingts / quatre-vingt-dix = 90; septante · nonante, huitante = 80; les Quinze-Vingts 15 × 20 = 300; vingt et un, soixante et onze, quatre-vingt-un, quatre-vingt-onze | cards | ✅ All copied from the lines above. |
| Recap: soixante-dix · quatre-vingts · quatre-vingt-dix-sept · septante · nonante · soixante et onze | t23 | ✅ |

New English lines: "« Quatre-vingt-dix-sept » is ninety-seven: four twenties, plus ten, plus seven." ✅; "So why does
France count like this, when Belgium and Switzerland say it more simply?" ✅ (hedged: Belgium keeps *quatre-vingts*,
so the line says "more simply", not "differently for every number"); "One word each, like « trente » or « quarante »."
✅; "Counting in twenties is old." ✅ (two sources below); "Where the twenties came from is less clear." ✅ (matches the
hedge that follows). No absolute claims about usage.

Revision 2b English: "One popular theory points to the Gauls: Celtic languages count in twenties. Nobody has proved
it." ✅ (the same claim and hedge as the fact row below: a theory, not proven). t11 and t18 were cut.

## Facts (two sources each)
| Claim | Sources | Verdict |
|---|---|---|
| Belgium and Switzerland say *septante* (70) and *nonante* (90) | Wikipedia "Vigesimal" (French section); Larousse, *septante*: « En Belgique et en Suisse, soixante-dix » | ✅ |
| *Huitante* (80) is used in the canton of Vaud (also Valais, Fribourg) | Larousse, *huitante* (Swiss usage for quatre-vingts); Wikipedia "Swiss French" | ✅ The card names the three cantons; the line only names Vaud. |
| The Quinze-Vingts was founded by Louis IX around 1260 for 300 blind people (15 × 20) | quinze-vingts.fr "Un peu d'histoire" (« fondée par le roi Saint Louis, vers 1260 … 300 places ou QUINZE fois VINGT ») ; Wikipedia "Quinze-Vingts National Ophthalmology Hospital" | ✅ Said as "in the 1200s". |
| Counting by twenties was more common in older French | quinze-vingts.fr (« À l'époque on comptait par vingtaines ») ; Wikipedia "Vigesimal" | ✅ Hedged: "a lot more than modern French does". |
| One popular theory links the twenties to Celtic (Gaulish) influence; it is not proven | Wikipedia "Vigesimal"; Wikipedia fr "Système vigésimal"; Bibliothèque municipale de Lyon, Guichet du savoir, question 140911 (« probablement hérité des celtes et des gaulois », quoting the Académie française: « il est possible que l'un ou l'autre de ces peuples l'ait introduit », read 8 Dec 2026) | ✅ (narrowed) Presented only as a theory. Revision 2 adds the Lyon library answer: the two Wikipedia pages counted as one domain for the fact gate. |
| "Four score and seven years ago" (Lincoln, Gettysburg, 1863); a score = 20, so 87 | Wikipedia "Gettysburg Address"; Library of Congress Gettysburg Address page (403 from this egress, not re-read) | ✅ Shown with a public-domain 1863 photograph. |
| France kept *soixante-dix / quatre-vingts / quatre-vingt-dix* as the standard; Belgium and Switzerland use the simpler words | Wikipedia "Vigesimal"; Larousse *septante* | ✅ No claim about when or why the Paris forms won. |

Sources fetched and read when revision 1 was written: Wikipedia "Vigesimal", "Gettysburg Address"; quinze-vingts.fr;
Larousse *septante*, *huitante*. Revision 2 adds no new fact.

## Images
Unchanged: archival images from Wikimedia Commons with author and licence on screen (`script.json` → `visuals`);
generated illustrations (Higgsfield) are generic scenes only, with no real person's likeness and no readable text.

## Status
- Author's pass and the second, independent cold pass: done for revision 1 and repeated on every line of revision 2.
- Editor pass: done by the authoring session for revision 2, then an independent cold read (revision 2b, above).
  The fresh-context read the earlier status asked for is done; next come the 289 credits for the 3 new takes.
- **Still required before posting:** the two live language reviewers (`checks/cli.py check … --mode live`, needs
  `ANTHROPIC_API_KEY`), the 4 new takes, the render, and the owner's review.
