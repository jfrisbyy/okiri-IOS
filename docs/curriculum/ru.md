# Russian (ru): the A1–C2 concept map

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure in `can-do.md` §3 and is the Russian bundle that
`launch-languages.md` §3.1 calls for. Russian launches at **full launch level, with no beta
label** (owner, 8 December 2026; `redesign-pass3-notes.md`, "Non-Latin languages added"). The
readiness brief is `docs/languages/ru.md`.

**Revision (9 Dec 2026, session 8).** Completeness pass against the checklist in
`notes/README.md` §5 (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3); the full check and a teaching-notes
block for every id are in `notes/ru.md`. **17 concepts added, none renamed, removed or
re-levelled** (228 → 245):
- A2 grammar: `indeclinable-and-plural-only-nouns` (G2), `sebya-sam-drug-druga` (G3, G22
  reciprocal), `quantifiers-ves-kazhdyy` (G14), `location-direction-source` (G15, the где/куда/
  откуда system), `spatial-prepositions` (G15), `duration-and-frequency` (G16).
- A2 vocabulary: `confusable-verb-sets` (V3). A2 register: `addressing-strangers` (R1, V4).
- B1 grammar: `pust-and-optative` (G11, G23), `modal-words-certainty` (G12), `superlative-and-equality`
  (G13), `correlative-conjunctions` (G17). B1 vocabulary: `culture-bound-realia` (V4).
  B1 pronunciation: `prepositions-and-clitics-in-speech` (P3).
- B2 grammar: `verbal-nouns-nominalisation` (G24, G26). B2 vocabulary:
  `acronyms-and-stump-compounds` (G26).
- C1 register: `mixed-speech-and-code-switching` (R3).
Also corrected: the FrequencyWords licence (content CC BY-SA 4.0, code MIT, per its README read
today), in §3 and §7.

**Resolution (9 Dec 2026, session 8, resolver; `reviews/ru.md`).** Two AI reviews resolved; no
id renamed, removed or re-levelled; still 245 concepts. Re-described: `numbers-with-nouns`
(compound numerals), `devoicing-and-assimilation` (sonorants and в do not trigger voicing), the
Е-softening exceptions in `script-letters-familiar`, `script-vowel-letter-pairs` (which now also
introduces Ю, Ё, Ы, Э), `script-signs-and-rare-letters` (display name and description),
`script-loanwords-and-names`, `technology-internet-vocab`, `spelling-pronunciation-exceptions`,
`vowel-reduction`, `hard-and-soft-consonants`, `noun-gender-by-ending`, `prepositional-location`,
`reflexive-sya-verbs`, `short-adjective-chunks`, `question-intonation`, `active-participles`,
`verbal-adverbs`, `past-tense-by-gender`, `introducing-yourself`, `script-yo-and-stress-marks`
(ё never fades). Marked recognition only: `script-cyrillic-overview`, `everyday-spoken-forms`,
`older-and-church-slavonic-forms`. Prerequisites added: `numbers-with-nouns` and `jobs-vocab` to
`introducing-yourself`; `accusative-objects` to `everyday-transactions`;
`script-letters-new-frequent` to `zero-copula-and-eto`, `personal-pronouns` and
`conjunctions-i-a-no`. TRKI source cells for aspect, both futures, the instrumental and
uni/multi motion now say the A2 placement is a judgement (judgement calls 12 and 13 added).

**Migration (9 Dec 2026, session 8, migration pass; `docs/languages/STANDARD.md`).** The
language now follows the shared standard: this map gained the `## Completeness checklist`
(coverage block) before the implementation list; the teaching notes were rewritten to the
standard entry format (`notes/ru.md`); the pronunciation notes moved to `phonology/ru.md` and the
frequency plan to `frequency/ru.md`; the reviews were rewritten to the standard tables
(`reviews/ru.md`). **One concept added** (246): `adverbs-from-adjectives` (A2 grammar), because
the universal domain `g-adverbs` had no concept. No id renamed, removed or re-levelled. Open
items became owner decisions: judgement calls 14–24.

**Variety and orthography.**
- **Taught (produced and graded):** Standard Russian (the literary norm, *литературная норма*)
  in its real spoken use, with the standard Moscow-based pronunciation of the orthoepic
  dictionaries [I].
- **Frequency first:** the reduced spoken forms natives actually use (the clipped hello, "now",
  "what", "thousand") are recognised from A1 (`everyday-spoken-forms`) and accepted in chat from
  A2. Forms natives rarely produce in speech (participles, verbal adverbs, the bureaucratic
  style) are taught for reading first (B2–C1).
- **Accepted and recognised:** Russian as spoken in other countries (Belarus, Kazakhstan,
  Ukraine, the Baltic states, Israel and elsewhere) and regional pronunciation, presented as
  equally valid ways of speaking Russian, never as errors (`regional-pronunciation-recognition`,
  C1; `social-meaning-of-variation`, C2).
- **Orthography:** the current rules (*Правила русской орфографии и пунктуации*, the 2006
  academic reference edited by Lopatin) [I]. Ordinary text writes *ё* as *е* and never marks
  stress; Okiri's learner text always prints *ё*, and prints stress marks as a reading aid that
  fades (`script-yo-and-stress-marks`). The grader accepts *е* for *ё*.
- **Script:** Cyrillic. A **script track** of 12 concepts (ids `script-…`) sits inside A1,
  because `validate.py` accepts only A1–C2 levels; it is the Pre-A1 stage in all but name.

**Native languages served:** English (en), Spanish (es), Simplified Chinese (zh-Hans), Hindi
(hi), Brazilian Portuguese (pt-BR), French (fr). Contrast notes are in §5.

**Reference descriptions** (full entries in §7):
- **TRKI:** the Russian State Testing System for Russian as a Foreign Language (ТРКИ, TORFL),
  its level standards and lexical minimums (Andryushina, Kozlova et al., Zlatoust). Its levels
  map onto the CEFR as Elementary A1, Basic A2, First B1, Second B2, Third C1, Fourth C2 [I].
  **Verified by search today (secondary sources):** lexical minimums of up to 780 units (A1),
  1,300 (A2) and 2,300 (B1) [V]; about 5,100 for B2 in one source [V, one source]; C1 given as
  about 9,000 or 11,000 [V, sources disagree]. **Every level placement attributed to TRKI is
  from my knowledge, tagged [I].**
- **RG80:** *Русская грамматика* (Academy of Sciences, ed. Shvedova, 1980), for terminology and
  description [I].
- **ZAL:** Zaliznyak, *Грамматический словарь русского языка*, for inflection classes and stress
  patterns [I].
- **Avanesov:** the orthoepic tradition (*Русское литературное произношение*; the orthoepic
  dictionaries) for pronunciation [I].
- **Bryzgunova:** the seven intonation constructions (ИК-1 to ИК-7) of Russian teaching [I].
- **Lopatin:** the 2006 academic spelling and punctuation reference [I].
- **FW:** letter and word frequencies computed today from FrequencyWords 2018 `ru_50k`
  (OpenSubtitles counts, 652M letters) [V computed]; used for the letter order of the script
  track and to spot-check that A1 chunks are frequent.
- **CEFR:** the shared can-do layer (`can-do.md`).

**Evidence tags.** [V] checked in this pass (8 December 2026), source named in §7. [V computed]
computed today from a named file. [I] my knowledge or judgement, not checked here.
*(judgement)* marks a placement or policy that is mine. **Every Russian form in this file is
[I]** (unverified by a native speaker); forms are kept to morpheme and function-word labels, as
`can-do.md` §3 asks.

**How the map was built.** Backwards from each can-do: what Russian needs to do it (the
script, hard and soft consonants, mobile stress and vowel reduction, six cases, aspect, motion
verbs, the zero copula), then the order from the TRKI tradition as I know it, then the
difficulties per native language as contrast notes. Of its ids, 103 are the shared ids of
`can-do.md` §2, all used; the rest are Russian-specific.

---
## 1. Summary across levels

Concepts per level and category, as counted by `validate.py`.

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 33 | 30 | 22 | 14 | 6 | 3 | 108 |
| Vocabulary | 16 | 10 | 7 | 7 | 4 | 2 | 46 |
| Pronunciation | 9 | 3 | 3 | 2 | 2 | 2 | 21 |
| Phrasing | 6 | 6 | 12 | 10 | 9 | 7 | 50 |
| Register | 3 | 4 | 2 | 3 | 6 | 3 | 21 |
| **All concepts** | 67 | 53 | 46 | 36 | 27 | 17 | 246 |
| **Counted for level-up** (pronunciation excluded, D8) | 58 | 50 | 43 | 34 | 25 | 15 | 225 |
| of which **script track** (`script-…`) | 12 | 0 | 0 | 0 | 0 | 0 | 12 |
| **TRKI lexical minimum** (units) | ≤ 780 [V, secondary] | ≤ 1,300 [V, secondary] | ≤ 2,300 [V, secondary] | ~5,100 [V, one source] | ~9,000–11,000 [V, sources disagree] | not checked | |
| **Okiri receptive target, cumulative lemmas** (as French D5) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ | |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Reads Cyrillic aloud; gets through predictable exchanges with the present, the past and case chunks | Handles routine tasks; tells what happened, choosing aspect; most cases in use | Independent on familiar topics: full declension, motion verbs with prefixes, бы and чтобы | Reads the news: participles, verbal adverbs, the three passives | Follows fast colloquial speech, slang and irony; writes in the formal styles | Controls style and connotation; mediates between communities |
| **Feed media the learner can follow** | Learner-directed Russian, slow, with stress-marked captions and native-language subtitles | Slow, clear learner series, street interviews with subtitles, children's animation | Standard speech at moderate speed: explainers, vlogs, popular science | Normal-speed news, interviews, most films and series | Fast colloquial speech, stand-up, rap, regional speech | Anything: dense debate, literary readings, wordplay |

**Total:** 246 concepts: grammar 108, vocabulary 46, pronunciation 21, phrasing 50, register 21; 225 count for level-up. Nothing is authored yet. Teaching notes for every id: `notes/ru.md`.

**Why the shape differs from French.** A1 is the largest band because it carries the script
track (12 concepts) and because Russian puts cases into the first sentences: location, "I
have", "there isn't" and prices all need a case at A1. The map handles this **chunk-first**:
the A1 cases are taught as frequent chunks (`possession-u-menya-est`, `want-can-need`,
`numbers-with-nouns`), and the paradigms come at A2 and B1. Aspect starts at A2 and runs to C1.

