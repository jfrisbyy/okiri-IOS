# Malay (ms): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026. AI only: no native-speaker
review exists for this work and none is assumed or promised; two independent AI reviewers will
stand in (`docs/curriculum/reviews/ms.md`, written by the resolver). Format:
`docs/curriculum/notes/README.md`.

**Resolver revision (9 Dec 2026, session 8).** The two AI reviews are in
`docs/curriculum/reviews/ms.md`; accepted fixes are applied here and in the map. Both reviewers
were AI; no native speaker checked this file. Main changes: `h-sound` corrected (h kept between
like vowels); *sangat* after the adjective no longer an error; spoken plural pronouns, *beliau*,
*baginda*, subject drop at A1, *tak payah*, *si*/*Sang*, *ber-...-an*, colloquial *ada* plus
verb added to existing blocks; Malaysian *setengah*, *selamat tengah hari*, decimal point and
*puluhan* type stated; the Indonesian "too much" *ke-...-an* moved to recognition; meN-
exceptions and object-focus aspect position added; default mastery and feed-path evidence rules
added to the §2 intro; 30 thin B2–C2 phrasing and register blocks expanded with checkable
mastery; recognition-only ids listed in §1; frequency §4.1 and §4.6 corrected.

**Variety taught** (from the map, `docs/curriculum/ms.md`): Standard Malaysian Malay (*Bahasa
Melayu*), educated Kuala Lumpur and national-broadcast usage, Johor-Riau based pronunciation
with a weak final *-a*, the 1972 common Roman spelling as codified by Dewan Bahasa dan Pustaka
(DBP). Spoken forms (*tak*, *nak*, *dah*, *kat*, *je*) are produced from A1 and written forms
are read from A1; both are accepted in every answer. Singapore and Brunei standard forms are
accepted; regional Malay, royal language, classical Malay and Jawi are recognition only.

**What was verified today (9 December 2026):**
- the map validates after this session's revision [V computed: `python3
  docs/curriculum/validate.py docs/curriculum/ms.md`, 218 concepts, OK];
- the licence of the primary frequency source, FrequencyWords, at its GitHub README and LICENSE
  file, and its Malay 2018 list, downloaded and measured [V, V computed] (§4);
- wordfreq's README: Malay is supported with three sources, and the data licence [V] (§4);
- the OPUS OpenSubtitles attribution request [V] (§4);
- the Malaya and Sastrawi LICENSE files (MIT) [V]; the MALINDO Morph Hugging Face mirror's
  licence tag [V, secondary] (§4).
Not verified today: the Leipzig Corpora Collection (its pages served a bot check and the direct
download URLs tried returned 404); the original MALINDO Morph repository (not reachable from
this session). Every Malay form, rule and placement below is [I] unless tagged otherwise.

**Rule kept throughout:** no Malay sentences. Affixes, particles, function words and single
citation forms appear as labels only (`can-do.md` §3).

---

## §1 Completeness check

The map was checked against every item of the checklist (`notes/README.md` §5). Nineteen
concepts were added and one was re-levelled (map header, "Revision (9 Dec 2026, session 8)").

### Grammar (G)

| # | Area | Covered by | Notes |
|---|---|---|---|
| G1 | Identity, existence, location | `zero-copula`, `ada-existential`, `adjective-predicates`, `formal-copulas` (B2) | Zero copula in speech; *adalah*/*ialah* produced from B2 |
| G2 | Nominal marking | `no-plural-and-doubling`, `numeral-classifiers`, added: `classifiers-and-measure-words` (A2), `demonstratives-ini-itu`, `nya-functions` (definiteness), `quantifiers` | No gender, case or articles; classifiers and *-nya*/*itu* carry what articles do elsewhere |
| G3 | Pronouns, pro-drop | `personal-pronouns` (incl. pro-drop, recognition A1, production accepted; spoken plurals; *beliau*), `kami-vs-kita`, `possession-and-nya`, `demonstratives-ini-itu`, added: `place-and-manner-demonstratives` (A1), `sendiri-and-diri` (reflexive), `pronoun-clitics-ku-mu`, `ellipsis-in-speech` (multi-element ellipsis, C1) | Pronoun avoidance is handled in `address-terms`. Pro-drop moved to A1 under `personal-pronouns` (resolver, reviews A10/B1) |
| G4 | Verb agreement | `no-verb-inflection` | N/A as morphology: Malay verbs never agree; the concept teaches the absence |
| G5 | Present / non-past | `no-verb-inflection`, `time-words-not-tense` | |
| G6 | Past / perfective | `time-words-not-tense`, `belum-pernah-masih`, `telling-what-you-did` | *dah/sudah*, *tadi*, *pernah* |
| G7 | Future / intention | `time-words-not-tense`, `modal-words-nak-boleh-kena` | *nak*, *akan* |
| G8 | Aspect | `time-words-not-tense`, `belum-pernah-masih`, added: `frequency-and-duration-words` (habitual) | Progressive *tengah/sedang*; completive *dah*; experiential *pernah* |
| G9 | Negation, negative pronouns, scope | `negation-tak-and-bukan`, `belum-pernah-masih`, `imperatives-and-jom` (*jangan*), added: `indefinites-and-negative-scope` (A2) | |
| G10 | Questions | `yes-no-questions`, `question-words`, `discourse-particles` (tags *kan*, *ke*), `indirect-questions-sama-ada` | *-kah* recognition at A1, written use B1–B2 |
| G11 | Imperatives, hortatives | `imperatives-and-jom`, `polite-requests`, `particle-lah-basics` | *jom*, *mari*, *sila*, *tolong*, *jangan* |
| G12 | Modality | `modal-words-nak-boleh-kena`, `guessing-and-advice-words`, `hedging-adverbs` | |
| G13 | Comparison | `comparatives`, `ter-prefix`, `se-prefix-uses` | |
| G14 | Quantity | `numbers-time`, `numeral-classifiers`, added: `classifiers-and-measure-words`, `ordinals-and-fractions` (A2), `quantifiers`, `large-numbers-and-figures` | |
| G15 | Space, motion, direction | `basic-prepositions-di-ke-dari`, added: `location-nouns`, `place-and-manner-demonstratives` (A1), `prepositions-pada-kepada-daripada` (A2), `directions-vocab` | Motion verbs (*pergi*, *datang*, *balik*, *naik*, *turun*, *masuk*, *keluar*) taught inside `location-nouns` (named in its map description) and `common-verbs` |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `conjunctions-and-sequence`, `time-clauses`, added: `frequency-and-duration-words` | |
| G17 | Coordination | `conjunctions-and-sequence`, `everyday-connectors` | |
| G18 | Adverbial subordination | `kalau-and-bila`, `purpose-untuk-and-nak`, `time-clauses`, `concession-and-condition`, `formal-clause-linking`, `cause-and-consequence` | |
| G19 | Relative clauses | `yang-the-one`, `yang-relative-clauses` | The English-modelled relative *di mana* noted in the block |
| G20 | Complements, reported speech, indirect questions | `reporting-kata-and-bahawa`, added: `indirect-questions-sama-ada` (B1) | |
| G21 | Conditionals | `kalau-and-bila`, `concession-and-condition`, added: `hypothetical-and-counterfactual` (B2) | No verb change; unreal meaning from conjunctions and *dah*, *tentu* |
| G22 | Voice and valency | `di-passive`, `object-focus`, `kena-passive`, `ter-prefix`, `suffix-kan` (causative, benefactive), `suffix-i` (applicative, locative), `memper-verbs` (causative), `ber-prefix` (middle), `reciprocal-and-rhyming-doubles`, `choosing-the-voice` | The voice system is the core of B1 |
| G23 | Mood, evidentials | `guessing-and-advice-words`, `hedging-adverbs` (*kononnya*, hearsay), `hopes-plans-ambitions` (*semoga* optative, named in its map description) | N/A as verb morphology: Malay has no subjunctive or evidential inflection |
| G24 | Non-finite forms, serial verbs | `verb-chains` (re-levelled to A2), `purpose-untuk-and-nak`, `nominal-style`, `pe-an-and-per-an-nouns` | No infinitives or participles; bare verbs serve as nouns |
| G25 | Information structure | `object-focus`, `choosing-the-voice`, `nya-exclamations-and-topics`, `written-focus-particles`, `contrastive-emphasis`, added: `yang-clefts-and-fronting` (B1) | |
| G26 | Word formation | all affix concepts, `doubling-for-meaning`, `reciprocal-and-rhyming-doubles`, `root-word-families`, `stacked-affixes`, `word-building`, added: `compound-words` (B1), `loan-affixes` (B2) | |
| G27 | Discourse and final particles | `particle-lah-basics`, `discourse-particles`, `juga-and-pun`, `written-focus-particles`, added: `interjections-and-reactions` (A2) | |
| G28 | Ellipsis, cohesion | `ellipsis-in-speech`, `written-cohesion`, `nya-functions` | Formal reference words (*tersebut*, *berkenaan*) in `written-cohesion` (named in its map description) |
| G29 | Honorific morphology | `address-terms`, `honorifics-in-the-news`, `royal-language` | Not morphological in Malay: lexical honorifics and titles only |
| G30 | Literary and archaic (recognition) | `pronoun-clitics-ku-mu`, `classical-sentence-markers`, `legal-and-official-formulas`, `classical-malay-reading`, `jawi-script-recognition` | |

### Pronunciation (P)

| # | Covered by | Notes |
|---|---|---|
| P1 Segments, hard contrasts | `six-vowels`, `two-e-sounds`, `final-k-glottal-stop`, `digraphs-ng-ny-sy`, `r-sound`, `loanword-sounds`, added: `unaspirated-stops`, `h-sound` (A1), `vowel-sequences` (A2) | |
| P2 Stress, length, tone | `even-stress`, `final-a-as-schwa` | No tone, no phonemic length |
| P3 Connected speech | `final-diphthongs-in-speech`, `connected-speech-reductions`, `vowel-sequences` | |
| P4 Intonation | `question-intonation`, `particle-intonation`, `contrastive-emphasis`, `expressive-intonation`, `prosody-for-precision` | |
| P5 Script–sound, reading aloud | `alphabet-and-spelling-aloud`, `six-vowels`, added: `old-spellings-and-names` (A2), `broadcast-pronunciation` | The letter *e* is the one ambiguity |
| P6 Regional accents | `dialect-phonology-recognition`, `regional-accents`, `singapore-and-brunei-malay` | |

### Vocabulary (V)

| # | Covered by | Notes |
|---|---|---|
| V1 Shared ids | All 103 shared ids of `can-do.md` §2 | [V computed: can-do.md §2 ids vs map ids, 103/103, resolver re-check 9 Dec 2026] |
| V2 Lemma targets | Map §3: ~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+ | Counting rules (root plus affix) in map §3; bands in §4 below |
| V3 Word formation, collocation | `root-word-families`, `word-building`, `verb-noun-collocations`, `compound-words`, `loan-affixes` | |
| V4 Culture-bound | `family-vocab`, `address-terms`, `food-drink-vocab`, `everyday-religious-formulas`, added: `festivals-and-religion-vocab` (A2), `birth-order-kin-titles` (B1), `proverbs-and-references` | |

### Register (R) and script (S)

| # | Covered by | Notes |
|---|---|---|
| R1 Address, politeness | `address-terms`, `greetings-politeness`, `polite-requests`, `formal-register`, `honorifics-in-the-news`, `royal-language`, `birth-order-kin-titles` | |
| R2 Spoken vs written, online | `spoken-and-written-pairs`, `informal-messages`, `formal-register`, `online-tone-and-register` | |
| R3 Varieties, code-switching | `code-switching-with-english`, `malaysia-indonesia-differences`, `singapore-and-brunei-malay`, `colloquial-malaysian-malay`, `dialect-phonology-recognition`, `social-meaning-of-variation` | |
| R4 Strong language | `strong-language-awareness` | Recognition only |
| S1 Orthography | `six-vowels` (one letter, two *e*'s), `di-joined-or-apart`, `no-plural-and-doubling` (hyphen), added: `compound-words`, `old-spellings-and-names`, `prepositions-pada-kepada-daripada`, `jawi-script-recognition` (C1) | Latin script, no diacritics in normal writing; no script track |
| S2 Typing and input | `informal-messages` (chat spellings *x*, *2*), map brief §2.3 | N/A as a concept: a standard keyboard types everything; no special letters |
| S3 Reading aids and fading | `six-vowels`, `two-e-sounds` | The only aid is a pronunciation mark for *é* vs schwa on word cards (dictionary convention); shown A1–A2, on tap only from B1, gone from B2 *(judgement)* |

### Malay-specific needs beyond the checklist

Each is covered by its own concept: the affix system (`men-prefix`, `ber-prefix`, `di-passive`,
`suffix-kan`, `suffix-i`, `ter-prefix`, `memper-verbs`, `pe-and-an-nouns`, `ke-an-nouns`,
`pe-an-and-per-an-nouns`, `se-prefix-uses`, `stacked-affixes`, `loan-affixes`); the voice system
(`di-passive`, `object-focus`, `kena-passive`, `choosing-the-voice`); reduplication
(`no-plural-and-doubling`, `doubling-for-meaning`, `reciprocal-and-rhyming-doubles`);
classifiers (`numeral-classifiers`, `classifiers-and-measure-words`); clusivity
(`kami-vs-kita`); the enclitic *-nya* (`possession-and-nya`, `nya-functions`,
`nya-exclamations-and-topics`); the spoken–written gap (`spoken-and-written-pairs`,
`verbs-as-whole-words`, `connected-speech-reductions`); pronoun avoidance and kin titles
(`address-terms`, `birth-order-kin-titles`); Malaysia–Indonesia differences
(`malaysia-indonesia-differences`); English mixing (`code-switching-with-english`); the
prescriptive preposition rules (`prepositions-pada-kepada-daripada`); royal language
(`royal-language`); Jawi (`jawi-script-recognition`).
Not applicable: tone, noun classes, gender, case, evidential morphology, ideophones as a
grammatical class (expressive words are handled in `interjections-and-reactions` and
`colloquial-malaysian-malay`).

### Recognition-only ids

Map descriptions end "recognition only" (the `ln.md` §12 convention), so the app sets
`productive = false` and `MasteryRule` takes recognition and comprehension evidence only:
- grammar (need the FE-21 owner's exemption from the "one productive use" rule):
  `pronoun-clitics-ku-mu`, `classical-sentence-markers`, `classical-malay-reading`;
- pronunciation (not counted for level-up, D8): `connected-speech-reductions`,
  `dialect-phonology-recognition`, `regional-accents`;
- register: `strong-language-awareness`, `royal-language`, `jawi-script-recognition`.
Deliberately productive (explicit criterion in the block instead): `verbs-as-whole-words`
(either form produced), `honorifics-in-the-news` (*beliau* produced in a formal report).

---

## §2 Grammar and usage notes, per concept

Grouped by level, then category, in map order. 218 blocks, one per concept id. "Mastery
evidence" is what the app should see before marking a concept known; it never includes
pronunciation for level-up (D8).

**Default mastery rule** *(judgement)*, applying to every block unless the block states
otherwise: ≥80% correct over ≥10 scored items spread across ≥2 sessions on different days, with
at least one production item for productive concepts. Where a block names an AI-judge rubric,
the judge is an AI model (no native rater), scores each named dimension 0–4, and a pass is ≥3 on
each named dimension in two tasks on different days.

**Feed path and lesson path** *(judgement)*:
- **Feed evidence** (word taps that resolve correctly, in-clip comprehension items, tap-to-expand
  on a form the concept owns) counts toward **recognition credit** for any concept.
- **Recognition-only concepts** (§1 list) can be mastered from feed evidence alone.
- **Productive concepts** (all others) need at least one lesson-path production item (typed or
  spoken answer, role-play turn, transformation) on top of recognition credit; feed evidence
  alone never completes them.
- The clip-side item for each concept is the concept's own forms or frame as listed in its
  block: a tap on a listed form, or a comprehension item whose answer turns on it. Blocks name a
  feed item explicitly only where it differs from this.

### A1

#### `no-verb-inflection` · A1 · grammar
- **Form:** one verb form for all persons, numbers and times; no endings at all [I].
- **Meaning and use:** who acts comes from the subject; when, from time words or context. Natives add a time word only when context does not make the time clear [I].
- **Typical errors:** es, fr, pt-BR, hi learners look for an ending and over-mark time; en learners attach *sudah* to every past event as a tense.
- **Teach and test:** contrast card at the first lesson ("one form, always"); recognition with mixed-person subjects; mastery = correct production across persons and times in short dialogues with no added time marker where none is needed.

#### `svo-word-order` · A1 · grammar
- **Form:** subject, verb, object; time words at the start or end of the clause [I].
- **Meaning and use:** basic statement order; topic-first variants come later (`object-focus`, `yang-clefts-and-fronting`).
- **Typical errors:** hi learners place the verb last; zh-Hans learners put time and place before the verb inside the clause, which Malay tolerates for time but not for place phrases [I].
- **Teach and test:** word tiles at A1; reordering tasks; mastery = ordered production without tiles.

#### `head-first-noun-phrase` · A1 · grammar
- **Form:** noun, then adjective, then owner, then *ini*/*itu* [I].
- **Meaning and use:** every noun phrase; the most frequent early structure.
- **Typical errors:** en and zh-Hans learners put the describer first, the most persistent early error (map §5); es, fr, pt-BR get positive transfer for adjectives but not for demonstratives.
- **Teach and test:** tiles, then free typing; error-tagged feedback that names the order; mastery = 90% correct order in free production over two sessions *(judgement)*.

