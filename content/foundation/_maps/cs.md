<!-- Source commit: 6de1b649fbaa1d088a27574445ab88c152522212; path: docs/curriculum/cs.md -->
# Czech (cs): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Czech needs: three genders
with animacy, seven cases including a vocative that is used every day, verbal aspect, verbs of
motion, clitics fixed in second position, vowel length independent of stress, and above all the
distance between written standard Czech (*spisovná čeština*) and the Common Czech (*obecná
čeština*) that most people in Bohemia speak. It is not a translation of the French or German
map. Claude drafted it from reference grammars and general knowledge. No native speaker or
Czech linguist has reviewed it.

**Revision (9 Dec 2026, session 8).** Completeness pass against the languages-B checklist
(`docs/curriculum/notes/README.md` §5); the per-item table is in `docs/curriculum/notes/cs.md`
§1. Ten concepts added, none renamed, deleted or re-levelled: A1 `typing-czech-diacritics`
(S2); A2 `imperative-full-and-at` (G11, G23), `adverbs-from-adjectives` (G13 and adverb
formation), `consonant-and-vowel-alternations` (stem alternations behind every case ending),
`holidays-and-customs-vocab` (V4); B1 `two-way-prepositions` (G15), `time-clauses-nez-dokud`
(G18), `reflexive-sebe-and-reciprocals` (G3, G22), `causation-nechat-dat` (G22),
`impersonal-modal-predicates` (G12). Three descriptions widened: `yes-no-questions` names the
tag questions *ne?* and *viď?* (G10); `tykani-vs-vykani` names the singular *-l* form and
adjective with *vy* to one person (G29); `discourse-particles` names *přece*, *vždyť* and
*snad* (G27). Totals move from 214 to 224 concepts (201 counted for level-up). The CNC data
licence agreement was read today: it forbids commercial use of ORTOFON and ORAL data and of
statistics derived from them, so judgement call 9 below is settled against them (notes §4 at the time; now `frequency/cs.md`).
Still AI-drafted only; no native speaker has reviewed it, and none is promised.

