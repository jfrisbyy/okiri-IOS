# Twi (tw): concept map, A1 to C2

**Status:** proposal for owner review, 8 December 2026. Documents only; nothing here changes
code. It follows the structure of `docs/curriculum/can-do.md` §3 and cites only the can-do ids
of its §1. Each concept was worked backwards from a can-do to what Asante Twi needs to do it:
the subject prefixes and the split copula (*yɛ*, *wɔ*, *de*, *ne*), the aspect prefixes,
nasal negation, serial verbs, the body-part place words, focus with *na*, the tone system and
the greeting and respect system. It is not a translation of the French map. Claude drafted it
from reference grammars, general knowledge and three attested text samples read today. No
native speaker or Akan linguist has reviewed it, and it says so concept by concept.

**Revision (9 Dec 2026, session 8).** Completeness check against the languages-B checklist
(`docs/curriculum/notes/README.md` §5; findings in `docs/curriculum/notes/tw.md` §1). AI only:
no native speaker or Akan linguist has reviewed this revision either, and none is promised.
- **Added (8):** A2 `posture-verbs-location` (G1, G15: *gyina*, *si*, *te*, *hyɛ* are among
  the 30 most frequent words of the WAXAL Akan test transcripts [V computed]),
  `indefinite-pronouns-tw` (G9 negative pronouns, G14), `from-until-fi-kosi` (G15, G16 source
  and limit), `frequency-and-duration-tw` (G16); B1 `causative-ma` (G22), `purpose-clauses-tw`
  (G18), `verbal-nouns-tw` (G24, G26), `sentence-final-particles-tw` (G27, G23 hearsay).
- **Re-levelled (1):** `quantifiers-tw` B1 → A2. *Nyinaa*, *pii* and *kakra* are needed for
  A2 description and shopping, and *nyinaa* is in the top 40 of the WAXAL Akan test
  transcripts [V computed]; the checklist puts quantity at A1–A2 *(judgement)*.
- **Re-described (5):** `comparative-sen` (equality with *te sɛ*), `reflexive-ho` (reciprocal),
  `conjunctions-tw` (*nso*, the fifth most frequent word form in the WAXAL Akan test
  transcripts [V computed]), `big-numbers-and-years` (ordinals), `checking-understanding`
  (invented question removed).
- **Invented sentences removed.** Example-form cells that held composed Twi sentences marked
  [I] (for example under `svo-word-order`, `copula-ye`, `copula-wo-location-having`,
  `object-pronouns`, `habitual-present`, `benefactive-ma`, `possessive-dea`,
  `counterfactual-anka`) now show morphemes, function words or single citation forms only
  (`can-do.md` §3). Fixed greeting and courtesy formulas stay as citation forms. Attested
  [V-att] chunks are kept: they are quoted, not invented.
- No id renamed or removed. Counts: 195 → 203 concepts; level-up count 180 → 188; grammar
  58 → 66.
- **Correction (resolver, 9 Dec 2026):** the bullet above overstated the clean-up. Composed
  [I] strings were still left in example cells (*me bo afu*, *wɔ pon no so*, *me nua*,
  *me dea*, *Misusu sɛ …*, and inflected verbs punctuated as sentences). The resolver pass
  below replaced them with labels and morpheme splits.
- **[V computed]** in the new rows means counted on 9 December 2026 from the
  `transcription` column of WAXAL `aka_asr` test (`data/ASR/aka/aka-test-00000.parquet`,
  1,522 utterances, 33 speakers, 51,815 tokens after normalisation; method in `notes/tw.md`
  §4). The glosses and analyses are still [I].

**Resolver revision (9 Dec 2026, session 8).** Applies the findings of two independent AI
reviewers (`docs/curriculum/reviews/tw.md`). AI only: no native speaker or Akan linguist
checked this either. All Twi analyses added here are [I].
- **Added (2):** A1 `noun-possession-associative` (possessor noun + possessed noun, no
  linker); A2 `past-state-na` (clause-initial *na* puts a stative or progressive clause in the
  past).
- **Re-levelled (1):** `grammatical-tone` B1 → A2, because A2 negation and A1 prefix
  listening depend on it; it is now a prerequisite of `past-and-perfect-negation`.
- **Re-described:** `consecutive-clauses` (the consecutive prefix *a-* follows a future or
  progressive first verb; after a past every verb carries the past), `serial-verbs-basic`
  (the same rule at A2), `past-and-perfect-negation` (*a-* + nasal for the negative past;
  nasal + completive vowel for the negative perfect), `future-negative` (*re-* + nasal is
  also the negative progressive), `negation-nasal-prefix`, `question-intonation` and
  `yes-no-questions` (final lengthening on a low or falling pitch, not a rise),
  `independent-pronouns` (*ɛno* for things), `demonstratives-yi-saa` (*saa* is "so, such"),
  `two-level-tones` (downstep), `syllabic-nasals` (place of articulation),
  `modals-tumi-ese-se` (*hia*, *nim*), `verbal-nouns-tw`, `posture-verbs-location` (evidence
  wording), `simple-online-posts` and `introducing-yourself` (chunks before analysis).
- **Prerequisites added:** `syllabic-nasals` → `negation-nasal-prefix`; `grammatical-tone` →
  `past-and-perfect-negation`. `past-completive` now also serves `cando.a2.online`.
- **Example cells:** the remaining composed [I] strings became labels and morpheme splits.
- No id renamed or removed. Counts: 203 → 205 concepts; level-up count 188 → 190; grammar
  66 → 68.

**Launch level.** The owner decided on 8 December 2026 that Twi launches at full launch level,
with no beta label and content as immersive as French or Spanish. Nothing in this map is
labelled beta. Where the speech stack routes differently (no commercial voice in ElevenLabs,
no pronunciation scorer anywhere), see `docs/languages/tw.md`.

**Evidence tags.**
- **[V]** checked today (8 December 2026) against a source named in Sources.
- **[V-doc]** verified in an earlier Okiri study (the file is named).
- **[V-att WAX / AKN / FW2]** on an example form: the **spelling** is attested in a native text
  read today: the WAXAL `twi_tts` test transcripts (WAX), the akannews.com home page (AKN) or
  FineWeb-2 `twi_Latn` (FW2). The **gloss and the grammatical analysis are still [I]**.
- **[I]** from my own knowledge, not checked here.
- *(judgement)* marks a placement or design decision that is mine.
- **Every other Twi example form in this file is [I]**: unchecked against a source. It is
  checked by two independent AI reviewer passes against the references below when they can be
  opened, with unresolved points logged in `docs/curriculum/reviews/tw.md`. The forms
  are kept minimal: single words, prefixes and two- or three-word chunks. No invented dialogue
  is presented as authoritative. In line with `can-do.md` §3, prefixes, particles and function
  words appear as labels.

---

## Dialect, orthography and the code-switching decision

**Variety taught: Asante Twi as spoken in Kumasi and in Twi media.** Asante is the Akan
variety with the most speakers and the variety of Kumawood films, most Twi radio and TV, and
most Twi music [I]. The opportunity study recommends "Asante first; Akuapem and Fante for
recognition" [V-doc: `language-opportunity-research.md` §4.4]. Okiri says "Twi" in marketing,
where learners search for it, and "Twi (Akan)" in the language picker *(judgement;
judgement call 10)*.

**Akuapem Twi is noted, accepted and recognised, not taught for production.**
- **Why it matters:** Akuapem was the basis of the older written standard and of the most
  widely read Twi Bible, so much written Twi, church Twi and older literature looks
  Akuapem [I]. FineWeb-2's Twi web text is 82% Bible and Jehovah's Witness pages
  (Biblica 3,390 and jw.org 1,558 of 6,023 documents) [V, measured today], so a learner who
  reads Twi online meets that register first.
- **In grading:** Akuapem spellings and words are always accepted (for example *de* for Asante
  *deɛ*, *fi* for *firi*, *abien* for *mmienu*) [I for the pairs].
- **In teaching:** `akuapem-variant-recognition` (B2) and
  `biblical-and-literary-forms-recognition` (C1), both recognition only.
- **Fante and Bono:** recognition only (`fante-and-bono-recognition`, C1; `regional-accents`,
  C2). Fante is mutually intelligible with Twi but written differently [I]; it matters for
  music (Kofi Kinaata) and Cape Coast media.

**Orthography: the Unified Akan Orthography, as modern Asante writers use it.**
- **The standard.** A unified Akan orthography was agreed in 1978, but Asante, Akuapem and
  Fante spellings persist [V-doc: `language-opportunity-research.md` §4.4, S26].
- **Letters.** Seven written vowels including ɛ and ɔ; the digraphs ky, gy, hy, tw, dw, kw,
  gw, hw, nw, ny; no c, j, q, v, x, z outside loanwords [I].
- **Tone is not written.** Okiri writes no tone marks. Tone is taught by audio
  (`two-level-tones`, `grammatical-tone`), never tested by typing.
- **Asante spellings in Okiri's own text.** Okiri writes the Asante forms that native Asante
  writers use today: final -ɛ in *deɛ*, *berɛ*, *kaeɛ* and *-foɔ*, and *firi* [V-att WAX: all
  five forms occur in the WAXAL Twi transcripts; also AKN]. The written standard of school
  textbooks may differ in places [I]; judgement call 2.
- **Unicode.** Okiri stores ɛ as U+025B, ɔ as U+0254, Ɛ as U+0190 and Ɔ as U+0186. Real text
  uses look-alike characters, so the server normalises them before counting, glossing or
  grading [V, measured today]:

  | Look-alike | Code point | FineWeb-2 `twi_Latn` | Also seen in |
  |---|---|---|---|
  | Greek ε | U+03B5 | 2,060 | akannews.com (98 on the home page) |
  | ↄ (reversed c) | U+2184 | 843 | WAXAL `twi_tts` test transcripts |
  | ᴐ (small capital open o) | U+1D10 | 458 | akannews.com (36) |
  | ɜ (reversed epsilon) | U+025C | 24 | — |

  For scale, FineWeb-2 has 697,732 ɛ and 543,791 ɔ.
- **Chat spellings.** Online, Ghanaians often type *3* for ɛ (*y3* for *yɛ*: 72 occurrences in
  FineWeb-2 [V, measured]) and plain e and o for ɛ and ɔ [I]. The grader accepts these in
  chat-style answers at every level, and Okiri never writes them in its own text
  (`informal-messages`).
- **Apostrophes.** Contractions are written with ' or ’ (*n'ani* and *n’ani* both occur in WAX
  [V-att]); normalise to one.

**Twi with English: taught as real usage, with these rules** *(judgement)*:
1. **Frequency decides.** Everyday Twi, especially in Accra and among young people, mixes in
   English words: numbers and prices, technology, school and work words, and many
   adjectives [I; Forson 1979 studies Akan-English code-switching, not read]. Where natives
   normally use the English word, Okiri teaches it that way.
2. **Twi grammar carries the sentence.** English words take Twi prefixes and fit into Twi
   word order. The learner is never required to insert English, and pure Twi is never marked
   wrong.
3. **Register is taught explicitly:** `twi-english-everyday-mixing` (A1, mixing is normal),
   `code-switching-register` (B1, where it fits and where plain Twi is expected: elders,
   ceremonies, broadcast), `register-switching` (C1), `social-meaning-of-variation` (C2).
4. **Captions and tap-to-learn.** Captions keep English spans as spoken and tag them as English
   (`launch-languages.md` §2.5). Tap-to-learn targets Twi words; English spans are not counted
   as Twi vocabulary.
5. **Ghanaian Pidgin and street slang** (*chale* and the like) are recognition only
   (`youth-and-street-slang-recognition`, C1).

**Native languages served:** en, es, zh-Hans, hi, pt-BR, fr (contrast notes below).

**Heritage learners are the core audience.** The US has 141,000 home speakers of Twi/Akan
(Twi 115,000); England and Wales have 19,757 Akan main-language speakers and 112,866 people of
Ghanaian ethnicity [V-doc: `language-opportunity-research.md` S6, S7, S8]. Heritage learners
typically understand far more than they produce, know greetings and family words, and lack
aspect control, serial verbs, focus and confidence. They should place in through a level check
rather than start at A1 (judgement call 9). Kiri must never mock "broken Twi"
(`docs/languages/tw.md` §6).

**Reference descriptions.** No CEFR reference description exists for Twi or Akan that I know
of [I]. The ordering rests on:
- **FSI63:** Redden, J. E., Owusu, N. et al., *Twi Basic Course* (Foreign Service Institute,
  1963), an Asante Twi course. Bibliographic details checked [V]; the text was not read.
- **DOL88:** Dolphyne, F. A., *The Akan (Twi-Fante) Language: Its Sound Systems and Tonal
  Structure* (Ghana Universities Press, 1988) [I].
- **SCHFR68:** Schachter, P. & Fromkin, V., *A Phonology of Akan* (UCLA, 1968) [I].
- **OSAM:** Osam, E. K., on the Akan verbal and multi-verbal system and aspect [I].
- **BOA05:** Boadi, L. A., *Three Major Syntactic Structures in Akan* (2005) [I].
- **SAAH:** Saah, K. K., on Akan focus and questions [I].
- **CHR:** Christaller, J. G., *A Grammar of the Asante and Fante Language* (1875) and the
  *Dictionary of the Asante and Fante Language* (1881; 2nd ed. 1933) [I].
- **AGY:** Agyekum, K., on Akan verbal taboos, honorifics and personal names [I].
- **OBENG:** Obeng, S. G., on indirectness in Akan communication [I].
- **YANK95:** Yankah, K., *Speaking for the Chief* (1995), on royal oratory and proverbs [I].
- **FORSON79:** Forson, B., on Akan-English code-switching (1979) [I].
- **UAO78:** the 1978 Unified Akan Orthography [V-doc for its existence; text not read].
- **WAX, AKN, FW2:** the attested text samples described under Evidence tags [V].
- **University course order:** Asante Twi courses at US universities (Harvard's African
  Language Program lists Twi; Ohio University announced Asante Twi courses in 2025 [V, search
  results only]) for the A1–B1 order [I].
- **CEFR:** the shared communicative ids of `can-do.md` §2.

---

## Summary across levels

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 23 | 22 | 14 | 6 | 2 | 1 | 68 |
| Vocabulary | 15 | 11 | 7 | 7 | 4 | 2 | 46 |
| Pronunciation | 6 | 4 | 1 | 1 | 1 | 2 | 15 |
| Phrasing | 5 | 5 | 12 | 12 | 10 | 7 | 51 |
| Register | 4 | 4 | 4 | 3 | 6 | 4 | 25 |
| **All concepts** | 53 | 46 | 38 | 29 | 23 | 16 | 205 |
| **Counted for level-up** (excluding pronunciation, D8) | 47 | 42 | 37 | 28 | 22 | 14 | 190 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Greets correctly by time of day and age, gives name and day name, buys at a stall, asks the price, with help | Talks about the past and plans, uses serial verbs for bring, for and with, handles trotro and market, mixes English words like natives | Independent on familiar topics: focus, relatives, conditions, stories, kin terms, funerals and greetings formulas; follows slow radio | Follows Twi radio news and call-ins, argues politely, recognises proverbs and Akuapem forms | Fluent: Kumawood comedy, proverbs in use, anansesɛm, register switching, slang recognition | Understands everything, including Fante, royal oratory and wordplay; mediates between Ghana, the diaspora and outsiders |
| **Receptive vocabulary target, cumulative lemmas** (planning numbers, not measured) | ~900 | ~1,800 | ~2,800 | ~4,500 | ~6,500+ | ~9,000+ |
| **Feed media the learner can follow** | Learner-directed Twi, children's songs (Akan Tree TV, Kasa Kasa TV), slow cooking videos with strong visuals | Cooking, simple interviews, highlife and gospel with lyrics, short comedy clips | Talk shows, slow radio, Kumawood scenes, interviews | Twi TV and radio news (Adom, UTV, Kessben), call-in shows, full films | Fast comedy skits, drill and hiplife lyrics, panel debates, sermons | Anything: Fante and Bono radio, ceremonies, proverb-dense oratory |

**Total:** 205 concepts (195 before the 9 December 2026 revision, 203 after the author pass). Grammar is front-loaded: A1–B1 carry the prefixes, copulas,
aspect, negation, serial verbs, focus and relatives; B2 and up lean on register, proverbs and
phrasing, as in the Haitian Creole, Swahili and Tagalog maps *(judgement)*.

**Shared ids moved or added.**
- **Moved to A2:** `weather-vocab` and `clothing-vocab`, to keep A1 near 50 while the copula
  and prefix system gets room *(judgement)*.