#### `personal-pronouns` · A1 · grammar
- **Form:** *saya*, *aku*, *awak*, *kamu*, *anda*, *dia*, *ia* (written third person; in current Malaysian usage mostly for things and events, also for people in formal or older writing; recognition), *kami*, *kita*, *mereka*; one form for subject, object and owner [I]. Spoken plurals *korang* (from *kamu orang*), *kitorang*/*kitaorang* (*kita orang*), *diorang*/*dorang* (*dia orang*): recognition from A1, production accepted from A2 [I]. *beliau*, the respectful third person of news and polite speech: recognition from A2, produced in formal tasks from B1 (`honorifics-in-the-news`) [I].
- **Meaning and use:** *saya* is the safe default; *aku* only between intimates; second-person pronouns are avoided in polite speech (`address-terms`); *dia* is he or she. Subjects (and often objects) that context makes clear are routinely left out from the first everyday exchanges: recognised from A1, production with the subject dropped accepted [I]. `ellipsis-in-speech` (C1) keeps the harder multi-element drops of fast talk.
- **Typical errors:** en learners use *kamu* or *awak* to strangers; Indonesian-trained learners use *kamu* neutrally (`malaysia-indonesia-differences`); learners use *dia* for a respected person in a formal report where *beliau* is expected (B1 on).
- **Teach and test:** chunk *saya* first; teach the second person together with titles; the spoken plurals and subject drop as listening items with tap-to-expand. Mastery = correct first-person choice and no bare second-person pronoun to an older stranger in role-play; recognition of *korang*/*kitorang*/*diorang* and of a dropped subject in clip items.

#### `kami-vs-kita` · A1 · grammar
- **Form:** *kami* (we, not you) and *kita* (we, including you); spoken exclusive *kitorang* [I].
- **Meaning and use:** clusivity. In casual Malaysian speech exclusive "we" is very often *kitorang*, with *kami* the careful or written form, and *kita* is also used loosely; so *kami* is taught for clarity, and *kita* and *kitorang* are accepted where the listener's inclusion is unclear [I] *(judgement)*.
- **Typical errors:** en, es, fr, pt-BR and hi lack the distinction and learners default to *kita*; zh-Hans speakers who use 咱们 against 我们 have a ready model (positive transfer), though many southern speakers use 我们 for both [I].
- **Teach and test:** picture items showing who is included; listening items with *kitorang*; mastery = correct choice where inclusion is clear.

#### `zero-copula` · A1 · grammar
- **Form:** subject followed directly by a noun, adjective or place phrase; *adalah*, *ialah* are recognition only until B2 [I].
- **Meaning and use:** the normal way to identify and describe in speech; the copulas belong to formal writing and definitions.
- **Typical errors:** es, pt-BR and fr learners insert *adalah* for every "be" (map §5); en learners do the same.
- **Teach and test:** flag *adalah* in casual dialogue as "formal, not wrong"; mastery = no copula in casual production tasks.

#### `ada-existential` · A1 · grammar
- **Form:** *ada* (there is, have, be present); *tak ada*, *tiada* for absence [I].
- **Meaning and use:** existence, possession and presence in one word; also asking whether a shop has something. Colloquial *ada* plus verb (emphatic or affirming that something did happen) is frequent in Malaysian speech: recognition only at this level [I].
- **Typical errors:** learners use *ada* as a copula before adjectives; en learners use *mempunyai* (formal "possess") in speech; reading colloquial *ada* plus verb as existence.
- **Teach and test:** shop and room scenarios; contrast *ada* with zero copula; mastery = correct existential and possessive use in transactions.

#### `negation-tak-and-bukan` · A1 · grammar
- **Form:** *tak* (spoken) and *tidak* (written) before verbs and adjectives; *bukan* before nouns and to correct; *bukan* also as a tag [I].
- **Meaning and use:** the verb/noun split is the core rule; *tak* and *tidak* both accepted everywhere.
- **Typical errors:** all learners use *tidak* before nouns; Indonesian *nggak* appears from online material.
- **Teach and test:** sorting task (noun vs predicate); mastery = correct choice of *bukan* vs *tak* in production.

#### `time-words-not-tense` · A1 · grammar
- **Form:** *dah/sudah*, *tengah/sedang*, *nak/akan*, *tadi*, *semalam*, *esok*, *nanti* [I].
- **Meaning and use:** aspect and time are lexical and optional; spoken forms first.
- **Typical errors:** en learners treat *sudah* as obligatory past; zh-Hans learners map *sudah* onto *le* fully, which overlaps only partly [I].
- **Teach and test:** timeline cards; feedback that removes unneeded markers; mastery = time words used where needed and omitted where context is clear.

#### `yes-no-questions` · A1 · grammar
- **Form:** rising intonation on a statement; final *tak*; spoken tag *ke*; formal *adakah* and suffix *-kah* recognition only [I].
- **Meaning and use:** speech asks with intonation and tags; *adakah* belongs to forms and formal writing.
- **Typical errors:** learners front *adakah* in casual speech, sounding like a questionnaire [I].
- **Teach and test:** listening for the rise; answer with *ya*/*tak* or the repeated verb; mastery = understood questions in role-play without *adakah*.

#### `question-words` · A1 · grammar
- **Form:** *apa*, *siapa*, *mana*, *bila*, *kenapa*, *macam mana* (*bagaimana*), *berapa* [I].
- **Meaning and use:** in speech often left in place (in situ); fronted in writing.
- **Typical errors:** confusing *bila* (when, question) with *apabila* (when, conjunction) later; en learners always front.
- **Teach and test:** answer-matching; both positions accepted; mastery = correct word for the information sought.

#### `no-plural-and-doubling` · A1 · grammar
- **Form:** bare noun for one or many; *banyak*, *semua*, numbers; full doubling with a hyphen [I].
- **Meaning and use:** plural only when it matters; doubling adds variety or plurality and is not used with a number [I].
- **Typical errors:** doubling after a number or *banyak* (all native languages); writing doubles without the hyphen.
- **Teach and test:** contrast cards (number vs doubling); mastery = no double after a quantity word.

#### `numeral-classifiers` · A1 · grammar
- **Form:** *orang* (people), *buah* (objects), *ekor* (animals); *se-* for one [I].
- **Meaning and use:** classifiers between number and noun; speech often drops them or uses *satu*, accepted.
- **Typical errors:** zh-Hans learners transfer their larger set (positive but over-applied); en learners omit them in writing.
- **Teach and test:** the three core classifiers only at A1 (the rest in `classifiers-and-measure-words`); mastery = correct core classifier in written counting.

#### `demonstratives-ini-itu` · A1 · grammar
- **Form:** *ini*, *itu* after the noun or alone; spoken *ni*, *tu* [I].
- **Meaning and use:** pointing and, with *itu*, marking known referents (a definite-like use).
- **Typical errors:** en learners put them before the noun.
- **Teach and test:** pointing tasks; mastery = correct position in free production.

#### `possession-and-nya` · A1 · grammar
- **Form:** possessed then possessor; enclitic *-nya* for his, her, its; spoken *punya* recognition [I].
- **Meaning and use:** no possessive marker between the nouns; *-nya* very frequent.
- **Typical errors:** en and zh-Hans learners reverse the order; *punya* over-used by learners who hear Manglish [I].
- **Teach and test:** family-tree items; mastery = correct order with nouns and with *-nya*.

#### `modal-words-nak-boleh-kena` · A1 · grammar
- **Form:** *nak* (*hendak*, *mahu*), *boleh*, *kena*, *perlu*, *mesti*, *harus* (recognition); *tak payah* and *tak perlu* for "no need" [I].
- **Meaning and use:** want, can or may, must, no need; *kena* is the everyday obligation word in Malaysia, and *tak payah* its everyday negative counterpart [I]. Adversative *kena* plus verb (fined, scolded: `kena-passive`, B1) is met in A1–A2 clips; it is flagged for recognition here so the two *kena* are told apart when first heard.
- **Typical errors:** Indonesian *bisa* for can; *harus* used as the default must (Indonesian habit); reading adversative *kena* as "must"; *tak boleh* (not allowed) where *tak payah* (no need) is meant.
- **Teach and test:** request and permission role-plays; one recognition item pair (modal vs adversative *kena*); mastery = correct modal for the intent.

#### `imperatives-and-jom` · A1 · grammar
- **Form:** bare verb; *tolong*, *jangan*, *jom*, *mari*, *sila*; softener *-lah* [I].
- **Meaning and use:** direct instructions are softened by particles and titles; *sila* on signs and formal speech.
- **Typical errors:** bare imperatives to elders sound blunt; *sila* in casual speech sounds stiff.
- **Teach and test:** sign reading and polite request tasks; mastery = softened imperative to a stranger.

#### `basic-prepositions-di-ke-dari` · A1 · grammar
- **Form:** *di*, *ke*, *dari*, *dengan*; spoken *kat* (*dekat*) [I].
- **Meaning and use:** location, direction, source, accompaniment; *kat* dominant in Malaysian speech [I].
- **Typical errors:** *di* joined to the place in writing (`di-joined-or-apart`); *dari* with people where the standard wants *daripada*.
- **Teach and test:** map tasks; mastery = correct choice for at, to and from.

#### `particle-lah-basics` · A1 · grammar
- **Form:** *-lah* (written, joined), *la* (chat) [I].
- **Meaning and use:** softens or insists; fixed uses first (with imperatives, short answers).
- **Typical errors:** over-use by learners imitating Manglish; zh-Hans learners equate it with Mandarin *la*, which overlaps partly [I].
- **Teach and test:** chunk-only at A1; recognition in dialogues; mastery = appropriate use in fixed frames, not freely.

#### `verbs-as-whole-words` · A1 · grammar
- **Form:** frequent verbs learnt as wholes, with and without *meN-* [I].
- **Meaning and use:** speech often drops *meN-*; both forms accepted.
- **Typical errors:** learners strip prefixes from intransitive *ber-* verbs, where the bare form is wrong or changes meaning.
- **Teach and test:** word cards show both forms; mastery = understood in both forms in listening and the verb produced in either form in a short speaking or writing task (productive; not recognition only).

#### `adjective-predicates` · A1 · grammar
- **Form:** subject plus adjective; intensifiers *sangat*, *betul*, *sikit*, *tak berapa* [I].
- **Meaning and use:** description with no copula. *sangat* before or after the adjective (after is commoner in everyday speech); *betul* and *sikit* after; *tak berapa* before [I] (TD lists *sangat* among intensifiers that take either position).
- **Typical errors:** copula insertion; stacking *sangat* with *paling* or *ter-*; *sangat* with an action verb (it intensifies adjectives and a small set of feeling verbs of the *suka* type) [I].
- **Teach and test:** describing pictures; mastery = intensifiers in an accepted position (both *sangat* orders accepted).

#### `yang-the-one` · A1 · grammar
- **Form:** *yang* plus adjective as a pick-out phrase [I].
- **Meaning and use:** choosing in shops; prepares `yang-relative-clauses`.
- **Typical errors:** omitting *yang* in choosing tasks.
- **Teach and test:** menu and colour choice; mastery = correct selection phrase in transactions.

#### `place-and-manner-demonstratives` · A1 · grammar
- **Form:** *sini*, *situ*, *sana* with *di*, *ke*, *dari*; *begini*, *begitu*, spoken *camni*, *camtu* (also *macam ni*, *macam tu*) [I].
- **Meaning and use:** here, there (near listener), over there; like this, like that. Speech uses the spoken manner forms almost always [I].
- **Typical errors:** en learners use *ini*/*itu* for here/there; *situ* vs *sana* distance confusion for all.
- **Teach and test:** pointing and direction tasks; mastery = correct place word in direction-giving.

#### `location-nouns` · A1 · grammar
- **Form:** *atas*, *bawah*, *dalam*, *luar*, *depan*, *belakang*, *sebelah*, *tepi*, *tengah*, *antara* after *di*, *ke*, *dari*; motion verbs *pergi*, *datang*, *balik*, *naik*, *turun*, *masuk*, *keluar* [I].
- **Meaning and use:** location nouns do the work of English prepositions; *naik* is used for boarding vehicles [I].
- **Typical errors:** dropping *di* before the location noun; hi learners place them after the noun (postposition habit).
- **Teach and test:** room and map pictures; mastery = correct location phrase in descriptions and directions.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core high-frequency nouns, function words and expressions not owned by a topic set.
- **Size target:** ~400 lemmas of the A1 ~1,000 *(judgement)*; ranks 1–1,000 of the §4 list.
- **Each entry carries:** spoken and written form where they differ, *é*/schwa mark for every *e*, root and affix pattern, Indonesian counterpart where it differs.
- **Teach and test:** spaced recall and listening recognition; mastery = recall plus recognition in a clip.

