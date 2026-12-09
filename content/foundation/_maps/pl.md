<!-- Source commit: cd099a1da3b7ae549aa89448cc62e19ea8acbbcd; path: docs/curriculum/pl.md -->
# Polish (pl): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026 (mapping round 3). Documents only;
nothing here changes code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites
only the can-do ids of its §1. Each concept was worked backwards from a can-do to what Polish
needs: three genders in the singular and a plural that splits groups with men from everything
else, seven cases including a vocative used in everyday address, verbal aspect, verbs of motion,
the formal *pan* and *pani* with third-person verbs, three series of hissing sounds, and nasal
vowels that speakers simplify at the end of words. It is not a translation of the French, German
or Czech map. Claude drafted it from reference grammars and general knowledge. No native speaker
or Polish linguist has reviewed it.

**Revision (9 Dec 2026, session 8).** Completeness pass against the languages-B checklist
(`docs/curriculum/notes/README.md` §5); the per-item table is in `docs/curriculum/notes/pl.md`
§1. Nine concepts added, none renamed, deleted or re-levelled: A1 `typing-polish-diacritics`
(S2); A2 `imperative-full-and-niech` (G11, G23), `powinien-should` (G12), `adverbs-from-adjectives`
(G13 and adverb formation), `holidays-and-customs-vocab` (V4); B1 `two-way-prepositions` (G15),
`time-clauses-zanim-dopoki` (G18), `reflexive-siebie-and-reciprocals` (G3, G22),
`causation-kazac-pozwolic` (G22). Two descriptions widened: `yes-no-questions-czy` now names the
tag questions *prawda?* and *nie?* (G10), and `numerals-and-case` names the neuter singular verb
with numeral subjects of five and more. Totals move from 216 to 225 concepts (203 counted for
level-up). Still AI-drafted only; no native speaker has reviewed it, and none is promised.

**Resolution (9 Dec 2026, session 8 resolver).** Two independent AI reviews
(`docs/curriculum/reviews/pl.md`) were resolved here. One re-level: `ordinals-and-dates` moves
from B1 to A2 (dates are A1–A2 survival content; A1 keeps a date chunk in `days-months-seasons`).
Nothing renamed or deleted. Corrected: the numeral rule (numbers ending in 2–4 except 12–14 take
the nominative plural; 5–21, 12–14 and compounds ending in 1 take the genitive), the careful
stress of the conditional (fourth from the end in *-libyśmy*), the placement of *się*
(clause-final after the verb is normal), nasal vowels before velars, the virile *-y*, *w* plus the
object form (fixed chunks only), and the *ź* key. Clause-level Polish examples were replaced by
labels. `passive-and-impersonal` now proves the impersonal forms and only recognises the *zostać*
passive, which `passive-participles` produces. Recognition only is declared for
`strong-language-awareness`, `regions-and-regional-languages` and four regional or fast-speech
pronunciation concepts. Prerequisites added: `accusative-singular` for `days-months-seasons`,
`present-conjugation-types` for `pan-pani-formal`; `comparative-superlative` removed from
`adverbs-from-adjectives`. Promises of native, teacher or community review were removed. Totals
are unchanged at 225 concepts (203 for level-up); per level now 61/45/45/33/24/17.