- **Kept with a narrower job:** `question-intonation`. Yes/no questions are marked by
  intonation when *anaa* is left out [I].
- **Not used:** `false-friends` (no lexifier relationship with any of the six native
  languages).
- **Twi-specific additions:** `akan-day-names`, `counting-people-forms`,
  `time-of-day-greetings`, `respect-titles-and-elders`, `left-hand-etiquette`,
  `visiting-and-hospitality`, `abusua-and-kinship`, `life-events-vocab`,
  `condolence-and-congratulation`, `religious-expressions-in-speech`, `market-bargaining`,
  `chieftaincy-and-tradition-vocab`, `broadcast-twi-register`, `following-radio-call-ins`,
  `proverbs-recognition`, `proverbs-in-use`, `royal-and-ceremonial-oratory`; added 9 December
  2026: `posture-verbs-location`, `indefinite-pronouns-tw`, `from-until-fi-kosi`,
  `frequency-and-duration-tw`, `causative-ma`, `purpose-clauses-tw`, `verbal-nouns-tw`,
  `sentence-final-particles-tw`; added by the resolver the same day: `noun-possession-associative`,
  `past-state-na`.

---

## Level by level

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

**Setting adaptation:** the market stall and the chop bar, a trotro, a compound house in
Kumasi, a family visit in London or the Bronx; prices in cedis; addressing strangers and
elders by title.