#### `numbers-time` · A1 · vocabulary
- **Scope:** *satu* to *sepuluh*, *belas*, *puluh*, *ratus*, *ribu*; *se-* forms; ringgit and sen; *pukul*, *setengah*, *suku*; dates.
- **Size target:** ~60 items; rank band 1–1,000.
- **Each entry carries:** spoken short forms in prices (heard in markets) as recognition [I]; for clock time, the Malaysian order (*pukul* + hour + *setengah* = half past that hour) and the Indonesian contrast (*setengah* before the next hour = half past the hour before), flagged on the card so Indonesian material is not misread [I].
- **Teach and test:** dictation of prices and times; mastery = correct listening transcription and spoken production of prices and half-hours.

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, children, siblings with relative age (*abang*, *kakak*, *adik*), grandparents; extended kin in `birth-order-kin-titles`.
- **Size target:** ~30; band 1–1,000.
- **Each entry carries:** whether the word also works as a term of address.
- **Teach and test:** family-tree tasks; mastery = describing one's family.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** mamak and kopitiam menu items, drinks with their order modifiers (iced, less sugar), ordering words; halal default *(judgement)*.
- **Size target:** ~80; band 1–2,000 (dish names rank lower than their usefulness).
- **Each entry carries:** loan source where useful (Tamil, Hokkien, English).
- **Teach and test:** ordering role-play; mastery = completed order.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, household objects. **Size:** ~50; band 1–2,000.
- **Each entry carries:** classifier where it is not *buah* (cross-ref `classifiers-and-measure-words`).
- **Teach and test:** picture labelling, room description; mastery = recall plus use with `location-nouns`.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colours, *warna* plus colour, light and dark modifiers. **Size:** ~15; band 1–2,000.
- **Each entry carries:** position after the noun.
- **Teach and test:** choosing items in shops; mastery = correct noun-colour order.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts, with the metaphorical *hati* (liver, used for feelings) flagged [I]. **Size:** ~40; band 1–2,000.
- **Each entry carries:** use with *sakit* (prepares `health-vocab`).
- **Teach and test:** picture recall; mastery = recall plus a pain description.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** everyday clothes; *baju kurung*, *baju Melayu*, *tudung*, *songkok* by name, without religious commentary *(judgement)*. **Size:** ~30; band 1–3,000.
- **Each entry carries:** the verb used for wearing (*pakai*) and the *ber-* forms of wearing (prepares `ber-prefix`).
- **Teach and test:** shopping tasks; mastery = recall in context.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** heat, rain, storms, haze (*jerebu*), monsoon (*musim tengkujuh*), floods. **Size:** ~25; band 1–3,000.
- **Each entry carries:** tropical setting; no four-season frame.
- **Teach and test:** weather report listening; mastery = describing today's weather.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** shops, *pasar*, *masjid*, *kedai*, station, clinic, as on signs. **Size:** ~50; band 1–2,000.
- **Each entry carries:** sign spelling and the common English equivalent seen on bilingual signs.
- **Teach and test:** sign reading; mastery = recognition on real sign photos.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *kiri*, *kanan*, *terus*, *belok*, *dekat*, *jauh*, *simpang*, *lampu isyarat*. **Size:** ~25; band 1–2,000.
- **Each entry carries:** use inside imperative frames, with `location-nouns` and the place words of `place-and-manner-demonstratives` (now prerequisites).
- **Teach and test:** map listening tasks; mastery = following and giving a three-step route.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs; *pe-* job words recognised as wholes before `pe-and-an-nouns`. **Size:** ~40; band 1–3,000.
- **Each entry carries:** root and affix pattern (stored, not taught yet).
- **Teach and test:** introductions; mastery = stating own and family members' jobs.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days (with *hari*), months, wet and dry seasons, day-month-year dates; Islamic months recognition later (`festivals-and-religion-vocab`). **Size:** ~30; band 1–2,000.
- **Each entry carries:** abbreviations seen on forms and receipts.
- **Teach and test:** calendar tasks; mastery = reading and saying dates.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** frequent adjectives and opposites. **Size:** ~80; band 1–1,000.
- **Each entry carries:** intensifier pattern; spoken variants (*sikit*/*sedikit*).
- **Teach and test:** opposite pairs, describing; mastery = recall plus predicate use.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the most frequent verbs. **Size:** ~120; band 1–1,000.
- **Each entry carries:** bare and prefixed form, spoken and written form, whether *meN-* or *ber-*.
- **Teach and test:** recall in both forms; mastery = recognition of both forms in listening and production of one.

#### `six-vowels` · A1 · pronunciation
- **Contrast:** *a*, *i*, *u*, *o*, schwa, *é*; the letter *e* writes two sounds [I].
- **Scoring:** transcript-only today (did the ASR return the intended word); phoneme scoring later on MMS/Omnilingual alignment.
- **Minimal-pair families:** schwa vs *é* pairs (developed in `two-e-sounds`); *i*/*é* and *u*/*o* in closed final syllables, where the spelling and sound vary [I].
- **Card:** every *e* marked on A1–A2 word cards (S3 aid).

#### `final-a-as-schwa` · A1 · pronunciation
- **Contrast:** final open *-a* weak, schwa-like, in the Malaysian norm; full *a* (Singapore school norm) accepted [I; history V, secondary, per map].
- **Scoring:** never scored as wrong in either form; intelligibility only.
- **Teach:** listening exposure to both; reference audio Malaysian.
- **Card:** shows the Malaysian realisation with the alternative noted.

#### `final-k-glottal-stop` · A1 · pronunciation
- **Contrast:** *k* at the end of a syllable in native and older loan words is a glottal stop: word-final, and also inside a word before another consonant (the *rakyat*, *maklum* type); some recent English loans keep a *k*; final *p*, *t* unreleased [I]. Apostrophe spellings for a glottal stop (the *Dato'* type) are read the same way.
- **Scoring:** phoneme scoring later (released vs glottal); transcript-only now.
- **Typical errors:** en, fr, es release the stop, word-finally and medially; zh-Hans learners drop it entirely.
- **Minimal-pair family:** final glottal stop vs open syllable; medial glottal stop before a consonant vs released *k*.

#### `digraphs-ng-ny-sy` · A1 · pronunciation
- **Contrast:** *ng* and *ny* as single consonants, also word-initially; *ng* vs *ngg*; *sy*, *kh*, *gh* in loans [I].
- **Scoring:** word-initial *ng* scoreable by alignment later; transcript-only now.
- **Typical errors:** en, fr, es insert a *g* after *ng* or a vowel before word-initial *ng*.
- **Minimal-pair families:** *ng* vs *ngg*; *ny* vs *n* plus *y*.

#### `r-sound` · A1 · pronunciation
- **Contrast:** tapped or trilled *r*; final *r* weak or dropped in much Peninsular speech, accepted [I].
- **Scoring:** feedback only for uvular or approximant *r* (fr, en); never blocks.
- **Teach:** es, pt-BR transfer positive.
- **Card:** both final realisations playable.

#### `even-stress` · A1 · pronunciation
- **Contrast:** weak lexical stress, usually penultimate unless the penult has schwa; phrase-final prominence [I].
- **Scoring:** not scored; feedback on heavy English-style stress only.
- **Typical errors:** en learners reduce unstressed vowels.
- **Teach:** rhythm shadowing on short phrases.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names close to English in Malaysia; Indonesian names differ [I] (verify, map §6.6).
- **Scoring:** transcript-only (spelled sequence correct).
- **Use:** names, emails, plate numbers.
- **Card:** letter names with Malaysian audio.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise for yes/no questions without a question word; level or fall with question words [I].
- **Scoring:** feedback only (pitch contour), not level-up.
- **Typical errors:** zh-Hans learners may flatten the rise.
- **Teach:** listen-and-sort, then imitation.

#### `unaspirated-stops` · A1 · pronunciation
- **Contrast:** *p*, *t*, *k* without aspiration; *t*, *d* dental to alveolar [I].
- **Scoring:** not scored for level-up; intelligibility only, since aspiration rarely changes words [I].
- **Typical errors:** en and zh-Hans aspirate; hi learners carry retroflex *t*, *d* or aspirated series.
- **Teach:** contrast audio with en aspirated versions; feedback on request.

#### `h-sound` · A1 · pronunciation
- **Contrast:** *h* is pronounced word-finally and between like vowels (the *mahal*, *bahasa* type), where it is what keeps two like vowels apart, against the glottal break of `vowel-sequences` (the *maaf* type). Between unlike vowels (the *tahu*, *lihat* type) and word-initially (the *hitam*, *hutan* type) it is often weak or dropped in everyday speech, which is accepted [I].
- **Scoring:** transcript-only; dropped *h* in the weak positions accepted; a missing *h* between like vowels gets feedback only.
- **Typical errors:** fr, es, pt-BR learners drop *h* everywhere, including the stable positions (map §5, fr).
- **Minimal-pair family:** *h* between like vowels vs glottal break (the *mahal* vs *maaf* type); final *-h* vs open syllable. Linked to `vowel-sequences`.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings, classes, forms.
- **Frame (labels):** name with *nama*, origin with *dari*, residence with *tinggal* plus *di*, job, languages; asking back with a title, not *awak*.
- **Register boundary:** *saya* always; *aku* never with strangers.
- **Mastery:** a complete self-introduction and two follow-up questions in role-play.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** small talk about food, hobbies, places.
- **Frame:** *suka*, *tak suka*, *minat*, *gemar* (written); spoken *best* for great (B2 colloquial in detail).
- **Register boundary:** *gemar* is formal; *best* is casual.
- **Mastery:** giving and asking likes with a reason word.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** mamak stall, pasar malam, convenience store.
- **Frame:** *nak* plus item, *berapa*, *yang* plus adjective, *bungkus* (takeaway) vs eating in.
- **Register boundary:** titles for the seller; no bare *awak*.
- **Mastery:** completing an order with price check in a role-play.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short posts and reactions; Malaysian form fields (name, MyKad or passport number, address, postcode).
- **Frame:** past event with *tadi*, *semalam*, a like word, emoji.
- **Register boundary:** chat spelling accepted only in post tasks.
- **Mastery:** a three-line post and a correctly filled form.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, number, price, time or place.
- **Frame:** *kata* for said (recognition), numbers, *pukul*, *di*.
- **Register boundary:** none.
- **Mastery:** accurate relay from a sign or audio to a second person in a mediation task.

#### `greetings-politeness` · A1 · register
- **Situation:** daily greetings and thanks.
- **Frame:** *selamat pagi*, *selamat tengah hari* (midday), *selamat petang* (afternoon to dusk), *selamat malam*; *selamat siang* flagged as Indonesian, not used in Malaysia [I]; *apa khabar*, *hai*, *terima kasih*, *sama-sama*, *maaf*, *minta maaf*; *Assalamualaikum* and its reply recognised (use guidance in `everyday-religious-formulas`).
- **Register boundary:** the *selamat* forms are formal-neutral; friends use *hai* or a name.
- **Mastery:** correct greeting choice for time and listener.

#### `address-terms` · A1 · register
- **Situation:** addressing anyone without "you".
- **Frame:** names and titles (*abang*, *kakak*, *adik*, *pak cik*, *mak cik*, *encik*, *puan*, *cik*), *awak* and *anda* sparingly, *aku/kau* between intimates only [I]. Recognition: *si* before a name (familiar or slightly mocking) and *Sang* in folk tales (the Sang Kancil type) [I].
- **Register boundary:** *anda* is for adverts and impersonal writing [I]; *kamu* to an elder is rude; *si* never to a stranger.
- **Mastery:** role-plays with elders, peers and service staff without a register error. Non-Malay communities' address terms (*auntie*, *uncle* in English) are accepted *(judgement)*.

#### `spoken-and-written-pairs` · A1 · register
- **Situation:** every exchange; reading vs speaking.
- **Frame:** *tak/tidak*, *nak/hendak*, *dah/sudah*, *kat/di*, *je/sahaja*, *macam mana/bagaimana* as linked pairs.
- **Register boundary:** say the spoken one; read and write both; never mark either wrong.
- **Mastery:** recognising both forms in listening and reading; producing either form in speaking tasks, with preference for the spoken form given as feedback only, never as a pass condition. Subtitle ranks [V computed, §4.1]: *tak* 9 vs *tidak* 12, *dah* 42 vs *sudah* 45 (near equal), *nak* 35 vs *hendak* 1,051, *kat* 517 vs *di* 8, *je* 908 vs *sahaja* 295; the pool-caption counts should settle the spoken ratio.

### A2

#### `men-prefix` · A2 · grammar
- **Form:** *meN-* with allomorphs *me-*, *mem-*, *men-*, *meng-*, *meny-*, *menge-*; root-initial *p*, *t*, *k*, *s* drop (nasal replacement); *menge-* before one-syllable roots [I]. Exceptions: roots that begin with a consonant cluster and many loan roots keep the consonant (the *memproses*, *mengkritik* type); a short list of irregulars (the *mempunyai* type) is learnt whole [I].
- **Meaning and use:** active transitive (and some intransitive) verbs; dropped in much speech on frequent verbs, required in formal writing.
- **Typical errors:** wrong allomorph; keeping the root's initial *p*/*t*/*k*/*s* on native roots; dropping it on cluster and loan roots by over-applying the rule; stripping the root wrongly for dictionary lookup (all native languages).
- **Teach and test:** rule table by root-initial sound, then the exceptions, then dictionary-lookup tasks (prefixed form to root and back); the grader takes the correct form from the analyser lexicon (§4.3), never from the rule; mastery = correct form for unseen roots in each sound class and correct root recovery.

#### `ber-prefix` · A2 · grammar
- **Form:** *ber-*, *be-*, *bel-* [I].
- **Meaning and use:** intransitive activity, having or wearing, reciprocal or collective doing; stays on in speech more than *meN-* [I].
- **Typical errors:** dropping *ber-* where the bare root is a noun; choosing *meN-* for intransitives.
- **Teach and test:** noun-to-verb pairs; mastery = correct *ber-* vs *meN-* choice for known roots.

#### `di-passive` · A2 · grammar
- **Form:** *di-* plus root, optional *oleh* plus agent; third-person or unstated agent [I]. *di-*...*-nya* for a third-person agent already known (frequent in writing); *dia* plus bare verb (object-focus shape with a third-person pronoun) also occurs in speech [I].
- **Meaning and use:** very frequent on signs, notices and news, also in speech; keeps the patient as topic.
- **Typical errors:** en and fr learners avoid it; learners use *di-* with first- or second-person agents (that is `object-focus`); reading the *-nya* of *di-*...*-nya* as a possessor.
- **Teach and test:** sign and notice reading first, then transformation tasks; mastery = understanding notices and producing *di-* with third-person agents; *di-*...*-nya* recognised.

#### `di-joined-or-apart` · A2 · grammar
- **Form:** prefix *di-* joined; preposition *di* written apart [I].
- **Meaning and use:** a spelling rule that natives also break online [I].
- **Typical errors:** both directions, all learners.
- **Teach and test:** sorting task (verb vs place); in grading it is a spelling note, never a grammar error *(judgement)*; mastery = 90% correct in written tasks.

#### `suffix-kan` · A2 · grammar
- **Form:** *-kan* with *meN-* or *di-*, or with bare root in requests [I].
- **Meaning and use:** causative (make something happen), benefactive (do for someone), moves the object; in requests with *tolong*.
- **Typical errors:** adding *-kan* to every transitive verb; confusing with *-i* (B1).
- **Teach and test:** pairs root vs *-kan* form with meaning change; mastery = correct use in requests and causatives with known roots.

#### `ter-prefix` · A2 · grammar
- **Form:** *ter-* on verbs and adjectives [I].
- **Meaning and use:** accidental action, resulting state, ability in negatives (recognition), superlative on adjectives.
- **Typical errors:** reading every *ter-* as superlative or every *ter-* as accidental.
- **Teach and test:** sort by meaning; mastery = correct reading of the three meanings in context.

#### `belum-pernah-masih` · A2 · grammar
- **Form:** *belum*, *pernah*, *tak pernah*, *masih*, *baru* [I].
- **Meaning and use:** *belum* answers "not yet" and keeps possibility open; using *tak* where *belum* is expected sounds final or blunt [I].
- **Typical errors:** *tidak* for "not yet" (all learners).
- **Teach and test:** answer-choice items about life events; mastery = *belum* used in the right answers.

#### `yang-relative-clauses` · A2 · grammar
- **Form:** noun plus *yang* plus clause; when the head is the object, the clause verb is passive or object-focus [I].
- **Meaning and use:** the only relative marker; the English-modelled relative *di mana* is common in some writing but is considered non-standard by DBP-oriented grammars [I] (verify); accepted in speech, flagged in formal writing *(judgement)*.
- **Typical errors:** zh-Hans learners put the clause before the noun; en learners use active verbs for object relatives.
- **Teach and test:** combining tasks; mastery = correct subject and object relatives.

#### `comparatives` · A2 · grammar
- **Form:** *lebih* ... *daripada* (spoken *dari*), *kurang*, *paling*, *ter-*, *sama* ... *dengan*, *se-* in its commonest frames [I]. Requires `ter-prefix`; `se-prefix-uses` (B1) extends *se-*.
- **Meaning and use:** comparison without adjective change.
- **Typical errors:** *daripada* vs *dari*: speech uses *dari*, accepted; *paling* plus *ter-* stacked.
- **Teach and test:** price and size comparisons; mastery = correct comparative and superlative frames.

#### `conjunctions-and-sequence` · A2 · grammar
- **Form:** *dan*, *tapi*/*tetapi*, *atau*, *sebab*/*kerana*, *jadi*, *lepas tu*/*selepas itu* [I].
- **Meaning and use:** spoken forms first.
- **Typical errors:** Indonesian *karena* (FrequencyWords ranks *karena* 584 vs *kerana* 88 in Malay subtitles [V computed]) — flagged as an Indonesian form.
- **Teach and test:** joining tasks; mastery = connected sentences in written messages.

#### `kalau-and-bila` · A2 · grammar
- **Form:** *kalau*/*jika* (if), *bila*/*apabila* (when) [I].
- **Meaning and use:** no change in the verb; *bila* is both the question word and the spoken conjunction.
- **Typical errors:** en learners add *akan* after *kalau* clauses by analogy with "will".
- **Teach and test:** planning dialogues; mastery = correct real conditions.

#### `nya-functions` · A2 · grammar
- **Form:** *-nya* as object pronoun, possessor, definite marker; fixed forms (*rasanya*, *agaknya*) [I].
- **Meaning and use:** the most frequent enclitic; its definite use replaces articles in many contexts [I].
- **Typical errors:** omitting *-nya* where Malay needs reference; reading it always as "his/her".
- **Teach and test:** reading-for-reference tasks; mastery = correct interpretation of the three functions.

#### `doubling-for-meaning` · A2 · grammar
- **Form:** full doubling for intensity, manner, distributive; words that exist only doubled [I].
- **Meaning and use:** distributive *every* (doubled time words), intensive adverbs, and lexical doubles that are not plural.
- **Typical errors:** reading every double as plural.
- **Teach and test:** meaning sort; mastery = correct reading of doubles in context.

#### `juga-and-pun` · A2 · grammar
- **Form:** *juga*, *pun*; *pun* after question words for "any-" [I].
- **Meaning and use:** also, even; *pun* links to `indefinites-and-negative-scope`.
- **Typical errors:** *juga* placement before the word it scopes (it follows).
- **Teach and test:** placement items; mastery = correct scope position.

#### `sendiri-and-diri` · A2 · grammar
- **Form:** *sendiri*, *diri sendiri*, *diri* in fixed forms [I].
- **Meaning and use:** own, by oneself, reflexive.
- **Typical errors:** using a personal pronoun where the reflexive is needed.
- **Teach and test:** short gap items; mastery = correct reflexive and "by oneself".

#### `purpose-untuk-and-nak` · A2 · grammar
- **Form:** *untuk*, spoken *nak*, written *supaya*/*agar* (B2) [I].
- **Meaning and use:** purpose and beneficiary.
- **Typical errors:** *untuk* used for "for" in time spans (that is *selama*).
- **Teach and test:** purpose-joining tasks; mastery = correct purpose clauses.

#### `pe-and-an-nouns` · A2 · grammar
- **Form:** *peN-* (doer, tool), *-an* (result, thing) [I].
- **Meaning and use:** reading aid; families from one root.
- **Typical errors:** forming non-existent *peN-* nouns; *peN-* allomorphs mirror *meN-*.
- **Teach and test:** family grids; mastery = correct guess of meaning for unseen derived nouns from known roots.

#### `classifiers-and-measure-words` · A2 · grammar
- **Form:** *helai* (flat, thin), *batang* (long), *biji* (small round), *keping* (pieces, slices), *pucuk* (letters, guns), *butir* (grains); measures *cawan*, *gelas*, *pinggan*, *bungkus*, *kilo* [I].
- **Meaning and use:** written and careful speech use them; everyday speech often reduces to *buah* or drops them (accepted).
- **Typical errors:** zh-Hans learners map Mandarin classifiers one-to-one (shapes overlap only partly).
- **Teach and test:** shopping lists and recipes; mastery = correct classifier for the common shape classes in writing.

#### `frequency-and-duration-words` · A2 · grammar
- **Form:** *selalu*, *biasanya*, *kadang-kadang*, *jarang*, *tak pernah*; *berapa lama*, *berapa kali*; *selama*, *sejak*, *dah* ... *lama* [I].
- **Meaning and use:** routine and duration without tense.
- **Typical errors:** en learners use *untuk* for duration; *sejak* vs *selama* confusion.
- **Teach and test:** routine descriptions and duration questions; mastery = correct answers to how-often and how-long.

#### `indefinites-and-negative-scope` · A2 · grammar
- **Form:** *sesiapa*, *apa-apa*, *mana-mana*, *bila-bila*; with *tak*, *tiada* or *pun* for nobody, nothing; *bukan* ... *tetapi* [I].
- **Meaning and use:** Malay negates the predicate and uses an indefinite, not a negative pronoun [I].
- **Typical errors:** es, fr, pt-BR learners seek a negative pronoun; doubled question words confused with plural.
- **Teach and test:** answer-transform tasks; mastery = correct nobody/nothing expression.

#### `ordinals-and-fractions` · A2 · grammar
- **Form:** *ke-* plus number for ordinals, *pertama* for first, *kedua-dua* (both), *setengah*, *separuh*, *suku*, *per-* fractions [I].
- **Meaning and use:** floors, dates, queues, recipes; ordinal follows the noun.
- **Typical errors:** *kesatu* for first (Indonesian-like or learner form) [I]; *kedua* vs *kedua-dua*.
- **Teach and test:** floor and queue items; mastery = correct ordinal position and form.

#### `prepositions-pada-kepada-daripada` · A2 · grammar
- **Form:** *kepada*, *pada*, *daripada*, *dari*, *tentang*, *mengenai*, *terhadap* (B1 recognition) [I].
- **Meaning and use:** the written standard separates *kepada* (to persons) from *ke* (to places) and *daripada* (from persons, comparisons) from *dari* (places, times); speech blurs them [I]. A classic school rule.
- **Typical errors:** *ke* to persons; *dari* to persons in writing (all learners and many natives).
- **Teach and test:** writing tasks only for the strict rule; speech accepts both *(judgement)*; mastery = correct choice in written messages.

#### `verb-chains` · A2 · grammar
- **Form:** two verbs in a row with no linker (motion plus action) [I].
- **Meaning and use:** everyday speech; re-levelled from B2 on 9 December 2026 because it needs no other grammar and is heard from the start *(judgement)*.
- **Typical errors:** en learners insert *dan* or *untuk* between them.
- **Teach and test:** chunk the common motion-plus-action chains; mastery = natural chains in speaking tasks.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** prices, discounts, cash, cards, e-wallets, receipts. **Size:** ~60; band 1,001–2,000.
- **Each entry carries:** English loans in Malay spelling; abbreviations on receipts.
- **Teach and test:** receipt reading; mastery = completed transaction with a discount question.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** train, bus, ride-hailing, tickets, platforms, announcements. **Size:** ~60; band 1,001–2,000.
- **Each entry carries:** station-name reading notes (`old-spellings-and-names`).
- **Teach and test:** announcement listening; mastery = correct platform and time from audio.

#### `health-vocab` · A2 · vocabulary
- **Scope:** symptoms, clinic, pharmacy, *sakit* plus body part. **Size:** ~50; band 1,001–2,000.
- **Each entry carries:** formal vs spoken pairs where they differ.
- **Teach and test:** clinic role-play; mastery = symptoms described.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** routine verbs (*ber-* heavy), times of day. **Size:** ~50; band 1,001–2,000.
- **Each entry carries:** *ber-* form and spoken short form.
- **Teach and test:** describing a day; mastery = sequence with frequency words.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** hobbies, badminton, football, *lepak*, going out. **Size:** ~50; band 1,001–3,000.
- **Each entry carries:** register (*lepak* is casual).
- **Teach and test:** invitation dialogues; mastery = talking about weekend plans.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character. **Size:** ~60; band 1,001–3,000.
- **Each entry carries:** politeness flag for body-related words (weight, skin) *(judgement)*.
- **Teach and test:** describing a person (prerequisites now include `adjective-predicates` and `common-adjectives`); mastery = comparison-based description.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** moods and feelings, *ter-* states, spoken *rasa*, *hati* compounds. **Size:** ~50; band 1,001–3,000.
- **Each entry carries:** intensity and register.
- **Teach and test:** reacting to stories; mastery = naming and grading feelings.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** forest, sea, plants, animals, doubled names. **Size:** ~60; band 1,001–3,000.
- **Each entry carries:** classifier (*ekor*, *batang*, *pohon*).
- **Teach and test:** picture recall; mastery = recall with classifiers.

#### `festivals-and-religion-vocab` · A2 · vocabulary
- **Scope:** festivals and religious life of all communities: Hari Raya, *puasa*, *buka puasa*, Tahun Baru Cina, Deepavali, Krismas, Gawai, Kaamatan, *kenduri*, *rumah terbuka*, *duit raya*, *angpau*. **Size:** ~50; band 1,001–3,000 (pinned by hand, §4).
- **Each entry carries:** community, respectful-use note; no jokes about faith (brief §6).
- **Teach and test:** open-house scenario; mastery = recognition plus a correct festive greeting. Wording was checked by two independent AI reviewers only; how non-Muslim learners use the formulas stays an open item (§5), not a human-review requirement.

#### `two-e-sounds` · A2 · pronunciation
- **Contrast:** schwa vs *é* in otherwise identical spellings [I].
- **Scoring:** transcript-only now; phoneme scoring later (map §4 lists it as reliably scoreable, to verify).
- **Minimal-pair families:** homographs differing only in the *e*; frequent words of each kind.
- **Card:** the *e* mark (S3), fading from B1.

#### `final-diphthongs-in-speech` · A2 · pronunciation
- **Contrast:** final *-ai*, *-au* reduced towards *e*, *o* in casual speech [I].
- **Scoring:** both accepted; not scored.
- **Teach:** listening recognition of reduced forms.
- **Card:** full and reduced audio.

#### `loanword-sounds` · A2 · pronunciation
- **Contrast:** *f*, *v*, *z*, *sy*, *kh*, *gh*; clusters in English loans [I].
- **Scoring:** transcript-only; inserted vowels in clusters accepted when natives do the same.
- **Typical errors:** none serious; en learners pronounce loans the English way (accepted if intelligible).
- **Card:** Malay-spelled loan with audio.

#### `vowel-sequences` · A2 · pronunciation
- **Contrast:** like vowels separated by a glottal break (the *maaf* type); unlike vowels joined by a glide [I]. Against *h* between like vowels (the *mahal* type, `h-sound`), which is said.
- **Scoring:** not scored; feedback only.
- **Typical errors:** merging like vowels into one long vowel (all); putting an *h* where the break is, or dropping the *h* of the *mahal* type.
- **Minimal-pair family:** sequence vs single vowel; glottal break vs *h* between like vowels.

#### `old-spellings-and-names` · A2 · pronunciation
- **Contrast:** names and places keep pre-1972 or English-based spellings (*ch* for the sound now written *c*, *sh* for *sy*, *oo* for *u*), and Chinese and Indian names follow their own romanisations [I].
- **Scoring:** transcript-only on station and place names.
- **Use:** transport, maps, introductions.
- **Card:** the name, its sound in modern spelling as a label, local audio.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in messages and speech.
- **Frame:** *dan*, *tapi*, *sebab*, *jadi*, *lepas tu*.
- **Register boundary:** written *tetapi*, *kerana*, *selepas itu* in formal tasks.
- **Mastery:** a five-sentence message with three connectors.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining.
- **Frame:** *jom*, *ikut* with a final *tak* question, soft refusal with *tengoklah dulu* and *belum tentu* [I].
- **Register boundary:** direct refusal is face-threatening; a reason or a soft deferral is expected [I].
- **Mastery:** accept and decline politely in role-play.

#### `online-transactions` · A2 · phrasing
- **Situation:** booking, ordering, paying online; confirmation messages (*di-* heavy).
- **Frame:** labels on forms and buttons; *di-* forms in confirmations.
- **Register boundary:** formal on platforms.
- **Mastery:** completing a simulated booking and reading its confirmation.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice or announcement.
- **Frame:** *kata* for said, *ada* to introduce the notice, *yang* clauses.
- **Register boundary:** spoken relay of a written notice changes register.
- **Mastery:** main point relayed correctly in a mediation task.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple shared tasks.
- **Frame:** *macam mana* for asking views, suggestion frames with *jom*, assigning parts by name or title rather than *awak* *(judgement)*.
- **Register boundary:** inclusive *kita* is the norm.
- **Mastery:** dividing a task in a group simulation.

#### `telling-what-you-did` · A2 · phrasing
- **Situation:** recounting the day or weekend.
- **Frame:** *dah*, *tadi*, *semalam*, *lepas tu*.
- **Register boundary:** spoken forms.
- **Mastery:** a sequence of four events with correct time words.

#### `interjections-and-reactions` · A2 · phrasing
- **Situation:** reacting in conversation and in clips.
- **Frame:** *alamak*, *aduh*, *wah*, *eh*, *aiyo*, *fuh* [I].
- **Register boundary:** casual; some are associated with particular communities or Manglish (*aiyo*) and are recognised before produced *(judgement)*; never in formal tasks.
- **Mastery:** recognition of the emotion in clips; appropriate use with peers.

#### `polite-requests` · A2 · register
- **Situation:** asking favours, service requests.
- **Frame:** *tolong*, *boleh tak*, *boleh ke*, *minta*, *sila*, *-kan* requests, softeners *sikit*.
- **Register boundary:** *minta* is polite and common; *sila* formal [I].
- **Mastery:** three request levels used appropriately in role-play.

#### `informal-messages` · A2 · register
- **Situation:** chat with friends.
- **Frame:** chat spellings (*x*, *nk*, *dh*, *sy*, *je*, *korg*, *diorg*, *2* for doubling), emoji, English words; the spoken plurals *korang*, *kitorang*, *diorang* as they appear in chat.
- **Register boundary:** never in formal tasks; standard form shown beside any chat form.
- **Mastery:** reading chat messages; writing one casual message.

#### `everyday-religious-formulas` · A2 · register
- **Situation:** daily speech of Muslim speakers.
- **Frame:** *Insya-Allah*, *Alhamdulillah*, *Assalamualaikum* and replies, *Bismillah* recognition [I].
- **Register boundary:** recognition and respectful response for all learners; whether non-Muslim learners should use them is a matter of local convention and is presented neutrally *(judgement)*; never in jokes.
- **Mastery:** correct response in dialogue. Map §6.7 requires multi-community review; no such review exists yet (AI only).

#### `malaysia-indonesia-differences` · A2 · register
- **Situation:** online material in both standards.
- **Frame:** high-frequency differing words and false friends; Indonesian pronoun use of *kamu*; clock time (Malaysian *pukul* + hour + *setengah* vs Indonesian *setengah* + next hour); greetings (*selamat siang* Indonesian); decimal comma in Indonesian figures; the Indonesian colloquial "too much" reading of *ke-...-an* [I].
- **Register boundary:** Malaysian forms produced; Indonesian forms recognised; never ranked one above the other.
- **Mastery:** choosing the Malaysian word in production; noticing Indonesian items in reading. The subtitle list shows some Indonesian leakage (*karena*, *bahwa*, *bisa* present at lower ranks than their Malaysian counterparts [V computed]).

### B1

#### `suffix-i` · B1 · grammar
- **Form:** *-i* with *meN-* or *di-* [I].
- **Meaning and use:** action directed at a location or person (locative/applicative), repeated action; contrasts with *-kan* on the same root (moving a thing vs acting on a place) [I].
- **Typical errors:** *-kan*/*-i* swaps (all learners; a known native-writer error too [I]).
- **Teach and test:** minimal root pairs with both suffixes and a picture of what moves where; mastery = correct suffix for known pairs in writing.

#### `memper-verbs` · B1 · grammar
- **Form:** *memper-*, *memper-...-kan*, *memper-...-i*; passives *diper-* [I].
- **Meaning and use:** make more (from adjectives), treat as, cause; formal register.
- **Typical errors:** confusing with *meN-* plus *per-* roots; overproduction.
- **Teach and test:** recognition first, production of the frequent few; mastery = reading comprehension of *memper-* forms in news.

#### `ke-an-nouns` · B1 · grammar
- **Form:** *ke-...-an* [I].
- **Meaning and use:** abstract nouns from adjectives and verbs (including the "grandeur" type from adjectives); adversative "affected by" forms (caught by rain, left behind; the *kepanasan*, *kesejukan* type is fine in Malaysian Malay) [I].
- **Typical errors:** reading adversative *ke-...-an* as a noun; using *ke-...-an* for "too much" (the too-big type), which is Indonesian colloquial and recognised only via `malaysia-indonesia-differences`; Malaysian Malay says "too" with *terlalu* or *sangat* [I].
- **Teach and test:** sort noun vs adversative; mastery = correct reading of both.

#### `pe-an-and-per-an-nouns` · B1 · grammar
- **Form:** *peN-...-an* (process of *meN-* verbs), *per-...-an* (of *ber-* verbs) [I].
- **Meaning and use:** process and result nouns in news and forms; the *meN-*/*peN-an* and *ber-*/*per-an* link is the rule of thumb.
- **Typical errors:** wrong pairing; wrong nasal allomorph.
- **Teach and test:** verb-to-noun families; mastery = correct pairing for known roots.

#### `object-focus` · B1 · grammar
- **Form:** object first, then first- or second-person agent pronoun (or a kin title), then bare verb, no *di-* [I] (TD, MM). Aspect and modal words (*sudah*, *akan*, *belum*, *boleh*) go before the pronoun agent, not between pronoun and verb: aspect or modal word, then pronoun, then bare verb [I] (TD).
- **Meaning and use:** the passive for non-third-person agents; frequent in writing and requests, avoidable in speech until B1 *(judgement)*.
- **Typical errors:** *di-* with *saya*; keeping *meN-* on the verb; putting an aspect word or adverb between the pronoun and the verb.
- **Teach and test:** transformation tasks; mastery = correct object-focus clauses with first- and second-person agents, including the aspect-word position.

#### `kena-passive` · B1 · grammar
- **Form:** *kena* plus verb (bare or *di-*) [I].
- **Meaning and use:** something unpleasant happens to the subject; very frequent in speech; distinct from modal *kena* (must).
- **Typical errors:** using it for pleasant events; confusing it with modal *kena*.
- **Teach and test:** disambiguation items; mastery = correct reading and production for adverse events.

#### `reporting-kata-and-bahawa` · B1 · grammar
- **Form:** *kata*, *cakap*, *beritahu*; complementiser *bahawa* (writing), zero or *yang* (speech) [I].
- **Meaning and use:** no tense backshift; pronouns shift, time words stay.
- **Typical errors:** Indonesian *bahwa*; en learners shift time words.
- **Teach and test:** reported-message tasks; mastery = correct reported speech in mediation.

#### `time-clauses` · B1 · grammar
- **Form:** *masa*/*semasa*, *sebelum*, *lepas*/*selepas*, *sejak*, *sampai*/*hingga*, *sambil* [I].
- **Meaning and use:** time relations by conjunction only.
- **Typical errors:** *sambil* used with two subjects (it needs one).
- **Teach and test:** story-sequencing; mastery = varied time clauses in a narrative.

#### `concession-and-condition` · B1 · grammar
- **Form:** *walaupun*, *biarpun*, *kalau tak*, *sekiranya*, *seandainya* [I].
- **Meaning and use:** concession and hypothesis; unreal conditions continue in `hypothetical-and-counterfactual`.
- **Typical errors:** *walaupun* plus *tetapi* doubling (en-style "although ... but"; common in learners and accepted in speech [I] (verify)).
- **Teach and test:** argument tasks; mastery = correct concession in writing.

#### `reciprocal-and-rhyming-doubles` · B1 · grammar
- **Form:** affixed reciprocal doubles; *ber-...-an* for reciprocal or simultaneous action (the *bersalaman*, *berpelukan* type); rhyming doubles; partial doubles (prefix of the base) [I].
- **Meaning and use:** each other; doing together; "all sorts of"; lexical partial doubles in nature words.
- **Typical errors:** splitting the affix wrongly; reading *ber-...-an* as a noun in *-an*.
- **Teach and test:** recognition first; mastery = understanding in reading, plus one productive reciprocal form in a description task.

#### `quantifiers` · B1 · grammar
- **Form:** *semua*, *setiap*, *tiap-tiap*, *beberapa*, *sebahagian*, *segala*, *para* [I].
- **Meaning and use:** *para* is human plural before titles and roles; *segala* formal.
- **Typical errors:** doubling after a quantifier.
- **Teach and test:** gap items; mastery = no doubling after quantifiers.

#### `se-prefix-uses` · B1 · grammar
- **Form:** *se-* with adjectives (as ... as), with nouns (the same), with verbs (as soon as); *se-...-nya* frames [I].
- **Meaning and use:** compact comparison and timing.
- **Typical errors:** confusion with *se-* (one) on classifiers.
- **Teach and test:** sort the four meanings; mastery = correct reading.

#### `nya-exclamations-and-topics` · B1 · grammar
- **Form:** adjective plus *-nya* for exclamations; noun plus *-nya* as topic pointer [I].
- **Meaning and use:** very frequent in speech; discourse use.
- **Typical errors:** reading as possessive.
- **Teach and test:** listening for the exclamation; mastery = recognition and use in reactions.

#### `guessing-and-advice-words` · B1 · grammar
- **Form:** *mungkin*, *agaknya*, *kot*, *patut*, *mesti* (epistemic), *boleh jadi* [I].
- **Meaning and use:** epistemic vs deontic *mesti*.
- **Typical errors:** reading epistemic *mesti* as obligation.
- **Teach and test:** advice and guessing dialogues; mastery = correct reading of *mesti* in context.

#### `pronoun-clitics-ku-mu` · B1 · grammar
- **Form:** *ku-*, *-ku*, *kau-*, *-mu* [I].
- **Meaning and use:** songs, drama, literature; sounds literary in conversation; recognition only.
- **Typical errors:** producing them in conversation (sounds poetic).
- **Teach and test:** song-lyric recognition (two-line limit); mastery = correct reading in lyrics.

#### `indirect-questions-sama-ada` · B1 · grammar
- **Form:** *sama ada* ... *atau tidak* (whether); question words inside a longer clause with no inversion [I].
- **Meaning and use:** asking politely and reporting questions; *sama ada* also means either ... or.
- **Typical errors:** en learners translate "if" as *kalau* for whether.
- **Teach and test:** reporting questions in mediation; mastery = correct whether-clauses.

#### `yang-clefts-and-fronting` · B1 · grammar
- **Form:** noun or pronoun plus *yang* plus predicate (cleft); *-lah* on a fronted word; predicate-first order in writing and speeches [I].
- **Meaning and use:** contrastive focus (it was X who); answers to *siapa* questions naturally take the cleft [I].
- **Typical errors:** missing *yang* in focus answers.
- **Teach and test:** answering who-questions with focus; mastery = cleft used where focus is needed.

#### `compound-words` · B1 · grammar
- **Form:** compounds written apart; a fixed list written as one word; with a prefix and suffix around a compound it is joined; doubling of compounds repeats the first part only [I] (DBP rules, verify).
- **Meaning and use:** spelling and morphology.
- **Typical errors:** joining compounds that are written apart; doubling the whole compound.
- **Teach and test:** spelling tasks with a DBP-checked list; mastery = 90% in written tasks.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** jobs, offices, applications, schools, universities. **Size:** ~120; band 2,001–3,000.
- **Each entry carries:** formal vs spoken pair; English loan.
- **Teach and test:** job-application tasks; mastery = writing a short application message.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** devices, apps, online services. **Size:** ~80; band 2,001–3,000.
- **Each entry carries:** DBP Malay term vs the English loan people actually use; both accepted.
- **Teach and test:** troubleshooting dialogues; mastery = describing a tech problem.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, rooms, deposits, utilities, neighbours. **Size:** ~60; band 2,001–3,000.
- **Each entry carries:** abbreviations in rental ads.
- **Teach and test:** reading listings; mastery = rental enquiry.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** MyKad, permits, banks, forms, official letters. **Size:** ~80; band 2,001–3,000.
- **Each entry carries:** formal-letter usage.
- **Teach and test:** form and letter reading; mastery = completing a form and understanding a notice.

#### `false-friends` · B1 · vocabulary
- **Scope:** words resembling words in the learner's language with different meaning, keyed by native language (en loans that shifted; Indonesian–Malay pairs for id-literate learners). **Size:** ~30 per native language.
- **Each entry carries:** native-language key; verified pair only (map §5: each pair checked by two independent AI reviewers; unresolved pairs logged).
- **Teach and test:** contrast cards; mastery = correct meaning choice.

#### `root-word-families` · B1 · vocabulary
- **Scope:** a root and its affixed family. **Size:** ~100 families.
- **Each entry carries:** MALINDO Morph or Malaya analysis (§4).
- **Teach and test:** guess-the-meaning tasks; mastery = correct guesses for unseen family members.

#### `birth-order-kin-titles` · B1 · vocabulary
- **Scope:** *sulung*, *tengah*, *bongsu*; birth-order titles (*along*, *angah*, *alang*, *uda*, *usu* and regional sets); in-laws and extended kin (*mentua*, *ipar*, *menantu*, *besan*, *sepupu*) [I].
- **Size:** ~30; pinned by hand (§4).
- **Each entry carries:** region and whether it is used as an address term; Chinese- and Indian-Malaysian kin terms heard in Malay conversation are recognition items *(judgement)*.
- **Teach and test:** family stories; mastery = recognition plus correct address of an in-law in role-play.

#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** contracted spoken forms beyond the A1 spoken pairs: *takpe*, *pastu*, *pe* for *apa*, *mende* [I]. *camni*, *camtu* (`place-and-manner-demonstratives`) and *je* (`spoken-and-written-pairs`) are A1 prerequisites, not new here.
- **Scoring:** recognition only; full or contracted production accepted.
- **Teach:** listening with tap-to-expand.
- **Card:** contracted form with the full form label.

#### `particle-intonation` · B1 · pronunciation
- **Contrast:** pitch with *lah*, *kan*, *eh*, tags; pitch changes the attitude [I].
- **Scoring:** feedback only.
- **Typical errors:** zh-Hans learners transfer Mandarin particle tones (partial fit).
- **Card:** two pitch versions with attitude labels.

#### `discourse-particles` · B1 · phrasing
- **Situation:** almost every spoken turn.
- **Frame:** *kan*, *pun*, *je*, *kot*, *eh*, *tau*, *la*, *ke* [I].
- **Register boundary:** spoken and chat; formal writing uses only *-lah*, *-kah*, *-pun*.
- **Mastery:** correct attitude reading in clips; appropriate use of three particles.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** buying time.
- **Frame:** *apa nama*, *macam*, *tu lah* [I].
- **Register boundary:** casual speech.
- **Mastery:** natural hesitation in speaking tasks (feedback, not scored).

#### `idioms` · B1 · phrasing
- **Situation:** everyday speech and media.
- **Frame:** high-frequency *simpulan bahasa* as wholes.
- **Register boundary:** some sound old-fashioned; tagged.
- **Mastery:** meaning recognition in clips; two used in writing.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** retelling a film or event.
- **Frame:** time clauses, *mula-mula*, *akhirnya*.
- **Register boundary:** none.
- **Mastery:** an ordered retelling.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and asking opinions.
- **Frame:** *rasa*, *fikir*, *pada pendapat saya* (formal).
- **Register boundary:** softened opinions preferred (`polite-disagreement`).
- **Mastery:** opinion with reason.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why.
- **Frame:** *sebab*, *kerana*, *jadi*, *oleh itu*, *sampai*.
- **Register boundary:** *oleh itu* written.
- **Mastery:** cause-effect paragraph.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shops, offices, rentals.
- **Frame:** *kena* passive for what went wrong; polite request for a fix.
- **Register boundary:** indirectness and titles; anger is face-threatening [I].
- **Mastery:** complaint role-play resolved politely.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future plans and wishes.
- **Frame:** *harap*, *nak*, *cadang*, *impian*; *semoga* and *moga-moga* for wishing (the optative of G23), as in greetings cards and farewells [I].
- **Register boundary:** *semoga* is neutral to formal; *harap* everywhere.
- **Mastery:** describing plans with conditions, and one wish with *semoga* in a message task.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** commenting and replying.
- **Frame:** opinion frames, clarification questions.
- **Register boundary:** 3R topics excluded from practice items (brief §6).
- **Mastery:** reply thread of three turns.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a short text.
- **Frame:** reporting frames, *secara ringkas* (formal).
- **Register boundary:** summaries default to neutral written style.
- **Mastery:** accurate short summary.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming details.
- **Frame:** repeat-back with *kan*, *maksudnya*, asking for repetition.
- **Register boundary:** none.
- **Mastery:** clarification sequence in a phone-call simulation.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people.
- **Frame:** reported speech with titles.
- **Register boundary:** adjust address terms for each listener.
- **Mastery:** relay task with correct address.

#### `formal-register` · B1 · register
- **Situation:** formal emails and letters.
- **Frame:** *tuan*, *puan*, *anda*, written *-kah* and *-lah*, letter layout.
- **Register boundary:** no spoken forms.
- **Mastery:** a formal email.

#### `code-switching-with-english` · B1 · register
- **Situation:** mixed Malay–English speech and posts.
- **Frame:** recognition of English insertions.
- **Register boundary:** acceptable in casual speech, not in formal writing; English tokens are excluded from the Malay frequency ranking (§4).
- **Mastery:** following mixed clips; not inserting English in formal tasks.

#### `honorifics-in-the-news` · B1 · register
- **Situation:** news reports and formal talk about respected people.
- **Frame:** *Datuk*, *Dato' Seri*, *Tan Sri*, *Tun*, *Yang Berhormat*, *Tuanku* (recognition); *beliau* for a respected third person: a minister, teacher or elder (production in formal tasks) [I].
- **Register boundary:** titles used in full in formal contexts; *beliau* never for oneself or for the listener, and *dia* is the neutral alternative in casual speech.
- **Mastery:** identifying title rank and holder type in news (recognition); *beliau* used correctly in one short formal report about a named respected person (production).

### B2

#### `stacked-affixes` · B2 · grammar
- **Form:** words with two or more affix layers (negated abstract nouns, double-affixed passives) [I].
- **Meaning and use:** reading news and reports; parse outside-in to the root.
- **Typical errors:** stopping at the first layer.
- **Teach and test:** parsing drills with the analyser's output as the key (§4); mastery = correct root and meaning for unseen stacked words.

#### `formal-copulas` · B2 · grammar
- **Form:** *adalah* (before adjectives, phrases), *ialah* (before nouns, definitions) [I] (TD rule; usage overlaps).
- **Meaning and use:** formal writing and broadcast; production from B2 *(judgement)*.
- **Typical errors:** copula before adjectives in speech; the *adalah*/*ialah* distinction.
- **Teach and test:** definition and report writing; mastery = correct use in formal tasks and absence in casual ones.

#### `nominal-style` · B2 · grammar
- **Form:** *peN-...-an*, *ke-...-an* nominalisations in place of clauses [I].
- **Meaning and use:** news and reports.
- **Typical errors:** over-nominalising informal writing.
- **Teach and test:** paraphrase both ways; mastery = unpacking nominal sentences correctly.

#### `formal-clause-linking` · B2 · grammar
- **Form:** *sedangkan*, *manakala*, *sementara*, *sekalipun*, *meskipun*, *seolah-olah*, *agar*, *supaya* [I].
- **Meaning and use:** formal writing.
- **Typical errors:** *manakala* (whereas) misread as when.
- **Teach and test:** essay linking; mastery = varied linking in a formal text.

#### `written-focus-particles` · B2 · grammar
- **Form:** *-lah*, *-kah*, *-tah*, *-pun*; *pun* joined in a fixed set of conjunctions, apart elsewhere [I] (DBP rule, verify list).
- **Meaning and use:** written focus and question marking.
- **Typical errors:** joining *pun* everywhere.
- **Teach and test:** spelling and placement tasks; mastery = correct written use.

#### `choosing-the-voice` · B2 · grammar
- **Form:** active, *di-*, object-focus, *ter-*, *kena* [I].
- **Meaning and use:** topic continuity in news; *kena* adds adversity in speech.
- **Typical errors:** English-style active chains.
- **Teach and test:** rewrite tasks keeping the topic first; mastery = appropriate voice choice in a report.

#### `large-numbers-and-figures` · B2 · grammar
- **Form:** *ribu*, *juta*, *bilion*, *peratus*, *perpuluhan* (read as "point"); approximatives *puluhan*, *ratusan*, *ribuan*, *jutaan* (and *berjuta-juta*) for tens, hundreds, thousands, millions of [I]. Malaysia writes a decimal point and a thousands comma (prices of the RM2.50 type); Indonesian sources reverse this (recognition) [I].
- **Meaning and use:** news figures read aloud; the approximatives in almost every report of crowds, cases and losses.
- **Typical errors:** misreading the decimal separator in Indonesian material; reading *ribuan* as an exact thousand.
- **Teach and test:** news-figure dictation; mastery = correct listening and reading of figures and approximatives. DBP confirmation of news practice stays in §5 as a check, not an open rule.

#### `hedging-adverbs` · B2 · grammar
- **Form:** *barangkali*, *kemungkinan besar*, *seakan-akan*, *kononnya* [I].
- **Meaning and use:** hedging and hearsay (*kononnya* signals doubt about a claim).
- **Typical errors:** neutral reading of *kononnya*.
- **Teach and test:** news-reading tasks; mastery = correct stance reading.

#### `hypothetical-and-counterfactual` · B2 · grammar
- **Form:** *seandainya*, *andai kata*, *kalaulah*, *kalau tidak kerana*; result with *tentu*, *mesti*, *dah*/*sudah* [I].
- **Meaning and use:** unreal present and past; the verb never changes; *dah* in the result signals what would already have happened [I].
- **Typical errors:** es, fr, pt-BR learners look for a conditional verb form; en learners add *akan* everywhere.
- **Teach and test:** "what if" discussions; mastery = understood and produced unreal conditions in argument.

#### `loan-affixes` · B2 · grammar
- **Form:** *-wan*, *-wati*, *-man*, *maha-*, *pra-*, *pasca-*, *anti-*, *-isme*, *-is*, *-iah*, *-wi* [I].
- **Meaning and use:** news and academic words; joined to the base in writing.
- **Typical errors:** writing them apart or hyphenated.
- **Teach and test:** word-guessing with known bases; mastery = correct meaning and spelling.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** broadcast and press vocabulary. **Size:** ~150; band 3,001–5,000.
- **Each entry carries:** frequency in the written profile (Leipzig, once cleared) as well as the spoken rank.
- **Teach and test:** news-clip tasks; mastery = gist and detail of a news item.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** federal and state institutions, parties, elections. **Size:** ~120; band 3,001–5,000.
- **Each entry carries:** neutral wording; 3R items flagged never-auto (brief §6).
- **Teach and test:** reading neutral explainers only; mastery = understanding an election report.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** companies, markets, finance, trade. **Size:** ~120; band 3,001–5,000.
- **Each entry carries:** English loan vs DBP term.
- **Teach and test:** business-news tasks; mastery = summarising a business story.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** climate, haze, floods, energy, health research. **Size:** ~120; band 3,001–5,000.
- **Each entry carries:** DBP term.
- **Teach and test:** explainer reading; mastery = explaining an environmental issue.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** film, drama, music, literature, reviews. **Size:** ~100; band 3,001–5,000.
- **Each entry carries:** genre labels.
- **Teach and test:** review writing; mastery = a short review.

#### `word-building` · B2 · vocabulary
- **Scope:** productive use of affixes. **Size:** n/a (skill).
- **Each entry carries:** n/a; uses the analyser.
- **Teach and test:** form-and-check tasks; mastery = correct formation of attested words from roots.

#### `contrastive-emphasis` · B2 · pronunciation
- **Contrast:** moving prominence plus particles and *pun* for contrast or correction [I].
- **Scoring:** feedback only.
- **Teach:** correction dialogues.
- **Card:** two emphasis versions.

#### `broadcast-pronunciation` · B2 · pronunciation
- **Contrast:** news-reader speech: fuller vowels, clear finals [I].
- **Scoring:** optional; never required.
- **Teach:** listening to RTM and Bernama clips (brief §3).
- **Card:** broadcast vs casual audio.

#### `argument-connectors` · B2 · phrasing
- **Situation:** argued speech and essays.
- **Frame:** *selain itu*, *tambahan pula*, *namun*, *walau bagaimanapun*, *sebaliknya*, *oleh itu*, *kesimpulannya*.
- **Register boundary:** formal; *tapi* and *pastu* are spoken and marked as register slips in essays.
- **Mastery:** an argued essay of ≥200 words using connectors of at least four functions (adding, contrasting, conceding, concluding); AI judge scores coherence and register ≥3 of 4.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding a point, then countering it.
- **Frame:** *memang* ... *namun*, *walaupun begitu*, *sebaliknya*, *bukan* ... *tetapi*.
- **Register boundary:** soft concession before the counter is the Malaysian norm [I]; a bare counter sounds abrupt.
- **Mastery:** a balanced argument (≥150 words or 3 spoken turns) with one concession and one counter; AI judge scores coherence and politeness ≥3 of 4.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** a small group discussion the learner runs.
- **Frame:** inviting views with titles and names, *apa pendapat*-type question frames, building on what someone said.
- **Register boundary:** seniority shapes turn order; invite elders first [I].
- **Mastery:** a facilitation simulation with three AI participants over ≥6 turns: every participant invited at least once and one contribution built on; AI judge scores interaction and register ≥3 of 4.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening a claim.
- **Frame:** modal words (*mungkin*, *agaknya*), hedging adverbs (`hedging-adverbs`), *rasanya*, casual *kot*.
- **Register boundary:** *kot* is casual only; formal hedges are *barangkali* and *kemungkinan besar*.
- **Mastery:** one hedged opinion in speech and one in writing (each ≥3 sentences), with a hedge matched to the register; AI judge scores register and accuracy ≥3 of 4.

#### `online-collaboration` · B2 · phrasing
- **Situation:** a group project in a chat or shared document.
- **Frame:** linking to others' posts (referring back by name), asking for clarification, proposing a next step, closing a misunderstanding.
- **Register boundary:** semi-formal; *awak* and *korang* only if the group uses them; no chat spellings in shared documents.
- **Mastery:** a simulated collaboration thread with two AI members over ≥5 posts: links to a previous post twice and resolves one planted misunderstanding; AI judge scores interaction and register ≥3 of 4.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without loss of face, face to face and in comment threads.
- **Frame:** agree-then-qualify frames, *mungkin*, *rasanya*, titles, *maaf* before a correction.
- **Register boundary:** direct contradiction of elders is avoided [I]; online the same softening holds in public threads.
- **Mastery:** a disagreement role-play (≥4 turns) and one public comment reply; AI judge rates both polite and clear ≥3 of 4 (serves `cando.b2.online`).

#### `reformulating` · B2 · phrasing
- **Situation:** clarifying what you or someone else meant.
- **Frame:** *maksud* frames, *dengan kata lain*, *iaitu*, *atau lebih tepat*.
- **Register boundary:** none beyond matching formality.
- **Mastery:** a reformulation task: three given statements restated two ways each without meaning loss; AI judge scores accuracy ≥3 of 4 on ≥5 of 6.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on a complex argument to someone who did not read or hear it.
- **Frame:** reporting verbs (*menyatakan*, *menegaskan*, *mendakwa*), nominal style, *menurut*.
- **Register boundary:** written mediation is formal; spoken relay may be neutral.
- **Mastery:** an accurate relay (≥150 words) of a two-sided text: both sides and their main reasons present, no added opinion; AI judge scores mediation and accuracy ≥3 of 4.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** a short speech or essay.
- **Frame:** opening (*pertama*, *pada pendapat*), development (*seterusnya*, *di samping itu*), closing (*kesimpulannya*).
- **Register boundary:** formal; the speech version opens with greetings by title (`genre-conventions` extends this at C2).
- **Mastery:** a structured talk of ≥2 minutes or an essay of ≥250 words with clear opening, two developed points and a conclusion; AI judge scores structure and coherence ≥3 of 4.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** formal writing and reports.
- **Frame:** fixed verb–noun pairs of the *membuat keputusan*, *mengambil tindakan*, *memberi perhatian* type.
- **Register boundary:** formal; spoken equivalents (*buat*, *ambil*) accepted in speech only.
- **Mastery:** a report of ≥150 words with ≥5 correct collocations from the written profile (§4); ≥80% of attempted collocations correct.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, minutes, work emails.
- **Frame:** formal copulas, nominal style, formal address.
- **Register boundary:** no spoken forms; English terms only where the workplace uses them.
- **Mastery:** minutes or report.

#### `colloquial-malaysian-malay` · B2 · register
- **Situation:** youth and street speech.
- **Frame:** *best*, *lepak*, *member*, *terer*, *gempak*, *sembang*.
- **Register boundary:** casual; dates quickly.
- **Mastery:** recognition in clips; appropriate use with peers.

#### `singapore-and-brunei-malay` · B2 · register
- **Situation:** Singapore and Brunei material.
- **Frame:** *sebutan baku* pronunciation, Brunei titles and words.
- **Register boundary:** recognition; accepted in answers.
- **Mastery:** following Singapore news clips.

### C1

#### `classical-sentence-markers` · C1 · grammar
- **Form:** *maka*, *adapun*, *hatta*, *syahdan* [I].
- **Meaning and use:** old texts, ceremonial speech, parody; recognition only.
- **Typical errors:** reading *maka* as "so" everywhere.
- **Teach and test:** excerpt reading with glosses; mastery = recognition.

#### `legal-and-official-formulas` · C1 · grammar
- **Form:** *dengan ini*, *hendaklah*, *tertakluk kepada* [I].
- **Meaning and use:** notices, contracts, laws.
- **Typical errors:** reading *hendaklah* as wanting.
- **Teach and test:** notice and contract reading; mastery = correct obligation reading, plus productive *hendaklah* and *dengan ini* in one formal notice of ≥80 words scored by the AI judge for accuracy of affixation and voice (serves `cando.c1.grammar`).

#### `ellipsis-in-speech` · C1 · grammar
- **Form:** dropped objects, affixes and several elements at once in fast conversation [I]. Simple subject drop is A1 recognition (`personal-pronouns`).
- **Meaning and use:** fast conversation; pro-drop is pervasive in speech, and at C1 the learner must track referents across many turns with several elements missing.
- **Typical errors:** misidentifying the dropped referent; over-filling pronouns in own speech so it sounds stilted.
- **Teach and test:** "who did what" listening tasks; mastery = correct recovery on ≥80% of items over two clips, plus natural ellipsis in one extended role-play scored by the AI judge for accuracy (serves `cando.c1.grammar`).

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** university and specialist vocabulary; DBP terminology. **Size:** ~600; band 5,001–8,000.
- **Each entry carries:** DBP term and English equivalent.
- **Teach and test:** academic reading; mastery = specialist article comprehension.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** *peribahasa*, *pantun* (pembayang and maksud lines). **Size:** ~150 items.
- **Each entry carries:** traditional, public-domain source cited (content-sources §7).
- **Teach and test:** daily pantun card; mastery = explaining a proverb's use.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms of different origin and register. **Size:** ~200 sets.
- **Each entry carries:** register and origin layer.
- **Teach and test:** choice tasks; mastery = correct choice in context.

#### `loanword-layers` · C1 · vocabulary
- **Scope:** Sanskrit, Arabic, Persian, Portuguese, Dutch, Chinese, Tamil, English layers [I].
- **Size:** n/a (awareness).
- **Each entry carries:** etymology label verified per word (map §5 hi, pt-BR notes say verify).
- **Teach and test:** origin-sorting; mastery = register inference from origin.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, impatience, warmth [I].
- **Scoring:** feedback only.
- **Teach:** drama clips.
- **Card:** paired attitudes.

#### `dialect-phonology-recognition` · C1 · pronunciation
- **Contrast:** Kelantan, Terengganu, Kedah, Negeri Sembilan, Sarawak, Sabah sound features (final vowel changes, final consonant changes) [I].
- **Scoring:** recognition only; regional features never marked wrong.
- **Teach:** subtitled regional clips (feed rule C1).
- **Card:** feature label with an audio sample.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** a structured debate or persuasive talk.
- **Frame:** rebuttal frames built on *tidak bersetuju* and *hujah* (by label), concession-then-rebut, floor-holding fillers.
- **Register boundary:** formal; 3R topics (race, religion, royalty) excluded from practice.
- **Mastery:** a debate simulation with an AI opponent over ≥6 turns: two rebuttals and one held turn; AI judge scores argument, interaction and register ≥3 of 4.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining a custom or reference to an outsider.
- **Frame:** festivals, open houses, *adat*, *kenduri*; explaining-by-comparison frames.
- **Register boundary:** respect for all communities; never ranking practices.
- **Mastery:** an explanation task (≥150 words or 2 minutes) of one custom for a named outsider audience; AI judge scores accuracy and mediation ≥3 of 4.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural conversation.
- **Frame:** high-frequency idioms (`idioms`) and colloquial phrases (`colloquial-malaysian-malay`).
- **Register boundary:** match the listener: idioms with peers, fewer with officials.
- **Mastery:** three idioms or colloquial phrases used appropriately in a ≥6-turn role-play; AI judge scores naturalness and register ≥3 of 4.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** comedy clips and social media.
- **Frame:** intonation plus particles (*kan*, *la*), understatement frames.
- **Register boundary:** never about faith or royalty in practice items.
- **Mastery:** recognition: ≥80% correct on irony-vs-literal items over two clips; production: one ironic reply in a casual thread rated recognisable by the AI judge.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** chairing a meeting or panel.
- **Frame:** open questions, interim summaries (*setakat ini*), redirecting (*kembali kepada*).
- **Register boundary:** formal; seniority respected when cutting in.
- **Mastery:** a chairing simulation with three AI participants over ≥8 turns: two summaries and one redirect; AI judge scores interaction and register ≥3 of 4.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** telling a story with effect.
- **Frame:** timing, *-nya* exclamations (`nya-exclamations-and-topics`), time clauses, direct speech frames.
- **Register boundary:** none beyond the audience.
- **Mastery:** a story of ≥2 minutes; AI judge scores coherence and effect ≥3 of 4 and sequence accuracy ≥3 of 4.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining several sources into one account.
- **Frame:** *menurut*, *manakala*, *sebaliknya*, *kedua-dua sumber*.
- **Register boundary:** formal; balanced outlets (brief §3.3).
- **Mastery:** a synthesis text of ≥250 words from three sources: each source attributed and one contrast drawn; AI judge scores accuracy and mediation ≥3 of 4.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** comedy, puns and *loghat* jokes.
- **Frame:** recognising puns, double meanings and dialect humour.
- **Register boundary:** regional speech is never the butt of the joke in Okiri content (brief §6).
- **Mastery:** explaining two jokes in the learner's own words; AI judge scores the explanation accurate ≥3 of 4 on both.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts: reports, essays, feature articles.
- **Frame:** reference words *tersebut*, *berkenaan*, *demikian*, *hal ini*, the topic *-nya*; paragraph connectors *selain itu*, *oleh itu*, *dengan itu*.
- **Register boundary:** formal; *tersebut* and *berkenaan* are written-register and sound stiff in speech.
- **Mastery:** one text of ≥300 words; AI judge scores cohesion and reference accuracy (each ≥3 of 4) with no ambiguous reference; two such texts on different days.

#### `register-switching` · C1 · register
- **Situation:** moving between formal, neutral and colloquial within one exchange.
- **Frame:** pronoun, particle and spoken–written choices.
- **Register boundary:** the core skill. **Mastery:** register-shift role-play.

#### `online-tone-and-register` · C1 · register
- **Situation:** posts and replies for different audiences.
- **Frame:** tone markers, particles, mixing with English, emoji, formal vs casual openings.
- **Register boundary:** platform norms: a company page vs a friends' group.
- **Mastery:** two versions of one post (≥60 words each) for two named audiences; AI judge scores register fit ≥3 of 4 on both.

#### `strong-language-awareness` · C1 · register
- **Situation:** recognising rude and offensive words and their strength.
- **Frame:** recognition only; never taught for use; religious and ethnic slurs flagged as gravest [I].
- **Register boundary:** never produced. **Mastery:** strength ranking in recognition.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** literature and journalism.
- **Frame:** nominal style, literary clitics (`pronoun-clitics-ku-mu`), journalistic reporting verbs.
- **Register boundary:** recognition and analysis; production only in `genre-conventions`.
- **Mastery:** register identification: ≥80% correct on passage-labelling items (literary, news, feature, opinion) over two sessions.

#### `royal-language` · C1 · register
- **Situation:** news and ceremonies about the rulers.
- **Frame:** *bahasa istana* verbs and nouns (*santap*, *beradu*, *mangkat*, *bersemayam*, *titah*) and the pronoun *baginda* for a ruler (also used of the Prophet) [I].
- **Register boundary:** recognition only; neutral and respectful; no satire (brief §6).
- **Mastery:** correct reading in royal news: ≥80% on comprehension items over two royal news clips.

#### `jawi-script-recognition` · C1 · register
- **Situation:** signs, religious texts, Brunei material.
- **Frame:** recognition of short known words; letters beyond Arabic labelled by name.
- **Register boundary:** no writing, no tracing *(judgement)*; font coverage to verify (brief §2.3).
- **Mastery:** reading signs with known words.

### C2

#### `classical-malay-reading` · C2 · grammar
- **Form:** hikayat and court-chronicle syntax and vocabulary [I].
- **Meaning and use:** reading excerpts with support (public-domain texts, content-sources §7). Recognition only (FE-21 exemption).
- **Typical errors:** modern readings of archaic words.
- **Teach and test:** glossed excerpts; mastery = gist and key details (≥80% over two excerpts).

#### `stylistic-choice` · C2 · grammar
- **Form:** voice, affix and order choices [I].
- **Meaning and use:** style and emphasis in writing.
- **Typical errors:** monotone active style.
- **Teach and test:** rewrite for effect; mastery = AI-judged appropriateness (rubric judge, no native rater).

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotation across synonyms and loan layers. **Size:** n/a.
- **Each entry carries:** connotation label.
- **Teach and test:** choice and explanation; mastery = justified choices.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literary, archaic, specialist words. **Size:** ~2,000+; band 8,001–12,000+.
- **Each entry carries:** domain and period.
- **Teach and test:** literary reading; mastery = comprehension with tools.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** fine prosodic distinctions [I].
- **Scoring:** feedback only.
- **Teach:** speeches and drama.
- **Card:** none needed beyond C1.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** regional Malay and Malay spoken by Chinese-, Indian-, Sabahan- and Sarawakian-Malaysians at natural speed [I].
- **Scoring:** recognition only.
- **Teach:** varied speakers in the feed (brief §6: show every community).
- **Card:** accent labels, never caricature.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to pantun, films, songs and proverbs.
- **Frame:** recognising and explaining an allusion.
- **Register boundary:** none.
- **Mastery:** explaining two allusions in clips or texts; AI judge scores accuracy ≥3 of 4 on both.

#### `building-consensus` · C2 · phrasing
- **Situation:** reaching agreement in a group (*musyawarah*).
- **Frame:** summarising positions, proposing a compromise, checking agreement.
- **Register boundary:** formal; no participant shamed; elders consulted first [I].
- **Mastery:** a consensus simulation with three AI participants holding different positions over ≥8 turns, ending in a stated compromise; AI judge scores mediation and interaction ≥3 of 4.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysing slant, register and irony in a text.
- **Frame:** analysis language: *nada*, *laras*, *sindiran*, *berat sebelah*.
- **Register boundary:** formal; neutral, no political verdicts.
- **Mastery:** a text analysis of ≥250 words naming two features of slant or register with evidence; AI judge scores accuracy and mediation ≥3 of 4.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise qualification of a claim in speech.
- **Frame:** hedges, quantifiers (*sebahagian besar*, *hampir semua*), degree adverbs, restrictive *hanya*/*cuma*.
- **Register boundary:** none beyond formality.
- **Mastery:** a spoken explanation of ≥2 minutes in which ≥4 claims are qualified precisely; AI judge scores precision and range ≥3 of 4 (serves `cando.c2.speaking`, with `self-repair-and-restructuring`).

#### `genre-conventions` · C2 · phrasing
- **Situation:** speeches, reviews, formal letters.
- **Frame:** genre openings and closings, including the formal speech opening that lists dignitaries by title [I].
- **Register boundary:** genre-specific.
- **Mastery:** two texts in different genres (≥200 words each) with correct opening and closing conventions; AI judge scores genre fit ≥3 of 4.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** a heated thread.
- **Frame:** de-escalation: acknowledging, apologising for misunderstanding, moving to a private channel.
- **Register boundary:** 3R excluded from practice.
- **Mastery:** a simulated heated thread over ≥4 replies: tension reduced without conceding facts; AI judge scores tact and clarity ≥3 of 4.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** repair while speaking.
- **Frame:** restarts, *maksud* frames, *atau lebih tepat*, restructuring around a missing word.
- **Register boundary:** none.
- **Mastery:** a ≥3-minute spoken task with ≥2 smooth repairs; AI judge scores fluency and precision ≥3 of 4 (serves `cando.c2.speaking` with `fine-modification`).

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what dialect, mixing and the standard signal.
- **Frame:** analysis of who uses which form, where and why.
- **Register boundary:** no ranking of varieties or communities.
- **Mastery:** an explanation task (≥200 words) on two clips with different varieties; AI judge scores accuracy and neutrality ≥3 of 4.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, ceremonies, diplomacy.
- **Frame:** formal openings, titles in full, royal language (`royal-language`), *dengan hormatnya*-type letter frames.
- **Register boundary:** formal; every title in its correct form.
- **Mastery:** one ceremonial text (speech opening or official letter, ≥200 words) with titles in correct form; AI judge scores register ≥3 of 4 with no title error.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between Malaysia's communities and between Malaysia and Indonesia.
- **Frame:** explaining norms, words and expectations.
- **Register boundary:** neutral, never ranking. **Mastery:** mediation task.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I] (AHO; map §4).
- **Consonants (native):** stops *p b t d k g* plus the glottal stop (written final *k*, and
  between like vowels); affricates written *c* and *j*; nasals *m n ny ng*; fricatives *s h*;
  liquids *l r*; glides *w y*. **Loan consonants:** *f v z sy kh gh*, spoken by many speakers as
  native near-equivalents (accepted).
- **Vowels:** *a i u o*, schwa and *é*; one letter *e* for both (`six-vowels`, `two-e-sounds`).
  Diphthongs *ai*, *au*, *oi*, often reduced word-finally in speech (`final-diphthongs-in-speech`).
- **Length, tone, stress:** no phonemic length; no tone; weak lexical stress, phrase-final
  prominence (`even-stress`). Malay is not a tone language, so there are no tone marks.

**Hard contrasts per native language** (from map §5, all [I]):
- **en:** released and aspirated final stops; *ng* word-initially; vowel reduction; uvular-free
  but approximant *r*.
- **es:** schwa is new; glottal stop new; *h* dropped; *r* positive.
- **zh-Hans:** final consonants dropped; *r* new; tone habits on particles; positive on
  unaspirated stops in part.
- **hi:** retroflex and aspirated stops must not transfer; schwa familiar.
- **pt-BR:** nasal vowels and palatalised *t*, *d* before *i* must not transfer; final *-a*
  reduction familiar.
- **fr:** *h* pronounced; tapped *r*; word-initial *ng*; phrase-final prominence positive.

**Connected speech:** spoken contractions (`connected-speech-reductions`), weak or dropped *h*
between unlike vowels and word-initially, while *h* between like vowels stays (`h-sound`), dropped *meN-* (`verbs-as-whole-words`), reduced final diphthongs, glides
between unlike vowels (`vowel-sequences`). All recognition first; production accepted either way.

**Intonation:** final rise for yes/no questions without a question word (`question-intonation`);
particle pitch (`particle-intonation`); contrastive and expressive contours (B2–C1).

**Script–sound mapping:** near one-to-one apart from *e*; *ng* vs *ngg*; final *k* as a glottal
stop; old spellings in names (`old-spellings-and-names`). Jawi recognition only at C1.

**What ASR and TTS can do** (readiness brief §0 and §4 [V-doc: `docs/languages/ms.md`, checked
8 December]): Scribe lists Malay in its best accuracy bucket; Deepgram Nova-3 has `ms` and a
multilingual code-switching mode; ElevenLabs and Azure have Malaysian voices; Omnilingual
`zsm_Latn` and MMS `zlm` are the open options. Not yet tested: WER on spoken forms (*tak*,
*nak*, *dah*, *je*), English-span tagging, Agents support. Scoring today is transcript-only;
phoneme scoring (glottal stop, initial *ng*, schwa vs *é*) waits for the MMS/Omnilingual
alignment work and must be validated on real learner audio before it gives feedback.

**What the pronunciation card must show:** the word in standard spelling; the *é*/schwa mark
for each *e* (A1–A2, tap-only B1, gone B2); Malaysian reference audio with the Singapore
realisation of final *-a* as an alternative; final *k* marked as a glottal stop; spoken form
audio where the spoken and written forms differ; no IPA by default *(judgement)*.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: FrequencyWords, Malay, 2018 release

- **What:** Hermit Dave's FrequencyWords, file `content/2018/ms/ms_full.txt` (and `ms_50k.txt`),
  word forms with counts from OPUS OpenSubtitles 2018 Malay subtitles.
  URL: https://github.com/hermitdave/FrequencyWords (files fetched from
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ms/).
- **Licence, checked at the source on 9 December 2026 [V]:** the README's licence section reads
  "MIT License for code. CC-by-sa-4.0 for content." The repository's `LICENSE` file is the MIT
  licence ("Copyright (c) 2016 Hermit Dave"), which covers the code. The frequency lists are
  content, so they are **CC BY-SA 4.0**. Commercial use is allowed; share-alike applies only to
  shared Adapted Material (4.6).