**Migration (9 Dec 2026, session 8).** Moved to the shared standard `docs/languages/STANDARD.md`.
This map gains the `## Completeness checklist` section with its ```` ```coverage ```` block (built
from the old completeness table of the notes and checked against STANDARD §3.3). One concept
added, none renamed, deleted or re-levelled: A2 `wiedziec-znac-umiec`, because the universal
domain `v-confusable-verbs` names the know/know contrast and Polish had no concept for
*wiedzieć*, *znać* and *umieć* (only a contrast line in the `modal-verbs` notes). The reviewers did
not see it; it is logged under "Post-review changes" in `docs/curriculum/reviews/pl.md`. Totals
now 226 concepts (204 for level-up); per level 61/46/45/33/24/17. The teaching notes, the
phonology notes and the frequency plan are now three files (`notes/pl.md`, `phonology/pl.md`,
`frequency/pl.md`). The former open items of the review are owner items 12–21 in "Judgement
calls to verify".

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label (`redesign-pass3-notes.md`, "The full launch list").
Nothing in this map is labelled beta. Routing, sources and the build checklist are in
`docs/languages/pl.md`.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources.
- **[V computed]** computed today from an open list named in Sources.
- **[V-doc]** taken from another Okiri document (the file is named).
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Polish example form in this file is [I].** No native speaker checks them; the two AI
  reviewers check them against the reference descriptions, PWN and RJP, and what they cannot
  settle is logged with status owner in `docs/curriculum/reviews/pl.md`. Forms are kept minimal: single
  words, endings and noun or preposition chunks, used as labels, never clauses, in line with
  `can-do.md` §3. Where a form is less certain it is named in "Judgement calls to verify".

---

## Variety, orthography and the frequency-first rules

**Variety taught: Standard Polish (*polszczyzna ogólna*) as it is actually spoken**, with the
general pronunciation heard in national media *(judgement, following the brief for this map)*.
Unlike Czech, Polish has no second everyday grammar beside the standard [I]: casual speech
differs mainly in particles, colloquial words, reductions of fast speech and a few spoken
constructions, so one grammar is taught and the spoken layer is added to it from A1.

**The frequency-first rules** *(judgement)*:
1. **Case forms as chunks before tables.** The forms a learner needs in the first week come as
   fixed chunks: *nie* with *mieć* or *ma* and the genitive (genitive of negation), *w domu*,
   *w pracy*, *w Polsce* (locative), *do domu*, *na pocztę* (direction), *z kolegą*, *ze mną*
   (instrumental), *być* with the instrumental of a job noun, *pięć złotych* (genitive after
   numbers), *panie
   Tomaszu*, *mamo* (vocative). `case-system-intro` explains why endings change; the full
   singular paradigms come at A2 and the plural paradigms at B1.
2. **Spoken forms natives produce are taught from A1.** In the open OpenSubtitles frequency list
   (237.3M tokens; mostly subtitles of translated films, so a proxy for speech, not a sample of
   it) [V computed]: *proszę* ranks 53, *pan* 45, *pani* 73, *panie* (the vocative of *pan*) 118,
   *chcę* 71, *żeby* 77, *dobra* 89, *dzięki* 113, *czemu* 147, *mamo* 283, *tato* 301,
   *chciałbym* 351, *spoko* 1,267. These support *pan*/*pani* address, the vocative,
   *chciałbym* as a polite chunk and the same-subject *żeby* plus infinitive as an A2 chunk
   (`subordinators-basic`), earlier than a grammar-first order would put it; *żeby* clauses with a
   different subject stay at B1. `everyday-spoken-forms` (A1) carries *no*, *dobra*, *spoko*, *dzięki*, *czemu* and the
   everyday *e* for final *ę*.
3. **Everyday pronunciation is the target, not a fault.** Final *ę* said as *e* (*idę*, *się*)
   and the spoken *gdzie* for *where to* are accepted from A1 [I]. Careful-norm forms (the
   antepenultimate stress of *byliśmy*, *dokąd*) are taught for recognition and accepted, never
   required.
4. **Recognition only:** the moved person endings of casual speech (`mobile-person-endings-recognition`,
   B1: the ending *-ś* moved onto *gdzie*), the *-wszy* participle (inside `active-participles`, B2),
   the pluperfect and older literary forms (`literary-forms-recognition`, C2), swearing
   (`strong-language-awareness`, C1) and dialects and regional languages
   (`regions-and-regional-languages`, C1).
5. **Regional standard speech** is accepted without penalty: the Kraków and Poznań voicing
   across word boundaries and regional words (*na polu* beside *na dworze* for outdoors) are
   heard from B2 (`regional-standard-pronunciation`). Okiri never presents Warsaw speech as "the
   real Polish" and other regions as deviations.
6. **Regional languages and dialects.** Kashubian is recognised in Polish law as a regional
   language [I] and Silesian's status is debated [I]; both are presented with respect at C1, for
   recognition, and their speech is never graded as "wrong Polish". Kashubian and Silesian
   content is not Polish-feed content below C1.

**Orthography.** The norm of the Council for the Polish Language (Rada Języka Polskiego, RJP)
and the PWN dictionaries. **New rules took effect on 1 January 2026** [V RJP-2026 list, gov.pl/web/uw-pomorski, read 2026-12-09]: among them,
capitals for the inhabitants of towns and villages (*Warszawianin*), capitals for brand and
model names, *nie* always written together with inflected participles, *nie* written together
with adjectives and adverbs in every degree (*nielepiej*), *pół-* written together, and the
particle *-by* written apart after conjunctions; one planned change was withdrawn by the RJP on
27 October 2025 [V RJP-2026 list, gov.pl/web/uw-pomorski, read 2026-12-09]. Content is written to the 2026 rules; the grader accepts the
pre-2026 spellings for these points *(judgement)*, because most Polish text online predates them.
Diacritics (*ą ć ę ł ń ó ś ź ż*) change words and are graded in formal tasks; much informal chat
is typed without them [I], so informal chat answers without diacritics are accepted with a note
when the restoration is unambiguous *(judgement)* (`docs/languages/pl.md` §2.3).

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr. Contrast notes are below.

**Reference descriptions used.**
- **PSO:** the state certificate examinations in Polish as a foreign language, levels A1–C2 for
  adults (A1–B2 for children and young people), whose requirements are set in annex 1 to the
  regulation of the Minister of Science and Higher Education of 26 February 2016 (Dz.U. 2016
  poz. 405) [V Dz.U. 2016 poz. 405, eli.gov.pl, read 2026-12-09: the PDF text was read, including
  the per-level "Lista zagadnień gramatycznych" of part II]. The certificate site
  certyfikatpolski.pl returned HTTP 403, so it was not read. **Placements tagged "PSO" in the
  concept tables are the level at which the regulation's grammar list first names the topic;**
  where that differs from Okiri's level the tag says so (the Okiri level is unchanged:
  chunk-first and can-do-driven placement, *(judgement)*). Topics the annex does not name stay [I].
- **PRG:** Janowska, Lipińska, Rabiej, Seretny, Turek (eds.), *Programy nauczania języka
  polskiego jako obcego. Poziomy A1–C2* (Kraków; 2011 or 2016, sources disagree) [I: existence
  seen in search snippets; contents not read]. The first check for every placement.
- **SAD:** Sadowska, *Polish: A Comprehensive Grammar* (Routledge, 2012) [I]; with Swan, *A
  Grammar of Contemporary Polish* [I].
- **DUN:** Dukiewicz and Sawicka, *Fonetyka i fonologia* (Gramatyka współczesnego języka
  polskiego) [I]; Wierzchowska, *Fonetyka i fonologia języka polskiego* [I].
- **MAD:** Madelska and Witaszek-Samborska on Polish pronunciation for foreigners [I]; Polish
  dialectology handbooks for the regional notes [I].
- **PWN, RJP:** the PWN dictionaries and *Poradnia językowa* (sjp.pwn.pl/poradnia) [V responds];
  the RJP (rjp.pan.pl) [V responds]; RJP-2026, the spelling changes in force from 1 January 2026
  [V RJP-2026 list, gov.pl/web/uw-pomorski, read 2026-12-09].
- **OpenSubtitles ranks:** FrequencyWords 2018 `pl_full` (CC BY-SA 4.0 content) [V]; ranks
  computed today [V computed].
- **CEFR:** a communicative target from the shared can-do layer (`can-do.md`).
- **launch-languages.md §3:** the planning ids `case-system-intro`, `aspect-pairs`,
  `past-tense-gender`, `no-articles`, `pan-pani-formal` and `sibilant-series` are kept as ids
  here [V-doc].

**How far the sources were checked.** No reference grammar or programme was read at the
inventory level in this pass. Level placements are mine *(judgement)*, informed by the
certificate levels and programmes as I know them [I]. Checking A1–B1 against PRG and the
certificate requirements is the first verification task.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 28 | 24 | 21 | 11 | 3 | 3 | 90 |
| Vocabulary | 15 | 10 | 6 | 6 | 4 | 2 | 43 |
| Pronunciation | 10 | 3 | 3 | 2 | 2 | 2 | 22 |
| Phrasing | 5 | 6 | 12 | 10 | 9 | 7 | 49 |
| Register | 3 | 3 | 3 | 4 | 6 | 3 | 22 |
| **All concepts** | 61 | 46 | 45 | 33 | 24 | 17 | 226 |
| **Counted for level-up** (excluding pronunciation, D8) | 51 | 43 | 42 | 31 | 22 | 15 | 204 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through predictable exchanges with gender, the object case, case chunks, *pan* and *pani*, the vocative and the past tense with gender | Tells what happened with the right aspect; all singular cases with their stem changes; the plural for groups with men; motion verbs | Independent on familiar topics: plural cases, the conditional, *żeby*, the passive and impersonal forms, spelling rules | Follows news and argument: participles, nominal style, numbers in all cases, *podobno*; fast colloquial speech | Reads official and literary Polish; follows slang, regional speech and stand-up | Controls style, connotation, the spelling norm and variation |
| **Receptive vocabulary target, cumulative lemmas (planning numbers, as French D5)** | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media the learner can follow** | Learner-directed Polish, very slow, strong visuals, both subtitles | Slow, clear learner series, street interviews and children's TV with Polish subtitles | Vlogs, explainers and regional news at moderate speed | Normal-speed news, talk shows, podcasts, most series and films | Fast colloquial speech, stand-up and cabaret, slang, regional speech | Anything, including literary readings and dense debate |

**Total:** 226 concepts (grammar 90, vocabulary 43,
pronunciation 22, phrasing 49, register 22);
204 count for level-up (revision of 9 December 2026: nine added; resolution of the same day:
`ordinals-and-dates` re-levelled from B1 to A2; migration of the same day: `wiedziec-znac-umiec`
added). Of the ids, 103 are the shared ids of `can-do.md` §2 (all of them) and
the rest are Polish-specific. Nothing is authored yet.

**Why the shape differs.** Polish front-loads case morphology as Czech and German do: A1
can-dos need the object case, location and direction, *with*, the instrumental after *być* for
jobs, the genitive after *nie* and after numbers, and the vocative for address. A1 therefore
teaches these as chunks (`locative-basic`, `motion-to-places`, `genitive-of-negation`,
`to-jest-and-instrumental-chunks`) and the full singular paradigms come at A2 together with the
stem changes they trigger (`consonant-alternations`). Aspect arrives at A2 because telling what
happened needs it. The plural for groups with men (`virile-plural`) is A2, because it changes the
past tense, adjectives and numbers at once.

**Feed media** *(judgement)*: Polish has large public and commercial broadcasters and a large
creator scene [I], so A1–A2 clips can be real learner-directed or children's content with Polish
subtitles; from B1, vlogs and talk; regional speech from B2, tagged by region; dialect,
regional-language and strong-slang clips from C1, tagged so they never count as standard
evidence.

---

## Level by level

The can-do statements for each level are in `can-do.md` §1 and are not restated. Settings are
adapted to Polish life (a Żabka corner shop or a market, a tram ticket bought in an app, paying
with BLIK, a name-day greeting, the *działka* allotment, a registration office); the can-dos
themselves are unchanged. Each table lists the concepts of its level with their sources; the
implementation list has display names and can-do ids.

### A1: Breakthrough

Can-dos: `cando.a1.*` (`can-do.md` §1, A1).

**Concepts (61)**
- Grammar (28): `noun-gender-and-endings`, `no-articles`, `personal-pronouns-and-drop`, `byc-present`, `to-jest-and-instrumental-chunks`, `present-conjugation-types`, `negation-nie-and-double`, `case-system-intro`, `nominative-plural-basic`, `accusative-singular`, `genitive-of-negation`, `adjective-agreement-basic`, `possessives-moj-twoj`, `demonstratives-ten-ta-to`, `yes-no-questions-czy`, `question-words`, `locative-basic`, `motion-to-places`, `genitive-after-quantities`, `instrumental-z`, `vocative-in-address`, `modal-verbs`, `lubic-and-podobac-sie`, `reflexive-sie`, `past-tense-gender`, `imperative-basic`, `motion-verbs-isc-jechac`, `conjunctions-i-a-ale`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (10): `letter-sound-correspondence`, `sibilant-series`, `soft-consonants-and-i`, `y-vs-i-vowel`, `nasal-vowels`, `penultimate-stress`, `voicing-assimilation`, `alphabet-and-spelling-aloud`, `question-intonation`, `typing-polish-diacritics`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `pan-pani-formal`, `everyday-spoken-forms`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `noun-gender-and-endings` | grammar | Masculine (consonant), feminine (-a, and some soft consonants such as -ść) and neuter (-o, -e, -ę, -um) guessed from the ending, with exceptions such as mężczyzna and kolega learnt with each noun | — | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I] |
| `no-articles` | grammar | Polish has no articles; word order and ten, ta, to do some of the work of the | `noun-gender-and-endings` | SAD [I] |
| `personal-pronouns-and-drop` | grammar | ja, ty, on, ona, ono, my, wy, oni, one; the verb ending already shows the person, so pronouns appear only for emphasis | `noun-gender-and-endings` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `byc-present` | grammar | jestem, jesteś, jest, jesteśmy, jesteście, są; nie ma for there is not, as a chunk | `personal-pronouns-and-drop` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `to-jest-and-instrumental-chunks` | grammar | to jest with the basic form for pointing, and być with the instrumental of a job or role noun (-em, -ą), learnt as chunks before the instrumental is taught | `byc-present` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; chunk-first placement *(judgement)* |
| `present-conjugation-types` | grammar | The -m, -sz type (mam, czytam), the -ę, -isz or -ysz type (mówię, robię) and the -ę, -esz type (piszę, idę, pracuję), each learnt from its first- and second-person forms | `byc-present` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I] |
| `negation-nie-and-double` | grammar | nie before the verb, written apart from it, and double negation with nikt, nic, nigdy, nigdzie | `present-conjugation-types` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: nie-negation at A1; "nigdy nie" first listed at A2] |
| `case-system-intro` | grammar | Why endings change, which question each case answers (kto, co, kogo, czego, komu, z kim, o czym), and the promise that chunks come before tables | `noun-gender-and-endings` | launch-languages.md §3 (planning id) [V-doc]; *(judgement)* |
| `nominative-plural-basic` | grammar | The frequent non-personal plural endings (-y, -i, -e, -a) and the irregular ludzie and dzieci; the plural for groups of men comes at A2 | `noun-gender-and-endings` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `accusative-singular` | grammar | Direct objects: -a becomes -ę for feminines, masculine people and animals take -a (brat, brata), things and neuters do not change; after mieć, lubić, chcieć, kupić | `case-system-intro` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I] |
| `genitive-of-negation` | grammar | A negated verb takes its object in the genitive, met first as chunks: nie with mieć, and nie ma for there is not, with a genitive noun or go | `negation-nie-and-double`, `accusative-singular` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; chunk-first placement *(judgement)* |
| `adjective-agreement-basic` | grammar | -y or -i, -a and -e in the basic and object forms of the singular (dobry, dobra, dobre; dobrą kawę) | `accusative-singular` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `possessives-moj-twoj` | grammar | mój, twój, jego, jej, nasz, wasz, ich in the basic and object forms | `adjective-agreement-basic` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `demonstratives-ten-ta-to` | grammar | ten, ta, to for this, that and often the; tamten for that one; to jest for this is | `no-articles` | SAD [I] |
| `yes-no-questions-czy` | grammar | czy at the start of a written yes/no question; in speech often a statement with a rising melody; tak, and no as the everyday yes; the tag questions prawda? and nie? | `present-conjugation-types` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; [I] |
| `question-words` | grammar | co, kto, gdzie, skąd, dokąd (often gdzie in speech), kiedy, jak, ile, dlaczego and the spoken czemu, który, jaki, czyj | `yes-no-questions-czy` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `locative-basic` | grammar | w or na with the locative for where something is, learnt as chunks (w domu, w pracy, w Polsce, na poczcie, na uczelni), and which places take na | `case-system-intro` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; chunk-first placement *(judgement)* |
| `motion-to-places` | grammar | do with the genitive and na with the object form for going somewhere, as chunks (do domu, do pracy, na pocztę) | `locative-basic` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; chunk-first placement *(judgement)* |
| `genitive-after-quantities` | grammar | ile, dużo, mało, trochę and numbers from five with the genitive, as chunks (pięć złotych, dużo ludzi); 22 to 24 and the like keep the plural (the złote type) before the genitive is taught | `nominative-plural-basic`, `case-system-intro` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `instrumental-z` | grammar | z with the instrumental for with (z kolegą, z mlekiem) and the frequent ze mną and z tobą | `case-system-intro` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: instrumental after z as noun modifier first listed at A2; Okiri A1 is the chunk-first placement] |
| `vocative-in-address` | grammar | The vocative in the address forms heard daily (panie Tomaszu, pani Aniu, mamo, Kasiu); the basic form of a first name in casual address accepted | `case-system-intro` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: wołacz first listed at A2; Okiri A1 is the chunk-first placement]; OpenSubtitles ranks [V computed] |
| `modal-verbs` | grammar | chcieć, móc, musieć, mieć for be supposed to, and the impersonal trzeba and można, with the infinitive | `present-conjugation-types` | PSO A1 [I] |
| `lubic-and-podobac-sie` | grammar | lubić for liking, podobać się with mi for liking how something looks, smakować for food | `modal-verbs` | PSO [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: dative with podobać się first listed at A2; lubić not listed; Okiri A1 is the chunk-first placement] |
| `reflexive-sie` | grammar | Verbs with się (nazywać się, uczyć się, podobać się) and where się sits: never first, usually next to its verb, before or after it; clause-final after the verb is normal | `present-conjugation-types` | SAD [I] |
| `past-tense-gender` | grammar | -łem, -łam, -łeś, -łaś, -ł, -ła, -ło: the speaker's gender shows in the first and second person (byłem, byłam) | `byc-present` | launch-languages.md §3 (planning id) [V-doc]; PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `imperative-basic` | grammar | The imperatives of service and instructions (chodź, zobacz, poczekaj), proszę with an infinitive, and niech pan or niech pani for polite commands | `present-conjugation-types` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: tryb rozkazujący first listed at A2; Okiri A1 is the chunk-first placement] |
| `motion-verbs-isc-jechac` | grammar | iść on foot and jechać by vehicle, with the future pójdę and pojadę | `present-conjugation-types` | PSO A1 [I]; SAD [I] |
| `conjunctions-i-a-ale` | grammar | Joining with i, a, ale, albo and lub; a as the light contrast (a ty?); też and także for also | — | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life, each with its gender | `noun-gender-and-endings` | Frequency list |
| `numbers-time` | vocabulary | Numbers, dwa and dwie, złoty, złote and złotych, mieć ... lat for age, and clock times as chunks (o with the ordinal: o piątej), the ordinal taught at A2 | `genitive-after-quantities` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `family-vocab` | vocabulary | Family members, with the affectionate forms families use (mama, tata, babcia, dziadek) | `possessives-moj-twoj` | CEFR |
| `food-drink-vocab` | vocabulary | Foods, drinks and meals as on menus and shopping lists | `accusative-singular` | CEFR |
| `home-vocab` | vocabulary | Rooms, furniture and household objects | `locative-basic` | CEFR |
| `colors-vocab` | vocabulary | Basic colours as agreeing adjectives | `adjective-agreement-basic` | CEFR |
| `body-vocab` | vocabulary | Parts of the body, with the irregular plurals ręce, oczy, uszy | `noun-gender-and-endings` | CEFR; [I] |
| `clothing-vocab` | vocabulary | Everyday clothes, sizes and colours when shopping | `accusative-singular` | CEFR |
| `weather-vocab` | vocabulary | Weather words and sentences without a subject (pada; zimno and ciepło as predicative adverbs) | — | CEFR; [I] |
| `places-town-vocab` | vocabulary | Shops, services and places as named on signs, with w or na | `locative-basic` | CEFR |
| `directions-vocab` | vocabulary | w lewo, w prawo and prosto for turning and going on (na lewo also for the side something is on), and obok and naprzeciwko as fixed chunks inside instructions; their cases come at A2, and za and przed for location or direction in two-way-prepositions | `imperative-basic` | CEFR |
| `jobs-vocab` | vocabulary | Job titles with their long-established feminine forms (nauczyciel and nauczycielka) | `noun-gender-and-endings`, `to-jest-and-instrumental-chunks` | CEFR; [I] |
| `days-months-seasons` | vocabulary | Days, months and seasons, written lower case, w and we with the object form for days (we wtorek), the Slavic month names (styczeń, luty), and a date as a fixed chunk (day ordinal in -ego, month in the genitive, the stycznia type) for a birthday and today; ordinals as a system at A2 | `locative-basic`, `accusative-singular` | CEFR; [I] |
| `common-adjectives` | vocabulary | Frequent adjectives, including fajny | `adjective-agreement-basic` | CEFR |
| `common-verbs` | vocabulary | The most frequent verbs with their type and aspect partner marked | `present-conjugation-types` | Frequency list |
| `letter-sound-correspondence` | pronunciation | Spelling matches sound: cz, sz, rz, ch, dz, dż; ó said like u, rz like ż, h like ch; ł said like English w and w like v | — | DUN [I]; PWN [I] |
| `sibilant-series` | pronunciation | s, sz, ś; z, ż, ź; c, cz, ć; dz, dż, dź: three places of articulation that change words, practised as minimal pairs | `letter-sound-correspondence` | launch-languages.md §3 (planning id) [V-doc]; DUN [I] |
| `soft-consonants-and-i` | pronunciation | The soft consonants written with an accent before a consonant or at the end, and with a following i before a vowel (ś in coś, si in siostra) | `sibilant-series` | DUN [I] |
| `y-vs-i-vowel` | pronunciation | y as a vowel of its own, distinct from i (być and bić) | `letter-sound-correspondence` | DUN [I] |
| `nasal-vowels` | pronunciation | ą and ę as nasal vowels before s, sz, w and similar, as a vowel plus a nasal consonant at the place of the following stop or affricate (m, n, ń or ŋ: ręka, kąt), denasalised before l and ł, and the ę at the end of a word said as e in everyday speech (idę, się) | `letter-sound-correspondence` | DUN [I]; MAD [I] |
| `penultimate-stress` | pronunciation | Main stress on the second-last syllable, moving when an ending adds a syllable; the careful exceptions are left for A2 | — | DUN [I] |
| `voicing-assimilation` | pronunciation | Voiced consonants said voiceless at the end of a word and before voiceless ones, and w and rz said voiceless after a voiceless consonant (twój, przy) | `letter-sound-correspondence` | DUN [I] |
| `alphabet-and-spelling-aloud` | pronunciation | Letter names, the letters with diacritics (ą, ć, ę, ł, ń, ó, ś, ź, ż) spoken, and the symbols needed to spell an email address | `letter-sound-correspondence` | CEFR; [I] |
| `question-intonation` | pronunciation | A rise at the end of yes/no questions without czy, and a fall in question-word questions | `yes-no-questions-czy`, `penultimate-stress` | DUN [I] |
| `typing-polish-diacritics` | pronunciation | Typing ą ć ę ł ń ó ś ź ż on the iOS Polish keyboard (long press) and the Polish programmer's layout (right Alt plus the base letter; ź on right Alt + x), and when chat without diacritics is accepted | `letter-sound-correspondence`, `alphabet-and-spelling-aloud` | `docs/languages/pl.md` §2.3 [V-doc]; [I]; added 9 Dec 2026 |
| `introducing-yourself` | phrasing | Name, origin, where you live, age, job and languages, and asking the same of others with ty or with pan and pani | `byc-present`, `question-words`, `greetings-politeness`, `pan-pani-formal` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like and dislike with lubić, podobać się and nie lubić | `lubic-and-podobac-sie` | CEFR (as French D3) |
| `everyday-transactions` | phrasing | Ordering, asking prices, buying and paying, with poproszę, chciałbym or chciałabym as a chunk, and proszę in its several uses | `numbers-time`, `modal-verbs`, `accusative-singular` | CEFR |
| `simple-online-posts` | phrasing | Short posts about what you did or liked, reacting to posts, and the field labels of Polish forms (imię, nazwisko, data urodzenia) | `introducing-yourself`, `likes-and-dislikes`, `past-tense-gender` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, number, price, time or place from a sign, notice or another person | `numbers-time`, `locative-basic` | CEFR (as French D9) |
| `greetings-politeness` | register | dzień dobry until evening, dobry wieczór, cześć and hej, do widzenia, na razie and pa, dziękuję and dzięki, proszę, przepraszam | — | CEFR; [I] |
| `pan-pani-formal` | register | pan, pani and państwo with third-person verbs to strangers, older people and at work (pan or pani with a 3sg verb); ty with friends, family and children; who offers ty first | `personal-pronouns-and-drop`, `present-conjugation-types` | launch-languages.md §3 (planning id) [V-doc]; PSO A1 [I] |
| `everyday-spoken-forms` | register | The spoken forms in almost every clip: no and dobra, spoko, dzięki, czemu, gdzie for where to, and the everyday e for final ę; heard from the first week and accepted in casual tasks | `greetings-politeness` | OpenSubtitles ranks [V computed]; [I] |

**Placement.** Six choices are mine *(judgement)*:
- **Cases as chunks first.** `locative-basic`, `motion-to-places`, `genitive-after-quantities`,
  `genitive-of-negation`, `instrumental-z` and `to-jest-and-instrumental-chunks` teach the
  frequent preposition-plus-case and verb-plus-case chunks before any paradigm, as `de.md` and
  `cs.md` do. `case-system-intro` is a short orientation, not a table.
- **The genitive of negation at A1** (`genitive-of-negation`): *nie mam* and *nie ma* are among
  the most frequent chunks in speech [I], and a learner who keeps the object form after *nie* is
  understood but sounds wrong in the first conversation.
- **The instrumental after *być* at A1**: introducing yourself needs *być* with the instrumental
  of a job noun (*-em*, *-ą*); it is taught as a chunk, and `instrumental-case-full` (A2) explains it.
- **The vocative at A1** (`vocative-in-address`): *panie* alone ranks 118 in the subtitle list
  [V computed], and address to *pan* with a first name uses it daily. Casual address with the
  basic form of a first name (*Kasia* for *Kasiu*) is common [I] and accepted.
- **`pan-pani-formal` at A1**, with third-person verbs: it is the default to any adult stranger,
  so it cannot wait for a formal-register concept.
- **The past tense with gender at A1** (`past-tense-gender`), for `cando.a1.online`; the
  speaker's own gender shows in *byłem* and *byłam*, so learners choose their form at
  onboarding. Aspect waits for A2.

### A2: Waystage

Can-dos: `cando.a2.*` (`can-do.md` §1, A2).

**Concepts (46)**
- Grammar (24): `aspect-pairs`, `future-tense`, `genitive-case`, `dative-case`, `locative-case-full`, `consonant-alternations`, `instrumental-case-full`, `pronoun-case-forms`, `virile-plural`, `plural-cases-basic`, `adjective-declension-singular`, `motion-verbs-determinate`, `comparative-superlative`, `dative-experiencer`, `subordinators-basic`, `conditional-polite`, `numerals-and-case`, `time-expressions`, `relative-ktory`, `diminutives`, `imperative-full-and-niech`, `powinien-should`, `adverbs-from-adjectives`, `ordinals-and-dates`.
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `holidays-and-customs-vocab`, `wiedziec-znac-umiec`.
- Pronunciation (3): `nasal-vowel-variants`, `consonant-clusters`, `stress-exceptions-and-variation`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did`.
- Register (3): `polite-requests`, `informal-messages`, `titles-and-address`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `aspect-pairs` | grammar | Imperfective for process and repetition, perfective for one completed result; pairs made with a prefix (robić, zrobić), a suffix change (kupować, kupić) or another stem (brać, wziąć; mówić, powiedzieć) | `past-tense-gender` | launch-languages.md §3 (planning id) [V-doc]; PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: aspect as a category at A2, lexical at A1, formation rules at B1] |
| `future-tense` | grammar | będę with an imperfective infinitive or -ł form (both standard), and the present forms of a perfective verb as its future (zrobię) | `aspect-pairs` | PSO A1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: simple and compound future listed at A1; Okiri A2 placement is its own]; SAD [I] |
| `genitive-case` | grammar | Singular genitive forms after do, z, od, u, bez, dla, obok and for possession, with the masculine -a or -u learnt with each noun | `motion-to-places`, `genitive-after-quantities`, `genitive-of-negation` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: genitive functions already at A1, extended at A2] |
| `dative-case` | grammar | Singular dative forms after dzięki and wbrew, and with dać, pomagać, dziękować, wierzyć | `accusative-singular` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `locative-case-full` | grammar | Singular locative endings (-e, -u, -i or -y) after w, na, o, przy and po | `locative-basic` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `consonant-alternations` | grammar | The stem changes that come with the -e ending and elsewhere: r and rz, t and ci, k and c, ł and l, a and e, o and ó (siostra and siostrze, ręka and ręce, Kraków and w Krakowie, miasto and w mieście) | `locative-case-full` | SAD [I]; DUN [I] |
| `instrumental-case-full` | grammar | Singular instrumental -em and -ą after z, przed, za, nad, pod, między, for means (jechać autobusem) and after być | `instrumental-z`, `to-jest-and-instrumental-chunks` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `pronoun-case-forms` | grammar | Short and long forms (mi and mnie, cię and ciebie, go and jego, mu and jemu) and the n- after prepositions (z nim, do niej, dla niego) | `reflexive-sie`, `dative-case` | PSO A2 [I]; SAD [I] |
| `virile-plural` | grammar | The masculine personal plural: oni and one, byli and były, adjectives in -i or -y with a stem change (mili, dobrzy, polscy), nouns in -i, -y or -owie (studenci, Polacy, panowie) | `nominative-plural-basic`, `past-tense-gender`, `adjective-agreement-basic` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I] |
| `plural-cases-basic` | grammar | Plural location, with and for forms in frequent chunks (w sklepach, z dziećmi, dla dzieci) | `nominative-plural-basic` | PSO A2 [I] |
| `adjective-declension-singular` | grammar | Adjective endings in every singular case, including the surnames in -ski and -ska that decline like adjectives | `adjective-agreement-basic`, `genitive-case` | PSO A2 [I] |
| `motion-verbs-determinate` | grammar | iść and chodzić, jechać and jeździć, lecieć and latać; prefixed motion verbs (przyjść, wyjść, wejść, pojechać) | `motion-verbs-isc-jechac`, `aspect-pairs` | PSO A2 [I]; SAD [I] |
| `comparative-superlative` | grammar | -szy and -ejszy, naj- for the superlative, niż and od for than, bardziej and najbardziej, and lepszy, gorszy, większy, mniejszy | `adjective-declension-singular` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `dative-experiencer` | grammar | Feelings and states with a dative person: a dative pronoun with a predicative adverb (mi with zimno or przykro), chcieć się, podobać się and smakować | `dative-case`, `pronoun-case-forms` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `subordinators-basic` | grammar | że, bo, ponieważ, kiedy, gdy, jak, jeśli and jeżeli, with the comma before them, and żeby or aby with an infinitive for purpose with the same subject, as a chunk | `conjunctions-i-a-ale` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; PWN [I] |
| `conditional-polite` | grammar | chciałbym or chciałabym, mógłby pan, czy mogłaby pani as polite units before the full conditional at B1 | `modal-verbs`, `past-tense-gender` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: tryb przypuszczający at A2]; OpenSubtitles ranks [V computed] |
| `numerals-and-case` | grammar | One agrees; numbers ending in two to four, except 12 to 14, take the nominative plural; every other number from five up, including 12 to 14 and compounds ending in one, takes the genitive plural, with a neuter singular verb when the numeral is the subject; dwa, dwie and dwaj or dwóch for men; ages with lat; prices | `genitive-case`, `virile-plural` | PSO A2 [I] |
| `time-expressions` | grammar | w poniedziałek, w weekend, o piątej, za godzinę, tydzień temu, od ... do, przez dwa dni, and the case behind each | `locative-case-full` | PSO A2 [I] |
| `relative-ktory` | grammar | który agreeing with its noun in gender and number, with its case from its own clause; the spoken co as a relative recognised | `subordinators-basic` | PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: który as relative conjunction first listed at B1]; [I] |
| `diminutives` | grammar | -ek, -ka, -ko, -eczek and -eczka, frequent in speech for small things, affection and politeness (chwileczkę, kawka, piwko), and the everyday first names (Kasia, Tomek); recognised, and formed from known bases | `noun-gender-and-endings` | SAD [I] |
| `imperative-full-and-niech` | grammar | Forming the imperative from the present stem (no ending, -j, -ij), the first-person plural for let's and the second-person plural; niech with the third person for polite commands and wishes; oby for wishes recognised | `imperative-basic`, `aspect-pairs` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; added 9 Dec 2026 |
| `powinien-should` | grammar | powinienem, powinnam, powinien, powinna, powinni: should, with gender endings like the past tense; the impersonal powinno się; the past with był recognised | `modal-verbs`, `past-tense-gender` | PSO A2 [I]; OpenSubtitles ranks [V computed 9 Dec 2026]; added 9 Dec 2026 |
| `adverbs-from-adjectives` | grammar | Adverbs in -o and in -e or -ie from adjectives, with the stem changes (szybko, dobrze, źle), their comparatives in -ej and the irregular lepiej and gorzej, and the predicative adverbs of states | `adjective-agreement-basic` | PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: adverbs formed from adjectives listed under word formation at B2; only comparison of adverbs at A2]; SAD [I]; added 9 Dec 2026 |
| `ordinals-and-dates` | grammar | Ordinals as a system and in dates (ósmego grudnia), który for asking the date, years read with ordinals (recognised), oba, obie and obaj, and the collective numerals with children and mixed groups (dwoje dzieci); re-levelled from B1 on 9 Dec 2026 | `numerals-and-case` | PSO A2 [I]; re-levelled from B1 on 9 Dec 2026 *(judgement)* |
| `shopping-money-vocab` | vocabulary | Shops, quantities, prices, offers and paying by card or phone | `everyday-transactions` | CEFR |
| `travel-transport-vocab` | vocabulary | Tickets, apps, platforms, delays and announcements | `motion-verbs-determinate` | CEFR |
| `health-vocab` | vocabulary | Illness and pain (boleć with the person in the object form; czuć się), the doctor and the pharmacy | `body-vocab`, `dative-experiencer` | CEFR; [I] |
| `daily-routine-vocab` | vocabulary | The day's routine verbs, many with się | `reflexive-sie` | CEFR |
| `leisure-sports-vocab` | vocabulary | Hobbies, sports, football and volleyball, the allotment and going out | `likes-and-dislikes` | CEFR; [I] |
| `describing-people` | vocabulary | Appearance and character | `adjective-declension-singular` | CEFR |
| `feelings-vocab` | vocabulary | Feelings and moods, many with a dative person | `dative-experiencer` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Forests, mountains, lakes, the sea, plants and animals | `locative-case-full` | CEFR |
| `holidays-and-customs-vocab` | vocabulary | Wigilia and its customs, Easter, All Saints' Day, imieniny and the name-day wish, and what is expected of a guest at each | `days-months-seasons`, `food-drink-vocab` | CEFR; [I]; added 9 Dec 2026 |
| `wiedziec-znac-umiec` | vocabulary | The three verbs English and Romance speakers merge into know: wiedzieć for a fact (with że, czy or a question word), znać for a person, place or thing (with the object form), umieć for a skill (with an infinitive), kept apart from móc for being able | `modal-verbs`, `accusative-singular`, `genitive-of-negation` | SAD [I]; added 9 Dec 2026 (migration, STANDARD §3.3 `v-confusable-verbs`) *(judgement)* |
| `nasal-vowel-variants` | pronunciation | How ą and ę sound before each kind of consonant, the final ą kept nasal (idą), and the everyday e for final ę accepted everywhere | `nasal-vowels` | DUN [I]; MAD [I] |
| `consonant-clusters` | pronunciation | Long clusters (wszystko, pstrąg, chrząszcz) said without inserted vowels | `sibilant-series`, `voicing-assimilation` | DUN [I] |
| `stress-exceptions-and-variation` | pronunciation | The careful stress: antepenultimate in past -liśmy and -liście, in the conditional singular and 3pl (-łbym, -łbyś, -łby, -liby) and in -yka and -ika loans (matematyka); fourth from the end in the conditional -libyśmy and -libyście; the everyday second-last stress accepted throughout | `penultimate-stress` | DUN [I]; PWN [I] |
| `everyday-connectors` | phrasing | i, a, ale, bo, więc, potem and później to join simple sentences | `subordinators-basic` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining with a reason, suggesting a time and place, with mieć ochotę na and może with a first-person plural future | `conditional-polite`, `time-expressions` | CEFR; [I] |
| `online-transactions` | phrasing | Booking, ordering and registering online, and the confirmation messages | `simple-online-posts`, `everyday-transactions` | CEFR (as French D9) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, message or announcement with pisać, że | `relaying-simple-information`, `subordinators-basic` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think, suggesting with zróbmy, chodźmy and może, agreeing and dividing up a simple task | `conditional-polite`, `imperative-basic` | CEFR (as French D9) |
| `telling-what-you-did` | phrasing | A short series of past events about the weekend, a trip or work, with the right aspect for each event | `past-tense-gender`, `aspect-pairs`, `everyday-connectors` | CEFR |
| `polite-requests` | register | Requests with the conditional and pan or pani, czy mógłby pan, proszę pana or pani, and the softening chwileczkę | `conditional-polite`, `pan-pani-formal` | CEFR; [I] |
| `informal-messages` | register | Short chats as Poles type them, often without diacritics, with frequent abbreviations (nwm, pzdr, xD) | `everyday-spoken-forms`, `simple-online-posts` | CEFR; [I] |
| `titles-and-address` | register | pan and pani with a first name, surname or title (pani Aniu, panie doktorze, pani profesor), surnames that do or do not decline (pani Nowak, pana Nowaka), and when first names alone are fine | `vocative-in-address`, `pan-pani-formal` | PSO A2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: vocative at A2]; [I] |