- Grammar (23): `svo-word-order`, `subject-pronoun-prefixes`, `independent-pronouns`, `object-pronouns`, `possessive-pronouns`, `noun-possession-associative`, `copula-ye`, `copula-wo-location-having`, `copula-de-names`, `equative-ne`, `definite-no-indefinite-bi`, `demonstratives-yi-saa`, `noun-plural-prefixes`, `adjectives-after-noun`, `habitual-present`, `progressive-re`, `future-be`, `negation-nasal-prefix`, `imperatives-tw`, `question-words-tw`, `yes-no-questions`, `locative-postpositions`, `pe-want-se`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`, `counting-people-forms`, `akan-day-names`.
- Pronunciation (6): `open-vowels-e-o`, `alphabet-and-spelling-aloud`, `two-level-tones`, `digraph-consonants`, `syllabic-nasals`, `question-intonation`.
- Phrasing (5): `introducing-yourself`, `likes-and-dislikes`, `everyday-transactions`, `simple-online-posts`, `relaying-simple-information`.
- Register (4): `greetings-politeness`, `time-of-day-greetings`, `respect-titles-and-elders`, `twi-english-everyday-mixing`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `svo-word-order` | grammar | The basic order is subject, verb, object, with the subject pronoun written as a prefix on the verb; there are no noun classes or case endings | *me-* + verb + object (labels); *nsuo* [V-att WAX] | — | FSI63 [I]; OSAM [I] |
| `subject-pronoun-prefixes` | grammar | me-, wo-, ɔ-/o-, ɛ-/e-, yɛ-/ye-, mo-, wɔ-/wo- prefixed to the verb; one form for he and she; ɛ- for it | *mekɔ*, *wokɔ*, *ɔkɔ*, *yɛkɔ* [I] | `svo-word-order` | FSI63 [I]; DOL88 [I] |
| `independent-pronouns` | grammar | me, wo, ɔno, yɛn, mo, wɔn standing alone, in answers and for emphasis; ɔno for he or she; ɛno for a thing (it, that one) | *me*, *ɔno*, *wɔn*, *ɛno* [I] | `subject-pronoun-prefixes` | FSI63 [I] |
| `object-pronouns` | grammar | Object pronouns after the verb (me, wo, no, yɛn, mo, wɔn); no for him or her; a thing already mentioned is often left out | *no* (him, her) [I] | `subject-pronoun-prefixes` | FSI63 [I]; OSAM [I] |
| `possessive-pronouns` | grammar | me, wo, ne, yɛn, mo, wɔn before the noun; contracted to m', w', n' before a vowel | *me*, *ne* (labels); *w'anim* [V-att WAX], *n'ani* [V-att WAX] | `independent-pronouns` | FSI63 [I] |
| `noun-possession-associative` | grammar | Possessor noun before the possessed noun with no linking word; the possessed noun's tone may change; the same order builds compounds and the place words | possessor noun + possessed noun (labels) [I] | `possessive-pronouns`, `adjectives-after-noun` | FSI63 [I]; DOL88 [I]; added by the resolver, 9 Dec 2026 |
| `copula-ye` | grammar | Yɛ for who or what someone is and for qualities; negative nyɛ | *yɛ*, *nyɛ* [I]; *Ɛnyɛ* [V-att WAX] | `svo-word-order` | FSI63 [I]; BOA05 [I] |
| `copula-wo-location-having` | grammar | Wɔ for being somewhere and for having; the negative of both is nni | *wɔ*, *nni* [I]; *nni mu* [V-att WAX] | `copula-ye` | FSI63 [I]; BOA05 [I] |
| `copula-de-names` | grammar | De after din (name) to say what someone is called; the impersonal wɔfrɛ me for I am called | *din* + *de* (frame label) [I]; *no de Ama* [V-att WAX] | `copula-ye` | FSI63 [I] |
| `equative-ne` | grammar | Ne to identify (this is my brother, that is the money): an equative copula distinct from the conjunction ne | *Ɛno ne sika* [V-att WAX] | `copula-ye` | BOA05 [I] |
| `definite-no-indefinite-bi` | grammar | No after the noun phrase for a known thing; bi for a certain or some; no is also the object pronoun, so position tells them apart | *Gyata no* [V-att WAX], *Berɛ bi* [V-att WAX] | `svo-word-order` | FSI63 [I]; OSAM [I] |
| `demonstratives-yi-saa` | grammar | Yi or eyi (this) after the noun; no after the noun also serves as that when pointing; ɛno (that one) standing alone; saa (so, such, like that; saa … no, that very …); ha (here) and hɔ (there) | *nnawɔtwe yi* [V-att WAX], *wɔ hɔ* [V-att WAX] | `definite-no-indefinite-bi` | FSI63 [I] |
| `noun-plural-prefixes` | grammar | Plurals by prefix change (o-/ɔ- to a-, nasal n-/m-) and -foɔ for groups of people; many nouns do not change | *abofra/mmofra*, *onipa* / *nnipa* [V-att WAX], *Ghanafoɔ* [V-att WAX] | `definite-no-indefinite-bi` | CHR [I]; DOL88 [I] |
| `adjectives-after-noun` | grammar | Adjectives and numbers follow the noun, before no or yi: noun, adjective, number, determiner | *dua kɛseɛ* [V-att WAX] | `definite-no-indefinite-bi` | FSI63 [I]; BOA05 [I] |
| `habitual-present` | grammar | The unmarked verb for habits, states and general truths; it is not a progressive | *mekɔ* [I] | `subject-pronoun-prefixes` | OSAM [I]; DOL88 [I] |
| `progressive-re` | grammar | Re- between the subject prefix and the verb for an action in progress | *me-re-kɔ* [I]; *ɛredi* [V-att WAX] | `habitual-present` | OSAM [I] |
| `future-be` | grammar | Bɛ- for the future; me- plus bɛ- contracts to mɛ- in speech and writing | *mɛ-ba* [I]; *ɔbɛboa* [V-att WAX] | `habitual-present` | OSAM [I]; FSI63 [I] |
| `negation-nasal-prefix` | grammar | A nasal prefix that matches the following consonant (n-, m-) negates the verb: alone for the habitual and the imperative; with re- for the progressive and future, with a- for the past | *me-m-pɛ* [I]; *nkɔ afuom* [V-att WAX] | `habitual-present`, `syllabic-nasals` | DOL88 [I]; OSAM [I] |
| `imperatives-tw` | grammar | The bare verb for a command, n- for a negative command, ma yɛn- for let's (a fixed chunk here; its analysis is `causative-ma` at B1) | *bra*, *kɔ*, *ma yɛn-* [I] | `negation-nasal-prefix` | FSI63 [I] |
| `question-words-tw` | grammar | Ɛdeɛn or dɛn (what), hwan (who), ɛhe (where), daben (when), adɛn nti (why), sɛn (how), ahe (how much), bɛn (which); often followed by na | *Adɛn nti* [V-att WAX], *hwan* [V-att WAX], *ahe* [I] | `svo-word-order` | FSI63 [I]; SAAH [I] |
| `yes-no-questions` | grammar | Yes/no questions by statement order with a question ending (often a lengthened final vowel on a low or falling pitch, not a rise), optionally with final anaa; answers aane and daabi | *aane*, *daabi* [I] | `svo-word-order` | FSI63 [I]; DOL88 [I] |
| `locative-postpositions` | grammar | Place is expressed with wɔ and a body-part or place noun after the noun: on, in, under, behind, in front of, about, beside | *ne nkyɛn* [V-att WAX], *wɔ* … *so* (label) [I] | `copula-wo-location-having` | BOA05 [I]; OSAM [I] |
| `pe-want-se` | grammar | Pɛ with a noun, or with sɛ and a clause, for want to | *Sɛ wopɛ sɛ wokɔ* [V-att WAX] | `habitual-present` | FSI63 [I] |
| `everyday-vocab` | vocabulary | Core high-frequency words for people, objects and daily life from the spoken frequency list, including the English words Ghanaians use inside Twi | — | — | frequency list; CEFR |
| `numbers-time` | vocabulary | Numbers 1 to 100, telling the time with nnɔn, prices; English numbers are common in fast speech and are accepted | *mmienu* [V-att WAX], *nnum* [V-att WAX], *nnɔn nnum* [V-att WAX] | `everyday-vocab` | FSI63 [I]; WAX |
| `family-vocab` | vocabulary | Maame, papa or agya, nua (sibling, also cousin), ba, nana; the full matrilineal kin system comes at B1 | *nua* [I] | `everyday-vocab` | FSI63 [I] |
| `food-drink-vocab` | vocabulary | Ghanaian staples and drinks: fufu, banku, kenkey, ampesi, nkwan (soup), nsuo; dishes are usually named in Twi even in English | *nkwan* [V-att WAX], *nsuo* [V-att WAX] | `everyday-vocab` | frequency list; (judgement) |
| `home-vocab` | vocabulary | Fie (home), dan (room, house), compound house words, kitchen and yard | *fie*, *dan* [I] | `everyday-vocab` | FSI63 [I] |
| `colors-vocab` | vocabulary | The three core colour words (tuntum, fitaa, kɔkɔɔ), colours named after things, and English colour words in everyday use | *fitaa* [V-att WAX] | `everyday-vocab` | DOL88 [I]; (judgement) |
| `body-vocab` | vocabulary | Body parts, which also build place words (anim, akyi, so) and feeling idioms (ani, bo) | *nsa* [V-att WAX], *ani* [V-att WAX] | `everyday-vocab` | FSI63 [I] |
| `places-town-vocab` | vocabulary | Market (dwam, gua), lorry station, church, school, hospital, chop bar, Kumasi and Accra (Nkran) place names | *Nkran* [V-att WAX], *sukuu* [V-att WAX] | `everyday-vocab` | frequency list; (judgement) |
| `directions-vocab` | vocabulary | Left, right, straight ahead, near, far, turn; giving and following simple directions | *benkum* [V-att WAX], *nifa* [V-att WAX], *kɔ w'anim* [V-att WAX] | `places-town-vocab`, `locative-postpositions` | WAX; FSI63 [I] |
| `jobs-vocab` | vocabulary | Common jobs, many built with -ni (one person) and -foɔ (people), plus English job words | *akuafoɔ* [V-att WAX], *ɔkyerɛkyerɛni* [I] | `everyday-vocab` | FSI63 [I] |
| `days-months-seasons` | vocabulary | The seven days, the Akan month names (recognition) with English months in everyday use, and the rainy and dry seasons | *Dwoada* [V-att WAX], *Wukuada* [V-att WAX], *Fiada* [V-att WAX], *Memeneda* [V-att WAX] | `numbers-time` | WAX; (judgement) |
| `common-adjectives` | vocabulary | Big, small, good, bad, hot, sweet (dɛ), long, new, old | *kɛseɛ* [V-att WAX], *hye* [V-att WAX] | `everyday-vocab` | frequency list |
| `common-verbs` | vocabulary | The highest-frequency verbs: yɛ, wɔ, kɔ, ba, di, nom, hunu, pɛ, ka, te, tumi, nim | *hunuu* [V-att WAX], *kaa* [V-att WAX] | `everyday-vocab` | frequency list |
| `counting-people-forms` | vocabulary | People are counted with their own forms (baako, baanu, baasa …) instead of the ordinary numbers | *baanu* [V-att WAX] | `numbers-time` | CHR [I]; FSI63 [I] |
| `akan-day-names` | vocabulary | Every Akan has a day name for the weekday of birth (male and female forms: Kwadwo/Adwoa, Kofi/Afua, Kwame/Ama …); a common first question and a source of identity | *Ama* [V-att WAX] (Saturday, female), *Kofi*, *Afua* [I] | `days-months-seasons` | WAX; AGY [I] |
| `open-vowels-e-o` | pronunciation | a e ɛ i o ɔ u: ɛ and ɔ are separate letters with separate sounds, and swapping them changes words | *kɔ* vs *ko* [I] | — | UAO78 [I]; DOL88 [I] |
| `alphabet-and-spelling-aloud` | pronunciation | The Akan alphabet with ɛ and ɔ, how letters are named, and typing ɛ and ɔ on a phone keyboard | — | `open-vowels-e-o` | UAO78 [I] |
| `two-level-tones` | pronunciation | Twi has high and low tones, and a high can be stepped down (downstep); tone distinguishes words, is not written and is learnt by ear | — | `open-vowels-e-o` | DOL88 [I]; SCHFR68 [I] |
| `digraph-consonants` | pronunciation | Two-letter spellings for single sounds; tw, dw and hw sound close to ch, j and sh said with rounded lips | *Twi*, *dwom* 'song' [I] | `open-vowels-e-o` | DOL88 [I] |
| `syllabic-nasals` | pronunciation | M and n can be whole syllables with their own tone (negation, plurals); they take the place of articulation of the following consonant (m before p/b, n before t/d, ŋ before k/g) | *mmienu*, *nnum* [I] | `two-level-tones` | DOL88 [I] |
| `question-intonation` | pronunciation | Yes/no questions are often marked at the end by a lengthened final vowel on a low or falling pitch, not a rising one, layered over word tones; anaa is optional | — | `yes-no-questions`, `two-level-tones` | DOL88 [I]; (judgement) |
| `introducing-yourself` | phrasing | Name, day name, where you are from and live, what you do; origin and residence as fixed chunks before `from-until-fi-kosi` and `posture-verbs-location` | *din* + *de* (frame label) [I] | `copula-de-names`, `copula-ye`, `akan-day-names` | CEFR |
| `likes-and-dislikes` | phrasing | Saying what you like with pɛ and ɛyɛ me dɛ, and what you do not | *ɛyɛ me dɛ* [V-att WAX] | `pe-want-se`, `negation-nasal-prefix` | CEFR; WAX |
| `everyday-transactions` | phrasing | Asking the price, buying at a stall, small change, saying it is too much | *ahe* [I] | `question-words-tw`, `numbers-time` | CEFR; (judgement) |
| `simple-online-posts` | phrasing | Short greetings and comments in Twi as Ghanaians write them online, with ɛ and ɔ or their chat stand-ins; what they did and liked through two or three copied past chunks before the past is taught at A2 | — | `habitual-present`, `alphabet-and-spelling-aloud` | CEFR |
| `relaying-simple-information` | phrasing | Passing on a simple fact heard or read, and inviting someone to speak | — | `numbers-time`, `demonstratives-yi-saa` | CEFR |
| `greetings-politeness` | register | Wo ho te sɛn and its answers, medaase, mepa wo kyɛw, akwaaba, leave-taking; greeting before any request | *Wo ho te sɛn? Me ho yɛ.* *Medaase.* [I] | — | FSI63 [I]; AGY [I] |
| `time-of-day-greetings` | register | Morning, afternoon and evening greetings, answered with yaa plus a word chosen by the age and sex of the greeter (agya, ɛna, nua) | *Maakye!* *Yaa ɛna.* [I] | `greetings-politeness` | FSI63 [I]; AGY [I] |
| `respect-titles-and-elders` | register | Nana, agya, maame, wofa, auntie, opanin, owura and awuraa: addressing elders and strangers by title, never by bare name | *Nana*, *Wofa* [I]; *Nana* [V-att WAX] | `greetings-politeness`, `family-vocab` | AGY [I]; (judgement) |
| `twi-english-everyday-mixing` | register | English words inside Twi sentences are normal everyday speech (numbers, phones, school, work); the learner is never required to mix and pure Twi is never wrong | — | `everyday-vocab` | FORSON79 [I]; (judgement) |

**Placement notes.**
- The copula split (`copula-ye`, `copula-wo-location-having`, `copula-de-names`,
  `equative-ne`) is all A1 because the first conversation needs all four: who I am, where I
  live, what I am called, this is my sister *(judgement)*.
- `time-of-day-greetings` and `respect-titles-and-elders` are A1 because greeting wrongly is
  the first social error a heritage learner's family notices [I].
- `akan-day-names` and `counting-people-forms` are A1 vocabulary because both turn up in the
  first exchanges (what day were you born, how many children) [I].
- The past waits for A2, as in course order [I]; heritage learners will already recognise it.
  The "what they did" half of `cando.a1.online` is met at A1 by two or three high-frequency
  past forms taught as copied chunks inside `simple-online-posts` (recognition and copy, not
  analysed); `past-completive` also serves `cando.a2.online` *(judgement; resolver, 9 Dec
  2026)*.
- `noun-possession-associative` (added by the resolver) is A1 because family, home and names
  need possession between two nouns from the first lesson [I].

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1.

- Grammar (22): `past-completive`, `perfect-a`, `past-state-na`, `past-and-perfect-negation`, `future-negative`, `immediate-future-rebe`, `serial-verbs-basic`, `benefactive-ma`, `instrumental-de`, `comparative-sen`, `conjunctions-tw`, `complementiser-se`, `modals-tumi-ese-se`, `impersonal-wo-passive`, `itive-ventive-prefixes`, `possessive-dea`, `reflexive-ho`, `quantifiers-tw`, `posture-verbs-location`, `indefinite-pronouns-tw`, `from-until-fi-kosi`, `frequency-and-duration-tw`.
- Vocabulary (11): `shopping-money-vocab`, `big-numbers-and-years`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `nature-and-animals-vocab`, `clothing-vocab`, `weather-vocab`.
- Pronunciation (4): `vowel-harmony-atr`, `palatalisation-and-labialisation`, `contractions-in-fast-speech`, `grammatical-tone`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (4): `polite-requests`, `informal-messages`, `left-hand-etiquette`, `visiting-and-hospitality`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `past-completive` | grammar | The past by a lengthened final vowel, and in Asante a final -ɛ/-eɛ when the verb ends the clause | *kɔɔ* [V-att WAX], *kaeɛ* [V-att WAX], *kɔeɛ* [V-att WAX] | `habitual-present` | OSAM [I]; DOL88 [I] |
| `perfect-a` | grammar | A- before the verb for a completed action that matters now; 3rd person singular wa- | *wadi* [V-att WAX], *agye din* [V-att WAX] | `past-completive` | OSAM [I] |
| `past-state-na` | grammar | Na at the start of a clause with a present, stative or progressive verb places it in the past: was doing, was at, had, used to; told apart from na (and) and focus na | *na* + clause (label) [I] | `progressive-re`, `copula-wo-location-having` | OSAM [I]; BOA05 [I]; added by the resolver, 9 Dec 2026 |
| `past-and-perfect-negation` | grammar | Negative past: a- + nasal + root, with no past suffix. Negative perfect: nasal + root + the completive vowel (Asante -eɛ when clause-final). The a- and the suffix swap places relative to the positive forms; taught with audio | *ma-n-kɔ* 'I didn't go' [I]; *a-*, *N-*, *-eɛ* (labels) [I] | `past-completive`, `perfect-a`, `negation-nasal-prefix`, `grammatical-tone` | OSAM [I]; DOL88 [I] |
| `future-negative` | grammar | Re- + nasal: the negative of both the progressive and the future (is not / will not), told apart by context and time words; never bɛ- + nasal | *me-re-n-kɔ* [I] | `future-be`, `negation-nasal-prefix`, `progressive-re` | OSAM [I] |
| `immediate-future-rebe` | grammar | Rebɛ- for an action about to happen or intended | *ɔrebɛkyere* [V-att WAX] | `progressive-re`, `future-be` | OSAM [I] |
| `serial-verbs-basic` | grammar | Two or more verbs in a row with one subject do the work of prepositions and compound verbs (take-come = bring); after a future or progressive first verb the later verbs take the consecutive prefix a-, after a past each verb carries the past | *fa … bra* [I]; *fa w'ani kyerɛ* [V-att WAX] | `habitual-present`, `past-completive` | OSAM [I]; BOA05 [I] |
| `benefactive-ma` | grammar | Ma (give) after the main verb for doing something for someone | *ma* [I] | `serial-verbs-basic` | OSAM [I] |
| `instrumental-de` | grammar | De (take) before the main verb for an instrument or for the thing moved | *de ne nsa* [V-att WAX] | `serial-verbs-basic` | OSAM [I]; BOA05 [I] |
| `comparative-sen` | grammar | X is bigger than Y with sen (exceed) or kyɛn; the superlative with sen biara; equality and likeness (as … as, like) with sɛ and te sɛ | *ɛkyɛn* [V-att WAX]; *sen biara*, *te sɛ* [I] | `adjectives-after-noun`, `copula-ye` | FSI63 [I]; BOA05 [I] |
| `conjunctions-tw` | grammar | Ne (and, with) joins nouns; na joins clauses; nso (also, and too); nanso (but), anaa (or), enti (so) | *nso* [V computed: WAXAL, rank 5]; *nanso* [V-att WAX], *anaa* [V-att WAX], *enti* [V-att WAX] | `svo-word-order` | FSI63 [I]; WAX |
| `complementiser-se` | grammar | Sɛ after saying, knowing, thinking and wanting | *kaa sɛ* [V-att WAX], *kyerɛ sɛ* [V-att WAX] | `pe-want-se` | BOA05 [I] |
| `modals-tumi-ese-se` | grammar | Tumi for can and be able; nim for know how to; ɛsɛ sɛ for must and should; ɛnsɛ sɛ for must not; hia and ɛhia sɛ for need and it is necessary | *Ɛsɛ sɛ* [V-att WAX], *ɛbɛtumi* [V-att WAX] | `complementiser-se` | FSI63 [I] |
| `impersonal-wo-passive` | grammar | Twi has no passive form; wɔ- (they) does the job: they called me = I was called | *Wɔwoo me Dwoada* [V-att WAX] | `past-completive`, `object-pronouns` | BOA05 [I] |
| `itive-ventive-prefixes` | grammar | Prefixes for going somewhere or coming here to do something | *kɔhwɛ* 'go and see' [I]; *akɔto* [V-att WAX] | `serial-verbs-basic` | OSAM [I] |
| `possessive-dea` | grammar | Dea or deɛ after a possessor for mine, yours, Kofi's | *dea*, *deɛ* [I] | `possessive-pronouns` | FSI63 [I] |
| `reflexive-ho` | grammar | Possessive plus ho for myself, himself; the same ho is in wo ho te sɛn; each other with the plural possessive plus ho, often repeated | *ne ho* [V-att WAX] | `possessive-pronouns`, `object-pronouns` | CHR [I]; FSI63 [I] |
| `quantifiers-tw` | grammar | Nyinaa, biara, pii, kakra, bi and their order after the noun | *nyinaa* [V-att WAX], *biara* [V-att WAX], *pii* [V-att WAX], *kakra* [V-att WAX] | `definite-no-indefinite-bi` | FSI63 [I]; WAX; re-levelled from B1, 9 Dec 2026 |
| `posture-verbs-location` | grammar | Where people and things are is often said with a posture or state verb (sit, stand, lie, be placed, be inside), usually in the perfect or progressive, followed by a place word; wɔ is the neutral form, the posture verb the more specific one for physical position [I] | *gyina*, *si*, *te*, *hyɛ* [V computed: top-30 word forms in the WAXAL `aka_asr` test transcripts; senses not disambiguated, and the picture-description corpus inflates location talk]; *da* [I] | `copula-wo-location-having`, `locative-postpositions`, `perfect-a` | OSAM [I]; WAXAL (counted) |
| `indefinite-pronouns-tw` | grammar | Obi (someone), biribi (something), baabi (somewhere) and their biara forms (anyone, anything, anywhere, every); with a negated verb they mean nobody, nothing, nowhere; hwee (nothing at all) and da (never) need the negative verb | *obi*, *biara* [V computed: WAXAL]; *biribi*, *baabi*, *hwee* [I] | `negation-nasal-prefix`, `quantifiers-tw` | FSI63 [I]; CHR [I] |
| `from-until-fi-kosi` | grammar | Source and limit with serial verbs: fi or firi (leave, come from) before the starting point and kɔsi (reach) before the end point, for place and for time | *firi*, *fi* [V computed: WAXAL]; *kɔsi* [I] | `serial-verbs-basic`, `locative-postpositions` | OSAM [I]; BOA05 [I] |
| `frequency-and-duration-tw` | grammar | How often (da biara, ɛtɔ da, mprɛ plus a number) and how long (a number of days, weeks or years with kyɛ or di), with the time adverbs for today, yesterday and tomorrow | *kyɛ* [V computed: WAXAL]; *mprɛ*, *nnɛ*, *ɔkyena* [I] | `numbers-time`, `quantifiers-tw` | FSI63 [I] |
| `shopping-money-vocab` | vocabulary | Cedis and pesewas, market words, and the habit of counting money in old cedis (thousands) that learners must decode | *sidi* [V-att WAX], *mpɛsewa* [V-att WAX] | `numbers-time`, `everyday-transactions` | WAX; (judgement) |
| `big-numbers-and-years` | vocabulary | Tens, ɔha (100), apem (1,000) and how years are read; ordinals (the first, the second) with di kan and ɛtɔ so; English is common for long numbers and is accepted | *aduasa* [V-att WAX], *apem* [V-att WAX]; *ɛtɔ so* [I] | `numbers-time` | WAX; FSI63 [I] |
| `travel-transport-vocab` | vocabulary | Trotro, taxi, lorry station, mate, fare, stop here | *trotro* [I] | `places-town-vocab` | (judgement) |
| `health-vocab` | vocabulary | Common illnesses, pain, hospital and pharmacy words | *yareɛ* [I] | `body-vocab` | frequency list |
| `daily-routine-vocab` | vocabulary | Waking, bathing, eating, work, school, going to bed | — | `common-verbs` | CEFR |
| `leisure-sports-vocab` | vocabulary | Football (Black Stars, Asante Kotoko), music, church activities, funerals and festivals as social life | *Asamoa Gyan* [V-att WAX] | `common-verbs` | (judgement) |
| `describing-people` | vocabulary | Appearance and character words; tenten (tall), tia (short), personality words | *tenten* [I]; *atenten* [V-att WAX] (plural) | `common-adjectives` | frequency list |
| `feelings-vocab` | vocabulary | Feelings are said with body parts: ani agye (eyes got: be happy), bo afu (chest swelled: be angry), werɛ ahow (be sad) | *n'ani agye* [V-att WAX]; *bo* + *a-* + *fu* (chunk label) [I] | `body-vocab` | AGY [I]; WAX |
| `nature-and-animals-vocab` | vocabulary | Animals of the folktales and the farm, trees, rivers, forest | *Gyata* [V-att WAX], *aboa* [V-att WAX] | `everyday-vocab` | WAX |
| `clothing-vocab` | vocabulary | Clothes, cloth (ntoma), kente, and the verbs for wearing | *atade* [V-att WAX] | `everyday-vocab` | (judgement) |
| `weather-vocab` | vocabulary | Sun, rain, heat, cold and wind as said on radio and in conversation | *nsuo bɛtotɔ* [V-att WAX], *ewiem* [V-att WAX] | `days-months-seasons` | WAX |
| `vowel-harmony-atr` | pronunciation | Prefix vowels change with the root vowel (o-/ɔ-, e-/ɛ-, ye-/yɛ-); hearing it helps spelling and recognition | *ɔkɔ* vs *odi* [I] | `open-vowels-e-o`, `subject-pronoun-prefixes` | DOL88 [I]; SCHFR68 [I] |
| `palatalisation-and-labialisation` | pronunciation | k, g, h before front vowels and the rounded tw, dw, hw; Asante pronunciation of them | — | `digraph-consonants` | DOL88 [I] |
| `contractions-in-fast-speech` | pronunciation | mɛ- from me-bɛ-, m'/w'/n' before vowels, dropped vowels between words in fast speech | *mɛkɔ* [I]; *w'anim* [V-att WAX] | `future-be`, `possessive-pronouns` | DOL88 [I] |
| `grammatical-tone` | pronunciation | Forms that differ only by tone, such as some aspect and negative forms, the optative against the negative, and the 3rd person plural against the 2nd singular prefix; learnt from audio | — | `two-level-tones`, `past-completive` | DOL88 [I]; OSAM [I]; re-levelled from B1, 9 Dec 2026 |
| `everyday-connectors` | phrasing | Na, afei (then), enti, nanso and ɛfiri sɛ to join simple sentences | *afei* [V-att WAX], *ɛfiri sɛ* [V-att WAX] | `conjunctions-tw` | CEFR; WAX |
| `invitations-and-arrangements` | phrasing | Inviting, accepting, declining politely, fixing a time and place | *ma yɛn-* [I] | `imperatives-tw`, `future-be` | CEFR |
| `online-transactions` | phrasing | Mobile money (MoMo) and ordering online, where Twi and English mix | *MoMo* [I] | `shopping-money-vocab` | CEFR; (judgement) |
| `relaying-the-main-point` | phrasing | Passing on the gist of a short message or announcement with ka sɛ | *kaa sɛ* [V-att WAX] | `complementiser-se` | CEFR |
| `group-task-language` | phrasing | Asking what others think, suggesting, agreeing who does what | — | `imperatives-tw`, `modals-tumi-ese-se` | CEFR |
| `polite-requests` | register | Mepa wo kyɛw, mesrɛ wo, softening a request, and asking through the right person | *Mepa wo kyɛw.* [I] | `greetings-politeness`, `benefactive-ma` | AGY [I] |
| `informal-messages` | register | How Twi is typed in chats: 3 for ɛ, c or ) for ɔ, dropped accents, English mixed in; read it, write either way | *y3* [V-att FW2] for *yɛ* (chat) | `simple-online-posts`, `twi-english-everyday-mixing` | FW2 (measured); (judgement) |
| `left-hand-etiquette` | register | Giving, receiving, waving and pointing with the left hand is rude; the apology when it cannot be helped | *benkum* [I] | `respect-titles-and-elders` | AGY [I]; (judgement) |
| `visiting-and-hospitality` | register | Calling agoo at the door (answer: amee), being welcomed, being offered water, stating your mission after greetings | *Agoo! Amee.* [I] | `greetings-politeness` | AGY [I]; (judgement) |

**Placement notes.**
- **Serial verbs at A2.** They replace prepositions (for, with, to), so A2 transactions cannot
  be done without `serial-verbs-basic`, `benefactive-ma` and `instrumental-de`. The longer
  series waits for B2 *(judgement)*.
- **Negative past and perfect** (`past-and-perfect-negation`) need audio: the negative past
  takes *a-* + nasal and the negative perfect nasal + completive vowel, and tone also changes
  [I]. Judgement call 1. `grammatical-tone` is re-levelled here from B1 (resolver, 9 Dec 2026)
  so that the tone contrasts these forms depend on are taught first.
- `past-state-na` (added by the resolver) is A2 because the past of states (was at, had) and
  the past progressive have no other productive form, and narrative uses it constantly [I].
- `informal-messages` is A2 so that learners can read the comments under the videos they
  watch.
- **Added 9 December 2026:** `posture-verbs-location` because describing where things are is
  an A2 task and *gyina*, *si*, *te* and *hyɛ* are top-30 word forms in the WAXAL Akan test
  transcripts [V computed; senses not disambiguated, picture-description corpus]; `indefinite-pronouns-tw`, `from-until-fi-kosi` and
  `frequency-and-duration-tw` because the checklist items G9, G15 and G16 had no concept;
  `quantifiers-tw` re-levelled here from B1 *(judgement)*.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1.

- Grammar (14): `relative-clauses-a-no`, `focus-na`, `topic-dee`, `conditionals-se-a`, `counterfactual-anka`, `reported-speech-se`, `consecutive-clauses`, `negation-in-serial-verbs`, `adverbial-clauses`, `optative-subjunctive`, `causative-ma`, `purpose-clauses-tw`, `verbal-nouns-tw`, `sentence-final-particles-tw`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `housing-vocab`, `everyday-admin-vocab`, `ideophones-and-intensifiers`, `abusua-and-kinship`, `life-events-vocab`.
- Pronunciation (1): `nasalised-vowels`.
- Phrasing (12): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`, `market-bargaining`.
- Register (4): `formal-register`, `code-switching-register`, `condolence-and-congratulation`, `religious-expressions-in-speech`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `relative-clauses-a-no` | grammar | The relative marker a after the noun and no closing the clause, with a pronoun left in place where needed | *asɛm a ɔkaeɛ no* [V-att WAX] | `conjunctions-tw`, `definite-no-indefinite-bi` | SAAH [I]; BOA05 [I] |
| `focus-na` | grammar | Putting a word first followed by na to stress it (it is Accra that …), also used with question words | *Nkran na Ɔmampanin te* [V-att WAX] | `relative-clauses-a-no`, `question-words-tw` | SAAH [I]; BOA05 [I] |
| `topic-dee` | grammar | Deɛ after a word to make it the topic or contrast it (as for me …) | *deɛ* [I] | `focus-na` | BOA05 [I]; (judgement) |
| `conditionals-se-a` | grammar | Sɛ at the start and a at the end of the condition, for if and whenever | *Sɛ wopɛ sɛ wokɔ* [V-att WAX] | `complementiser-se` | BOA05 [I]; WAX |
| `counterfactual-anka` | grammar | Anka for what would happen or would have happened | *anka* [I] | `conditionals-se-a` | OSAM [I] |
| `reported-speech-se` | grammar | Reporting statements and questions with ka sɛ and bisa sɛ, with pronoun shifts | *kaa sɛ* [V-att WAX] | `complementiser-se` | BOA05 [I] |
| `consecutive-clauses` | grammar | In a verb series or chain whose first verb is future, progressive or another non-past form, the following verbs take the consecutive prefix a-; after a past first verb, each verb carries the past; na links the clauses of a story | *na ɔyii ne nsa* [V-att WAX] | `serial-verbs-basic`, `past-completive` | OSAM [I] |
| `negation-in-serial-verbs` | grammar | In a negative serial construction the negation shows on more than one verb | — | `serial-verbs-basic`, `negation-nasal-prefix` | OSAM [I] |
| `adverbial-clauses` | grammar | Berɛ a (when), ɛfiri sɛ and ɛsiane sɛ (because), ansa na (before), … akyi (after) | *ɛsiane sɛ* [V-att WAX], *ɛfiri sɛ* [V-att WAX] | `conditionals-se-a` | BOA05 [I]; WAX |
| `optative-subjunctive` | grammar | The n- form for wishes, third-person commands and blessings | *ɔ-m-mra* [I] | `imperatives-tw` | OSAM [I] |
| `causative-ma` | grammar | Ma before a person and a verb in its n- (optative) form for make, let or cause someone to do something; told apart from benefactive ma after the main verb | *ma* [I] | `benefactive-ma`, `optative-subjunctive` | OSAM [I]; BOA05 [I] |
| `purpose-clauses-tw` | grammar | Purpose with sɛdeɛ (so that) plus a future or optative verb, with ama (so that, literally it gives) and with the go-and and come-and prefixes; result with enti and ama | *sɛdeɛ*, *ama* [I] | `causative-ma`, `complementiser-se` | BOA05 [I]; (judgement) |
| `verbal-nouns-tw` | grammar | Nouns from verbs and verb phrases with an a- or n- prefix, sometimes with doubling or a suffix, for the act or result of doing (learning, eating); they fill the role an infinitive has in English | *adesua* [V-att WAX]; *adidi* [I] | `noun-plural-prefixes`, `serial-verbs-basic` | CHR [I]; DOL88 [I] |
| `sentence-final-particles-tw` | grammar | Clause-final particles that soften, urge or show attitude (o, oo, ɛ, anaa as a tag), told apart from the a that closes conditions and relatives; wɔse (they say) for hearsay; much of the meaning is in tone and length | *anaa* [V-att WAX]; *o*, *oo*, *wɔse* [I] | `yes-no-questions`, `conjunctions-tw` | SAAH [I]; (judgement) |
| `work-and-study-vocab` | vocabulary | Work, trading, farming and school words; much office vocabulary is English | *adwuma* [V-att WAX], *adesua* [V-att WAX] | `jobs-vocab` | frequency list |
| `technology-internet-vocab` | vocabulary | Mostly English words inside Twi grammar (phone, data, WhatsApp), with the few Twi terms in use | *intanɛt* [V-att AKN] | `twi-english-everyday-mixing` | AKN; (judgement) |
| `housing-vocab` | vocabulary | Rent, compound house, landlord, building and land | *fie wura* [I] | `home-vocab` | (judgement) |
| `everyday-admin-vocab` | vocabulary | Ghana Card, forms, bank and MoMo, the assembly; mostly English terms | — | `work-and-study-vocab` | (judgement) |
| `ideophones-and-intensifiers` | vocabulary | Paa, koraa, yie, dodo and sound-symbolic words that intensify one adjective or verb each | *koraa* [V-att WAX], *yie* [V-att WAX], *dennennen* [V-att WAX] | `common-adjectives` | DOL88 [I]; WAX |
| `abusua-and-kinship` | vocabulary | Abusua (matrilineal clan), wofa (mother's brother), nua for siblings and cousins, and why my sister may be a cousin | *abusua* [V-att WAX] | `family-vocab` | AGY [I]; (judgement) |
| `life-events-vocab` | vocabulary | Ayie (funeral), aware (marriage), abadinto (naming), and what is said at each | *ayie* [I] | `abusua-and-kinship` | AGY [I] |
| `nasalised-vowels` | pronunciation | Vowels said through the nose, often not shown in spelling, which can change the word | — | `open-vowels-e-o` | DOL88 [I] |
| `spoken-fillers` | phrasing | Fillers and backchannels heard in conversation and radio (ɛhɛ, saa?, na …, wate?) | *wate?* 'do you understand?' [I] | `conjunctions-tw` | frequency list; (judgement) |
| `idioms` | phrasing | Everyday idioms built on ani, bo, tirim, ano and other body parts; only attested idioms are taught | *n'ani agye* [V-att WAX] | `feelings-vocab` | AGY [I] |
| `sequencing-a-story` | phrasing | Telling a story or film plot in order with afei, na, ɛno akyi | *afei* [V-att WAX] | `consecutive-clauses`, `adverbial-clauses` | CEFR |
| `expressing-opinion` | phrasing | Me deɛ, misusu sɛ, ɛyɛ me sɛ: giving and asking opinions with reasons | *susu* + *sɛ* (frame label) [I] | `complementiser-se` | CEFR |
| `cause-and-consequence` | phrasing | Ɛfiri sɛ, ɛsiane sɛ, enti, ɛno nti for reasons and results | *ɛno nti* [V-att WAX] | `adverbial-clauses` | CEFR; WAX |
| `complaints-and-problems` | phrasing | Explaining a problem to a trotro mate, a seller or a landlord without causing offence | — | `polite-requests`, `past-completive` | CEFR; (judgement) |
| `hopes-plans-ambitions` | phrasing | Plans and hopes, with Nyame pɛ a (God willing) as a natural add-on | *Sɛ Nyame pɛ a* [I] | `future-be`, `pe-want-se` | CEFR |
| `online-comments-and-replies` | phrasing | Writing and reading comments under Ghanaian videos and posts, including the humour and the mixing | — | `informal-messages` | CEFR |
| `summarising-a-short-text` | phrasing | Giving the main points of a short Twi text or radio item in Twi or English | — | `reported-speech-se` | CEFR |
| `checking-understanding` | phrasing | Wate? (do you understand?), asking what a word means and asking for repetition, and repeating back to check | *Wate?* [I] | `question-words-tw` | CEFR |
| `informal-go-between` | phrasing | Relaying between a Twi-speaking elder and an English-speaking relative, a common heritage role | — | `reported-speech-se` | CEFR; (judgement) |
| `market-bargaining` | phrasing | Haggling at the market: asking for a reduction, the seller's routines, closing the deal | — | `shopping-money-vocab`, `polite-requests` | (judgement) |
| `formal-register` | register | Speech to elders, chiefs and officials: fuller forms, titles, less English, indirect requests | — | `respect-titles-and-elders`, `polite-requests` | AGY [I] |
| `code-switching-register` | register | Where mixing is normal (Accra, youth, work, radio) and where plain Twi is expected (elders, ceremonies) | — | `twi-english-everyday-mixing` | FORSON79 [I]; (judgement) |
| `condolence-and-congratulation` | register | Ayekoo (well done) and its answer, damirifa due (condolences), afenhyia pa (season's greetings), and when each is said | *Ayekoo! Yaa yie.* [I] | `life-events-vocab` | AGY [I] |
| `religious-expressions-in-speech` | register | Nyame adom, Nyame nhyira wo, Awurade: formulas as common in speech as in church, taught as culture, not devotion | *awurade* [V-att FW2], *onyankopɔn* [V-att FW2] | `greetings-politeness` | FW2 (measured); (judgement) |

**Placement notes.**
- Focus with *na* and relative clauses are B1 because radio and storytelling use them
  constantly and they are needed to tell a story [I].
- `abusua-and-kinship` and `life-events-vocab` are B1, not A2: kin terms beyond the nuclear
  family and funeral talk are what heritage learners most want to follow in family
  conversation *(judgement)*.
- `religious-expressions-in-speech` is register, not vocabulary: the formulas are social
  routines [I].
- **Added 9 December 2026:** `causative-ma` (G22: Twi's causative is a serial *ma*, the voice
  change learners need after the impersonal passive), `purpose-clauses-tw` (G18),
  `verbal-nouns-tw` (G24: Twi has no infinitive) and `sentence-final-particles-tw` (G27; also
  the hearsay *wɔse*, the nearest thing to an evidential, G23) *(judgement)*.

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1.

- Grammar (6): `verb-reduplication`, `adjective-plural-agreement`, `complex-serial-constructions`, `emphasis-particles`, `aspect-choice-in-narrative`, `akuapem-variant-recognition`.
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `chieftaincy-and-tradition-vocab`.
- Pronunciation (1): `downstep-and-sentence-melody`.
- Phrasing (12): `argument-connectors`, `structuring-an-argument`, `hedging-and-nuance`, `polite-disagreement`, `concession-and-opposition`, `reformulating`, `relaying-detailed-arguments`, `facilitating-a-discussion`, `online-collaboration`, `verb-noun-collocations`, `proverbs-recognition`, `following-radio-call-ins`.
- Register (3): `professional-writing-register`, `broadcast-twi-register`, `indirectness-and-face`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `verb-reduplication` | grammar | Doubled verb roots for repeated, scattered or intense action | *guguu* [V-att WAX], *tiatiaa* [V-att WAX], *gyinagyina* [V-att WAX] | `serial-verbs-basic` | DOL88 [I]; WAX |
| `adjective-plural-agreement` | grammar | Adjectives that take a plural form or doubling with a plural noun | *akɛseɛ* [V-att WAX], *atenten* [V-att WAX], *nketenkete* [V-att WAX] | `adjectives-after-noun`, `noun-plural-prefixes` | CHR [I]; WAX |
| `complex-serial-constructions` | grammar | Three or more verbs for purpose, direction and result in one clause | *de rekɔ* [V-att WAX] | `serial-verbs-basic`, `instrumental-de`, `benefactive-ma` | OSAM [I] |
| `emphasis-particles` | grammar | Particles for exactly, even, as for and at all, and how they shift emphasis | *saa ara* [V-att WAX] | `focus-na`, `topic-dee` | BOA05 [I]; (judgement) |
| `aspect-choice-in-narrative` | grammar | Picking the form a native would use in a story or report, where English would use one past tense | — | `perfect-a`, `consecutive-clauses`, `progressive-re` | OSAM [I]; (judgement) |
| `akuapem-variant-recognition` | grammar | Recognising Akuapem spellings and forms (abien for mmienu, final -e without -ɛ, other words) in church, books and some media. Recognition only | *abien* (Akuapem) vs *mmienu* [V-att WAX] [I] | `past-completive`, `numbers-time` | UAO78 [I]; (judgement) |
| `news-and-media-vocab` | vocabulary | The words of radio and TV news in Twi: report, government, police, court | *kaseɛbɔ* [V-att AKN] | `work-and-study-vocab` | AKN; (judgement) |
| `society-politics-vocab` | vocabulary | Government, parties, elections, parliament, and the Twi words radio uses for them | *Ɔmampanin* [V-att WAX] | `news-and-media-vocab` | WAX; (judgement) |
| `business-and-economy-vocab` | vocabulary | Trade, prices, inflation, cocoa, the cedi | — | `shopping-money-vocab` | (judgement) |
| `science-environment-vocab` | vocabulary | Weather and climate, galamsey (illegal mining) and water pollution, health science | *galamsey* [I] | `nature-and-animals-vocab` | (judgement) |
| `arts-culture-vocab` | vocabulary | Highlife, hiplife, drill, Kumawood films, kente, adinkra symbols, festivals | *kente*, *adinkra* [I] | `leisure-sports-vocab` | (judgement) |
| `word-building` | vocabulary | Agent nouns in -ni/-foɔ, abstract nouns, compounds and -ba (child of, member of) | *adwumapɛfoɔ* [V-att WAX], *ɔman ba* [V-att WAX] | `noun-plural-prefixes`, `jobs-vocab` | CHR [I]; WAX |
| `chieftaincy-and-tradition-vocab` | vocabulary | Ɔhene, ɔhemmaa, Asantehene, stool, linguist (ɔkyeame), festivals; part of everyday news | *hene* [V-att WAX], *ɔhemmaa* [I] | `society-politics-vocab` | AGY [I]; YANK95 [I] |
| `downstep-and-sentence-melody` | pronunciation | How high tones step down across a sentence and how this shapes natural rhythm | — | `grammatical-tone` | DOL88 [I]; SCHFR68 [I] |
| `argument-connectors` | phrasing | Connectors for listing, contrasting and concluding in Twi argument | — | `cause-and-consequence` | CEFR |
| `structuring-an-argument` | phrasing | Building a case the way Twi radio panellists do | — | `argument-connectors` | CEFR |
| `hedging-and-nuance` | phrasing | Ebia (maybe), ɛte sɛ (it seems), softening claims | *ebia* [V-att WAX] | `expressing-opinion` | CEFR |
| `polite-disagreement` | phrasing | Disagreeing without confronting, especially with an elder | — | `expressing-opinion`, `indirectness-and-face` | CEFR; AGY [I] |
| `concession-and-opposition` | phrasing | Nanso, mpo, sɛ … mpo a for although and even if | — | `argument-connectors` | CEFR |
| `reformulating` | phrasing | Saying it another way, nea mekyerɛ ne sɛ (what I mean is) | — | `hedging-and-nuance` | CEFR |
| `relaying-detailed-arguments` | phrasing | Passing on the arguments of a Twi radio discussion in English or the reverse | — | `reported-speech-se`, `structuring-an-argument` | CEFR |
| `facilitating-a-discussion` | phrasing | Inviting views, giving the floor, developing others' points | — | `polite-disagreement` | CEFR |
| `online-collaboration` | phrasing | Group chats and shared tasks in Twi and mixed Twi-English, handling misunderstandings | — | `online-comments-and-replies` | CEFR |
| `verb-noun-collocations` | phrasing | Fixed verb-noun pairs: bɔ mmɔden (try hard), gye din (become famous), di dwuma (do a job) | *bɔ ne ho mmɔden* [V-att WAX], *agye din* [V-att WAX] | `common-verbs`, `word-building` | WAX; CHR [I] |
| `proverbs-recognition` | phrasing | Noticing an ɛbɛ (proverb), the formulas that introduce one and its gist; proverbs are central to Akan speech. Recognition only at this level | *ɛbɛ* [I] | `idioms` | YANK95 [I]; AGY [I] |
| `following-radio-call-ins` | phrasing | Following fast Twi talk radio and phone-in shows, the main genre of Twi media | — | `news-and-media-vocab`, `spoken-fillers` | (judgement) |
| `professional-writing-register` | register | Letters, notices and announcements in Twi; much formal writing in Ghana is in English, so this is narrow | — | `formal-register` | CEFR; (judgement) |
| `broadcast-twi-register` | register | The register of Twi news on radio, TV and akannews.com: Twi terms where speech would use English | *Akan kaseɛbɔ* [V-att AKN] | `news-and-media-vocab`, `formal-register` | AKN; (judgement) |
| `indirectness-and-face` | register | Indirect refusals and requests, speaking through an intermediary, and what not to say directly | — | `formal-register` | AGY [I]; OBENG [I] |

**Placement notes.**
- Proverbs start at B2 as recognition. Using them is C1 (`proverbs-in-use`); playing on them
  is C2 (`allusion-and-wordplay`). The same arc as the Lingala map *(judgement)*.
- Professional writing is narrow: most formal writing in Ghana is in English [I].

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (2): `narrative-consecutive-chains`, `biblical-and-literary-forms-recognition`.
- Vocabulary (4): `academic-lexicon`, `proverbs-and-references`, `synonym-precision`, `youth-and-street-slang-recognition`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (10): `debate-and-persuasion`, `explaining-cultural-references`, `idiomatic-fluency`, `irony-and-understatement`, `steering-a-discussion`, `storytelling-and-anecdote`, `synthesis-of-sources`, `wordplay-and-humour`, `written-cohesion`, `proverbs-in-use`.
- Register (6): `register-switching`, `online-tone-and-register`, `strong-language-awareness`, `literary-and-journalistic-register`, `fante-and-bono-recognition`, `verbal-taboos-and-euphemism`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `narrative-consecutive-chains` | grammar | Long chains of events in anansesɛm and storytelling, with their opening and closing formulas | *Berɛ bi* [V-att WAX] | `consecutive-clauses`, `aspect-choice-in-narrative` | OSAM [I]; WAX |
| `biblical-and-literary-forms-recognition` | grammar | Reading Twi Bible and older literary text (largely Akuapem-based, formal) as found in most written Twi. Recognition only | *Onyankopɔn* [V-att FW2] | `akuapem-variant-recognition` | FW2 (measured); CHR [I] |
| `academic-lexicon` | vocabulary | Abstract nouns used in Twi broadcasting and education; many borrowed from English | — | `word-building` | CEFR; (judgement) |
| `proverbs-and-references` | vocabulary | A working stock of common proverbs, adinkra meanings, highlife and Kumawood references | — | `proverbs-recognition` | YANK95 [I]; (judgement) |
| `synonym-precision` | vocabulary | Near-synonyms and their uses; when the Twi or the English word is the precise one | — | `word-building` | CEFR |
| `youth-and-street-slang-recognition` | vocabulary | Kumasi and Accra youth slang, Ghanaian Pidgin words (chale) and drill vocabulary in music. Recognition only | *chale* [I] | `code-switching-register` | (judgement) |
| `expressive-intonation` | pronunciation | Pitch, lengthening and ideophones for emphasis, irony and storytelling | — | `downstep-and-sentence-melody` | DOL88 [I] |
| `debate-and-persuasion` | phrasing | Persuading the way Twi radio debaters do, including proverb use | — | `structuring-an-argument` | CEFR |
| `explaining-cultural-references` | phrasing | Explaining a proverb, a day name, a funeral custom or a song line to an outsider | — | `proverbs-and-references` | CEFR |
| `idiomatic-fluency` | phrasing | Using idiom naturally and spontaneously | — | `idioms`, `proverbs-and-references` | CEFR |
| `irony-and-understatement` | phrasing | Irony, teasing and understatement in Twi comedy and conversation | — | `indirectness-and-face` | CEFR |
| `steering-a-discussion` | phrasing | Guiding a group, summarising and weighing views | — | `facilitating-a-discussion` | CEFR |
| `storytelling-and-anecdote` | phrasing | Telling a story or anansesɛm with its formulas, audience interjections and songs | *anansesɛm* [I] | `narrative-consecutive-chains` | (judgement) |
| `synthesis-of-sources` | phrasing | Combining Twi radio, English print and social media into one account | — | `relaying-detailed-arguments` | CEFR |
| `wordplay-and-humour` | phrasing | Kumawood and comedy humour: wordplay, tone play, insults as jokes | — | `irony-and-understatement` | (judgement) |
| `written-cohesion` | phrasing | Linking long written Twi text | — | `argument-connectors` | CEFR |
| `proverbs-in-use` | phrasing | Using a proverb to advise or close an argument, and who may use one with whom | — | `proverbs-and-references`, `indirectness-and-face` | YANK95 [I]; AGY [I] |
| `register-switching` | register | Moving between street, everyday, formal and broadcast Twi and English as the situation changes | — | `code-switching-register`, `formal-register` | CEFR |
| `online-tone-and-register` | register | Tone in Ghanaian online spaces, from comment banter to formal posts | — | `online-collaboration` | CEFR |
| `strong-language-awareness` | register | Recognising insults and curses in films, comedy and music and how strong they are. Recognition only | — | `register-switching` | AGY [I] |
| `literary-and-journalistic-register` | register | Twi as written in news, literature and translation | *Akan kaseɛbɔ* [V-att AKN] | `broadcast-twi-register` | AKN; (judgement) |
| `fante-and-bono-recognition` | register | Recognising Fante (Kofi Kinaata's lyrics, Cape Coast media) and Bono speech. Recognition only | — | `akuapem-variant-recognition` | DOL88 [I]; (judgement) |
| `verbal-taboos-and-euphemism` | register | Topics said indirectly (death, the body, the chief) and their polite forms | — | `indirectness-and-face` | AGY [I] |

**Placement notes.**
- Slang, strong language, Fante and Bible register are recognition only at C1.
- `storytelling-and-anecdote` is anansesɛm-shaped: the Ananse story is the culture's own
  narrative genre [I].

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (1): `stylistic-order-and-ellipsis`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `prosody-for-precision`, `regional-accents`.
- Phrasing (7): `allusion-and-wordplay`, `building-consensus`, `explaining-how-a-text-works`, `fine-modification`, `genre-conventions`, `managing-online-friction`, `self-repair-and-restructuring`.
- Register (4): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`, `royal-and-ceremonial-oratory`.

| Id | Category | What it covers | Example forms | Prerequisites | Source |
|---|---|---|---|---|---|
| `stylistic-order-and-ellipsis` | grammar | Native-like choices of what to front, repeat or leave out in long speech | — | `emphasis-particles`, `complex-serial-constructions` | BOA05 [I]; (judgement) |
| `connotation-and-nuance` | vocabulary | Connotations of near-synonyms, euphemisms and loans | — | `synonym-precision` | CEFR |
| `rare-and-literary-lexicon` | vocabulary | Old, literary and ceremonial words | — | `academic-lexicon` | CEFR |
| `prosody-for-precision` | pronunciation | Full control of tone and melody so that fine meaning is clear | — | `expressive-intonation` | DOL88 [I] |
| `regional-accents` | pronunciation | Asante, Akuapem, Akyem, Kwahu, Bono and Fante accents, and Twi spoken by non-Akan Ghanaians. Recognition only | — | `fante-and-bono-recognition` | DOL88 [I] |
| `allusion-and-wordplay` | phrasing | Half-quoted proverbs, song allusions and wordplay | — | `wordplay-and-humour`, `proverbs-in-use` | CEFR |
| `building-consensus` | phrasing | Guiding a group to agreement, as an elder or family meeting does | — | `steering-a-discussion` | CEFR |
| `explaining-how-a-text-works` | phrasing | Explaining slant, register and irony in Twi news or lyrics | — | `literary-and-journalistic-register` | CEFR |
| `fine-modification` | phrasing | Precise shades of certainty and degree | — | `hedging-and-nuance`, `connotation-and-nuance` | CEFR |
| `genre-conventions` | phrasing | Conventions of the obituary poster, funeral announcement, sermon and radio editorial | — | `written-cohesion` | (judgement) |
| `managing-online-friction` | phrasing | Calming heated comment threads with tact | — | `online-tone-and-register` | CEFR |
| `self-repair-and-restructuring` | phrasing | Restructuring mid-sentence so smoothly that listeners do not notice | — | `reformulating` | CEFR |
| `social-meaning-of-variation` | register | What Asante against Akuapem, Kumasi against Accra, and mixing against plain Twi say about a speaker | — | `register-switching`, `regional-accents` | CEFR; (judgement) |
| `institutional-and-diplomatic-register` | register | Twi for public statements and institutional communication | — | `formal-register`, `verbal-taboos-and-euphemism` | CEFR |
| `cross-cultural-mediation` | register | Mediating between Ghana, the diaspora and outsiders | — | `explaining-cultural-references` | CEFR |
| `royal-and-ceremonial-oratory` | register | The okyeame's speech, appellations and the talking-drum tradition. Recognition only | — | `chieftaincy-and-tradition-vocab`, `proverbs-in-use` | YANK95 [I] |

**Placement notes.** Royal oratory and regional accents are recognition only. C2 production
targets are the shared mediation and phrasing ids.

---

## Vocabulary targets per level

The receptive targets in the summary table are planning numbers. No measured per-level
vocabulary exists for Twi that I know of [I]. They follow the creole and Tagalog maps, a
little lower because Twi has no lexical overlap with any of the six native languages
*(judgement)*.

- **A1, about 900 lemmas:** the top of the spoken frequency list (`docs/languages/tw.md` §2),
  plus the pinned function words (prefixes, copulas, *no*, *bi*, *na*, *ne*, *sɛ*), numbers,
  day names and greeting formulas.
- **A2–B1:** the next bands of the spoken list, plus serial-verb combinations counted as
  phrases (`fa bra` is one learnable unit).
- **B2 and up:** radio and news vocabulary, then proverbs as phrase entries.
- **Counting rules:**
  - English spans are not counted as Twi lemmas (§ Dialect).
  - Prefixed verb forms count under one root: *mekɔ*, *merekɔ*, *mɛkɔ* and *kɔɔ* are all
    *kɔ*. This needs the prefix analyser in `docs/languages/tw.md` §2.2.
  - Ideophones count once each.
  - Bible-register words are down-weighted (the web corpus over-represents them).

---

## Pronunciation inventory notes (for the pronunciation card)

All [I] unless marked; sources DOL88 and SCHFR68, not read in this pass.

- **Vowels.** Seven written vowels; the spoken system distinguishes more (an advanced and a
  retracted tongue-root set, about nine or ten vowels), so one letter can cover two sounds.
  Vowel harmony makes prefix vowels match the root (`vowel-harmony-atr`).
- **Nasal vowels** are frequent and often unwritten (`nasalised-vowels`).
- **Tone.** Two level tones, high and low, with downstep (a high after a low is lower than the
  previous high). Tone distinguishes words and some grammatical forms. It is never written.
  The card plays the word and shows a pitch line, never letters with accents.
- **Consonants to practise:** tw, dw, hw (rounded, close to ch, j, sh with rounded lips); ky,
  gy, hy (palatal); nasal clusters and syllabic nasals (*mm*, *nn*); r as a tap, and d often
  heard as r between vowels.
- **Syllables** are mostly open (consonant-vowel); syllabic nasals carry tone.
- **Rhythm:** syllable-timed; contraction and vowel elision in fast speech
  (`contractions-in-fast-speech`).
- **What the card scores at launch** (see `docs/languages/tw.md` §4): segment accuracy and
  the ɛ/e and ɔ/o contrasts by forced alignment; tone by pitch-contour comparison with a
  reference, shown as feedback only. With no native rater available, tone feedback stays
  advisory unless the owner commissions a rated test set *(judgement)*.

---

## Contrast notes per native language

Contrast notes are notes on concepts, not new concepts. All [I].

### English (en), including Ghanaian-heritage learners

- **Tone** (`two-level-tones`) is the biggest new thing; English stress habits flatten Twi
  tones, and English speakers put a final rise on yes/no questions (`question-intonation`).
- **ɛ and ɔ** (`open-vowels-e-o`) exist in English vowels (bet, thought) but not as letters.
- **No he/she distinction** (`subject-pronoun-prefixes`): one form for both; English speakers
  overuse names to compensate.
- **Split copula** (`copula-ye`, `copula-wo-location-having`): English "be" covers what Twi
  splits four ways.
- **Aspect, not tense** (`habitual-present`, `progressive-re`): the bare verb is not a present
  progressive.
- **Serial verbs** (`serial-verbs-basic`) instead of prepositions: "bring" is take-come.
- **No passive** (`impersonal-wo-passive`).
- **Heritage learners:** strong listening, weak production of aspect and negation; Ghanaian
  English habits (*chale*, mixed numbers) are fine; respect forms may be known passively but
  avoided in speech.

### Spanish (es)

- **ɛ/ɔ** are new; Spanish has one e and one o.
- **Ser/estar** gives a useful handle on `copula-ye` against `copula-wo-location-having`.
- No grammatical gender and no verb agreement for number beyond the prefix: a relief.
- Spanish syllable timing helps the rhythm; tone is new.

### Chinese, Simplified (zh-Hans)

- **Tone** is familiar, but Twi has two level tones underlyingly, with falls and rises arising
  on long vowels and high-low or low-high sequences, plus downstep; there are no lexical
  contour tones like Mandarin's. Tone carries grammar as well as meaning (`grammatical-tone`).
- **Serial verbs** are familiar from Mandarin (the *de* instrument pattern resembles 把/用, and
  *ma* resembles 给): a fast route through `serial-verbs-basic`.
- **Aspect without tense** is familiar.
- Syllabic nasals and the tw/dw/hw series are new.

### Hindi (hi)

- **Place words after the noun** (`locative-postpositions`) feel like Hindi postpositions.
- **Aspect** marking is familiar.
- **Respect:** Hindi uses aap; Twi has no polite pronoun and uses titles instead
  (`respect-titles-and-elders`).
- Tone is new; retroflex habits are not needed.

### Portuguese, Brazil (pt-BR)

- **Open and closed e and o** (é/ê, ó/ô) map well onto ɛ/e and ɔ/o.
- **Nasal vowels** (`nasalised-vowels`) are familiar.
- No gender; tone is new.

### French (fr)

- **ɛ/e and ɔ/o** contrasts and **nasal vowels** are familiar.
- Akan languages are also spoken in Côte d'Ivoire (Baoulé, Agni), so some French-speaking
  learners have Akan heritage [I].
- No gender; serial verbs and tone are new.

---

## Proving content and grading notes specific to this map

1. **Recognition-only concepts.** These are proved by listening and multiple choice, never by
   typed or spoken production:
   - `akuapem-variant-recognition`
   - `biblical-and-literary-forms-recognition`
   - `youth-and-street-slang-recognition`
   - `strong-language-awareness`
   - `fante-and-bono-recognition`
   - `regional-accents`
   - `royal-and-ceremonial-oratory`
   - `proverbs-recognition` (production arrives at C1 in `proverbs-in-use`)

   Two of them are grammar (`akuapem-variant-recognition`,
   `biblical-and-literary-forms-recognition`), and the mastery rule wants one productive use
   for grammar. They need the same recognition-only exemption that `ln.md` §12 and `tl.md`
   ask the FE-21 owner for.
2. **Tone is proved by listening only.** Tone concepts (`two-level-tones`, `grammatical-tone`,
   `downstep-and-sentence-melody`) are proved by audio discrimination items. They are never
   tested by typing, and speaking feedback on tone is advisory until the scorer is validated.
   Grammar whose forms differ only in tone (`optative-subjunctive`, `causative-ma`, the wo-/wɔ-
   prefixes) is proved productively by choosing or typing the form in a context where only
   one reading fits (a blessing frame, a "let him" frame, a pictured referent), never by
   pronunciation.
3. **Spelling tolerance at every level:**
   - Akuapem spellings are accepted.
   - Chat stand-ins (3 for ɛ, plain e and o) are accepted in chat-style answers; Okiri flags
     them gently in writing tasks from B1.
   - Look-alike Unicode characters are normalised before matching.
   - Word division varies (pronoun prefixes written joined or apart) and is accepted.
4. **Twi-English grading.**
   - **Accept:** a Twi frame with English words natives use, and any pure-Twi answer.
   - **Flag, don't fail:** heavy English where the item asks for formal register (B1 and up).
   - **Never require** an English insertion.
5. **Aspect grading.** Matchers at the prefix level: subject prefix, aspect prefix (re-, bɛ-,
   a-), nasal negation, past vowel. "Wrong aspect but understandable" is a separate error
   from a wrong subject.
6. **Attestation for idiom, proverb and slang.** Following `ln.md` §12, these items use only
   expressions attested in Okiri's captions or a cited source, never invented ones.
7. **Phonology can-dos B1–C2 are evidenced receptively in tw** *(owner decision requested;
   resolver, 9 Dec 2026)*. `cando.b1.phonology` to `cando.c2.phonology` describe production
   (intelligibility, sentence stress and melody, full prosody). In tw the concepts that serve
   them (`nasalised-vowels`, `downstep-and-sentence-melody`, `expressive-intonation`,
   `prosody-for-precision`) can be scored only by listening items today: ASR transcripts carry
   no tone and there is no tone scorer. Say-it lines are given segment-level intelligibility
   feedback and an AI-judged prosody note marked advisory; neither counts as mastery evidence.
   The validator's coverage check does not show this gap.

---

## Judgement calls to verify

1. **Every form tagged [I]**, starting with the aspect system: the past and its Asante final
   -ɛ, the perfect, and especially the negative past, perfect and future
   (`past-and-perfect-negation`, `future-negative`), the consecutive *a-*, clause-initial
   past *na* and the question melody. To be checked by the AI reviewer passes against FSI63,
   OSAM, DOL88 and Kügler's Akan intonation work once those can be opened; no native check is
   available.
2. **Okiri's own spelling policy:** Asante forms with final -ɛ (*deɛ*, *berɛ*, *-foɔ*), as in
   the WAXAL and akannews texts, or the school-textbook standard. Ask the Bureau of Ghana
   Languages or a university Akan department (`docs/languages/tw.md` §6).
3. **Greeting responses:** the *yaa* answers by age and sex of the greeter (`yaa agya`,
   `yaa ɛna`, `yaa nua`) and current usage among young people.
4. **The recognition-only list:** confirm which items natives genuinely do not produce, and
   whether Akuapem forms should be productive for learners with Akuapem families (a variety
   toggle is a later option).
5. **Placements:** serial verbs at A2, focus and relatives at B1, kinship at B1, day names at
   A1. Check against a US university Twi syllabus (Harvard, Ohio, Wisconsin, Indiana).
6. **The frequency claims** behind `ideophones-and-intensifiers`, `twi-english-everyday-mixing`
   and the A1 copulas: confirm with the spoken frequency list.
7. **The number words:** spelling variants (*mmiɛnsa* and *mmeɛnsa* both occur [V-att WAX for
   *mmeɛnsa*]) and how far English numbers replace Twi ones in prices.
8. **Moved shared ids** (`weather-vocab`, `clothing-vocab` to A2) and the unused
   `false-friends`.
9. **Heritage placement:** place by production, not comprehension; receptive level may be two
   bands above productive.
10. **Naming:** "Twi", "Twi (Akan)" or "Asante Twi" in the app and store listing. Some speakers
    prefer "Akan" as the language name; Fante speakers do not call their speech Twi. Ask
    community partners.
11. **Tone teaching and scoring:** whether to show any pitch notation, and when tone feedback
    can count. No validated scorer exists.
12. **Religious register:** how much of `religious-expressions-in-speech` to teach productively
    for learners who are not religious.

---

## Sources

**Checked today (8 December 2026):**
- **WAXAL `twi_tts` test split** (Google Research with the University of Ghana; CC-BY-4.0):
  104 transcripts, 4 speakers, read with `pyarrow`.
  https://huggingface.co/datasets/google/WaxalNLP (file
  `data/TTS/twi/twi-test-00000.parquet`).
- **akannews.com home page** ("Akan kaseɛbɔ"; Asante Twi and Fante news): https://akannews.com/
- **FineWeb-2 `twi_Latn`** (`data/twi_Latn/train/000_00000.parquet`, 6,023 documents; domains,
  character counts and chat spellings measured):
  https://huggingface.co/datasets/HuggingFaceFW/fineweb-2
- **Redden, Owusu et al. (1963), *Twi Basic Course*** (FSI): bibliographic record
  https://wals.info/refdb/record/Redden-et-al-1963 (seen in search results).
- **Harvard African Language Program, Twi:** https://alp.fas.harvard.edu/twi.md (seen in
  search results); Ohio University Asante Twi courses (GhanaWeb, 19 March 2025, seen in search
  results).

**From knowledge, not checked in this session [I]:**
- Christaller, J. G. (1875). *A Grammar of the Asante and Fante Language called Tshi.* Basel.
  And (1881; 2nd ed. 1933) *Dictionary of the Asante and Fante Language.*
- Dolphyne, F. A. (1988). *The Akan (Twi-Fante) Language: Its Sound Systems and Tonal
  Structure.* Accra: Ghana Universities Press.
- Schachter, P. & Fromkin, V. (1968). *A Phonology of Akan: Akuapem, Asante and Fante.* UCLA
  Working Papers in Phonetics 9.
- Osam, E. K. (1994). *Aspects of Akan Grammar: A Functional Perspective.* PhD, University of
  Oregon. And (2004) "An introduction to the verbal and multi-verbal system of Akan."
- Boadi, L. A. (2005). *Three Major Syntactic Structures in Akan.* Accra: Black Mask.
- Saah, K. K. (1994). *Studies in Akan Syntax, Acquisition, and Sentence Processing.* PhD,
  University of Ottawa.
- Agyekum, K. (2010). *Akan Verbal Taboos in the Context of the Ethnography of Communication.*
  And (2006) "The sociolinguistic of Akan personal names", *Nordic Journal of African Studies*
  15(2).
- Obeng, S. G. (2003). *Language in African Social Interaction: Indirectness in Akan
  Communication.* New York: Nova Science.
- Yankah, K. (1995). *Speaking for the Chief: Okyeame and the Politics of Akan Royal Oratory.*
  Bloomington: Indiana University Press.
- Forson, B. (1979). *Code-switching in Akan-English bilingualism.* PhD, UCLA.
- Akan Orthography Committee (1978). *Unified Orthography of the Akan Language.* Bureau of
  Ghana Languages.
- Council of Europe (2020), *CEFR Companion Volume*, via `docs/curriculum/can-do.md`.

**Repository documents:**
- `docs/curriculum/can-do.md`; `docs/curriculum/es.md`, `sw.md`, `ht.md`, `ln.md`, `tl.md`
  (format, recognition-only convention);
- `docs/language-opportunity-research.md` (Twi row, §4.4, S6–S8, S16, S21, S26, S28);
- `docs/african-languages.md` (Twi/Akan rows);
- `docs/launch-languages.md` (§2.4 tiers, §2.5 span detection);
- `docs/vocabulary-frequency-plan.md` and `docs/lingala-frequency.md`;
- `docs/languages/tw.md` (the launch brief that goes with this map).

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. These rows
are the Twi bundle loaded by language code (`tw`); they are not appended to the French
`ConceptTaxonomy.swift`.

### A1 (53 concepts)

```concepts
svo-word-order | Subject-verb-object order | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | The basic order is subject, verb, object, with the subject pronoun written as a prefix on the verb; there are no noun classes or case endings
subject-pronoun-prefixes | Subject prefixes | grammar | A1 | svo-word-order | cando.a1.grammar | me-, wo-, ɔ-/o-, ɛ-/e-, yɛ-/ye-, mo-, wɔ-/wo- prefixed to the verb; one form for he and she; ɛ- for it
independent-pronouns | Independent pronouns | grammar | A1 | subject-pronoun-prefixes | cando.a1.grammar, cando.a1.speaking | me, wo, ɔno, yɛn, mo, wɔn standing alone, in answers and for emphasis; ɔno for he or she; ɛno for a thing (it, that one)
object-pronouns | Object pronouns | grammar | A1 | subject-pronoun-prefixes | cando.a1.grammar | Object pronouns after the verb (me, wo, no, yɛn, mo, wɔn); no for him or her; a thing already mentioned is often left out
possessive-pronouns | Possessives before the noun | grammar | A1 | independent-pronouns | cando.a1.grammar, cando.a1.writing | me, wo, ne, yɛn, mo, wɔn before the noun; contracted to m', w', n' before a vowel
noun-possession-associative | Kofi's house: noun + noun possession | grammar | A1 | possessive-pronouns, adjectives-after-noun | cando.a1.grammar, cando.a1.vocabulary | Possessor noun before the possessed noun with no linking word; the possessed noun's tone may change; the same order builds compounds and the place words
copula-ye | Yɛ (be: identity and quality) | grammar | A1 | svo-word-order | cando.a1.grammar, cando.a1.speaking | Yɛ for who or what someone is and for qualities; negative nyɛ
copula-wo-location-having | Wɔ (be at, have) and nni | grammar | A1 | copula-ye | cando.a1.grammar, cando.a1.interaction | Wɔ for being somewhere and for having; the negative of both is nni
copula-de-names | De (be called) | grammar | A1 | copula-ye | cando.a1.grammar, cando.a1.speaking | De after din (name) to say what someone is called; the impersonal wɔfrɛ me for I am called
equative-ne | Ne (it is X) | grammar | A1 | copula-ye | cando.a1.grammar | Ne to identify (this is my brother, that is the money): an equative copula distinct from the conjunction ne
definite-no-indefinite-bi | No (the) and bi (a certain) | grammar | A1 | svo-word-order | cando.a1.grammar, cando.a1.reading | No after the noun phrase for a known thing; bi for a certain or some; no is also the object pronoun, so position tells them apart
demonstratives-yi-saa | Yi, saa, ha, hɔ | grammar | A1 | definite-no-indefinite-bi | cando.a1.grammar, cando.a1.mediation | Yi or eyi (this) after the noun; no after the noun also serves as that when pointing; ɛno (that one) standing alone; saa (so, such, like that; saa … no, that very …); ha (here) and hɔ (there)
noun-plural-prefixes | Noun plurals | grammar | A1 | definite-no-indefinite-bi | cando.a1.grammar, cando.a1.vocabulary | Plurals by prefix change (o-/ɔ- to a-, nasal n-/m-) and -foɔ for groups of people; many nouns do not change
adjectives-after-noun | Adjectives and numbers after the noun | grammar | A1 | definite-no-indefinite-bi | cando.a1.grammar | Adjectives and numbers follow the noun, before no or yi: noun, adjective, number, determiner
habitual-present | Bare verb (habitual and general present) | grammar | A1 | subject-pronoun-prefixes | cando.a1.grammar, cando.a1.speaking | The unmarked verb for habits, states and general truths; it is not a progressive
progressive-re | Re- (ongoing action) | grammar | A1 | habitual-present | cando.a1.grammar | Re- between the subject prefix and the verb for an action in progress
future-be | Bɛ- (future) | grammar | A1 | habitual-present | cando.a1.grammar | Bɛ- for the future; me- plus bɛ- contracts to mɛ- in speech and writing
negation-nasal-prefix | Negation with n-/m- | grammar | A1 | habitual-present, syllabic-nasals | cando.a1.grammar, cando.a1.interaction | A nasal prefix that matches the following consonant (n-, m-) negates the verb: alone for the habitual and the imperative; with re- for the progressive and future, with a- for the past
imperatives-tw | Commands and let's | grammar | A1 | negation-nasal-prefix | cando.a1.grammar, cando.a1.interaction | The bare verb for a command, n- for a negative command, ma yɛn- for let's (a fixed chunk here; its analysis is causative-ma at B1)
question-words-tw | Question words | grammar | A1 | svo-word-order | cando.a1.grammar, cando.a1.interaction | Ɛdeɛn or dɛn (what), hwan (who), ɛhe (where), daben (when), adɛn nti (why), sɛn (how), ahe (how much), bɛn (which); often followed by na
yes-no-questions | Yes/no questions | grammar | A1 | svo-word-order | cando.a1.grammar, cando.a1.interaction | Yes/no questions by statement order with a question ending (often a lengthened final vowel on a low or falling pitch, not a rise), optionally with final anaa; answers aane and daabi
locative-postpositions | Wɔ … so, mu, ase, akyi, anim, ho, nkyɛn | grammar | A1 | copula-wo-location-having | cando.a1.grammar, cando.a1.mediation | Place is expressed with wɔ and a body-part or place noun after the noun: on, in, under, behind, in front of, about, beside
pe-want-se | Pɛ (want) and pɛ sɛ | grammar | A1 | habitual-present | cando.a1.grammar, cando.a1.speaking | Pɛ with a noun, or with sɛ and a clause, for want to
everyday-vocab | Everyday words | vocabulary | A1 | - | cando.a1.vocabulary | Core high-frequency words for people, objects and daily life from the spoken frequency list, including the English words Ghanaians use inside Twi
numbers-time | Numbers and clock time | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary, cando.a1.listening | Numbers 1 to 100, telling the time with nnɔn, prices; English numbers are common in fast speech and are accepted
family-vocab | Family | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary, cando.a1.speaking | Maame, papa or agya, nua (sibling, also cousin), ba, nana; the full matrilineal kin system comes at B1
food-drink-vocab | Food and drink | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary | Ghanaian staples and drinks: fufu, banku, kenkey, ampesi, nkwan (soup), nsuo; dishes are usually named in Twi even in English
home-vocab | Home | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary | Fie (home), dan (room, house), compound house words, kitchen and yard
colors-vocab | Colours | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary | The three core colour words (tuntum, fitaa, kɔkɔɔ), colours named after things, and English colour words in everyday use
body-vocab | Body | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary | Body parts, which also build place words (anim, akyi, so) and feeling idioms (ani, bo)
places-town-vocab | Places in town | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary | Market (dwam, gua), lorry station, church, school, hospital, chop bar, Kumasi and Accra (Nkran) place names
directions-vocab | Directions | vocabulary | A1 | places-town-vocab, locative-postpositions | cando.a1.vocabulary, cando.a1.listening | Left, right, straight ahead, near, far, turn; giving and following simple directions
jobs-vocab | Jobs | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary | Common jobs, many built with -ni (one person) and -foɔ (people), plus English job words
days-months-seasons | Days, months and seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | The seven days, the Akan month names (recognition) with English months in everyday use, and the rainy and dry seasons
common-adjectives | Common adjectives | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary | Big, small, good, bad, hot, sweet (dɛ), long, new, old
common-verbs | Common verbs | vocabulary | A1 | everyday-vocab | cando.a1.vocabulary | The highest-frequency verbs: yɛ, wɔ, kɔ, ba, di, nom, hunu, pɛ, ka, te, tumi, nim
counting-people-forms | Counting people | vocabulary | A1 | numbers-time | cando.a1.vocabulary, cando.a1.grammar | People are counted with their own forms (baako, baanu, baasa …) instead of the ordinary numbers
akan-day-names | Akan day names | vocabulary | A1 | days-months-seasons | cando.a1.vocabulary, cando.a1.speaking | Every Akan has a day name for the weekday of birth (male and female forms: Kwadwo/Adwoa, Kofi/Afua, Kwame/Ama …); a common first question and a source of identity
open-vowels-e-o | The seven written vowels, with ɛ and ɔ | pronunciation | A1 | - | cando.a1.phonology, cando.a1.reading | a e ɛ i o ɔ u: ɛ and ɔ are separate letters with separate sounds, and swapping them changes words
alphabet-and-spelling-aloud | Alphabet and spelling aloud | pronunciation | A1 | open-vowels-e-o | cando.a1.phonology, cando.a1.writing | The Akan alphabet with ɛ and ɔ, how letters are named, and typing ɛ and ɔ on a phone keyboard
two-level-tones | High and low tone | pronunciation | A1 | open-vowels-e-o | cando.a1.phonology, cando.a1.listening | Twi has high and low tones, and a high can be stepped down (downstep); tone distinguishes words, is not written and is learnt by ear
digraph-consonants | Ky, gy, hy, tw, dw, kw, hw, nw, ny | pronunciation | A1 | open-vowels-e-o | cando.a1.phonology | Two-letter spellings for single sounds; tw, dw and hw sound close to ch, j and sh said with rounded lips
syllabic-nasals | Syllabic nasals | pronunciation | A1 | two-level-tones | cando.a1.phonology | M and n can be whole syllables with their own tone (negation, plurals); they take the place of articulation of the following consonant (m before p/b, n before t/d, ŋ before k/g)
question-intonation | Question melody | pronunciation | A1 | yes-no-questions, two-level-tones | cando.a1.phonology, cando.a1.interaction | Yes/no questions are often marked at the end by a lengthened final vowel on a low or falling pitch, not a rising one, layered over word tones; anaa is optional
introducing-yourself | Introducing yourself | phrasing | A1 | copula-de-names, copula-ye, akan-day-names | cando.a1.speaking, cando.a1.interaction | Name, day name, where you are from and live, what you do; origin and residence as fixed chunks before from-until-fi-kosi and posture-verbs-location
likes-and-dislikes | Likes and dislikes | phrasing | A1 | pe-want-se, negation-nasal-prefix | cando.a1.speaking | Saying what you like with pɛ and ɛyɛ me dɛ, and what you do not
everyday-transactions | Buying and asking prices | phrasing | A1 | question-words-tw, numbers-time | cando.a1.interaction, cando.a1.listening | Asking the price, buying at a stall, small change, saying it is too much
simple-online-posts | Simple online posts | phrasing | A1 | habitual-present, alphabet-and-spelling-aloud | cando.a1.online, cando.a1.writing | Short greetings and comments in Twi as Ghanaians write them online, with ɛ and ɔ or their chat stand-ins; what they did and liked through two or three copied past chunks before the past is taught at A2
relaying-simple-information | Passing on a name, price, time or place | phrasing | A1 | numbers-time, demonstratives-yi-saa | cando.a1.mediation | Passing on a simple fact heard or read, and inviting someone to speak
greetings-politeness | Greetings, thanks, please | register | A1 | - | cando.a1.interaction, cando.a1.listening | Wo ho te sɛn and its answers, medaase, mepa wo kyɛw, akwaaba, leave-taking; greeting before any request
time-of-day-greetings | Maakye, maaha, maadwo and their answers | register | A1 | greetings-politeness | cando.a1.interaction | Morning, afternoon and evening greetings, answered with yaa plus a word chosen by the age and sex of the greeter (agya, ɛna, nua)
respect-titles-and-elders | Titles of respect | register | A1 | greetings-politeness, family-vocab | cando.a1.interaction, cando.a1.speaking | Nana, agya, maame, wofa, auntie, opanin, owura and awuraa: addressing elders and strangers by title, never by bare name
twi-english-everyday-mixing | Twi with English words | register | A1 | everyday-vocab | cando.a1.listening, cando.a1.online | English words inside Twi sentences are normal everyday speech (numbers, phones, school, work); the learner is never required to mix and pure Twi is never wrong
```

### A2 (46 concepts)

```concepts
past-completive | Past (completive) | grammar | A2 | habitual-present | cando.a2.grammar, cando.a2.speaking, cando.a2.online | The past by a lengthened final vowel, and in Asante a final -ɛ/-eɛ when the verb ends the clause
perfect-a | Perfect a- (have done) | grammar | A2 | past-completive | cando.a2.grammar | A- before the verb for a completed action that matters now; 3rd person singular wa-
past-state-na | Na for was and used to | grammar | A2 | progressive-re, copula-wo-location-having | cando.a2.grammar, cando.a2.speaking | Na at the start of a clause with a present, stative or progressive verb places it in the past: was doing, was at, had, used to; told apart from na (and) and focus na
past-and-perfect-negation | Negative past and perfect | grammar | A2 | past-completive, perfect-a, negation-nasal-prefix, grammatical-tone | cando.a2.grammar | Negative past: a- + nasal + root, with no past suffix. Negative perfect: nasal + root + the completive vowel (Asante -eɛ when clause-final). The a- and the suffix swap places relative to the positive forms; taught with audio
future-negative | Won't (re- plus n-) | grammar | A2 | future-be, negation-nasal-prefix, progressive-re | cando.a2.grammar | Re- + nasal: the negative of both the progressive and the future (is not / will not), told apart by context and time words; never bɛ- + nasal
immediate-future-rebe | Rebɛ- (about to, going to) | grammar | A2 | progressive-re, future-be | cando.a2.grammar | Rebɛ- for an action about to happen or intended
serial-verbs-basic | Serial verbs | grammar | A2 | habitual-present, past-completive | cando.a2.grammar, cando.a2.speaking | Two or more verbs in a row with one subject do the work of prepositions and compound verbs (take-come = bring); after a future or progressive first verb the later verbs take the consecutive prefix a-, after a past each verb carries the past
benefactive-ma | Ma (for someone) | grammar | A2 | serial-verbs-basic | cando.a2.grammar, cando.a2.interaction | Ma (give) after the main verb for doing something for someone
instrumental-de | De (with, using) | grammar | A2 | serial-verbs-basic | cando.a2.grammar | De (take) before the main verb for an instrument or for the thing moved
comparative-sen | Comparison with sen and kyɛn | grammar | A2 | adjectives-after-noun, copula-ye | cando.a2.grammar, cando.a2.speaking | X is bigger than Y with sen (exceed) or kyɛn; the superlative with sen biara; equality and likeness (as … as, like) with sɛ and te sɛ
conjunctions-tw | Na, ne, nanso, anaa, enti | grammar | A2 | svo-word-order | cando.a2.grammar, cando.a2.writing | Ne (and, with) joins nouns; na joins clauses; nso (also, and too); nanso (but), anaa (or), enti (so)
complementiser-se | Sɛ (that) | grammar | A2 | pe-want-se | cando.a2.grammar | Sɛ after saying, knowing, thinking and wanting
modals-tumi-ese-se | Tumi (can) and ɛsɛ sɛ (must) | grammar | A2 | complementiser-se | cando.a2.grammar, cando.a2.interaction | Tumi for can and be able; nim for know how to; ɛsɛ sɛ for must and should; ɛnsɛ sɛ for must not; hia and ɛhia sɛ for need and it is necessary
impersonal-wo-passive | Wɔ- (they) for the passive | grammar | A2 | past-completive, object-pronouns | cando.a2.grammar, cando.a2.reading | Twi has no passive form; wɔ- (they) does the job: they called me = I was called
itive-ventive-prefixes | Kɔ- and bɛ- (go and, come and) | grammar | A2 | serial-verbs-basic | cando.a2.grammar | Prefixes for going somewhere or coming here to do something
possessive-dea | Dea (the one of, mine) | grammar | A2 | possessive-pronouns | cando.a2.grammar | Dea or deɛ after a possessor for mine, yours, Kofi's
reflexive-ho | Ho (self) | grammar | A2 | possessive-pronouns, object-pronouns | cando.a2.grammar | Possessive plus ho for myself, himself; the same ho is in wo ho te sɛn; each other with the plural possessive plus ho, often repeated
quantifiers-tw | All, every, many, a little | grammar | A2 | definite-no-indefinite-bi | cando.a2.grammar, cando.a2.vocabulary | Nyinaa, biara, pii, kakra, bi and their order after the noun
posture-verbs-location | Posture verbs for location (gyina, si, te, da, hyɛ) | grammar | A2 | copula-wo-location-having, locative-postpositions, perfect-a | cando.a2.grammar, cando.a2.speaking | Where people and things are is often said with a posture or state verb (sit, stand, lie, be placed, be inside), usually in the perfect or progressive, followed by a place word; wɔ is the neutral form, the posture verb the more specific one for physical position
indefinite-pronouns-tw | Someone, something, nobody, nothing | grammar | A2 | negation-nasal-prefix, quantifiers-tw | cando.a2.grammar, cando.a2.interaction | Obi (someone), biribi (something), baabi (somewhere) and their biara forms (anyone, anything, anywhere, every); with a negated verb they mean nobody, nothing, nowhere; hwee (nothing at all) and da (never) need the negative verb
from-until-fi-kosi | From … to: fi (firi) and kɔsi | grammar | A2 | serial-verbs-basic, locative-postpositions | cando.a2.grammar, cando.a2.listening | Source and limit with serial verbs: fi or firi (leave, come from) before the starting point and kɔsi (reach) before the end point, for place and for time
frequency-and-duration-tw | How often and how long | grammar | A2 | numbers-time, quantifiers-tw | cando.a2.grammar, cando.a2.speaking | How often (da biara, ɛtɔ da, mprɛ plus a number) and how long (a number of days, weeks or years with kyɛ or di), with the time adverbs for today, yesterday and tomorrow
shopping-money-vocab | Shopping and money | vocabulary | A2 | numbers-time, everyday-transactions | cando.a2.vocabulary, cando.a2.interaction | Cedis and pesewas, market words, and the habit of counting money in old cedis (thousands) that learners must decode
big-numbers-and-years | Big numbers and years | vocabulary | A2 | numbers-time | cando.a2.vocabulary, cando.a2.listening | Tens, ɔha (100), apem (1,000) and how years are read; ordinals (the first, the second) with di kan and ɛtɔ so; English is common for long numbers and is accepted
travel-transport-vocab | Travel and transport | vocabulary | A2 | places-town-vocab | cando.a2.vocabulary | Trotro, taxi, lorry station, mate, fare, stop here
health-vocab | Health | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Common illnesses, pain, hospital and pharmacy words
daily-routine-vocab | Daily routine | vocabulary | A2 | common-verbs | cando.a2.vocabulary, cando.a2.speaking | Waking, bathing, eating, work, school, going to bed
leisure-sports-vocab | Leisure and sport | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Football (Black Stars, Asante Kotoko), music, church activities, funerals and festivals as social life
describing-people | Describing people | vocabulary | A2 | common-adjectives | cando.a2.vocabulary, cando.a2.speaking | Appearance and character words; tenten (tall), tia (short), personality words
feelings-vocab | Feelings | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Feelings are said with body parts: ani agye (eyes got: be happy), bo afu (chest swelled: be angry), werɛ ahow (be sad)
nature-and-animals-vocab | Nature and animals | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary | Animals of the folktales and the farm, trees, rivers, forest
clothing-vocab | Clothing | vocabulary | A2 | everyday-vocab | cando.a2.vocabulary | Clothes, cloth (ntoma), kente, and the verbs for wearing
weather-vocab | Weather | vocabulary | A2 | days-months-seasons | cando.a2.vocabulary, cando.a2.listening | Sun, rain, heat, cold and wind as said on radio and in conversation
vowel-harmony-atr | Vowel harmony | pronunciation | A2 | open-vowels-e-o, subject-pronoun-prefixes | cando.a2.phonology | Prefix vowels change with the root vowel (o-/ɔ-, e-/ɛ-, ye-/yɛ-); hearing it helps spelling and recognition
palatalisation-and-labialisation | Palatal and rounded consonants | pronunciation | A2 | digraph-consonants | cando.a2.phonology | k, g, h before front vowels and the rounded tw, dw, hw; Asante pronunciation of them
contractions-in-fast-speech | Contractions and elision | pronunciation | A2 | future-be, possessive-pronouns | cando.a2.phonology, cando.a2.listening | mɛ- from me-bɛ-, m'/w'/n' before vowels, dropped vowels between words in fast speech
grammatical-tone | Grammatical tone | pronunciation | A2 | two-level-tones, past-completive | cando.a2.phonology | Forms that differ only by tone, such as some aspect and negative forms, the optative against the negative, and the 3rd person plural against the 2nd singular prefix; learnt from audio
everyday-connectors | Everyday connectors | phrasing | A2 | conjunctions-tw | cando.a2.writing, cando.a2.speaking | Na, afei (then), enti, nanso and ɛfiri sɛ to join simple sentences
invitations-and-arrangements | Invitations and arrangements | phrasing | A2 | imperatives-tw, future-be | cando.a2.interaction, cando.a2.online | Inviting, accepting, declining politely, fixing a time and place
online-transactions | Online transactions | phrasing | A2 | shopping-money-vocab | cando.a2.online | Mobile money (MoMo) and ordering online, where Twi and English mix
relaying-the-main-point | Relaying the main point | phrasing | A2 | complementiser-se | cando.a2.mediation | Passing on the gist of a short message or announcement with ka sɛ
group-task-language | Working on a task together | phrasing | A2 | imperatives-tw, modals-tumi-ese-se | cando.a2.mediation, cando.a2.online | Asking what others think, suggesting, agreeing who does what
polite-requests | Polite requests | register | A2 | greetings-politeness, benefactive-ma | cando.a2.interaction | Mepa wo kyɛw, mesrɛ wo, softening a request, and asking through the right person
informal-messages | Informal messages | register | A2 | simple-online-posts, twi-english-everyday-mixing | cando.a2.writing, cando.a2.online | How Twi is typed in chats: 3 for ɛ, c or ) for ɔ, dropped accents, English mixed in; read it, write either way
left-hand-etiquette | The left hand | register | A2 | respect-titles-and-elders | cando.a2.interaction | Giving, receiving, waving and pointing with the left hand is rude; the apology when it cannot be helped
visiting-and-hospitality | Visiting: agoo, akwaaba, water | register | A2 | greetings-politeness | cando.a2.interaction, cando.a2.listening | Calling agoo at the door (answer: amee), being welcomed, being offered water, stating your mission after greetings
```

### B1 (38 concepts)

```concepts
relative-clauses-a-no | Relative clauses with a … no | grammar | B1 | conjunctions-tw, definite-no-indefinite-bi | cando.b1.grammar, cando.b1.reading | The relative marker a after the noun and no closing the clause, with a pronoun left in place where needed
focus-na | Focus with na | grammar | B1 | relative-clauses-a-no, question-words-tw | cando.b1.grammar, cando.b1.speaking | Putting a word first followed by na to stress it (it is Accra that …), also used with question words
topic-dee | Deɛ (as for) | grammar | B1 | focus-na | cando.b1.grammar | Deɛ after a word to make it the topic or contrast it (as for me …)
conditionals-se-a | If and when: sɛ … a | grammar | B1 | complementiser-se | cando.b1.grammar, cando.b1.speaking | Sɛ at the start and a at the end of the condition, for if and whenever
counterfactual-anka | Anka (would, would have) | grammar | B1 | conditionals-se-a | cando.b1.grammar | Anka for what would happen or would have happened
reported-speech-se | Reported speech | grammar | B1 | complementiser-se | cando.b1.grammar, cando.b1.mediation | Reporting statements and questions with ka sɛ and bisa sɛ, with pronoun shifts
consecutive-clauses | Narrative chains | grammar | B1 | serial-verbs-basic, past-completive | cando.b1.grammar, cando.b1.speaking | In a verb series or chain whose first verb is future, progressive or another non-past form, the following verbs take the consecutive prefix a-; after a past first verb, each verb carries the past; na links the clauses of a story
negation-in-serial-verbs | Negating a verb series | grammar | B1 | serial-verbs-basic, negation-nasal-prefix | cando.b1.grammar | In a negative serial construction the negation shows on more than one verb
adverbial-clauses | When, because, before, after | grammar | B1 | conditionals-se-a | cando.b1.grammar, cando.b1.writing | Berɛ a (when), ɛfiri sɛ and ɛsiane sɛ (because), ansa na (before), … akyi (after)
optative-subjunctive | Let him, may it | grammar | B1 | imperatives-tw | cando.b1.grammar | The n- form for wishes, third-person commands and blessings
causative-ma | Ma (make, let someone do) | grammar | B1 | benefactive-ma, optative-subjunctive | cando.b1.grammar, cando.b1.interaction | Ma before a person and a verb in its n- (optative) form for make, let or cause someone to do something; told apart from benefactive ma after the main verb
purpose-clauses-tw | So that, in order to | grammar | B1 | causative-ma, complementiser-se | cando.b1.grammar, cando.b1.writing | Purpose with sɛdeɛ (so that) plus a future or optative verb, with ama (so that, literally it gives) and with the go-and and come-and prefixes; result with enti and ama
verbal-nouns-tw | Verbal nouns | grammar | B1 | noun-plural-prefixes, serial-verbs-basic | cando.b1.grammar, cando.b1.reading | Nouns from verbs and verb phrases with an a- or n- prefix, sometimes with doubling or a suffix, for the act or result of doing (learning, eating); they fill the role an infinitive has in English
sentence-final-particles-tw | Sentence-final particles and wɔse | grammar | B1 | yes-no-questions, conjunctions-tw | cando.b1.grammar, cando.b1.listening | Clause-final particles that soften, urge or show attitude (o, oo, ɛ, anaa as a tag), told apart from the a that closes conditions and relatives; wɔse (they say) for hearsay; much of the meaning is in tone and length
work-and-study-vocab | Work and study | vocabulary | B1 | jobs-vocab | cando.b1.vocabulary | Work, trading, farming and school words; much office vocabulary is English
technology-internet-vocab | Technology and internet | vocabulary | B1 | twi-english-everyday-mixing | cando.b1.vocabulary, cando.b1.online | Mostly English words inside Twi grammar (phone, data, WhatsApp), with the few Twi terms in use
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Rent, compound house, landlord, building and land
everyday-admin-vocab | Everyday admin | vocabulary | B1 | work-and-study-vocab | cando.b1.vocabulary | Ghana Card, forms, bank and MoMo, the assembly; mostly English terms
ideophones-and-intensifiers | Ideophones and intensifiers | vocabulary | B1 | common-adjectives | cando.b1.vocabulary, cando.b1.speaking | Paa, koraa, yie, dodo and sound-symbolic words that intensify one adjective or verb each
abusua-and-kinship | Abusua: the matrilineal family | vocabulary | B1 | family-vocab | cando.b1.vocabulary, cando.b1.reading | Abusua (matrilineal clan), wofa (mother's brother), nua for siblings and cousins, and why my sister may be a cousin
life-events-vocab | Funerals, weddings, naming | vocabulary | B1 | abusua-and-kinship | cando.b1.vocabulary, cando.b1.listening | Ayie (funeral), aware (marriage), abadinto (naming), and what is said at each
nasalised-vowels | Nasal vowels | pronunciation | B1 | open-vowels-e-o | cando.b1.phonology | Vowels said through the nose, often not shown in spelling, which can change the word
spoken-fillers | Spoken fillers | phrasing | B1 | conjunctions-tw | cando.b1.interaction, cando.b1.listening | Fillers and backchannels heard in conversation and radio (ɛhɛ, saa?, na …, wate?)
idioms | Body-part idioms | phrasing | B1 | feelings-vocab | cando.b1.vocabulary, cando.b1.listening | Everyday idioms built on ani, bo, tirim, ano and other body parts; only attested idioms are taught
sequencing-a-story | Telling what happened | phrasing | B1 | consecutive-clauses, adverbial-clauses | cando.b1.speaking | Telling a story or film plot in order with afei, na, ɛno akyi
expressing-opinion | Giving an opinion | phrasing | B1 | complementiser-se | cando.b1.speaking, cando.b1.interaction | Me deɛ, misusu sɛ, ɛyɛ me sɛ: giving and asking opinions with reasons
cause-and-consequence | Cause and consequence | phrasing | B1 | adverbial-clauses | cando.b1.speaking, cando.b1.writing | Ɛfiri sɛ, ɛsiane sɛ, enti, ɛno nti for reasons and results
complaints-and-problems | Complaints and problems | phrasing | B1 | polite-requests, past-completive | cando.b1.interaction | Explaining a problem to a trotro mate, a seller or a landlord without causing offence
hopes-plans-ambitions | Hopes and plans | phrasing | B1 | future-be, pe-want-se | cando.b1.speaking | Plans and hopes, with Nyame pɛ a (God willing) as a natural add-on
online-comments-and-replies | Comments and replies | phrasing | B1 | informal-messages | cando.b1.online | Writing and reading comments under Ghanaian videos and posts, including the humour and the mixing
summarising-a-short-text | Summarising a short text | phrasing | B1 | reported-speech-se | cando.b1.mediation, cando.b1.reading | Giving the main points of a short Twi text or radio item in Twi or English
checking-understanding | Checking understanding | phrasing | B1 | question-words-tw | cando.b1.mediation, cando.b1.interaction | Wate? (do you understand?), asking what a word means and asking for repetition, and repeating back to check
informal-go-between | Go-between in conversation | phrasing | B1 | reported-speech-se | cando.b1.mediation | Relaying between a Twi-speaking elder and an English-speaking relative, a common heritage role
market-bargaining | Bargaining | phrasing | B1 | shopping-money-vocab, polite-requests | cando.b1.interaction | Haggling at the market: asking for a reduction, the seller's routines, closing the deal
formal-register | Formal register | register | B1 | respect-titles-and-elders, polite-requests | cando.b1.speaking, cando.b1.writing | Speech to elders, chiefs and officials: fuller forms, titles, less English, indirect requests
code-switching-register | When Twi-English mixing fits | register | B1 | twi-english-everyday-mixing | cando.b1.interaction, cando.b1.listening | Where mixing is normal (Accra, youth, work, radio) and where plain Twi is expected (elders, ceremonies)
condolence-and-congratulation | Ayekoo, damirifa due and other formulas | register | B1 | life-events-vocab | cando.b1.interaction, cando.b1.online | Ayekoo (well done) and its answer, damirifa due (condolences), afenhyia pa (season's greetings), and when each is said
religious-expressions-in-speech | God in everyday speech | register | B1 | greetings-politeness | cando.b1.listening, cando.b1.interaction | Nyame adom, Nyame nhyira wo, Awurade: formulas as common in speech as in church, taught as culture, not devotion
```

### B2 (29 concepts)

```concepts
verb-reduplication | Repeated verbs | grammar | B2 | serial-verbs-basic | cando.b2.grammar, cando.b2.listening | Doubled verb roots for repeated, scattered or intense action
adjective-plural-agreement | Plural adjectives | grammar | B2 | adjectives-after-noun, noun-plural-prefixes | cando.b2.grammar | Adjectives that take a plural form or doubling with a plural noun
complex-serial-constructions | Longer verb series | grammar | B2 | serial-verbs-basic, instrumental-de, benefactive-ma | cando.b2.grammar, cando.b2.writing | Three or more verbs for purpose, direction and result in one clause
emphasis-particles | Ara, mpo, deɛ, koraa | grammar | B2 | focus-na, topic-dee | cando.b2.grammar, cando.b2.speaking | Particles for exactly, even, as for and at all, and how they shift emphasis
aspect-choice-in-narrative | Choosing past, perfect or progressive | grammar | B2 | perfect-a, consecutive-clauses, progressive-re | cando.b2.grammar | Picking the form a native would use in a story or report, where English would use one past tense
akuapem-variant-recognition | Akuapem forms (recognition) | grammar | B2 | past-completive, numbers-time | cando.b2.listening, cando.b2.reading | Recognising Akuapem spellings and forms (abien for mmienu, final -e without -ɛ, other words) in church, books and some media. Recognition only
news-and-media-vocab | News and media | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary, cando.b2.listening | The words of radio and TV news in Twi: report, government, police, court
society-politics-vocab | Society and politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Government, parties, elections, parliament, and the Twi words radio uses for them
business-and-economy-vocab | Business and economy | vocabulary | B2 | shopping-money-vocab | cando.b2.vocabulary | Trade, prices, inflation, cocoa, the cedi
science-environment-vocab | Science and environment | vocabulary | B2 | nature-and-animals-vocab | cando.b2.vocabulary | Weather and climate, galamsey (illegal mining) and water pollution, health science
arts-culture-vocab | Arts and culture | vocabulary | B2 | leisure-sports-vocab | cando.b2.vocabulary | Highlife, hiplife, drill, Kumawood films, kente, adinkra symbols, festivals
word-building | Word building | vocabulary | B2 | noun-plural-prefixes, jobs-vocab | cando.b2.vocabulary | Agent nouns in -ni/-foɔ, abstract nouns, compounds and -ba (child of, member of)
chieftaincy-and-tradition-vocab | Chieftaincy and tradition | vocabulary | B2 | society-politics-vocab | cando.b2.vocabulary, cando.b2.reading | Ɔhene, ɔhemmaa, Asantehene, stool, linguist (ɔkyeame), festivals; part of everyday news
downstep-and-sentence-melody | Downstep and sentence melody | pronunciation | B2 | grammatical-tone | cando.b2.phonology | How high tones step down across a sentence and how this shapes natural rhythm
argument-connectors | Argument connectors | phrasing | B2 | cause-and-consequence | cando.b2.writing, cando.b2.speaking | Connectors for listing, contrasting and concluding in Twi argument
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.speaking, cando.b2.writing | Building a case the way Twi radio panellists do
hedging-and-nuance | Hedging | phrasing | B2 | expressing-opinion | cando.b2.speaking | Ebia (maybe), ɛte sɛ (it seems), softening claims
polite-disagreement | Polite disagreement | phrasing | B2 | expressing-opinion, indirectness-and-face | cando.b2.interaction | Disagreeing without confronting, especially with an elder
concession-and-opposition | Concession | phrasing | B2 | argument-connectors | cando.b2.writing | Nanso, mpo, sɛ … mpo a for although and even if
reformulating | Reformulating | phrasing | B2 | hedging-and-nuance | cando.b2.interaction | Saying it another way, nea mekyerɛ ne sɛ (what I mean is)
relaying-detailed-arguments | Relaying detailed arguments | phrasing | B2 | reported-speech-se, structuring-an-argument | cando.b2.mediation | Passing on the arguments of a Twi radio discussion in English or the reverse
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | polite-disagreement | cando.b2.mediation, cando.b2.interaction | Inviting views, giving the floor, developing others' points
online-collaboration | Online collaboration | phrasing | B2 | online-comments-and-replies | cando.b2.online | Group chats and shared tasks in Twi and mixed Twi-English, handling misunderstandings
verb-noun-collocations | Verb-noun collocations | phrasing | B2 | common-verbs, word-building | cando.b2.vocabulary, cando.b2.writing | Fixed verb-noun pairs: bɔ mmɔden (try hard), gye din (become famous), di dwuma (do a job)
proverbs-recognition | Proverbs (recognition) | phrasing | B2 | idioms | cando.b2.listening, cando.b2.reading | Noticing an ɛbɛ (proverb), the formulas that introduce one and its gist; proverbs are central to Akan speech. Recognition only at this level
following-radio-call-ins | Radio talk and call-in shows | phrasing | B2 | news-and-media-vocab, spoken-fillers | cando.b2.listening | Following fast Twi talk radio and phone-in shows, the main genre of Twi media
professional-writing-register | Professional writing | register | B2 | formal-register | cando.b2.writing | Letters, notices and announcements in Twi; much formal writing in Ghana is in English, so this is narrow
broadcast-twi-register | Broadcast Twi | register | B2 | news-and-media-vocab, formal-register | cando.b2.listening, cando.b2.reading | The register of Twi news on radio, TV and akannews.com: Twi terms where speech would use English
indirectness-and-face | Indirectness and face | register | B2 | formal-register | cando.b2.interaction, cando.b2.mediation | Indirect refusals and requests, speaking through an intermediary, and what not to say directly
```

### C1 (23 concepts)

```concepts
narrative-consecutive-chains | Folktale and narrative style | grammar | C1 | consecutive-clauses, aspect-choice-in-narrative | cando.c1.grammar, cando.c1.speaking | Long chains of events in anansesɛm and storytelling, with their opening and closing formulas
biblical-and-literary-forms-recognition | Bible and literary forms (recognition) | grammar | C1 | akuapem-variant-recognition | cando.c1.reading | Reading Twi Bible and older literary text (largely Akuapem-based, formal) as found in most written Twi. Recognition only
academic-lexicon | Academic and abstract words | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | Abstract nouns used in Twi broadcasting and education; many borrowed from English
proverbs-and-references | Proverbs and references | vocabulary | C1 | proverbs-recognition | cando.c1.vocabulary, cando.c1.listening | A working stock of common proverbs, adinkra meanings, highlife and Kumawood references
synonym-precision | Choosing the precise word | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.writing | Near-synonyms and their uses; when the Twi or the English word is the precise one
youth-and-street-slang-recognition | Youth and street slang (recognition) | vocabulary | C1 | code-switching-register | cando.c1.listening | Kumasi and Accra youth slang, Ghanaian Pidgin words (chale) and drill vocabulary in music. Recognition only
expressive-intonation | Expressive melody | pronunciation | C1 | downstep-and-sentence-melody | cando.c1.phonology | Pitch, lengthening and ideophones for emphasis, irony and storytelling
debate-and-persuasion | Debate and persuasion | phrasing | C1 | structuring-an-argument | cando.c1.speaking, cando.c1.interaction | Persuading the way Twi radio debaters do, including proverb use
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references | cando.c1.mediation | Explaining a proverb, a day name, a funeral custom or a song line to an outsider
idiomatic-fluency | Idiomatic fluency | phrasing | C1 | idioms, proverbs-and-references | cando.c1.interaction | Using idiom naturally and spontaneously
irony-and-understatement | Irony and understatement | phrasing | C1 | indirectness-and-face | cando.c1.listening, cando.c1.online | Irony, teasing and understatement in Twi comedy and conversation
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion | cando.c1.mediation | Guiding a group, summarising and weighing views
storytelling-and-anecdote | Storytelling (anansesɛm) | phrasing | C1 | narrative-consecutive-chains | cando.c1.speaking | Telling a story or anansesɛm with its formulas, audience interjections and songs
synthesis-of-sources | Synthesis of sources | phrasing | C1 | relaying-detailed-arguments | cando.c1.mediation, cando.c1.writing | Combining Twi radio, English print and social media into one account
wordplay-and-humour | Wordplay and humour | phrasing | C1 | irony-and-understatement | cando.c1.listening | Kumawood and comedy humour: wordplay, tone play, insults as jokes
written-cohesion | Written cohesion | phrasing | C1 | argument-connectors | cando.c1.writing | Linking long written Twi text
proverbs-in-use | Using proverbs | phrasing | C1 | proverbs-and-references, indirectness-and-face | cando.c1.speaking, cando.c1.interaction | Using a proverb to advise or close an argument, and who may use one with whom
register-switching | Register switching | register | C1 | code-switching-register, formal-register | cando.c1.speaking, cando.c1.online | Moving between street, everyday, formal and broadcast Twi and English as the situation changes
online-tone-and-register | Online tone | register | C1 | online-collaboration | cando.c1.online | Tone in Ghanaian online spaces, from comment banter to formal posts
strong-language-awareness | Insults and strong language (recognition) | register | C1 | register-switching | cando.c1.listening | Recognising insults and curses in films, comedy and music and how strong they are. Recognition only
literary-and-journalistic-register | Literary and journalistic register | register | C1 | broadcast-twi-register | cando.c1.reading, cando.c1.writing | Twi as written in news, literature and translation
fante-and-bono-recognition | Fante and Bono (recognition) | register | C1 | akuapem-variant-recognition | cando.c1.listening | Recognising Fante (Kofi Kinaata's lyrics, Cape Coast media) and Bono speech. Recognition only
verbal-taboos-and-euphemism | Verbal taboos and euphemism | register | C1 | indirectness-and-face | cando.c1.vocabulary, cando.c1.interaction | Topics said indirectly (death, the body, the chief) and their polite forms
```

### C2 (16 concepts)

```concepts
stylistic-order-and-ellipsis | Style: order and ellipsis | grammar | C2 | emphasis-particles, complex-serial-constructions | cando.c2.grammar | Native-like choices of what to front, repeat or leave out in long speech
connotation-and-nuance | Connotation | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | Connotations of near-synonyms, euphemisms and loans
rare-and-literary-lexicon | Rare and literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Old, literary and ceremonial words
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology | Full control of tone and melody so that fine meaning is clear
regional-accents | Regional accents | pronunciation | C2 | fante-and-bono-recognition | cando.c2.listening, cando.c2.phonology | Asante, Akuapem, Akyem, Kwahu, Bono and Fante accents, and Twi spoken by non-Akan Ghanaians. Recognition only
allusion-and-wordplay | Allusion and wordplay | phrasing | C2 | wordplay-and-humour, proverbs-in-use | cando.c2.listening, cando.c2.speaking | Half-quoted proverbs, song allusions and wordplay
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding a group to agreement, as an elder or family meeting does
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | literary-and-journalistic-register | cando.c2.mediation, cando.c2.reading | Explaining slant, register and irony in Twi news or lyrics
fine-modification | Fine modification | phrasing | C2 | hedging-and-nuance, connotation-and-nuance | cando.c2.interaction | Precise shades of certainty and degree
genre-conventions | Genre conventions | phrasing | C2 | written-cohesion | cando.c2.writing | Conventions of the obituary poster, funeral announcement, sermon and radio editorial
managing-online-friction | Managing online friction | phrasing | C2 | online-tone-and-register | cando.c2.online | Calming heated comment threads with tact
self-repair-and-restructuring | Self-repair | phrasing | C2 | reformulating | cando.c2.interaction, cando.c2.speaking | Restructuring mid-sentence so smoothly that listeners do not notice
social-meaning-of-variation | Social meaning of variation | register | C2 | register-switching, regional-accents | cando.c2.mediation, cando.c2.listening | What Asante against Akuapem, Kumasi against Accra, and mixing against plain Twi say about a speaker
institutional-and-diplomatic-register | Institutional register | register | C2 | formal-register, verbal-taboos-and-euphemism | cando.c2.writing, cando.c2.online | Twi for public statements and institutional communication
cross-cultural-mediation | Cross-cultural mediation | register | C2 | explaining-cultural-references | cando.c2.mediation | Mediating between Ghana, the diaspora and outsiders
royal-and-ceremonial-oratory | Royal and ceremonial oratory (recognition) | register | C2 | chieftaincy-and-tradition-vocab, proverbs-in-use | cando.c2.listening | The okyeame's speech, appellations and the talking-drum tradition. Recognition only
```