- **Upstream attribution [V]:** the OPUS OpenSubtitles page
  (https://opus.nlpl.eu/legacy/OpenSubtitles.php, read 9 December 2026) asks: "If you use the
  OpenSubtitle corpus: Please, add a link to http://www.opensubtitles.org/ to your website and
  to your reports and publications produced with the data!", and asks users to cite Lison and
  Tiedemann (2016). Okiri's credits must carry both.
- **Size and coverage [V computed, today, from `ms_full.txt`]:** 106,821 word types, 11,054,078
  tokens. Form coverage of running text: top 1,000 forms 78.4%, 2,000 84.7%, 3,000 87.9%, 5,000
  91.5%, 8,000 94.1%, 12,000 95.9%, 20,000 97.7%.
- **Variety check [V computed]:** Malaysian forms dominate: *kerana* rank 88 vs Indonesian
  *karena* 584; *bahawa* 154 vs *bahwa* 714; *boleh* 19 vs *bisa* 231; *kereta* 185 vs *mobil*
  2,101; *pejabat* 595 vs *kantor* 4,468; *nggak* 4,856. Leakage is real but small.
- **Register check [V computed, resolver re-run 9 Dec 2026 on `ms_full.txt`]:** subtitles are
  written translations, so some spoken forms are under-counted: *kat* 517 vs *di* 8 and *je* 908
  vs *sahaja* 295 (and *saja* 58) suggest a written bias; but *tak* 9 vs *tidak* 12, *dah* 42 vs
  *sudah* 45 and *nak* 35 vs *hendak* 1,051 do not (*mahu*, 63, is a separate neutral verb, not
  *nak*'s written pair). The spoken plurals are low (*korang* 1,129, *diorang* 3,662,
  *kitorang* 8,183), as are *beliau* 276 and *baginda* 5,184; *aku* (3), *kau* (6), *awak* (5)
  are over-ranked by film dialogue. Ranks for pronouns, particles and spoken forms are therefore
  **pinned by hand** (4.5) rather than taken from the list *(judgement)*.
- **Status:** the **interim** primary ranking source. The readiness brief (`docs/languages/ms.md`
  §2.1) makes pool captions primary once they reach ≥2M running words and lists OpenSubtitles as
  a down-weighted volume source; FrequencyWords holds the primary slot only until then (map §3
  "Interim"). The brief itself is outside this session's files and still needs the same note
  (§5).
- **Why this source** *(judgement)*: it is the only lemma-scale Malay list whose licence was
  confirmed at the source today (wordfreq's CC BY-SA was confirmed too, but it is frozen and
  used only as a cross-check); it is spoken-like (dialogue), large enough (11M tokens) for 12,000 ranks, and
  its licence is the same as the one already analysed for French
  (`vocabulary-frequency-plan.md` §1.2).

### 4.2 Fallback and companions

- **wordfreq** (https://github.com/rspeer/wordfreq, README read 9 December 2026 [V]): Malay `ms`
  is listed with 3 sources (Wikipedia, subtitles, Twitter); data under CC BY-SA 4.0 ("it
  includes data files that may be redistributed under a Creative Commons Attribution-ShareAlike
  4.0 license"); the README says "the data is unlikely to be updated again" and asks that it not
  be converted to CSV because attribution gets stripped. Use: **server-side cross-check only**
  (rank agreement with FrequencyWords), never shipped.
- **Leipzig Corpora Collection** (Malay news and web): would give the written profile for B2+
  reading and `verb-noun-collocations`. **Not cleared:** the site served a bot check today and
  direct download URLs tried returned 404; the CC BY 4.0 claim is second-hand (Wiktionary,
  per `vocabulary-frequency-plan.md` §1.1). What clears it: the licence statement read on the
  Leipzig download or terms page, or in the README inside a downloaded Malay corpus archive.
- **Okiri pool captions** (brief §2.1 source 1): Okiri's own counts, server-side, re-rank the
  list towards what the feed actually says. Counting is Okiri's measurement; storing
  transcripts needs the terms review the brief names.
- **BabelSpeech 50 h colloquial set** (tagged Apache-2.0 per brief, [V-doc], not re-checked
  today): spoken seed if provenance checks out.
- Not usable for the product list: `malaysia-ai` podcast and dialect sets (CC BY-NC 4.0),
  mesolitica pseudo-label sets (no licence stated) [V-doc: brief §2.1].

### 4.3 Lemmatiser and segmenter

- **Tokeniser:** whitespace and punctuation; hyphen kept for doubles; apostrophe kept in titles
  (*Dato'*) and Arabic loans.
- **Clitic splitter:** *-nya*, *-lah*, *-kah*, *-tah*, *-ku*, *-mu*, *ku-*, *kau-*; *pun* only
  when written apart (the joined conjunctions stay whole).
- **Stemmer:** Malaya (https://github.com/huseinzol05/malaya), **MIT** — LICENSE file read
  9 December 2026 [V] ("MIT License, Copyright (c) 2018 huseinzol05").
- **Morphological lexicon:** MALINDO Morph, once its licence is confirmed. The SEACrowd mirror on
  Hugging Face is tagged `cc-by-4.0` (API read 9 December 2026 [V, secondary]); the original
  repository could not be opened today, and another list gives CC BY-NC-SA 4.0 (map §7). Until
  the original states its licence, MALINDO Morph is used for evaluation only.
- **Indonesian fallback:** Sastrawi (https://github.com/sastrawi/sastrawi), **MIT** — LICENSE read
  9 December 2026 [V]; used only to cross-check stems, never as the lexicon (Indonesian rules).

### 4.4 Normalisation

1. Unicode NFC, lower-case (the source is already lower-cased), strip punctuation except the
   hyphen and apostrophe.
2. Split clitics (4.3); count *-nya* and *-lah* separately as particle lemmas.
3. Doubles: a plural or intensive double counts with its base; a lexical double (exists only
   doubled, or changes meaning) is its own lemma (map §3).
4. Root plus affix: a derived word predictable from its root and a taught affix counts as known
   when both are known; derived words with their own meaning are their own lemma (map §3).
5. Spoken and written pairs (*tak/tidak*, *nak/hendak*, *dah/sudah*, *kat/di*, *je/sahaja*) are
   one lemma with two forms, counts summed.
6. Chat spellings (*x*, *nk*, *dh*, *sy*, *2*) mapped to standard forms (rare in subtitles).
7. English tokens tagged by an English lexicon minus established Malay-spelled loans, and
   removed from the Malay ranking; established loans in Malay spelling stay.
8. Indonesian-only forms (*karena*, *bahwa*, *nggak*, *mobil*, *kantor*, ...) flagged with an
   Indonesian lexicon diff and kept out of the Malay ranking; shown to learners only through
   `malaysia-indonesia-differences`.
9. Proper names (subtitle character names) removed with a names list, since the source is
   lower-cased.
10. No tone or diacritic normalisation is needed (Malay has none); *é*/schwa is stored per
    lemma from a dictionary pass, not from the list.

### 4.5 Rank bands per level (cumulative lemma targets from the map)

| Level | Cumulative lemmas | Rank band (after 4.4) | Hand-pinned regardless of rank |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | numbers and classifiers, pronouns and address titles (incl. spoken plurals *korang*, *kitorang*, *diorang*, recognition), spoken forms and particles (*lah*, *kan*, *pun*, *je*, *kot*, *ke*, *tak payah*), greetings and religious formulas, days and months |
| A2 | ~2,000 | 1,001–2,000 | festival words (`festivals-and-religion-vocab`), measure words, transport and money words, *beliau* (recognition) |
| B1 | ~3,000 | 2,001–3,000 | kin titles (`birth-order-kin-titles`), admin words |
| B2 | ~5,000 | 3,001–5,000 | news and institution words, checked against a written profile once one is cleared |
| C1 | ~8,000+ | 5,001–8,000 | royal language (incl. *baginda*), legal formulas, *peribahasa* |
| C2 | ~12,000+ | 8,001–12,000+ | literary and classical items |

These are planning numbers, not research findings (map §3). Form coverage above (78.4% at 1,000
forms) is for word forms; lemma coverage after merging will be higher for the same count.

### 4.6 Share-alike consequence

Following `vocabulary-frequency-plan.md` §1.2 (CC BY-SA 4.0 analysis, verified there for
Lexique; the same licence applies here):
- **Server-only use** (Supabase `word_frequency`, ranks used to order teaching): nothing is
  shared, so share-alike is not triggered; attribution kept as good practice. Confidence, as in
  `vocabulary-frequency-plan.md` §1.2: **high** for copyright, **medium** for the EU *sui
  generis* database right if clients eventually receive ranks for thousands of lemmas through
  per-clip payloads ("insubstantial portions add up"). Keep per-clip payloads to band labels,
  not ranks, until the lawyer question below is answered.
- **A rank table bundled in the app** (lemma, rank, band, form-to-lemma map): that file, and only
  that file, is released under CC BY-SA 4.0, crediting Hermit Dave's FrequencyWords and
  OpenSubtitles/OPUS (link to opensubtitles.org; cite Lison and Tiedemann 2016), saying it was
  modified (lemmatised, merged, filtered, re-ranked with Okiri's counts), and published DRM-free
  at a public URL. If Okiri's pool counts are merged into that table, the merged table is
  Adapted Material and goes out under the same licence.
- **Not affected:** lessons, glosses, examples, code, backend, user data. Keep glosses in a
  separate file keyed by lemma, never as extra columns in the CC BY-SA table.
- **Malaya and Sastrawi (MIT):** code licences; include their notices if bundled; no share-alike.
- **Lawyer questions** are the same as `vocabulary-frequency-plan.md` §1.5, plus: does the
  upstream OpenSubtitles material (no formal licence, attribution request only) limit what the
  derived CC BY-SA list can grant?

---

## §5 Open questions and owner decisions

1. **No human review.** Every form, rule and placement here is AI-authored [I]; the reviews file
   holds two independent AI passes. Nothing here has been checked by a Malay speaker, and no
   such check is promised.
2. **Spoken-form ratio:** the subtitle list under-counts spoken forms (4.1). Decide whether the
   A1 spoken-first policy waits for pool-caption counts or proceeds on the hand pins.
3. **MALINDO Morph licence:** the mirror says CC BY 4.0; another list says CC BY-NC-SA 4.0; the
   original was not reachable today. Needed before it becomes the lemmatiser lexicon.
4. **Leipzig:** not cleared today (bot check, 404s). Needed for the written profile at B2+.
5. **New concepts' rules to verify against DBP sources:** `compound-words` (the joined list),
   `prepositions-pada-kepada-daripada` (the strict written rule), `written-focus-particles`
   (joined *pun* list), the non-standard status of relative *di mana* (`yang-relative-clauses`).
   `large-numbers-and-figures`: the decimal point is now stated (reviews A8); DBP and news
   practice is a confirmation check only.
6. **`verb-chains` re-level B2 → A2**, and the placements of `di-passive` (A2), `object-focus`
   (B1), `kena-passive` (B1) and `formal-copulas` (B2): check against the BIPA 1–7 standard and
   the *Bahasa Melayu Komunikasi* syllabi named in map §6.3; neither was read today.
7. **`interjections-and-reactions`:** which reaction words are community-marked and whether
   learners should produce them (recognition first for now).
8. **`festivals-and-religion-vocab` and `everyday-religious-formulas`:** guidance for non-Muslim
   learners' use of religious formulas; the map asked for multi-community review, which cannot
   happen in this AI-only pass. Held as an open item, not resolved.
9. **README index row:** `docs/curriculum/README.md` still lists ms at 199 concepts; this session
   may only touch ms files, so the index needs updating by whoever owns it (218 now).
10. **id.md alignment:** `id.md` shares ids with this map; the 19 additions here have no
    Indonesian counterparts yet (several would fit Indonesian too: `location-nouns`,
    `indefinites-and-negative-scope`, `compound-words`, `loan-affixes`).
11. **Brief not reconciled:** `docs/languages/ms.md` §2.1 still lists OpenSubtitles as a
    down-weighted volume source and §2.2 step 2 still asks for a native reviewer for the pair
    table. Both need the brief's owner (outside this session's files): label FrequencyWords as
    the interim primary source and replace the native-review step with two AI reviewers plus a
    logged open item.
12. **Adversative `kena-passive` at B1:** kept at B1 with recognition flagged at A1 in
    `modal-words-nak-boleh-kena`; re-levelling to A2 is open (reviews A15).

---

## §6 Sources

Read or computed today (9 December 2026):
- FrequencyWords README and LICENSE: https://github.com/hermitdave/FrequencyWords ,
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md ,
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE [V]
- FrequencyWords Malay lists `content/2018/ms/ms_50k.txt` and `ms_full.txt` (downloaded; counts,
  ranks and coverage computed) [V computed]
- wordfreq README: https://github.com/rspeer/wordfreq (raw README.md) [V]
- OPUS OpenSubtitles page: https://opus.nlpl.eu/legacy/OpenSubtitles.php [V]
- Malaya LICENSE: https://raw.githubusercontent.com/huseinzol05/malaya/master/LICENSE [V]
- Sastrawi LICENSE: https://raw.githubusercontent.com/sastrawi/sastrawi/master/LICENSE [V]
- MALINDO Morph mirror metadata: https://huggingface.co/api/datasets/SEACrowd/malindo_morph
  (licence tag `cc-by-4.0`) [V, secondary]
- Leipzig Corpora Collection: https://wortschatz.uni-leipzig.de/en/download (bot check; not
  read); https://downloads.wortschatz-leipzig.de/corpora/ (404 for the Malay file names tried)
- Validator run: `python3 docs/curriculum/validate.py docs/curriculum/ms.md` [V computed]

Okiri documents [V-doc]: `docs/curriculum/ms.md` (the map, incl. its §7 reference list: Tatabahasa
Dewan, Mintz, Asmah Haji Omar, DBP/PRPM, MALINDO Morph paper); `docs/languages/ms.md` (readiness
brief); `docs/content-sources/by-language/asian.md` §7; `docs/vocabulary-frequency-plan.md` §1;
`docs/curriculum/can-do.md`; `docs/curriculum/notes/README.md`; `docs/curriculum/README.md`.

Writer's knowledge, unchecked [I]: Malay grammar, phonology and usage throughout §2 and §3.