**Placement.** A2 is the case and aspect band: every singular case with the stem changes it
triggers, aspect pairs and the future, motion verbs, numbers with case, and the plural for groups
with men. `consonant-alternations` is its own concept because the same changes (*siostra* and
*siostrze*, *Kraków* and *w Krakowie*) recur in the locative, the dative, adjectives and verbs,
and learners who know them stop memorising each form *(judgement)*. `diminutives` sits at A2
because diminutives and pet forms of names are among the most frequent derived forms in everyday
speech [I]. `titles-and-address` is a register id because address with *pan* and *pani* plus a
first name, surname or title is used far more than in English-speaking countries [I].

### B1: Threshold

Can-dos: `cando.b1.*` (`can-do.md` §1, B1).

**Concepts (45)**
- Grammar (21): `conditional-full`, `if-clauses-jesli-gdyby`, `zeby-clauses`, `plural-declension-full`, `passive-and-impersonal`, `passive-participles`, `aspect-in-narrative-and-commands`, `prefixed-verbs-meaning`, `indefinite-and-negative-pronouns`, `indirect-speech-and-questions`, `verbal-nouns-nie`, `connector-adverbs`, `word-order-and-emphasis`, `reflexive-swoj`, `verb-government`, `mobile-person-endings-recognition`, `spelling-o-u-rz-z-ch-h`, `two-way-prepositions`, `time-clauses-zanim-dopoki`, `reflexive-siebie-and-reciprocals`, `causation-kazac-pozwolic`.
- Vocabulary (6): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `everyday-slang-and-loans`.
- Pronunciation (3): `connected-speech-reductions`, `intonation-patterns`, `assimilation-across-words`.
- Phrasing (12): `discourse-particles`, `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `spoken-vs-written-polish`, `indirect-politeness`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `conditional-full` | grammar | -bym, -byś, -by, -byśmy, -byście with the -ł form in all persons, the by that can move to an earlier word in speech, and the past conditional recognised | `conditional-polite` | PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I] |
| `if-clauses-jesli-gdyby` | grammar | jeśli, jeżeli and the spoken jak for real conditions; gdyby with its person forms (gdybym, gdybyś) for unreal ones | `conditional-full`, `subordinators-basic` | PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `zeby-clauses` | grammar | żeby and aby with person forms for purpose, wishes and requests (żeby with the -ł form and a person ending, as żebyś, for a different subject) | `conditional-full` | PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: żeby already in the A2 conjunction list]; OpenSubtitles ranks [V computed] |
| `plural-declension-full` | grammar | All plural case endings of nouns and adjectives in writing: the genitive plural in -ów, -i, -y or no ending, and the object form of men's plurals that looks like the genitive | `plural-cases-basic`, `virile-plural`, `adjective-declension-singular` | PSO B1 [I] |
| `passive-and-impersonal` | grammar | The impersonal -no and -to forms (zrobiono, powiedziano) and the impersonal się with a 3sg verb, also on signs, produced; być or zostać with a passive participle recognised here and produced in passive-participles | `reflexive-sie`, `past-tense-gender` | PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: strona bierna and formy bezosobowe, both "w ograniczonym zakresie", first listed at B2]; SAD [I] |
| `passive-participles` | grammar | -ny, -ony and -ty participles, the short forms of signs and notices (zamknięte, otwarte, zajęte), and the być or zostać passive built from them | `passive-and-impersonal` | PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: imiesłowy przymiotnikowe czynne i bierne first listed at B2] |
| `aspect-in-narrative-and-commands` | grammar | Aspect choice in past narratives, the imperfective in negative commands (nie with an imperfective imperative) and the perfective in one-off requests | `aspect-pairs`, `imperative-basic` | PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: aspect use at B1]; SAD [I] |
| `prefixed-verbs-meaning` | grammar | How prefixes change meaning as well as aspect (pisać, napisać, podpisać, przepisać, zapisać) | `aspect-pairs` | SAD [I] |
| `indefinite-and-negative-pronouns` | grammar | ktoś, coś, gdzieś, kiedyś, jakiś, ktokolwiek, cokolwiek, byle, nikt, nic | `negation-nie-and-double` | PSO B1 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `indirect-speech-and-questions` | grammar | The original tense kept in reported speech, że for statements and czy for reported yes/no questions | `subordinators-basic` | PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09: mowa niezależna i zależna first listed at B2; czy as conjunction at A2] |
| `verbal-nouns-nie` | grammar | -nie and -cie nouns from verbs (czytanie, gotowanie, picie) | `passive-participles` | SAD [I] |
| `connector-adverbs` | grammar | więc, dlatego, jednak, zatem, mimo to, and przecież for what both speakers already know | `subordinators-basic` | PSO B1 [I]; [I] |
| `word-order-and-emphasis` | grammar | Known information first and new information last, and the marked orders of speech | `reflexive-sie` | SAD [I] |
| `reflexive-swoj` | grammar | swój for the subject's own, where jego or jej would mean someone else's | `possessives-moj-twoj` | PSO A2 for swój, B1 for siebie and się [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `verb-government` | grammar | Verbs with a fixed case or preposition (czekać na, pytać o, bać się, szukać, potrzebować, interesować się, zależeć na), learnt as units, and the partitive genitive after perfective verbs of taking and consuming (napić się, kupić with a mass noun) | `dative-case`, `genitive-case`, `instrumental-case-full` | PSO B1 [I] |
| `mobile-person-endings-recognition` | grammar | The past-tense person ending moved onto an earlier word in casual speech (-ś or -śmy on gdzie, co or że, so that gdzieś can mean where you), recognition only | `past-tense-gender` | SAD [I]; [I] |
| `spelling-o-u-rz-z-ch-h` | grammar | Choosing ó or u, rz or ż, ch or h from word families (stół and stoły, morze and morski) and the core lists | `letter-sound-correspondence`, `consonant-alternations` | PWN [I]; RJP [I] |
| `two-way-prepositions` | grammar | Location, direction and source: w or na with the locative for where; do with the genitive (w-places) or na with the object form (na-places) for where to, w with the object form only in fixed chunks (w prawo, w góry); nad, pod, przed, za and między with the instrumental for where and the object form for where to; z, od, spod and zza with the genitive for where from; the posture and placement pairs stać and stawiać, leżeć and kłaść, wisieć and wieszać | `locative-case-full`, `instrumental-case-full`, `motion-verbs-determinate` | PSO B1 [I]; SAD [I]; added 9 Dec 2026 |
| `time-clauses-zanim-dopoki` | grammar | zanim, dopóki with its nie, odkąd, aż, jak tylko and gdy, with the aspect each usually takes | `subordinators-basic`, `aspect-pairs` | PSO B2 for zanim, C1 for dopóki and aż [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I]; added 9 Dec 2026 |
| `reflexive-siebie-and-reciprocals` | grammar | The reflexive pronoun in every case (siebie, sobie, sobą), się for each other, and siebie nawzajem and jeden drugiego for an explicit reciprocal | `reflexive-sie`, `pronoun-case-forms` | SAD [I]; added 9 Dec 2026 |
| `causation-kazac-pozwolic` | grammar | Getting someone to act: kazać and pozwolić with a dative person and an infinitive, dać with an infinitive for let, and zmusić with the object form and do | `dative-case`, `modal-verbs` | SAD [I]; added 9 Dec 2026 |
| `work-and-study-vocab` | vocabulary | Workplaces, schooling, applications and meetings | `everyday-connectors` | CEFR |
| `technology-internet-vocab` | vocabulary | Devices, apps and online life, with English loans and their Polish endings | `online-transactions` | CEFR |
| `housing-vocab` | vocabulary | Renting, blocks of flats and older buildings, bills and repairs | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Offices, forms, registration and the PESEL number as word fields | `polite-requests` | CEFR; [I] |
| `false-friends` | vocabulary | Words that mislead, keyed by native language (contrast notes) | `everyday-vocab` | CEFR |
| `everyday-slang-and-loans` | vocabulary | spoko, luz, serio, ogarnąć, masakra, beka and other colloquial words heard in vlogs | `informal-messages` | OpenSubtitles ranks [V computed]; [I] |
| `connected-speech-reductions` | pronunciation | The reductions of fast speech (jest said without t, w ogóle shortened, clusters simplified), never required; recognition only | `nasal-vowel-variants`, `consonant-clusters` | DUN [I] |
| `intonation-patterns` | pronunciation | Falling statements, rising questions, lists, and the melodies of surprise and politeness | `question-intonation` | DUN [I] |
| `assimilation-across-words` | pronunciation | Voicing across word boundaries and with one-letter prepositions (w kraju said with f, z domu) | `voicing-assimilation` | DUN [I] |
| `discourse-particles` | phrasing | no, przecież, chyba, właśnie, jakby, w sumie, czyli, weź and dobra as they shape everyday talk | `everyday-connectors` | [I]; OpenSubtitles ranks [V computed] |
| `spoken-fillers` | phrasing | yyy, no, wiesz, znaczy and jakby to hold the floor while thinking | `discourse-particles` | CEFR; [I] |
| `idioms` | phrasing | Frequent idioms of everyday speech | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or a film plot in order with najpierw, potem, w końcu | `telling-what-you-did`, `connector-adverbs` | CEFR |
| `expressing-opinion` | phrasing | myśleć, że; moim zdaniem; wydawać się with a dative and że; and asking for others' views | `subordinators-basic` | CEFR |
| `cause-and-consequence` | phrasing | Giving reasons and results with bo, ponieważ, dlatego, więc and przez to | `connector-adverbs` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely in a shop, office or flat | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Talking about plans and hopes with the future, the conditional and mieć nadzieję, że | `conditional-full`, `future-tense` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting and replying on social media and forums | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the main information of a clear text | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking with rozumieć, że in a czy question, and confirming details | `indirect-speech-and-questions` | CEFR |
| `informal-go-between` | phrasing | Relaying the main sense of what is said between people informally | `checking-understanding` | CEFR |
| `formal-register` | register | Formal letters and emails: Szanowni Państwo, Szanowna Pani, Z poważaniem, and Pozdrawiam for the semi-formal | `pan-pani-formal`, `polite-requests` | CEFR; [I] |
| `spoken-vs-written-polish` | register | What differs between everyday speech and the written standard (particles, reductions, co as a relative, colloquial words) and why writing keeps the standard | `everyday-spoken-forms`, `informal-messages` | [I] |
| `indirect-politeness` | register | Softening with the conditional, chyba, może, trochę and diminutives (na chwileczkę) | `conditional-full`, `polite-requests` | [I] |

**Placement.** B1 completes the case system for writing (`plural-declension-full`), the
conditional and *żeby*, and the passive with the impersonal *-no* and *-to* forms, which are far
more frequent in Polish news and notices than a literal passive [I]. `spelling-o-u-rz-z-ch-h` is
B1 because writing at this level needs it and word families make it learnable; the finer norm
points are C2. `mobile-person-endings-recognition` is recognition only: natives move the person
ending onto *gdzie* or *co* in casual speech, but a learner's standard form is never marked wrong.

### B2: Vantage

Can-dos: `cando.b2.*` (`can-do.md` §1, B2).

**Concepts (33)**
- Grammar (11): `passive-and-nominal-style`, `active-participles`, `conditional-past-and-concession`, `prefix-figurative-meanings`, `word-formation`, `irregular-and-mixed-nouns`, `correlative-structures`, `iterative-verbs-and-aspect-nuance`, `reported-speech-podobno`, `sie-and-clitic-placement`, `numeral-declension`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (2): `regional-standard-pronunciation`, `reading-aloud-standard`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (4): `professional-writing-register`, `everyday-colloquial-polish`, `media-register`, `feminine-titles-and-forms`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `passive-and-nominal-style` | grammar | The written passive, the -no and -to forms and nominalisations in news and reports | `passive-participles`, `verbal-nouns-nie` | SAD [I] |
| `active-participles` | grammar | -ący adjectival participles (pracujący, rosnący), the -ąc adverbial participle (idąc, mówiąc), and the -wszy form recognised (zrobiwszy) | `passive-participles` | PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09]; SAD [I] |
| `conditional-past-and-concession` | grammar | The conditional for past regret, and chociaż, choć, mimo że, nawet jeśli and aczkolwiek | `conditional-full` | PSO B2 [I] |
| `prefix-figurative-meanings` | grammar | Prefixed verbs with figurative meanings, and the się combinations for doing enough (najeść się, wyspać się) and for bursting into an action (rozpłakać się) | `prefixed-verbs-meaning` | SAD [I] |
| `word-formation` | grammar | Productive suffixes and prefixes (-ość, -anie, -ciel, -nik, -ski, -owy, nie-) and the augmentative -isko | `verbal-nouns-nie` | SAD [I] |
| `irregular-and-mixed-nouns` | grammar | Irregular paradigms (człowiek and ludzie, rok and lata, ręka and ręce, oko and oczy, dziecko and dzieci, przyjaciel), masculine nouns in -a, and loans in -um that do not change in the singular | `plural-declension-full` | PSO B2 [I] |
| `correlative-structures` | grammar | Correlative pairs (to, co; ten, kto; tam, gdzie; tak, żeby; tyle, ile; im ... tym with comparatives) | `indirect-speech-and-questions` | SAD [I] |
| `iterative-verbs-and-aspect-nuance` | grammar | Habitual verbs (bywać, and the rarer czytywać recognised) and finer choices of aspect | `aspect-in-narrative-and-commands` | SAD [I] |
| `reported-speech-podobno` | grammar | podobno and ponoć for it is said, rzekomo and jakoby for distance, and reporting verbs that show the speaker's stance | `indirect-speech-and-questions` | SAD [I]; [I] |
| `sie-and-clitic-placement` | grammar | The placement of się and short pronouns in longer sentences and their order together (mi się, go nie); drifting far from the verb in a long sentence is a style point, not an error | `word-order-and-emphasis`, `pronoun-case-forms` | SAD [I] |
| `numeral-declension` | grammar | Numbers in all cases (dwóch, trzem, pięcioma, stu, tysiąca), as written and read aloud, and the simplifications of speech | `ordinals-and-dates`, `plural-declension-full` | PSO B2 [V Dz.U. 2016 poz. 405 annex 1, eli.gov.pl, read 2026-12-09] |
| `news-and-media-vocab` | vocabulary | The vocabulary of news, broadcasting and the press | `everyday-admin-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | Government, the Sejm and Senate, elections, regions and public debate | `news-and-media-vocab` | CEFR; [I] |
| `business-and-economy-vocab` | vocabulary | Companies, markets, prices and the economy | `work-and-study-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Science, climate and the environment | `nature-and-animals-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Literature, film, music, theatre and games | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Growing vocabulary from roots, prefixes and suffixes, and guessing unknown words | `word-formation` | CEFR |
| `regional-standard-pronunciation` | pronunciation | The Kraków and Poznań voicing across words (brat ojca said with a voiced final t) beside the Warsaw voiceless pattern, and regional melodies; never marked wrong; recognition only | `assimilation-across-words`, `intonation-patterns` | DUN [I]; MAD [I] |
| `reading-aloud-standard` | pronunciation | The careful pronunciation of news reading and formal speech: nasal vowels, numbers and the careful stress of -liśmy and conditional forms | `nasal-vowel-variants`, `stress-exceptions-and-variation` | DUN [I] |
| `argument-connectors` | phrasing | po pierwsze, poza tym, co więcej, niemniej, w związku z tym, wynikać z | `connector-adverbs` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and opposing it | `conditional-past-and-concession` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, developing others' ideas and keeping a discussion moving | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | chyba, raczej, prawdopodobnie, do pewnego stopnia and the conditional to soften claims | `indirect-politeness` | CEFR |
| `online-collaboration` | phrasing | Working with several people online, linking contributions and handling disagreement | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing politely and defending a view | `expressing-opinion` | CEFR |
| `reformulating` | phrasing | czyli, to znaczy, innymi słowy, chodzić o to, że | `spoken-fillers` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from complex texts | `summarising-a-short-text`, `reported-speech-podobno` | CEFR |
| `structuring-an-argument` | phrasing | Laying out an argument with its advantages and disadvantages | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs (podjąć decyzję, zadać pytanie, wziąć pod uwagę, zwrócić uwagę) | `passive-and-nominal-style` | CEFR |
| `professional-writing-register` | register | Reports, applications and professional emails | `formal-register` | CEFR |
| `everyday-colloquial-polish` | register | Fast colloquial Polish of vlogs, podcasts and talk shows, followed and answered in kind | `spoken-vs-written-polish`, `everyday-slang-and-loans` | [I] |
| `media-register` | register | The styles of public and commercial broadcasters, online portals and tabloids, and how each signals its stance | `news-and-media-vocab` | [I] |
| `feminine-titles-and-forms` | register | Feminine job and title forms: the long-established (nauczycielka, pani doktor), the newer and debated (ministra, psycholożka), and how speakers choose; every choice presented as valid | `jobs-vocab`, `titles-and-address` | RJP [I]; [I] |