**Resolver revision (9 Dec 2026, session 8, after two AI reviews; `docs/curriculum/reviews/cs.md`).**
One re-level, no renames or deletions: `numerals-ordinal-and-dates` B1 → A2 (dates are A1–A2
survival content; an A1 date chunk is added to `days-months-seasons`). Descriptions corrected:
`accusative-singular` (soft feminine *-e* → *-i*), `two-way-prepositions` (*v* is location-only;
posture pairs added), `indefinite-and-negative-pronouns` (the *-si* series is bookish),
`nominative-plural` (*-ové*, *-é*), `consonant-and-vowel-alternations` (fleeting *e*),
`present-conjugation-types` (*-ne-*, *-je-* types), `past-tense-l-participle` (*-li*/*-ly*, 2sg
*-s* contractions), `modal-verbs`, `numbers-time`, `adverbs-from-adjectives` (standard status of
*můžu*, *ve*, *víc*, *dřív*), `first-syllable-stress`, `body-vocab`, `noun-gender-and-animacy`,
`days-months-seasons`, `letter-sound-correspondence`, `passive-participles`,
`motion-verbs-determinate`, `if-clauses-kdyby-jestli`, `common-czech-sound-changes`,
`common-czech-endings`, `spoken-vs-written-czech`, `titles-and-address`, `tykani-vs-vykani`,
`spisovna-and-obecna-cestina` and `literary-and-archaic-forms`. Clause-level Czech replaced by
labels in `aby-clauses`, `relative-ktery-and-co`, `aspect-in-narrative-and-commands`,
`reflexive-passive-and-byt`, `checking-understanding` and `polite-requests`. Prerequisite added:
`adjective-declension-singular` for `relative-ktery-and-co`. Counts now 60/45/46/32/24/17 = 224
(201 for level-up). The grading notes gain the recognition-only list, the A1 typed formats and
the *i*/*y* rule; promises of native or teacher review were removed.

**Migration to the shared standard (9 Dec 2026, session 8, after the reviews).** The language now
follows `docs/languages/STANDARD.md`: five files (this map; `notes/cs.md`, `phonology/cs.md`,
`frequency/cs.md`, `reviews/cs.md`). This map gains the `## Completeness checklist` section with its
```` ```coverage ```` block, built from the old completeness table of the notes and checked against
STANDARD §3.3. One concept added, none renamed, deleted or re-levelled: A2 `vedet-znat-umet`, because
the universal domain `v-confusable-verbs` names the know/know contrast and Czech had no concept for
*vědět*, *znát* and *umět*. The reviewers did not see it; it is logged under "Post-review changes
(migration)" in `docs/curriculum/reviews/cs.md`. Totals now 225 concepts (202 for level-up); per
level 60/46/46/32/24/17. The former open items of the review are judgement calls 11–23 below.

**Launch level.** The owner decided on 8 December 2026 that every launch language ships at
full launch level, with no beta label (`redesign-pass3-notes.md`, "The full launch list").
Nothing in this map is labelled beta. Routing, sources and the build checklist are in
`docs/languages/cs.md`.

**Evidence tags.**
- **[V]** checked on the day named against a source named in Sources (8 December 2026 for the
  first draft; 9 December 2026 for the CNC data licence agreement read in the revision).
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every Czech example form in this file is [I]**, checked by AI reviewers only. Forms are
  kept minimal: single words, endings and two- or three-word chunks, used as labels, in line
  with `can-do.md` §3.

---

## Variety, orthography and the Common Czech decision

**Variety taught: Standard Czech in its real spoken use** *(judgement, following the brief for
this map)*. Czech has three layers that every native moves between [I]:
- **spisovná čeština**, the written standard: writing, news reading, official texts, formal
  speeches;
- **hovorová čeština**, the colloquial standard: the relaxed educated speech of radio talk,
  interviews and the workplace, with some spoken forms (*můžu*, *jo*, *byl sem* in
  pronunciation);
- **obecná čeština**, Common Czech: the everyday speech of Bohemia and, increasingly, of
  national media, vlogs, film dialogue and chat. Its markers are *-ej* for *-ý* (*dobrej*),
  *-ý* or *-í* for *-é* (*dobrý pivo*, *mlíko*), *v-* before initial *o-* (*vokno*), one plural
  adjective ending for all genders (*ty dobrý lidi*), and *-ma* in the instrumental plural
  (*s kamarádama*), and *-aj*/*-ej* for the 3pl *-ají*/*-ejí* [I; SH, NES].

*Hovorová čeština* is a codified label rather than a settled variety: descriptive work also
speaks of everyday spoken Czech (*běžně mluvená čeština*) as a continuum between the standard and
*obecná čeština* [I]. The three-layer model is kept as a teaching simplification
(`spoken-vs-written-czech`) *(judgement)*.

**The frequency-first rules** *(judgement)*:
1. **Recognised from A1, everywhere:** Common Czech sounds and endings are heard in almost every
   feed clip outside the news, so learners meet them from the first week
   (`common-czech-sound-changes`, `spisovna-and-obecna-cestina`).
2. **Produced in speech and chat from A1–A2:** the high-frequency spoken items (*jo*, *čau*,
   *díky*, *nashle*, *můžu* (standard, beside the formal *mohu*), the pronunciation *sem* for *jsem*, *ten* and *ta* as *the*) from
   A1; the Common Czech endings systematically from A2 (`common-czech-endings`). The grader
   accepts both standard and Common Czech in every informal task.
3. **Written standard for writing:** forms, emails and formal tasks use the standard from A1;
   the three layers are made explicit at B1 (`spoken-vs-written-czech`).
4. **Recognition only:** *jenž* (`relative-jenz-recognition`, B1), the transgressives
   (`transgressives-recognition`, C1), the genitive object and other archaic forms
   (`literary-and-archaic-forms`, C2).
5. **Moravia and Silesia.** Common Czech is mainly Bohemian; Moravian and Silesian speakers use
   other regional forms and often keep *ý* where Bohemians say *ej* [I]. Moravian standard
   speech is heard without penalty from B2 (`moravian-and-bohemian-speech`) and dialects are
   taught for recognition at C1 (`dialect-awareness`). Okiri never presents Bohemian Common
   Czech as "the real Czech" and Moravian speech as a deviation.

**Orthography.** The norms of the Czech Language Institute (Ústav pro jazyk český, ÚJČ AV ČR):
*Pravidla českého pravopisu* [I] and the *Internetová jazyková příručka* at
prirucka.ujc.cas.cz [V Internetová jazyková příručka, prirucka.ujc.cas.cz, read 2026-12-09: run by the ÚJČ, with a Výslovnost chapter]. Length (*čárka*, *kroužek*) and *háček* change words and
are graded; but much informal Czech online is typed without diacritics [I], so informal chat
answers without diacritics are accepted with a note *(judgement)*, and never in formal tasks
(`docs/languages/cs.md` §2.3).

**Slovak.** Czech and Slovak are largely mutually intelligible, and Slovak is a launch language
of its own [I] (`redesign-pass3-notes.md`, full launch list). Slovak clips are not Czech
content; they are tagged and excluded from the Czech feed except at C1–C2 for interest.

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr. Contrast notes are below.

**Reference descriptions used.**
- **RP A1–B2:** the Czech reference level descriptions for Czech as a foreign language,
  published by the Ministry of Education (MŠMT): *Čeština jako cizí jazyk, úroveň A1*
  (Hádková, Línek, Vlasáková, 2005), A2 (2005), the Threshold level (B1, 2001) and B2 (2005)
  [V: existence, authors and dates via search results; contents not read]. Placements attributed
  to them are from my knowledge of the textbook tradition [I].
- **RP-TP:** *Referenční popis češtiny pro účely zkoušky z českého jazyka pro trvalý pobyt*,
  levels A1 and A2 (Cvejnová et al., NÚV) [V exists, via search result]. The permanent-residence
  exam is at A2 [V Čeština pro cizince, cestina-pro-cizince.cz/trvaly-pobyt/en/, read 2026-12-09] (the date "since 1 September 2021" is [I]: the portal links the 2021-09-01 version of Government Regulation 31/2016 but states no date), so this description is
  a good check on A1–A2.
- **PMČ:** Karlík, Nekula, Rusínová (eds.), *Příruční mluvnice češtiny* [I].
- **NA:** Naughton, *Czech: An Essential Grammar* (Routledge), the standard learner reference
  grammar in English [I].
- **SH:** Sgall, Hronek et al., *Variation in Language: Code Switching in Czech as a Challenge
  for Sociolinguistics* and Hronek, *Obecná čeština*, for Common Czech [I].
- **NES:** *Nový encyklopedický slovník češtiny* (CzechEncy online), entries on *obecná
  čeština*, *hovorová čeština* and the dialects [I].
- **PAL:** Palková, *Fonetika a fonologie češtiny* (1994) [I].
- **ÚJČ, PČP:** the ÚJČ language handbook online [V Internetová jazyková příručka, prirucka.ujc.cas.cz, read 2026-12-09] and *Pravidla českého pravopisu*
  [I].
- **ORT:** ORTOFON v3, the Czech National Corpus's corpus of informal spoken Czech: 2.98 million
  tokens, 243 hours, 1,121 speakers, with orthographic and phonetic transcription [V ORTOFON page, wiki.korpus.cz/doku.php/en:cnk:ortofon, read 2026-12-09].
- **CEFR:** a communicative target from the shared can-do layer (`can-do.md`).

**How far the sources were checked.** No reference grammar or reference level description was
read at the inventory level in this pass. Level placements are mine *(judgement)*, informed by
the reference descriptions as I know them [I]. Checking A1–A2 against RP-TP and the A2
residence exam, and B1–B2 against the MŠMT descriptions, is the first verification task.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py`. Pronunciation concepts are
excluded from level-up (owner decision D8 in `curriculum-map.md`).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 26 | 24 | 22 | 11 | 3 | 3 | 89 |
| Vocabulary | 15 | 10 | 6 | 6 | 4 | 2 | 43 |
| Pronunciation | 11 | 3 | 3 | 2 | 2 | 2 | 23 |
| Phrasing | 5 | 6 | 12 | 10 | 9 | 7 | 49 |
| Register | 3 | 3 | 3 | 3 | 6 | 3 | 21 |
| **All concepts** | 60 | 46 | 46 | 32 | 24 | 17 | 225 |
| **Counted for level-up** (excluding pronunciation, D8) | 49 | 43 | 43 | 30 | 22 | 15 | 202 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through predictable exchanges with gender, the object case, location chunks, the vocative and the past tense; hears Common Czech from day one | Tells what happened with the right aspect; all singular cases; motion verbs; Common Czech endings in use | Independent on familiar topics: plural cases, the conditional, *aby*, the passive, the three layers of Czech | Follows news and argument: participles, nominal style, reported speech with *prý*; fast Common Czech | Reads official and literary Czech; follows slang, Moravian and Silesian speech | Controls style, connotation and variation, including archaic literary forms |
| **Receptive vocabulary target, cumulative lemmas (planning numbers, as French D5)** | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media the learner can follow** | Learner-directed Czech, very slow, strong visuals, both subtitles | Slow, clear learner series, street interviews and children's content with Czech subtitles | Vlogs, explainers and regional news at moderate speed | Normal-speed news, talk shows, podcasts, most series and films | Fast Common Czech, comedy, slang, Moravian and Silesian speech | Anything, including literary readings and dense debate |

**Total:** 225 concepts (grammar 89, vocabulary 43, pronunciation 23, phrasing 49, register 21); 202 count for level-up (revision of 9 December 2026: ten added; migration of the same day: `vedet-znat-umet` added). Of the ids, 103 are the shared ids of `can-do.md` §2 (all of them) and
the rest are Czech-specific. Nothing is authored yet.

**Why the shape differs.** Czech front-loads case morphology as German and Finnish do, but
differently: A1 can-dos need gender, the object case, location and direction, *with*, and the
vocative for addressing anyone, so A1 teaches the frequent case forms as chunks
(`locative-basic`, `motion-to-places`, `genitive-after-quantities`) and the full singular
paradigms at A2. Aspect arrives at A2 because telling what happened needs it. The plural
paradigms, which Common Czech simplifies heavily in speech, are completed for writing at B1.

**Feed media** *(judgement)*: Common Czech is present in almost all unscripted Czech video, so
A1–A2 clips carry Czech subtitles in the standard spelling and a tap shows the Common Czech form
beside it. Moravian and Silesian speech from B2, tagged by region; dialect and strong slang
from C1, tagged so they never count as standard evidence.

---

## Level by level

The can-do statements for each level are in `can-do.md` §1 and are not restated. Settings are
adapted to Czech life (a *večerka* or supermarket, the PID Lítačka app, a pub, the weekend
*chata*, an office of the Ministry of the Interior for residence); the can-dos themselves are
unchanged. Each table lists the concepts of its level with their sources; the implementation
list has display names and can-do ids.

### A1: Breakthrough

Can-dos: `cando.a1.*` (`can-do.md` §1, A1).

**Concepts (60)**
- Grammar (26): `noun-gender-and-animacy`, `no-articles`, `personal-pronouns-and-drop`, `byt-present`, `present-conjugation-types`, `negation-ne-and-double`, `yes-no-questions`, `question-words`, `nominative-plural`, `accusative-singular`, `adjective-agreement-basic`, `possessives-muj-tvuj`, `demonstratives-ten-ta-to`, `locative-basic`, `motion-to-places`, `genitive-after-quantities`, `instrumental-s`, `vocative`, `modal-verbs`, `mit-rad-and-libit-se`, `reflexive-se-si`, `clitic-second-position`, `past-tense-l-participle`, `imperative-basic`, `motion-verbs-jit-jet`, `conjunctions-a-ale-nebo`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (11): `vowel-length`, `letter-sound-correspondence`, `palatal-consonants`, `r-hacek`, `syllabic-r-and-l`, `first-syllable-stress`, `voicing-assimilation`, `common-czech-sound-changes`, `alphabet-and-spelling-aloud`, `question-intonation`, `typing-czech-diacritics`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (3): `greetings-politeness`, `tykani-vs-vykani`, `spisovna-and-obecna-cestina`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `noun-gender-and-animacy` | grammar | Masculine animate, masculine inanimate, feminine and neuter, guessed from the ending (consonant, -a, -o, -e, -í) with the frequent exceptions learnt with each noun; masculine animates in -a (předseda) and -e (soudce) follow natural gender | — | RP A1 [I]; NA [I] |
| `no-articles` | grammar | Czech has no articles; definiteness shows in word order, and ten, ta, to often work like the in speech | `noun-gender-and-animacy` | PMČ [I]; NES [I] |
| `personal-pronouns-and-drop` | grammar | já, ty, on, ona, ono, my, vy, oni; the verb ending already shows the person, so pronouns appear only for emphasis | `noun-gender-and-animacy` | RP A1 [I] |
| `byt-present` | grammar | jsem, jsi, je, jsme, jste, jsou; the spoken jseš recognised, and není for is not | `personal-pronouns-and-drop` | RP A1 [I]; SH [I] |
| `present-conjugation-types` | grammar | The -á- type (dělat), -í- type (mluvit), -uje- type (pracovat), -e- type (číst, psát), -ne- type (-nout verbs such as zapomenout, and začít) and -je- type (pít, krýt), and mít | `byt-present` | RP A1 [I]; NA [I] |
| `negation-ne-and-double` | grammar | ne- written together with the verb, and double negation with nikdo, nic, nikde, nikdy | `present-conjugation-types` | RP A1 [I] |
| `yes-no-questions` | grammar | Statement word order or the verb first, marked by melody; jo as the everyday yes and ano as the neutral one; the tag questions ne? and viď? (viďte to vy) | `present-conjugation-types` | PMČ [I]; SH [I] |
| `question-words` | grammar | co, kdo, kde, kam, odkud, kdy, jak, kolik, proč, který, jaký, čí | `yes-no-questions` | RP A1 [I] |
| `nominative-plural` | grammar | The frequent plural endings by gender (-y, -i, -e, -a), the masculine animate -ové (one-syllable nouns and names) and -é (the učitel and -an types: učitelé, občané), and the irregular lidé and děti | `noun-gender-and-animacy` | RP A1 [I] |
| `accusative-singular` | grammar | Direct objects: feminine -a to -u and soft -e to -i, consonant-final feminines (the -ost and -eň types) unchanged; -a (soft -e) for animate masculines; no change for inanimates and neuters; after mít, chtít, potřebovat | `noun-gender-and-animacy` | RP A1 [I]; NA [I] |
| `adjective-agreement-basic` | grammar | Hard -ý, -á, -é and soft -í adjectives in the basic and object forms of the singular | `accusative-singular` | RP A1 [I] |
| `possessives-muj-tvuj` | grammar | můj, tvůj, jeho, její, náš, váš, jejich in the basic and object forms | `adjective-agreement-basic` | RP A1 [I] |
| `demonstratives-ten-ta-to` | grammar | ten, ta, to for this, that and the; tenhle and tamten; to je for this is | `no-articles` | PMČ [I]; SH [I] |
| `locative-basic` | grammar | v or na with the locative for where something is, learnt as frequent chunks (v Praze, na poště, v práci), and which places take na | `noun-gender-and-animacy` | RP A1 [I]; chunk-first placement *(judgement)* |
| `motion-to-places` | grammar | do with the genitive, na with the accusative and k with the dative for going somewhere, as chunks (do Prahy, na poštu, k doktorovi) | `locative-basic` | RP A1 [I]; chunk-first placement *(judgement)* |
| `genitive-after-quantities` | grammar | kolik, hodně, málo and numbers from five with the genitive plural, as chunks before the genitive is taught | `nominative-plural` | RP A1 [I] |
| `instrumental-s` | grammar | s with the instrumental for with (s kamarádem, s mlékem), and the frequent forms se mnou and s tebou | `noun-gender-and-animacy` | RP A1 [I] |
| `vocative` | grammar | The vocative used in every direct address (pane Nováku, Petře, Jano, paní Nováková unchanged) | `noun-gender-and-animacy` | RP A1 [I]; NA [I] |
| `modal-verbs` | grammar | chtít, moct (můžu, and the more formal mohu; both standard), muset, mít for should, smět, plus the infinitive | `present-conjugation-types` | RP A1 [I]; SH [I] |
| `mit-rad-and-libit-se` | grammar | mít rád for liking and loving, líbit se with mi for liking how something is, and chutnat for food | `modal-verbs` | RP A1 [I] |
| `reflexive-se-si` | grammar | Reflexive verbs with se and si (jmenovat se, učit se, dát si), heard in almost every sentence | `present-conjugation-types` | RP A1 [I] |
| `clitic-second-position` | grammar | se, si, jsem, mi, ti and ho go in the second position of the clause, whatever comes first | `reflexive-se-si` | PMČ [I]; NA [I] |
| `past-tense-l-participle` | grammar | -l, -la, -lo, -li or -ly with jsem and jsi, nothing in the third person; the -li/-ly ending taught here by the subject's gender; the 2sg contractions byls, ses, sis and the spoken byl sem and dropped -l (řek, moh) recognised | `byt-present`, `clitic-second-position` | RP A1 [I]; SH [I] |
| `imperative-basic` | grammar | The imperative forms heard in instructions and service (dejte, řekněte, pojďte, počkej) | `present-conjugation-types` | RP A1 [I] |
| `motion-verbs-jit-jet` | grammar | jít on foot and jet by vehicle, with the future půjdu and pojedu | `present-conjugation-types` | RP A1 [I]; NA [I] |
| `conjunctions-a-ale-nebo` | grammar | Joining words and clauses with a, ale and nebo, and taky (written také) for also | — | RP A1 [I] |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life, each with its gender | `noun-gender-and-animacy` | Frequency list |
| `numbers-time` | vocabulary | Numbers, jedna, dva and dvě by gender, the genitive after five, prices in crowns, the 24-hour clock with v or ve and the hour (ve tři) | `genitive-after-quantities` | RP A1 [I] |
| `family-vocab` | vocabulary | Family members, with the affectionate forms used inside families | `possessives-muj-tvuj` | CEFR |
| `food-drink-vocab` | vocabulary | Foods, drinks and meals as on menus and shopping lists | `accusative-singular` | CEFR |
| `home-vocab` | vocabulary | Rooms, furniture and household objects | `locative-basic` | CEFR |
| `colors-vocab` | vocabulary | Basic colours as agreeing adjectives | `adjective-agreement-basic` | CEFR |
| `body-vocab` | vocabulary | Parts of the body, including the irregular plurals oči, uši, ruce and the old dual forms of nohy (nohou, nohama) | `noun-gender-and-animacy` | CEFR; [I] |
| `clothing-vocab` | vocabulary | Everyday clothes, sizes and colours when shopping | `accusative-singular` | CEFR |
| `weather-vocab` | vocabulary | Weather words and sentences without a subject (prší, je zima, je teplo) | — | CEFR |
| `places-town-vocab` | vocabulary | Shops, services and places as named on signs, with v or na | `locative-basic` | CEFR |
| `directions-vocab` | vocabulary | Left, right, straight on and position words inside instructions | `imperative-basic` | CEFR |
| `jobs-vocab` | vocabulary | Job titles with masculine forms and feminine -ka and -ice forms | `noun-gender-and-animacy` | CEFR; RP A1 [I] |
| `days-months-seasons` | vocabulary | Days, months and seasons, written lower case, with v or ve and the accusative for days and v with the locative for months, the Czech month names unlike the Latin ones, and dates as chunks for a birthday and today (ordinal with the genitive month) | `locative-basic` | CEFR; ÚJČ [I] |
| `common-adjectives` | vocabulary | Frequent adjectives, with their spoken -ej forms heard | `adjective-agreement-basic` | CEFR; SH [I] |
| `common-verbs` | vocabulary | The most frequent verbs with their type and aspect partner marked | `present-conjugation-types` | Frequency list |
| `vowel-length` | pronunciation | Every vowel is short or long, marked with čárka or kroužek; length changes the word and is independent of stress | — | PAL [I] |
| `letter-sound-correspondence` | pronunciation | Spelling matches sound: háček letters, ch as one letter, i and y said alike, ů said like ú, ě after consonants, c as ts | `vowel-length` | PAL [I]; ÚJČ [I] |
| `palatal-consonants` | pronunciation | The soft consonants ď, ť and ň, also written as d, t, n before i, í and ě; mě said as mně | `letter-sound-correspondence` | PAL [I] |
| `r-hacek` | pronunciation | The sound of ř, voiced and voiceless, practised over weeks; an approximation is understood and never blocks progress | `letter-sound-correspondence` | PAL [I] |
| `syllabic-r-and-l` | pronunciation | r and l as the core of a syllable (vlk, prst, Brno) said without an inserted vowel | `letter-sound-correspondence` | PAL [I] |
| `first-syllable-stress` | pronunciation | Main stress on the first syllable; a one-syllable preposition normally carries the stress of the following word (do Prahy), though the noun may keep it with long or emphasised words, and both are accepted; never moved by long vowels | — | PAL [I] |
| `voicing-assimilation` | pronunciation | Voiced consonants said voiceless at the end of a word and before voiceless ones, and the reverse | `letter-sound-correspondence` | PAL [I] |
| `common-czech-sound-changes` | pronunciation | The sound changes heard in everyday speech in Bohemia: ej for ý in endings and stems (dobrej, bejt), í or ý for é, v- before o- (vokno), recognised from the start and accepted | `vowel-length` | SH [I]; NES [I]; ORT [V corpus exists] |
| `alphabet-and-spelling-aloud` | pronunciation | Letter names with háček and čárka spoken (s s háčkem, a s čárkou) and the symbols needed to spell an email address | `letter-sound-correspondence` | CEFR; [I] |
| `question-intonation` | pronunciation | A rise at the end of yes/no questions and a fall in question-word questions | `yes-no-questions`, `first-syllable-stress` | PAL [I] |
| `typing-czech-diacritics` | pronunciation | Typing háček, čárka and kroužek on phone and computer keyboards (long-press, the Czech layout's top row), and when chat without diacritics is accepted | `alphabet-and-spelling-aloud` | [I]; added 9 Dec 2026 (S2) *(judgement)* |
| `introducing-yourself` | phrasing | Name, origin, where you live, age, job and languages, and asking the same of others with ty or vy | `byt-present`, `question-words`, `greetings-politeness`, `tykani-vs-vykani` | CEFR (as French D3) |
| `likes-and-dislikes` | phrasing | Saying what you like and dislike with mít rád, rád plus a verb and líbit se | `mit-rad-and-libit-se` | CEFR (as French D3) |
| `everyday-transactions` | phrasing | Ordering, asking prices, buying and paying with chtěl bych as a chunk, dám si and prosím | `numbers-time`, `modal-verbs`, `accusative-singular` | CEFR |
| `simple-online-posts` | phrasing | Short posts about what you did or liked, reacting to posts, and the field labels of Czech forms (jméno, příjmení, datum narození) | `introducing-yourself`, `likes-and-dislikes`, `past-tense-l-participle` | CEFR (as French D9) |
| `relaying-simple-information` | phrasing | Passing on a name, number, price, time or place from a sign, notice or another person | `numbers-time`, `locative-basic` | CEFR (as French D9) |
| `greetings-politeness` | register | dobrý den, ahoj and čau, na shledanou and the spoken nashle, děkuju and díky, prosím in its several uses, promiňte | — | CEFR; [I] |
| `tykani-vs-vykani` | register | vy with plural verb forms to strangers, older people and at work; ty with friends, family and children; who offers ty first; the singular -l form and adjective with vy to one person (byl jste, jste unavený) recognised here and produced from titles-and-address | `personal-pronouns-and-drop` | RP A1 [I] |
| `spisovna-and-obecna-cestina` | register | Written standard Czech (spisovná čeština) and the Common Czech (obecná čeština) heard in most everyday speech in Bohemia: what differs and when each is expected; the frequent particles no, tak, hele and teda recognised in A1–A2 clips | `personal-pronouns-and-drop` | SH [I]; NES [I] |

**Placement.** Five choices are mine *(judgement)*:
- **Cases as chunks first.** `locative-basic`, `motion-to-places` and
  `genitive-after-quantities` teach the frequent preposition-plus-case chunks before the
  paradigms, as `de.md` does with `basic-prepositions-time-place`. The full singular cases are
  A2.
- **The vocative at A1** (`vocative`): Czech uses it in every direct address, including to
  strangers with *pane* and a surname, so it is inside `cando.a1.interaction`.
- **The past tense at A1** (`past-tense-l-participle`), for `cando.a1.online`; aspect waits for
  A2, and A1 past forms are mostly imperfective or fixed chunks.
- **Common Czech from A1 for listening** (`common-czech-sound-changes`,
  `spisovna-and-obecna-cestina`) and the A2 endings for production; the double load is lighter
  than in Finnish because the A1 production forms are the standard ones with a few
  high-frequency spoken items.
- **`r-hacek` is taught as practice, never as a gate.** *ř* is famously hard and many learners
  never fully acquire it [I]; an approximation is understood, so it is scored as feedback, not
  for progress.

### A2: Waystage

Can-dos: `cando.a2.*` (`can-do.md` §1, A2).

**Concepts (46)**
- Grammar (24): `verbal-aspect-pairs`, `future-tense`, `genitive-case`, `dative-case`, `locative-case-full`, `instrumental-case-full`, `pronoun-case-forms`, `plural-cases-basic`, `adjective-declension-singular`, `common-czech-endings`, `motion-verbs-determinate`, `comparative-superlative`, `dative-experiencer`, `subordinators-basic`, `conditional-polite`, `numerals-and-case`, `time-expressions`, `possessive-adjectives`, `relative-ktery-and-co`, `diminutives`, `imperative-full-and-at`, `adverbs-from-adjectives`, `consonant-and-vowel-alternations`, `numerals-ordinal-and-dates`.
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `holidays-and-customs-vocab`, `vedet-znat-umet`.
- Pronunciation (3): `vowel-length-contrasts`, `consonant-clusters`, `glottal-stop-and-linking`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did`.
- Register (3): `polite-requests`, `informal-messages`, `titles-and-address`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `verbal-aspect-pairs` | grammar | Imperfective for process and repetition, perfective for one completed action; pairs made with a prefix, a suffix change or another stem (brát and vzít) | `past-tense-l-participle` | RP A2 [I]; NA [I] |
| `future-tense` | grammar | budu plus an imperfective infinitive, and the present of a perfective verb as its future | `verbal-aspect-pairs` | RP A2 [I] |
| `genitive-case` | grammar | Singular genitive forms after do, z, od, u, bez, vedle and for possession (auto mého bratra) | `motion-to-places`, `genitive-after-quantities` | RP A2 [I] |
| `dative-case` | grammar | Singular dative forms after k, proti and kvůli, and with dát, říct, pomoct and zavolat | `accusative-singular` | RP A2 [I] |
| `locative-case-full` | grammar | Singular locative endings (-e or -ě, -u, -i) after v, na, o and po | `locative-basic` | RP A2 [I] |
| `instrumental-case-full` | grammar | Singular instrumental forms after s, před, za, nad, pod and mezi, and for means (jet autem) | `instrumental-s` | RP A2 [I] |
| `pronoun-case-forms` | grammar | Short and long forms (mi and mně, ho and jeho), and the n- after prepositions (s ním, k ní) | `clitic-second-position`, `dative-case` | RP A2 [I]; NA [I] |
| `plural-cases-basic` | grammar | Plural object and location forms in frequent chunks, and the spoken instrumental -ma (s kamarádama) heard everywhere | `nominative-plural` | RP A2 [I]; SH [I] |
| `adjective-declension-singular` | grammar | Hard and soft adjective endings in every singular case | `adjective-agreement-basic`, `genitive-case` | RP A2 [I] |
| `common-czech-endings` | grammar | The everyday endings: -ej for -ý, -ý for -é, one plural adjective ending for all genders, -ma in the instrumental plural, and -aj or -ej for the 3pl -ají or -ejí; recognised always, used in casual chat and speech | `adjective-declension-singular`, `common-czech-sound-changes` | SH [I]; NES [I]; frequency *(judgement)* |
| `motion-verbs-determinate` | grammar | jít and chodit, jet and jezdit, letět and létat; the po- future of one-way verbs (půjdu, pojedu, poletím, ponesu, povezu); prefixed motion verbs (přijít, odejít, vejít) | `motion-verbs-jit-jet`, `verbal-aspect-pairs` | RP A2 [I]; NA [I] |
| `comparative-superlative` | grammar | -ejší and -ší, nej- for the superlative, než for than, and lepší, horší, větší, menší | `adjective-declension-singular` | RP A2 [I] |
| `dative-experiencer` | grammar | Feelings and states with a dative person: je mi zima, je mi líto, chce se mi, daří se mi | `dative-case`, `pronoun-case-forms` | RP A2 [I] |
| `subordinators-basic` | grammar | že, protože, když, jestli, až and aby as a chunk, with the comma before them | `conjunctions-a-ale-nebo` | RP A2 [I]; ÚJČ [I] |
| `conditional-polite` | grammar | chtěl or chtěla bych, mohl byste, bylo by možné as polite units before the full conditional at B1 | `modal-verbs`, `past-tense-l-participle` | RP A2 [I]; placement *(judgement)* |
| `numerals-and-case` | grammar | One agrees, two to four take the plural, five and up take the genitive plural; ages and prices | `genitive-case`, `nominative-plural` | RP A2 [I] |
| `time-expressions` | grammar | v pondělí, o víkendu, ve dvě hodiny, za hodinu, před týdnem, od ... do, and the case behind each | `locative-case-full` | RP A2 [I] |
| `possessive-adjectives` | grammar | Possessive adjectives from names (Petrův, Janin) and their everyday use beside the genitive | `adjective-declension-singular` | RP A2 [I] |
| `relative-ktery-and-co` | grammar | který agreeing with its noun, and the everyday invariable co with a resumptive pronoun heard in speech | `subordinators-basic`, `adjective-declension-singular` | PMČ [I]; SH [I] |
| `diminutives` | grammar | -ek, -ka, -ko and -íček, -ička, frequent in speech for small things, affection and politeness (chvilku, pivko) | `noun-gender-and-animacy` | PMČ [I] |
| `imperative-full-and-at` | grammar | Forming the imperative from the present stem (-0, -i, -ej; -me, -te), the first-person plural pojďme and dělejme, and ať with the present for let him, let them and wishes | `imperative-basic`, `verbal-aspect-pairs` | RP A2 [I]; NA [I]; added 9 Dec 2026 (G11, G23) |
| `adverbs-from-adjectives` | grammar | Adverbs in -e or -ě and -o from adjectives (dobře, rychle, dlouho), their comparatives (líp, colloquial for lépe; víc or více and dřív or dříve, both standard, the longer more formal; rychleji) and the predicative use (je hezky, je mi dobře) | `adjective-declension-singular`, `comparative-superlative` | RP A2 [I]; added 9 Dec 2026 (G13) |
| `consonant-and-vowel-alternations` | grammar | The stem changes behind the endings: k to c, h to z, ch to š, r to ř before -e or -i (Praha and v Praze, kluk and kluci), long to short vowels in the stem (dům and domu, kůň and koně), and the fleeting e, lost in oblique cases (pes and psa, den and dne, dárek and dárku) and inserted in the genitive plural (sestra and sester, okno and oken) | `locative-case-full`, `nominative-plural` | PMČ [I]; NA [I]; added 9 Dec 2026 *(judgement)* |
| `numerals-ordinal-and-dates` | grammar | Ordinals in dates (8. prosince), kolikátého, oba and obě, and the collective numerals for plural-only nouns | `numerals-and-case` | RP A2 [I]; re-levelled B1 → A2 on 9 Dec 2026 (review A17) *(judgement)* |
| `shopping-money-vocab` | vocabulary | Shops, quantities, prices, offers and paying by card | `everyday-transactions` | CEFR |
| `travel-transport-vocab` | vocabulary | Tickets, passes, apps, platforms, delays and announcements | `motion-verbs-determinate` | CEFR |
| `health-vocab` | vocabulary | Illness and pain (bolí mě, je mi špatně), the doctor's surgery and the pharmacy | `body-vocab`, `dative-experiencer` | CEFR |
| `daily-routine-vocab` | vocabulary | The day's routine verbs, many reflexive | `reflexive-se-si` | CEFR |
| `leisure-sports-vocab` | vocabulary | Hobbies, sports, hiking, the cottage and going out | `likes-and-dislikes` | CEFR |
| `describing-people` | vocabulary | Appearance and character | `adjective-declension-singular` | CEFR |
| `feelings-vocab` | vocabulary | Feelings and moods, many with a dative person | `dative-experiencer` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Forests, mountains, rivers, plants and animals | `locative-case-full` | CEFR |
| `holidays-and-customs-vocab` | vocabulary | Christmas Eve and Christmas, Easter, name days (svátek, jmeniny), state holidays and the customs and foods that go with them | `days-months-seasons`, `food-drink-vocab` | CEFR; [I]; added 9 Dec 2026 (V4) |
| `vedet-znat-umet` | vocabulary | Vědět for knowing a fact (with že or a question word), znát for knowing a person, place or thing (with the accusative), umět for knowing how to do something or a language, against moct for being able or allowed | `modal-verbs`, `accusative-singular` | RP A2 [I]; NA [I]; added at the migration, 9 Dec 2026 (domain `v-confusable-verbs`) *(judgement)* |
| `vowel-length-contrasts` | pronunciation | Minimal pairs for length in frequent words and endings, held without lengthening stressed short vowels | `vowel-length` | PAL [I] |
| `consonant-clusters` | pronunciation | Long clusters at the start of words (čtvrt, zmrzlina, pstruh) without inserted vowels | `syllabic-r-and-l`, `voicing-assimilation` | PAL [I] |
| `glottal-stop-and-linking` | pronunciation | The glottal stop before vowel-initial words in Bohemian speech and the smoother linking of Moravian speech, both accepted | `first-syllable-stress` | PAL [I] |
| `everyday-connectors` | phrasing | a, ale, nebo, protože, když, pak and potom to join simple sentences | `subordinators-basic` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining with a reason, suggesting a time and place, with nechceš? and půjdeme? | `conditional-polite`, `time-expressions` | CEFR |
| `online-transactions` | phrasing | Booking, ordering and registering online, and the confirmation messages | `simple-online-posts`, `everyday-transactions` | CEFR (as French D9) |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, message or announcement with píše, že | `relaying-simple-information`, `subordinators-basic` | CEFR (as French D9) |
| `group-task-language` | phrasing | Asking what others think, suggesting with pojďme and můžeme, agreeing and dividing up a simple task | `conditional-polite`, `imperative-basic` | CEFR (as French D9) |
| `telling-what-you-did` | phrasing | A short series of past events about the weekend, a trip or work, with the right aspect for each event | `past-tense-l-participle`, `verbal-aspect-pairs`, `everyday-connectors` | CEFR |
| `polite-requests` | register | Requests with the conditional, prosím vás, mohl byste and the conditional of vadit with dative vám | `conditional-polite`, `tykani-vs-vykani` | CEFR; [I] |
| `informal-messages` | register | Short chats in written Common Czech, often without diacritics, with its spellings and abbreviations | `spisovna-and-obecna-cestina`, `simple-online-posts` | CEFR; [I] |
| `titles-and-address` | register | pane and paní with the surname or title in the vocative (pane doktore, paní inženýrko), academic titles in formal settings, slečna as dated, female surnames in -ová, and first names and surnames declined in every case | `vocative`, `tykani-vs-vykani` | RP A2 [I]; [I] |

**Placement.** A2 is the case and aspect band: every singular case, aspect pairs and the
future, motion verbs, and numbers with case. `common-czech-endings` is grammar at A2 because it
is a parallel set of endings learners must recognise to follow speech and may use in casual
chat *(judgement)*. `diminutives` sits at A2 because they are among the most frequent derived
forms in everyday speech (*chvilku*, *pivko*) [I]. `titles-and-address` is a register id because
academic and professional titles are used in address far more than in English-speaking
countries [I].
Added on 9 December 2026 *(judgement)*: `imperative-full-and-at`, because A2 instructions and
suggestions need imperatives beyond the A1 chunks; `adverbs-from-adjectives`, which A2
descriptions and comparisons need; `consonant-and-vowel-alternations`, because the full
singular cases cannot be produced without the stem changes; and `holidays-and-customs-vocab`.
Added at the migration to the shared standard (9 December 2026) *(judgement)*: `vedet-znat-umet`,
because the universal domain `v-confusable-verbs` names the know/know contrast and Czech had no
concept for *vědět*, *znát* and *umět* (against *moct*); A2, because A1 meets them only as
chunks and A2 can-dos (saying what one can do, asking whether someone knows a place or person)
need the choice.
Re-levelled on 9 December 2026 *(judgement, review A17)*: `numerals-ordinal-and-dates` from B1,
because dates (ordinal plus genitive month) are needed for forms, appointments and birthdays at
A1–A2; the A1 chunk for a birthday and today sits in `days-months-seasons`.

### B1: Threshold

Can-dos: `cando.b1.*` (`can-do.md` §1, B1).

**Concepts (46)**
- Grammar (22): `conditional-full`, `if-clauses-kdyby-jestli`, `aby-clauses`, `plural-declension-full`, `reflexive-passive-and-byt`, `passive-participles`, `aspect-in-narrative-and-commands`, `prefixed-verbs-meaning`, `indefinite-and-negative-pronouns`, `indirect-speech-and-questions`, `verbal-nouns-ni`, `connector-adverbs`, `word-order-and-emphasis`, `reflexive-svuj`, `verb-government`, `relative-jenz-recognition`, `i-y-spelling`, `two-way-prepositions`, `time-clauses-nez-dokud`, `reflexive-sebe-and-reciprocals`, `causation-nechat-dat`, `impersonal-modal-predicates`.
- Vocabulary (6): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `everyday-slang-and-loans`.
- Pronunciation (3): `connected-speech-reductions`, `intonation-patterns`, `assimilation-across-words`.
- Phrasing (12): `discourse-particles`, `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (3): `formal-register`, `spoken-vs-written-czech`, `indirect-politeness`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `conditional-full` | grammar | bych, bys, by, bychom, byste, by with the -l form in all persons; the past conditional recognised | `conditional-polite` | RP B1 [I] |
| `if-clauses-kdyby-jestli` | grammar | jestli and když for real conditions, kdyby with its person forms (kdybych, kdybys; spoken kdybysme beside kdybychom) for unreal ones | `conditional-full`, `subordinators-basic` | RP B1 [I] |
| `aby-clauses` | grammar | aby with its person forms (abych, abys) and the -l form for purpose, wishes and requests, as after chtít with a different subject | `conditional-full` | RP B1 [I] |
| `plural-declension-full` | grammar | All plural case endings of nouns and adjectives in writing, contrasted with the merged spoken forms | `plural-cases-basic`, `adjective-declension-singular` | RP B1 [I]; SH [I] |
| `reflexive-passive-and-byt` | grammar | The reflexive passive (prodává se, and nekouří se on signs) and být with the passive participle (byl postaven) | `reflexive-se-si`, `past-tense-l-participle` | RP B1 [I] |
| `passive-participles` | grammar | -n and -t participles and the short forms of signs and notices (zavřeno, otevřeno), beside the short adjective hotovo | `reflexive-passive-and-byt` | RP B1 [I] |
| `aspect-in-narrative-and-commands` | grammar | Aspect choice in past narratives, and the imperfective in negative imperatives (ne- with an imperfective imperative) | `verbal-aspect-pairs`, `imperative-basic` | RP B1 [I]; NA [I] |
| `prefixed-verbs-meaning` | grammar | How prefixes change meaning as well as aspect (psát, napsat, podepsat, přepsat, vypsat) | `verbal-aspect-pairs` | PMČ [I] |
| `indefinite-and-negative-pronouns` | grammar | někdo, něco, někde, kdokoli(v), cokoli(v), nikdo, nic; the bookish -si series (kdosi, cosi, jakýsi) recognised in writing, and the spoken Common Czech nějakej for nějaký | `negation-ne-and-double` | RP B1 [I] |
| `indirect-speech-and-questions` | grammar | The original tense kept in reported speech; jestli in speech and zda in writing for yes/no questions | `subordinators-basic` | RP B1 [I] |
| `verbal-nouns-ni` | grammar | -ní and -tí nouns from verbs (čtení, vaření, pití) | `passive-participles` | PMČ [I] |
| `connector-adverbs` | grammar | proto, tedy, totiž, přesto, však, sice ... ale | `subordinators-basic` | RP B1 [I] |
| `word-order-and-emphasis` | grammar | Known information first and new information last, clitics fixed in second place, and the marked orders of speech | `clitic-second-position` | PMČ [I] |
| `reflexive-svuj` | grammar | svůj referring back to the subject, where jeho or její would mean someone else | `possessives-muj-tvuj` | RP B1 [I] |
| `verb-government` | grammar | Verbs with a fixed case or preposition (čekat na, bát se, zeptat se, věřit, starat se o), learnt as units | `dative-case`, `genitive-case` | RP B1 [I] |
| `relative-jenz-recognition` | grammar | jenž, jež and their cases recognised in formal writing and news | `relative-ktery-and-co` | PMČ [I] |
| `i-y-spelling` | grammar | Spelling i or y after hard, soft and ambiguous consonants, the core listed words, and -i or -y in plural and past-tense endings | `plural-declension-full`, `letter-sound-correspondence` | ÚJČ [I]; PČP [I] |
| `two-way-prepositions` | grammar | na, před, za, nad, pod, mezi with the locative or instrumental for where and the accusative for where to (na stole and na stůl, pod stolem and pod stůl); v is location-only, and direction into a place is do with the genitive (motion-to-places); the posture pairs of state and change (sedět and sednout si, ležet and lehnout si, stát and stoupnout si) | `instrumental-case-full`, `motion-to-places` | RP B1 [I]; added 9 Dec 2026 (G15) |
| `time-clauses-nez-dokud` | grammar | než for before, dokud and dokud ne for while and until, zatímco, jakmile, sotva and až with the future; aspect in each | `subordinators-basic`, `verbal-aspect-pairs` | RP B1 [I]; added 9 Dec 2026 (G18) |
| `reflexive-sebe-and-reciprocals` | grammar | The full reflexive pronoun sebe, sobě, sebou in all cases (u sebe, pro sebe), and se and si as each other, with navzájem | `reflexive-se-si`, `pronoun-case-forms` | PMČ [I]; added 9 Dec 2026 (G3, G22) |
| `causation-nechat-dat` | grammar | nechat and dát with the infinitive for having something done or letting it happen (nechat si opravit, dát si ušít), and nechat be for let be | `reflexive-se-si`, `modal-verbs` | PMČ [I]; added 9 Dec 2026 (G22) |
| `impersonal-modal-predicates` | grammar | Impersonal modality: je třeba, je nutné, je možné, je potřeba, lze and the everyday dá se and nedá se, with the dative person where needed | `modal-verbs`, `dative-experiencer` | RP B1 [I]; added 9 Dec 2026 (G12) |
| `work-and-study-vocab` | vocabulary | Workplaces, schooling, applications and meetings | `everyday-connectors` | CEFR |
| `technology-internet-vocab` | vocabulary | Devices, apps and online life, with the many English loans and their Czech endings | `online-transactions` | CEFR |
| `housing-vocab` | vocabulary | Renting, panel blocks and older flats, bills and repairs | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Offices, forms, residence and the birth number as word fields | `polite-requests` | CEFR; [I] |
| `false-friends` | vocabulary | Words that mislead, keyed by native language (contrast notes) | `everyday-vocab` | CEFR |
| `everyday-slang-and-loans` | vocabulary | v pohodě, fakt, hustý, super, kámoš, mega, lajkovat: the colloquial words in every vlog | `informal-messages` | SH [I]; frequency *(judgement)* |
| `connected-speech-reductions` | pronunciation | The reductions of fast speech (dobrý den heard as one word, jako and vlastně shortened), recognised and never required | `common-czech-sound-changes`, `consonant-clusters` | PAL [I]; ORT [I] |
| `intonation-patterns` | pronunciation | Falling statements, rising questions, lists, and the melody of surprise and politeness | `question-intonation` | PAL [I] |
| `assimilation-across-words` | pronunciation | Voicing assimilation across word boundaries and with prepositions (v Praze, s bratrem) | `voicing-assimilation` | PAL [I] |
| `discourse-particles` | phrasing | no, jako, prostě, vlastně, teda, hele, jo, fakt and že jo as they shape everyday talk, and the persuasive přece, vždyť and snad | `everyday-connectors` | SH [I]; ORT [I] |
| `spoken-fillers` | phrasing | ehm, no, jako and prostě to hold the floor while thinking | `discourse-particles` | CEFR; [I] |
| `idioms` | phrasing | Frequent idioms of everyday speech | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or a film plot in order with nejdřív, pak, nakonec | `telling-what-you-did`, `connector-adverbs` | CEFR |
| `expressing-opinion` | phrasing | myslím, že, podle mě, mám pocit, že and asking for others' views | `subordinators-basic` | CEFR |
| `cause-and-consequence` | phrasing | Giving reasons and results with protože, proto, takže and totiž | `connector-adverbs` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem and complaining politely in a shop, office or flat | `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Talking about plans and hopes with the future and the conditional | `conditional-full`, `future-tense` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting and replying on social media and forums | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the main information of a clear text | `relaying-the-main-point` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking whether you have understood (jestli with rozumět) and confirming details | `indirect-speech-and-questions` | CEFR |
| `informal-go-between` | phrasing | Relaying the main sense of what is said between people informally | `checking-understanding` | CEFR |
| `formal-register` | register | Formal letters and emails, vy forms, Vážený pane and S pozdravem | `tykani-vs-vykani`, `polite-requests` | CEFR |
| `spoken-vs-written-czech` | register | The three layers: written standard, colloquial standard (hovorová čeština) and Common Czech; what each is used for, and why writing keeps the standard; hovorová čeština is a codified label, and linguists also describe the everyday spoken continuum (běžně mluvená čeština) | `common-czech-endings`, `spisovna-and-obecna-cestina` | SH [I]; NES [I] |
| `indirect-politeness` | register | Softening with the conditional, asi, možná and the diminutive (na chvilku) | `conditional-full`, `polite-requests` | [I] |

**Placement.** B1 completes the case system for writing (`plural-declension-full`), the
conditional and *aby*, and the passive. `i-y-spelling` is B1 for the ambiguous consonants and
the listed words; the *-i*/*-y* of the past tense and of the nominative plural is taught with
those A1 concepts, and *i*/*y* errors in stems are flagged, not marked wrong, before B1 (grading
notes); the finer norm points are C2. `two-way-prepositions` and `reflexive-svuj` stay at B1,
though both are met as chunks earlier; checking them against RP-TP is open *(judgement)*.
Added on 9 December 2026 *(judgement)*: `two-way-prepositions`, `time-clauses-nez-dokud`,
`reflexive-sebe-and-reciprocals`, `causation-nechat-dat` and `impersonal-modal-predicates`,
each closing a checklist gap (G15, G18, G3/G22, G22, G12).

### B2: Vantage

Can-dos: `cando.b2.*` (`can-do.md` §1, B2).

**Concepts (32)**
- Grammar (11): `passive-and-nominal-style`, `adjectival-participles`, `past-conditional-and-concession`, `prefix-figurative-meanings`, `word-formation`, `irregular-and-mixed-nouns`, `correlative-structures`, `iterative-verbs-and-aspect-nuance`, `reported-speech-pry`, `clitic-cluster-order`, `numeral-declension`.
- Vocabulary (6): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`.
- Pronunciation (2): `moravian-and-bohemian-speech`, `reading-aloud-standard`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `everyday-colloquial-czech`, `media-register`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `passive-and-nominal-style` | grammar | The written passive, nominalisations and the impersonal style of news and reports | `passive-participles`, `verbal-nouns-ni` | PMČ [I] |
| `adjectival-participles` | grammar | -oucí and -ící participles (pracující, rostoucí) and long participial phrases in writing | `passive-participles` | PMČ [I] |
| `past-conditional-and-concession` | grammar | The past conditional for regret, and přestože, i když, ačkoli and byť | `conditional-full` | RP B2 [I] |
| `prefix-figurative-meanings` | grammar | Prefixed verbs with figurative meanings and the -se combinations (najíst se, vyspat se) | `prefixed-verbs-meaning` | PMČ [I] |
| `word-formation` | grammar | Productive suffixes and prefixes (-ost, -tel, -ník, -ský, -ový, ne-, pra-) | `verbal-nouns-ni` | PMČ [I] |
| `irregular-and-mixed-nouns` | grammar | Irregular and mixed paradigms (oko and oči, dítě and děti, lidé and lidi, kuře, soudce, loans in -um and -ie), and the old dual forms rukama and očima | `plural-declension-full` | RP B2 [I] |
| `correlative-structures` | grammar | Correlative pairs in the main clause (to, co; ten, kdo; tam, kde; tak, aby) | `indirect-speech-and-questions` | PMČ [I] |
| `iterative-verbs-and-aspect-nuance` | grammar | Habitual -va- verbs (dělávat, chodívat) and finer choices of aspect | `aspect-in-narrative-and-commands` | PMČ [I] |
| `reported-speech-pry` | grammar | prý for it is said, údajně, and reporting verbs that show the speaker's distance | `indirect-speech-and-questions` | PMČ [I] |
| `clitic-cluster-order` | grammar | The fixed order of several clitics together (bych se mu to) | `word-order-and-emphasis` | PMČ [I] |
| `numeral-declension` | grammar | Numbers in all cases (dvěma, třemi, pěti), as written and read aloud | `numerals-ordinal-and-dates`, `plural-declension-full` | PMČ [I] |
| `news-and-media-vocab` | vocabulary | The vocabulary of news, broadcasting and the press | `everyday-admin-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | Government, parliament, elections, regions and public debate | `news-and-media-vocab` | CEFR |
| `business-and-economy-vocab` | vocabulary | Companies, markets, prices and the economy | `work-and-study-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Science, climate and the environment | `nature-and-animals-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Literature, film, music, theatre and animation | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Growing vocabulary from roots, prefixes and suffixes, and guessing unknown words | `word-formation` | CEFR |
| `moravian-and-bohemian-speech` | pronunciation | The main differences between Bohemian and Moravian standard speech (vowel length, ej, melody), recognised and never marked wrong | `glottal-stop-and-linking`, `intonation-patterns` | PAL [I]; NES [I] |
| `reading-aloud-standard` | pronunciation | The standard pronunciation of news reading and formal speech | `vowel-length-contrasts`, `assimilation-across-words` | PAL [I] |
| `argument-connectors` | phrasing | jednak ... jednak, navíc, nicméně, z toho vyplývá | `connector-adverbs` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and opposing it | `past-conditional-and-concession` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, developing others' ideas and keeping a discussion moving | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | asi, pravděpodobně, do jisté míry and the conditional to soften claims | `indirect-politeness` | CEFR |
| `online-collaboration` | phrasing | Working with several people online, linking contributions and handling disagreement | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing politely and defending a view | `expressing-opinion` | CEFR |
| `reformulating` | phrasing | tedy, to znamená, jinými slovy, chci říct | `spoken-fillers` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from complex texts | `summarising-a-short-text`, `reported-speech-pry` | CEFR |
| `structuring-an-argument` | phrasing | Laying out an argument with its advantages and disadvantages | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs (přijmout rozhodnutí, položit otázku, vzít v úvahu) | `passive-and-nominal-style` | CEFR |
| `professional-writing-register` | register | Reports, applications and professional emails | `formal-register` | CEFR |
| `everyday-colloquial-czech` | register | Fast Common Czech of vlogs, podcasts and talk shows, followed and answered in kind | `spoken-vs-written-czech`, `everyday-slang-and-loans` | SH [I]; ORT [I] |
| `media-register` | register | The styles of public service news, commercial TV, online portals and tabloids, and how each signals its stance | `news-and-media-vocab` | [I] |

**Placement.** B2 is the written-Czech band: participles, nominal style, numerals in all cases,
and *prý* for reported speech. `everyday-colloquial-czech` is the register goal for listening:
fast Common Czech of vlogs and podcasts, followed and answered in kind.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-dos: `cando.c1.*` (`can-do.md` §1, C1).

**Concepts (24)**
- Grammar (3): `transgressives-recognition`, `complex-sentence-architecture`, `colloquial-syntax`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `colloquial-lexicon`.
- Pronunciation (2): `expressive-intonation`, `dialect-pronunciation`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `dialect-awareness`, `official-czech`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `transgressives-recognition` | grammar | The old adverbial participles (přechodníky) recognised in literature and fixed phrases (chtě nechtě, takřka) | `adjectival-participles` | PMČ [I] |
| `complex-sentence-architecture` | grammar | Long sentences with several correlatives, participial phrases and embedded clauses, written and read | `correlative-structures`, `passive-and-nominal-style` | PMČ [I] |
| `colloquial-syntax` | grammar | The syntax of real conversation: co as an all-purpose relative, a noun repeated as a pronoun (ten Petr, ten ...), broken-off sentences | `everyday-colloquial-czech` | SH [I]; ORT [I] |
| `academic-lexicon` | vocabulary | Academic and abstract vocabulary | `word-building` | CEFR |
| `proverbs-and-references` | vocabulary | Proverbs, sayings and shared cultural references, including film quotations | `idioms` | CEFR; [I] |
| `synonym-precision` | vocabulary | Choosing between near-synonyms | `word-building` | CEFR |
| `colloquial-lexicon` | vocabulary | Slang and colloquial words (prachy, kámoš, čumět) and their register | `everyday-colloquial-czech` | SH [I] |
| `expressive-intonation` | pronunciation | Intonation for irony, surprise, emphasis and attitude | `intonation-patterns` | CEFR |
| `dialect-pronunciation` | pronunciation | Recognising the main dialect pronunciations of Bohemia, Moravia and Silesia | `moravian-and-bohemian-speech` | NES [I] |
| `debate-and-persuasion` | phrasing | Persuading and debating complex subjects | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining cultural references and managing ambiguity | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Using idiom naturally and spontaneously | `idioms`, `colloquial-lexicon` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony and understatement, central to Czech humour | `expressive-intonation` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group with open questions and weighing viewpoints | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a vivid anecdote with timing and listener involvement | `sequencing-a-story` | CEFR |
| `synthesis-of-sources` | phrasing | Combining several sources into one account, attributing each claim | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, diminutive play and the deadpan styles of Czech comedy | `idioms`, `diminutives` | CEFR |
| `written-cohesion` | phrasing | Linking a long text with reference words, connectors and word order | `argument-connectors`, `clitic-cluster-order` | CEFR |
| `register-switching` | register | Moving between standard, colloquial standard and Common Czech as the situation changes | `formal-register`, `everyday-colloquial-czech` | CEFR |
| `online-tone-and-register` | register | Adapting tone and register to platform and audience online | `informal-messages`, `formal-register` | CEFR |
| `strong-language-awareness` | register | Recognising swearing and insults, frequent in casual speech (vole as a filler among friends), and how strong each is | `colloquial-lexicon` | CEFR; SH [I] |
| `literary-and-journalistic-register` | register | The conventions of literary prose and of quality journalism | `adjectival-participles`, `media-register` | CEFR |
| `dialect-awareness` | register | The main dialect groups (Bohemian, Central Moravian, East Moravian, Silesian), what each sounds like, recognition without production | `dialect-pronunciation` | NES [I] |
| `official-czech` | register | Reading letters and decisions from authorities and explaining them in plain Czech | `everyday-admin-vocab`, `passive-and-nominal-style` | [I] |

**Placement.** C1 adds three Czech grammar ids (transgressives for recognition, complex written
sentences and the syntax of real conversation) and `colloquial-lexicon`,
`dialect-pronunciation`, `dialect-awareness` and `official-czech`.

### C2: Mastery

Can-dos: `cando.c2.*` (`can-do.md` §1, C2).

**Concepts (17)**
- Grammar (3): `literary-and-archaic-forms`, `stylistic-word-order`, `orthography-and-norm-points`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `literary-and-archaic-forms` | grammar | The full transgressive paradigm, the genitive object, archaic forms and the language of older literature, all recognised | `transgressives-recognition`, `relative-jenz-recognition` | PMČ [I] |
| `stylistic-word-order` | grammar | Marked orders for rhythm and emphasis across long sentences | `clitic-cluster-order`, `complex-sentence-architecture` | PMČ [I] |
| `orthography-and-norm-points` | grammar | The finer points natives also look up: s- and z- prefixes, mě and mně, capitals, commas, and Common Czech spellings used on purpose | `i-y-spelling`, `spoken-vs-written-czech` | ÚJČ [I]; PČP [I] |
| `connotation-and-nuance` | vocabulary | The connotations of near-synonyms, including historically loaded words | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Rare, literary and dated words met in literature and essays | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Full control of length, stress and melody for fine distinctions of meaning | `expressive-intonation` | CEFR |
| `regional-accents` | pronunciation | Following regional speech at natural speed | `dialect-pronunciation` | CEFR |
| `allusion-and-wordplay` | phrasing | Understanding and making allusions and sophisticated wordplay | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining how a text presents facts and arguments, including slant and irony | `synthesis-of-sources`, `irony-and-understatement` | CEFR |
| `fine-modification` | phrasing | Conveying finer shades of meaning with particles, diminutives and degree words | `hedging-and-nuance`, `discourse-particles` | CEFR |
| `genre-conventions` | phrasing | The structure and style of reports, reviews, essays and complex letters | `written-cohesion`, `professional-writing-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings and emotional reactions online | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly that listeners hardly notice | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What regional, social and generational variation and the choice of standard or Common Czech signal | `dialect-awareness`, `register-switching` | SH [I] |
| `institutional-and-diplomatic-register` | register | The register of institutions, diplomacy and formal public speech | `official-czech`, `professional-writing-register` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Czech and other norms of address, titles, humour and directness | `explaining-cultural-references`, `titles-and-address` | CEFR |

**Placement.** C2 reuses all the shared C2 ids and adds three Czech grammar ids: literary and
archaic forms, stylistic word order, and the spelling norms natives also look up
*(judgement)*.

---

## Vocabulary targets per level

**Official and research lists.**

| Level | Source | Size | Status |
|---|---|---|---|
| A1–A2 | RP-TP, the reference description for the residence exam | topic and word lists | [V exists]; contents not read |
| A1–B2 | MŠMT reference level descriptions | topic and word lists | [V exists]; contents not read |
| all | Czech National Corpus comparative frequency lists (SYN2000 to SYN2015), word forms and lemmas | written corpora | [V CNC comparative lists, wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy, read 2026-12-09] **CC BY 4.0** |
| spoken | ORTOFON v3 (informal conversation) and ORAL (informal spoken Czech) | ORTOFON 2.98M tokens, 243 h | [V] size; corpus access through KonText; data licence under the CNC licence agreement (its page returned 503 today) |
| all | Čermák & Křen et al., *A Frequency Dictionary of Czech* (Routledge, 2011) | 5,000 most frequent words [V Routledge product page, routledge.com/9780415576628, read 2026-12-09] | [V Routledge product page, routledge.com/9780415576628, read 2026-12-09]; print, for checking only |

**Okiri targets.** The same receptive targets as French (D5): about 1,000, 2,000, 3,000, 5,000,
8,000+ and 12,000+ cumulative lemmas for A1 to C2. **These are planning numbers, not research
findings.** For Czech *(judgement; measure before changing)*:
- **Aspect pairs.** *dělat* and *udělat* are two lemmas. Counting a pair as one known item when
  both members are transparent keeps the French numbers close; counting each as its own lemma
  lowers coverage per lemma.
- **Diminutives** count with their base word when transparent.
- **Common Czech forms** (*dobrej*, *mlíko*, *vokno*) are mapped to their standard lemma before
  ranking, so they never split a word into two.

**Counting needs a lemmatiser.** A Czech noun has up to fourteen case forms and a verb a dozen
or more [I]; every count goes through a lemmatiser (`docs/languages/cs.md` §2.3), with Common
Czech forms normalised first.

---

## Pronunciation inventory notes (for the pronunciation card)

**Vowels.**
- **Length** (`vowel-length`, `vowel-length-contrasts`): five vowels, each short or long,
  marked with *čárka* or *kroužek*; length is independent of stress and changes the word. The
  main intelligibility feature after *ř*.
- **ě** and the soft syllables *di*, *ti*, *ni*, *dě*, *tě*, *ně*, *mě*, *bě*
  (`palatal-consonants`, `letter-sound-correspondence`).

**Consonants.**
- **ř** (`r-hacek`): a raised trill with friction, voiced and voiceless; practised over weeks,
  scored as feedback only.
- **ch** (velar fricative), **h** (voiced glottal), **c** as *ts*
  (`letter-sound-correspondence`).
- **Syllabic r and l** (`syllabic-r-and-l`) and long clusters (`consonant-clusters`): no
  inserted vowels.
- **Voicing assimilation and final devoicing** (`voicing-assimilation`,
  `assimilation-across-words`).
- **Glottal stop** before vowel-initial words in Bohemian speech, smoother linking in Moravia
  (`glottal-stop-and-linking`); both accepted.

**Prosody.**
- **Stress:** first syllable (`first-syllable-stress`); a one-syllable preposition normally
  carries the stress of the following word, though the noun may keep it with long or emphasised
  words; both accepted.
- **Intonation:** falling statements, rising yes/no questions (`question-intonation`), and the
  melodies of surprise and politeness (`intonation-patterns`). Bohemian and Moravian melodies
  differ (`moravian-and-bohemian-speech`).

**What can be scored automatically** *(judgement; verify with the MMS-based scorer the owner
chose; Azure pronunciation assessment does not list cs-CZ [V Azure Speech language support, learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support, read 2026-12-09: 33 locales, none Czech], so there is no commercial
benchmark)*:
- reliably: vowel length (duration ratios), first-syllable stress, *ch* versus *h*, syllabic *r*
  and *l* without inserted vowels;
- with care: the palatals, voicing assimilation;
- feedback only, not scored: *ř* (any recognisable approximation passes), intonation, regional
  variants and Common Czech vowels (accepted, never marked wrong), fast-speech reductions.

---

## Contrast notes per native language

Notes on concepts, not new concepts. All are [I].

### English (en)

- `accusative-singular`, `locative-basic` and every case concept: English has no case endings;
  case forms after prepositions are the heaviest load. Many feed examples of the same noun in
  different cases.
- `verbal-aspect-pairs`: English marks aspect with tense forms; Czech needs a separate verb.
- `noun-gender-and-animacy`: gender for things, and animacy, are new.
- `clitic-second-position`: English has no rule like it; learners put *se* and *jsem* at the
  end.
- `no-articles`: easy, but learners over-use *ten* for *the*.
- `vocative`: English has no vocative form; learners forget it and sound abrupt.
- Pronunciation: `vowel-length` (English length is not phonemic the same way), `r-hacek`,
  `syllabic-r-and-l`, `palatal-consonants`, `first-syllable-stress` in names and loans; English
  aspiration of *p*, *t*, *k* must not carry over.

### Spanish (es)

- Case concepts: as for English.
- `personal-pronouns-and-drop`: Spanish also drops subject pronouns (positive).
- `tykani-vs-vykani`: *tú* and *usted* map well (positive), but Czech *vy* takes plural verb
  forms, not third-person singular.
- `verbal-aspect-pairs`: Spanish preterite and imperfect give a partial bridge to perfective and
  imperfective in the past.
- Pronunciation: no vowel length; the trill is a positive transfer towards *ř*; consonant
  clusters attract inserted *e*.

### Simplified Chinese (zh-Hans)

- All case and agreement concepts: Mandarin has no inflection; plan extra spaced review and
  tile-based form building.
- `no-articles`: Mandarin has none either (positive).
- `verbal-aspect-pairs`: Mandarin aspect particles (*le*, *guo*, *zhe*) are a partial conceptual
  bridge, not a formal one.
- Pronunciation: no lexical tone in Czech, so pitch must not mark words; clusters and syllabic
  *r* attract inserted vowels; *ř* and the voiced-voiceless contrast need practice.

### Hindi (hi)

- Case concepts: Hindi postpositions and oblique case are a partial bridge.
- `noun-gender-and-animacy`: Hindi has grammatical gender (positive for the idea), but two
  genders, not three, and no animacy.
- `tykani-vs-vykani`: Hindi's levels of *you* make *ty* and *vy* natural.
- Many Hindi-speaking learners also know English: the English notes apply.
- Pronunciation: Hindi has vowel length (positive); Czech *t* and *d* are dental, not
  retroflex; the palatal *ť* and *ď* are new.

### Brazilian Portuguese (pt-BR)

- Case concepts: as for Spanish.
- `tykani-vs-vykani`: *você* and *o senhor* norms differ from Czech; *vy* is used much more with
  strangers.
- Pronunciation: no vowel length; nasal vowels must not appear before *n* or *m*; *t* and *d*
  palatalised before *i* in Brazil sound like Czech *ť* and *ď* in some words and must be kept
  apart (*ti* is not *tí*); final vowels must not be reduced.

### French (fr)

- Case concepts: French has none outside pronouns.
- `tykani-vs-vykani`: French *tu* and *vous* map closely (positive).
- `noun-gender-and-animacy`: French has two genders, and many Czech genders do not match.
- Pronunciation: French stress is phrase-final and Czech word-initial; French has no length
  contrast; the uvular *r* should become a tap or trill; *h* and *ch* are new.

---

## Proving content and grading notes specific to this map

- **Two kinds of correct.** In informal tasks the grader accepts standard and Common Czech
  forms, and natural mixes. In formal tasks from B1 it flags Common Czech forms with a note
  (`spoken-vs-written-czech`), never as wrong in meaning.
- **Endings are graded at the morpheme level.** A wrong case ending, gender agreement or aspect
  choice is marked separately from the word choice, so feedback names the concept
  (`accusative-singular`, `verbal-aspect-pairs`, `adjective-declension-singular`).
- **Answer formats.** Stem-plus-ending tiles for case forms at A1, aspect-pair choice tiles at
  A2, clitic-placement tiles at A1–A2. Typed answers of a single word or ending (fill-blank, with
  the diacritics key row) from A1, which is where A1 grammar gets its productive evidence; free
  composition from A2.
- **i/y before B1.** An *i*/*y* error in a stem is flagged with a note, not marked wrong, until
  `i-y-spelling` (B1); the *-i*/*-y* of an ending taught by an A1–A2 concept (past *-li*/*-ly*,
  nominative plural) is graded with that concept.
- **Normalisation.** Unicode NFC; length and *háček* graded in formal tasks; in informal chat,
  answers typed without diacritics are accepted with a note *(judgement)*; *ů* and *ú* not
  interchangeable in writing. Common Czech forms lemmatise to the standard lemma
  (`docs/languages/cs.md` §2.3).
- **Recognition-only concepts** (the bundle's `productive = false` set): `relative-jenz-recognition`,
  `transgressives-recognition`, `literary-and-archaic-forms`, `strong-language-awareness`,
  `dialect-awareness`, and the pronunciation concepts `glottal-stop-and-linking`,
  `connected-speech-reductions`, `moravian-and-bohemian-speech`, `dialect-pronunciation` and
  `regional-accents`. They are proven by listening and reading items only (recognition on two
  days). Every other concept, including `diminutives`, `prefixed-verbs-meaning`,
  `word-formation`, `common-czech-endings`, `colloquial-syntax` and the colloquial vocabulary,
  needs recall and, for grammar, a productive use (`notes/cs.md`, "How entries are proven").

---

## Judgement calls to verify

In rough order of impact:
1. **Every example form is [I].** Two AI reviewers checked the forms named in descriptions
   (`reviews/cs.md`); what they could not settle is logged there. Checking against the ÚJČ
   handbook and PMČ, especially the Common Czech spellings, comes before content is authored.
2. **The Common Czech policy.** Recognition from A1 and production of the endings from A2; check
   against the Czech-as-a-foreign-language literature and the RP-TP expectations of foreigners whether
   standard forms are expected where.
3. **Cases as chunks at A1 and full singular paradigms at A2.** Compare with RP-TP and the A2
   residence exam.
4. **Aspect at A2.** Some courses introduce aspect pairs at late A1.
5. **Accepting answers without diacritics in informal chat.** Confirm how common it still is in
   messaging, and whether it helps or hurts learners.
6. **`r-hacek` as feedback only.** Check against the pronunciation-teaching literature (PAL).
7. **Vocabulary counting** for aspect pairs and diminutives.
8. **Moravian and Silesian framing** in `moravian-and-bohemian-speech` and `dialect-awareness`,
   checked against NES and the dialectology literature.
9. **Frequency-list licences:** the CNC lists are CC BY 4.0 [V]; ORTOFON and ORAL terms come
   from the CNC licence agreement, which could not be read on 8 December. Read on 9 December
   2026 [V]: it limits use to research and forbids commercial use of the data "or any
   derivative work (including but not limited to statistics …)". ORTOFON and ORAL counts are
   therefore out unless the CNC grants a separate commercial licence (`frequency/cs.md`, Sources).
10. **Slovak clips** excluded from the Czech feed below C1.

Added at the migration to `docs/languages/STANDARD.md` (9 December 2026): the review's former
open items, each an `owner` row of the disagreement log in `docs/curriculum/reviews/cs.md`.
11. **`two-way-prepositions` and `reflexive-svuj` at B1** (reviewer A proposed A2; log rows 1, 2):
    settled by the RP-TP A2 and MŠMT B1 grammar lists.
12. **Dates at A2** (`numerals-ordinal-and-dates` re-levelled from B1, with an A1 chunk in
    `days-months-seasons`; log row 3): RP-TP would confirm.
13. **Other AI-only placements** (log row 12): `consonant-and-vowel-alternations` and
    `imperative-full-and-at` at A2, `vedet-znat-umet` at A2 (added at the migration), and the
    cases-as-chunks plan (call 3), checked against RP-TP and the MŠMT descriptions.
14. **Category of typing concepts** across languages (`typing-czech-diacritics` is pronunciation,
    as `typing-polish-diacritics`; log row 6): STANDARD.md does not settle it.
15. **Lexicalised formulae** (*je mi zima*, *prší*, *bolí mě*) kept as labels: whether they count as
    sentences under `can-do.md` §3 is a cross-language ruling (log row 7).
16. **Frequency primary:** SYN2015 as interim primary against the brief's pool-captions-first
    order, swapping when pool captions reach 2 million words (log row 8;
    `docs/curriculum/frequency/cs.md`).
17. **The three-layer model** (*hovorová čeština* as a codified label; log row 10): checked against
    the current descriptive literature (Cvrček et al.).
18. **Norm status of forms** (*můžu*/*mohu*, *-uju*/*-uji*, 2sg *byls*/*ses*, short participle after
    *být*, *hotovo*, Common Czech spellings used on purpose; log row 11): the ÚJČ *Internetová
    jazyková příručka* entries, cited.
19. **Licence and product decisions** (log row 13): a CC BY-SA rank table in the app or ranks
    server-side only; the lemma counting rule (call 7); OpenSubtitles provenance; a commercial
    ORTOFON/ORAL licence or dropping them; Simplemma data licences if shipped.
20. **Bundle flags** (log row 14): `productive = false` for the recognition-only list in the
    grading notes, and the FE-21-style exemption for `relative-jenz-recognition`,
    `transgressives-recognition` and `literary-and-archaic-forms`.
21. **Re-ranking pilot** on the top 3,000 lemmas before A1–A2 content is authored (log row 15).
22. **Per-concept productive frames** for grammar concepts, written with the content (log row 16).
23. **Files outside this session** (log rows 17, 18): the index `docs/curriculum/README.md` still
    lists cs at 214; it should read 225 (60/46/46/32/24/17) with the recognition-only list
    extended; `docs/languages/cs.md` §2.1 row 1 (commercial ORTOFON counts), its normaliser list
    (3pl *-aj*/*-ej*, stem *ej*) and §2.2 item 2 ("native review of 400 forms", against the AI-only
    rule) need their owner.
24. **Yes/no question melody** (post-migration check, reviewer C, row C7 in
    `docs/curriculum/reviews/cs.md`): `phonology/cs.md` (Prosody) and the `intonation-patterns`
    Pitfalls line describe the rise-fall on the last word of a yes/no question as Bohemian [I];
    JIPA 2012 does not cover intonation. Check against PAL (Palková 1997) whether the rise-fall
    cadence is regional or general before the intonation cards are authored.

---

## Sources

- Council of Europe (2020). *Common European Framework of Reference for Languages: Companion
  volume*. (Via `can-do.md`.)
- MŠMT. *Referenční úrovně pro češtinu jako cizí jazyk* (A1, A2, B1 Threshold, B2).
  https://msmt.gov.cz/vzdelavani/skolstvi-v-cr/referencni-urovne-pro-cestinu-jako-cizi-jazyk
  [V exists, via search result]; Hádková, M., Línek, J., Vlasáková, K. (2005). *Čeština jako cizí
  jazyk: Úroveň A1*. [V exists, via search result]
- Cvejnová, J., et al. *Referenční popis češtiny pro účely zkoušky z českého jazyka pro trvalý
  pobyt v ČR, úrovně A1, A2*. NÚV. [V exists, via search result]
- Ministry of the Interior of the Czech Republic. Czech language exam for permanent residence
  (A2 from 1 September 2021). https://mvcr.cz/npo/clanek/czech-language-exam.aspx ; exam portal
  https://cestina-pro-cizince.cz/trvaly-pobyt/en/ [V, via search results; portal responds]
- Karlík, P., Nekula, M., & Rusínová, Z. (eds.). *Příruční mluvnice češtiny*. [I]
- Naughton, J. *Czech: An Essential Grammar*. Routledge. [I]
- Hronek, J. *Obecná čeština*; Sgall, P., Hronek, J., et al. (1992). *Variation in Language:
  Code Switching in Czech as a Challenge for Sociolinguistics*. [I]
- *Nový encyklopedický slovník češtiny* (CzechEncy online). [I]
- Palková, Z. (1994). *Fonetika a fonologie češtiny*. [I]
- Ústav pro jazyk český AV ČR. *Internetová jazyková příručka*. https://prirucka.ujc.cas.cz
  [V responds]
- Czech National Corpus. ORTOFON (v1–v3 sizes, recording method).
  https://wiki.korpus.cz/doku.php/en:cnk:ortofon [V, read 8 and again 2026-12-09]; comparative
  frequency lists (CC BY 4.0). https://wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy
  [V, read 8 December 2026]
- Čermák, F., Křen, M., et al. (2011). *A Frequency Dictionary of Czech*. Routledge.
  https://routledge.com/9780415576628 [V Routledge product page, read 2026-12-09]
- Azure Speech language support, pronunciation assessment locales (cs-CZ not listed).
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support [V, read
  8 December 2026]
- Internal: `docs/curriculum/can-do.md`; `docs/curriculum/de.md` and `docs/curriculum/fi.md`
  (structure, chunk-first cases, two-register policy); `docs/launch-languages.md` §3;
  `docs/redesign-pass3-notes.md` (owner decisions of 8 December 2026); `docs/languages/cs.md`.

---

## Completeness checklist

The shared standard's checklist (`docs/languages/STANDARD.md` §3), built at the migration of
9 December 2026 from the completeness table of the interim notes (G1–G30, P1–P6, V1–V4, R1–R4,
S1–S3) and this map. One row per universal domain of STANDARD §3.3; all 103 shared ids of
`can-do.md` §2 are in the map, so there are no `shared:` rows; the `specific` rows list the Czech
concepts that no domain row names. No domain is `n/a`: where Czech lacks the category the French
reference shows (articles, a subjunctive, a pluperfect, a future perfect, a sequence of tenses,
auxiliary periphrases), the row names the concepts that teach how Czech does without it. Claims
about Czech in the notes column are [I] unless the notes or phonology file tags them otherwise.

```coverage
g-nominal-classification | noun-gender-and-animacy | Three genders, with masculine split into animate and inanimate; gender guessed from the ending, natural gender wins
g-determiners-definiteness | no-articles, demonstratives-ten-ta-to | No articles; definiteness from context and word order, with ten, ta, to doing some of the work in speech
g-number | nominative-plural, plural-cases-basic, plural-declension-full, irregular-and-mixed-nouns | Plural endings by gender at A1, plural cases as chunks at A2 and in full at B1, irregular and old dual forms at B2; number with numerals is in g-quantity
g-personal-reference | personal-pronouns-and-drop, pronoun-case-forms | Pro-drop; short and long pronoun forms and the n- forms after prepositions
g-present-nonpast | present-conjugation-types | Six present types learnt from the 1sg and 3pl; the perfective present is the future (g-future-simple)
g-core-irregular-verbs | byt-present, motion-verbs-jit-jet, modal-verbs | být, jít and jet with their futures, and chtít, moct, muset; mít is taught inside present-conjugation-types
g-copula-existential | byt-present, demonstratives-ten-ta-to | Identity, description, location and existence with být (je, jsou, není); to je for pointing
g-possession | possessives-muj-tvuj, possessive-adjectives, reflexive-svuj | Possessive pronouns, possessive adjectives from names, then svůj for the subject's own; have is mít, a regular verb
g-negation-basic | negation-ne-and-double | ne- written together with the verb, and negative concord
g-questions-basic | yes-no-questions, question-words | Melody or verb-first order with tag questions; question words with the kde/kam/odkud split
g-modification-basic | adjective-agreement-basic, adjective-declension-singular, common-adjectives | Hard and soft adjectives agree in gender, number, case and animacy and normally precede the noun
g-space-basic | locative-basic, motion-to-places, instrumental-s, two-way-prepositions | Prepositions with cases as chunks at A1; the location and direction system at B1
g-modality-basic | modal-verbs | chtít, moct, muset, mít for should and smět with the infinitive
g-future-near | motion-verbs-jit-jet, future-tense | No separate near future: plans use the present or the perfective future; půjdu and pojedu are the first futures (A1), the future system follows at A2
g-past-core | past-tense-l-participle, verbal-aspect-pairs | One past tense with gender endings and jsem/jsi (A1); aspect chooses completed or not (A2)
g-past-aspect | verbal-aspect-pairs, aspect-in-narrative-and-commands, iterative-verbs-and-aspect-nuance | Aspect is lexical (pairs of verbs), not a separate past tense
g-future-simple | future-tense | Compound future with budu and the perfective present as future
g-object-reference | accusative-singular, pronoun-case-forms, clitic-second-position | Object case on nouns, and the clitic object pronouns in second position
g-reflexive-middle | reflexive-se-si, reflexive-sebe-and-reciprocals, reflexive-passive-and-byt | se and si verbs at A1; sebe in all cases, reciprocals and the reflexive passive at B1
g-imperative | imperative-basic, imperative-full-and-at, aspect-in-narrative-and-commands | Service imperatives as chunks at A1, formation, pojďme and ať at A2, aspect in commands at B1
g-comparison | comparative-superlative, adverbs-from-adjectives, correlative-structures | -ejší, -ší, nej- and než; adverb comparatives; čím ... tím type correlatives at B2
g-adverbs | adverbs-from-adjectives | Adverbs in -e/-ě and -o, their comparatives and the predicative use
g-time-relations | time-expressions, time-clauses-nez-dokud | před for ago, za for in, od ... do for duration; in-progress is the imperfective (g-past-aspect)
g-deixis | demonstratives-ten-ta-to | ten, ta, to, tenhle and tamten
g-quantity | genitive-after-quantities, numbers-time, numerals-and-case, numerals-ordinal-and-dates, numeral-declension | Quantity words and numerals govern case: chunks at A1, the numeral rule and ordinals at A2, numerals in all cases at B2
g-relative-basic | relative-ktery-and-co | který agreeing with its noun, its case from its own clause; spoken co recognised
g-necessity-obligation | modal-verbs, impersonal-modal-predicates | muset and mít at A1; je třeba, je nutné, je potřeba, lze and dá se at B1
g-word-order-clauses | clitic-second-position, word-order-and-emphasis, clitic-cluster-order, stylistic-word-order | Free order with given before new; clitics fixed in second position in main and subordinate clauses alike
g-case-system | accusative-singular, locative-basic, motion-to-places, genitive-after-quantities, instrumental-s, vocative, genitive-case, dative-case, locative-case-full, instrumental-case-full, consonant-and-vowel-alternations, plural-cases-basic, plural-declension-full, verb-government | Seven cases, started at A1 as chunks (with the vocative in full use), singular paradigms at A2, plural at B1
g-conditional-hypothesis | conditional-polite, conditional-full, if-clauses-kdyby-jestli | jestli and když for real conditions, kdyby for unreal ones; one conditional serves present and future
g-mood-intro | conditional-full, aby-clauses, imperative-full-and-at | No subjunctive: irrealis is the conditional (bych) and aby with the -l form for wishes, purpose and requests; ať for third-person wishes
g-anteriority-past | aspect-in-narrative-and-commands, time-clauses-nez-dokud | No pluperfect in current use: anteriority is marked by perfective aspect and time clauses; older forms are in literary-and-archaic-forms
g-pronoun-system-extended | question-words, pronoun-case-forms, reflexive-svuj, indefinite-and-negative-pronouns, reflexive-sebe-and-reciprocals | Interrogatives at A1, pronoun case forms at A2; svůj, sebe and the indefinite series at B1; possessive pronouns are the possessives used alone
g-relative-extended | relative-ktery-and-co, relative-jenz-recognition, correlative-structures | který takes any case and preposition from its own clause (A2); jenž recognised (B1); correlatives (to, co; ten, kdo) at B2
g-nonfinite-basic | modal-verbs, aby-clauses, verbal-nouns-ni, causation-nechat-dat | Infinitive after modals and verbs; aby for purpose; verbal nouns in -ní and -tí; nechat and dát with the infinitive
g-reported-speech-basic | indirect-speech-and-questions | že and jestli or zda; the original tense is kept
g-negation-extended | indefinite-and-negative-pronouns, negation-ne-and-double | nikdo, nic, nikdy with ne- (concord), and the indefinite series
g-passive | reflexive-passive-and-byt, passive-participles, passive-and-nominal-style | Reflexive passive preferred in speech; být with the passive participle; the written passive at B2
g-counterfactual-past | past-conditional-and-concession, conditional-full | The past conditional (byl bych with the -l form) for regret and unreal past; recognised at B1, taught at B2
g-mood-full | conditional-full, aby-clauses, past-conditional-and-concession, reported-speech-pry | No subjunctive mood: the conditional and aby carry irrealis; concessive conjunctions take the indicative; prý and údajně are lexical reportives
g-reported-speech-full | indirect-speech-and-questions, reported-speech-pry | No backshift; reported questions with jestli and zda; prý and stance-marking reporting verbs at B2
g-future-anteriority | future-tense, verbal-aspect-pairs, time-clauses-nez-dokud | No future perfect: the perfective future and až with the future express completion before a future point
g-causative | causation-nechat-dat | nechat and dát with the infinitive for having something done or letting it happen
g-information-structure | word-order-and-emphasis, stylistic-word-order, colloquial-syntax | Given-new order, sentence-final focus, topic-first and repeated-noun patterns of speech
g-nonfinite-advanced | adjectival-participles, passive-participles, transgressives-recognition | -oucí and -ící participles, -n and -t participles; transgressives recognised (C1)
g-indefinites | indefinite-and-negative-pronouns | někdo, něco, -koli(v), the bookish -si series recognised
g-literary-forms | relative-jenz-recognition, transgressives-recognition, literary-and-archaic-forms | jenž recognised from B1; transgressives at C1 and archaic forms at C2, recognition only
g-sequence-of-tenses | indirect-speech-and-questions, reported-speech-pry | Czech has no sequence of tenses: reported clauses keep the tense of the original, taught as a contrast with English
g-formal-syntax | complex-sentence-architecture, passive-and-nominal-style, adjectival-participles | Long written sentences, participle phrases, impersonal and nominal style
g-aspectual-periphrases | iterative-verbs-and-aspect-nuance, prefix-figurative-meanings | Phase and Aktionsart are marked by prefixes (na- ... se, vy- ... se) and iterative -va- verbs rather than auxiliaries; začít and přestat with the infinitive sit inside iterative-verbs-and-aspect-nuance
g-nominal-style | passive-and-nominal-style, verbal-nouns-ni, verb-noun-collocations | Nominalisations and verb-noun collocations of news, reports and official Czech
p-segmental-inventory | vowel-length, palatal-consonants, r-hacek, syllabic-r-and-l, vowel-length-contrasts, consonant-clusters | Vowel length, the palatals ď, ť, ň, ř, syllabic r and l, long clusters
p-sound-spelling | letter-sound-correspondence, voicing-assimilation, i-y-spelling, orthography-and-norm-points | Close to one-to-one from spelling to sound; the reverse needs i/y (B1) and the norm points (C2)
p-alphabet-script | alphabet-and-spelling-aloud, typing-czech-diacritics | Latin alphabet with háček, čárka and kroužek; spelling aloud and typing; no script track
p-prosody-word | first-syllable-stress, vowel-length | Fixed initial stress; phonemic vowel length independent of stress; no tone or pitch accent
p-intonation | question-intonation, intonation-patterns, expressive-intonation, prosody-for-precision | Rise on yes/no questions; falling statements; attitude contours
p-connected-speech | assimilation-across-words, glottal-stop-and-linking, connected-speech-reductions, reading-aloud-standard | Voicing across word boundaries and prepositions, glottal stop or linking, fast-speech reductions (recognition only)
p-varieties | common-czech-sound-changes, moravian-and-bohemian-speech, dialect-pronunciation, regional-accents | Common Czech sounds recognised from A1; Moravian standard speech from B2; dialects at C1–C2, recognition only
r-address-system | tykani-vs-vykani, greetings-politeness, vocative, titles-and-address | ty against vy with plural verbs; the vocative and titles in address
r-spoken-vs-written | spisovna-and-obecna-cestina, common-czech-endings, informal-messages, spoken-vs-written-czech | Written standard against Common Czech named at A1, endings at A2, the three layers explicit at B1
r-register-levels | formal-register, indirect-politeness, everyday-colloquial-czech, professional-writing-register, register-switching | Formal letters at B1, colloquial Czech and professional writing at B2, switching at C1
r-informal-and-youth | everyday-slang-and-loans, colloquial-lexicon, strong-language-awareness, online-tone-and-register | Slang from B1; strong language recognition only (C1)
v-variety-and-borrowing | everyday-slang-and-loans, technology-internet-vocab, dialect-awareness, social-meaning-of-variation | English loans with Czech endings (B1); regional and dialect words (C1); what variation signals (C2)
v-confusable-verbs | motion-verbs-jit-jet, mit-rad-and-libit-se, motion-verbs-determinate, vedet-znat-umet | jít against jet and mít rád against líbit se (A1); the motion pairs and vědět, znát and umět (A2, the last added in the migration)
v-institutional-lexicon | everyday-admin-vocab, official-czech, society-politics-vocab | Offices, forms and the birth number at B1; politics at B2; letters from authorities at C1
specific | conjunctions-a-ale-nebo, subordinators-basic, connector-adverbs | Coordination, first subordinators and connector adverbs (interim checklist G17, G18); no universal domain
specific | dative-experiencer | Feelings and states with a dative person; Czech-specific construction (also in mit-rad-and-libit-se and impersonal-modal-predicates)
specific | common-czech-endings | The Common Czech endings as a parallel set, recognised always and used in casual speech (also in r-spoken-vs-written)
specific | diminutives, prefixed-verbs-meaning, word-formation | Word formation: diminutives, prefixes changing meaning as well as aspect, productive suffixes and prefixes (interim G26)
specific | discourse-particles | Particles that shape talk (no, jako, prostě, přece, vždyť); interim G27
specific | holidays-and-customs-vocab, telling-what-you-did, media-register | Vocabulary, phrasing and register concepts of the map that are not shared ids and not named in a domain row
```

**Language-specific needs** (from the interim notes §1), with the concepts that carry them:

| Need | Concept ids |
|---|---|
| Seven cases taught as chunks first, paradigms at A2–B1 | `locative-basic`, `motion-to-places`, `genitive-after-quantities`, `instrumental-s`, then `genitive-case`, `dative-case`, `locative-case-full`, `instrumental-case-full`, `plural-declension-full` |
| Vocative in daily address | `vocative`, `titles-and-address` |
| Masculine animacy | `noun-gender-and-animacy`, `accusative-singular`, `nominative-plural` |
| Aspect pairs and prefixes | `verbal-aspect-pairs`, `prefixed-verbs-meaning`, `prefix-figurative-meanings`, `iterative-verbs-and-aspect-nuance` |
| Verbs of motion | `motion-verbs-jit-jet`, `motion-verbs-determinate`, `two-way-prepositions` |
| Stem alternations | `consonant-and-vowel-alternations` |
| Second-position clitics | `clitic-second-position`, `clitic-cluster-order`, `pronoun-case-forms` |
| Dative experiencer constructions | `dative-experiencer`, `mit-rad-and-libit-se`, `impersonal-modal-predicates` |
| The three layers of Czech (standard, colloquial standard, Common Czech) | `spisovna-and-obecna-cestina`, `common-czech-sound-changes`, `common-czech-endings`, `spoken-vs-written-czech`, `everyday-colloquial-czech`, `register-switching` |
| Vowel length independent of stress | `vowel-length`, `vowel-length-contrasts`, `first-syllable-stress` |
| *ř* and syllabic *r*, *l* | `r-hacek`, `syllabic-r-and-l` |
| *i*/*y* spelling | `i-y-spelling`, `orthography-and-norm-points` |
| Possessive adjectives from names | `possessive-adjectives` |
| Diminutives in politeness and affection | `diminutives`, `indirect-politeness`, `wordplay-and-humour` |
| Three verbs for know | `vedet-znat-umet` (added at the migration) |

**Not a concept, by design.** Reading aids (interim S3) are attached to concepts, not concepts of
their own: length colour (`vowel-length`), the soft-syllable hint (`palatal-consonants`) and the
stress dot (`first-syllable-stress`); one fade schedule: the stress dot off after A2, the length
colour and soft hint off after B1 *(judgement)*. Czech has no tone or pitch accent, no grammatical
evidential (*prý* and *údajně* are lexical, `reported-speech-pry`), no applicative, no serial
verbs and no productive reduplication [I].

**Quantity floors** (STANDARD §3.6): 60 concepts at A1 and 17 at C2; every level has every
category, with pronunciation present at B2 and C1 as well.

---

## Implementation list

One `concepts` block per level, in the format of `can-do.md` §4 (id, display name, category,
level, prerequisites, can-do ids, description). Validated with
`python3 docs/curriculum/validate.py docs/curriculum/cs.md`. The bundle is loaded by language
code (`lingala-pilot.md` §2.1); it is not appended to the French `ConceptTaxonomy.swift`.

### A1 (60 concepts)

```concepts
noun-gender-and-animacy | Gender and animacy | grammar | A1 | - | cando.a1.grammar | Masculine animate, masculine inanimate, feminine and neuter, guessed from the ending (consonant, -a, -o, -e, -í) with the frequent exceptions learnt with each noun; masculine animates in -a (předseda) and -e (soudce) follow natural gender
no-articles | No articles | grammar | A1 | noun-gender-and-animacy | cando.a1.grammar | Czech has no articles; definiteness shows in word order, and ten, ta, to often work like the in speech
personal-pronouns-and-drop | Pronouns and pronoun drop | grammar | A1 | noun-gender-and-animacy | cando.a1.grammar, cando.a1.speaking | já, ty, on, ona, ono, my, vy, oni; the verb ending already shows the person, so pronouns appear only for emphasis
byt-present | být | grammar | A1 | personal-pronouns-and-drop | cando.a1.grammar, cando.a1.speaking | jsem, jsi, je, jsme, jste, jsou; the spoken jseš recognised, and není for is not
present-conjugation-types | Present-tense verb types | grammar | A1 | byt-present | cando.a1.grammar | The -á- type (dělat), -í- type (mluvit), -uje- type (pracovat), -e- type (číst, psát), -ne- type (-nout verbs such as zapomenout, and začít) and -je- type (pít, krýt), and mít
negation-ne-and-double | Negation | grammar | A1 | present-conjugation-types | cando.a1.grammar, cando.a1.interaction | ne- written together with the verb, and double negation with nikdo, nic, nikde, nikdy
yes-no-questions | Yes/no questions | grammar | A1 | present-conjugation-types | cando.a1.interaction | Statement word order or the verb first, marked by melody; jo as the everyday yes and ano as the neutral one; the tag questions ne? and viď? (viďte to vy)
question-words | Question words | grammar | A1 | yes-no-questions | cando.a1.interaction | co, kdo, kde, kam, odkud, kdy, jak, kolik, proč, který, jaký, čí
nominative-plural | Plural in the basic form | grammar | A1 | noun-gender-and-animacy | cando.a1.grammar | The frequent plural endings by gender (-y, -i, -e, -a), the masculine animate -ové (one-syllable nouns and names) and -é (the učitel and -an types: učitelé, občané), and the irregular lidé and děti
accusative-singular | The object form | grammar | A1 | noun-gender-and-animacy | cando.a1.grammar | Direct objects: feminine -a to -u and soft -e to -i, consonant-final feminines (the -ost and -eň types) unchanged; -a (soft -e) for animate masculines; no change for inanimates and neuters; after mít, chtít, potřebovat
adjective-agreement-basic | Adjective agreement | grammar | A1 | accusative-singular | cando.a1.grammar | Hard -ý, -á, -é and soft -í adjectives in the basic and object forms of the singular
possessives-muj-tvuj | My, your, his, her | grammar | A1 | adjective-agreement-basic | cando.a1.grammar | můj, tvůj, jeho, její, náš, váš, jejich in the basic and object forms
demonstratives-ten-ta-to | ten, ta, to | grammar | A1 | no-articles | cando.a1.grammar | ten, ta, to for this, that and the; tenhle and tamten; to je for this is
locative-basic | Where: v and na | grammar | A1 | noun-gender-and-animacy | cando.a1.grammar, cando.a1.speaking | v or na with the locative for where something is, learnt as frequent chunks (v Praze, na poště, v práci), and which places take na
motion-to-places | Going to places | grammar | A1 | locative-basic | cando.a1.grammar | do with the genitive, na with the accusative and k with the dative for going somewhere, as chunks (do Prahy, na poštu, k doktorovi)
genitive-after-quantities | Quantities and the genitive | grammar | A1 | nominative-plural | cando.a1.grammar | kolik, hodně, málo and numbers from five with the genitive plural, as chunks before the genitive is taught
instrumental-s | With: s | grammar | A1 | noun-gender-and-animacy | cando.a1.grammar | s with the instrumental for with (s kamarádem, s mlékem), and the frequent forms se mnou and s tebou
vocative | Addressing people | grammar | A1 | noun-gender-and-animacy | cando.a1.grammar, cando.a1.interaction | The vocative used in every direct address (pane Nováku, Petře, Jano, paní Nováková unchanged)
modal-verbs | Modal verbs | grammar | A1 | present-conjugation-types | cando.a1.grammar | chtít, moct (můžu, and the more formal mohu; both standard), muset, mít for should, smět, plus the infinitive
mit-rad-and-libit-se | Liking | grammar | A1 | modal-verbs | cando.a1.grammar, cando.a1.speaking | mít rád for liking and loving, líbit se with mi for liking how something is, and chutnat for food
reflexive-se-si | se and si | grammar | A1 | present-conjugation-types | cando.a1.grammar | Reflexive verbs with se and si (jmenovat se, učit se, dát si), heard in almost every sentence
clitic-second-position | Little words in second place | grammar | A1 | reflexive-se-si | cando.a1.grammar | se, si, jsem, mi, ti and ho go in the second position of the clause, whatever comes first
past-tense-l-participle | Past tense | grammar | A1 | byt-present, clitic-second-position | cando.a1.grammar, cando.a1.speaking | -l, -la, -lo, -li or -ly with jsem and jsi, nothing in the third person; the -li/-ly ending taught here by the subject's gender; the 2sg contractions byls, ses, sis and the spoken byl sem and dropped -l (řek, moh) recognised
imperative-basic | Imperative | grammar | A1 | present-conjugation-types | cando.a1.grammar, cando.a1.listening | The imperative forms heard in instructions and service (dejte, řekněte, pojďte, počkej)
motion-verbs-jit-jet | jít and jet | grammar | A1 | present-conjugation-types | cando.a1.grammar | jít on foot and jet by vehicle, with the future půjdu and pojedu
conjunctions-a-ale-nebo | a, ale, nebo, taky | grammar | A1 | - | cando.a1.grammar, cando.a1.writing | Joining words and clauses with a, ale and nebo, and taky (written také) for also
everyday-vocab | Everyday words | vocabulary | A1 | noun-gender-and-animacy | cando.a1.vocabulary | Core words for people, things and daily life, each with its gender
numbers-time | Numbers and time | vocabulary | A1 | genitive-after-quantities | cando.a1.vocabulary, cando.a1.listening | Numbers, jedna, dva and dvě by gender, the genitive after five, prices in crowns, the 24-hour clock with v or ve and the hour (ve tři)
family-vocab | Family | vocabulary | A1 | possessives-muj-tvuj | cando.a1.vocabulary | Family members, with the affectionate forms used inside families
food-drink-vocab | Food and drink | vocabulary | A1 | accusative-singular | cando.a1.vocabulary | Foods, drinks and meals as on menus and shopping lists
home-vocab | Home | vocabulary | A1 | locative-basic | cando.a1.vocabulary | Rooms, furniture and household objects
colors-vocab | Colours | vocabulary | A1 | adjective-agreement-basic | cando.a1.vocabulary | Basic colours as agreeing adjectives
body-vocab | Body | vocabulary | A1 | noun-gender-and-animacy | cando.a1.vocabulary | Parts of the body, including the irregular plurals oči, uši, ruce and the old dual forms of nohy (nohou, nohama)
clothing-vocab | Clothes | vocabulary | A1 | accusative-singular | cando.a1.vocabulary | Everyday clothes, sizes and colours when shopping
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Weather words and sentences without a subject (prší, je zima, je teplo)
places-town-vocab | Places in town | vocabulary | A1 | locative-basic | cando.a1.vocabulary, cando.a1.reading | Shops, services and places as named on signs, with v or na
directions-vocab | Directions | vocabulary | A1 | imperative-basic | cando.a1.vocabulary, cando.a1.listening | Left, right, straight on and position words inside instructions
jobs-vocab | Jobs | vocabulary | A1 | noun-gender-and-animacy | cando.a1.vocabulary | Job titles with masculine forms and feminine -ka and -ice forms
days-months-seasons | Days, months, seasons | vocabulary | A1 | locative-basic | cando.a1.vocabulary | Days, months and seasons, written lower case, with v or ve and the accusative for days and v with the locative for months, the Czech month names unlike the Latin ones, and dates as chunks for a birthday and today (ordinal with the genitive month)
common-adjectives | Common adjectives | vocabulary | A1 | adjective-agreement-basic | cando.a1.vocabulary | Frequent adjectives, with their spoken -ej forms heard
common-verbs | Common verbs | vocabulary | A1 | present-conjugation-types | cando.a1.vocabulary | The most frequent verbs with their type and aspect partner marked
vowel-length | Long and short vowels | pronunciation | A1 | - | cando.a1.phonology | Every vowel is short or long, marked with čárka or kroužek; length changes the word and is independent of stress
letter-sound-correspondence | Spelling and sound | pronunciation | A1 | vowel-length | cando.a1.phonology, cando.a1.reading | Spelling matches sound: háček letters, ch as one letter, i and y said alike, ů said like ú, ě after consonants, c as ts
palatal-consonants | ď, ť, ň and dě, tě, ně | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | The soft consonants ď, ť and ň, also written as d, t, n before i, í and ě; mě said as mně
r-hacek | ř | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | The sound of ř, voiced and voiceless, practised over weeks; an approximation is understood and never blocks progress
syllabic-r-and-l | Words without vowels | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | r and l as the core of a syllable (vlk, prst, Brno) said without an inserted vowel
first-syllable-stress | Stress on the first syllable | pronunciation | A1 | - | cando.a1.phonology | Main stress on the first syllable; a one-syllable preposition normally carries the stress of the following word (do Prahy), though the noun may keep it with long or emphasised words, and both are accepted; never moved by long vowels
voicing-assimilation | Voicing and final devoicing | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology | Voiced consonants said voiceless at the end of a word and before voiceless ones, and the reverse
common-czech-sound-changes | Common Czech sounds | pronunciation | A1 | vowel-length | cando.a1.listening, cando.a1.phonology | The sound changes heard in everyday speech in Bohemia: ej for ý in endings and stems (dobrej, bejt), í or ý for é, v- before o- (vokno), recognised from the start and accepted
alphabet-and-spelling-aloud | Alphabet and spelling aloud | pronunciation | A1 | letter-sound-correspondence | cando.a1.phonology, cando.a1.writing | Letter names with háček and čárka spoken (s s háčkem, a s čárkou) and the symbols needed to spell an email address
question-intonation | Question intonation | pronunciation | A1 | yes-no-questions, first-syllable-stress | cando.a1.phonology, cando.a1.interaction | A rise at the end of yes/no questions and a fall in question-word questions
typing-czech-diacritics | Typing Czech letters | pronunciation | A1 | alphabet-and-spelling-aloud | cando.a1.writing, cando.a1.online | Typing háček, čárka and kroužek on phone and computer keyboards (long-press, the Czech layout's top row), and when chat without diacritics is accepted
introducing-yourself | Introducing yourself | phrasing | A1 | byt-present, question-words, greetings-politeness, tykani-vs-vykani | cando.a1.speaking, cando.a1.interaction | Name, origin, where you live, age, job and languages, and asking the same of others with ty or vy
likes-and-dislikes | Likes and dislikes | phrasing | A1 | mit-rad-and-libit-se | cando.a1.speaking | Saying what you like and dislike with mít rád, rád plus a verb and líbit se
everyday-transactions | Everyday transactions | phrasing | A1 | numbers-time, modal-verbs, accusative-singular | cando.a1.interaction, cando.a1.listening | Ordering, asking prices, buying and paying with chtěl bych as a chunk, dám si and prosím
simple-online-posts | Simple online posts | phrasing | A1 | introducing-yourself, likes-and-dislikes, past-tense-l-participle | cando.a1.online, cando.a1.writing | Short posts about what you did or liked, reacting to posts, and the field labels of Czech forms (jméno, příjmení, datum narození)
relaying-simple-information | Relaying simple information | phrasing | A1 | numbers-time, locative-basic | cando.a1.mediation, cando.a1.reading | Passing on a name, number, price, time or place from a sign, notice or another person
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction | dobrý den, ahoj and čau, na shledanou and the spoken nashle, děkuju and díky, prosím in its several uses, promiňte
tykani-vs-vykani | ty and vy | register | A1 | personal-pronouns-and-drop | cando.a1.interaction, cando.a1.grammar | vy with plural verb forms to strangers, older people and at work; ty with friends, family and children; who offers ty first; the singular -l form and adjective with vy to one person (byl jste, jste unavený) recognised here and produced from titles-and-address
spisovna-and-obecna-cestina | Standard and Common Czech | register | A1 | personal-pronouns-and-drop | cando.a1.listening, cando.a1.reading | Written standard Czech (spisovná čeština) and the Common Czech (obecná čeština) heard in most everyday speech in Bohemia: what differs and when each is expected; the frequent particles no, tak, hele and teda recognised in A1–A2 clips
```

### A2 (46 concepts)

```concepts
verbal-aspect-pairs | Aspect pairs | grammar | A2 | past-tense-l-participle | cando.a2.grammar | Imperfective for process and repetition, perfective for one completed action; pairs made with a prefix, a suffix change or another stem (brát and vzít)
future-tense | Future | grammar | A2 | verbal-aspect-pairs | cando.a2.grammar | budu plus an imperfective infinitive, and the present of a perfective verb as its future
genitive-case | The genitive | grammar | A2 | motion-to-places, genitive-after-quantities | cando.a2.grammar | Singular genitive forms after do, z, od, u, bez, vedle and for possession (auto mého bratra)
dative-case | The dative | grammar | A2 | accusative-singular | cando.a2.grammar | Singular dative forms after k, proti and kvůli, and with dát, říct, pomoct and zavolat
locative-case-full | The locative | grammar | A2 | locative-basic | cando.a2.grammar | Singular locative endings (-e or -ě, -u, -i) after v, na, o and po
instrumental-case-full | The instrumental | grammar | A2 | instrumental-s | cando.a2.grammar | Singular instrumental forms after s, před, za, nad, pod and mezi, and for means (jet autem)
pronoun-case-forms | Pronouns in all cases | grammar | A2 | clitic-second-position, dative-case | cando.a2.grammar | Short and long forms (mi and mně, ho and jeho), and the n- after prepositions (s ním, k ní)
plural-cases-basic | Plural cases in chunks | grammar | A2 | nominative-plural | cando.a2.grammar | Plural object and location forms in frequent chunks, and the spoken instrumental -ma (s kamarádama) heard everywhere
adjective-declension-singular | Adjectives in all singular cases | grammar | A2 | adjective-agreement-basic, genitive-case | cando.a2.grammar | Hard and soft adjective endings in every singular case
common-czech-endings | Common Czech endings | grammar | A2 | adjective-declension-singular, common-czech-sound-changes | cando.a2.grammar, cando.a2.listening | The everyday endings: -ej for -ý, -ý for -é, one plural adjective ending for all genders, -ma in the instrumental plural, and -aj or -ej for the 3pl -ají or -ejí; recognised always, used in casual chat and speech
motion-verbs-determinate | One-way and habitual motion | grammar | A2 | motion-verbs-jit-jet, verbal-aspect-pairs | cando.a2.grammar | jít and chodit, jet and jezdit, letět and létat; the po- future of one-way verbs (půjdu, pojedu, poletím, ponesu, povezu); prefixed motion verbs (přijít, odejít, vejít)
comparative-superlative | Comparison | grammar | A2 | adjective-declension-singular | cando.a2.grammar | -ejší and -ší, nej- for the superlative, než for than, and lepší, horší, větší, menší
dative-experiencer | je mi zima | grammar | A2 | dative-case, pronoun-case-forms | cando.a2.grammar, cando.a2.speaking | Feelings and states with a dative person: je mi zima, je mi líto, chce se mi, daří se mi
subordinators-basic | že, protože, když, jestli | grammar | A2 | conjunctions-a-ale-nebo | cando.a2.grammar, cando.a2.writing | že, protože, když, jestli, až and aby as a chunk, with the comma before them
conditional-polite | Polite conditional | grammar | A2 | modal-verbs, past-tense-l-participle | cando.a2.grammar, cando.a2.interaction | chtěl or chtěla bych, mohl byste, bylo by možné as polite units before the full conditional at B1
numerals-and-case | Numbers and case | grammar | A2 | genitive-case, nominative-plural | cando.a2.grammar | One agrees, two to four take the plural, five and up take the genitive plural; ages and prices
time-expressions | Time expressions | grammar | A2 | locative-case-full | cando.a2.grammar | v pondělí, o víkendu, ve dvě hodiny, za hodinu, před týdnem, od ... do, and the case behind each
possessive-adjectives | Petrův and Janin | grammar | A2 | adjective-declension-singular | cando.a2.grammar | Possessive adjectives from names (Petrův, Janin) and their everyday use beside the genitive
relative-ktery-and-co | který and spoken co | grammar | A2 | subordinators-basic, adjective-declension-singular | cando.a2.grammar | který agreeing with its noun, and the everyday invariable co with a resumptive pronoun heard in speech
diminutives | Diminutives | grammar | A2 | noun-gender-and-animacy | cando.a2.grammar, cando.a2.vocabulary | -ek, -ka, -ko and -íček, -ička, frequent in speech for small things, affection and politeness (chvilku, pivko)
imperative-full-and-at | Imperative and ať | grammar | A2 | imperative-basic, verbal-aspect-pairs | cando.a2.grammar, cando.a2.interaction | Forming the imperative from the present stem (-0, -i, -ej; -me, -te), the first-person plural pojďme and dělejme, and ať with the present for let him, let them and wishes
adverbs-from-adjectives | Adverbs from adjectives | grammar | A2 | adjective-declension-singular, comparative-superlative | cando.a2.grammar | Adverbs in -e or -ě and -o from adjectives (dobře, rychle, dlouho), their comparatives (líp, colloquial for lépe; víc or více and dřív or dříve, both standard, the longer more formal; rychleji) and the predicative use (je hezky, je mi dobře)
consonant-and-vowel-alternations | Stem alternations | grammar | A2 | locative-case-full, nominative-plural | cando.a2.grammar | The stem changes behind the endings: k to c, h to z, ch to š, r to ř before -e or -i (Praha and v Praze, kluk and kluci), long to short vowels in the stem (dům and domu, kůň and koně), and the fleeting e, lost in oblique cases (pes and psa, den and dne, dárek and dárku) and inserted in the genitive plural (sestra and sester, okno and oken)
numerals-ordinal-and-dates | Ordinals and dates | grammar | A2 | numerals-and-case | cando.a2.grammar | Ordinals in dates (8. prosince), kolikátého, oba and obě, and the collective numerals for plural-only nouns
shopping-money-vocab | Shopping and money | vocabulary | A2 | everyday-transactions | cando.a2.vocabulary | Shops, quantities, prices, offers and paying by card
travel-transport-vocab | Travel and transport | vocabulary | A2 | motion-verbs-determinate | cando.a2.vocabulary, cando.a2.listening | Tickets, passes, apps, platforms, delays and announcements
health-vocab | Health | vocabulary | A2 | body-vocab, dative-experiencer | cando.a2.vocabulary | Illness and pain (bolí mě, je mi špatně), the doctor's surgery and the pharmacy
daily-routine-vocab | Daily routine | vocabulary | A2 | reflexive-se-si | cando.a2.vocabulary | The day's routine verbs, many reflexive
leisure-sports-vocab | Leisure and sports | vocabulary | A2 | likes-and-dislikes | cando.a2.vocabulary | Hobbies, sports, hiking, the cottage and going out
describing-people | Describing people | vocabulary | A2 | adjective-declension-singular | cando.a2.vocabulary | Appearance and character
feelings-vocab | Feelings | vocabulary | A2 | dative-experiencer | cando.a2.vocabulary | Feelings and moods, many with a dative person
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | locative-case-full | cando.a2.vocabulary | Forests, mountains, rivers, plants and animals
holidays-and-customs-vocab | Holidays and customs | vocabulary | A2 | days-months-seasons, food-drink-vocab | cando.a2.vocabulary, cando.a2.reading | Christmas Eve and Christmas, Easter, name days (svátek, jmeniny), state holidays and the customs and foods that go with them
vedet-znat-umet | Three verbs for know | vocabulary | A2 | modal-verbs, accusative-singular | cando.a2.vocabulary | Vědět for knowing a fact (with že or a question word), znát for knowing a person, place or thing (with the accusative), umět for knowing how to do something or a language, against moct for being able or allowed
vowel-length-contrasts | Length that changes meaning | pronunciation | A2 | vowel-length | cando.a2.phonology | Minimal pairs for length in frequent words and endings, held without lengthening stressed short vowels
consonant-clusters | Consonant clusters | pronunciation | A2 | syllabic-r-and-l, voicing-assimilation | cando.a2.phonology | Long clusters at the start of words (čtvrt, zmrzlina, pstruh) without inserted vowels
glottal-stop-and-linking | Glottal stop and linking | pronunciation | A2 | first-syllable-stress | cando.a2.phonology, cando.a2.listening | The glottal stop before vowel-initial words in Bohemian speech and the smoother linking of Moravian speech, both accepted
everyday-connectors | Everyday connectors | phrasing | A2 | subordinators-basic | cando.a2.writing, cando.a2.speaking | a, ale, nebo, protože, když, pak and potom to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | conditional-polite, time-expressions | cando.a2.interaction | Inviting, accepting, declining with a reason, suggesting a time and place, with nechceš? and půjdeme?
online-transactions | Online transactions | phrasing | A2 | simple-online-posts, everyday-transactions | cando.a2.online | Booking, ordering and registering online, and the confirmation messages
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information, subordinators-basic | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short notice, message or announcement with píše, že
group-task-language | Group task language | phrasing | A2 | conditional-polite, imperative-basic | cando.a2.mediation, cando.a2.online | Asking what others think, suggesting with pojďme and můžeme, agreeing and dividing up a simple task
telling-what-you-did | Telling what you did | phrasing | A2 | past-tense-l-participle, verbal-aspect-pairs, everyday-connectors | cando.a2.speaking, cando.a2.listening | A short series of past events about the weekend, a trip or work, with the right aspect for each event
polite-requests | Polite requests | register | A2 | conditional-polite, tykani-vs-vykani | cando.a2.interaction | Requests with the conditional, prosím vás, mohl byste and the conditional of vadit with dative vám
informal-messages | Informal messages | register | A2 | spisovna-and-obecna-cestina, simple-online-posts | cando.a2.writing, cando.a2.online | Short chats in written Common Czech, often without diacritics, with its spellings and abbreviations
titles-and-address | Titles in address | register | A2 | vocative, tykani-vs-vykani | cando.a2.interaction, cando.a2.reading | pane and paní with the surname or title in the vocative (pane doktore, paní inženýrko), academic titles in formal settings, slečna as dated, female surnames in -ová, and first names and surnames declined in every case
```

### B1 (46 concepts)

```concepts
conditional-full | The conditional | grammar | B1 | conditional-polite | cando.b1.grammar | bych, bys, by, bychom, byste, by with the -l form in all persons; the past conditional recognised
if-clauses-kdyby-jestli | Real and unreal conditions | grammar | B1 | conditional-full, subordinators-basic | cando.b1.grammar, cando.b1.speaking | jestli and když for real conditions, kdyby with its person forms (kdybych, kdybys; spoken kdybysme beside kdybychom) for unreal ones
aby-clauses | aby clauses | grammar | B1 | conditional-full | cando.b1.grammar | aby with its person forms (abych, abys) and the -l form for purpose, wishes and requests, as after chtít with a different subject
plural-declension-full | All plural cases | grammar | B1 | plural-cases-basic, adjective-declension-singular | cando.b1.grammar, cando.b1.writing | All plural case endings of nouns and adjectives in writing, contrasted with the merged spoken forms
reflexive-passive-and-byt | Passive | grammar | B1 | reflexive-se-si, past-tense-l-participle | cando.b1.grammar, cando.b1.reading | The reflexive passive (prodává se, and nekouří se on signs) and být with the passive participle (byl postaven)
passive-participles | Passive participles | grammar | B1 | reflexive-passive-and-byt | cando.b1.grammar | -n and -t participles and the short forms of signs and notices (zavřeno, otevřeno), beside the short adjective hotovo
aspect-in-narrative-and-commands | Aspect in stories and commands | grammar | B1 | verbal-aspect-pairs, imperative-basic | cando.b1.grammar, cando.b1.speaking | Aspect choice in past narratives, and the imperfective in negative imperatives (ne- with an imperfective imperative)
prefixed-verbs-meaning | Prefixes and meaning | grammar | B1 | verbal-aspect-pairs | cando.b1.grammar, cando.b1.vocabulary | How prefixes change meaning as well as aspect (psát, napsat, podepsat, přepsat, vypsat)
indefinite-and-negative-pronouns | Indefinite pronouns | grammar | B1 | negation-ne-and-double | cando.b1.grammar | někdo, něco, někde, kdokoli(v), cokoli(v), nikdo, nic; the bookish -si series (kdosi, cosi, jakýsi) recognised in writing, and the spoken Common Czech nějakej for nějaký
indirect-speech-and-questions | Indirect speech | grammar | B1 | subordinators-basic | cando.b1.grammar, cando.b1.mediation | The original tense kept in reported speech; jestli in speech and zda in writing for yes/no questions
verbal-nouns-ni | Verbal nouns | grammar | B1 | passive-participles | cando.b1.grammar | -ní and -tí nouns from verbs (čtení, vaření, pití)
connector-adverbs | Connecting adverbs | grammar | B1 | subordinators-basic | cando.b1.grammar, cando.b1.writing | proto, tedy, totiž, přesto, však, sice ... ale
word-order-and-emphasis | Word order and emphasis | grammar | B1 | clitic-second-position | cando.b1.grammar, cando.b1.speaking | Known information first and new information last, clitics fixed in second place, and the marked orders of speech
reflexive-svuj | svůj | grammar | B1 | possessives-muj-tvuj | cando.b1.grammar | svůj referring back to the subject, where jeho or její would mean someone else
verb-government | Verbs and their cases | grammar | B1 | dative-case, genitive-case | cando.b1.grammar | Verbs with a fixed case or preposition (čekat na, bát se, zeptat se, věřit, starat se o), learnt as units
relative-jenz-recognition | jenž in writing | grammar | B1 | relative-ktery-and-co | cando.b1.reading | jenž, jež and their cases recognised in formal writing and news
i-y-spelling | i or y | grammar | B1 | plural-declension-full, letter-sound-correspondence | cando.b1.writing | Spelling i or y after hard, soft and ambiguous consonants, the core listed words, and -i or -y in plural and past-tense endings
two-way-prepositions | Location and direction | grammar | B1 | instrumental-case-full, motion-to-places | cando.b1.grammar | na, před, za, nad, pod, mezi with the locative or instrumental for where and the accusative for where to (na stole and na stůl, pod stolem and pod stůl); v is location-only, and direction into a place is do with the genitive (motion-to-places); the posture pairs of state and change (sedět and sednout si, ležet and lehnout si, stát and stoupnout si)
time-clauses-nez-dokud | Time clauses | grammar | B1 | subordinators-basic, verbal-aspect-pairs | cando.b1.grammar, cando.b1.writing | než for before, dokud and dokud ne for while and until, zatímco, jakmile, sotva and až with the future; aspect in each
reflexive-sebe-and-reciprocals | sebe and each other | grammar | B1 | reflexive-se-si, pronoun-case-forms | cando.b1.grammar | The full reflexive pronoun sebe, sobě, sebou in all cases (u sebe, pro sebe), and se and si as each other, with navzájem
causation-nechat-dat | Having something done | grammar | B1 | reflexive-se-si, modal-verbs | cando.b1.grammar, cando.b1.interaction | nechat and dát with the infinitive for having something done or letting it happen (nechat si opravit, dát si ušít), and nechat be for let be
impersonal-modal-predicates | je třeba and dá se | grammar | B1 | modal-verbs, dative-experiencer | cando.b1.grammar, cando.b1.reading | Impersonal modality: je třeba, je nutné, je možné, je potřeba, lze and the everyday dá se and nedá se, with the dative person where needed
work-and-study-vocab | Work and study | vocabulary | B1 | everyday-connectors | cando.b1.vocabulary | Workplaces, schooling, applications and meetings
technology-internet-vocab | Technology and the internet | vocabulary | B1 | online-transactions | cando.b1.vocabulary, cando.b1.online | Devices, apps and online life, with the many English loans and their Czech endings
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, panel blocks and older flats, bills and repairs
everyday-admin-vocab | Everyday admin | vocabulary | B1 | polite-requests | cando.b1.vocabulary, cando.b1.reading | Offices, forms, residence and the birth number as word fields
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that mislead, keyed by native language (contrast notes)
everyday-slang-and-loans | Everyday slang and loans | vocabulary | B1 | informal-messages | cando.b1.vocabulary, cando.b1.listening | v pohodě, fakt, hustý, super, kámoš, mega, lajkovat: the colloquial words in every vlog
connected-speech-reductions | Fast-speech reductions | pronunciation | B1 | common-czech-sound-changes, consonant-clusters | cando.b1.listening, cando.b1.phonology | The reductions of fast speech (dobrý den heard as one word, jako and vlastně shortened), recognised and never required
intonation-patterns | Intonation patterns | pronunciation | B1 | question-intonation | cando.b1.phonology | Falling statements, rising questions, lists, and the melody of surprise and politeness
assimilation-across-words | Voicing across words | pronunciation | B1 | voicing-assimilation | cando.b1.phonology | Voicing assimilation across word boundaries and with prepositions (v Praze, s bratrem)
discourse-particles | Discourse particles | phrasing | B1 | everyday-connectors | cando.b1.listening, cando.b1.interaction | no, jako, prostě, vlastně, teda, hele, jo, fakt and že jo as they shape everyday talk, and the persuasive přece, vždyť and snad
spoken-fillers | Spoken fillers | phrasing | B1 | discourse-particles | cando.b1.interaction | ehm, no, jako and prostě to hold the floor while thinking
idioms | Idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary | Frequent idioms of everyday speech
sequencing-a-story | Sequencing a story | phrasing | B1 | telling-what-you-did, connector-adverbs | cando.b1.speaking | Telling a story or a film plot in order with nejdřív, pak, nakonec
expressing-opinion | Expressing an opinion | phrasing | B1 | subordinators-basic | cando.b1.speaking, cando.b1.online | myslím, že, podle mě, mám pocit, že and asking for others' views
cause-and-consequence | Cause and consequence | phrasing | B1 | connector-adverbs | cando.b1.speaking, cando.b1.writing | Giving reasons and results with protože, proto, takže and totiž
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests | cando.b1.interaction | Explaining a problem and complaining politely in a shop, office or flat
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | conditional-full, future-tense | cando.b1.speaking | Talking about plans and hopes with the future and the conditional
online-comments-and-replies | Online comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Commenting and replying on social media and forums
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point | cando.b1.mediation, cando.b1.reading | Passing on the main information of a clear text
checking-understanding | Checking understanding | phrasing | B1 | indirect-speech-and-questions | cando.b1.interaction, cando.b1.mediation | Repeating back, asking whether you have understood (jestli with rozumět) and confirming details
informal-go-between | Informal go-between | phrasing | B1 | checking-understanding | cando.b1.mediation | Relaying the main sense of what is said between people informally
formal-register | Formal register | register | B1 | tykani-vs-vykani, polite-requests | cando.b1.writing, cando.b1.interaction | Formal letters and emails, vy forms, Vážený pane and S pozdravem
spoken-vs-written-czech | Spoken and written Czech | register | B1 | common-czech-endings, spisovna-and-obecna-cestina | cando.b1.listening, cando.b1.writing | The three layers: written standard, colloquial standard (hovorová čeština) and Common Czech; what each is used for, and why writing keeps the standard; hovorová čeština is a codified label, and linguists also describe the everyday spoken continuum (běžně mluvená čeština)
indirect-politeness | Indirect politeness | register | B1 | conditional-full, polite-requests | cando.b1.interaction | Softening with the conditional, asi, možná and the diminutive (na chvilku)
```

### B2 (32 concepts)

```concepts
passive-and-nominal-style | Passive and nominal style | grammar | B2 | passive-participles, verbal-nouns-ni | cando.b2.reading, cando.b2.writing | The written passive, nominalisations and the impersonal style of news and reports
adjectival-participles | Active participles | grammar | B2 | passive-participles | cando.b2.reading, cando.b2.grammar | -oucí and -ící participles (pracující, rostoucí) and long participial phrases in writing
past-conditional-and-concession | Past conditional and concession | grammar | B2 | conditional-full | cando.b2.grammar, cando.b2.writing | The past conditional for regret, and přestože, i když, ačkoli and byť
prefix-figurative-meanings | Figurative prefix meanings | grammar | B2 | prefixed-verbs-meaning | cando.b2.grammar, cando.b2.vocabulary | Prefixed verbs with figurative meanings and the -se combinations (najíst se, vyspat se)
word-formation | Word formation | grammar | B2 | verbal-nouns-ni | cando.b2.vocabulary, cando.b2.grammar | Productive suffixes and prefixes (-ost, -tel, -ník, -ský, -ový, ne-, pra-)
irregular-and-mixed-nouns | Irregular and mixed nouns | grammar | B2 | plural-declension-full | cando.b2.grammar | Irregular and mixed paradigms (oko and oči, dítě and děti, lidé and lidi, kuře, soudce, loans in -um and -ie), and the old dual forms rukama and očima
correlative-structures | to, co; ten, kdo | grammar | B2 | indirect-speech-and-questions | cando.b2.grammar, cando.b2.writing | Correlative pairs in the main clause (to, co; ten, kdo; tam, kde; tak, aby)
iterative-verbs-and-aspect-nuance | Iteratives and aspect nuance | grammar | B2 | aspect-in-narrative-and-commands | cando.b2.grammar | Habitual -va- verbs (dělávat, chodívat) and finer choices of aspect
reported-speech-pry | prý and reporting | grammar | B2 | indirect-speech-and-questions | cando.b2.mediation, cando.b2.grammar | prý for it is said, údajně, and reporting verbs that show the speaker's distance
clitic-cluster-order | Clitic clusters | grammar | B2 | word-order-and-emphasis | cando.b2.grammar | The fixed order of several clitics together (bych se mu to)
numeral-declension | Declining numbers | grammar | B2 | numerals-ordinal-and-dates, plural-declension-full | cando.b2.grammar, cando.b2.writing | Numbers in all cases (dvěma, třemi, pěti), as written and read aloud
news-and-media-vocab | News and media | vocabulary | B2 | everyday-admin-vocab | cando.b2.vocabulary, cando.b2.listening | The vocabulary of news, broadcasting and the press
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Government, parliament, elections, regions and public debate
business-and-economy-vocab | Business and economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, markets, prices and the economy
science-environment-vocab | Science and environment | vocabulary | B2 | nature-and-animals-vocab | cando.b2.vocabulary | Science, climate and the environment
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Literature, film, music, theatre and animation
word-building | Word building | vocabulary | B2 | word-formation | cando.b2.vocabulary | Growing vocabulary from roots, prefixes and suffixes, and guessing unknown words
moravian-and-bohemian-speech | Bohemian and Moravian speech | pronunciation | B2 | glottal-stop-and-linking, intonation-patterns | cando.b2.listening, cando.b2.phonology | The main differences between Bohemian and Moravian standard speech (vowel length, ej, melody), recognised and never marked wrong
reading-aloud-standard | Reading aloud | pronunciation | B2 | vowel-length-contrasts, assimilation-across-words | cando.b2.phonology, cando.b2.speaking | The standard pronunciation of news reading and formal speech
argument-connectors | Argument connectors | phrasing | B2 | connector-adverbs | cando.b2.writing, cando.b2.speaking | jednak ... jednak, navíc, nicméně, z toho vyplývá
concession-and-opposition | Concession and opposition | phrasing | B2 | past-conditional-and-concession | cando.b2.writing, cando.b2.interaction | Conceding a point and opposing it
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, developing others' ideas and keeping a discussion moving
hedging-and-nuance | Hedging and nuance | phrasing | B2 | indirect-politeness | cando.b2.speaking, cando.b2.interaction | asi, pravděpodobně, do jisté míry and the conditional to soften claims
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Working with several people online, linking contributions and handling disagreement
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion | cando.b2.interaction | Disagreeing politely and defending a view
reformulating | Reformulating | phrasing | B2 | spoken-fillers | cando.b2.interaction, cando.b2.speaking | tedy, to znamená, jinými slovy, chci říct
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | summarising-a-short-text, reported-speech-pry | cando.b2.mediation | Passing on detailed information and arguments from complex texts
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Laying out an argument with its advantages and disadvantages
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | passive-and-nominal-style | cando.b2.vocabulary, cando.b2.writing | Fixed verb-noun pairs (přijmout rozhodnutí, položit otázku, vzít v úvahu)
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Reports, applications and professional emails
everyday-colloquial-czech | Everyday colloquial Czech | register | B2 | spoken-vs-written-czech, everyday-slang-and-loans | cando.b2.listening, cando.b2.interaction | Fast Common Czech of vlogs, podcasts and talk shows, followed and answered in kind
media-register | Media register | register | B2 | news-and-media-vocab | cando.b2.reading, cando.b2.listening | The styles of public service news, commercial TV, online portals and tabloids, and how each signals its stance
```

### C1 (24 concepts)

```concepts
transgressives-recognition | Transgressives | grammar | C1 | adjectival-participles | cando.c1.reading | The old adverbial participles (přechodníky) recognised in literature and fixed phrases (chtě nechtě, takřka)
complex-sentence-architecture | Complex sentences | grammar | C1 | correlative-structures, passive-and-nominal-style | cando.c1.writing, cando.c1.grammar | Long sentences with several correlatives, participial phrases and embedded clauses, written and read
colloquial-syntax | Colloquial syntax | grammar | C1 | everyday-colloquial-czech | cando.c1.listening, cando.c1.grammar | The syntax of real conversation: co as an all-purpose relative, a noun repeated as a pronoun (ten Petr, ten ...), broken-off sentences
academic-lexicon | Academic lexicon | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Academic and abstract vocabulary
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary | Proverbs, sayings and shared cultural references, including film quotations
synonym-precision | Synonym precision | vocabulary | C1 | word-building | cando.c1.vocabulary | Choosing between near-synonyms
colloquial-lexicon | Colloquial lexicon | vocabulary | C1 | everyday-colloquial-czech | cando.c1.vocabulary, cando.c1.listening | Slang and colloquial words (prachy, kámoš, čumět) and their register
expressive-intonation | Expressive intonation | pronunciation | C1 | intonation-patterns | cando.c1.phonology | Intonation for irony, surprise, emphasis and attitude
dialect-pronunciation | Dialect pronunciation | pronunciation | C1 | moravian-and-bohemian-speech | cando.c1.listening, cando.c1.phonology | Recognising the main dialect pronunciations of Bohemia, Moravia and Silesia
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading and debating complex subjects
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining cultural references and managing ambiguity
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, colloquial-lexicon | cando.c1.interaction | Using idiom naturally and spontaneously
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Recognising and using irony and understatement, central to Czech humour
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation, cando.c1.interaction | Guiding a group with open questions and weighing viewpoints
storytelling-and-anecdote | Storytelling | phrasing | C1 | sequencing-a-story | cando.c1.speaking | Telling a vivid anecdote with timing and listener involvement
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several sources into one account, attributing each claim
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idioms, diminutives | cando.c1.listening, cando.c1.reading | Puns, diminutive play and the deadpan styles of Czech comedy
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors, clitic-cluster-order | cando.c1.writing | Linking a long text with reference words, connectors and word order
register-switching | Register switching | register | C1 | formal-register, everyday-colloquial-czech | cando.c1.speaking, cando.c1.interaction | Moving between standard, colloquial standard and Common Czech as the situation changes
online-tone-and-register | Online tone and register | register | C1 | informal-messages, formal-register | cando.c1.online | Adapting tone and register to platform and audience online
strong-language-awareness | Strong language | register | C1 | colloquial-lexicon | cando.c1.vocabulary, cando.c1.listening | Recognising swearing and insults, frequent in casual speech (vole as a filler among friends), and how strong each is
literary-and-journalistic-register | Literary and journalistic register | register | C1 | adjectival-participles, media-register | cando.c1.reading | The conventions of literary prose and of quality journalism
dialect-awareness | Dialect awareness | register | C1 | dialect-pronunciation | cando.c1.listening, cando.c1.mediation | The main dialect groups (Bohemian, Central Moravian, East Moravian, Silesian), what each sounds like, recognition without production
official-czech | Official Czech | register | C1 | everyday-admin-vocab, passive-and-nominal-style | cando.c1.reading, cando.c1.mediation | Reading letters and decisions from authorities and explaining them in plain Czech
```

### C2 (17 concepts)

```concepts
literary-and-archaic-forms | Literary and archaic forms | grammar | C2 | transgressives-recognition, relative-jenz-recognition | cando.c2.reading | The full transgressive paradigm, the genitive object, archaic forms and the language of older literature, all recognised
stylistic-word-order | Stylistic word order | grammar | C2 | clitic-cluster-order, complex-sentence-architecture | cando.c2.writing, cando.c2.grammar | Marked orders for rhythm and emphasis across long sentences
orthography-and-norm-points | Spelling norms | grammar | C2 | i-y-spelling, spoken-vs-written-czech | cando.c2.writing | The finer points natives also look up: s- and z- prefixes, mě and mně, capitals, commas, and Common Czech spellings used on purpose
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The connotations of near-synonyms, including historically loaded words
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare, literary and dated words met in literature and essays
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.speaking | Full control of length, stress and melody for fine distinctions of meaning
regional-accents | Regional accents | pronunciation | C2 | dialect-pronunciation | cando.c2.listening, cando.c2.phonology | Following regional speech at natural speed
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.reading, cando.c2.interaction | Understanding and making allusions and sophisticated wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, irony-and-understatement | cando.c2.mediation | Explaining how a text presents facts and arguments, including slant and irony
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance, discourse-particles | cando.c2.interaction, cando.c2.speaking | Conveying finer shades of meaning with particles, diminutives and degree words
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion, professional-writing-register | cando.c2.writing | The structure and style of reports, reviews, essays and complex letters
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.speaking | Restructuring around a difficulty so smoothly that listeners hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | dialect-awareness, register-switching | cando.c2.listening, cando.c2.mediation | What regional, social and generational variation and the choice of standard or Common Czech signal
institutional-and-diplomatic-register | Institutional register | register | C2 | official-czech, professional-writing-register | cando.c2.writing, cando.c2.online | The register of institutions, diplomacy and formal public speech
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references, titles-and-address | cando.c2.mediation | Mediating between Czech and other norms of address, titles, humour and directness
```