**Feed media.** Same thresholds as `curriculum-map.md` §10, with Russian specifics
*(judgement)*: stress marks on captions at A1–A2 (generated, see the brief's engine section);
recognisable regional and national accents from B2; strong language filtered below C1. News is
the most sensitive content type (see the brief's cultural notes).


---

## 2. Level by level

The can-do statements for each level are in `can-do.md` §1 and are not restated. Settings are
adapted to life where Russian is spoken (a metro station, a kiosk, a dacha weekend, a market in
Almaty or Riga); the can-dos are unchanged.

### A1: Breakthrough

Can-dos: `cando.a1.*` (`can-do.md` §1, A1).

**Concepts (67):** 12 in the script track (next subsection) and 55 here.

- Grammar (22): `zero-copula-and-eto`, `noun-gender-by-ending`, `personal-pronouns`, `present-tense-conjugations`, `irregular-frequent-verbs`, `want-can-need`, `nravitsya-construction`, `possession-u-menya-est`, `genitive-after-net-and-u`, `prepositional-location`, `accusative-objects`, `possessives-moy-tvoy`, `adjective-agreement-nominative`, `nominative-plural`, `demonstratives-etot-tot`, `negation-ne-and-net`, `questions-and-question-words`, `past-tense-by-gender`, `verbs-of-going-basic`, `numbers-with-nouns`, `imperative-chunks`, `conjunctions-i-a-no`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (9): `hard-and-soft-consonants`, `mobile-word-stress`, `vowel-reduction`, `the-y-vowel`, `devoicing-and-assimilation`, `hushing-sounds`, `rolled-r`, `alphabet-and-spelling-aloud`, `question-intonation`.
- Phrasing (6): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`, `short-reactions`.
- Register (3): `greetings-politeness`, `ty-vs-vy`, `everyday-spoken-forms`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `zero-copula-and-eto` | grammar | The present of быть is not said; это for "this is" and "these are"; есть only for existence and emphasis | `script-letters-new-frequent` | RG80 [I]; TRKI A1 [I] |
| `noun-gender-by-ending` | grammar | Masculine in a consonant or й, feminine in -а or -я, neuter in -о, -е or -ё; -ь nouns learnt one by one; nouns for men in -а are masculine; the few -мя nouns (name, time) are neuter, learnt as chunks | `script-vowel-letter-pairs` | RG80 [I]; TRKI A1 [I] |
| `personal-pronouns` | grammar | я, ты, он, она, оно, мы, вы, они; он and она also stand for things by their gender | `script-letters-new-frequent` | TRKI A1 [I] |
| `present-tense-conjugations` | grammar | First conjugation (-ешь) and second (-ишь), the most frequent verbs of each, the infinitive in -ть; one present for both simple and progressive meanings | `personal-pronouns` | RG80 [I]; TRKI A1 [I] |
| `irregular-frequent-verbs` | grammar | хотеть, мочь, есть, жить, давать, идти, ехать learnt as forms, with their stress | `present-tense-conjugations` | ZAL [I]; FW [V computed: хочу and могу in the top 75 forms] |
| `want-can-need` | grammar | хочу and могу with an infinitive; мне надо and мне нужно as dative chunks before the dative is taught | `irregular-frequent-verbs` | TRKI A1 [I]; chunk-first *(judgement)* |
| `nravitsya-construction` | grammar | Liking with the person in the dative and the thing liked as subject; the dative pronouns as chunks; люблю for strong liking and for activities | `personal-pronouns` | TRKI A1 [I] |
| `possession-u-menya-est` | grammar | Having expressed as "at me there is", with у and the pronoun forms меня, тебя, него, неё as chunks; есть dropped when the thing, not its existence, matters | `personal-pronouns` | RG80 [I]; TRKI A1 [I] |
| `genitive-after-net-and-u` | grammar | у plus genitive for "at someone's" and "have", нет plus genitive for absence; singular endings -а/-я and -ы/-и | `possession-u-menya-est`, `noun-gender-by-ending` | TRKI A1 [I] |
| `prepositional-location` | grammar | в and на with -е for where (-и for feminine nouns in -ь and for nouns in -ия, -ие); which places take на (work, street, events); stressed -у locatives as chunks | `noun-gender-by-ending` | RG80 [I]; TRKI A1 [I] |
| `accusative-objects` | grammar | Feminine -у/-ю; inanimate masculine and neuter unchanged; в and на with the accusative for where to; animate masculine at A2 | `noun-gender-by-ending` | TRKI A1 [I] |
| `possessives-moy-tvoy` | grammar | мой, твой, наш, ваш agree with the thing owned; его, её, их never change | `noun-gender-by-ending` | TRKI A1 [I] |
| `adjective-agreement-nominative` | grammar | -ый/-ой/-ий, -ая, -ое, -ые; stressed -ой; the spelling rule after к, г, х and the hushing letters | `noun-gender-by-ending` | RG80 [I] |
| `nominative-plural` | grammar | -ы/-и for masculine and feminine, -а/-я for neuter, stressed -а on some masculines, and the frequent irregular plurals (people, children, friends) | `noun-gender-by-ending`, `script-hushing-letters` | ZAL [I] |
| `demonstratives-etot-tot` | grammar | этот, эта, это, эти agreeing with the noun, kept apart from the invariable это of "this is" | `adjective-agreement-nominative`, `zero-copula-and-eto` | RG80 [I] |
| `negation-ne-and-net` | grammar | не before the word it negates; нет as "no" and as "there isn't"; double negatives (никто не, ничего не) as chunks | `present-tense-conjugations` | RG80 [I]; TRKI A1 [I] |
| `questions-and-question-words` | grammar | кто, что, где, куда, откуда, когда, как, почему, сколько; yes/no questions keep statement word order and rely on intonation | `personal-pronouns` | TRKI A1 [I] |
| `past-tense-by-gender` | grammar | -л, -ла, -ло, -ли agree with the subject's gender and number, not person, so the feminine -ла goes with я when a woman speaks; был, была, были; the frequent perfective past forms (said, understood, bought, went) met as chunks, aspect named at A2 | `present-tense-conjugations` | RG80 [I]; TRKI A1 [I] |
| `verbs-of-going-basic` | grammar | On foot versus by vehicle, in the present and as "let's go" chunks; the habitual pair and round trips wait for A2 | `irregular-frequent-verbs` | TRKI A1 [I] |
| `numbers-with-nouns` | grammar | 1, and compounds ending in 1 except 11, with the nominative singular; 2–4, and compounds ending in 2–4 except 12–14, with the genitive singular; 5–20, the tens and the rest with the genitive plural; as chunks with рубль, год, час and минута; сколько стоит | `genitive-after-net-and-u` | RG80 [I]; TRKI A1 [I] |
| `imperative-chunks` | grammar | дайте, скажите, покажите, извините, подождите and their ты forms as fixed requests; the full imperative at A2 | `present-tense-conjugations` | TRKI A1 [I]; chunk-first *(judgement)* |
| `conjunctions-i-a-no` | grammar | и to add, а to contrast or shift the topic (often where English has "and" or "while"), но for "but" | `script-letters-new-frequent` | RG80 [I] |
| `everyday-vocab` | vocabulary | Core words for people, things and daily life, each noun with its gender and each word with its stress | `noun-gender-by-ending` | TRKI A1 lexical minimum [I]; FW [V list exists] |
| `numbers-time` | vocabulary | Numbers, prices in roubles and other currencies, phone numbers, the 24-hour clock and spoken clock times; ordinals for dates at A2 | `numbers-with-nouns` | TRKI A1 [I] |
| `family-vocab` | vocabulary | Family members, the everyday forms of mum, dad, grandma and grandad, marital status and ages | `noun-gender-by-ending` | CEFR |
| `food-drink-vocab` | vocabulary | Foods, drinks and meals as on menus and shop labels, including dishes shared across the Russian-speaking world | `noun-gender-by-ending` | CEFR |
| `home-vocab` | vocabulary | Rooms, furniture and household objects, flats as the usual home | `noun-gender-by-ending` | CEFR |
| `colors-vocab` | vocabulary | Basic colours as agreeing adjectives, and the two blues (light and dark) as separate basic words | `adjective-agreement-nominative` | CEFR; [I] |
| `body-vocab` | vocabulary | Parts of the body, with у меня болит as a chunk | `noun-gender-by-ending` | CEFR |
| `clothing-vocab` | vocabulary | Everyday clothes and sizes when shopping | `noun-gender-by-ending` | CEFR |
| `weather-vocab` | vocabulary | Weather words and impersonal weather sentences, temperatures below zero | — | CEFR |
| `places-town-vocab` | vocabulary | Shops, services, the metro and places in town as named on signs, with в or на | `prepositional-location` | CEFR |
| `directions-vocab` | vocabulary | Left, right, straight on, across and near, inside imperative instructions | `imperative-chunks` | CEFR |
| `jobs-vocab` | vocabulary | Job titles, the many masculine titles used for women, and работать with кем as a chunk | `noun-gender-by-ending` | TRKI A1 [I] |
| `days-months-seasons` | vocabulary | Days, months and seasons, in lower case; в with days and months as chunks | `script-capitals-and-punctuation` | CEFR |
| `common-adjectives` | vocabulary | Frequent adjectives in agreeing long forms | `adjective-agreement-nominative` | FW [V list exists] |
| `common-verbs` | vocabulary | The most frequent verbs, each with its conjugation and stress, imperfective first | `present-tense-conjugations` | FW [V list exists] |
| `hard-and-soft-consonants` | pronunciation | Most consonants come in velarised (hard) and palatalised (soft) pairs that tell words apart, audibly in the dark hard л versus soft ль; ж, ш, ц always hard, ч, щ, й always soft | `script-vowel-letter-pairs` | Avanesov [I] |
| `mobile-word-stress` | pronunciation | Stress can fall on any syllable and can move between a word's forms; each word is learnt with its stress, shown by stress marks at first | — | ZAL [I] |
| `vowel-reduction` | pronunciation | Unstressed о and а merge (akanye: a-like just before the stress, a weak schwa elsewhere); before the stress, after soft consonants, е and я move towards и (ikanye); after ж, ш, ц unstressed е and а move towards ы; in unstressed endings я and а are a weak schwa; spelling does not change, so stress decides the sound | `mobile-word-stress` | Avanesov [I] |
| `the-y-vowel` | pronunciation | A central unrounded vowel; ы versus и signals a hard versus a soft consonant before it | `script-signs-and-rare-letters` | Avanesov [I] |
| `devoicing-and-assimilation` | pronunciation | Voiced obstruents devoice at the end of a word and before voiceless obstruents; voiceless obstruents voice only before the voiced obstruents б, г, д, ж, з, never before в or the sonorants м, н, л, р, й | — | Avanesov [I] |
| `hushing-sounds` | pronunciation | Hard ш and ж, long soft щ, soft ч and hard ц | `script-hushing-letters` | Avanesov [I] |
| `rolled-r` | pronunciation | Tapped or trilled r, hard and soft; a clear tap is accepted, and an English or French r is feedback, not a fail | — | Avanesov [I] |
| `alphabet-and-spelling-aloud` | pronunciation | Russian letter names, spelling a name or address aloud, and Latin letters said the Russian way in emails and brands | `script-signs-and-rare-letters` | CEFR |
| `question-intonation` | pronunciation | A yes/no question without a particle has the words of a statement, and a sharp rise on the questioned word (IK-3) is its only marker; ли, разве and tags come later; question-word questions fall (IK-2) | `questions-and-question-words` | Bryzgunova [I] |
| `introducing-yourself` | phrasing | Name with меня зовут, origin, city, age with the dative, job and languages, asking the same back; each case frame is a fixed chunk at A1 | `zero-copula-and-eto`, `questions-and-question-words`, `greetings-politeness`, `ty-vs-vy`, `numbers-with-nouns`, `jobs-vocab` | CEFR; TRKI A1 [I] |
| `likes-and-dislikes` | phrasing | Saying what you like and dislike with нравится, люблю and не очень | `nravitsya-construction` | CEFR |
| `everyday-transactions` | phrasing | Ordering, asking prices, buying and paying in a shop, café or kiosk, with дайте and можно | `numbers-with-nouns`, `want-can-need`, `imperative-chunks`, `accusative-objects` | CEFR |
| `simple-online-posts` | phrasing | Short posts about what you did or liked, reacting to posts, and the field labels of forms (name, surname, patronymic, date of birth) | `past-tense-by-gender`, `likes-and-dislikes`, `script-typing-cyrillic` | CEFR |
| `relaying-simple-information` | phrasing | Passing on a name, number, price, time or place from a sign, message or another person | `numbers-time`, `prepositional-location` | CEFR |
| `short-reactions` | phrasing | The tiny words natives use constantly: agreement and listening sounds, давай as "OK" and "bye", ладно, понятно, ну | — | FW [V computed: да, нет, ну, ладно, давай in the top 110 forms]; *(judgement)* |
| `greetings-politeness` | register | Greetings by formality and time of day, привет and пока, thanks and simple apologies, and the clipped spoken hello heard everywhere | — | CEFR |
| `ty-vs-vy` | register | вы for one person you don't know, an older person or at work, and for more than one person; ты for friends, family, children; the move to ты is offered, not assumed | `personal-pronouns` | RG80 [I] |
| `everyday-spoken-forms` | register | Reduced spoken forms heard from the first clip (now, hello, what, thousand, at all), always shown beside the written form; accepted in chat from A2, except the marked colloquial "what" (recognition); recognition only | `greetings-politeness` | Avanesov [I]; frequency-first *(judgement)* |

**Placement.** Four choices are mine *(judgement)*:
- **Cases as chunks at A1.** `possession-u-menya-est`, `genitive-after-net-and-u`,
  `numbers-with-nouns` and `want-can-need` teach the case forms the A1 can-dos need as fixed
  units; the dative and instrumental paradigms are A2. TRKI's Elementary level, as I understand
  it, already expects the prepositional for place and some genitive [I] (verify).
- **The past tense is A1** (`past-tense-by-gender`), because `cando.a1.online` needs posts about
  what the learner did, and the Russian past is easy to form. Aspect is named at A2; until then
  the frequent perfective past forms are chunks. TRKI Elementary, as I know it [I], already has
  aspect, both futures, с + instrumental and идти/ходить at A1; the later placement is mine
  (judgement call 12).
- **Spoken forms from A1, for recognition** (`everyday-spoken-forms`, `short-reactions`): the
  feed is real video, and these forms are among the most frequent the learner hears.
- **`question-intonation` matters more than in most languages:** in an everyday yes/no question
  without a particle (ли, разве) or a tag, intonation is the only marker.

#### Script track (Pre-A1 / A1)

**Script concepts (12)**
- Grammar (11): `script-cyrillic-overview`, `script-letters-familiar`, `script-letters-false-friends`, `script-letters-new-frequent`, `script-vowel-letter-pairs`, `script-hushing-letters`, `script-signs-and-rare-letters`, `script-yo-and-stress-marks`, `script-italic-and-handwritten-forms`, `script-capitals-and-punctuation`, `script-typing-cyrillic`.
- Vocabulary (1): `script-loanwords-and-names`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `script-cyrillic-overview` | grammar | 33 letters in upper and lower case, read left to right; one letter is mostly one sound, so decoding is learnable in days; sound first, then shape; which letters are traced; recognition only | — | Lopatin rules [I]; track design *(judgement)* |
| `script-letters-familiar` | grammar | The six frequent letters whose print shapes and sounds are close to Latin; Е says ye at the start of a word and after a vowel, e after a consonant (which it usually softens); after ж, ш, ц the consonant stays hard, and in many loanwords the consonant before е stays hard (learnt per word, shown on tap) | `script-cyrillic-overview` | FW letter frequency [V computed]; *(judgement)* |
| `script-letters-false-friends` | grammar | Frequent letters that look Latin but sound different (n, s, v, r, u, kh); the main confusability set, traced and drilled in contrast pairs | `script-letters-familiar` | FW [V computed]; *(judgement)* |
| `script-letters-new-frequent` | grammar | The frequent letters with new shapes, in frequency order; И versus Й (short i), and the print variants of Д and Л | `script-letters-false-friends` | FW [V computed] |
| `script-vowel-letter-pairs` | grammar | The second letter of each pair marks a soft consonant before it, or adds a y-sound at the start of a word and after a vowel; the key to reading Russian aloud. This concept introduces the shapes and sounds of Ю, Ё, Ы and Э as members of their pairs. Exceptions: е after ж, ш, ц is read with a hard consonant, and in many loans the consonant before е stays hard | `script-letters-new-frequent` | Avanesov [I]; RG80 [I] |
| `script-hushing-letters` | grammar | The hushing and affricate letters, their confusable shapes (Ш and Щ, Ц and Щ by their tails), and the spelling rules after them (и, а, у written after ж, ш, ч, щ) | `script-letters-new-frequent` | Lopatin [I] |
| `script-signs-and-rare-letters` | grammar | Signs and less frequent letters: the soft sign Ь (softens the consonant before it; frequent, about 2.3% of letters), the rare hard sign Ъ (separates), Ф mostly in loans, and Ы (frequent, about 2.1%) and Э (word-initial and in loans) in use after their introduction in the vowel pairs | `script-vowel-letter-pairs` | FW [V computed]; RG80 [I] |
| `script-yo-and-stress-marks` | grammar | Ordinary Russian text writes ё as е and never marks stress; Okiri's learner text always prints ё, and prints stress marks that fade with mastery (script-track policy below) | `script-vowel-letter-pairs` | Lopatin [I]; FW: 1.1% of subtitle tokens contain ё [V computed] |
| `script-italic-and-handwritten-forms` | grammar | Recognising italic print and handwriting where shapes change (italic т looks like m, и like u, д like g, п like n), as on signs, menus, cards and captions; recognition only | `script-signs-and-rare-letters` | *(judgement)* |
| `script-capitals-and-punctuation` | grammar | Days, months, nationalities and languages in lower case; polite Вы capitalised in letters to one person; guillemets for quotes; a dash between two nouns where English has "is" | `script-cyrillic-overview` | Lopatin [I] |
| `script-typing-cyrillic` | grammar | The standard Russian keyboard and a phonetic layout, autocorrect, typing е for ё, and why romanised typing is accepted only as a bridge | `script-signs-and-rare-letters` | *(judgement)* |
| `script-loanwords-and-names` | vocabulary | Sound-first decoding of international words, city names, brands and menu items: the fastest early wins in reading; each entry carries its stress and a flag where the consonant before е stays hard | `script-letters-new-frequent` | *(judgement)* |

**Order and grouping.** Letters are grouped by **frequency** (from FrequencyWords counts:
о 11.3%, е 8.7%, а 7.9%, т 7.7%, н 6.5%, и 5.8%, с 4.9% … ф 0.1%, ъ under 0.05% of letters
[V computed]) and by **confusability with Latin**: first the six that match
(`script-letters-familiar`), then the six false friends (`script-letters-false-friends`), then
new shapes in frequency order. The vowel-letter pairs come before the rarer letters because they
carry the hard and soft distinction. Every group is **sound first**: the learner hears the sound
in a real word from the feed, then sees the letter, then reads a known loanword with it.
A learner can read most words aloud after the first four groups *(judgement)*.

**Feed cards.** Each group is a short card in the feed (a letter, a sound, a mnemonic, a real
word from a clip), and the Learn path holds the practice. Tap-to-hear works on every Cyrillic
word everywhere.

**Reading aids and when they fade** *(judgement; tied to mastery as in the mastery model)*:

| Aid | Shown | Fades when | Always available |
|---|---|---|---|
| **Romanisation** under words | First two letter groups only, and only on words with an unlearnt letter | Each letter group is mastered (about 90% recent accuracy on its letters); the romanisation disappears letter by letter | Tap a word for its romanisation until A2 is reached |
| **Stress marks** (acute accent on the stressed vowel) | Every learner-facing word at A1, on captions too | Per word, when the word is mastered; globally reduced at A2 to new and unstable words, off at B1 except for new words | Tap a word for its stress at every level |
| **ё printed as ё** | Always in learner text | Never fades in learner text; authentic text writes е, and from A2 the reader marks ambiguous е/ё words on tap | Tap |
| **Slowed audio** | Optional on every caption line | Never forced | Yes |

**Finger tracing versus recognition** *(judgement)*:
- **Traced:** every lowercase and uppercase print letter of groups 1–5, with priority on the
  false friends (`script-letters-false-friends`) and the confusable pairs (И/Й, Ш/Щ, Ц/Щ, Ь/Ъ,
  Б/Ь). Tracing is a memory aid; it is never scored for neatness, only for stroke order and
  direction within tolerance.
- **Recognition only:** italic print and handwriting (`script-italic-and-handwritten-forms`,
  `cursive-handwriting-recognition`), and Ъ beyond one tracing pass. Russian handwriting is
  cursive; production of cursive is out of scope for a phone app.
- **Typing** (`script-typing-cyrillic`) is the production skill from the first week; romanised
  input is accepted only for the first two groups, with the Cyrillic shown back.

**Category of script concepts** *(judgement; to harmonise)*: script concepts are filed as
`grammar` (orthography, as `noun-capitalisation` is in `de.md`), so that script mastery counts
for level-up: it is scored by taps and typing, which are reliable, unlike speech scoring (the
reason D8 excludes pronunciation). The sound side of each letter lives in the pronunciation
concepts. The Korean map (`ko.md`) files its script track under `pronunciation`; the non-Latin
maps should use one convention (see judgement call 11).


### A2: Waystage

Can-dos: `cando.a2.*` (`can-do.md` §1, A2).

**Concepts (53)**
- Grammar (30): `aspect-pairs-intro`, `perfective-future`, `genitive-uses`, `genitive-plural`, `dative-case`, `instrumental-case`, `accusative-animate`, `prepositional-full`, `pronouns-all-cases`, `adjective-endings-common-cases`, `reflexive-sya-verbs`, `motion-verbs-uni-multi`, `po-motion-verbs`, `full-imperative`, `consonant-alternations`, `comparatives`, `short-adjective-chunks`, `time-expressions`, `dates-and-ordinals`, `svoy-reflexive-possessive`, `basic-subordination`, `impersonal-states`, `cursive-handwriting-recognition`, `indeclinable-and-plural-only-nouns`, `sebya-sam-drug-druga`, `quantifiers-ves-kazhdyy`, `location-direction-source`, `spatial-prepositions`, `duration-and-frequency`, `adverbs-from-adjectives`.
- Vocabulary (10): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `everyday-diminutives`, `confusable-verb-sets`.
- Pronunciation (3): `consonant-clusters`, `spelling-pronunciation-exceptions`, `intonation-constructions`.
- Phrasing (6): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`, `telling-what-you-did`.
- Register (4): `polite-requests`, `informal-messages`, `names-and-patronymics`, `addressing-strangers`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `aspect-pairs-intro` | grammar | Process, repetition and "did you ever" with the imperfective; one completed result with the perfective; verbs learnt in pairs from now on | `past-tense-by-gender`, `common-verbs` | RG80 [I]; A2 is *(judgement)*, later than the TRKI Elementary standard, which as I know it starts aspect at A1 [I] (judgement call 12) |
| `perfective-future` | grammar | The perfective present form as a future of one result; буду plus imperfective infinitive for process and plans | `aspect-pairs-intro` | RG80 [I]; A2 is *(judgement)*, later than TRKI Elementary [I] (judgement call 12) |
| `genitive-uses` | grammar | Possession and "of" after a noun; из, от, с, до, после, без, для and у with the genitive | `genitive-after-net-and-u` | TRKI A2 [I] |
| `genitive-plural` | grammar | -ов/-ев, the zero ending with inserted vowels, -ей; after много, мало, несколько, сколько and numbers from 5 | `genitive-uses`, `numbers-with-nouns` | ZAL [I]; TRKI A2 [I] |
| `dative-case` | grammar | Indirect objects, к plus dative for going to a person, по plus dative (by phone, along the street), age with the dative | `nravitsya-construction`, `want-can-need` | TRKI A2 [I] |
| `instrumental-case` | grammar | с for "with", roles after работать, быть and стать, transport without a preposition, заниматься with sport and work | `accusative-objects` | A2 is *(judgement)*; TRKI Elementary already has с + instrumental for "with someone" [I] (judgement call 12) |
| `accusative-animate` | grammar | Animate masculine nouns and all animate plurals take genitive forms in the accusative | `accusative-objects`, `genitive-uses` | RG80 [I] |
| `prepositional-full` | grammar | Plural -ах/-ях, the -ии ending, о plus prepositional for "about" | `prepositional-location` | TRKI A2 [I] |
| `pronouns-all-cases` | grammar | The full case forms of the personal pronouns and the н- forms after prepositions | `dative-case`, `instrumental-case` | TRKI A2 [I] |
| `adjective-endings-common-cases` | grammar | Adjectives and possessives in the accusative and prepositional, before the full table at B1 | `adjective-agreement-nominative`, `accusative-animate`, `prepositional-full` | split *(judgement)* |
| `reflexive-sya-verbs` | grammar | Reflexive and reciprocal -ся/-сь; verbs that only exist with -ся (fear, laugh, smile) and pairs where -ся changes the meaning (study/teach, meet/meet with) | `present-tense-conjugations` | RG80 [I] |
| `motion-verbs-uni-multi` | grammar | идти/ходить, ехать/ездить and a few more pairs: one trip in progress versus habits and round trips in the past | `verbs-of-going-basic`, `aspect-pairs-intro` | A2 is *(judgement)*, later than TRKI Elementary [I] (judgement call 12) |
| `po-motion-verbs` | grammar | Perfective motion verbs with по- for setting off and for plans; the "let's go" forms | `motion-verbs-uni-multi` | TRKI A2 [I] |
| `full-imperative` | grammar | -й, -и, -ь forms; давай and давайте plus perfective for "let's" | `imperative-chunks`, `aspect-pairs-intro` | RG80 [I] |
| `consonant-alternations` | grammar | Alternations in the first person or throughout (с–ш, д–ж, б–бл), and -овать verbs with -у- in the present | `present-tense-conjugations` | ZAL [I] |
| `comparatives` | grammar | -ее, the frequent irregular comparatives, чем, and самый | `adjective-agreement-nominative` | TRKI A2 [I] |
| `short-adjective-chunks` | grammar | рад, должен, готов, занят, прав, нужен, согласен agreeing with the subject; нужен agrees with the thing needed while the person is in the dative (like нравится), in contrast with надо/нужно + infinitive | `adjective-agreement-nominative` | TRKI A2 [I] |
| `time-expressions` | grammar | в with the accusative for days and clock times, в with the prepositional for months, через and назад, parts of the day as adverbs | `numbers-with-nouns`, `prepositional-full`, `genitive-uses` | TRKI A2 [I] |
| `dates-and-ordinals` | grammar | Ordinal numbers, dates with the genitive month, years with в and the prepositional | `genitive-uses`, `adjective-agreement-nominative` | TRKI A2 [I] |
| `svoy-reflexive-possessive` | grammar | The reflexive possessive for something the subject owns, and the meaning change when его is used instead | `possessives-moy-tvoy` | RG80 [I] |
| `basic-subordination` | grammar | Clauses with что, потому что, если, когда, где, and the comma before them | `conjunctions-i-a-no` | Lopatin [I] |
| `impersonal-states` | grammar | The dative with adverbs in -о for feelings and conditions (cold, bored, fun), можно and нельзя | `dative-case` | RG80 [I] |
| `cursive-handwriting-recognition` | grammar | Reading handwritten notes, cards and signs in Russian cursive, where several letters change shape and joins hide letter boundaries; recognition only | `script-italic-and-handwritten-forms` | *(judgement)* |
| `indeclinable-and-plural-only-nouns` | grammar | Loans in -о, -е, -и, -у that never change (coffee, metro, taxi) and their gender (кофе masculine, most things neuter, people and animals by sense); nouns that exist only in the plural (money, clock, trousers, glasses) and how they are counted | `noun-gender-by-ending`, `nominative-plural` | RG80 [I]; ZAL [I] |
| `sebya-sam-drug-druga` | grammar | The reflexive pronoun себя (no nominative; points back to the subject), emphatic сам for "oneself, by oneself", and reciprocal друг друга with the preposition placed inside it; which -ся verbs already carry these meanings | `pronouns-all-cases`, `reflexive-sya-verbs` | RG80 [I] |
| `quantifiers-ves-kazhdyy` | grammar | весь, вся, всё, все agreeing for "all, the whole"; всё and все as pronouns (ё tells them apart); каждый, любой, другой; несколько, много and мало with the genitive | `adjective-endings-common-cases`, `genitive-plural` | RG80 [I]; TRKI A2 [I] |
| `location-direction-source` | grammar | The three-way system где, куда, откуда: в with the prepositional, accusative and из with the genitive; на, на and с; у, к and от for people; здесь, сюда, отсюда, там, туда, оттуда, дома and домой | `prepositional-location`, `accusative-objects`, `genitive-uses`, `dative-case` | TRKI A2 [I]; RG80 [I] |
| `spatial-prepositions` | grammar | над, под, перед, за, между and рядом с with the instrumental for position; под and за with the accusative for motion; около, напротив, вокруг and мимо with the genitive | `instrumental-case`, `location-direction-source` | RG80 [I] |
| `duration-and-frequency` | grammar | The bare accusative for how long (imperfective), за with the accusative for time taken to finish (perfective), на with the accusative for intended duration, каждый and раз в for frequency, по with the dative plural for regular days, уже and ещё with and without negation | `time-expressions`, `aspect-pairs-intro` | RG80 [I]; TRKI A2 [I] |
| `adverbs-from-adjectives` | grammar | Manner and degree adverbs from adjectives: -о or -е (the same form as the neuter short adjective), по- with -ски from adjectives in -ский (the language adverbs), and the frequent irregular adverbs; adverb versus long adjective after a verb; manner adverbs in -о/-е usually stand before the verb they modify, the по-…-ски language adverbs after a verb of speaking | `adjective-agreement-nominative` | RG80 [I]; added in the STANDARD.md migration (domain g-adverbs) *(judgement)* |
| `shopping-money-vocab` | vocabulary | Shops, quantities, packaging, prices, card payment and receipts | `everyday-transactions`, `genitive-plural` | CEFR |
| `travel-transport-vocab` | vocabulary | Tickets, metro, trains, buses and taxis, stops and transfers, and announcements | `motion-verbs-uni-multi`, `instrumental-case` | CEFR |
| `health-vocab` | vocabulary | Illness, symptoms with у меня болит, doctors, the pharmacy | `body-vocab`, `impersonal-states` | CEFR |
| `daily-routine-vocab` | vocabulary | The day's routine, with its many -ся verbs and aspect pairs | `reflexive-sya-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Hobbies and sport with заниматься and играть в, going out | `instrumental-case` | CEFR |
| `describing-people` | vocabulary | Appearance and character, у неё plus a feature | `adjective-endings-common-cases` | CEFR |
| `feelings-vocab` | vocabulary | Feelings and moods, many said with the dative and an adverb | `impersonal-states` | CEFR |
| `nature-and-animals-vocab` | vocabulary | Landscape, plants, animals and the seasons' weather | `nominative-plural` | CEFR |
| `everyday-diminutives` | vocabulary | The small and friendly forms heard all day in shops and families (a minute, tea, a bag), what they signal, and that they are not baby talk | `noun-gender-by-ending` | RG80 word formation [I]; frequency-first *(judgement)* |
| `confusable-verb-sets` | vocabulary | Sets learners confuse, each with its government: учить, учиться, изучать, заниматься (study); знать, уметь, мочь (know, can); говорить, сказать, разговаривать (say, talk); спрашивать and просить (ask) | `common-verbs`, `reflexive-sya-verbs` | TRKI A2 [I]; contrast notes |
| `consonant-clusters` | pronunciation | Long initial and final clusters said without inserted vowels; silent letters in a few frequent clusters | `devoicing-and-assimilation` | Avanesov [I] |
| `spelling-pronunciation-exceptions` | pronunciation | г said as в in -ого/-его and сегодня; что and the -чн- words (конечно and a short list) with ш; -тся/-ться as one long ц; сч, зч, жч as long щ; silent letters in -лнц-, -рдц-, -вств-, -стн-; long consonants at prefix joins and in double letters; loanwords with a hard consonant before е | `vowel-reduction` | Avanesov [I] |
| `intonation-constructions` | pronunciation | Statement fall (IK-1), question-word fall (IK-2), yes/no rise (IK-3) and the "and what about…?" rise (IK-4) | `question-intonation` | Bryzgunova [I] |
| `everyday-connectors` | phrasing | и, а, но, потому что, поэтому, тоже, ещё and потом to join simple sentences | `basic-subordination` | CEFR |
| `invitations-and-arrangements` | phrasing | Inviting with давай, accepting, declining with a reason, suggesting a time and place | `full-imperative`, `perfective-future`, `time-expressions` | CEFR |
| `online-transactions` | phrasing | Booking, ordering delivery and taxis in apps, and reading the confirmation messages | `simple-online-posts`, `everyday-transactions` | CEFR |
| `relaying-the-main-point` | phrasing | Passing on the main point of a short notice, message or announcement with что-clauses | `relaying-simple-information`, `basic-subordination` | CEFR |
| `group-task-language` | phrasing | Asking what others think, suggesting with давай(те), agreeing and dividing a simple task | `full-imperative`, `questions-and-question-words` | CEFR |
| `telling-what-you-did` | phrasing | A short series of past events about a weekend, a trip or work, choosing aspect for each event | `aspect-pairs-intro`, `motion-verbs-uni-multi`, `everyday-connectors` | CEFR; TRKI A2 [I] |
| `polite-requests` | register | Requests softened with можно, не могли бы вы and пожалуйста; imperative plus пожалуйста as normal politeness | `full-imperative`, `ty-vs-vy` | CEFR |
| `informal-messages` | register | Chats with friends: ты, short forms, emoji conventions, common abbreviations and the spoken forms now used in writing | `ty-vs-vy`, `simple-online-posts` | CEFR |
| `names-and-patronymics` | register | Full first names, everyday short forms and affectionate forms; first name plus patronymic as the respectful address with вы; surnames that change for women | `ty-vs-vy`, `everyday-diminutives` | RG80 [I]; [I] |
| `addressing-strangers` | register | Getting attention with извините or будьте добры; the everyday address words for strangers (young woman, young man, man, woman) and how polite each sounds by age and region; dated or marked titles for recognition; the clipped colloquial vocative of first names | `ty-vs-vy`, `greetings-politeness` | [I]; *(judgement)* |

**Placement.** A2 is the aspect and case band: aspect pairs and both futures, the genitive
plural, the dative, the instrumental, the animate accusative and the unidirectional and
multidirectional motion verbs. Adjective endings are split *(judgement)*: the common cases at
A2, the full table at B1. `cursive-handwriting-recognition` is A2 and recognition only:
handwriting matters for cards, notes and signs, but learners type. `names-and-patronymics` is
A2 because forms of address change with every relationship and are heard constantly.
`everyday-diminutives` is frequency-first: these forms are everywhere in speech.

### B1: Threshold

Can-dos: `cando.b1.*` (`can-do.md` §1, B1).

**Concepts (46)**
- Grammar (22): `aspect-in-context`, `prefixed-motion-verbs`, `full-noun-declension`, `adjective-declension-full`, `relative-kotoryy`, `conditional-by`, `chtoby-clauses`, `reported-speech`, `short-form-adjectives`, `numerals-in-cases`, `indefinite-pronouns`, `negative-pronouns`, `verb-government`, `sya-passive`, `time-and-concession-clauses`, `genitive-of-negation-and-partitive`, `placing-and-position-verbs`, `word-order-information`, `pust-and-optative`, `modal-words-certainty`, `superlative-and-equality`, `correlative-conjunctions`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `false-friends`, `prefix-verb-families`, `culture-bound-realia`.
- Pronunciation (3): `rhythm-and-reduction`, `fast-speech-forms`, `prepositions-and-clitics-in-speech`.
- Phrasing (12): `discourse-particles`, `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (2): `formal-register`, `spoken-vs-written-russian`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `aspect-in-context` | grammar | Aspect in infinitives after начать, кончить, надо and нельзя; imperfective for repeated actions and in negative advice | `aspect-pairs-intro`, `full-imperative` | RG80 [I]; TRKI B1 [I] |
| `prefixed-motion-verbs` | grammar | при-, у-, в-, вы-, пере-, под-, от-, до-, за-, об- with motion verbs and the prepositions they take | `po-motion-verbs` | TRKI B1 [I] |
| `full-noun-declension` | grammar | All six cases in both numbers, -ия and -ие nouns, -мя neuters, nouns with fleeting vowels and stress shifts | `genitive-plural`, `dative-case`, `instrumental-case`, `prepositional-full` | ZAL [I] |
| `adjective-declension-full` | grammar | Hard, soft and mixed adjective tables in all cases, and possessives and demonstratives with them | `adjective-endings-common-cases`, `full-noun-declension` | RG80 [I] |
| `relative-kotoryy` | grammar | который takes gender and number from its noun and case from its own clause; кто and что after тот and всё | `adjective-declension-full` | TRKI B1 [I] |
| `conditional-by` | grammar | Real если-conditions versus unreal ones with бы and the past form; polite wishes with бы | `past-tense-by-gender` | RG80 [I] |
| `chtoby-clauses` | grammar | Purpose with чтобы plus infinitive; wishes and requests about others with чтобы plus past form | `conditional-by`, `basic-subordination` | RG80 [I] |
| `reported-speech` | grammar | Tense kept from the original; ли for yes/no questions; что for statements, чтобы for requests | `basic-subordination` | TRKI B1 [I] |
| `short-form-adjectives` | grammar | Short forms as predicates, stress shifts, and meaning differences between short and long forms | `short-adjective-chunks`, `adjective-declension-full` | RG80 [I] |
| `numerals-in-cases` | grammar | Numbers with nouns in oblique cases, collective numbers for groups of people, оба/обе | `full-noun-declension`, `numbers-with-nouns` | RG80 [I] |
| `indefinite-pronouns` | grammar | Someone specific versus anyone at all, and кое- for "I know but won't say" | `questions-and-question-words` | RG80 [I] |
| `negative-pronouns` | grammar | никто, ничего, нигде with не; некого, нечего, негде with an infinitive for "there is nobody to …" | `negation-ne-and-net`, `indefinite-pronouns` | RG80 [I] |
| `verb-government` | grammar | Frequent verbs with fixed cases and prepositions (fear, help, be interested in, wait for, depend on), learnt as units | `full-noun-declension` | TRKI B1 [I] |
| `sya-passive` | grammar | Imperfective -ся verbs for processes without an agent, common in notices and news | `reflexive-sya-verbs` | RG80 [I] |
| `time-and-concession-clauses` | grammar | пока, пока не, как только, после того как, перед тем как; хотя and несмотря на то что | `basic-subordination`, `aspect-in-context` | TRKI B1 [I] |
| `genitive-of-negation-and-partitive` | grammar | Genitive after negated verbs (fading in speech), the partitive for "some" with food and drink | `genitive-uses` | RG80 [I] |
| `placing-and-position-verbs` | grammar | класть/положить, ставить/поставить, вешать/повесить versus лежать, стоять, висеть, with accusative versus prepositional | `aspect-pairs-intro`, `prepositional-full` | TRKI B1 [I] |
| `word-order-information` | grammar | Free word order: what is new goes last, the topic first; neutral order and its spoken variants | `basic-subordination` | RG80 [I] |
| `pust-and-optative` | grammar | Third-person commands and permission with пусть or пускай plus a present or perfective-future form; wishes with хоть бы, если бы and только бы; set toasts and greetings built on пусть, for recognition | `full-imperative`, `conditional-by` | RG80 [I] |
| `modal-words-certainty` | grammar | конечно, наверное, кажется, может быть, должно быть, вряд ли, видимо, по-моему: how sure the speaker is or whose view it is, and the commas that set them off | `want-can-need`, `basic-subordination` | RG80 [I]; Lopatin [I] |
| `superlative-and-equality` | grammar | такой же… как and так же… как for equality; the comparative with a genitive instead of чем; на with the accusative for the difference; всё and как можно with a comparative; the bookish superlative in -ейший/-айший and наи- for recognition | `comparatives`, `adjective-declension-full` | RG80 [I] |
| `correlative-conjunctions` | grammar | или… или, либо… либо, ни… ни (with не on the verb), не только… но и, как… так и, то… то, and зато for "but on the other hand" | `everyday-connectors`, `negative-pronouns` | RG80 [I] |
| `work-and-study-vocab` | vocabulary | Jobs, workplaces, applications, schools and universities, exams and grades | `jobs-vocab` | CEFR |
| `technology-internet-vocab` | vocabulary | Devices, apps, messengers and online services, with the English loans, their Russian gender and a flag where the consonant before е stays hard | `everyday-vocab` | CEFR |
| `housing-vocab` | vocabulary | Renting, flats, buildings, utilities and neighbours | `home-vocab` | CEFR |
| `everyday-admin-vocab` | vocabulary | Documents, registration, banks, forms and official letters | `everyday-vocab` | CEFR |
| `false-friends` | vocabulary | Words that look like words in the learner's language but differ in meaning, keyed by native language | `everyday-vocab` | CEFR; contrast notes |
| `prefix-verb-families` | vocabulary | The recurring meanings of verb prefixes across families, to guess new verbs and their aspect partners | `aspect-pairs-intro`, `prefixed-motion-verbs` | RG80 word formation [I] |
| `culture-bound-realia` | vocabulary | The separate word for each in-law (the husband's and the wife's parents and siblings), holidays and their customs, dacha and banya life, everyday realia of the Soviet and post-Soviet period, and religious calendar words, across the Russian-speaking world | `family-vocab`, `food-drink-vocab` | RG80 [I]; *(judgement)* |
| `rhythm-and-reduction` | pronunciation | Stress-timed rhythm, clitics leaning on the next word, strong reduction far from the stress | `vowel-reduction`, `intonation-constructions` | Avanesov [I] |
| `fast-speech-forms` | pronunciation | Recognising the heavily reduced forms of fast speech (says, now, hello, the shortened patronymics); recognition only | `rhythm-and-reduction`, `everyday-spoken-forms` | Avanesov [I]; *(judgement)* |
| `prepositions-and-clitics-in-speech` | pronunciation | Prepositions and не are said as one word with what follows: voicing assimilation across the join (в, с, к), the extra -о (во, со, ко) before some clusters, and stress moving onto a preposition or не in set pairs | `rhythm-and-reduction`, `devoicing-and-assimilation` | Avanesov [I]; ZAL [I] |
| `discourse-particles` | phrasing | же, ведь, вот, ну, -то, ли, разве: where they sit and the attitude each adds | `short-reactions`, `word-order-information` | RG80 [I] |
| `spoken-fillers` | phrasing | Hesitation sounds and fillers that buy time and soften (short for "like", "so to say", "in short") | `short-reactions` | CEFR |
| `idioms` | phrasing | High-frequency idioms from everyday conversation, taught as units with their register | `everyday-vocab` | CEFR |
| `sequencing-a-story` | phrasing | Telling a story or film plot in order, with aspect carrying the sequence | `aspect-in-context`, `time-and-concession-clauses` | CEFR |
| `expressing-opinion` | phrasing | Giving and asking for opinions with brief reasons | `basic-subordination` | CEFR |
| `cause-and-consequence` | phrasing | Reasons and results with потому что, так как, поэтому and из-за versus благодаря | `basic-subordination`, `time-and-concession-clauses` | CEFR |
| `complaints-and-problems` | phrasing | Explaining a problem, complaining politely and asking for a solution | `conditional-by`, `polite-requests` | CEFR |
| `hopes-plans-ambitions` | phrasing | Hopes, plans and wishes with хочу, чтобы, собираюсь and мечтаю | `chtoby-clauses`, `perfective-future` | CEFR |
| `online-comments-and-replies` | phrasing | Commenting and replying online, asking for clarification | `expressing-opinion` | CEFR |
| `summarising-a-short-text` | phrasing | Passing on the information in a short, clear text on a familiar subject | `relaying-the-main-point`, `reported-speech` | CEFR |
| `checking-understanding` | phrasing | Repeating back, asking for repetition and confirming details | `reported-speech` | CEFR |
| `informal-go-between` | phrasing | Relaying the main sense of what one person says to another in everyday situations | `relaying-the-main-point`, `ty-vs-vy` | CEFR |
| `formal-register` | register | Formal emails and letters: address by name and patronymic, Вы capitalised, set openings and closings | `ty-vs-vy`, `names-and-patronymics` | CEFR; TRKI B1 [I] |
| `spoken-vs-written-russian` | register | What changes between speech and writing: reduced forms, ellipsis, particles and word order in speech; participles and long sentences in writing | `everyday-spoken-forms`, `word-order-information` | RG80 [I] |

**Placement.** B1 completes the case system (`full-noun-declension`,
`adjective-declension-full`), adds prefixed motion verbs, the conditional and чтобы, and
relative clauses with который. `discourse-particles` is its own phrasing concept, as German
modal particles are in `de.md`, because these particles carry attitude in most spoken turns.
`fast-speech-forms` is recognition only *(judgement)*.

### B2: Vantage

Can-dos: `cando.b2.*` (`can-do.md` §1, B2).

**Concepts (36)**
- Grammar (14): `active-participles`, `passive-participles`, `verbal-adverbs`, `three-passives`, `aspect-nuances`, `impersonal-infinitive-sentences`, `complex-conjunctions`, `numerals-full`, `verbal-prefix-meanings`, `formal-prepositions`, `emphatic-word-order`, `reporting-in-the-news`, `participle-or-kotoryy`, `verbal-nouns-nominalisation`.
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `acronyms-and-stump-compounds`.
- Pronunciation (2): `stress-patterns-in-paradigms`, `contrastive-stress-intonation`.
- Phrasing (10): `argument-connectors`, `concession-and-opposition`, `facilitating-a-discussion`, `hedging-and-nuance`, `online-collaboration`, `polite-disagreement`, `reformulating`, `relaying-detailed-arguments`, `structuring-an-argument`, `verb-noun-collocations`.
- Register (3): `professional-writing-register`, `everyday-colloquial-russian`, `imperative-politeness-by-aspect`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `active-participles` | grammar | -ущий/-ющий, -ащий/-ящий and -вший/-ший forms as compact relative clauses in news and writing; recognised first, then used | `relative-kotoryy`, `aspect-in-context` | RG80 [I] |
| `passive-participles` | grammar | -емый/-имый and -нный/-тый forms, and short passive participles for results on signs and in news | `active-participles`, `short-form-adjectives` | RG80 [I] |
| `verbal-adverbs` | grammar | Imperfective -я/-а for simultaneous actions; perfective -в/-вши/-ши, and -я on some prefixed verbs (the "having come/entered" type), for prior actions; the same-subject rule | `aspect-in-context` | RG80 [I] |
| `three-passives` | grammar | -ся verbs, short participles and the subjectless third-person plural, and when each is natural | `sya-passive`, `passive-participles` | RG80 [I] |
| `aspect-nuances` | grammar | The general-factual imperfective, the annulled result, and aspect with modal words | `aspect-in-context` | RG80 [I] |
| `impersonal-infinitive-sentences` | grammar | Dative plus infinitive for "what am I to do", не plus infinitive for impossibility, impersonal verbs of state and accident | `impersonal-states`, `aspect-in-context` | RG80 [I] |
| `complex-conjunctions` | grammar | в связи с тем что, благодаря тому что, так как, поскольку, в то время как and their register | `time-and-concession-clauses` | TRKI B2 [I] |
| `numerals-full` | grammar | Full declension of compound numbers, полтора, approximation by inversion, and how numbers are read in news | `numerals-in-cases` | ZAL [I] |
| `verbal-prefix-meanings` | grammar | за-, раз-, до-, пере-, недо-, при-, вы- with -ся and their aspectual and lexical meanings | `prefix-verb-families` | RG80 [I] |
| `formal-prepositions` | grammar | в течение, вследствие, в целях, согласно, по мере, в отличие от | `verb-government` | TRKI B2 [I] |
| `emphatic-word-order` | grammar | Moving words for contrast and emphasis, working with intonation | `word-order-information` | RG80 [I] |
| `reporting-in-the-news` | grammar | по словам, как сообщает, якобы and other ways the press marks a claim as someone else's | `reported-speech` | TRKI B2 [I] |
| `participle-or-kotoryy` | grammar | Choosing a participle phrase or a который clause by register and sentence length | `active-participles` | *(judgement)* |
| `verbal-nouns-nominalisation` | grammar | Nouns from verbs in -ние, -тие, -ка and with no suffix; the verb's subject and object turned into genitives (the noun chains of news and official text); unpacking a chain into a clause | `full-noun-declension`, `verb-government` | RG80 [I] |
| `news-and-media-vocab` | vocabulary | Broadcast, press and online media vocabulary | `everyday-vocab` | CEFR |
| `society-politics-vocab` | vocabulary | Institutions, elections, law and social questions, in neutral wording | `news-and-media-vocab` | CEFR |
| `business-and-economy-vocab` | vocabulary | Companies, the labour market, finance and trade | `work-and-study-vocab` | CEFR |
| `science-environment-vocab` | vocabulary | Climate, energy, health research and technology in the news | `news-and-media-vocab` | CEFR |
| `arts-culture-vocab` | vocabulary | Literature, film, music, theatre and ballet, and reviews | `leisure-sports-vocab` | CEFR |
| `word-building` | vocabulary | Roots, prefixes and suffixes for understanding and forming new words | `prefix-verb-families` | CEFR; RG80 [I] |
| `acronyms-and-stump-compounds` | vocabulary | Initialisms read as letters or as words, their gender and whether they decline, and compounds built from clipped word beginnings, as used in news, institutions and the workplace | `news-and-media-vocab` | RG80 word formation [I] |
| `stress-patterns-in-paradigms` | pronunciation | The main mobile stress patterns in nouns, verbs and short adjectives, so new forms are stressed right | `mobile-word-stress`, `full-noun-declension` | ZAL [I] |
| `contrastive-stress-intonation` | pronunciation | Moving the main stress and pitch for contrast and correction | `intonation-constructions` | Bryzgunova [I] |
| `argument-connectors` | phrasing | Connectors for adding, contrasting, conceding and concluding | `complex-conjunctions` | CEFR |
| `concession-and-opposition` | phrasing | Conceding a point and setting out the opposite | `time-and-concession-clauses` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting reactions, building on others' ideas and keeping a discussion moving | `checking-understanding` | CEFR |
| `hedging-and-nuance` | phrasing | Softening claims with бы, modal words and particles | `conditional-by`, `discourse-particles` | CEFR |
| `online-collaboration` | phrasing | Linking contributions in online group work, handling disagreements | `online-comments-and-replies` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing directly but politely; direct disagreement is often normal and not rude among equals | `expressing-opinion`, `conditional-by` | CEFR; [I] |
| `reformulating` | phrasing | Saying it another way, clarifying and correcting yourself | `checking-understanding` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on detailed information and arguments from complex texts | `reporting-in-the-news`, `summarising-a-short-text` | CEFR |
| `structuring-an-argument` | phrasing | Introducing, developing and concluding an argument | `argument-connectors` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs, including the light-verb phrases of formal Russian | `verb-government` | CEFR |
| `professional-writing-register` | register | Work emails, reports and applications: neutral tone and expected formulas | `formal-register` | CEFR |
| `everyday-colloquial-russian` | register | The colloquial layer of films and conversation: everyday slang, softened swearing substitutes, tag words and casual syntax | `spoken-vs-written-russian`, `fast-speech-forms` | RG80 [I] |
| `imperative-politeness-by-aspect` | register | Why an imperfective imperative can be an invitation or rude depending on context, and the perfective a polite request or a sharp order | `full-imperative`, `aspect-nuances` | RG80 [I] |

**Placement.** B2 is the written-Russian band: participles, verbal adverbs and the three
passives, which the news uses constantly but natives rarely produce in conversation. They are
taught for reading first and for writing at C1 *(judgement, frequency first)*.
`imperative-politeness-by-aspect` is a Russian-specific register id: aspect in commands changes
how polite they sound.

### C1: Effective operational proficiency (Okiri's "fluent")

Can-dos: `cando.c1.*` (`can-do.md` §1, C1).

**Concepts (27)**
- Grammar (6): `participial-phrases-in-writing`, `colloquial-syntax`, `punctuation-complex-sentences`, `agreement-edge-cases`, `rare-government-and-doublets`, `aspect-stylistics`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `slang-and-youth-lexicon`.
- Pronunciation (2): `expressive-intonation`, `regional-pronunciation-recognition`.
- Phrasing (9): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `bureaucratic-style`, `mixed-speech-and-code-switching`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `participial-phrases-in-writing` | grammar | Long participle and verbal-adverb phrases in academic and journalistic prose, read and written with correct punctuation | `passive-participles`, `verbal-adverbs` | RG80 [I]; Lopatin [I] |
| `colloquial-syntax` | grammar | Ellipsis of verbs of motion and speech, nominative topics, and other features of relaxed speech, understood and used | `spoken-vs-written-russian`, `emphatic-word-order` | RG80 [I] |
| `punctuation-complex-sentences` | grammar | Commas with participle phrases, introductory words and subordinate clauses; dashes and colons | `relative-kotoryy`, `participial-phrases-in-writing` | Lopatin [I] |
| `agreement-edge-cases` | grammar | Agreement with numerals, quantity words and collective nouns, and masculine job titles used for women | `numerals-full` | RG80 [I] |
| `rare-government-and-doublets` | grammar | Verbs and nouns with unusual case government, and variant endings with a difference in register | `verb-government`, `full-noun-declension` | ZAL [I] |
| `aspect-stylistics` | grammar | The historic present, the imperfective of vivid narration and the perfective future of habitual action | `aspect-nuances` | RG80 [I] |
| `academic-lexicon` | vocabulary | General academic vocabulary of reports, essays and lectures, many of Church Slavonic and international origin | `word-building` | CEFR |
| `proverbs-and-references` | vocabulary | Proverbs and the quotations from films, cartoons and literature that people allude to | `idioms` | CEFR |
| `synonym-precision` | vocabulary | Near-synonyms and their differences in meaning, register and collocation | `word-building` | CEFR |
| `slang-and-youth-lexicon` | vocabulary | Current informal words from vlogs, music and chats, with their age, region and how long they are likely to last | `everyday-colloquial-russian` | [I] |
| `expressive-intonation` | pronunciation | Intonation for surprise, irony, impatience and emphasis (IK-5 to IK-7) | `contrastive-stress-intonation` | Bryzgunova [I] |
| `regional-pronunciation-recognition` | pronunciation | Northern full о, southern fricative г and the standard as spoken in different countries, followed without effort | `rhythm-and-reduction` | Avanesov [I] |
| `debate-and-persuasion` | phrasing | Arguing a case at length, anticipating objections and persuading | `structuring-an-argument`, `polite-disagreement` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining cultural references to people who do not share them | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Natural use of idioms, particles and fixed expressions without visible searching | `idioms`, `discourse-particles` | CEFR |
| `irony-and-understatement` | phrasing | Recognising and using irony, understatement and the deadpan humour common in Russian speech | `expressive-intonation` | CEFR; [I] |
| `steering-a-discussion` | phrasing | Guiding a group with open questions, summarising and weighing viewpoints | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a vivid story or anekdot with timing and the historic present | `sequencing-a-story`, `aspect-stylistics` | CEFR |
| `synthesis-of-sources` | phrasing | Combining several sources into one account, attributing each claim | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Puns, wordplay on aspect and prefixes, and the main comedy styles | `idioms`, `word-building` | CEFR |
| `written-cohesion` | phrasing | Linking a long text with reference words, connectors and word order | `argument-connectors`, `punctuation-complex-sentences` | CEFR |
| `register-switching` | register | Moving smoothly between formal, neutral and colloquial Russian | `formal-register`, `everyday-colloquial-russian` | CEFR |
| `online-tone-and-register` | register | Adapting tone to platform, audience and ты or вы norms online | `informal-messages`, `formal-register` | CEFR |
| `strong-language-awareness` | register | Recognising mat and other strong language, how strong each word is and where it is never acceptable; recognition only | `slang-and-youth-lexicon` | CEFR; [I] |
| `literary-and-journalistic-register` | register | The conventions of literary prose and of quality journalism | `participial-phrases-in-writing` | CEFR |
| `bureaucratic-style` | register | Reading official letters, contracts and notices with their noun chains and set phrases, and explaining them in plain Russian | `professional-writing-register`, `participial-phrases-in-writing` | RG80 [I] |
| `mixed-speech-and-code-switching` | register | Recognising Russian mixed with Ukrainian or Belarusian (surzhyk, trasianka), the English-heavy jargon of IT and marketing, and heritage speakers' Russian, described neutrally and never as errors to mock; recognition only | `slang-and-youth-lexicon`, `regional-pronunciation-recognition` | [I]; *(judgement)* |

**Placement.** C1 adds the written styles (participial phrases with their punctuation, the
bureaucratic style) and their spoken opposite (`colloquial-syntax`, slang, strong language for
recognition). `regional-pronunciation-recognition` makes regional and national pronunciation a
listening target at C1, a level below the shared `regional-accents` *(judgement)*.

### C2: Mastery

Can-dos: `cando.c2.*` (`can-do.md` §1, C2).

**Concepts (17)**
- Grammar (3): `older-and-church-slavonic-forms`, `stylistic-word-order`, `orthography-and-norm-variants`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

| Id | Category | What it covers | Prerequisites | Source |
|---|---|---|---|---|
| `older-and-church-slavonic-forms` | grammar | Recognising older forms in literature, religious and fixed expressions, and the pre-1918 spelling in old books and retro branding; recognition only | `participial-phrases-in-writing` | Lopatin [I] |
| `stylistic-word-order` | grammar | Marked orders for rhythm and emphasis across long sentences | `emphatic-word-order`, `aspect-stylistics` | RG80 [I] |
| `orthography-and-norm-variants` | grammar | Norms and disputed points of spelling and stress, ё in careful text, and the dictionaries that settle them | `punctuation-complex-sentences` | Lopatin [I] |
| `connotation-and-nuance` | vocabulary | The connotations of near-synonyms, including historically loaded words | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Rare, literary and dated words met in literature and essays | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Full control of stress, rhythm and melody for fine distinctions | `expressive-intonation` | Bryzgunova [I] |
| `regional-accents` | pronunciation | Following regional and national varieties of Russian at natural speed | `regional-pronunciation-recognition` | CEFR |
| `allusion-and-wordplay` | phrasing | Understanding and making allusions and sophisticated wordplay | `wordplay-and-humour`, `proverbs-and-references` | CEFR |
| `building-consensus` | phrasing | Guiding discussion of complex topics towards agreement | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining how a text presents facts and arguments, including slant and irony | `synthesis-of-sources`, `irony-and-understatement` | CEFR |
| `fine-modification` | phrasing | Conveying finer shades of meaning with particles, modifiers and degree words | `hedging-and-nuance`, `discourse-particles` | CEFR |
| `genre-conventions` | phrasing | Structure and style of reports, reviews, essays and complex letters | `written-cohesion`, `professional-writing-register` | CEFR |
| `managing-online-friction` | phrasing | Anticipating and defusing misunderstandings and emotional reactions online | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring around a difficulty so smoothly that listeners hardly notice | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What regional, social, generational and national variation signals, presented without ranking speakers | `register-switching`, `regional-pronunciation-recognition` | CEFR |
| `institutional-and-diplomatic-register` | register | The register of institutions, diplomacy and formal public speech | `bureaucratic-style` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Russian-speaking and other communities: directness, smiling, hospitality, formality | `explaining-cultural-references` | CEFR |

**Placement.** C2 reuses all the shared C2 ids and adds older forms (literature, religious
texts, pre-1918 spelling in old books and retro branding), stylistic word order and the
disputed points of the spelling and stress norm.

---

## 3. Vocabulary targets per level

**Official per-level lists.** The TRKI lexical minimums (Zlatoust) are the reference [V exist,
via search, secondary sources]:

| Level | Source | Size | Status |
|---|---|---|---|
| A1 (Elementary, ТЭУ) | *Лексический минимум по русскому языку как иностранному. Элементарный уровень* | up to 780 units | [V, secondary source] |
| A2 (Basic, ТБУ) | Basic level lexical minimum | up to 1,300 units | [V, secondary source] |
| B1 (First, ТРКИ-1) | First level lexical minimum | about 2,300 units | [V, secondary source] |
| B2 (Second, ТРКИ-2) | Second level lexical minimum | about 5,100 units in one source | [V, one source] |
| C1 (Third, ТРКИ-3) | Third level | about 9,000 or 11,000 units | [V, sources disagree] |

**Okiri targets.** The same receptive targets as French (D5): about 1,000, 2,000, 3,000, 5,000,
8,000+ and 12,000+ cumulative lemmas for A1 to C2. The TRKI minimums are the core to teach
first, not the target. **These targets are planning numbers, not research findings.**

**Counting lemmas in Russian** *(judgement)*:
- **Aspect pairs** are two lemmas but one learning item: the pair is linked, and knowing one
  member with a known prefix pattern counts the other as recognisable, not known.
- **-ся verbs** are their own lemmas when the meaning differs, otherwise linked to the base.
- **Participles and verbal adverbs** count under their verb.
- **Diminutives** count under their base noun unless the meaning differs.
- The lemmatiser (pymorphy3, see the brief) must handle ё/е, stress-free text and colloquial
  spellings before counting.

**Frequency resources** (licences and the build order are in `docs/languages/ru.md` §2):
the Russian National Corpus and its spoken subcorpus [V site responds; terms not read];
OpenSubtitles-based lists such as FrequencyWords (MIT code, content CC BY-SA 4.0 per its README
[V 9 Dec 2026]; the primary ranking source in `frequency/ru.md`) [V list read]; the Sharoff, Umanskaya and Wilson *Frequency Dictionary of Russian* (Routledge,
2013; copyrighted, checking only) [V exists]; Lyashevskaya and Sharoff's frequency dictionary
from the RNC (2009) [V exists].

**Subtitles hide spoken forms.** In FrequencyWords (OpenSubtitles) the reduced spoken forms
rank far below their full forms: the clipped "now" at 6,935, the clipped hello at 5,290 and
the clipped "what" at 2,096, while привет is at 99 and хорошо at 41 [V computed]. Subtitle
writers normalise speech to standard spelling. The spoken ranking must therefore come from
transcripts that keep spoken forms (brief §2), not from subtitles alone.

---

## 4. Pronunciation inventory notes (for the pronunciation card)

A short summary; the full notes, with the IPA inventory read at source today, are `phonology/ru.md`.

**Vowels.** Five stressed vowel phonemes (i, e, a, o, u); ы is the variant of и after hard
consonants (a phoneme in the St Petersburg school), a close central unrounded vowel [I]
(`the-y-vowel`). **Reduction** (`vowel-reduction`) is the main listening and reading issue:
unstressed о and а merge, in two degrees (a-like just before the stress, schwa elsewhere);
before the stress, unstressed е and я move towards и after soft consonants and towards ы after
ж, ш, ц; unstressed endings have a weak schwa. Because
spelling ignores this, stress (`mobile-word-stress`) controls both listening and speaking.

**Consonants.**
- **Hard and soft pairs** (`hard-and-soft-consonants`): the central feature; the soft consonant
  is marked by the following vowel letter or ь.
- **Hushing sounds and ц** (`hushing-sounds`); **r** tapped or trilled (`rolled-r`).
- **Devoicing and assimilation** (`devoicing-and-assimilation`); clusters (`consonant-clusters`).
- **Spelling exceptions** in a few very frequent words (`spelling-pronunciation-exceptions`).

**Prosody.** Free, mobile stress (`mobile-word-stress`, `stress-patterns-in-paradigms`); the
intonation constructions (`question-intonation`, `intonation-constructions`,
`contrastive-stress-intonation`, `expressive-intonation`).

**What can be scored automatically** *(judgement; verify with the scorer and Azure)*:
- reliably: stress position, hard versus soft consonant in minimal pairs, ы versus и, presence
  of an inserted vowel in clusters, final devoicing;
- with care: vowel reduction (unstressed о said as о is a clear accent marker but rarely blocks
  understanding), the trill;
- not scored, feedback only: intonation construction choice, rhythm, regional variants (accepted).
- **Benchmark:** Azure pronunciation assessment lists `ru-RU` [V Azure AI Speech language support, learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support, "Pronunciation assessment" table, read 2026-12-09], so Russian is one of the few
  launch languages where the owner's MMS-based scorer can be checked against a commercial scorer
  on the same recordings (the scorer itself stays the MMS-based one, owner decision).

---

## 5. Contrast notes per native language

Notes on concepts, not new concepts. All are [I].

### English (en)

- `script-letters-false-friends`: the main reading trap; Р, Н, В, С, У and Х get read as Latin
  letters for weeks. Contrast drills and tracing.
- `zero-copula-and-eto`: English learners insert a "to be"; teach the dash and silence.
- `noun-gender-by-ending`, `full-noun-declension`: no gender or case in English nouns; chunks
  first, paradigms later, many short reviews.
- `aspect-pairs-intro`: English progressive versus simple does not map onto Russian aspect;
  teach result versus process, not tense.
- `motion-verbs-uni-multi`: "go" splits into four or more verbs; picture-based teaching.
- `vowel-reduction`, `mobile-word-stress`: English also reduces unstressed vowels (positive), but
  learners stress the wrong syllable; stress marks help.
- `hard-and-soft-consonants`: new as a phonemic contrast.
- `false-friends`: high yield (a Russian word that looks like "magazine" means shop, one like
  "accurate" means neat, one like "family" is a surname).

### Spanish (es)

- `rolled-r`: positive transfer. `vowel-reduction`: Spanish has five full vowels and no
  reduction, so learners read every о as о; strong listening focus.
- `noun-gender-by-ending`: two genders in Spanish, neuter new; gender often differs.
- `aspect-pairs-intro`: the preterite and imperfect contrast helps (positive) but does not
  match exactly (the perfective future has no Spanish counterpart).
- `ty-vs-vy`: tú and usted map well (positive); вы is also plural.
- `hard-and-soft-consonants`, `the-y-vowel`, `hushing-sounds`: new; Spanish ñ and ll give a
  first model of a soft consonant.

### Simplified Chinese (zh-Hans)

- `script-cyrillic-overview`: an alphabet maps letters to sounds, not syllables or meanings;
  pinyin knowledge helps with the familiar letters but creates false friends (pinyin x, q, c, zh
  values interfere with Cyrillic Х, Ц, Ч).
- `noun-gender-by-ending`, `full-noun-declension`, `past-tense-by-gender`: no inflection in
  Mandarin; the heaviest load. Chunks and spaced review.
- `aspect-pairs-intro`: Mandarin aspect particles give a useful idea of completed versus ongoing
  (partial positive transfer).
- `consonant-clusters`, `devoicing-and-assimilation`: Mandarin syllables have few final
  consonants, so learners insert vowels.
- `mobile-word-stress`, `question-intonation`: no lexical tone in Russian; pitch carries
  questions and emphasis, and learners may hear stress as tone.
- `zero-copula-and-eto`: Mandarin adjectives also take no copula (positive).

### Hindi (hi)

- `script-cyrillic-overview`: Devanagari readers know a sound-based script with consonant and
  vowel signs (positive); Cyrillic writes vowels as full letters.
- `hard-and-soft-consonants`: Hindi has aspiration and retroflex contrasts but not
  palatalisation; Russian т and д are dental, which Hindi has (positive).
- `full-noun-declension`: Hindi postpositions and oblique case give a bridge to case (positive),
  but Russian marks case by endings with six cases and three genders.
- `ty-vs-vy`: Hindi has three levels of "you" (positive); map the respectful level to вы.
- Word order: Hindi is verb-final; Russian's flexible order (`word-order-information`) allows
  verb-final sentences, a positive transfer for reading.
- Many Hindi-speaking learners also know English; the English notes apply.

### Brazilian Portuguese (pt-BR)

- `vowel-reduction`: Brazilian Portuguese also reduces unstressed vowels (positive); stress
  marks still needed.
- `hard-and-soft-consonants`: Brazilian palatalised t and d before i give a model of a soft
  consonant (positive), but Russian softness applies to almost every consonant.
- `noun-gender-by-ending`: two genders in Portuguese; neuter new.
- `aspect-pairs-intro`: as Spanish, partial positive transfer from the past tenses.
- `ty-vs-vy`: você takes third-person verbs and is informal in Brazil; вы is not informal.

### French (fr)

- `script-letters-false-friends`: as English.
- `ty-vs-vy`: the tu/vous split maps very well (positive), including the plural.
- `the-y-vowel`, `hushing-sounds`: French ch and j help with ш and ж (positive).
- `vowel-reduction`, `mobile-word-stress`: French stress is phrase-final and fixed; free stress
  is new.
- `aspect-pairs-intro`: passé composé versus imparfait helps partially (positive).
- `false-friends`: many shared loans from French in Russian, some with shifted meanings.

---

## 6. Judgement calls to verify

In rough order of impact:
1. **TRKI placements.** Every TRKI placement is [I]. Check the A1 and A2 grammar against the
   Elementary and Basic level standards, especially the case chunks at A1 and the instrumental
   and dative at A2.
2. **Chunk-first cases at A1** (`possession-u-menya-est`, `genitive-after-net-and-u`,
   `numbers-with-nouns`, `want-can-need`).
3. **The script-track fade rules** (romanisation per letter group, stress marks per word to
   B1). Test with real beginners from each native group; zh-Hans and hi learners may need
   romanisation longer.
4. **Which letters are traced** and whether cursive recognition at A2 is enough (adult learners
   in Russia meet handwriting at work and school).
5. **Participles and verbal adverbs receptive at B2, productive at C1.**
6. **Spoken forms:** which reduced forms are accepted in typed chat answers from A2, and the
   policy on frequent mild slang. The standard pronunciation of что with ш is taught for
   production (`spelling-pronunciation-exceptions`); the colloquial чё-type form is recognition
   only, marked informal and regionally and socially coloured, and not accepted in neutral chat
   (review A16).
7. **National varieties:** how Russian as used in Kazakhstan, Belarus, Ukraine, the Baltics and
   Israel is labelled in content. The map treats them all as Russian and never as errors.
8. **Stress-mark generation accuracy** (the brief's engine section): wrong stress marks teach
   wrong pronunciation; homographs need review.
9. **Every example form** in this file is [I] and needs a native check before authoring.
10. **Frequency-list licences** for the RNC and subtitle-based lists.
11. **Script-concept category across non-Latin maps:** `grammar` here so script mastery counts
    for level-up; `pronunciation` in `ko.md`. Pick one convention for all seven non-Latin maps.
12. **Later than TRKI Elementary for aspect, both futures, с + instrumental and uni/multi motion**
    (review A4). As I know it [I], the TRKI Elementary (A1) standard already includes basic
    aspect in the past and future, both futures, с + instrumental for "with someone" and the
    идти/ходить, ехать/ездить pairs. The map keeps them at A2 *(judgement)*: A1 already carries
    the script track and the case chunks, and the A1 past meets perfectives only as chunks.
    Check against the published Elementary standard; if adopted, re-level with a note.
13. **Participle recognition at B2, later than TRKI First (B1)** (review A5). As I know it [I],
    TRKI-1 expects recognition of participles, short passive participles and verbal adverbs in
    reading. The map keeps `active-participles`, `passive-participles` and `verbal-adverbs` at B2
    *(judgement, frequency first)*; the short past passive of signs (the "closed" type) is
    recognised at B1 inside `short-form-adjectives`.
14. **Files outside the language bundle** (review log D9). `docs/curriculum/README.md` (ru
    recognition-only list and the 228 count), the FE-21 exemption and
    `ConceptTaxonomy.recognitionOnlyIds` (add `script-cyrillic-overview`,
    `everyday-spoken-forms`, `older-and-church-slavonic-forms`), `non-latin-foundation.md` test A4
    (exclude `script-cyrillic-overview`) and `docs/languages/ru.md` §2.1 ("Repository MIT") need
    their owners to update them.
15. **Per-block feed routes** (review B1, log D5): the default mastery rule and a generic feed
    route bind every notes entry; bespoke quick-check and Say-it targets per concept are still
    to be authored.
16. **Formats not built yet** (review B3, log D6): Talk/Text scenes, AI-group discussion,
    negotiation and spontaneous dialogue. Until they exist, rubric-R concepts (B2–C2 phrasing and
    register) are proved only by the lesson-path free response.
17. **Frequency figures** (review B12, log D7): commit the counting script and rerun it on
    `ru_full.txt` (`frequency/ru.md`, Checks).
18. **Licences behind the build** (log D11, D12): the OpenCorpora data licence behind
    `pymorphy3-dicts-ru` (its PyPI description states CC BY-SA 3.0 for the dictionary data [V PyPI, pypi.org/pypi/pymorphy3-dicts-ru/json, read 2026-12-09]), and the Leipzig Corpora Collection terms (anti-bot page, unreachable again 2026-12-09), were not readable at source.
19. **кофе gender** (log D13): accept neuter with a note, or mark it as an error in formal tasks.
20. **Address nouns for strangers** (`addressing-strangers`, log D14): which are taught for
    production and which for recognition; politeness varies by age and region.
21. **Spoken clock system** (`numbers-time`, log D15): recognised at A1, produced at A2; confirm
    or re-level.
22. **Sensitive vocabulary** (`culture-bound-realia`, `society-politics-vocab`,
    `mixed-speech-and-code-switching`, `social-meaning-of-variation`, log D16): every gloss passes
    the brief §6 editorial policy before authoring.
23. **FrequencyWords as the bootstrap primary** (log D18), against the brief §2.1 ranking
    (FrequencyWords "Check only"): primary until Okiri's pool-caption and transcript counts
    exist, then a cross-check.
24. **`adverbs-from-adjectives`** (A2, added in the STANDARD.md migration for domain
    `g-adverbs`; log D19): not seen by either reviewer A or B; **checked** by the post-migration
    reviewer C (AI, 9 Dec 2026): level and prerequisite kept, word-order wording corrected
    (`reviews/ru.md`, C1). Resolved; the forms stay [I] until a native check.

---

## 7. Sources

- Andryushina, N. P., Kozlova, T. V. et al. *Лексический минимум по русскому языку как
  иностранному*, Elementary, Basic, First and Second levels. St Petersburg: Zlatoust (several
  editions). Sizes [V via search, secondary sources: is.muni.cz course material quoting the
  minimums; Moscow State University methodological material on istina.msu.ru; the Second-level
  minimum PDF hosted at plus.ac.at]; contents not read.
- Bryzgunova, E. A. *Звуки и интонация русской речи* (several editions). [I]
- Council of Europe (2020). *CEFR Companion volume*. (Via `can-do.md`.)
- FrequencyWords (Hermit Dave), `content/2018/ru/ru_50k.txt`; README: "MIT License for code.
  CC-by-sa-4.0 for content" [V 9 Dec 2026]; counts from OpenSubtitles. https://github.com/hermitdave/FrequencyWords [V, read and counted
  today]
- Lopatin, V. V. (ed.) (2006). *Правила русской орфографии и пунктуации. Полный академический
  справочник*. Moscow. [I]
- Lyashevskaya, O. N., & Sharoff, S. A. (2009). *Частотный словарь современного русского
  языка (на материалах Национального корпуса русского языка)*. Moscow. [V exists, via search]
- Russian National Corpus. https://ruscorpora.ru [V responds]; frequency tools page
  https://ruscorpora.ru/en/page/tool-freq/ [V listed in search]
- Sharoff, S., Umanskaya, E., & Wilson, J. (2013). *A Frequency Dictionary of Russian: Core
  Vocabulary for Learners*. Routledge. [V exists, via search]
- Shvedova, N. Yu. (ed.) (1980). *Русская грамматика*. Moscow: Nauka. [I]
- Zaliznyak, A. A. *Грамматический словарь русского языка*. Moscow (1977 and later). [I]
- Avanesov, R. I. *Русское литературное произношение*; *Орфоэпический словарь русского
  языка*. [I]
- Microsoft Azure Speech language support, pronunciation assessment locales (ru-RU listed):
  https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support [V]
- Internal: `docs/curriculum/can-do.md`; `docs/curriculum/de.md` (format and shared display
  names); `docs/curriculum-map.md` §7, §10; `docs/launch-languages.md` §3;
  `docs/redesign-pass3-notes.md` (non-Latin decisions); `docs/languages/ru.md`.

---

## Completeness checklist

Added in the migration to `docs/languages/STANDARD.md` (9 December 2026). The coverage block maps
every universal domain of STANDARD.md §3.3 to the concepts that realise it, or marks it `n/a`
with a reason that is true of Russian; `late:` notes justify a domain whose first concept sits
above the domain's latest level. Every concept of the map is accounted for: the 103 shared ids
(all present), the domain rows, and the `specific` rows for the Russian-specific concepts. It
replaces the interim checklist (G1–G30, P1–P6, V1–V4, R1–R4, S1–S3) that was §1 of
`notes/ru.md`; its substance is carried into the notes of the rows above. One
domain had no concept (`g-adverbs`), so `adverbs-from-adjectives` (A2 grammar) was added in the
migration; the reviewers did not see it (`reviews/ru.md`, post-review changes).

```coverage
# key | concept ids, or n/a | note (STANDARD.md §3.4). All 103 shared ids of can-do.md §2 are in the map, so there are no shared: rows.
g-nominal-classification | noun-gender-by-ending, indeclinable-and-plural-only-nouns, accusative-animate | Three genders by ending; animacy matters in the accusative
g-determiners-definiteness | n/a | No articles in Russian; definiteness and specificity are carried by word order (word-order-information) and demonstratives (demonstratives-etot-tot)
g-number | nominative-plural, genitive-plural, numbers-with-nouns, indeclinable-and-plural-only-nouns | Singular and plural; numerals govern case and number
g-personal-reference | personal-pronouns, pronouns-all-cases | Partial pro-drop is taught inside personal-pronouns
g-present-nonpast | present-tense-conjugations, consonant-alternations | Two conjugations; one present for simple and progressive meanings
g-core-irregular-verbs | irregular-frequent-verbs | хотеть, мочь, есть, жить, давать, идти, ехать as forms
g-copula-existential | zero-copula-and-eto | No present copula; это and есть
g-possession | possession-u-menya-est, possessives-moy-tvoy, svoy-reflexive-possessive | у + genitive (+ есть) for have
g-negation-basic | negation-ne-and-net, genitive-after-net-and-u | не and нет; нет + genitive for absence
g-questions-basic | questions-and-question-words, question-intonation | Yes/no questions by intonation (IK-3) without a particle
g-modification-basic | adjective-agreement-nominative, adjective-endings-common-cases, adjective-declension-full, short-form-adjectives | Attributive long forms; predicative short forms (short-form-adjectives, B1)
g-space-basic | prepositional-location, location-direction-source, spatial-prepositions | в/на with case; the где/куда/откуда system
g-modality-basic | want-can-need | хочу/могу + infinitive; надо/нужно with the dative
g-future-near | perfective-future, hopes-plans-ambitions | late: Russian has no separate near future; plans use the perfective or буду future, placed at A2 with aspect (judgement call 12); at A1 plans are met only as хочу + infinitive chunks inside want-can-need
g-past-core | past-tense-by-gender, aspect-pairs-intro | One past form, agreeing in gender and number; aspect carries completion
g-past-aspect | aspect-pairs-intro, aspect-in-context, aspect-nuances, aspect-stylistics | Aspect is a lexical pair system running A2–C1
g-future-simple | perfective-future | Perfective future versus буду + imperfective infinitive
g-object-reference | accusative-objects, accusative-animate, pronouns-all-cases | Object marking by case
g-reflexive-middle | reflexive-sya-verbs, sebya-sam-drug-druga | -ся verbs, себя, сам, друг друга
g-imperative | imperative-chunks, full-imperative, pust-and-optative | Chunks at A1, the full imperative with its default aspect rule at A2
g-comparison | comparatives, superlative-and-equality |
g-adverbs | adverbs-from-adjectives, impersonal-states, modal-words-certainty | adverbs-from-adjectives added in the STANDARD.md migration
g-time-relations | time-expressions, duration-and-frequency | через, назад, the bare accusative of duration, уже/ещё
g-deixis | demonstratives-etot-tot | этот/тот
g-quantity | quantifiers-ves-kazhdyy, genitive-plural, genitive-of-negation-and-partitive | много/мало/несколько + genitive
g-relative-basic | relative-kotoryy | late: который needs the full adjective declension (B1); A2 links clauses with что, где and когда inside basic-subordination
g-necessity-obligation | want-can-need, short-adjective-chunks, impersonal-states, impersonal-infinitive-sentences | надо/нужно, должен, нельзя, dative + infinitive
g-word-order-clauses | word-order-information, basic-subordination, emphatic-word-order, stylistic-word-order | Neutral SVO with free order by information structure; subordinate clauses keep main-clause order and take a comma
g-case-system | genitive-after-net-and-u, prepositional-location, accusative-objects, genitive-uses, dative-case, instrumental-case, prepositional-full, full-noun-declension, verb-government, rare-government-and-doublets | Six cases; chunk-first at A1, paradigms at A2–B1
g-conditional-hypothesis | basic-subordination, conditional-by | Real если-conditions at A2; unreal бы + past at B1
g-mood-intro | conditional-by, chtoby-clauses, pust-and-optative | The irrealis is бы + past form; чтобы + past for wishes about others
g-anteriority-past | n/a | Modern Russian has no pluperfect; the past before the past is carried by perfective aspect and time words (aspect-in-context, time-and-concession-clauses)
g-pronoun-system-extended | pronouns-all-cases, sebya-sam-drug-druga, adjective-declension-full, relative-kotoryy | Possessive and demonstrative pronouns decline with the adjective tables
g-relative-extended | relative-kotoryy, participle-or-kotoryy | который in all cases, with prepositions
g-nonfinite-basic | want-can-need, aspect-in-context, chtoby-clauses | Infinitive complements; Russian has no gerund apart from the verbal adverb (B2)
g-reported-speech-basic | reported-speech |
g-negation-extended | negative-pronouns, genitive-of-negation-and-partitive, correlative-conjunctions | Negative concord with не; ни… ни
g-passive | sya-passive, three-passives, passive-participles |
g-counterfactual-past | conditional-by | Russian uses one бы + past form for present and past unreal conditions, taught in conditional-by
g-mood-full | chtoby-clauses, pust-and-optative, conditional-by | No separate subjunctive paradigm: бы, чтобы and пусть carry mood
g-reported-speech-full | reported-speech, reporting-in-the-news | No tense shift; ли questions; reportative якобы
g-future-anteriority | n/a | No future perfect; anteriority in the future is the perfective future (perfective-future) in когда or как только clauses (time-and-concession-clauses)
g-causative | verb-government | No causative morphology; lexical causatives (заставить, дать, позволить + infinitive) are taught in verb-government
g-information-structure | word-order-information, emphatic-word-order, contrastive-stress-intonation | Focus by order and accent
g-nonfinite-advanced | active-participles, passive-participles, verbal-adverbs, participial-phrases-in-writing |
g-indefinites | indefinite-pronouns | -то, -нибудь, кое-
g-literary-forms | older-and-church-slavonic-forms | late: Russian has no separate literary tense; older and Church Slavonic forms and pre-1918 spelling are recognition only at C2 (judgement)
g-sequence-of-tenses | reported-speech | Russian has no sequence of tenses: reported clauses keep the original tense, taught in reported-speech
g-formal-syntax | participial-phrases-in-writing, punctuation-complex-sentences, formal-prepositions |
g-aspectual-periphrases | verbal-prefix-meanings, aspect-in-context, aspect-stylistics | Phase and Aktionsart by prefixes (за-, по-, раз-…ся) and начать/кончить + imperfective infinitive
g-nominal-style | verbal-nouns-nominalisation, bureaucratic-style |
p-segmental-inventory | hard-and-soft-consonants, the-y-vowel, hushing-sounds, rolled-r, vowel-reduction |
p-sound-spelling | spelling-pronunciation-exceptions, devoicing-and-assimilation, script-vowel-letter-pairs, script-yo-and-stress-marks |
p-alphabet-script | script-cyrillic-overview, script-letters-familiar, script-letters-false-friends, script-letters-new-frequent, script-vowel-letter-pairs, script-hushing-letters, script-signs-and-rare-letters, script-yo-and-stress-marks, script-italic-and-handwritten-forms, script-capitals-and-punctuation, script-typing-cyrillic, script-loanwords-and-names, cursive-handwriting-recognition, alphabet-and-spelling-aloud | The script track (12 script- concepts) plus letter names and cursive recognition
p-prosody-word | mobile-word-stress, stress-patterns-in-paradigms | Free, mobile stress; no tone
p-intonation | question-intonation, intonation-constructions, contrastive-stress-intonation, expressive-intonation, prosody-for-precision | Bryzgunova's intonation constructions
p-connected-speech | consonant-clusters, rhythm-and-reduction, fast-speech-forms, prepositions-and-clitics-in-speech |
p-varieties | regional-pronunciation-recognition, regional-accents |
r-address-system | ty-vs-vy, names-and-patronymics, addressing-strangers |
r-spoken-vs-written | everyday-spoken-forms, spoken-vs-written-russian, colloquial-syntax |
r-register-levels | formal-register, everyday-colloquial-russian, register-switching |
r-informal-and-youth | everyday-colloquial-russian, slang-and-youth-lexicon, strong-language-awareness |
v-variety-and-borrowing | script-loanwords-and-names, technology-internet-vocab, slang-and-youth-lexicon, mixed-speech-and-code-switching | Loans with their gender; mixed speech recognised neutrally
v-confusable-verbs | confusable-verb-sets, placing-and-position-verbs |
v-institutional-lexicon | everyday-admin-vocab, society-politics-vocab, bureaucratic-style |
specific | verbs-of-going-basic, motion-verbs-uni-multi, po-motion-verbs, prefixed-motion-verbs | Motion verbs: on foot versus by vehicle, one-way versus round trips, по- and the other prefixes
specific | numerals-in-cases, numerals-full, dates-and-ordinals, agreement-edge-cases | Numeral government, ordinals and agreement with quantities
specific | nravitsya-construction, imperative-politeness-by-aspect | Dative-experiencer liking; politeness carried by imperative aspect
specific | prefix-verb-families, everyday-diminutives, acronyms-and-stump-compounds | Word formation: prefix families, diminutives, initialisms and stump compounds
specific | conjunctions-i-a-no, time-and-concession-clauses, complex-conjunctions | Coordination (the и/а/но contrast) and time, concession and bookish conjunctions
specific | short-reactions, discourse-particles, telling-what-you-did | Reaction words and attitude particles; past narration choosing aspect
specific | culture-bound-realia, orthography-and-norm-variants | Culture-bound vocabulary; the disputed points of the spelling and stress norm
```

**Russian-specific concepts** (from the interim checklist §1.2): cases chunk-first at A1
(`possession-u-menya-est`, `genitive-after-net-and-u`, `numbers-with-nouns`, `want-can-need`,
`nravitsya-construction`); aspect as a lexical pair system (`aspect-pairs-intro` to
`aspect-stylistics`); motion verbs; animacy in the accusative (`accusative-animate`); short-form
adjectives; numeral government; the spelling rules after velars and hushers
(`adjective-agreement-nominative`, `script-hushing-letters`); placement verbs
(`placing-and-position-verbs`); the где/куда/откуда triplet (`location-direction-source`);
politeness carried by aspect (`imperative-politeness-by-aspect`); diminutives as everyday
register; the gendered speaker (past and short adjectives about oneself, `past-tense-by-gender`).

**Considered and not added** (interim checklist §1.3, unchanged): a separate vocative concept
(covered in `addressing-strangers` and `names-and-patronymics`); pro-drop as its own concept
(inside `personal-pronouns`); no re-levels (`numbers-time` splits the spoken clock system:
recognised at A1, produced at A2, judgement call 21).

---

## Implementation list

One `concepts` block per level, in the format of `can-do.md` §4 (id, display name, category,
level, prerequisites, can-do ids, description). Script-track concepts are the A1 rows whose ids
start with `script-`. Validated with `python3 docs/curriculum/validate.py docs/curriculum/ru.md`.
The bundle is loaded by language code (`lingala-pilot.md` §2.1).

### A1 (67 concepts)

```concepts
script-cyrillic-overview | How Cyrillic works | grammar | A1 | - | cando.a1.reading | 33 letters in upper and lower case, read left to right; one letter is mostly one sound, so decoding is learnable in days; sound first, then shape; which letters are traced; recognition only
script-letters-familiar | Letters that match: А, О, Е, Т, К, М | grammar | A1 | script-cyrillic-overview | cando.a1.reading | The six frequent letters whose print shapes and sounds are close to Latin; Е says ye at the start of a word and after a vowel, e after a consonant (which it usually softens); after ж, ш, ц the consonant stays hard, and in many loanwords the consonant before е stays hard (learnt per word, shown on tap)
script-letters-false-friends | False friends: Н, С, В, Р, У, Х | grammar | A1 | script-letters-familiar | cando.a1.reading | Frequent letters that look Latin but sound different (n, s, v, r, u, kh); the main confusability set, traced and drilled in contrast pairs
script-letters-new-frequent | New shapes: И, Л, Д, П, Я, Б, З, Г, Й | grammar | A1 | script-letters-false-friends | cando.a1.reading | The frequent letters with new shapes, in frequency order; И versus Й (short i), and the print variants of Д and Л
script-vowel-letter-pairs | Vowel letter pairs: А/Я, У/Ю, Э/Е, О/Ё, Ы/И | grammar | A1 | script-letters-new-frequent | cando.a1.reading, cando.a1.phonology | The second letter of each pair marks a soft consonant before it, or adds a y-sound at the start of a word and after a vowel; the key to reading Russian aloud. This concept introduces the shapes and sounds of Ю, Ё, Ы and Э as members of their pairs. Exceptions: е after ж, ш, ц is read with a hard consonant, and in many loans the consonant before е stays hard
script-hushing-letters | Ж, Ш, Щ, Ч, Ц | grammar | A1 | script-letters-new-frequent | cando.a1.reading | The hushing and affricate letters, their confusable shapes (Ш and Щ, Ц and Щ by their tails), and the spelling rules after them (и, а, у written after ж, ш, ч, щ)
script-signs-and-rare-letters | Signs and less frequent letters: Ь, Ъ, Ф; Ы and Э in use | grammar | A1 | script-vowel-letter-pairs | cando.a1.reading | Signs and less frequent letters: the soft sign Ь (softens the consonant before it; frequent, about 2.3% of letters), the rare hard sign Ъ (separates), Ф mostly in loans, and Ы (frequent, about 2.1%) and Э (word-initial and in loans) in use after their introduction in the vowel pairs
script-yo-and-stress-marks | ё written as е; stress marks | grammar | A1 | script-vowel-letter-pairs | cando.a1.reading | Ordinary Russian text writes ё as е and never marks stress; Okiri's learner text always prints ё, and prints stress marks that fade with mastery (script-track policy below)
script-italic-and-handwritten-forms | Italic and handwritten letter shapes | grammar | A1 | script-signs-and-rare-letters | cando.a1.reading | Recognising italic print and handwriting where shapes change (italic т looks like m, и like u, д like g, п like n), as on signs, menus, cards and captions; recognition only
script-capitals-and-punctuation | Capitals and punctuation | grammar | A1 | script-cyrillic-overview | cando.a1.writing | Days, months, nationalities and languages in lower case; polite Вы capitalised in letters to one person; guillemets for quotes; a dash between two nouns where English has "is"
script-typing-cyrillic | Typing in Cyrillic | grammar | A1 | script-signs-and-rare-letters | cando.a1.writing, cando.a1.online | The standard Russian keyboard and a phonetic layout, autocorrect, typing е for ё, and why romanised typing is accepted only as a bridge
script-loanwords-and-names | Reading loanwords, brands and names | vocabulary | A1 | script-letters-new-frequent | cando.a1.reading, cando.a1.vocabulary | Sound-first decoding of international words, city names, brands and menu items: the fastest early wins in reading; each entry carries its stress and a flag where the consonant before е stays hard
zero-copula-and-eto | No "to be" in the present; это | grammar | A1 | script-letters-new-frequent | cando.a1.grammar, cando.a1.speaking | The present of быть is not said; это for "this is" and "these are"; есть only for existence and emphasis
noun-gender-by-ending | Noun gender by ending | grammar | A1 | script-vowel-letter-pairs | cando.a1.grammar, cando.a1.vocabulary | Masculine in a consonant or й, feminine in -а or -я, neuter in -о, -е or -ё; -ь nouns learnt one by one; nouns for men in -а are masculine; the few -мя nouns (name, time) are neuter, learnt as chunks
personal-pronouns | Personal pronouns | grammar | A1 | script-letters-new-frequent | cando.a1.grammar, cando.a1.speaking | я, ты, он, она, оно, мы, вы, они; он and она also stand for things by their gender
present-tense-conjugations | Present tense: the two conjugations | grammar | A1 | personal-pronouns | cando.a1.grammar, cando.a1.speaking | First conjugation (-ешь) and second (-ишь), the most frequent verbs of each, the infinitive in -ть; one present for both simple and progressive meanings
irregular-frequent-verbs | The most frequent irregular verbs | grammar | A1 | present-tense-conjugations | cando.a1.grammar | хотеть, мочь, есть, жить, давать, идти, ехать learnt as forms, with their stress
want-can-need | Wanting, being able, needing | grammar | A1 | irregular-frequent-verbs | cando.a1.grammar, cando.a1.interaction | хочу and могу with an infinitive; мне надо and мне нужно as dative chunks before the dative is taught
nravitsya-construction | мне нравится and люблю | grammar | A1 | personal-pronouns | cando.a1.speaking | Liking with the person in the dative and the thing liked as subject; the dative pronouns as chunks; люблю for strong liking and for activities
possession-u-menya-est | у меня есть | grammar | A1 | personal-pronouns | cando.a1.speaking, cando.a1.grammar | Having expressed as "at me there is", with у and the pronoun forms меня, тебя, него, неё as chunks; есть dropped when the thing, not its existence, matters
genitive-after-net-and-u | Genitive with нет and у | grammar | A1 | possession-u-menya-est, noun-gender-by-ending | cando.a1.grammar | у plus genitive for "at someone's" and "have", нет plus genitive for absence; singular endings -а/-я and -ы/-и
prepositional-location | Prepositional case for place | grammar | A1 | noun-gender-by-ending | cando.a1.grammar, cando.a1.mediation | в and на with -е for where (-и for feminine nouns in -ь and for nouns in -ия, -ие); which places take на (work, street, events); stressed -у locatives as chunks
accusative-objects | Accusative for objects and destinations | grammar | A1 | noun-gender-by-ending | cando.a1.grammar | Feminine -у/-ю; inanimate masculine and neuter unchanged; в and на with the accusative for where to; animate masculine at A2
possessives-moy-tvoy | Possessives | grammar | A1 | noun-gender-by-ending | cando.a1.speaking, cando.a1.grammar | мой, твой, наш, ваш agree with the thing owned; его, её, их never change
adjective-agreement-nominative | Adjective agreement in the nominative | grammar | A1 | noun-gender-by-ending | cando.a1.grammar, cando.a1.writing | -ый/-ой/-ий, -ая, -ое, -ые; stressed -ой; the spelling rule after к, г, х and the hushing letters
nominative-plural | Nominative plural | grammar | A1 | noun-gender-by-ending, script-hushing-letters | cando.a1.grammar, cando.a1.vocabulary | -ы/-и for masculine and feminine, -а/-я for neuter, stressed -а on some masculines, and the frequent irregular plurals (people, children, friends)
demonstratives-etot-tot | этот and тот | grammar | A1 | adjective-agreement-nominative, zero-copula-and-eto | cando.a1.grammar | этот, эта, это, эти agreeing with the noun, kept apart from the invariable это of "this is"
negation-ne-and-net | Negation: не and нет | grammar | A1 | present-tense-conjugations | cando.a1.grammar, cando.a1.interaction | не before the word it negates; нет as "no" and as "there isn't"; double negatives (никто не, ничего не) as chunks
questions-and-question-words | Questions and question words | grammar | A1 | personal-pronouns | cando.a1.interaction, cando.a1.grammar | кто, что, где, куда, откуда, когда, как, почему, сколько; yes/no questions keep statement word order and rely on intonation
past-tense-by-gender | Past tense | grammar | A1 | present-tense-conjugations | cando.a1.speaking, cando.a1.online | -л, -ла, -ло, -ли agree with the subject's gender and number, not person, so the feminine -ла goes with я when a woman speaks; был, была, были; the frequent perfective past forms (said, understood, bought, went) met as chunks, aspect named at A2
verbs-of-going-basic | Going now: идти and ехать | grammar | A1 | irregular-frequent-verbs | cando.a1.speaking, cando.a1.interaction | On foot versus by vehicle, in the present and as "let's go" chunks; the habitual pair and round trips wait for A2
numbers-with-nouns | Numbers with nouns | grammar | A1 | genitive-after-net-and-u | cando.a1.listening, cando.a1.mediation | 1, and compounds ending in 1 except 11, with the nominative singular; 2–4, and compounds ending in 2–4 except 12–14, with the genitive singular; 5–20, the tens and the rest with the genitive plural; as chunks with рубль, год, час and минута; сколько стоит
imperative-chunks | Polite imperative chunks | grammar | A1 | present-tense-conjugations | cando.a1.listening, cando.a1.interaction | дайте, скажите, покажите, извините, подождите and their ты forms as fixed requests; the full imperative at A2
conjunctions-i-a-no | и, а and но | grammar | A1 | script-letters-new-frequent | cando.a1.writing | и to add, а to contrast or shift the topic (often where English has "and" or "while"), но for "but"
everyday-vocab | Everyday words | vocabulary | A1 | noun-gender-by-ending | cando.a1.vocabulary, cando.a1.listening | Core words for people, things and daily life, each noun with its gender and each word with its stress
numbers-time | Numbers, prices and time | vocabulary | A1 | numbers-with-nouns | cando.a1.listening, cando.a1.mediation | Numbers, prices in roubles and other currencies, phone numbers, the 24-hour clock and spoken clock times; ordinals for dates at A2
family-vocab | Family | vocabulary | A1 | noun-gender-by-ending | cando.a1.speaking, cando.a1.vocabulary | Family members, the everyday forms of mum, dad, grandma and grandad, marital status and ages
food-drink-vocab | Food and drink | vocabulary | A1 | noun-gender-by-ending | cando.a1.vocabulary, cando.a1.reading | Foods, drinks and meals as on menus and shop labels, including dishes shared across the Russian-speaking world
home-vocab | Home | vocabulary | A1 | noun-gender-by-ending | cando.a1.vocabulary, cando.a1.speaking | Rooms, furniture and household objects, flats as the usual home
colors-vocab | Colours | vocabulary | A1 | adjective-agreement-nominative | cando.a1.vocabulary | Basic colours as agreeing adjectives, and the two blues (light and dark) as separate basic words
body-vocab | Body | vocabulary | A1 | noun-gender-by-ending | cando.a1.vocabulary | Parts of the body, with у меня болит as a chunk
clothing-vocab | Clothes | vocabulary | A1 | noun-gender-by-ending | cando.a1.vocabulary | Everyday clothes and sizes when shopping
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.online | Weather words and impersonal weather sentences, temperatures below zero
places-town-vocab | Places in town | vocabulary | A1 | prepositional-location | cando.a1.vocabulary, cando.a1.reading | Shops, services, the metro and places in town as named on signs, with в or на
directions-vocab | Directions | vocabulary | A1 | imperative-chunks | cando.a1.listening, cando.a1.vocabulary | Left, right, straight on, across and near, inside imperative instructions
jobs-vocab | Jobs | vocabulary | A1 | noun-gender-by-ending | cando.a1.speaking, cando.a1.vocabulary | Job titles, the many masculine titles used for women, and работать with кем as a chunk
days-months-seasons | Days, months and seasons | vocabulary | A1 | script-capitals-and-punctuation | cando.a1.vocabulary, cando.a1.writing | Days, months and seasons, in lower case; в with days and months as chunks
common-adjectives | Common adjectives | vocabulary | A1 | adjective-agreement-nominative | cando.a1.vocabulary, cando.a1.speaking | Frequent adjectives in agreeing long forms
common-verbs | Common verbs | vocabulary | A1 | present-tense-conjugations | cando.a1.vocabulary | The most frequent verbs, each with its conjugation and stress, imperfective first
hard-and-soft-consonants | Hard and soft consonants | pronunciation | A1 | script-vowel-letter-pairs | cando.a1.phonology, cando.a1.listening | Most consonants come in velarised (hard) and palatalised (soft) pairs that tell words apart, audibly in the dark hard л versus soft ль; ж, ш, ц always hard, ч, щ, й always soft
mobile-word-stress | Free and mobile stress | pronunciation | A1 | - | cando.a1.phonology | Stress can fall on any syllable and can move between a word's forms; each word is learnt with its stress, shown by stress marks at first
vowel-reduction | Vowel reduction (akanye, ikanye) | pronunciation | A1 | mobile-word-stress | cando.a1.phonology, cando.a1.listening | Unstressed о and а merge (akanye: a-like just before the stress, a weak schwa elsewhere); before the stress, after soft consonants, е and я move towards и (ikanye); after ж, ш, ц unstressed е and а move towards ы; in unstressed endings я and а are a weak schwa; spelling does not change, so stress decides the sound
the-y-vowel | The vowel ы | pronunciation | A1 | script-signs-and-rare-letters | cando.a1.phonology | A central unrounded vowel; ы versus и signals a hard versus a soft consonant before it
devoicing-and-assimilation | Final devoicing and voicing assimilation | pronunciation | A1 | - | cando.a1.phonology | Voiced obstruents devoice at the end of a word and before voiceless obstruents; voiceless obstruents voice only before the voiced obstruents б, г, д, ж, з, never before в or the sonorants м, н, л, р, й
hushing-sounds | Hushing sounds and ц | pronunciation | A1 | script-hushing-letters | cando.a1.phonology | Hard ш and ж, long soft щ, soft ч and hard ц
rolled-r | The Russian r | pronunciation | A1 | - | cando.a1.phonology | Tapped or trilled r, hard and soft; a clear tap is accepted, and an English or French r is feedback, not a fail
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | script-signs-and-rare-letters | cando.a1.writing, cando.a1.phonology | Russian letter names, spelling a name or address aloud, and Latin letters said the Russian way in emails and brands
question-intonation | Question intonation | pronunciation | A1 | questions-and-question-words | cando.a1.phonology, cando.a1.interaction | A yes/no question without a particle has the words of a statement, and a sharp rise on the questioned word (IK-3) is its only marker; ли, разве and tags come later; question-word questions fall (IK-2)
introducing-yourself | Introducing yourself | phrasing | A1 | zero-copula-and-eto, questions-and-question-words, greetings-politeness, ty-vs-vy, numbers-with-nouns, jobs-vocab | cando.a1.speaking, cando.a1.interaction | Name with меня зовут, origin, city, age with the dative, job and languages, asking the same back; each case frame is a fixed chunk at A1
likes-and-dislikes | Likes and dislikes | phrasing | A1 | nravitsya-construction | cando.a1.speaking, cando.a1.online | Saying what you like and dislike with нравится, люблю and не очень
everyday-transactions | Shops, cafés and kiosks | phrasing | A1 | numbers-with-nouns, want-can-need, imperative-chunks, accusative-objects | cando.a1.interaction, cando.a1.listening | Ordering, asking prices, buying and paying in a shop, café or kiosk, with дайте and можно
simple-online-posts | Simple posts and online forms | phrasing | A1 | past-tense-by-gender, likes-and-dislikes, script-typing-cyrillic | cando.a1.online, cando.a1.writing | Short posts about what you did or liked, reacting to posts, and the field labels of forms (name, surname, patronymic, date of birth)
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, prepositional-location | cando.a1.mediation, cando.a1.reading | Passing on a name, number, price, time or place from a sign, message or another person
short-reactions | Short reactions and backchannels | phrasing | A1 | - | cando.a1.interaction, cando.a1.listening | The tiny words natives use constantly: agreement and listening sounds, давай as "OK" and "bye", ладно, понятно, ну
greetings-politeness | Greetings and politeness | register | A1 | - | cando.a1.interaction, cando.a1.listening | Greetings by formality and time of day, привет and пока, thanks and simple apologies, and the clipped spoken hello heard everywhere
ty-vs-vy | ты versus вы | register | A1 | personal-pronouns | cando.a1.interaction, cando.a1.grammar | вы for one person you don't know, an older person or at work, and for more than one person; ты for friends, family, children; the move to ты is offered, not assumed
everyday-spoken-forms | Everyday spoken forms (recognition) | register | A1 | greetings-politeness | cando.a1.listening | Reduced spoken forms heard from the first clip (now, hello, what, thousand, at all), always shown beside the written form; accepted in chat from A2, except the marked colloquial "what" (recognition); recognition only
```

### A2 (53 concepts)

```concepts
aspect-pairs-intro | Aspect: imperfective and perfective | grammar | A2 | past-tense-by-gender, common-verbs | cando.a2.grammar, cando.a2.speaking | Process, repetition and "did you ever" with the imperfective; one completed result with the perfective; verbs learnt in pairs from now on
perfective-future | The two futures | grammar | A2 | aspect-pairs-intro | cando.a2.grammar | The perfective present form as a future of one result; буду plus imperfective infinitive for process and plans
genitive-uses | Genitive: of, from, without, until | grammar | A2 | genitive-after-net-and-u | cando.a2.grammar | Possession and "of" after a noun; из, от, с, до, после, без, для and у with the genitive
genitive-plural | Genitive plural | grammar | A2 | genitive-uses, numbers-with-nouns | cando.a2.grammar | -ов/-ев, the zero ending with inserted vowels, -ей; after много, мало, несколько, сколько and numbers from 5
dative-case | Dative case | grammar | A2 | nravitsya-construction, want-can-need | cando.a2.grammar | Indirect objects, к plus dative for going to a person, по plus dative (by phone, along the street), age with the dative
instrumental-case | Instrumental case | grammar | A2 | accusative-objects | cando.a2.grammar | с for "with", roles after работать, быть and стать, transport without a preposition, заниматься with sport and work
accusative-animate | The animate accusative | grammar | A2 | accusative-objects, genitive-uses | cando.a2.grammar | Animate masculine nouns and all animate plurals take genitive forms in the accusative
prepositional-full | Prepositional: plurals and о | grammar | A2 | prepositional-location | cando.a2.grammar | Plural -ах/-ях, the -ии ending, о plus prepositional for "about"
pronouns-all-cases | Pronouns in all cases | grammar | A2 | dative-case, instrumental-case | cando.a2.grammar | The full case forms of the personal pronouns and the н- forms after prepositions
adjective-endings-common-cases | Adjective endings in the common cases | grammar | A2 | adjective-agreement-nominative, accusative-animate, prepositional-full | cando.a2.grammar | Adjectives and possessives in the accusative and prepositional, before the full table at B1
reflexive-sya-verbs | -ся verbs | grammar | A2 | present-tense-conjugations | cando.a2.grammar, cando.a2.speaking | Reflexive and reciprocal -ся/-сь; verbs that only exist with -ся (fear, laugh, smile) and pairs where -ся changes the meaning (study/teach, meet/meet with)
motion-verbs-uni-multi | Motion verbs: one way versus round trips | grammar | A2 | verbs-of-going-basic, aspect-pairs-intro | cando.a2.speaking, cando.a2.grammar | идти/ходить, ехать/ездить and a few more pairs: one trip in progress versus habits and round trips in the past
po-motion-verbs | Setting off: пойти, поехать | grammar | A2 | motion-verbs-uni-multi | cando.a2.interaction | Perfective motion verbs with по- for setting off and for plans; the "let's go" forms
full-imperative | The imperative | grammar | A2 | imperative-chunks, aspect-pairs-intro | cando.a2.interaction | -й, -и, -ь forms; давай and давайте plus perfective for "let's"
consonant-alternations | Stem alternations in verbs | grammar | A2 | present-tense-conjugations | cando.a2.grammar | Alternations in the first person or throughout (с–ш, д–ж, б–бл), and -овать verbs with -у- in the present
comparatives | Comparatives and superlatives | grammar | A2 | adjective-agreement-nominative | cando.a2.grammar | -ее, the frequent irregular comparatives, чем, and самый
short-adjective-chunks | Short adjectives as chunks | grammar | A2 | adjective-agreement-nominative | cando.a2.speaking | рад, должен, готов, занят, прав, нужен, согласен agreeing with the subject; нужен agrees with the thing needed while the person is in the dative (like нравится), in contrast with надо/нужно + infinitive
time-expressions | Time expressions with cases | grammar | A2 | numbers-with-nouns, prepositional-full, genitive-uses | cando.a2.grammar, cando.a2.listening | в with the accusative for days and clock times, в with the prepositional for months, через and назад, parts of the day as adverbs
dates-and-ordinals | Dates and ordinals | grammar | A2 | genitive-uses, adjective-agreement-nominative | cando.a2.writing | Ordinal numbers, dates with the genitive month, years with в and the prepositional
svoy-reflexive-possessive | свой | grammar | A2 | possessives-moy-tvoy | cando.a2.grammar | The reflexive possessive for something the subject owns, and the meaning change when его is used instead
basic-subordination | что, потому что, если, когда | grammar | A2 | conjunctions-i-a-no | cando.a2.writing, cando.a2.speaking | Clauses with что, потому что, если, когда, где, and the comma before them
impersonal-states | Impersonal states | grammar | A2 | dative-case | cando.a2.speaking | The dative with adverbs in -о for feelings and conditions (cold, bored, fun), можно and нельзя
cursive-handwriting-recognition | Reading handwriting | grammar | A2 | script-italic-and-handwritten-forms | cando.a2.reading | Reading handwritten notes, cards and signs in Russian cursive, where several letters change shape and joins hide letter boundaries; recognition only
indeclinable-and-plural-only-nouns | Indeclinable and plural-only nouns | grammar | A2 | noun-gender-by-ending, nominative-plural | cando.a2.grammar, cando.a2.vocabulary | Loans in -о, -е, -и, -у that never change (coffee, metro, taxi) and their gender (кофе masculine, most things neuter, people and animals by sense); nouns that exist only in the plural (money, clock, trousers, glasses) and how they are counted
sebya-sam-drug-druga | себя, сам and друг друга | grammar | A2 | pronouns-all-cases, reflexive-sya-verbs | cando.a2.grammar | The reflexive pronoun себя (no nominative; points back to the subject), emphatic сам for "oneself, by oneself", and reciprocal друг друга with the preposition placed inside it; which -ся verbs already carry these meanings
quantifiers-ves-kazhdyy | весь, каждый, любой, другой | grammar | A2 | adjective-endings-common-cases, genitive-plural | cando.a2.grammar, cando.a2.speaking | весь, вся, всё, все agreeing for "all, the whole"; всё and все as pronouns (ё tells them apart); каждый, любой, другой; несколько, много and мало with the genitive
location-direction-source | Where, where to, where from | grammar | A2 | prepositional-location, accusative-objects, genitive-uses, dative-case | cando.a2.grammar, cando.a2.speaking | The three-way system где, куда, откуда: в with the prepositional, accusative and из with the genitive; на, на and с; у, к and от for people; здесь, сюда, отсюда, там, туда, оттуда, дома and домой
spatial-prepositions | Spatial prepositions | grammar | A2 | instrumental-case, location-direction-source | cando.a2.grammar, cando.a2.listening | над, под, перед, за, между and рядом с with the instrumental for position; под and за with the accusative for motion; около, напротив, вокруг and мимо with the genitive
duration-and-frequency | Duration, frequency and time taken | grammar | A2 | time-expressions, aspect-pairs-intro | cando.a2.grammar, cando.a2.speaking | The bare accusative for how long (imperfective), за with the accusative for time taken to finish (perfective), на with the accusative for intended duration, каждый and раз в for frequency, по with the dative plural for regular days, уже and ещё with and without negation
adverbs-from-adjectives | Adverbs from adjectives | grammar | A2 | adjective-agreement-nominative | cando.a2.grammar, cando.a2.speaking | Manner and degree adverbs from adjectives: -о or -е (the same form as the neuter short adjective), по- with -ски from adjectives in -ский (the language adverbs), and the frequent irregular adverbs; adverb versus long adjective after a verb; manner adverbs in -о/-е usually stand before the verb they modify, the по-…-ски language adverbs after a verb of speaking
shopping-money-vocab | Shopping and money | vocabulary | A2 | everyday-transactions, genitive-plural | cando.a2.vocabulary, cando.a2.reading | Shops, quantities, packaging, prices, card payment and receipts
travel-transport-vocab | Travel and transport | vocabulary | A2 | motion-verbs-uni-multi, instrumental-case | cando.a2.vocabulary, cando.a2.listening | Tickets, metro, trains, buses and taxis, stops and transfers, and announcements
health-vocab | Health | vocabulary | A2 | body-vocab, impersonal-states | cando.a2.vocabulary, cando.a2.speaking | Illness, symptoms with у меня болит, doctors, the pharmacy
daily-routine-vocab | Daily routine | vocabulary | A2 | reflexive-sya-verbs | cando.a2.vocabulary, cando.a2.speaking | The day's routine, with its many -ся verbs and aspect pairs
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | instrumental-case | cando.a2.vocabulary | Hobbies and sport with заниматься and играть в, going out
describing-people | Describing people | vocabulary | A2 | adjective-endings-common-cases | cando.a2.vocabulary, cando.a2.speaking | Appearance and character, у неё plus a feature
feelings-vocab | Feelings | vocabulary | A2 | impersonal-states | cando.a2.vocabulary, cando.a2.online | Feelings and moods, many said with the dative and an adverb
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | nominative-plural | cando.a2.vocabulary | Landscape, plants, animals and the seasons' weather
everyday-diminutives | Everyday diminutives | vocabulary | A2 | noun-gender-by-ending | cando.a2.vocabulary, cando.a2.listening | The small and friendly forms heard all day in shops and families (a minute, tea, a bag), what they signal, and that they are not baby talk
confusable-verb-sets | Verbs that split one English verb | vocabulary | A2 | common-verbs, reflexive-sya-verbs | cando.a2.vocabulary, cando.a2.speaking | Sets learners confuse, each with its government: учить, учиться, изучать, заниматься (study); знать, уметь, мочь (know, can); говорить, сказать, разговаривать (say, talk); спрашивать and просить (ask)
consonant-clusters | Consonant clusters | pronunciation | A2 | devoicing-and-assimilation | cando.a2.phonology | Long initial and final clusters said without inserted vowels; silent letters in a few frequent clusters
spelling-pronunciation-exceptions | Spelling exceptions in frequent words | pronunciation | A2 | vowel-reduction | cando.a2.phonology, cando.a2.reading | г said as в in -ого/-его and сегодня; что and the -чн- words (конечно and a short list) with ш; -тся/-ться as one long ц; сч, зч, жч as long щ; silent letters in -лнц-, -рдц-, -вств-, -стн-; long consonants at prefix joins and in double letters; loanwords with a hard consonant before е
intonation-constructions | The basic intonation patterns | pronunciation | A2 | question-intonation | cando.a2.phonology, cando.a2.listening | Statement fall (IK-1), question-word fall (IK-2), yes/no rise (IK-3) and the "and what about…?" rise (IK-4)
everyday-connectors | Everyday connectors | phrasing | A2 | basic-subordination | cando.a2.writing, cando.a2.speaking | и, а, но, потому что, поэтому, тоже, ещё and потом to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | full-imperative, perfective-future, time-expressions | cando.a2.interaction, cando.a2.online | Inviting with давай, accepting, declining with a reason, suggesting a time and place
online-transactions | Online transactions | phrasing | A2 | simple-online-posts, everyday-transactions | cando.a2.online | Booking, ordering delivery and taxis in apps, and reading the confirmation messages
relaying-the-main-point | Relaying the main point | phrasing | A2 | relaying-simple-information, basic-subordination | cando.a2.mediation, cando.a2.reading | Passing on the main point of a short notice, message or announcement with что-clauses
group-task-language | Working together on a task | phrasing | A2 | full-imperative, questions-and-question-words | cando.a2.mediation, cando.a2.interaction | Asking what others think, suggesting with давай(те), agreeing and dividing a simple task
telling-what-you-did | Telling what you did | phrasing | A2 | aspect-pairs-intro, motion-verbs-uni-multi, everyday-connectors | cando.a2.speaking, cando.a2.writing | A short series of past events about a weekend, a trip or work, choosing aspect for each event
polite-requests | Polite requests | register | A2 | full-imperative, ty-vs-vy | cando.a2.interaction | Requests softened with можно, не могли бы вы and пожалуйста; imperative plus пожалуйста as normal politeness
informal-messages | Informal messages | register | A2 | ty-vs-vy, simple-online-posts | cando.a2.writing, cando.a2.online | Chats with friends: ты, short forms, emoji conventions, common abbreviations and the spoken forms now used in writing
names-and-patronymics | Names, nicknames and patronymics | register | A2 | ty-vs-vy, everyday-diminutives | cando.a2.interaction, cando.a2.listening | Full first names, everyday short forms and affectionate forms; first name plus patronymic as the respectful address with вы; surnames that change for women
addressing-strangers | Addressing strangers | register | A2 | ty-vs-vy, greetings-politeness | cando.a2.interaction, cando.a2.listening | Getting attention with извините or будьте добры; the everyday address words for strangers (young woman, young man, man, woman) and how polite each sounds by age and region; dated or marked titles for recognition; the clipped colloquial vocative of first names
```

### B1 (46 concepts)

```concepts
aspect-in-context | Aspect choice in context | grammar | B1 | aspect-pairs-intro, full-imperative | cando.b1.grammar | Aspect in infinitives after начать, кончить, надо and нельзя; imperfective for repeated actions and in negative advice
prefixed-motion-verbs | Prefixed motion verbs | grammar | B1 | po-motion-verbs | cando.b1.grammar, cando.b1.speaking | при-, у-, в-, вы-, пере-, под-, от-, до-, за-, об- with motion verbs and the prepositions they take
full-noun-declension | Full noun declension | grammar | B1 | genitive-plural, dative-case, instrumental-case, prepositional-full | cando.b1.grammar | All six cases in both numbers, -ия and -ие nouns, -мя neuters, nouns with fleeting vowels and stress shifts
adjective-declension-full | Full adjective declension | grammar | B1 | adjective-endings-common-cases, full-noun-declension | cando.b1.grammar | Hard, soft and mixed adjective tables in all cases, and possessives and demonstratives with them
relative-kotoryy | Relative clauses with который | grammar | B1 | adjective-declension-full | cando.b1.grammar, cando.b1.writing | который takes gender and number from its noun and case from its own clause; кто and что after тот and всё
conditional-by | The conditional with бы | grammar | B1 | past-tense-by-gender | cando.b1.grammar, cando.b1.speaking | Real если-conditions versus unreal ones with бы and the past form; polite wishes with бы
chtoby-clauses | чтобы | grammar | B1 | conditional-by, basic-subordination | cando.b1.grammar | Purpose with чтобы plus infinitive; wishes and requests about others with чтобы plus past form
reported-speech | Reported speech | grammar | B1 | basic-subordination | cando.b1.mediation, cando.b1.grammar | Tense kept from the original; ли for yes/no questions; что for statements, чтобы for requests
short-form-adjectives | Short-form adjectives | grammar | B1 | short-adjective-chunks, adjective-declension-full | cando.b1.grammar | Short forms as predicates, stress shifts, and meaning differences between short and long forms
numerals-in-cases | Numbers in all cases | grammar | B1 | full-noun-declension, numbers-with-nouns | cando.b1.grammar | Numbers with nouns in oblique cases, collective numbers for groups of people, оба/обе
indefinite-pronouns | -то, -нибудь and кое- | grammar | B1 | questions-and-question-words | cando.b1.grammar | Someone specific versus anyone at all, and кое- for "I know but won't say"
negative-pronouns | Negative pronouns | grammar | B1 | negation-ne-and-net, indefinite-pronouns | cando.b1.grammar | никто, ничего, нигде with не; некого, нечего, негде with an infinitive for "there is nobody to …"
verb-government | Verbs and the cases they take | grammar | B1 | full-noun-declension | cando.b1.grammar | Frequent verbs with fixed cases and prepositions (fear, help, be interested in, wait for, depend on), learnt as units
sya-passive | Passive with -ся | grammar | B1 | reflexive-sya-verbs | cando.b1.reading | Imperfective -ся verbs for processes without an agent, common in notices and news
time-and-concession-clauses | Time and concession clauses | grammar | B1 | basic-subordination, aspect-in-context | cando.b1.writing | пока, пока не, как только, после того как, перед тем как; хотя and несмотря на то что
genitive-of-negation-and-partitive | Genitive of negation and the partitive | grammar | B1 | genitive-uses | cando.b1.grammar | Genitive after negated verbs (fading in speech), the partitive for "some" with food and drink
placing-and-position-verbs | Placing and position verbs | grammar | B1 | aspect-pairs-intro, prepositional-full | cando.b1.speaking | класть/положить, ставить/поставить, вешать/повесить versus лежать, стоять, висеть, with accusative versus prepositional
word-order-information | Word order and new information | grammar | B1 | basic-subordination | cando.b1.grammar, cando.b1.listening | Free word order: what is new goes last, the topic first; neutral order and its spoken variants
pust-and-optative | пусть, пускай and wishes | grammar | B1 | full-imperative, conditional-by | cando.b1.grammar, cando.b1.speaking | Third-person commands and permission with пусть or пускай plus a present or perfective-future form; wishes with хоть бы, если бы and только бы; set toasts and greetings built on пусть, for recognition
modal-words-certainty | Parenthetical words of certainty | grammar | B1 | want-can-need, basic-subordination | cando.b1.grammar, cando.b1.writing | конечно, наверное, кажется, может быть, должно быть, вряд ли, видимо, по-моему: how sure the speaker is or whose view it is, and the commas that set them off
superlative-and-equality | Superlatives, equality and degree | grammar | B1 | comparatives, adjective-declension-full | cando.b1.grammar | такой же… как and так же… как for equality; the comparative with a genitive instead of чем; на with the accusative for the difference; всё and как можно with a comparative; the bookish superlative in -ейший/-айший and наи- for recognition
correlative-conjunctions | Paired conjunctions | grammar | B1 | everyday-connectors, negative-pronouns | cando.b1.writing, cando.b1.speaking | или… или, либо… либо, ни… ни (with не on the verb), не только… но и, как… так и, то… то, and зато for "but on the other hand"
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary, cando.b1.speaking | Jobs, workplaces, applications, schools and universities, exams and grades
technology-internet-vocab | Technology and the internet | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.online | Devices, apps, messengers and online services, with the English loans, their Russian gender and a flag where the consonant before е stays hard
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary, cando.b1.reading | Renting, flats, buildings, utilities and neighbours
everyday-admin-vocab | Everyday admin | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.reading | Documents, registration, banks, forms and official letters
false-friends | False friends | vocabulary | B1 | everyday-vocab | cando.b1.vocabulary | Words that look like words in the learner's language but differ in meaning, keyed by native language
prefix-verb-families | Verb families built with prefixes | vocabulary | B1 | aspect-pairs-intro, prefixed-motion-verbs | cando.b1.vocabulary | The recurring meanings of verb prefixes across families, to guess new verbs and their aspect partners
culture-bound-realia | Culture-bound words and in-law terms | vocabulary | B1 | family-vocab, food-drink-vocab | cando.b1.vocabulary, cando.b1.mediation | The separate word for each in-law (the husband's and the wife's parents and siblings), holidays and their customs, dacha and banya life, everyday realia of the Soviet and post-Soviet period, and religious calendar words, across the Russian-speaking world
rhythm-and-reduction | Rhythm and reduction in connected speech | pronunciation | B1 | vowel-reduction, intonation-constructions | cando.b1.phonology, cando.b1.listening | Stress-timed rhythm, clitics leaning on the next word, strong reduction far from the stress
fast-speech-forms | Fast-speech forms (recognition) | pronunciation | B1 | rhythm-and-reduction, everyday-spoken-forms | cando.b1.listening | Recognising the heavily reduced forms of fast speech (says, now, hello, the shortened patronymics); recognition only
prepositions-and-clitics-in-speech | Prepositions and не in one breath | pronunciation | B1 | rhythm-and-reduction, devoicing-and-assimilation | cando.b1.phonology, cando.b1.listening | Prepositions and не are said as one word with what follows: voicing assimilation across the join (в, с, к), the extra -о (во, со, ко) before some clusters, and stress moving onto a preposition or не in set pairs
discourse-particles | Spoken particles | phrasing | B1 | short-reactions, word-order-information | cando.b1.interaction, cando.b1.speaking | же, ведь, вот, ну, -то, ли, разве: where they sit and the attitude each adds
spoken-fillers | Spoken fillers | phrasing | B1 | short-reactions | cando.b1.interaction | Hesitation sounds and fillers that buy time and soften (short for "like", "so to say", "in short")
idioms | Common idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | High-frequency idioms from everyday conversation, taught as units with their register
sequencing-a-story | Telling a story in order | phrasing | B1 | aspect-in-context, time-and-concession-clauses | cando.b1.speaking, cando.b1.writing | Telling a story or film plot in order, with aspect carrying the sequence
expressing-opinion | Giving an opinion | phrasing | B1 | basic-subordination | cando.b1.speaking, cando.b1.online | Giving and asking for opinions with brief reasons
cause-and-consequence | Cause and consequence | phrasing | B1 | basic-subordination, time-and-concession-clauses | cando.b1.speaking, cando.b1.writing | Reasons and results with потому что, так как, поэтому and из-за versus благодаря
complaints-and-problems | Complaints and problems | phrasing | B1 | conditional-by, polite-requests | cando.b1.interaction | Explaining a problem, complaining politely and asking for a solution
hopes-plans-ambitions | Hopes, plans and ambitions | phrasing | B1 | chtoby-clauses, perfective-future | cando.b1.speaking | Hopes, plans and wishes with хочу, чтобы, собираюсь and мечтаю
online-comments-and-replies | Online comments and replies | phrasing | B1 | expressing-opinion | cando.b1.online | Commenting and replying online, asking for clarification
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point, reported-speech | cando.b1.mediation, cando.b1.reading | Passing on the information in a short, clear text on a familiar subject
checking-understanding | Checking understanding | phrasing | B1 | reported-speech | cando.b1.interaction, cando.b1.mediation | Repeating back, asking for repetition and confirming details
informal-go-between | Informal go-between | phrasing | B1 | relaying-the-main-point, ty-vs-vy | cando.b1.mediation | Relaying the main sense of what one person says to another in everyday situations
formal-register | Formal register | register | B1 | ty-vs-vy, names-and-patronymics | cando.b1.writing, cando.b1.interaction | Formal emails and letters: address by name and patronymic, Вы capitalised, set openings and closings
spoken-vs-written-russian | Spoken versus written Russian | register | B1 | everyday-spoken-forms, word-order-information | cando.b1.listening, cando.b1.reading | What changes between speech and writing: reduced forms, ellipsis, particles and word order in speech; participles and long sentences in writing
```

### B2 (36 concepts)

```concepts
active-participles | Active participles | grammar | B2 | relative-kotoryy, aspect-in-context | cando.b2.reading, cando.b2.grammar | -ущий/-ющий, -ащий/-ящий and -вший/-ший forms as compact relative clauses in news and writing; recognised first, then used
passive-participles | Passive participles and the short passive | grammar | B2 | active-participles, short-form-adjectives | cando.b2.grammar | -емый/-имый and -нный/-тый forms, and short passive participles for results on signs and in news
verbal-adverbs | Verbal adverbs | grammar | B2 | aspect-in-context | cando.b2.grammar, cando.b2.writing | Imperfective -я/-а for simultaneous actions; perfective -в/-вши/-ши, and -я on some prefixed verbs (the "having come/entered" type), for prior actions; the same-subject rule
three-passives | The three ways to say a passive | grammar | B2 | sya-passive, passive-participles | cando.b2.grammar | -ся verbs, short participles and the subjectless third-person plural, and when each is natural
aspect-nuances | Aspect nuances | grammar | B2 | aspect-in-context | cando.b2.grammar | The general-factual imperfective, the annulled result, and aspect with modal words
impersonal-infinitive-sentences | Impersonal and infinitive sentences | grammar | B2 | impersonal-states, aspect-in-context | cando.b2.grammar | Dative plus infinitive for "what am I to do", не plus infinitive for impossibility, impersonal verbs of state and accident
complex-conjunctions | Complex conjunctions | grammar | B2 | time-and-concession-clauses | cando.b2.writing | в связи с тем что, благодаря тому что, так как, поскольку, в то время как and their register
numerals-full | Numbers in full | grammar | B2 | numerals-in-cases | cando.b2.grammar | Full declension of compound numbers, полтора, approximation by inversion, and how numbers are read in news
verbal-prefix-meanings | Verbal prefixes beyond motion | grammar | B2 | prefix-verb-families | cando.b2.grammar, cando.b2.vocabulary | за-, раз-, до-, пере-, недо-, при-, вы- with -ся and their aspectual and lexical meanings
formal-prepositions | Formal prepositions | grammar | B2 | verb-government | cando.b2.reading | в течение, вследствие, в целях, согласно, по мере, в отличие от
emphatic-word-order | Word order for emphasis | grammar | B2 | word-order-information | cando.b2.speaking | Moving words for contrast and emphasis, working with intonation
reporting-in-the-news | Reporting in the news | grammar | B2 | reported-speech | cando.b2.mediation, cando.b2.listening | по словам, как сообщает, якобы and other ways the press marks a claim as someone else's
participle-or-kotoryy | Participle or который | grammar | B2 | active-participles | cando.b2.writing | Choosing a participle phrase or a который clause by register and sentence length
verbal-nouns-nominalisation | Verbal nouns and noun chains | grammar | B2 | full-noun-declension, verb-government | cando.b2.reading, cando.b2.grammar | Nouns from verbs in -ние, -тие, -ка and with no suffix; the verb's subject and object turned into genitives (the noun chains of news and official text); unpacking a chain into a clause
news-and-media-vocab | News and media | vocabulary | B2 | everyday-vocab | cando.b2.vocabulary, cando.b2.listening | Broadcast, press and online media vocabulary
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | Institutions, elections, law and social questions, in neutral wording
business-and-economy-vocab | Business and economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, the labour market, finance and trade
science-environment-vocab | Science and the environment | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | Climate, energy, health research and technology in the news
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary, cando.b2.reading | Literature, film, music, theatre and ballet, and reviews
word-building | Word building | vocabulary | B2 | prefix-verb-families | cando.b2.vocabulary, cando.b2.reading | Roots, prefixes and suffixes for understanding and forming new words
acronyms-and-stump-compounds | Acronyms and clipped compounds | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary, cando.b2.reading | Initialisms read as letters or as words, their gender and whether they decline, and compounds built from clipped word beginnings, as used in news, institutions and the workplace
stress-patterns-in-paradigms | Stress patterns across forms | pronunciation | B2 | mobile-word-stress, full-noun-declension | cando.b2.phonology | The main mobile stress patterns in nouns, verbs and short adjectives, so new forms are stressed right
contrastive-stress-intonation | Contrastive stress and intonation | pronunciation | B2 | intonation-constructions | cando.b2.phonology | Moving the main stress and pitch for contrast and correction
argument-connectors | Argument connectors | phrasing | B2 | complex-conjunctions | cando.b2.writing, cando.b2.speaking | Connectors for adding, contrasting, conceding and concluding
concession-and-opposition | Concession and opposition | phrasing | B2 | time-and-concession-clauses | cando.b2.speaking, cando.b2.writing | Conceding a point and setting out the opposite
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding | cando.b2.mediation, cando.b2.interaction | Inviting reactions, building on others' ideas and keeping a discussion moving
hedging-and-nuance | Hedging and nuance | phrasing | B2 | conditional-by, discourse-particles | cando.b2.speaking, cando.b2.interaction | Softening claims with бы, modal words and particles
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Linking contributions in online group work, handling disagreements
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion, conditional-by | cando.b2.interaction, cando.b2.online | Disagreeing directly but politely; direct disagreement is often normal and not rude among equals
reformulating | Reformulating | phrasing | B2 | checking-understanding | cando.b2.interaction, cando.b2.mediation | Saying it another way, clarifying and correcting yourself
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | reporting-in-the-news, summarising-a-short-text | cando.b2.mediation | Passing on detailed information and arguments from complex texts
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.writing, cando.b2.speaking | Introducing, developing and concluding an argument
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | verb-government | cando.b2.vocabulary, cando.b2.writing | Fixed verb-noun pairs, including the light-verb phrases of formal Russian
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Work emails, reports and applications: neutral tone and expected formulas
everyday-colloquial-russian | Everyday colloquial Russian | register | B2 | spoken-vs-written-russian, fast-speech-forms | cando.b2.listening, cando.b2.interaction | The colloquial layer of films and conversation: everyday slang, softened swearing substitutes, tag words and casual syntax
imperative-politeness-by-aspect | Politeness and aspect in commands | register | B2 | full-imperative, aspect-nuances | cando.b2.interaction | Why an imperfective imperative can be an invitation or rude depending on context, and the perfective a polite request or a sharp order
```

### C1 (27 concepts)

```concepts
participial-phrases-in-writing | Participial and adverbial phrases in writing | grammar | C1 | passive-participles, verbal-adverbs | cando.c1.writing, cando.c1.reading | Long participle and verbal-adverb phrases in academic and journalistic prose, read and written with correct punctuation
colloquial-syntax | Colloquial syntax | grammar | C1 | spoken-vs-written-russian, emphatic-word-order | cando.c1.listening | Ellipsis of verbs of motion and speech, nominative topics, and other features of relaxed speech, understood and used
punctuation-complex-sentences | Punctuation of complex sentences | grammar | C1 | relative-kotoryy, participial-phrases-in-writing | cando.c1.writing | Commas with participle phrases, introductory words and subordinate clauses; dashes and colons
agreement-edge-cases | Agreement edge cases | grammar | C1 | numerals-full | cando.c1.grammar | Agreement with numerals, quantity words and collective nouns, and masculine job titles used for women
rare-government-and-doublets | Rare government and variant forms | grammar | C1 | verb-government, full-noun-declension | cando.c1.grammar | Verbs and nouns with unusual case government, and variant endings with a difference in register
aspect-stylistics | Aspect for style | grammar | C1 | aspect-nuances | cando.c1.grammar, cando.c1.writing | The historic present, the imperfective of vivid narration and the perfective future of habitual action
academic-lexicon | Academic vocabulary | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | General academic vocabulary of reports, essays and lectures, many of Church Slavonic and international origin
proverbs-and-references | Proverbs and references | vocabulary | C1 | idioms | cando.c1.vocabulary, cando.c1.mediation | Proverbs and the quotations from films, cartoons and literature that people allude to
synonym-precision | Choosing the precise word | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.writing | Near-synonyms and their differences in meaning, register and collocation
slang-and-youth-lexicon | Slang and youth vocabulary | vocabulary | C1 | everyday-colloquial-russian | cando.c1.vocabulary, cando.c1.listening | Current informal words from vlogs, music and chats, with their age, region and how long they are likely to last
expressive-intonation | Expressive intonation | pronunciation | C1 | contrastive-stress-intonation | cando.c1.phonology, cando.c1.speaking | Intonation for surprise, irony, impatience and emphasis (IK-5 to IK-7)
regional-pronunciation-recognition | Regional pronunciation (recognition) | pronunciation | C1 | rhythm-and-reduction | cando.c1.listening | Northern full о, southern fricative г and the standard as spoken in different countries, followed without effort
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument, polite-disagreement | cando.c1.speaking, cando.c1.interaction | Arguing a case at length, anticipating objections and persuading
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation, cando.c1.online | Explaining cultural references to people who do not share them
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, discourse-particles | cando.c1.interaction | Natural use of idioms, particles and fixed expressions without visible searching
irony-and-understatement | Irony and understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.online | Recognising and using irony, understatement and the deadpan humour common in Russian speech
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group with open questions, summarising and weighing viewpoints
storytelling-and-anecdote | Storytelling and anecdote | phrasing | C1 | sequencing-a-story, aspect-stylistics | cando.c1.speaking | Telling a vivid story or anekdot with timing and the historic present
synthesis-of-sources | Synthesising sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.writing, cando.c1.mediation | Combining several sources into one account, attributing each claim
wordplay-and-humour | Wordplay and humour | phrasing | C1 | idioms, word-building | cando.c1.listening, cando.c1.reading | Puns, wordplay on aspect and prefixes, and the main comedy styles
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors, punctuation-complex-sentences | cando.c1.writing | Linking a long text with reference words, connectors and word order
register-switching | Register switching | register | C1 | formal-register, everyday-colloquial-russian | cando.c1.speaking, cando.c1.interaction | Moving smoothly between formal, neutral and colloquial Russian
online-tone-and-register | Online tone and register | register | C1 | informal-messages, formal-register | cando.c1.online | Adapting tone to platform, audience and ты or вы norms online
strong-language-awareness | Strong language | register | C1 | slang-and-youth-lexicon | cando.c1.vocabulary, cando.c1.listening | Recognising mat and other strong language, how strong each word is and where it is never acceptable; recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | participial-phrases-in-writing | cando.c1.reading | The conventions of literary prose and of quality journalism
bureaucratic-style | Official and bureaucratic style | register | C1 | professional-writing-register, participial-phrases-in-writing | cando.c1.reading, cando.c1.mediation | Reading official letters, contracts and notices with their noun chains and set phrases, and explaining them in plain Russian
mixed-speech-and-code-switching | Mixed speech and code-switching (recognition) | register | C1 | slang-and-youth-lexicon, regional-pronunciation-recognition | cando.c1.listening, cando.c1.mediation | Recognising Russian mixed with Ukrainian or Belarusian (surzhyk, trasianka), the English-heavy jargon of IT and marketing, and heritage speakers' Russian, described neutrally and never as errors to mock; recognition only
```

### C2 (17 concepts)

```concepts
older-and-church-slavonic-forms | Older, Church Slavonic and pre-1918 forms | grammar | C2 | participial-phrases-in-writing | cando.c2.reading | Recognising older forms in literature, religious and fixed expressions, and the pre-1918 spelling in old books and retro branding; recognition only
stylistic-word-order | Stylistic word order | grammar | C2 | emphatic-word-order, aspect-stylistics | cando.c2.writing, cando.c2.grammar | Marked orders for rhythm and emphasis across long sentences
orthography-and-norm-variants | Spelling norms and variants | grammar | C2 | punctuation-complex-sentences | cando.c2.writing | Norms and disputed points of spelling and stress, ё in careful text, and the dictionaries that settle them
connotation-and-nuance | Connotation and nuance | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The connotations of near-synonyms, including historically loaded words
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Rare, literary and dated words met in literature and essays
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.speaking | Full control of stress, rhythm and melody for fine distinctions
regional-accents | Regional accents | pronunciation | C2 | regional-pronunciation-recognition | cando.c2.listening, cando.c2.phonology | Following regional and national varieties of Russian at natural speed
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.reading, cando.c2.interaction | Understanding and making allusions and sophisticated wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding discussion of complex topics towards agreement
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, irony-and-understatement | cando.c2.mediation | Explaining how a text presents facts and arguments, including slant and irony
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance, discourse-particles | cando.c2.interaction, cando.c2.speaking | Conveying finer shades of meaning with particles, modifiers and degree words
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion, professional-writing-register | cando.c2.writing | Structure and style of reports, reviews, essays and complex letters
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings and emotional reactions online
self-repair-and-restructuring | Self-repair and restructuring | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.speaking | Restructuring around a difficulty so smoothly that listeners hardly notice
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, regional-pronunciation-recognition | cando.c2.listening, cando.c2.mediation | What regional, social, generational and national variation signals, presented without ranking speakers
institutional-and-diplomatic-register | Institutional and diplomatic register | register | C2 | bureaucratic-style | cando.c2.writing, cando.c2.online | The register of institutions, diplomacy and formal public speech
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation | Mediating between Russian-speaking and other communities: directness, smiling, hospitality, formality
```