**Placement.** B2 is the written-Polish band: participles, nominal style, numerals in all cases,
and *podobno* for reported speech. `feminine-titles-and-forms` is a register concept because the
choice between, for example, *pani minister* and *ministra* is a live public debate [I]; Okiri
teaches what each form signals and treats every choice as valid.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-dos: `cando.c1.*` (`can-do.md` §1, C1).

**Concepts (24)**
- Grammar (3): `complex-sentence-architecture`, `colloquial-syntax`, `adverbial-participles-in-writing`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `colloquial-lexicon`.
- Pronunciation (2): `expressive-intonation`, `dialect-pronunciation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `regions-and-regional-languages`, `official-polish`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `complex-sentence-architecture` | grammar | Long sentences with several correlatives, participial phrases and embedded clauses, written and read | `correlative-structures`, `passive-and-nominal-style` | SAD [I] |
| `colloquial-syntax` | grammar | The syntax of real conversation: co as an all-purpose relative, a topic named first and picked up again with to or a pronoun, broken-off sentences | `everyday-colloquial-polish` | [I] |
| `adverbial-participles-in-writing` | grammar | Adverbial participle phrases used in writing, with the rule that they share the subject of the main clause | `active-participles` | PWN [I] |
| `academic-lexicon` | vocabulary | Academic and abstract vocabulary | `word-building` | CEFR |
| `proverbs-and-references` | vocabulary | Proverbs, sayings and shared cultural references, including film and cabaret quotations | `idioms` | CEFR; [I] |
| `synonym-precision` | vocabulary | Choosing between near-synonyms | `word-building` | CEFR |
| `colloquial-lexicon` | vocabulary | Slang and colloquial words (kasa, hajs, gadać, kumpel, wkurzać się) and their register | `everyday-colloquial-polish` | [I] |
| `expressive-intonation` | pronunciation | Intonation for irony, surprise, emphasis and attitude | `intonation-patterns` | CEFR |
| `dialect-pronunciation` | pronunciation | Recognising the main regional pronunciations, including Silesian, Podhale highland and Masovian speech and Kashubian-influenced Polish; recognition only | `regional-standard-pronunciation` | MAD [I] |
| `debate-and-persuasion` | phrasing | Persuading and debating complex subjects | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining cultural references and managing ambiguity | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Using idiom naturally and spontaneously | `idioms`, `colloquial-lexicon` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony, self-irony and understatement | `expressive-intonation` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and weighing viewpoints | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a vivid anecdote with timing and listener involvement | `sequencing-a-story` | CEFR |
| `synthesis-of-sources` | phrasing | Combining several sources into one account, attributing each claim | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, diminutive play and the styles of Polish cabaret and stand-up | `idioms`, `diminutives` | CEFR; [I] |
| `written-cohesion` | phrasing | Linking a long text with reference words, connectors and word order | `argument-connectors`, `sie-and-clitic-placement` | CEFR |
| `register-switching` | register | Moving between formal, neutral and colloquial Polish as the situation changes, including between pan or pani and ty | `formal-register`, `everyday-colloquial-polish` | CEFR |
| `online-tone-and-register` | register | Adapting tone and register to platform and audience online | `informal-messages`, `formal-register` | CEFR |
| `strong-language-awareness` | register | Recognising swearing, very frequent in casual speech and film, including its use as a filler, and how strong each word is; never taught for use; recognition only | `colloquial-lexicon` | CEFR; OpenSubtitles ranks [V computed] |
| `literary-and-journalistic-register` | register | The conventions of literary prose and of quality journalism | `active-participles`, `media-register` | CEFR |
| `regions-and-regional-languages` | register | The main dialect areas, Kashubian as a regional language with its own standard, Silesian and the debate over its status, highland speech, and the Polish of Lithuania, Ukraine and the diaspora; recognition only | `dialect-pronunciation` | [I] |
| `official-polish` | register | Reading letters and decisions from offices (tax, social insurance, registration) and explaining them in plain Polish | `everyday-admin-vocab`, `passive-and-nominal-style` | [I] |

**Placement.** C1 adds three Polish grammar ids (complex written sentences, the syntax of real
conversation, adverbial participles used in writing) and `colloquial-lexicon`,
`dialect-pronunciation`, `regions-and-regional-languages` and `official-polish`.
`strong-language-awareness` is recognition only: swearing is very frequent in casual speech and
in film [V computed: one common swear word ranks in the top 310 of the subtitle list], so
learners need to know how strong each word is, but Okiri never teaches it for use.

### C2: Mastery

Can-dos: `cando.c2.*` (`can-do.md` §1, C2).

**Concepts (17)**
- Grammar (3): `literary-forms-recognition`, `stylistic-word-order`, `orthography-and-norm-points`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `literary-forms-recognition` | grammar | The pluperfect (poszedł był), short adjectives (zdrów, gotów, rad), older case forms and the language of older literature, recognition only | `adverbial-participles-in-writing` | SAD [I] |
| `stylistic-word-order` | grammar | Marked orders for rhythm and emphasis across long sentences | `sie-and-clitic-placement`, `complex-sentence-architecture` | SAD [I] |
| `orthography-and-norm-points` | grammar | The points natives also look up: nie written together or apart, capitals and hyphens under the rules in force from 1 January 2026, commas, and the PWN and RJP guidance | `spelling-o-u-rz-z-ch-h`, `spoken-vs-written-polish` | RJP 2026 [V]; PWN [I] |
| `connotation-and-nuance` | vocabulary | The connotations of near-synonyms, including historically loaded words | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Rare, literary and dated words met in literature and essays | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Full control of stress, melody and the nasal vowels for fine distinctions of meaning | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following regional speech at natural speed; recognition only | `dialect-pronunciation` | CEFR |
| `allusion-and-wordplay` | phrasing | Understanding and making allusions and sophisticated wordplay | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining how a text presents facts and arguments, including slant and irony | `synthesis-of-sources`, `irony-and-understatement` | CEFR |
| `fine-modification` | phrasing | Conveying finer shades of meaning with particles, diminutives and degree words | `hedging-and-nuance`, `discourse-particles` | CEFR |
| `genre-conventions` | phrasing | The structure and style of reports, reviews, essays and complex letters | `written-cohesion`, `professional-writing-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings and emotional reactions online | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly that listeners hardly notice | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What regional, social and generational variation, and the choice of formal or colloquial Polish, signal | `regions-and-regional-languages`, `register-switching` | [I] |
| `institutional-and-diplomatic-register` | register | The register of institutions, diplomacy and formal public speech | `official-polish`, `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Polish and other norms of address, titles, directness and hospitality | `explaining-cultural-references`, `titles-and-address` | CEFR |

**Placement.** C2 reuses all the shared C2 ids and adds three Polish grammar ids: literary and
archaic forms for recognition, stylistic word order, and the spelling norm points natives also
look up, including the 2026 rules *(judgement)*.

---

## Vocabulary targets per level

**Official and research lists.**

| Level | Source | Size | Status |
|---|---|---|---|
| A1–C2 | PRG programmes and the state certificate requirements | topic and word lists | [I: existence from search snippets]; contents not read |
| spoken | SpokesBiz and the Spokes conversational corpora (PELCRA, University of Łódź) | over 650 h for SpokesBiz [V wiki.clarin-pl.eu SpokesBiz page, read 2026-12-09]; the wider Spokes collection about 1,024 h and 8.5M words, as reported by CLARIN-PL | [I: search snippets for the Spokes figures]; the open Hugging Face release is **CC BY-NC-ND 4.0** [V] |
| all | National Corpus of Polish (NKJP): about 1.5 billion words [V]; manually annotated 1M-word subcorpus **CC BY** [V] | written, spoken and web | counts from the 1M subcorpus usable commercially with attribution |
| all | KWJP frequency lists (IPI PAN), from the balanced Corpus of Contemporary Polish; fiction, factual and news; by lemma and by word form [V] | not stated | licence not stated on the page [V]; ask |
| subtitles | SUBTLEX-PL (Mandera et al., 2015): word and lemma frequencies, contextual diversity [I: search snippet] | not checked | "freely available for research purposes" per the paper [I: search snippet]; commercial terms unknown |
| subtitles | FrequencyWords 2018 `pl` (OpenSubtitles) | 237.3M tokens, 1,491,400 types [V computed] | **CC BY-SA 4.0** content, MIT code [V] |

**Okiri targets.** The same receptive targets as French (D5): about 1,000, 2,000, 3,000, 5,000,
8,000+ and 12,000+ cumulative lemmas for A1 to C2. **These are planning numbers, not research
findings.** For Polish *(judgement; measure before changing)*:
- **Aspect pairs.** *robić* and *zrobić* are two lemmas. Counting a transparent pair as one known
  item keeps the French numbers close; counting each as its own lemma lowers coverage per lemma.
- **Diminutives and pet names** count with their base word when transparent (*kawka* with
  *kawa*).
- **Feminine job titles** (*nauczycielka*) count with the masculine base when transparent.

**Counting needs a lemmatiser.** A Polish noun has up to fourteen case forms and a verb many
more [I]; every count goes through the morphological analyser (`docs/languages/pl.md` §2.3).
Unlike Czech, Polish has a commercially usable analyser and generator (Morfeusz 2 with the SGJP
data, two-clause BSD) [V].

---

## Pronunciation inventory notes (for the pronunciation card)

A short summary; the full notes, with the IPA inventory checked against Jassem (2003), *JIPA*
33(1) [V, read 9 Dec 2026], are `docs/curriculum/phonology/pl.md`.

**Vowels.**
- Six oral vowels, including *y* as a vowel of its own (`y-vs-i-vowel`); no length contrast.
- **Nasal vowels** *ą* and *ę* (`nasal-vowels`, `nasal-vowel-variants`): nasal before
  fricatives, a vowel plus *n*, *m* or *ŋ* before stops (*ręka*, *kąt*), and final *ę* said as *e*
  in everyday speech, which is accepted everywhere [I].

**Consonants.**
- **The three hissing series** (`sibilant-series`): *s*, *sz*, *ś*; *z*, *ż*/*rz*, *ź*; *c*,
  *cz*, *ć*; *dz*, *dż*, *dź*. The main intelligibility feature for most learners [I].
- **Soft consonants** written with an accent or with a following *i* (`soft-consonants-and-i`).
- ***ł*** like English *w*; ***w*** like *v*; ***h*** and ***ch*** alike; ***r*** a tap or trill
  (`letter-sound-correspondence`).
- **Voicing assimilation and final devoicing** (`voicing-assimilation`,
  `assimilation-across-words`), including *w* and *rz* after voiceless consonants (*twój*,
  *przy*), and the Kraków and Poznań voicing across words (`regional-standard-pronunciation`).
- **Clusters** without inserted vowels (`consonant-clusters`).

**Prosody.**
- **Stress:** second-last syllable (`penultimate-stress`); the careful exceptions
  (`stress-exceptions-and-variation`) accepted both ways.
- **Intonation:** a rise marks yes/no questions without *czy* (`question-intonation`); the
  melodies of surprise and politeness (`intonation-patterns`).

**What can be scored automatically** *(judgement; verify with the Omnilingual-based scorer the
owner chose)*. **Azure pronunciation assessment lists pl-PL** among its 33 locales [V], so Polish,
unlike Czech, has a commercial benchmark to calibrate Okiri's own scorer against:
- reliably: the three sibilant series, *y* versus *i*, penultimate stress, nasal vowels before
  fricatives;
- with care: soft consonants before vowels, voicing assimilation, clusters;
- feedback only, not scored: the realisation of *ą* and *ę* before stops and at the end of a
  word (several variants are correct), *r* (tap or trill), intonation, regional voicing.

---

## Contrast notes per native language

Notes on concepts, not new concepts. All are [I].

### English (en)

- `accusative-singular`, `locative-basic` and every case concept: English has no case endings;
  case forms after prepositions and verbs are the heaviest load. Many feed examples of the same
  noun in different cases.
- `aspect-pairs`: English marks aspect with tense forms; Polish needs a separate verb.
- `virile-plural`: no English equivalent; learners say *oni były* or *studenty*.
- `pan-pani-formal`: English *you* has one form; third-person address to the listener feels
  distant to English speakers but is neutral politeness in Polish.
- `no-articles`: easy, but learners over-use *ten* for *the*.
- `vocative-in-address`: no vocative in English; learners forget it with *pan*.
- Pronunciation: `sibilant-series` (English has two of the three places), `nasal-vowels`,
  `y-vs-i-vowel`, `consonant-clusters`; English aspiration of *p*, *t*, *k* and vowel reduction
  must not carry over; *ł* is easy, *w* as *v* is a reading trap.

### Spanish (es)

- Case concepts: as for English.
- `personal-pronouns-and-drop`: Spanish also drops subject pronouns (positive).
- `pan-pani-formal`: *usted* with third-person verbs maps closely (positive); *państwo* is like
  *ustedes* in formal use.
- `aspect-pairs`: Spanish preterite and imperfect give a partial bridge to perfective and
  imperfective in the past.
- Pronunciation: the trill helps *r*; *sz*, *ś*, *ż*, *ź* and *cz* versus *ć* are new;
  clusters attract an inserted *e* (*estudent*); *y* is new.

### Simplified Chinese (zh-Hans)

- All case and agreement concepts: Mandarin has no inflection; plan extra spaced review and
  tile-based form building.
- `no-articles`: Mandarin has none either (positive).
- `aspect-pairs`: Mandarin aspect particles (*le*, *guo*, *zhe*) are a partial conceptual
  bridge.
- `sibilant-series`: Mandarin *s*, *sh*, *x* and *c*, *ch*, *q* are a real bridge to the three
  Polish series (positive), although the sounds are not identical.
- Pronunciation: no lexical tone in Polish, so pitch must not mark words; clusters attract
  inserted vowels; the voiced-voiceless contrast needs practice.

### Hindi (hi)

- Case concepts: Hindi postpositions and the oblique case are a partial bridge.
- `noun-gender-and-endings`: Hindi has grammatical gender (positive for the idea), two genders,
  not three.
- `pan-pani-formal`: Hindi's levels of *you* make the formal address natural.
- Many Hindi-speaking learners also know English: the English notes apply.
- Pronunciation: Polish *t* and *d* are dental, not retroflex; *sz* and *cz* are close to Hindi
  sounds, but the soft *ś* and *ć* need practice; nasal vowels are a positive transfer.

### Brazilian Portuguese (pt-BR)

- Case concepts: as for Spanish.
- `pan-pani-formal`: *o senhor* and *a senhora* map closely (positive).
- Pronunciation: nasal vowels are a positive transfer, but Polish *ę* before stops is a vowel
  plus *n*, and final *ę* is usually oral; Brazilian palatalised *t* and *d* before *i* sound like
  *ć* and *dź* and must be kept apart; final vowels must not be reduced.

### French (fr)

- Case concepts: French has none outside pronouns.
- `pan-pani-formal`: French *vous* is a second-person plural; Polish formal address uses the
  third person with *pan* or *pani*, so learners must not use *wy* to one stranger.
- `noun-gender-and-endings`: French has two genders, and many Polish genders do not match.
- Pronunciation: French stress is phrase-final and Polish penultimate; French nasal vowels help
  with *ą* and *ę* (positive), but the Polish realisations differ; the uvular *r* should become a
  tap or trill; *h* and *ch* are new.

---

## Proving content and grading notes specific to this map

- **Endings are graded at the morpheme level.** A wrong case ending, gender or virile agreement
  or aspect choice is marked separately from the word choice, so feedback names the concept
  (`accusative-singular`, `virile-plural`, `aspect-pairs`, `genitive-of-negation`).
- **The learner's own gender.** First- and second-person past and conditional forms depend on
  the speaker's or listener's gender; the grader takes the learner's chosen form from onboarding
  and accepts both forms where the listener's gender is unknown *(judgement)*.
- **Spoken forms accepted.** In informal tasks the grader accepts *gdzie* for *where to*, *jak*
  for *if*, *czemu*, the spoken *co* as a relative, and the everyday spellings of chat; in formal
  tasks from B1 it flags them with a note, never as wrong in meaning.
- **Answer formats.** Stem-plus-ending tiles for case forms at A1, aspect-pair choice tiles at
  A2, *się* placement tiles at A1–A2; free typing from A2.
- **Normalisation.** Unicode NFC; diacritics graded in formal tasks; informal chat answers without
  diacritics restored and accepted with a note when unambiguous; *ó*/*u*, *rz*/*ż* and *ch*/*h*
  graded as spelling, not meaning; both the 2026 and the earlier spellings accepted for the
  changed rules (`docs/languages/pl.md` §2.3).
- **Recognition-only concepts** (description ends "recognition only", `ln.md` §12; the
  `productive` flag is false): `mobile-person-endings-recognition`, `literary-forms-recognition`,
  `strong-language-awareness`, `regions-and-regional-languages`, and the pronunciation concepts
  `connected-speech-reductions`, `regional-standard-pronunciation`, `dialect-pronunciation` and
  `regional-accents`. They are proven by listening and reading items only. The two grammar ones
  need the FE-21 owner's exemption from the "one productive use" mastery rule, as `ln.md` asks.
  Recognition-only parts of productive concepts (the *-wszy* form in `active-participles`, the
  *zostać* passive in `passive-and-impersonal`) are not separate concepts.

---

## Judgement calls to verify

In rough order of impact:
1. **Every example form is [I].** No native speaker is available or promised. The two AI
   reviewers check the forms named in descriptions against PWN, RJP and the reference
   descriptions before content is authored, and unsettled forms are logged with status owner in
   `docs/curriculum/reviews/pl.md`, in particular: the vocative examples (*pani Aniu* beside *pani Anno*), the
   chat abbreviations (*nwm*, *pzdr*), the slang list in `everyday-slang-and-loans` and
   `colloquial-lexicon` (some words date fast), the clock chunks, and the feminine titles named in
   `feminine-titles-and-forms`.
2. **Cases as chunks at A1 and full singular paradigms at A2.** Compare with PRG and the A1–A2
   certificate requirements; some programmes teach the accusative and locative paradigms in A1.
3. **The genitive of negation and the instrumental after *być* at A1.** Check against PRG and
   the A1 certificate requirements that the chunk approach is compatible with them, and watch
   A1 error rates once content is live.
4. **The plural for groups with men at A2.** Some courses put it at late A1 because *oni* and
   *one* appear at once; others leave the noun endings to B1.
5. **Accepting final *ę* as *e* everywhere**, and both stress patterns for *-liśmy*: check
   against the PWN *Poradnia* guidance that this matches the educated norm.
6. **Accepting the pre-2026 spellings** for the changed rules, and for how long.
7. **Accepting chat answers without diacritics** in informal tasks.
8. **Vocabulary counting** for aspect pairs, diminutives and feminine forms.
9. **Regional framing:** Kashubian, Silesian, highland and borderland Polish in
   `regions-and-regional-languages`, checked by the AI reviewers against the current legal status
   (the act on national and ethnic minorities and regional language) and published positions of
   those communities; the Silesian status wording in particular.
10. **Frequency-list licences:** NKJP 1M is CC BY [V]; Spokes and SpokesBiz are CC BY-NC-ND in the
    open release [V]; SUBTLEX-PL and the KWJP lists need commercial terms confirmed.
11. **The OpenSubtitles ranks** used as evidence for A1 placement come from mostly translated
    film subtitles; re-check the placements against a spoken list (§2 of the brief) when it
    exists.

Owner items carried over from the review's disagreement log (`docs/curriculum/reviews/pl.md`,
status `owner`) at the migration to the shared standard, 9 December 2026:

12. **Placements no reference inventory has confirmed** (log 3, 4): `ordinals-and-dates` (A2),
    `two-way-prepositions` (B1), `powinien-should` (A2), `wiedziec-znac-umiec` (A2, added in the
    migration) and the cases-as-chunks plan; check against PRG and the PSO requirements
    (Dz.U. 2016 poz. 405), which no one has read.
13. **Per-block productive frames** for the grammar concepts (log 6): the notes map every
    mastery line onto `MasteryRule` by one convention; the exact frame per block is written with
    the content.
14. **Native-language pitfalls** for the A2–C2 grammar entries that still have only a general
    line (log 7); the contrast notes above apply by id in the meantime.
15. **FrequencyWords as the interim primary** against the brief's pool-captions-first order and
    `vocabulary-frequency-plan.md` §1.3(6) (log 8; `docs/curriculum/frequency/pl.md`).
16. **Spelling-norm details** (log 9): the RJP 2026 rule for *by* after conjunctions, the
    capitalisation of feast and custom names, *tą* for *tę* in speech-like tasks and *Witam* in
    emails; cite the RJP rule items and PWN *Poradnia*.
17. **Share-alike and provenance** (log 10): ship a CC BY-SA rank file or keep ranks server-side
    only; OpenSubtitles provenance as for Lexique.
18. **FE-21 exemption** (log 11) for `mobile-person-endings-recognition` and
    `literary-forms-recognition`; the `productive` flag false for the other six recognition-only
    concepts.
19. **Unread licences** (log 12): the licence file inside the NKJP 1M archive, the Leipzig terms
    and any tagger model, before use.
20. **The index `docs/curriculum/README.md`** (log 13) still lists pl at 216 concepts; it should
    read 226 (61/46/45/33/24/17) with the pl recognition-only list. Outside this session's files.
21. **Category of typing concepts** across languages (log 14): `typing-polish-diacritics` is
    pronunciation here (excluded from level-up), grammar in Greek; STANDARD.md does not settle it.
22. **Category of `wiedziec-znac-umiec`** (post-migration check, reviewer C, `reviews/pl.md`):
    placed as vocabulary, so mastery needs recognition and recall only, yet it carries a
    complement-selection rule (clause, object or infinitive) and the genitive after *nie znać*,
    which as grammar would need a productive use. Keep as vocabulary or move to grammar (the id
    stays).

---

## Sources

- Council of Europe (2020). *Common European Framework of Reference for Languages: Companion
  volume*. (Via `can-do.md`.)
- Certificate examinations in Polish as a foreign language, levels A1–C2 for adults:
  https://certyfikatpolski.pl/en/certification-scheme/ (HTTP 403 on 2026-12-09, unreachable) [I];
  requirements in the regulation of the Minister of Science and Higher Education of 26 February
  2016, Dz.U. 2016 poz. 405, annex 1: https://eli.gov.pl/eli/DU/2016/405/ogl/pol/pdf [V, PDF
  text read 2026-12-09]
- Janowska, I., Lipińska, E., Rabiej, A., Seretny, A., & Turek, P. (eds.). *Programy nauczania
  języka polskiego jako obcego. Poziomy A1–C2*. Kraków: Księgarnia Akademicka (2011, or 2016 per
  other bibliographies). [I: search snippets only, not opened]
- Sadowska, I. (2012). *Polish: A Comprehensive Grammar*. Routledge. [I]
- Swan, O. E. *A Grammar of Contemporary Polish*. Slavica. [I]
- Dukiewicz, L., & Sawicka, I. *Fonetyka i fonologia* (Gramatyka współczesnego języka polskiego).
  [I]; Wierzchowska, B. *Fonetyka i fonologia języka polskiego*. [I]
- Rada Języka Polskiego, spelling changes in force from 1 January 2026 (list as published by the
  Pomeranian Voivodeship Office):
  https://www.gov.pl/web/uw-pomorski/od-1-stycznia-2026-r---ortografia-i-interpunkcja-po-nowemu
  [V, read 8 and 9 December 2026; the 11 numbered changes include the capitals for inhabitants,
  nie- with participles, nie- with adjectives and adverbs in every degree, pół- written together,
  -by apart after conjunctions, and item 8b "wycofany" by decision of 27 October 2025]; ministry
  summary
  https://www.gov.pl/web/nauka/nowe-zasady-pisowni--prostsza-bardziej-spojna-ortografia [V, read
  2026-12-09: capitals for inhabitants and brand names, clearer joint and separate writing,
  "Zasady pisowni i interpunkcji polskiej" as the single source]; RJP https://rjp.pan.pl [V, read
  2026-12-09: the Council's site, with a "Zmiany pisowni 2026" section]
- PWN *Poradnia językowa*: https://sjp.pwn.pl/poradnia [V responds]
- FrequencyWords (H. Dave), `content/2018/pl/pl_full.txt`, CC BY-SA 4.0 content, MIT code:
  https://github.com/hermitdave/FrequencyWords [V, downloaded and counted 8 December 2026]
- National Corpus of Polish, IPI PAN (size; 1M subcorpus CC BY):
  https://clip.ipipan.waw.pl/NationalCorpusOfPolish [V, read 8 and 9 December 2026]
- KWJP frequency lists: https://kwjp.pl/lists/doc/about/en [V, read 8 and 9 December 2026]
- Mandera, P., Keuleers, E., Wodniecka, Z., & Brysbaert, M. (2015). SUBTLEX-PL: subtitle-based
  word frequency estimates for Polish. *Behavior Research Methods* 47(2), 471–483. [I: search snippet
  only, not opened]
- SpokesBiz and Spokes (PELCRA): https://wiki.clarin-pl.eu/en/nlpapplications/list/spokesbiz
  [V for "over 650 hours of recordings", read 2026-12-09; the Spokes sizes are [I: search snippets]]; open release
  https://huggingface.co/datasets/pelcra/pl-asr-pelcra-for-bigos (CC BY-NC-ND 4.0) [V, read
  8 and 9 December 2026]
- Morfeusz 2 licence (two-clause BSD, program and SGJP inflection data):
  http://morfeusz.sgjp.pl/doc/license/ [V, read 8 and 9 December 2026]
- Azure Speech language support, pronunciation assessment locales (pl-PL listed):
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support [V, read
  8 and 9 December 2026; the pronunciation-assessment tab says "33 supported locales" and lists
  Polish (Poland) `pl-PL`]
- Internal: `docs/curriculum/can-do.md`; `docs/curriculum/cs.md`, `docs/curriculum/de.md` and
  `docs/curriculum/es.md` (structure, chunk-first cases); `docs/launch-languages.md` §1–3
  (Wave C, planning ids); `docs/redesign-pass3-notes.md` (owner decisions of 8 December 2026);
  `docs/languages/pl.md`.

---

## Completeness checklist

The shared standard's checklist (`docs/languages/STANDARD.md` §3), built at the migration of
9 December 2026 from the completeness table of the interim notes (G1–G30, P1–P6, V1–V4, R1–R4,
S1–S3) and this map. One row per universal domain of STANDARD §3.3; all 103 shared ids of
`can-do.md` §2 are in the map, so there are no `shared:` rows; the `specific` rows list the
Polish concepts that no domain names. No domain is `n/a`: where Polish lacks the category the
French reference shows (articles, a subjunctive, a pluperfect, a future perfect, a sequence of
tenses, auxiliary periphrases), the row names the concepts that teach how Polish does without it.

```coverage
g-nominal-classification | noun-gender-and-endings, virile-plural | Three genders in the singular with masculine animacy; the plural splits virile (groups with a man) from non-virile
g-determiners-definiteness | no-articles, demonstratives-ten-ta-to | No articles; definiteness from context and word order, with ten, ta, to doing some of the work
g-number | nominative-plural-basic, virile-plural, irregular-and-mixed-nouns | Plural endings, the virile plural at A2, irregular plurals at B2; number with numerals is in g-quantity
g-personal-reference | personal-pronouns-and-drop, pronoun-case-forms | Pro-drop; short and long pronoun forms and the n- forms after prepositions
g-present-nonpast | present-conjugation-types | Three present types learnt from the first- and second-person forms; the perfective present is the future (g-future-simple)
g-core-irregular-verbs | byc-present, motion-verbs-isc-jechac | być, and iść and jechać with their futures; mieć and chcieć are taught inside present-conjugation-types and modal-verbs
g-copula-existential | byc-present, to-jest-and-instrumental-chunks, genitive-of-negation | Identity and location with być; to jest for pointing; być with the instrumental for roles; negated existence nie ma with the genitive
g-possession | possessives-moj-twoj, reflexive-swoj | Possessive adjectives, then swój for the subject's own; have is mieć, a regular verb of the -m, -sz type
g-negation-basic | negation-nie-and-double, genitive-of-negation | nie before the verb, negative concord, and the genitive of negation
g-questions-basic | yes-no-questions-czy, question-words | czy in written yes/no questions, rising melody in speech, tag questions; question words
g-modification-basic | adjective-agreement-basic, adjective-declension-singular, common-adjectives | Adjectives agree in gender, number and case and normally precede the noun
g-space-basic | locative-basic, motion-to-places, instrumental-z, two-way-prepositions | Prepositions with cases, as chunks at A1; the full location and direction system at B1
g-modality-basic | modal-verbs | chcieć, móc, musieć, mieć, and the impersonal trzeba and można with the infinitive
g-future-near | motion-verbs-isc-jechac, future-tense | No separate near future: plans use the present or the perfective future; pójdę and pojadę are the first futures (A1), the future system follows at A2
g-past-core | past-tense-gender, aspect-pairs | One past tense with gender endings (A1); aspect chooses completed or not (A2)
g-past-aspect | aspect-pairs, aspect-in-narrative-and-commands, iterative-verbs-and-aspect-nuance | Aspect is lexical (pairs of verbs), not a separate past tense
g-future-simple | future-tense | Compound future with będę and the perfective present as future
g-object-reference | accusative-singular, pronoun-case-forms | Object case on nouns and the clitic object pronouns
g-reflexive-middle | reflexive-sie, reflexive-siebie-and-reciprocals | się verbs at A1; siebie in all cases and reciprocals at B1
g-imperative | imperative-basic, imperative-full-and-niech, aspect-in-narrative-and-commands | Service imperatives as chunks at A1, formation and niech at A2, aspect in commands at B1
g-comparison | comparative-superlative, adverbs-from-adjectives, correlative-structures | -szy, -ejszy, naj-, bardziej; adverb comparatives; im ... tym in correlative-structures
g-adverbs | adverbs-from-adjectives | Adverbs in -o and -e or -ie with stem changes; predicative adverbs of states
g-time-relations | time-expressions, time-clauses-zanim-dopoki | temu for ago, przez and od for duration, za for in; in-progress is the imperfective (g-past-aspect)
g-deixis | demonstratives-ten-ta-to | ten, ta, to and tamten
g-quantity | genitive-after-quantities, numerals-and-case, ordinals-and-dates, numeral-declension | Quantity words and numerals govern case: chunks at A1, the numeral rule at A2, numerals in all cases at B2
g-relative-basic | relative-ktory | który agreeing with its noun, its case from its own clause; spoken co recognised
g-necessity-obligation | modal-verbs, powinien-should | musieć, trzeba and the gender-inflected powinien
g-word-order-clauses | word-order-and-emphasis, sie-and-clitic-placement, stylistic-word-order | Free SVO-based order with given before new; clitic się and short pronouns never first; subordinate clauses keep main-clause order
g-case-system | case-system-intro, accusative-singular, genitive-case, dative-case, locative-case-full, instrumental-case-full, vocative-in-address, consonant-alternations, plural-cases-basic, plural-declension-full, verb-government | Seven cases, started at A1 as chunks and taught as singular paradigms at A2, plural at B1
g-conditional-hypothesis | conditional-polite, conditional-full, if-clauses-jesli-gdyby | jeśli for real conditions, gdyby with the conditional for unreal ones; one conditional form serves present and future
g-mood-intro | zeby-clauses, conditional-full | No subjunctive: irrealis is the conditional (-by) and żeby with the -ł form for wishes, purpose and requests
g-anteriority-past | aspect-in-narrative-and-commands, time-clauses-zanim-dopoki | No living pluperfect: anteriority is marked by perfective aspect and time clauses; the archaic pluperfect is recognised in literary-forms-recognition
g-pronoun-system-extended | question-words, reflexive-swoj, indefinite-and-negative-pronouns, reflexive-siebie-and-reciprocals | Interrogative pronouns at A1; swój, siebie and the indefinite series at B1; possessive pronouns are the possessive adjectives used alone
g-relative-extended | relative-ktory, correlative-structures | który takes any case and preposition from its own clause (A2); correlatives (to, co; ten, kto) at B2
g-nonfinite-basic | modal-verbs, subordinators-basic, verbal-nouns-nie | Infinitive after modals and verbs; żeby or aby with an infinitive for purpose; verbal nouns in -nie and -cie
g-reported-speech-basic | indirect-speech-and-questions | że and czy; the original tense is kept
g-negation-extended | indefinite-and-negative-pronouns, negation-nie-and-double | nikt, nic, nigdy with nie (concord), and the indefinite series
g-passive | passive-and-impersonal, passive-participles, passive-and-nominal-style | Impersonal -no, -to and się preferred; być or zostać with a passive participle
g-counterfactual-past | conditional-past-and-concession | The conditional with past reference; the past conditional with był recognised in conditional-full
g-mood-full | zeby-clauses, conditional-full, conditional-past-and-concession, reported-speech-podobno | No subjunctive mood: the conditional and żeby carry irrealis; concessive conjunctions with the indicative; reportive particles are lexical
g-reported-speech-full | indirect-speech-and-questions, reported-speech-podobno | No backshift; reported questions with czy; podobno, ponoć and stance-marking reporting verbs at B2
g-future-anteriority | future-tense, aspect-pairs | No future perfect: the perfective future expresses completion before a future point
g-causative | causation-kazac-pozwolic | kazać, pozwolić, dać with an infinitive; zmusić do
g-information-structure | word-order-and-emphasis, stylistic-word-order, colloquial-syntax | Given-new order, sentence-final focus, topic-first speech
g-nonfinite-advanced | active-participles, adverbial-participles-in-writing, passive-participles | -ący, -ąc, -ny, -ty participles; -wszy recognised
g-indefinites | indefinite-and-negative-pronouns | ktoś, coś, jakiś, ktokolwiek, byle
g-literary-forms | active-participles, literary-forms-recognition | The -wszy participle recognised at B2 (active-participles); the pluperfect, short adjectives and older case forms at C2, recognition only
g-sequence-of-tenses | indirect-speech-and-questions, reported-speech-podobno | Polish has no sequence of tenses: reported clauses keep the tense of the original, taught as a contrast with English
g-formal-syntax | complex-sentence-architecture, adverbial-participles-in-writing, passive-and-nominal-style | Long written sentences, participle phrases with the same-subject rule, impersonal and nominal style
g-aspectual-periphrases | iterative-verbs-and-aspect-nuance, prefix-figurative-meanings | Phase and Aktionsart are marked by prefixes (za-, roz- ... się, na- ... się) and iterative verbs rather than auxiliaries; zacząć and przestać with an infinitive are inside iterative-verbs-and-aspect-nuance
g-nominal-style | passive-and-nominal-style, verbal-nouns-nie, verb-noun-collocations | Nominalisations and verb-noun collocations of news, reports and official Polish
p-segmental-inventory | sibilant-series, soft-consonants-and-i, y-vs-i-vowel, nasal-vowels, nasal-vowel-variants, consonant-clusters | Three sibilant series, soft consonants, y against i, nasal vowels, clusters
p-sound-spelling | letter-sound-correspondence, voicing-assimilation, spelling-o-u-rz-z-ch-h, orthography-and-norm-points | Near one-to-one from spelling to sound; the reverse needs ó/u, rz/ż, ch/h (B1) and the norm points (C2)
p-alphabet-script | alphabet-and-spelling-aloud, typing-polish-diacritics | Latin alphabet with nine diacritic letters; spelling aloud and typing; no script track
p-prosody-word | penultimate-stress, stress-exceptions-and-variation | Fixed penultimate stress with careful-norm exceptions; no length, tone or pitch accent
p-intonation | question-intonation, intonation-patterns, expressive-intonation, prosody-for-precision | Rise on yes/no questions without czy; falling statements; attitude contours
p-connected-speech | assimilation-across-words, connected-speech-reductions, reading-aloud-standard | Voicing across word boundaries, one-letter prepositions, fast-speech reductions (recognition only)
p-varieties | regional-standard-pronunciation, dialect-pronunciation, regional-accents | Kraków and Poznań sandhi voicing, dialects and regional speech; recognition only
r-address-system | pan-pani-formal, titles-and-address, vocative-in-address, greetings-politeness | ty against pan, pani, państwo with third-person verbs; titles and the vocative in address
r-spoken-vs-written | everyday-spoken-forms, informal-messages, spoken-vs-written-polish | Spoken forms accepted from A1; the contrast taught explicitly at B1
r-register-levels | formal-register, everyday-colloquial-polish, register-switching, professional-writing-register | Formal letters at B1, colloquial Polish at B2, switching at C1
r-informal-and-youth | everyday-slang-and-loans, colloquial-lexicon, strong-language-awareness, online-tone-and-register | Slang from B1; strong language recognition only (C1)
v-variety-and-borrowing | everyday-slang-and-loans, technology-internet-vocab, regions-and-regional-languages, feminine-titles-and-forms | English loans with Polish endings (B1); regional words and languages (C1); newer feminine forms (B2)
v-confusable-verbs | lubic-and-podobac-sie, motion-verbs-isc-jechac, motion-verbs-determinate, wiedziec-znac-umiec | iść against jechać (A1), lubić against podobać się (A1), wiedzieć, znać and umieć (A2, added in the migration), the prefixed motion verbs for leave and come (A2)
v-institutional-lexicon | everyday-admin-vocab, official-polish, society-politics-vocab | Offices, forms and PESEL at B1; letters from offices at C1
specific | conjunctions-i-a-ale, connector-adverbs | Coordination and connector adverbs (interim checklist G17, G18); no universal domain
specific | dative-experiencer | Feelings and states with a dative person; Polish-specific construction
specific | diminutives, word-formation, prefixed-verbs-meaning | Word formation: diminutives, productive suffixes and prefixes, prefixes changing meaning as well as aspect (interim G26)
specific | mobile-person-endings-recognition | Person endings moved onto an earlier word in casual speech; recognition only
specific | discourse-particles | Particles that shape talk (no, przecież, chyba, -że); interim G27
specific | holidays-and-customs-vocab, telling-what-you-did, indirect-politeness, media-register | Vocabulary, phrasing and register concepts of the map that are not shared ids
```

**Language-specific needs** (from the interim notes §1), with the concepts that carry them:

| Need | Concept ids |
|---|---|
| Seven cases taught as chunks first, paradigms later | `case-system-intro`, `locative-basic`, `motion-to-places`, `genitive-after-quantities`, `genitive-of-negation`, `instrumental-z`, `to-jest-and-instrumental-chunks` |
| Vocative in daily address | `vocative-in-address`, `titles-and-address` |
| Virile (masculine-personal) plural | `virile-plural`, `numerals-and-case` |
| Aspect pairs and prefixes | `aspect-pairs`, `prefixed-verbs-meaning`, `prefix-figurative-meanings`, `iterative-verbs-and-aspect-nuance` |
| Verbs of motion | `motion-verbs-isc-jechac`, `motion-verbs-determinate`, `two-way-prepositions` |
| Consonant and vowel alternations in stems | `consonant-alternations` |
| Gendered first and second person in past and conditional | `past-tense-gender`, `conditional-full`, `powinien-should` |
| Mobile person endings | `mobile-person-endings-recognition` |
| Impersonal *-no*, *-to* and impersonal *się* | `passive-and-impersonal` |
| Clitic *się* and short pronouns | `reflexive-sie`, `sie-and-clitic-placement` |
| Three sibilant series and nasal vowels | `sibilant-series`, `nasal-vowels`, `nasal-vowel-variants` |
| 2026 spelling reform | `orthography-and-norm-points` |
| Feminine job titles debate | `feminine-titles-and-forms` |
| Regional languages (Kashubian, Silesian) | `regions-and-regional-languages` |
| Three verbs for know | `wiedziec-znac-umiec` (added at the migration) |

**Not a concept, by design.** Reading aids (interim S3): Polish spelling is close to phonemic and
stress is predictable, so the only aids are an optional stress dot on the exceptions of
`stress-exceptions-and-variation` and a softness hint for `soft-consonants-and-i`; both fade by
B1 *(judgement)*. Polish has no length, tone or pitch accent, no grammatical evidential (*podobno*
is lexical, `reported-speech-podobno`), no applicative, no serial verbs and no productive
reduplication [I].

**Quantity floors** (STANDARD §3.6): 61 concepts at A1 and 17 at C2; every level has every
category, with pronunciation present at B2 and C1 as well.

---

## Implementation list

One `concepts` block per level, in the format of `can-do.md` §4 (id, display name, category,
level, prerequisites, can-do ids, description). Validated with
`python3 docs/curriculum/validate.py docs/curriculum/pl.md`. The bundle is loaded by language
code (`lingala-pilot.md` §2.1); it is not appended to the French `ConceptTaxonomy.swift`.

### A1 (61 concepts)

```concepts
noun-gender-and-endings | Gender from the ending | grammar | A1 | - | cando.a1.grammar | Masculine (consonant), feminine (-a, and some soft consonants such as -ść) and neuter (-o, -e, -ę, -um) guessed from the ending, with exceptions such as mężczyzna and kolega learnt with each noun
no-articles | No articles | grammar | A1 | noun-gender-and-endings | cando.a1.grammar | Polish has no articles; word order and ten, ta, to do some of the work of the
personal-pronouns-and-drop | Pronouns and pronoun drop | grammar | A1 | noun-gender-and-endings | cando.a1.grammar, cando.a1.speaking | ja, ty, on, ona, ono, my, wy, oni, one; the verb ending already shows the person, so pronouns appear only for emphasis
byc-present | być | grammar | A1 | personal-pronouns-and-drop | cando.a1.grammar, cando.a1.speaking | jestem, jesteś, jest, jesteśmy, jesteście, są; nie ma for there is not, as a chunk
to-jest-and-instrumental-chunks | to jest and być + instrumental | grammar | A1 | byc-present | cando.a1.grammar, cando.a1.speaking | to jest with the basic form for pointing, and być with the instrumental of a job or role noun (-em, -ą), learnt as chunks before the instrumental is taught
present-conjugation-types | Present-tense verb types | grammar | A1 | byc-present | cando.a1.grammar | The -m, -sz type (mam, czytam), the -ę, -isz or -ysz type (mówię, robię) and the -ę, -esz type (piszę, idę, pracuję), each learnt from its first- and second-person forms
negation-nie-and-double | Negation | grammar | A1 | present-conjugation-types | cando.a1.grammar, cando.a1.interaction | nie before the verb, written apart from it, and double negation with nikt, nic, nigdy, nigdzie
case-system-intro | The seven cases | grammar | A1 | noun-gender-and-endings | cando.a1.grammar | Why endings change, which question each case answers (kto, co, kogo, czego, komu, z kim, o czym), and the promise that chunks come before tables
nominative-plural-basic | Plural in the basic form | grammar | A1 | noun-gender-and-endings | cando.a1.grammar | The frequent non-personal plural endings (-y, -i, -e, -a) and the irregular ludzie and dzieci; the plural for groups of men comes at A2
accusative-singular | The object form | grammar | A1 | case-system-intro | cando.a1.grammar | Direct objects: -a becomes -ę for feminines, masculine people and animals take -a (brat, brata), things and neuters do not change; after mieć, lubić, chcieć, kupić
genitive-of-negation | Genitive after nie | grammar | A1 | negation-nie-and-double, accusative-singular | cando.a1.grammar, cando.a1.interaction | A negated verb takes its object in the genitive, met first as chunks: nie with mieć, and nie ma for there is not, with a genitive noun or go
adjective-agreement-basic | Adjective agreement | grammar | A1 | accusative-singular | cando.a1.grammar | -y or -i, -a and -e in the basic and object forms of the singular (dobry, dobra, dobre; dobrą kawę)
possessives-moj-twoj | My, your, his, her | grammar | A1 | adjective-agreement-basic | cando.a1.grammar | mój, twój, jego, jej, nasz, wasz, ich in the basic and object forms
demonstratives-ten-ta-to | ten, ta, to | grammar | A1 | no-articles | cando.a1.grammar | ten, ta, to for this, that and often the; tamten for that one; to jest for this is
yes-no-questions-czy | Yes/no questions | grammar | A1 | present-conjugation-types | cando.a1.interaction | czy at the start of a written yes/no question; in speech often a statement with a rising melody; tak, and no as the everyday yes; the tag questions prawda? and nie?
question-words | Question words | grammar | A1 | yes-no-questions-czy | cando.a1.interaction | co, kto, gdzie, skąd, dokąd (often gdzie in speech), kiedy, jak, ile, dlaczego and the spoken czemu, który, jaki, czyj
locative-basic | Where: w and na | grammar | A1 | case-system-intro | cando.a1.grammar, cando.a1.speaking | w or na with the locative for where something is, learnt as chunks (w domu, w pracy, w Polsce, na poczcie, na uczelni), and which places take na
motion-to-places | Going to places | grammar | A1 | locative-basic | cando.a1.grammar | do with the genitive and na with the object form for going somewhere, as chunks (do domu, do pracy, na pocztę)
genitive-after-quantities | Quantities and the genitive | grammar | A1 | nominative-plural-basic, case-system-intro | cando.a1.grammar | ile, dużo, mało, trochę and numbers from five with the genitive, as chunks (pięć złotych, dużo ludzi); 22 to 24 and the like keep the plural (the złote type) before the genitive is taught
instrumental-z | With: z | grammar | A1 | case-system-intro | cando.a1.grammar | z with the instrumental for with (z kolegą, z mlekiem) and the frequent ze mną and z tobą
vocative-in-address | Addressing people | grammar | A1 | case-system-intro | cando.a1.grammar, cando.a1.interaction | The vocative in the address forms heard daily (panie Tomaszu, pani Aniu, mamo, Kasiu); the basic form of a first name in casual address accepted
modal-verbs | Modal verbs | grammar | A1 | present-conjugation-types | cando.a1.grammar | chcieć, móc, musieć, mieć for be supposed to, and the impersonal trzeba and można, with the infinitive
lubic-and-podobac-sie | Liking | grammar | A1 | modal-verbs | cando.a1.grammar, cando.a1.speaking | lubić for liking, podobać się with mi for liking how something looks, smakować for food
reflexive-sie | się | grammar | A1 | present-conjugation-types | cando.a1.grammar | Verbs with się (nazywać się, uczyć się, podobać się) and where się sits: never first, usually next to its verb, before or after it; clause-final after the verb is normal
past-tense-gender | Past tense and gender | grammar | A1 | byc-present | cando.a1.grammar, cando.a1.speaking | -łem, -łam, -łeś, -łaś, -ł, -ła, -ło: the speaker's gender shows in the first and second person (byłem, byłam)
imperative-basic | Imperative | grammar | A1 | present-conjugation-types | cando.a1.grammar, cando.a1.listening | The imperatives of service and instructions (chodź, zobacz, poczekaj), proszę with an infinitive, and niech pan or niech pani for polite commands
motion-verbs-isc-jechac | iść and jechać | grammar | A1 | present-conjugation-types | cando.a1.grammar | iść on foot and jechać by vehicle, with the future pójdę and pojadę
conjunctions-i-a-ale | i, a, ale, albo, też | grammar | A1 | - | cando.a1.grammar, cando.a1.writing | Joining with i, a, ale, albo and lub; a as the light contrast (a ty?); też and także for also
everyday-vocab | Everyday words | vocabulary | A1 | noun-gender-and-endings | cando.a1.vocabulary | Core words for people, things and daily life, each with its gender
numbers-time | Numbers and time | vocabulary | A1 | genitive-after-quantities | cando.a1.vocabulary, cando.a1.listening | Numbers, dwa and dwie, złoty, złote and złotych, mieć ... lat for age, and clock times as chunks (o with the ordinal: o piątej), the ordinal taught at A2
family-vocab | Family | vocabulary | A1 | possessives-moj-twoj | cando.a1.vocabulary | Family members, with the affectionate forms families use (mama, tata, babcia, dziadek)
food-drink-vocab | Food and drink | vocabulary | A1 | accusative-singular | cando.a1.vocabulary | Foods, drinks and meals as on menus and shopping lists
home-vocab | Home | vocabulary | A1 | locative-basic | cando.a1.vocabulary | Rooms, furniture and household objects
colors-vocab | Colours | vocabulary | A1 | adjective-agreement-basic | cando.a1.vocabulary | Basic colours as agreeing adjectives
body-vocab | Body | vocabulary | A1 | noun-gender-and-endings | cando.a1.vocabulary | Parts of the body, with the irregular plurals ręce, oczy, uszy
clothing-vocab | Clothes | vocabulary | A1 | accusative-singular | cando.a1.vocabulary | Everyday clothes, sizes and colours when shopping
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Weather words and sentences without a subject (pada; zimno and ciepło as predicative adverbs)
places-town-vocab | Places in town | vocabulary | A1 | locative-basic | cando.a1.vocabulary, cando.a1.reading | Shops, services and places as named on signs, with w or na
directions-vocab | Directions | vocabulary | A1 | imperative-basic | cando.a1.vocabulary, cando.a1.listening | w lewo, w prawo and prosto for turning and going on (na lewo also for the side something is on), and obok and naprzeciwko as fixed chunks inside instructions; their cases come at A2, and za and przed for location or direction in two-way-prepositions
jobs-vocab | Jobs | vocabulary | A1 | noun-gender-and-endings, to-jest-and-instrumental-chunks | cando.a1.vocabulary | Job titles with their long-established feminine forms (nauczyciel and nauczycielka)
days-months-seasons | Days, months, seasons | vocabulary | A1 | locative-basic, accusative-singular | cando.a1.vocabulary | Days, months and seasons, written lower case, w and we with the object form for days (we wtorek), the Slavic month names (styczeń, luty), and a date as a fixed chunk (day ordinal in -ego, month in the genitive, the stycznia type) for a birthday and today; ordinals as a system at A2
common-adjectives | Common adjectives | vocabulary | A1 | adjective-agreement-basic | cando.a1.vocabulary | Frequent adjectives, including fajny
common-verbs | Common verbs | vocabulary | A1 | present-conjugation-types | cando.a1.vocabulary | The most frequent verbs with their type and aspect partner marked
letter-sound-correspondence | Spelling and sound | pronunciation | A1 | - | cando.a1.phonology, cando.a1.reading | Spelling matches sound: cz, sz, rz, ch, dz, dż; ó said like u, rz like ż, h like ch; ł said like English w and w like v
sibilant-series | The three hissing series | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | s, sz, ś; z, ż, ź; c, cz, ć; dz, dż, dź: three places of articulation that change words, practised as minimal pairs
soft-consonants-and-i | ś, ć, ń, ź, dź and si, ci, ni | pronunciation | A1 | sibilant-series | cando.a1.phonology, cando.a1.reading | The soft consonants written with an accent before a consonant or at the end, and with a following i before a vowel (ś in coś, si in siostra)
y-vs-i-vowel | y and i | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | y as a vowel of its own, distinct from i (być and bić)
nasal-vowels | ą and ę | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | ą and ę as nasal vowels before s, sz, w and similar, as a vowel plus a nasal consonant at the place of the following stop or affricate (m, n, ń or ŋ: ręka, kąt), denasalised before l and ł, and the ę at the end of a word said as e in everyday speech (idę, się)
penultimate-stress | Stress on the second-last syllable | pronunciation | A1 | - | cando.a1.phonology | Main stress on the second-last syllable, moving when an ending adds a syllable; the careful exceptions are left for A2
voicing-assimilation | Voicing and final devoicing | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | Voiced consonants said voiceless at the end of a word and before voiceless ones, and w and rz said voiceless after a voiceless consonant (twój, przy)
alphabet-and-spelling-aloud | Alphabet and spelling aloud | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology, cando.a1.writing | Letter names, the letters with diacritics (ą, ć, ę, ł, ń, ó, ś, ź, ż) spoken, and the symbols needed to spell an email address
question-intonation | Question intonation | pronunciation | A1 | yes-no-questions-czy, penultimate-stress | cando.a1.phonology, cando.a1.interaction | A rise at the end of yes/no questions without czy, and a fall in question-word questions
typing-polish-diacritics | Typing Polish letters | pronunciation | A1 | letter-sound-correspondence, alphabet-and-spelling-aloud | cando.a1.writing, cando.a1.online | Typing ą ć ę ł ń ó ś ź ż on the iOS Polish keyboard (long press) and the Polish programmer's layout (right Alt plus the base letter; ź on right Alt + x), and when chat without diacritics is accepted
introducing-yourself | Introducing yourself | phrasing | A1 | byc-present, question-words, greetings-politeness, pan-pani-formal | cando.a1.speaking, cando.a1.interaction | Name, origin, where you live, age, job and languages, and asking the same of others with ty or with pan and pani
likes-and-dislikes | Likes and dislikes | phrasing | A1 | lubic-and-podobac-sie | cando.a1.speaking | Saying what you like and dislike with lubić, podobać się and nie lubić
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, modal-verbs, accusative-singular | cando.a1.interaction, cando.a1.listening | Ordering, asking prices, buying and paying, with poproszę, chciałbym or chciałabym as a chunk, and proszę in its several uses
simple-online-posts | Simple online posts | phrasing | A1 | introducing-yourself, likes-and-dislikes, past-tense-gender | cando.a1.online, cando.a1.writing | Short posts about what you did or liked, reacting to posts, and the field labels of Polish forms (imię, nazwisko, data urodzenia)
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time, locative-basic | cando.a1.mediation, cando.a1.reading | Passing on a name, number, price, time or place from a sign, notice or another person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction | dzień dobry until evening, dobry wieczór, cześć and hej, do widzenia, na razie and pa, dziękuję and dzięki, proszę, przepraszam
pan-pani-formal | Pan, pani and państwo | register | A1 | personal-pronouns-and-drop, present-conjugation-types | cando.a1.interaction, cando.a1.grammar | pan, pani and państwo with third-person verbs to strangers, older people and at work (pan or pani with a 3sg verb); ty with friends, family and children; who offers ty first
everyday-spoken-forms | The Polish you hear | register | A1 | greetings-politeness | cando.a1.listening, cando.a1.interaction | The spoken forms in almost every clip: no and dobra, spoko, dzięki, czemu, gdzie for where to, and the everyday e for final ę; heard from the first week and accepted in casual tasks
```

### A2 (46 concepts)

```concepts
aspect-pairs | Aspect pairs | grammar | A2 | past-tense-gender | cando.a2.grammar | Imperfective for process and repetition, perfective for one completed result; pairs made with a prefix (robić, zrobić), a suffix change (kupować, kupić) or another stem (brać, wziąć; mówić, powiedzieć)
future-tense | Future | grammar | A2 | aspect-pairs | cando.a2.grammar | będę with an imperfective infinitive or -ł form (both standard), and the present forms of a perfective verb as its future (zrobię)
genitive-case | The genitive | grammar | A2 | motion-to-places, genitive-after-quantities, genitive-of-negation | cando.a2.grammar | Singular genitive forms after do, z, od, u, bez, dla, obok and for possession, with the masculine -a or -u learnt with each noun
dative-case | The dative | grammar | A2 | accusative-singular | cando.a2.grammar | Singular dative forms after dzięki and wbrew, and with dać, pomagać, dziękować, wierzyć
locative-case-full | The locative | grammar | A2 | locative-basic | cando.a2.grammar | Singular locative endings (-e, -u, -i or -y) after w, na, o, przy and po
consonant-alternations | Stem changes before -e | grammar | A2 | locative-case-full | cando.a2.grammar | The stem changes that come with the -e ending and elsewhere: r and rz, t and ci, k and c, ł and l, a and e, o and ó (siostra and siostrze, ręka and ręce, Kraków and w Krakowie, miasto and w mieście)
instrumental-case-full | The instrumental | grammar | A2 | instrumental-z, to-jest-and-instrumental-chunks | cando.a2.grammar | Singular instrumental -em and -ą after z, przed, za, nad, pod, między, for means (jechać autobusem) and after być
pronoun-case-forms | Pronouns in all cases | grammar | A2 | reflexive-sie, dative-case | cando.a2.grammar | Short and long forms (mi and mnie, cię and ciebie, go and jego, mu and jemu) and the n- after prepositions (z nim, do niej, dla niego)
virile-plural | Plural for groups with men | grammar | A2 | nominative-plural-basic, past-tense-gender, adjective-agreement-basic | cando.a2.grammar | The masculine personal plural: oni and one, byli and były, adjectives in -i or -y with a stem change (mili, dobrzy, polscy), nouns in -i, -y or -owie (studenci, Polacy, panowie)
plural-cases-basic | Plural cases in chunks | grammar | A2 | nominative-plural-basic | cando.a2.grammar | Plural location, with and for forms in frequent chunks (w sklepach, z dziećmi, dla dzieci)
adjective-declension-singular | Adjectives in all singular cases | grammar | A2 | adjective-agreement-basic, genitive-case | cando.a2.grammar | Adjective endings in every singular case, including the surnames in -ski and -ska that decline like adjectives
motion-verbs-determinate | One-way and habitual motion | grammar | A2 | motion-verbs-isc-jechac, aspect-pairs | cando.a2.grammar | iść and chodzić, jechać and jeździć, lecieć and latać; prefixed motion verbs (przyjść, wyjść, wejść, pojechać)
comparative-superlative | Comparison | grammar | A2 | adjective-declension-singular | cando.a2.grammar | -szy and -ejszy, naj- for the superlative, niż and od for than, bardziej and najbardziej, and lepszy, gorszy, większy, mniejszy
dative-experiencer | Dative for feelings | grammar | A2 | dative-case, pronoun-case-forms | cando.a2.grammar, cando.a2.speaking | Feelings and states with a dative person: a dative pronoun with a predicative adverb (mi with zimno or przykro), chcieć się, podobać się and smakować
subordinators-basic | że, bo, kiedy, jeśli | grammar | A2 | conjunctions-i-a-ale | cando.a2.grammar, cando.a2.writing | że, bo, ponieważ, kiedy, gdy, jak, jeśli and jeżeli, with the comma before them, and żeby or aby with an infinitive for purpose with the same subject, as a chunk
conditional-polite | Polite conditional | grammar | A2 | modal-verbs, past-tense-gender | cando.a2.grammar, cando.a2.interaction | chciałbym or chciałabym, mógłby pan, czy mogłaby pani as polite units before the full conditional at B1
numerals-and-case | Numbers and case | grammar | A2 | genitive-case, virile-plural | cando.a2.grammar | One agrees; numbers ending in two to four, except 12 to 14, take the nominative plural; every other number from five up, including 12 to 14 and compounds ending in one, takes the genitive plural, with a neuter singular verb when the numeral is the subject; dwa, dwie and dwaj or dwóch for men; ages with lat; prices
time-expressions | Time expressions | grammar | A2 | locative-case-full | cando.a2.grammar | w poniedziałek, w weekend, o piątej, za godzinę, tydzień temu, od ... do, przez dwa dni, and the case behind each
relative-ktory | który | grammar | A2 | subordinators-basic | cando.a2.grammar | który agreeing with its noun in gender and number, with its case from its own clause; the spoken co as a relative recognised
diminutives | Diminutives | grammar | A2 | noun-gender-and-endings | cando.a2.grammar, cando.a2.vocabulary | -ek, -ka, -ko, -eczek and -eczka, frequent in speech for small things, affection and politeness (chwileczkę, kawka, piwko), and the everyday first names (Kasia, Tomek); recognised, and formed from known bases
imperative-full-and-niech | The imperative and niech | grammar | A2 | imperative-basic, aspect-pairs | cando.a2.grammar, cando.a2.interaction | Forming the imperative from the present stem (no ending, -j, -ij), the first-person plural for let's and the second-person plural; niech with the third person for polite commands and wishes; oby for wishes recognised
powinien-should | Should: powinien | grammar | A2 | modal-verbs, past-tense-gender | cando.a2.grammar, cando.a2.speaking | powinienem, powinnam, powinien, powinna, powinni: should, with gender endings like the past tense; the impersonal powinno się; the past with był recognised
adverbs-from-adjectives | Adverbs from adjectives | grammar | A2 | adjective-agreement-basic | cando.a2.grammar | Adverbs in -o and in -e or -ie from adjectives, with the stem changes (szybko, dobrze, źle), their comparatives in -ej and the irregular lepiej and gorzej, and the predicative adverbs of states
ordinals-and-dates | Ordinals and dates | grammar | A2 | numerals-and-case | cando.a2.grammar | Ordinals as a system and in dates (ósmego grudnia), który for asking the date, years read with ordinals (recognised), oba, obie and obaj, and the collective numerals with children and mixed groups (dwoje dzieci); re-levelled from B1 on 9 Dec 2026
shopping-money-vocab | Shopping and money | vocabulary | A2 | everyday-transactions | cando.a2.vocabulary | Shops, quantities, prices, offers and paying by card or phone
travel-transport-vocab | Travel and transport | vocabulary | A2 | motion-verbs-determinate | cando.a2.vocabulary, cando.a2.listening | Tickets, apps, platforms, delays and announcements
health-vocab | Health | vocabulary | A2 | body-vocab, dative-experiencer | cando.a2.vocabulary | Illness and pain (boleć with the person in the object form; czuć się), the doctor and the pharmacy
daily-routine-vocab | Daily routine | vocabulary | A2 | reflexive-sie | cando.a2.vocabulary | The day's routine verbs, many with się
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | likes-and-dislikes | cando.a2.vocabulary | Hobbies, sports, football and volleyball, the allotment and going out
describing-people | Describing people | vocabulary | A2 | adjective-declension-singular | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | dative-experiencer | cando.a2.vocabulary | Feelings and moods, many with a dative person
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | locative-case-full | cando.a2.vocabulary | Forests, mountains, lakes, the sea, plants and animals
holidays-and-customs-vocab | Holidays and customs | vocabulary | A2 | days-months-seasons, food-drink-vocab | cando.a2.vocabulary, cando.a2.interaction | Wigilia and its customs, Easter, All Saints' Day, imieniny and the name-day wish, and what is expected of a guest at each
wiedziec-znac-umiec | Knowing: wiedzieć, znać, umieć | vocabulary | A2 | modal-verbs, accusative-singular, genitive-of-negation | cando.a2.vocabulary, cando.a2.grammar | The three verbs English and Romance speakers merge into know: wiedzieć for a fact (with że, czy or a question word), znać for a person, place or thing (with the object form), umieć for a skill (with an infinitive), kept apart from móc for being able
nasal-vowel-variants | ą and ę in detail | pronunciation | A2 | nasal-vowels | cando.a2.phonology | How ą and ę sound before each kind of consonant, the final ą kept nasal (idą), and the everyday e for final ę accepted everywhere
consonant-clusters | Consonant clusters | pronunciation | A2 | sibilant-series, voicing-assimilation | cando.a2.phonology | Long clusters (wszystko, pstrąg, chrząszcz) said without inserted vowels
stress-exceptions-and-variation | Stress exceptions | pronunciation | A2 | penultimate-stress | cando.a2.phonology, cando.a2.listening | The careful stress: antepenultimate in past -liśmy and -liście, in the conditional singular and 3pl (-łbym, -łbyś, -łby, -liby) and in -yka and -ika loans (matematyka); fourth from the end in the conditional -libyśmy and -libyście; the everyday second-last stress accepted throughout
everyday-connectors | Everyday connectors | phrasing | A2 | subordinators-basic | cando.a2.writing, cando.a2.speaking | i, a, ale, bo, więc, potem and później to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | conditional-polite, time-expressions | cando.a2.interaction | Inviting, accepting, declining with a reason, suggesting a time and place, with mieć ochotę na and może with a first-person plural future
online-transactions | Online transactions | phrasing | A2 | simple-online-posts, everyday-transactions | cando.a2.online | Booking, ordering and registering online, and the confirmation messages
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information, subordinators-basic | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short notice, message or announcement with pisać, że
group-task-language | Group task language | phrasing | A2 | conditional-polite, imperative-basic | cando.a2.mediation, cando.a2.online | Asking what others think, suggesting with zróbmy, chodźmy and może, agreeing and dividing up a simple task
telling-what-you-did | Telling what you did | phrasing | A2 | past-tense-gender, aspect-pairs, everyday-connectors | cando.a2.speaking, cando.a2.listening | A short series of past events about the weekend, a trip or work, with the right aspect for each event
polite-requests | Polite requests | register | A2 | conditional-polite, pan-pani-formal | cando.a2.interaction | Requests with the conditional and pan or pani, czy mógłby pan, proszę pana or pani, and the softening chwileczkę
informal-messages | Informal messages | register | A2 | everyday-spoken-forms, simple-online-posts | cando.a2.writing, cando.a2.online | Short chats as Poles type them, often without diacritics, with frequent abbreviations (nwm, pzdr, xD)
titles-and-address | Titles and names in address | register | A2 | vocative-in-address, pan-pani-formal | cando.a2.interaction, cando.a2.reading | pan and pani with a first name, surname or title (pani Aniu, panie doktorze, pani profesor), surnames that do or do not decline (pani Nowak, pana Nowaka), and when first names alone are fine
```

### B1 (45 concepts)

```concepts
conditional-full | The conditional | grammar | B1 | conditional-polite | cando.b1.grammar | -bym, -byś, -by, -byśmy, -byście with the -ł form in all persons, the by that can move to an earlier word in speech, and the past conditional recognised
if-clauses-jesli-gdyby | Real and unreal conditions | grammar | B1 | conditional-full, subordinators-basic | cando.b1.grammar, cando.b1.speaking | jeśli, jeżeli and the spoken jak for real conditions; gdyby with its person forms (gdybym, gdybyś) for unreal ones
zeby-clauses | żeby clauses | grammar | B1 | conditional-full | cando.b1.grammar | żeby and aby with person forms for purpose, wishes and requests (żeby with the -ł form and a person ending, as żebyś, for a different subject)
plural-declension-full | All plural cases | grammar | B1 | plural-cases-basic, virile-plural, adjective-declension-singular | cando.b1.grammar, cando.b1.writing | All plural case endings of nouns and adjectives in writing: the genitive plural in -ów, -i, -y or no ending, and the object form of men's plurals that looks like the genitive
passive-and-impersonal | Passive and impersonal forms | grammar | B1 | reflexive-sie, past-tense-gender | cando.b1.grammar, cando.b1.reading | The impersonal -no and -to forms (zrobiono, powiedziano) and the impersonal się with a 3sg verb, also on signs, produced; być or zostać with a passive participle recognised here and produced in passive-participles
passive-participles | Passive participles | grammar | B1 | passive-and-impersonal | cando.b1.grammar | -ny, -ony and -ty participles, the short forms of signs and notices (zamknięte, otwarte, zajęte), and the być or zostać passive built from them
aspect-in-narrative-and-commands | Aspect in stories and commands | grammar | B1 | aspect-pairs, imperative-basic | cando.b1.grammar, cando.b1.speaking | Aspect choice in past narratives, the imperfective in negative commands (nie with an imperfective imperative) and the perfective in one-off requests
prefixed-verbs-meaning | Prefixes and meaning | grammar | B1 | aspect-pairs | cando.b1.grammar, cando.b1.vocabulary | How prefixes change meaning as well as aspect (pisać, napisać, podpisać, przepisać, zapisać)
indefinite-and-negative-pronouns | Indefinite pronouns | grammar | B1 | negation-nie-and-double | cando.b1.grammar | ktoś, coś, gdzieś, kiedyś, jakiś, ktokolwiek, cokolwiek, byle, nikt, nic
indirect-speech-and-questions | Indirect speech | grammar | B1 | subordinators-basic | cando.b1.grammar, cando.b1.mediation | The original tense kept in reported speech, że for statements and czy for reported yes/no questions
verbal-nouns-nie | Verbal nouns | grammar | B1 | passive-participles | cando.b1.grammar | -nie and -cie nouns from verbs (czytanie, gotowanie, picie)
connector-adverbs | Connecting adverbs | grammar | B1 | subordinators-basic | cando.b1.grammar, cando.b1.writing | więc, dlatego, jednak, zatem, mimo to, and przecież for what both speakers already know
word-order-and-emphasis | Word order and emphasis | grammar | B1 | reflexive-sie | cando.b1.grammar, cando.b1.speaking | Known information first and new information last, and the marked orders of speech
reflexive-swoj | swój | grammar | B1 | possessives-moj-twoj | cando.b1.grammar | swój for the subject's own, where jego or jej would mean someone else's
verb-government | Verbs and their cases | grammar | B1 | dative-case, genitive-case, instrumental-case-full | cando.b1.grammar | Verbs with a fixed case or preposition (czekać na, pytać o, bać się, szukać, potrzebować, interesować się, zależeć na), learnt as units, and the partitive genitive after perfective verbs of taking and consuming (napić się, kupić with a mass noun)
mobile-person-endings-recognition | Moved person endings | grammar | B1 | past-tense-gender | cando.b1.listening | The past-tense person ending moved onto an earlier word in casual speech (-ś or -śmy on gdzie, co or że, so that gdzieś can mean where you), recognition only
spelling-o-u-rz-z-ch-h | ó or u, rz or ż, ch or h | grammar | B1 | letter-sound-correspondence, consonant-alternations | cando.b1.writing | Choosing ó or u, rz or ż, ch or h from word families (stół and stoły, morze and morski) and the core lists
two-way-prepositions | Location or direction | grammar | B1 | locative-case-full, instrumental-case-full, motion-verbs-determinate | cando.b1.grammar | Location, direction and source: w or na with the locative for where; do with the genitive (w-places) or na with the object form (na-places) for where to, w with the object form only in fixed chunks (w prawo, w góry); nad, pod, przed, za and między with the instrumental for where and the object form for where to; z, od, spod and zza with the genitive for where from; the posture and placement pairs stać and stawiać, leżeć and kłaść, wisieć and wieszać
time-clauses-zanim-dopoki | Time clauses | grammar | B1 | subordinators-basic, aspect-pairs | cando.b1.grammar, cando.b1.writing | zanim, dopóki with its nie, odkąd, aż, jak tylko and gdy, with the aspect each usually takes
reflexive-siebie-and-reciprocals | siebie and each other | grammar | B1 | reflexive-sie, pronoun-case-forms | cando.b1.grammar | The reflexive pronoun in every case (siebie, sobie, sobą), się for each other, and siebie nawzajem and jeden drugiego for an explicit reciprocal
causation-kazac-pozwolic | Making and letting | grammar | B1 | dative-case, modal-verbs | cando.b1.grammar | Getting someone to act: kazać and pozwolić with a dative person and an infinitive, dać with an infinitive for let, and zmusić with the object form and do
work-and-study-vocab | Work and study | vocabulary | B1 | everyday-connectors | cando.b1.vocabulary | Workplaces, schooling, applications and meetings
technology-internet-vocab | Technology and the internet | vocabulary | B1 | online-transactions | cando.b1.vocabulary, cando.b1.online | Devices, apps and online life, with English loans and their Polish endings
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, blocks of flats and older buildings, bills and repairs
everyday-admin-vocab | Everyday admin | vocabulary | B1 | polite-requests | cando.b1.vocabulary, cando.b1.reading | Offices, forms, registration and the PESEL number as word fields
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that mislead, keyed by native language (contrast notes)
everyday-slang-and-loans | Everyday slang and loans | vocabulary | B1 | informal-messages | cando.b1.vocabulary, cando.b1.listening | spoko, luz, serio, ogarnąć, masakra, beka and other colloquial words heard in vlogs
connected-speech-reductions | Fast-speech reductions | pronunciation | B1 | nasal-vowel-variants, consonant-clusters | cando.b1.listening, cando.b1.phonology | The reductions of fast speech (jest said without t, w ogóle shortened, clusters simplified), never required; recognition only
intonation-patterns | Intonation patterns | pronunciation | B1 | question-intonation | cando.b1.phonology | Falling statements, rising questions, lists, and the melodies of surprise and politeness
assimilation-across-words | Voicing across words | pronunciation | B1 | voicing-assimilation | cando.b1.phonology | Voicing across word boundaries and with one-letter prepositions (w kraju said with f, z domu)
discourse-particles | Discourse particles | phrasing | B1 | everyday-connectors | cando.b1.listening, cando.b1.interaction | no, przecież, chyba, właśnie, jakby, w sumie, czyli, weź and dobra as they shape everyday talk
spoken-fillers | Spoken fillers | phrasing | B1 | discourse-particles | cando.b1.interaction | yyy, no, wiesz, znaczy and jakby to hold the floor while thinking
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary | Frequent idioms of everyday speech
sequencing-a-story | Sequencing a story | phrasing | B1 | telling-what-you-did, connector-adverbs | cando.b1.speaking | Telling a story or a film plot in order with najpierw, potem, w końcu
expressing-opinion | Expressing an opinion | phrasing | B1 | subordinators-basic | cando.b1.speaking, cando.b1.online | myśleć, że; moim zdaniem; wydawać się with a dative and że; and asking for others' views
cause-and-consequence | Cause and consequence | phrasing | B1 | connector-adverbs | cando.b1.speaking, cando.b1.writing | Giving reasons and results with bo, ponieważ, dlatego, więc and przez to
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and complaining politely in a shop, office or flat
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | conditional-full, future-tense | cando.b1.speaking | Talking about plans and hopes with the future, the conditional and mieć nadzieję, że
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Commenting and replying on social media and forums
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Passing on the main information of a clear text
checking-understanding | Checking understanding | phrasing | B1 | indirect-speech-and-questions | cando.b1.interaction, cando.b1.mediation | Repeating back, asking with rozumieć, że in a czy question, and confirming details
informal-go-between | Informal go-between | phrasing | B1 | checking-understanding | cando.b1.mediation | Relaying the main sense of what is said between people informally
formal-register | Formal register | register | B1 | pan-pani-formal, polite-requests | cando.b1.writing, cando.b1.interaction | Formal letters and emails: Szanowni Państwo, Szanowna Pani, Z poważaniem, and Pozdrawiam for the semi-formal
spoken-vs-written-polish | Spoken and written Polish | register | B1 | everyday-spoken-forms, informal-messages | cando.b1.listening, cando.b1.writing | What differs between everyday speech and the written standard (particles, reductions, co as a relative, colloquial words) and why writing keeps the standard
indirect-politeness | Indirect politeness | register | B1 | conditional-full, polite-requests | cando.b1.interaction | Softening with the conditional, chyba, może, trochę and diminutives (na chwileczkę)
```

### B2 (33 concepts)

```concepts
passive-and-nominal-style | Passive and nominal style | grammar | B2 | passive-participles, verbal-nouns-nie | cando.b2.reading, cando.b2.writing | The written passive, the -no and -to forms and nominalisations in news and reports
active-participles | Active participles | grammar | B2 | passive-participles | cando.b2.reading, cando.b2.grammar | -ący adjectival participles (pracujący, rosnący), the -ąc adverbial participle (idąc, mówiąc), and the -wszy form recognised (zrobiwszy)
conditional-past-and-concession | Past conditional and concession | grammar | B2 | conditional-full | cando.b2.grammar, cando.b2.writing | The conditional for past regret, and chociaż, choć, mimo że, nawet jeśli and aczkolwiek
prefix-figurative-meanings | Figurative prefix meanings | grammar | B2 | prefixed-verbs-meaning | cando.b2.grammar, cando.b2.vocabulary | Prefixed verbs with figurative meanings, and the się combinations for doing enough (najeść się, wyspać się) and for bursting into an action (rozpłakać się)
word-formation | Word formation | grammar | B2 | verbal-nouns-nie | cando.b2.vocabulary, cando.b2.grammar | Productive suffixes and prefixes (-ość, -anie, -ciel, -nik, -ski, -owy, nie-) and the augmentative -isko
irregular-and-mixed-nouns | Irregular and mixed nouns | grammar | B2 | plural-declension-full | cando.b2.grammar | Irregular paradigms (człowiek and ludzie, rok and lata, ręka and ręce, oko and oczy, dziecko and dzieci, przyjaciel), masculine nouns in -a, and loans in -um that do not change in the singular
correlative-structures | to, co; ten, kto | grammar | B2 | indirect-speech-and-questions | cando.b2.grammar, cando.b2.writing | Correlative pairs (to, co; ten, kto; tam, gdzie; tak, żeby; tyle, ile; im ... tym with comparatives)
iterative-verbs-and-aspect-nuance | Iteratives and aspect nuance | grammar | B2 | aspect-in-narrative-and-commands | cando.b2.grammar | Habitual verbs (bywać, and the rarer czytywać recognised) and finer choices of aspect
reported-speech-podobno | podobno and reporting | grammar | B2 | indirect-speech-and-questions | cando.b2.mediation, cando.b2.grammar | podobno and ponoć for it is said, rzekomo and jakoby for distance, and reporting verbs that show the speaker's stance
sie-and-clitic-placement | Where się and short pronouns go | grammar | B2 | word-order-and-emphasis, pronoun-case-forms | cando.b2.grammar | The placement of się and short pronouns in longer sentences and their order together (mi się, go nie); drifting far from the verb in a long sentence is a style point, not an error
numeral-declension | Declining numbers | grammar | B2 | ordinals-and-dates, plural-declension-full | cando.b2.grammar, cando.b2.writing | Numbers in all cases (dwóch, trzem, pięcioma, stu, tysiąca), as written and read aloud, and the simplifications of speech
news-and-media-vocab | News and media | vocabulary | B2 | everyday-admin-vocab | cando.b2.vocabulary, cando.b2.listening | The vocabulary of news, broadcasting and the press
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Government, the Sejm and Senate, elections, regions and public debate
business-and-economy-vocab | Business and economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, markets, prices and the economy
science-environment-vocab | Science and environment | vocabulary | B2 | nature-and-animals-vocab | cando.b2.vocabulary | Science, climate and the environment
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Literature, film, music, theatre and games
word-building | Word building | vocabulary | B2 | word-formation | cando.b2.vocabulary | Growing vocabulary from roots, prefixes and suffixes, and guessing unknown words
regional-standard-pronunciation | Regional standard speech | pronunciation | B2 | assimilation-across-words, intonation-patterns | cando.b2.listening, cando.b2.phonology | The Kraków and Poznań voicing across words (brat ojca said with a voiced final t) beside the Warsaw voiceless pattern, and regional melodies; never marked wrong; recognition only
reading-aloud-standard | Reading aloud | pronunciation | B2 | nasal-vowel-variants, stress-exceptions-and-variation | cando.b2.phonology, cando.b2.speaking | The careful pronunciation of news reading and formal speech: nasal vowels, numbers and the careful stress of -liśmy and conditional forms
argument-connectors | Argument connectors | phrasing | B2 | connector-adverbs | cando.b2.writing, cando.b2.speaking | po pierwsze, poza tym, co więcej, niemniej, w związku z tym, wynikać z
concession-and-opposition | Concession and opposition | phrasing | B2 | conditional-past-and-concession | cando.b2.writing, cando.b2.interaction | Conceding a point and opposing it
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, developing others' ideas and keeping a discussion moving
hedging-and-nuance | Hedging and nuance | phrasing | B2 | indirect-politeness | cando.b2.speaking, cando.b2.interaction | chyba, raczej, prawdopodobnie, do pewnego stopnia and the conditional to soften claims
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working with several people online, linking contributions and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion | cando.b2.interaction | Disagreeing politely and defending a view
reformulating | Reformulating | phrasing | B2 | spoken-fillers | cando.b2.interaction, cando.b2.speaking | czyli, to znaczy, innymi słowy, chodzić o to, że
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, reported-speech-podobno | cando.b2.mediation | Passing on detailed information and arguments from complex texts
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Laying out an argument with its advantages and disadvantages
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | passive-and-nominal-style | cando.b2.vocabulary, cando.b2.writing | Fixed verb-noun pairs (podjąć decyzję, zadać pytanie, wziąć pod uwagę, zwrócić uwagę)
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Reports, applications and professional emails
everyday-colloquial-polish | Everyday colloquial Polish | register | B2 | spoken-vs-written-polish, everyday-slang-and-loans | cando.b2.listening, cando.b2.interaction | Fast colloquial Polish of vlogs, podcasts and talk shows, followed and answered in kind
media-register | Media register | register | B2 | news-and-media-vocab | cando.b2.reading, cando.b2.listening | The styles of public and commercial broadcasters, online portals and tabloids, and how each signals its stance
feminine-titles-and-forms | Feminine job titles | register | B2 | jobs-vocab, titles-and-address | cando.b2.vocabulary, cando.b2.interaction | Feminine job and title forms: the long-established (nauczycielka, pani doktor), the newer and debated (ministra, psycholożka), and how speakers choose; every choice presented as valid
```

### C1 (24 concepts)

```concepts
complex-sentence-architecture | Complex sentences | grammar | C1 | correlative-structures, passive-and-nominal-style | cando.c1.writing, cando.c1.grammar | Long sentences with several correlatives, participial phrases and embedded clauses, written and read
colloquial-syntax | Colloquial syntax | grammar | C1 | everyday-colloquial-polish | cando.c1.listening, cando.c1.grammar | The syntax of real conversation: co as an all-purpose relative, a topic named first and picked up again with to or a pronoun, broken-off sentences
adverbial-participles-in-writing | -ąc and -wszy in writing | grammar | C1 | active-participles | cando.c1.writing, cando.c1.reading | Adverbial participle phrases used in writing, with the rule that they share the subject of the main clause
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Academic and abstract vocabulary
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Proverbs, sayings and shared cultural references, including film and cabaret quotations
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing between near-synonyms
colloquial-lexicon | Colloquial lexicon | vocabulary | C1 | everyday-colloquial-polish | cando.c1.vocabulary, cando.c1.listening | Slang and colloquial words (kasa, hajs, gadać, kumpel, wkurzać się) and their register
expressive-intonation | Expressive intonation | pronunciation | C1 | intonation-patterns | cando.c1.phonology | Intonation for irony, surprise, emphasis and attitude
dialect-pronunciation | Dialect pronunciation | pronunciation | C1 | regional-standard-pronunciation | cando.c1.listening, cando.c1.phonology | Recognising the main regional pronunciations, including Silesian, Podhale highland and Masovian speech and Kashubian-influenced Polish; recognition only
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and debating complex subjects
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining cultural references and managing ambiguity
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, colloquial-lexicon | cando.c1.interaction | Using idiom naturally and spontaneously
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Recognising and using irony, self-irony and understatement
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions and weighing viewpoints
storytelling-and-anecdote | Storytelling | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a vivid anecdote with timing and listener involvement
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several sources into one account, attributing each claim
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idioms, diminutives | cando.c1.listening, cando.c1.reading | Puns, diminutive play and the styles of Polish cabaret and stand-up
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors, sie-and-clitic-placement | cando.c1.writing | Linking a long text with reference words, connectors and word order
register-switching | Register switching | register | C1 | formal-register, everyday-colloquial-polish | cando.c1.speaking, cando.c1.interaction | Moving between formal, neutral and colloquial Polish as the situation changes, including between pan or pani and ty
online-tone-and-register | Online tone and register | register | C1 | informal-messages, formal-register | cando.c1.online | Adapting tone and register to platform and audience online
strong-language-awareness | Strong language | register | C1 | colloquial-lexicon | cando.c1.vocabulary, cando.c1.listening | Recognising swearing, very frequent in casual speech and film, including its use as a filler, and how strong each word is; never taught for use; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | active-participles, media-register | cando.c1.reading | The conventions of literary prose and of quality journalism
regions-and-regional-languages | Regions and regional languages | register | C1 | dialect-pronunciation | cando.c1.listening, cando.c1.mediation | The main dialect areas, Kashubian as a regional language with its own standard, Silesian and the debate over its status, highland speech, and the Polish of Lithuania, Ukraine and the diaspora; recognition only
official-polish | Official Polish | register | C1 | everyday-admin-vocab, passive-and-nominal-style | cando.c1.reading, cando.c1.mediation | Reading letters and decisions from offices (tax, social insurance, registration) and explaining them in plain Polish
```

### C2 (17 concepts)

```concepts
literary-forms-recognition | Literary and archaic forms | grammar | C2 | adverbial-participles-in-writing | cando.c2.reading | The pluperfect (poszedł był), short adjectives (zdrów, gotów, rad), older case forms and the language of older literature, recognition only
stylistic-word-order | Stylistic word order | grammar | C2 | sie-and-clitic-placement, complex-sentence-architecture | cando.c2.writing, cando.c2.grammar | Marked orders for rhythm and emphasis across long sentences
orthography-and-norm-points | Spelling norms | grammar | C2 | spelling-o-u-rz-z-ch-h, spoken-vs-written-polish | cando.c2.writing | The points natives also look up: nie written together or apart, capitals and hyphens under the rules in force from 1 January 2026, commas, and the PWN and RJP guidance
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The connotations of near-synonyms, including historically loaded words
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare, literary and dated words met in literature and essays
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.speaking | Full control of stress, melody and the nasal vowels for fine distinctions of meaning
regional-accents | Regional accents | pronunciation | C2 | dialect-pronunciation | cando.c2.listening, cando.c2.phonology | Following regional speech at natural speed; recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.reading, cando.c2.interaction | Understanding and making allusions and sophisticated wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, irony-and-understatement | cando.c2.mediation | Explaining how a text presents facts and arguments, including slant and irony
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance, discourse-particles | cando.c2.interaction, cando.c2.speaking | Conveying finer shades of meaning with particles, diminutives and degree words
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion, professional-writing-register | cando.c2.writing | The structure and style of reports, reviews, essays and complex letters
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.speaking | Restructuring around a difficulty so smoothly that listeners hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | regions-and-regional-languages, register-switching | cando.c2.listening, cando.c2.mediation | What regional, social and generational variation, and the choice of formal or colloquial Polish, signal
institutional-and-diplomatic-register | Institutional register | register | C2 | official-polish, professional-writing-register | cando.c2.writing, cando.c2.online | The register of institutions, diplomacy and formal public speech
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references, titles-and-address | cando.c2.mediation | Mediating between Polish and other norms of address, titles, directness and hospitality
```
