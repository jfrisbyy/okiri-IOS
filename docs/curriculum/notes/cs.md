# Czech (cs): teaching notes, completeness check and frequency plan

**Status:** author draft, revised by the resolver after two AI reviews, session 8 (languages B),
9 December 2026 (the resolution is in `docs/curriculum/reviews/cs.md`). Written to the standard in
`docs/curriculum/notes/README.md`. AI-drafted only: no native speaker or Czech linguist has
reviewed it, and none is assumed or promised. Two independent AI reviewer passes follow in
`docs/curriculum/reviews/cs.md` (resolver's file, not this one).

**Variety taught:** Standard Czech in its real spoken use: the written standard (*spisovná
čeština*) for writing and formal tasks, with Common Czech (*obecná čeština*) recognised from A1
and its endings produced in casual speech and chat from A2; Moravian and Silesian speech heard
without penalty from B2 [V-doc: `docs/curriculum/cs.md`, "Variety, orthography and the Common
Czech decision"].

**What was verified today (9 December 2026).**
- The map `docs/curriculum/cs.md` after this session's revision: 224 concepts, `validate.py`
  OK [V computed: `python3 docs/curriculum/validate.py docs/curriculum/cs.md`].
- The Czech National Corpus (CNC) comparative frequency lists page: licence line "Toto dílo
  podléhá licenci Creative Commons CC BY 4.0 International", column description, and the
  download links; `syn2015_lemma_utf8.zip` and `syn2015_word_utf8.zip` downloaded and counted
  [V, URL in §6; V computed].
- FrequencyWords: the repository README ("MIT License for code. CC-by-sa-4.0 for content.") and
  `LICENSE` (MIT), and `content/2018/cs/cs_full.txt` downloaded and counted [V; V computed].
- The CNC data licence agreement on LINDAT (it returned 503 on 8 December; it answered today):
  research use only, and no commercial use of the data or of "statistics" derived from it [V].
- UD Czech-CAC `LICENSE.txt` (CC BY-SA 4.0) and README metadata [V].
- Simplemma `LICENSE` (MIT), README credits, and `licenses/UD_Treebanks.txt` (Czech correction
  lists from cs_cac and cs_cltt, both CC BY-SA 4.0) [V].
- The CC BY 4.0 and CC BY-SA 4.0 legal codes, §3(a) and §3(b) [V].
- Not re-read today, taken from `docs/languages/cs.md` [V-doc]: MorphoDiTa and MorfFlex CZ
  licences (Czech models CC BY-NC-SA), UD Czech-PDT and FicTree (CC BY-NC-SA 4.0).

**Evidence tags.** [V] opened today at the URL in §6; [V computed] computed today from a named
file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every Czech form in this file is a label**
(morpheme, ending, particle, function word or single citation form) and is [I] unless tagged.
There are no example sentences (`can-do.md` §3). Two- or three-word frames (a verb with its
particle, preposition or clitic) are named as labels, as the map does; longer frames are
described in English (review B11).

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" marks a concept added to the map in this session
(revision note in the map header).

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, existence, location | `byt-present`, `locative-basic`, `demonstratives-ten-ta-to` (*to je*) | Existence with *je*, *jsou* and its negation *není*, *nejsou* in `byt-present`; no genitive of negation in modern speech (recognised only, `literary-and-archaic-forms`) |
| G2 | Nominal marking | `noun-gender-and-animacy`, `no-articles`, `nominative-plural`, `accusative-singular`, `genitive-case`, `dative-case`, `locative-case-full`, `instrumental-case-full`, `vocative`, `plural-cases-basic`, `plural-declension-full`, `adjective-declension-singular`, `irregular-and-mixed-nouns`, added: `consonant-and-vowel-alternations` | Seven cases, four gender classes (masculine animate and inanimate), no articles. The stem alternations behind the endings (consonant mutation, vowel shortening, the fleeting *e*) had no home |
| G3 | Pronouns, pro-drop | `personal-pronouns-and-drop`, `possessives-muj-tvuj`, `demonstratives-ten-ta-to`, `pronoun-case-forms`, `reflexive-svuj`, `indefinite-and-negative-pronouns`, added: `reflexive-sebe-and-reciprocals` | The reflexive pronoun *sebe* in its cases was missing |
| G4 | Verb agreement | `present-conjugation-types`, `past-tense-l-participle`, `byt-present` | Gender and number on the *-l* form |
| G5 | Present | `present-conjugation-types` | |
| G6 | Past | `past-tense-l-participle`, `verbal-aspect-pairs` | One past tense; aspect does the rest |
| G7 | Future | `future-tense`, `motion-verbs-jit-jet` (*půjdu*, *pojedu*) | |
| G8 | Aspect | `verbal-aspect-pairs`, `aspect-in-narrative-and-commands`, `iterative-verbs-and-aspect-nuance`, `motion-verbs-determinate`, `prefixed-verbs-meaning` | No perfect tense (N/A); the resultative *mít* with a passive participle is noted under `iterative-verbs-and-aspect-nuance` |
| G9 | Negation | `negation-ne-and-double`, `indefinite-and-negative-pronouns` | Negative concord |
| G10 | Questions | `yes-no-questions`, `question-words`, `question-intonation`, `indirect-speech-and-questions` | Tag questions *ne?* and *viď?* added to the description of `yes-no-questions` |
| G11 | Imperatives, hortatives | `imperative-basic`, `aspect-in-narrative-and-commands`, added: `imperative-full-and-at` | Imperative formation, first-person plural and *ať* were only chunks before |
| G12 | Modality | `modal-verbs`, `conditional-polite`, `conditional-full`, added: `impersonal-modal-predicates` | *je třeba*, *lze*, *dá se* had no home; "should" is *mít* in the conditional (`modal-verbs`, `conditional-full`) |
| G13 | Comparison | `comparative-superlative`, added: `adverbs-from-adjectives` | Adverb formation and adverb comparatives were missing; equality (*stejně*, *tak … jako*) in `comparative-superlative` notes |
| G14 | Quantity | `numbers-time`, `genitive-after-quantities`, `numerals-and-case`, `numerals-ordinal-and-dates`, `numeral-declension` | Neuter singular verb with numeral subjects of five and more noted under `numerals-and-case` |
| G15 | Space, motion | `locative-basic`, `motion-to-places`, `motion-verbs-jit-jet`, `motion-verbs-determinate`, `prefixed-verbs-meaning`, added: `two-way-prepositions` | Location against direction with *na*, *před*, *za*, *nad*, *pod*, *mezi* was implicit only; *v* is location-only (direction into is *do*, `motion-to-places`); posture verbs of state and change named there |
| G16 | Time | `numbers-time`, `days-months-seasons`, `time-expressions`, `numerals-ordinal-and-dates` | |
| G17 | Coordination | `conjunctions-a-ale-nebo`, `everyday-connectors`, `connector-adverbs` | |
| G18 | Adverbial clauses | `subordinators-basic`, `aby-clauses`, `connector-adverbs`, `past-conditional-and-concession`, added: `time-clauses-nez-dokud` | *než*, *dokud ne*, *zatímco*, *jakmile* were missing |
| G19 | Relative clauses | `relative-ktery-and-co`, `relative-jenz-recognition`, `correlative-structures`, `colloquial-syntax` | Spoken relative *co* recognised and produced in speech |
| G20 | Complement clauses, reported speech | `subordinators-basic`, `aby-clauses`, `indirect-speech-and-questions`, `reported-speech-pry` | No tense backshift in Czech |
| G21 | Conditionals | `if-clauses-kdyby-jestli`, `conditional-full`, `past-conditional-and-concession` | |
| G22 | Voice, valency | `reflexive-se-si`, `reflexive-passive-and-byt`, `passive-participles`, `passive-and-nominal-style`, added: `causation-nechat-dat`, `reflexive-sebe-and-reciprocals` | Causative and reciprocal were missing; no applicative (N/A) |
| G23 | Mood | `conditional-full`, `aby-clauses`, `imperative-full-and-at` (*ať*), `reported-speech-pry` | No grammatical evidential; *prý* and *údajně* are lexical reportives |
| G24 | Non-finite forms | `modal-verbs` (infinitive), `passive-participles`, `verbal-nouns-ni`, `adjectival-participles`, `transgressives-recognition` | No serial verbs (N/A) |
| G25 | Information structure | `word-order-and-emphasis`, `clitic-second-position`, `clitic-cluster-order`, `stylistic-word-order`, `colloquial-syntax` | Focus particles under `discourse-particles` and `fine-modification` |
| G26 | Word formation | `diminutives`, `prefixed-verbs-meaning`, `prefix-figurative-meanings`, `verbal-nouns-ni`, `word-formation`, `word-building`, `possessive-adjectives` | No productive reduplication (N/A) |
| G27 | Discourse particles | `spisovna-and-obecna-cestina` (A1–A2 recognition of *no*, *tak*, *hele*, *teda*), `yes-no-questions` (*jo*), `discourse-particles`, `spoken-fillers`, `fine-modification` | *přece*, *vždyť*, *snad* added to the description of `discourse-particles`; production starts at B1 in `discourse-particles` |
| G28 | Ellipsis, cohesion | `personal-pronouns-and-drop`, `written-cohesion`, `complex-sentence-architecture`, `colloquial-syntax` | |
| G29 | Honorifics, politeness | `tykani-vs-vykani`, `vocative`, `titles-and-address`, `polite-requests`, `indirect-politeness` | Grammaticalised as plural *vy* with a singular *-l* form and adjective for one person; added to the description of `tykani-vs-vykani` |
| G30 | Literary, archaic | `relative-jenz-recognition`, `transgressives-recognition`, `literary-and-archaic-forms`, `literary-and-journalistic-register`, `rare-and-literary-lexicon` | Recognition only |

### Pronunciation (P)

| # | Area | Covered by |
|---|---|---|
| P1 | Inventory, hard contrasts | `letter-sound-correspondence`, `palatal-consonants`, `r-hacek`, `syllabic-r-and-l`, `consonant-clusters`, `vowel-length` |
| P2 | Stress, length, tone | `first-syllable-stress`, `vowel-length`, `vowel-length-contrasts`; no tone (N/A) |
| P3 | Connected speech | `voicing-assimilation`, `assimilation-across-words`, `glottal-stop-and-linking`, `connected-speech-reductions`, `common-czech-sound-changes` |
| P4 | Intonation | `question-intonation`, `intonation-patterns`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound, reading aloud | `letter-sound-correspondence`, `alphabet-and-spelling-aloud`, `reading-aloud-standard` |
| P6 | Regional accents | `moravian-and-bohemian-speech`, `dialect-pronunciation`, `regional-accents` |

### Vocabulary (V)

| # | Area | Covered by |
|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 present [V computed: the map's ids checked against the §2 table in this session] |
| V2 | Cumulative lemma targets | Map, "Vocabulary targets per level" (~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+); rank bands in §4 here |
| V3 | Word formation, collocation | `diminutives`, `word-formation`, `word-building`, `verb-noun-collocations`, `prefixed-verbs-meaning`, `verb-government` |
| V4 | Culture-bound vocabulary | `family-vocab`, `titles-and-address`, added: `holidays-and-customs-vocab`; food in `food-drink-vocab`, the *chata* in `leisure-sports-vocab` |

### Register (R)

| # | Area | Covered by |
|---|---|---|
| R1 | Address, politeness | `tykani-vs-vykani`, `vocative`, `titles-and-address`, `polite-requests`, `formal-register`, `greetings-politeness` |
| R2 | Spoken vs written, online | `spisovna-and-obecna-cestina`, `common-czech-endings`, `informal-messages`, `spoken-vs-written-czech`, `everyday-colloquial-czech`, `online-tone-and-register` |
| R3 | Varieties, code-switching | `spisovna-and-obecna-cestina`, `moravian-and-bohemian-speech`, `dialect-awareness`, `social-meaning-of-variation`, `everyday-slang-and-loans` (English loans with Czech endings); Slovak clips tagged and excluded below C1 (map) |
| R4 | Strong language | `strong-language-awareness` (recognition only) |

### Script and orthography (S)

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | `letter-sound-correspondence`, `i-y-spelling`, `orthography-and-norm-points`; Latin script, no script track |
| S2 | Typing and input | added: `typing-czech-diacritics` |
| S3 | Reading aids and fading | Covered by `vowel-length` (length colour), `palatal-consonants` (soft-syllable hint) and `first-syllable-stress` (stress dot); one fade schedule (§3): stress dot off after A2, length colour and soft hint off after B1 *(judgement)* |

### Language-specific needs beyond the checklist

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

**Re-levels:** one, by the resolver: `numerals-ordinal-and-dates` B1 → A2 (review A17; dated note
in the map header). **Renames or deletions:** none.

---

## §2 Grammar and usage notes, per concept

224 blocks, one per concept id, by level then category, in map order. "Mastery" means the
evidence the mastery engine counts; recognition-only concepts say so. Native-language codes: en,
es, zh-Hans, hi, pt-BR, fr. Sources for every block, unless the block tags otherwise: PMČ and NA
[I]; placement *(judgement)* as in the map.

**Evidence convention (applies to every block; review B1, B2)** [V-doc: `MasteryRule.swift` and
`FeedProving.swift` headers]. A concept is mastered only when the estimate reaches the earn line
(about 85%) **and** correct answers have landed on **two different days**, including
**recognition** (choosing among options) and **recall** (producing the answer: typed or
arranged), plus, for a grammar concept, one **productive use** (a typed answer, or correct use in
a Talk or Text scene). A recognition-only concept (the `productive = false` list in the map's
grading notes) is mastered on recognition alone, on two days. Both paths book the same
evidence: the full lesson path through its questions; the feed path through proving cards
(typed recall quick checks on authored items) and scenes. **Say it is practice and proves
nothing**, so no block relies on it. Every percentage or "N of M" in a block is a content-QA
target for the item set, not the engine's threshold. Shorthand defaults: "recognition" means
multiple-choice or tap items; "recall" a typed fill-blank or tile build on unseen items; for
vocabulary, "recall in context" means a picture or definition prompt answered with the typed
lemma in the right form, on a later day than first recognition; "rubric" means an AI-scored
Text scene or typed task whose criteria name the concept. Answer formats follow the map: tiles
and single-word typed answers from A1, free composition from A2.

**Where the rest of each level's vocabulary lives (review B7).** The vocabulary blocks below
carry about 960 (A1), 470 (A2), 480 (B1), 690 (B2), 780 (C1) and 550 (C2) themed lemmas or items (summed from the Scope lines; themed items overlap the frequency band, so the sums are not additive to it). The rest of
each cumulative target (~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+) is the frequency band
of §4, taught through the frequency stream (feed tap-to-learn and per-lemma review). It counts
toward the receptive lemma estimate, not toward level-up, which counts concepts only
*(judgement, as D8)*.

### A1

#### `noun-gender-and-animacy` · A1 · grammar
- **Form:** masculine in a hard or soft consonant; feminine in *-a*, *-e* and some consonants (*-ost*); neuter in *-o*, *-e*, *-í*; masculine animate against inanimate as a separate split.
- **Meaning and use:** gender and animacy drive adjective, pronoun, past-tense and case forms; animacy matters from the accusative onward.
- **Typical errors:** en, zh-Hans: no gender, so agreement is skipped; fr, es, pt-BR: transfer their own genders; hi: two genders, no animacy; all: *-e* nouns assumed feminine or neuter, though masculine animates in *-e* (*soudce* type) and in *-a* (*předseda*, *kolega*, *táta* types) exist and natural gender wins for agreement.
- **Teach and test:** gender colour on every noun card; sort-by-ending recognition, then agreement with *ten*, *ta*, *to*. Mastery: correct gender on 90% of new A1 nouns in agreement items.

#### `no-articles` · A1 · grammar
- **Form:** none; *ten*, *ta*, *to* and *jeden* are not articles.
- **Meaning and use:** definiteness comes from context and word order (known first, new last); spoken Czech uses *ten* often, more than writing.
- **Typical errors:** en, es, fr, pt-BR: inserting *ten* or *jeden* for every article; zh-Hans: none (positive transfer).
- **Teach and test:** one contrast card; error-spotting items with surplus *ten* or *jeden*. Mastery (A1 formats): recognition by error-spotting, recall by tile-building five noun phrases with no article word; the productive use is a typed single-word answer or a Text scene line without a surplus article word.

#### `personal-pronouns-and-drop` · A1 · grammar
- **Form:** *já*, *ty*, *on*, *ona*, *ono*, *my*, *vy*, *oni*, and the written *ony*, *ona* for plural non-masculine-animate.
- **Meaning and use:** the verb ending carries person; the pronoun signals contrast or emphasis. Spoken Czech uses *oni* for all plurals [I].
- **Typical errors:** en, fr, zh-Hans: always stating the pronoun (sounds emphatic); es, pt-BR: drop correctly.
- **Teach and test:** listen for person from the ending; produce without the pronoun. Mastery: pronoun omitted where neutral in 4 of 5 productions.

#### `byt-present` · A1 · grammar
- **Form:** *jsem*, *jsi*, *je*, *jsme*, *jste*, *jsou*; negative *nejsem* … *není*, *nejsou*; spoken *jseš* and *sem* recognised.
- **Meaning and use:** identity, description, location and existence; *je* and *jsou* also mean "there is/are".
- **Typical errors:** zh-Hans: omitting the copula before adjectives; all: *neje* for *není*; en: pronouncing the initial *j* of *jsem* in fast speech (natives drop it).
- **Teach and test:** paradigm as a chant (irregular, very frequent), with the dropped *j* in audio. Mastery: all six forms and *není* in recall.

#### `present-conjugation-types` · A1 · grammar
- **Form:** *-ám/-áš* (*dělat*), *-ím/-íš* (*mluvit*), *-uju/-uje* (*pracovat*, written also *-uji*), *-u/-eš* or *-i/-eš* (*číst*, *psát*), *-nu/-neš* (*-nout* verbs, *začít*: *začnu*), *-ju/-ješ* (*pít*: *piju*, also *-iji*); *mít*: *mám*, *máš*.
- **Meaning and use:** the 1sg and 3pl forms predict the rest; *-ovat* verbs are the large productive class. *-uju* and *-uji* both standard, *-uju* the spoken norm [I].
- **Typical errors:** en, zh-Hans: one form for all persons; all: *-ovat* conjugated as *-ovám*.
- **Teach and test:** verbs carded with infinitive, 1sg, 3pl; ending tiles. Mastery: correct ending across the six types in 20 items (typed endings count as the productive use).

#### `negation-ne-and-double` · A1 · grammar
- **Form:** *ne-* written together with the verb (*nemám*); negative concord with *nikdo*, *nic*, *nikde*, *nikdy*, *žádný*.
- **Meaning and use:** every negative word plus *ne-* on the verb; never a single negative.
- **Typical errors:** en, zh-Hans, hi: dropping *ne-* when *nic* is present; all: writing *ne* apart; es, pt-BR, fr: close transfer.
- **Teach and test:** contrast with English single negation; production with two negatives. Mastery: concord in 5 of 5 items, written together.

#### `yes-no-questions` · A1 · grammar
- **Form:** statement order with rising melody, or verb first; answers *ano*, *jo*, *ne*; tags *ne?* and *viď?* (*viďte* to *vy*).
- **Meaning and use:** no question particle in the standard (*zda*, *jestli* only in indirect questions); *jo* is the everyday yes, *ano* neutral and formal.
- **Typical errors:** en: an invented question word at the start; zh-Hans: a final particle added; all: answering *ano* in casual chat (fine, but stiff) or *jo* to an official.
- **Teach and test:** listening for the rise; tag-question choice by register. Mastery: correct yes/no question in 4 of 5 speaking prompts; *jo*/*ano* matched to register.

#### `question-words` · A1 · grammar
- **Form:** *co*, *kdo*, *kde*, *kam*, *odkud*, *kdy*, *jak*, *kolik*, *proč*, *který*, *jaký*, *čí*.
- **Meaning and use:** *kde* (where at) against *kam* (where to) and *odkud* (from where) mirrors the case split of location and direction.
- **Typical errors:** all: *kde* for *kam*; en: *jaký* and *který* confused.
- **Teach and test:** *kde/kam/odkud* contrast with pictures; recall. Mastery: correct word in 9 of 10 gap items, including the three-way location set.

#### `nominative-plural` · A1 · grammar
- **Form:** *-y*, *-i* (masculine animate, with alternations), *-ové* (one-syllable animates and names, *synové* type), *-é* (*učitel* and *-an* types: *učitelé*, *občané*), *-e*/*-ě*, *-a* (neuter); irregular *lidé* (spoken *lidi*) and *děti*.
- **Meaning and use:** plural subjects; masculine animate *-i* triggers stem changes (`consonant-and-vowel-alternations`, A2).
- **Typical errors:** en, es, fr, pt-BR: *-s*; all: *-y* on animate masculines; all: *-i* overgeneralised where *-ové* or *-é* is due.
- **Teach and test:** recognition first; recall for frequent A1 nouns; animate set (with *-ové*, *-é* and alternating forms such as *kluci*) taught as words. The *-i*/*-y* ending is graded here (map grading notes). Mastery at A1 is limited to forms without a stem alternation plus the taught animate list; alternating forms on unseen nouns wait for `consonant-and-vowel-alternations` (review B8).

#### `accusative-singular` · A1 · grammar
- **Form:** feminine *-a* → *-u*; soft feminine *-e* → *-i* (*ulice* type); consonant-final feminines (*-ost*, *-eň* types) unchanged; masculine animate *-a* (soft *-e*); inanimate and neuter unchanged.
- **Meaning and use:** direct objects after *mít*, *chtít*, *potřebovat*, *vidět* and in shopping and ordering.
- **Typical errors:** en, zh-Hans: nominative everywhere; all: *-a* on inanimate masculines; all: soft feminine *-e* left unchanged or given *-u*.
- **Teach and test:** ending tiles on the learner's own wants; animate/inanimate sort. Mastery: 85% correct object forms across genders in 20 items.

#### `adjective-agreement-basic` · A1 · grammar
- **Form:** hard *-ý*, *-á*, *-é*; soft *-í* for all genders; object forms *-ého* (animate), *-ou*.
- **Meaning and use:** adjectives agree in gender, number, case and animacy; soft adjectives look the same across genders.
- **Typical errors:** en, zh-Hans: no agreement; all: *-ou* on masculine objects; Common Czech *-ej* produced in formal writing.
- **Teach and test:** colour-matched noun and adjective tiles; spoken *-ej* heard but written *-ý*. Mastery: 85% agreement in nominative and accusative.

#### `possessives-muj-tvuj` · A1 · grammar
- **Form:** *můj*, *má/moje*, *mé/moje*; *tvůj*; invariable *jeho*, *jejich*; *její* (soft adjective); *náš*, *váš*.
- **Meaning and use:** agree with the thing owned, not the owner; *moje* is the everyday form for feminine and neuter [I].
- **Typical errors:** fr, es: agreement with the owner; en: *jeho* for "her"; all: inflecting *jeho*.
- **Teach and test:** owner-object picture items; recall. Mastery: correct possessive in 9 of 10 items, *jeho*/*její* never confused.

#### `demonstratives-ten-ta-to` · A1 · grammar
- **Form:** *ten*, *ta*, *to*; *tenhle*, *tahle*, *tohle* (near); *tamten* (far); *to* as the pointing subject.
- **Meaning and use:** pointing and, in speech, a near-article; *to* introduces anything regardless of gender.
- **Typical errors:** all: *ten* agreeing with the predicate noun after *to*; en: overuse as "the".
- **Teach and test:** pointing tasks with gendered objects; the *to* frame as a fixed label. Mastery: correct form in 9 of 10 items.

#### `locative-basic` · A1 · grammar
- **Form:** *v*/*ve* and *na* with the locative endings *-e*/*-ě*, *-u*, *-i*, learnt in the chunks the map lists.
- **Meaning and use:** where something is; which places take *na* (post office, station, events, islands) is lexical.
- **Typical errors:** all: *v* for every place; en: no case change; all: *ve* before clusters forgotten.
- **Teach and test:** chunk cards for the learner's own city, work and errands; the full locative waits for `locative-case-full`. Mastery: 10 frequent place chunks in recall.

#### `motion-to-places` · A1 · grammar
- **Form:** *do* with the genitive, *na* with the accusative, *k* with the dative, as chunks.
- **Meaning and use:** direction mirrors location: places with *v* take *do*, places with *na* take *na*, people take *k*.
- **Typical errors:** all: locative after *na* for direction; en: *do* for people.
- **Teach and test:** paired *kde*/*kam* chunk drills; picture of a trip. Mastery: correct direction chunk for 8 of 10 places learnt in `locative-basic`.

#### `genitive-after-quantities` · A1 · grammar
- **Form:** genitive plural after *kolik*, *hodně*, *málo*, *pět* and up, in chunks; *-ů*, *-0*, *-í* endings by gender.
- **Meaning and use:** prices, counts, ages from five upward; shopping amounts.
- **Typical errors:** all: nominative plural after five; en: no change at all.
- **Teach and test:** shopping-list chunks; the paradigm logic is postponed to `numerals-and-case`. Mastery: correct form in 8 of 10 price and count items.

#### `instrumental-s` · A1 · grammar
- **Form:** *s*/*se* with instrumental *-em*, *-ou*; pronouns *mnou*, *tebou*.
- **Meaning and use:** company and accompaniment, food with something; *se* before *s*/*z* clusters and *mnou*.
- **Typical errors:** all: nominative after *s*; en: *s* for instrument (that is the bare instrumental, A2).
- **Teach and test:** "with whom" chunk cards; listen for *se*. Mastery: 5 frequent chunks in recall.

#### `vocative` · A1 · grammar
- **Form:** masculine *-e* (with alternation), *-u* (after velars), *-i* (soft); feminine *-a* → *-o*; female surnames in *-ová* unchanged.
- **Meaning and use:** every direct address, including strangers with *pane* and a surname; omitting it sounds abrupt.
- **Typical errors:** en, fr, es, zh-Hans, pt-BR: nominative in address; all: vocative on female surnames.
- **Teach and test:** address the learner's contacts by name; listening for the vocative. Mastery at A1: correct vocative for 8 of 10 names and titles drawn from forms without a stem alternation (*-o*, *-u*, *-i*, *-e* after a hard consonant) plus a taught list of frequent alternating names (*Petře* type); alternation on unseen names waits for `consonant-and-vowel-alternations` (review B8).

#### `modal-verbs` · A1 · grammar
- **Form:** *chtít* (*chci*), *moct* (*můžu*, and the more formal *mohu*; both standard), *muset*, *mít* for should, *smět*; infinitive in *-t*.
- **Meaning and use:** want, can, must, should, may; *nemuset* means "not have to", *nesmět* "must not".
- **Typical errors:** en: *nemuset* for "must not"; all: *mohu* in casual speech (formal, accepted).
- **Teach and test:** contrast card *nemuset*/*nesmět*; production with infinitive. Mastery: correct modal and negation in 8 of 10 items.

#### `mit-rad-and-libit-se` · A1 · grammar
- **Form:** *mít rád* (*rád*, *ráda*, *rádi* agreeing with the subject); *líbit se* with dative *mi*; *chutnat* with dative.
- **Meaning and use:** *mít rád* for people and things you like; *rád* plus a verb for liking to do; *líbit se* for looks and impressions; *chutnat* for taste.
- **Typical errors:** es, pt-BR, fr: using *líbit se* everywhere (calque of *gustar*/*plaire*); en: *rád* not agreeing.
- **Teach and test:** three-way contrast with pictures; agreement of *rád*. Mastery: correct frame in 8 of 10 items.

#### `reflexive-se-si` · A1 · grammar
- **Form:** *se* (accusative) and *si* (dative) with reflexive verbs; lexically fixed (*jmenovat se*, *dát si*).
- **Meaning and use:** inherent reflexives, self-benefit with *si*, and later the reflexive passive.
- **Typical errors:** all: dropping *se*/*si*; en: *se* and *si* confused; all: placing them after the verb (see `clitic-second-position`).
- **Teach and test:** verbs carded with their *se*/*si*. Mastery: correct clitic in 9 of 10 verb items.

#### `clitic-second-position` · A1 · grammar
- **Form:** clitics *jsem*, *jsi*, *se*, *si*, *mi*, *ti*, *ho*, *mu*, *bych* after the first stressed unit.
- **Meaning and use:** fixed position regardless of the verb's place; a first-person past with an initial adverb puts *jsem* second.
- **Typical errors:** en, fr, es: clitic after the verb or at the end; all: splitting the first phrase wrongly.
- **Teach and test:** word-tile ordering with one clitic. Mastery: recognition (choose the correctly ordered line), recall by tile ordering on a later day, and the productive use as a typed past-tense answer whose gap is the second slot after an initial adverb, or correct placement in a Text scene (review B1).

#### `past-tense-l-participle` · A1 · grammar
- **Form:** *-l*, *-la*, *-lo*, *-li* (masculine animate plural) or *-ly* (other plurals) with *jsem*, *jsi*, *jsme*, *jste*; no auxiliary in the 3rd person; 2sg contractions *-s* (*byls*, *ses*, *sis*, standard) recognised at A1 and accepted in production; spoken *sem* and dropped *-l* after consonants recognised.
- **Meaning and use:** the only past tense; gender agrees with the subject.
- **Typical errors:** all: auxiliary in the 3rd person; en, zh-Hans: no gender agreement; all: *jsem* in the wrong slot.
- **Teach and test:** "what I did" posts with own gender; listening to *-l* drop; the *-li*/*-ly* choice taught here as a gender rule (graded here before `i-y-spelling`). Mastery: correct *-l* form and auxiliary in 8 of 10 items, typed.

#### `imperative-basic` · A1 · grammar
- **Form:** high-frequency forms as chunks: *dejte*, *řekněte*, *pojďte*, *počkejte* and their *ty*-forms.
- **Meaning and use:** instructions, service and signs; *-te* for *vy*.
- **Typical errors:** all: *ty*-form to strangers; en: using the infinitive.
- **Teach and test:** recognition in instruction audio; four or five productive chunks; full formation is A2 (`imperative-full-and-at`). Mastery: correct register form for the A1 chunks.

#### `motion-verbs-jit-jet` · A1 · grammar
- **Form:** *jít* (*jdu*), *jet* (*jedu*); future *půjdu*, *pojedu*.
- **Meaning and use:** on foot against by vehicle; Czech insists on the choice.
- **Typical errors:** en, es, fr, pt-BR, zh-Hans: one "go" verb for both; all: *budu jít* for the future.
- **Teach and test:** picture sort foot/vehicle; future forms as words. Mastery: correct verb in 9 of 10 trip items.

#### `conjunctions-a-ale-nebo` · A1 · grammar
- **Form:** *a*, *ale*, *nebo*, *taky* (written *také*), *i*.
- **Meaning and use:** joining words and clauses; no comma before *a* and *nebo* in simple joins, comma before *ale*.
- **Typical errors:** all: comma rules; en: *taky* at clause end only.
- **Teach and test:** sentence joining with tiles. Mastery: correct conjunction and comma in 8 of 10 items.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core people, things and daily-life nouns; ~300 lemmas inside the A1 ~1,000 receptive target.
- **Band:** lemma ranks 1–1,000 of the primary list (§4), pinned hand items first.
- **Each entry carries:** lemma, gender and animacy, genitive singular (shows the stem alternation and the paradigm), nominative plural if irregular, audio with length marked, Common Czech variant if any.
- **Teach and test:** picture and audio recall; gender in agreement. Mastery: recall plus correct gender.

#### `numbers-time` · A1 · vocabulary
- **Scope:** ~60 lemmas: 0–1,000, *jeden/jedna/jedno*, *dva/dvě*, crowns, the 24-hour clock, *v*/*ve* + hour (standard).
- **Band:** all numerals pinned; frequency not used.
- **Each entry carries:** gendered forms for 1 and 2, the case after the number (`genitive-after-quantities`), audio.
- **Teach and test:** dictation of prices and times; listening at natural speed. Mastery: 9 of 10 prices and times understood and produced.

#### `family-vocab` · A1 · vocabulary
- **Scope:** ~30 lemmas: parents, siblings, children, grandparents, partner, with the affectionate *-ka* forms used in families.
- **Band:** most in ranks 1–2,000; affectionate forms pinned.
- **Each entry carries:** gender, vocative (families address each other), possessive frame.
- **Teach and test:** the learner's own family tree. Mastery: recall and correct vocative.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** ~80 lemmas on menus and shopping lists, including national dishes and *pivo* culture.
- **Band:** ranks 1–3,000; menu items pinned by can-do.
- **Each entry carries:** gender, accusative singular (ordering), countable or mass.
- **Teach and test:** ordering simulations. Mastery: recall in the accusative.

#### `home-vocab` · A1 · vocabulary
- **Scope:** ~50 lemmas: rooms, furniture, household objects.
- **Band:** ranks 1–3,000.
- **Each entry carries:** gender, locative chunk (*v* or *na*), plural if irregular.
- **Teach and test:** "where is it" items. Mastery: recall with the right preposition.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** ~12 colour adjectives.
- **Band:** pinned.
- **Each entry carries:** hard/soft type, three gender forms.
- **Teach and test:** agreement with gendered nouns. Mastery: agreeing colour in 9 of 10.

#### `body-vocab` · A1 · vocabulary
- **Scope:** ~35 lemmas, with the irregular plurals the map names (eyes, ears, hands) and the old dual oblique forms of the regular plural *nohy*.
- **Band:** ranks 1–3,000.
- **Each entry carries:** gender, irregular plural flag (old dual), locative for pain items later.
- **Teach and test:** picture labelling. Mastery: recall including the irregular plurals.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** ~35 lemmas, sizes, colours; plural-only nouns flagged.
- **Band:** ranks 1–4,000.
- **Each entry carries:** gender, plural-only flag (*kalhoty*), accusative.
- **Teach and test:** shopping role-play. Mastery: recall in the accusative.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** ~25 lemmas and the subjectless verbs (*prší*, *sněží*).
- **Band:** ranks 1–4,000.
- **Each entry carries:** subjectless flag, the *je* + adverb frame.
- **Teach and test:** forecast listening. Mastery: understanding a forecast; one-line description.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** ~50 lemmas from signs and maps.
- **Band:** ranks 1–3,000; sign words pinned.
- **Each entry carries:** gender, *v* or *na* flag, locative and direction chunks.
- **Teach and test:** sign reading; "where are you going". Mastery: recall with the right preposition.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** ~20 items: *vlevo*, *vpravo*, *rovně*, *naproti*, *vedle*, *za*, *před*.
- **Band:** pinned.
- **Each entry carries:** adverb or preposition flag, the case a preposition takes.
- **Teach and test:** map-following listening. Mastery: follow a 3-step route.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** ~40 job titles, masculine and feminine *-ka*/*-ice* pairs.
- **Band:** ranks 1–5,000; the learner's own job pinned.
- **Each entry carries:** both gender forms, the instrumental for "I work as" frames later.
- **Teach and test:** the learner's own job first. Mastery: own job and five others with the right gender form.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** ~25 lemmas: days, Czech month names (*leden* … *prosinec*), seasons; the date chunk for a birthday and today (ordinal with the genitive month), full dates in `numerals-ordinal-and-dates` (A2).
- **Band:** pinned.
- **Each entry carries:** lower-case spelling, the *v*/*ve* + accusative frame for days, the *v* + locative for months.
- **Teach and test:** calendar items; the Slavic month names drilled against Latin ones. Mastery: all twelve months in recall.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** ~80 adjectives.
- **Band:** ranks 1–2,000.
- **Each entry carries:** hard/soft type, Common Czech *-ej* variant for listening, antonym.
- **Teach and test:** antonym pairs; agreement. Mastery: recall and agreement.

#### `common-verbs` · A1 · vocabulary
- **Scope:** ~120 verbs.
- **Band:** ranks 1–1,500.
- **Each entry carries:** conjugation type, 1sg and 3pl, aspect partner linked (`verbal-aspect-pairs`), *se*/*si*, case or preposition governed.
- **Teach and test:** present forms first; partner shown greyed until A2. Mastery: recall and correct person ending.

#### `vowel-length` · A1 · pronunciation
- **Contrast:** five short against five long vowels (*a/á*, *e/é*, *i,y/í,ý*, *o/ó*, *u/ú,ů*); length independent of stress. Reading aid: length colour on cards, off after B1 (S3).
- **Scoring:** transcript-only today (length shows in the written word); duration ratio when phoneme scoring arrives.
- **Minimal-pair families:** short/long in stems and in case endings (by label: *-a/-á*, *-e/-é*, *-i/-í*).
- **Teach and test:** length highlighted on cards to B1; discrimination before production. Mastery: 90% discrimination on pairs.

#### `letter-sound-correspondence` · A1 · pronunciation
- **Contrast:** *c* /ts/, *ch* /x/ against *h* /ɦ/, *ě* after *b, p, v, f* /je/ and after *m* /ɲe/, *i* = *y*, *ů* = *ú*.
- **Scoring:** transcript-only today; *ch*/*h* later by phoneme.
- **Minimal-pair families:** *ch*/*h*, *c*/*č*, *s*/*š*, *z*/*ž*.
- **Teach and test:** letter-to-sound cards; read-aloud single words. Mastery: 95% correct reading of single A1 words.

#### `palatal-consonants` · A1 · pronunciation
- **Contrast:** *ď*, *ť*, *ň* against *d*, *t*, *n*; written *di*, *ti*, *ni*, *dě*, *tě*, *ně* are soft; *mě* said as *mně*. Reading aid: soft-syllable hint, off after B1 (S3).
- **Scoring:** feedback with care (§3); not a gate.
- **Minimal-pair families:** *di/dy*, *ti/ty*, *ni/ny*.
- **Teach and test:** reading rule first, then listening; *dy*/*di* spelling explained. Mastery: correct reading of soft syllables in 9 of 10 words.

#### `r-hacek` · A1 · pronunciation
- **Contrast:** *ř* against *r* and *ž*; voiced and voiceless variants by neighbour.
- **Scoring:** feedback only, never scored for progress (map placement).
- **Minimal-pair families:** *ř/r*, *ř/ž* by label.
- **Teach and test:** weekly short practice; an approximation is accepted. Mastery: none counted *(judgement)*.

#### `syllabic-r-and-l` · A1 · pronunciation
- **Contrast:** *r*, *l* as syllable nuclei without an inserted vowel.
- **Scoring:** transcript-only today; vowel insertion later detectable.
- **Minimal-pair families:** none; syllable-count items.
- **Teach and test:** syllable clapping; place names. Mastery: correct syllable count read aloud in 8 of 10 words.

#### `first-syllable-stress` · A1 · pronunciation
- **Contrast:** fixed initial stress; a one-syllable preposition normally carries the stress of the following word (*do Prahy* type), though the noun may keep it with long or emphasised words; both accepted. Reading aid: stress dot, off after A2 (S3).
- **Scoring:** feedback; not tied to length.
- **Minimal-pair families:** none; stress placement in loans and names.
- **Teach and test:** contrast with the learner's own stress; long vowels heard unstressed. Mastery: no stress on long vowels in read-aloud items.

#### `voicing-assimilation` · A1 · pronunciation
- **Contrast:** final devoicing and regressive assimilation inside words.
- **Scoring:** transcript-only today; listening items.
- **Minimal-pair families:** final *d/t*, *z/s*, *h/ch* neutralised.
- **Teach and test:** "spelt X, said Y" cards; dictation. Mastery: correct spelling of devoiced finals in 8 of 10 dictation items.

#### `common-czech-sound-changes` · A1 · pronunciation
- **Contrast:** *ej* for *ý* in endings and stems (*bejt*, *mlejn* type), *ý*/*í* for *é*, prothetic *v-* before *o-*, recognised.
- **Scoring:** listening only; Common Czech produced is accepted, never marked wrong.
- **Minimal-pair families:** standard/Common doublets by label (*-ý/-ej*).
- **Teach and test:** tap shows the standard form beside the Common one in A1 clips. Mastery: recognition in 8 of 10 listening items.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names, *s háčkem*, *s čárkou*, *s kroužkem*, *tvrdé y*, *měkké i*, *zavináč* (@), *tečka*.
- **Scoring:** transcript match on dictated names and emails.
- **Minimal-pair families:** *tvrdé*/*měkké* i.
- **Teach and test:** spell own name and email. Mastery: one email address spelt and one taken down correctly.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise in yes/no questions, fall in question-word questions.
- **Scoring:** feedback only (pitch tracking later).
- **Minimal-pair families:** statement against question with the same words.
- **Teach and test:** listening discrimination first. Mastery: 9 of 10 discrimination items.

#### `typing-czech-diacritics` · A1 · pronunciation
- **Contrast:** typing *háček* (č, ř, š, ž, ě, ď, ť, ň), *čárka* (á, é, í, ó, ú, ý) and *kroužek* (ů); phone long-press, the Czech keyboard layout's top row.
- **Scoring:** formal tasks require diacritics; informal chat without them accepted with a note when restoration is unambiguous (map, "Proving content").
- **Minimal-pair families:** words told apart only by a diacritic (by label: *byt/být* type).
- **Teach and test:** one setup card at onboarding; a typing check in the first writing task. Proof is typed-only on both paths (never Say it): recognition by choosing the correctly accented word, recall and use by typing 10 single words with diacritics, on two days. Excluded from level-up as pronunciation (D8) *(judgement; category as `pl`; open cross-language item, §5)*.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings, forms read aloud, classes, work.
- **Frame by label:** *jmenuju se*, *jsem z* + genitive, *bydlím v* + locative, the job, age with *je mi* + number + *rok* / *roky* / *let* by the numeral rule (1 / 2–4 / 5 and up, as `genitive-after-quantities` and `nominative-plural`).
- **Register boundary:** *ty* frames with peers, *vy* with strangers; the question back in matching form.
- **Mastery:** a 5-item self-introduction and the same questions asked, in both registers.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** small talk, food, hobbies.
- **Frame by label:** *mít rád*, *rád* + verb, *líbit se* + dative, *nemám rád*.
- **Register boundary:** neutral everywhere.
- **Mastery:** three likes and two dislikes with the correct frame.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** shop, café, pub, ticket machine.
- **Frame by label:** the conditional chunk *chtěl/chtěla bych*, *dám si* + accusative, *prosím*, price question with *kolik*.
- **Register boundary:** *vy* with staff; *prosím* as please, here you are and pardon.
- **Mastery:** complete an order and payment in a simulation with the right accusative.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short posts, reactions, form fields.
- **Frame by label:** past *-l* forms, *líbí se mi*, form labels (*jméno*, *příjmení*).
- **Register boundary:** informal online; form fields standard.
- **Mastery (A1 formats):** a guided post template with three slots (what, where, liked it) filled with typed single words or tiles, and a correctly filled form.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price, place from a notice or person.
- **Frame by label:** numbers, *v* + locative, *v* + hour.
- **Register boundary:** neutral.
- **Mastery:** 4 of 5 relay items correct.

#### `greetings-politeness` · A1 · register
- **Situation:** entering shops, meeting, leaving, thanking, apologising.
- **Frame by label:** *dobrý den* (to anyone with *vy*, at any daytime), *ahoj* and *čau* (with *ty*), *na shledanou*/*nashle*, *děkuju*/*díky*, *prosím*, *promiňte*/*promiň*.
- **Register boundary:** *ahoj* to a shop assistant you do not know is a T/V error; greeting on entering small shops is expected [I].
- **Mastery:** greeting chosen correctly for 9 of 10 pictured situations.

#### `tykani-vs-vykani` · A1 · register
- **Situation:** every interaction.
- **Frame by label:** *vy* + plural verb; for one person the *-l* form and the adjective stay singular (*byl jste*, *jste unavený*); *ty* + 2sg; *tykat si* offered by the older or senior person.
- **Register boundary:** switching to *ty* uninvited is rude; staying with *vy* after the offer is cold.
- **Typical errors:** all: plural *-li* with polite *vy* to one person; es, pt-BR: 3sg verb for polite address.
- **Mastery:** correct *ty*/*vy* verb form in 9 of 10 items; the mixed agreement (*byl jste*) is recognised here and produced in `titles-and-address` (A2), after the past tense and adjective agreement (review B8).

#### `spisovna-and-obecna-cestina` · A1 · register
- **Situation:** every clip outside news; every written form.
- **Frame by label:** the two layers named, their main markers (*-ej*, *-ý* for *-é*, *v-*), writing in the standard; the A1–A2 particles *no*, *tak*, *hele*, *teda* recognised on tap cards (G27; production from `discourse-particles`).
- **Register boundary:** standard for writing and formal speech; Common Czech for casual speech in Bohemia; Moravia differs (map rule 5).
- **Mastery:** recognition: identify which layer a short clip uses in 4 of 5 items.

### A2

#### `verbal-aspect-pairs` · A2 · grammar
- **Form:** pairs by prefix (*psát/napsat*), by suffix (*dávat/dát*, *kupovat/koupit*) or suppletive (*brát/vzít*).
- **Meaning and use:** imperfective for process, repetition and description; perfective for one completed whole; the perfective present is future.
- **Typical errors:** en: imperfective for every past event; es, pt-BR, fr: preterite mapped mechanically onto perfective; zh-Hans: aspect from particles, not stems; all: perfective present used as present.
- **Teach and test:** pairs carded together; timeline items (process against result); choice tiles. Mastery: correct aspect in 8 of 10 context items across past and future.

#### `future-tense` · A2 · grammar
- **Form:** *budu*, *budeš* … + imperfective infinitive; perfective present as future; *půjdu*, *pojedu* for motion.
- **Meaning and use:** plans and predictions; *budu* never with a perfective.
- **Typical errors:** all: *budu* + perfective; en: present for future without aspect cue.
- **Teach and test:** contrast card (process against single result in the future). Mastery: correct future form in 8 of 10 items.

#### `genitive-case` · A2 · grammar
- **Form:** singular *-a*/*-u* (masculine, lexical), *-y*/*-e*/*-ě* (feminine), *-a*/*-e*/*-í* (neuter); after *do*, *z*, *od*, *u*, *bez*, *vedle*, *kromě*.
- **Meaning and use:** origin, possession, absence, the citation of many prepositions; masculine inanimate *-a* or *-u* is lexical.
- **Typical errors:** all: *-u* versus *-a* on inanimate masculines; en: possessive *'s* calque in place of the postposed genitive.
- **Teach and test:** genitive given on every masculine noun card; preposition-case tiles. Mastery: 80% correct genitive forms in 20 items.

#### `dative-case` · A2 · grammar
- **Form:** masculine *-ovi*/*-u*, feminine *-e*/*-ě*/*-i*, neuter *-u*/*-i*; after *k*, *proti*, *kvůli*, *díky*; with *dát*, *říct*, *pomoct*, *zavolat*.
- **Meaning and use:** recipient, beneficiary, experiencer (`dative-experiencer`), direction towards people.
- **Typical errors:** en, fr: preposition calques (*pro* for the recipient); all: *-ovi* on inanimates.
- **Teach and test:** giving and telling scenes; recall. Mastery: typed fill-blank on unseen nouns, 16 of 20, at least 5 typed on a later day than first recognition, plus one Text-scene line with a dative person.

#### `locative-case-full` · A2 · grammar
- **Form:** *-e*/*-ě* (with stem alternation), *-u*, *-i*; masculine animate *-ovi*; after *v*, *na*, *o*, *po*, *při*.
- **Meaning and use:** location, "about" with *o*, "after/along" with *po*.
- **Typical errors:** all: wrong choice of *-e*/*-u* on masculine and neuter (largely lexical); all: missing alternation (*-ha* → *-ze*).
- **Teach and test:** locative listed on noun cards where unpredictable; `consonant-and-vowel-alternations` alongside. Mastery: typed fill-blank after *v*, *na*, *o*, *po* on unseen nouns, 16 of 20, recall on a later day than recognition, plus one Text-scene line placing something.

#### `instrumental-case-full` · A2 · grammar
- **Form:** *-em*, *-ou*, *-í*; after *s*, *před*, *za*, *nad*, *pod*, *mezi*; bare instrumental for means and roles.
- **Meaning and use:** company, position, means of transport, being or becoming something.
- **Typical errors:** all: *s* for the instrument (bare instrumental needed); all: nominative after *stát se* (the instrumental is required there). *být* + nominative is the neutral form for jobs and identity; *být* + instrumental is formal or marks a role or function, and both are accepted.
- **Teach and test:** transport and position pictures. Mastery: typed fill-blank on unseen nouns after *s*, *před*, *za*, *nad*, *pod*, *mezi* and for means, 16 of 20, on two days, plus one typed *stát se* item.

#### `pronoun-case-forms` · A2 · grammar
- **Form:** clitic and full forms (*mi/mně*, *ti/tobě*, *ho/jeho*, *mu/jemu*); *n-* after prepositions (*něj*, *ní*, *nim*).
- **Meaning and use:** clitic for neutral, full form for emphasis or after prepositions.
- **Typical errors:** all: clitic after a preposition; all: missing *n-*; en: full form everywhere (emphatic).
- **Teach and test:** paradigm grid filled over weeks; placement tiles with `clitic-second-position`. Mastery: 85% correct form in 20 items.

#### `plural-cases-basic` · A2 · grammar
- **Form:** frequent plural accusative and locative chunks; spoken instrumental *-ma* (standard *-mi*/*-y*) recognised.
- **Meaning and use:** plurals in shopping, places and company before full paradigms (B1).
- **Typical errors:** all: nominative plural after prepositions; all: producing *-ma* in formal writing.
- **Teach and test:** chunk cards; *-ma* tap note. Mastery: 10 frequent plural chunks in recall.

#### `adjective-declension-singular` · A2 · grammar
- **Form:** hard *-ého*, *-ému*, *-ém*, *-ým*, *-é*, *-ou*; soft *-ího*, *-ímu*, *-ím*, *-í*.
- **Meaning and use:** agreement in every singular case; soft endings are fewer and repeat.
- **Typical errors:** all: hard endings on soft adjectives; Common Czech *-ým* for *-ém* in writing.
- **Teach and test:** grid by case with colour; adjective plus noun tiles. Mastery: 80% correct in 20 items.

#### `common-czech-endings` · A2 · grammar
- **Form:** *-ej* (for *-ý*), *-ý* (for *-é*), plural *-ý* for all genders, instrumental plural *-ma*, *-ejch*/*-ejm* adjective plurals, 3pl *-aj*/*-ej* for *-ají*/*-ejí*.
- **Meaning and use:** everyday Bohemian speech and chat; accepted in informal tasks, flagged in formal ones from B1.
- **Typical errors:** all: mixing layers inside a formal email; learners overgeneralising *-ej* to soft adjectives.
- **Teach and test:** paired tap cards standard/Common; choose-the-register items. Mastery: recognition of the markers, recall by typing the Common form when the item asks how a friend would say it, and the productive use as a Common Czech ending in an informal Text scene (map rule 2: produced from A2; standard forms are still accepted in every informal task, so only these items prove it) (review B3).

#### `motion-verbs-determinate` · A2 · grammar
- **Form:** *jít/chodit*, *jet/jezdit*, *letět/létat*, *nést/nosit*, *vézt/vozit*; the *po-* future of one-way verbs (*půjdu*, *pojedu*, *poletím*, *ponesu*, *povezu*); prefixed perfectives (*přijít*, *odejít*, *vejít*, *dojet*).
- **Meaning and use:** one trip in progress against habitual or round trips; prefixes add direction and make perfectives.
- **Typical errors:** all: *jít* for habits; en: *chodit* for a single trip now.
- **Teach and test:** timeline pictures; prefix wheel. Mastery: correct verb in 8 of 10 items.

#### `comparative-superlative` · A2 · grammar
- **Form:** *-ější*/*-ejší*, *-ší*, *-čí*; *nej-* prefix; irregular *lepší*, *horší*, *větší*, *menší*; *než*; equality *stejně … jako*, *tak … jako*.
- **Meaning and use:** comparing things and people; *než* takes the case of the compared element (the nominative when subjects are compared).
- **Typical errors:** en: *více* + adjective calque; all: *nej-* forgotten; all: *jako* for *než* ("than"); all: nominative after *než* when an object is compared.
- **Teach and test:** comparison items with pictures. Mastery: 8 of 10 correct comparatives including irregulars.

#### `dative-experiencer` · A2 · grammar
- **Form:** dative person + *je* + adverb or noun; reflexive impersonals *chce se*, *daří se*.
- **Meaning and use:** feeling cold, hot, sorry, sick; wanting to; doing well.
- **Typical errors:** en, es, fr, pt-BR: a nominative subject calqued from their own language; all: *je mi* agreement errors.
- **Teach and test:** feelings faces; frame tiles. Mastery: 8 of 10 correct dative frames.

#### `subordinators-basic` · A2 · grammar
- **Form:** *že*, *protože*, *když*, *jestli*, *až*, *aby* (as a chunk); comma before each.
- **Meaning and use:** *když* for when/if-general, *až* for when in the future; *jestli* for if/whether.
- **Typical errors:** all: *když* for future "when" (needs *až*); all: missing comma.
- **Teach and test:** *když/až* contrast card; joining tasks. Mastery: correct subordinator and comma in 8 of 10.

#### `conditional-polite` · A2 · grammar
- **Form:** *-l* form + *bych*, *bys*, *by*, *byste* as units; impersonal *bylo by*.
- **Meaning and use:** polite wants and requests before the full conditional (B1).
- **Typical errors:** all: the *-l* form not agreeing with the speaker's gender (*chtěl*/*chtěla*); en: *bych* placed after the verb or at the end; all: *by* in the wrong slot.
- **Teach and test:** request chunks in service scenes. Mastery: three polite chunks produced in context.

#### `numerals-and-case` · A2 · grammar
- **Form:** 1 agrees; 2–4 + nominative plural; 5+ + genitive plural; with numeral subjects of five and up the verb is neuter singular (*-lo*).
- **Meaning and use:** prices, ages, counts.
- **Typical errors:** all: nominative plural after five; all: plural verb with *pět*.
- **Teach and test:** shopping and age items; verb agreement tiles. Mastery: 8 of 10 correct across the three bands.

#### `time-expressions` · A2 · grammar
- **Form:** *v*/*ve* + accusative (days, hours), *o* + locative (weekend, holidays), *za* + accusative (in time), *před* + instrumental (ago), *od* … *do* + genitive.
- **Meaning and use:** each frame has its case; *za* means "in" (future) and *před* "ago".
- **Typical errors:** en: *v* for every time; all: *za* and *před* swapped.
- **Teach and test:** calendar tasks. Mastery: 8 of 10 frames.

#### `possessive-adjectives` · A2 · grammar
- **Form:** *-ův*, *-ova*, *-ovo* (from masculine nouns), *-in*, *-ina*, *-ino* (from feminine); declined like nouns and adjectives mixed.
- **Meaning and use:** owner named by a single person's name; the genitive is used when the owner is modified.
- **Typical errors:** all: genitive everywhere (accepted, sounds formal); all: *-ův* agreeing with the owner.
- **Teach and test:** recognition first; production with names. Mastery: correct form in 4 of 5 production items.

#### `relative-ktery-and-co` · A2 · grammar
- **Form:** *který* agreeing in gender and number with its noun, case by its role; spoken invariable *co* with a resumptive pronoun.
- **Meaning and use:** written and neutral *který*; *co* in speech, recognised.
- **Typical errors:** en: *co* for things in writing; all: case of *který* taken from the main clause.
- **Teach and test:** sentence-joining tiles; case marking (prerequisite `adjective-declension-singular`, since *který* declines like a hard adjective). Mastery: correct *který* form in 8 of 10, typed.

#### `diminutives` · A2 · grammar
- **Form:** *-ek*, *-ka*, *-ko*; second degree *-íček*, *-ička*, *-ečko*.
- **Meaning and use:** small size, affection, and politeness softening; very frequent in service and family speech.
- **Typical errors:** all: taking every *-ka* noun as a diminutive; en: missing the softening function.
- **Teach and test:** recognition to base word; usage notes. Mastery: base word identified for 8 of 10 diminutives (recognition), and the diminutive typed from 5 known bases in a service or family context (recall and productive use) (review B3).

#### `imperative-full-and-at` · A2 · grammar
- **Form:** from the 3pl present stem: *-0* (after one consonant), *-i* (after clusters), *-ej* (from *-ají*); *-me*, *-te*; *ať* + present for third persons and wishes.
- **Meaning and use:** instructions, suggestions (*pojďme*), third-person commands and wishes with *ať*.
- **Typical errors:** all: imperative from the infinitive stem; en: *ať* omitted; all: perfective in negative commands (see `aspect-in-narrative-and-commands`).
- **Teach and test:** formation rule with 20 frequent verbs; *ať* recognition before production. Mastery: correct imperative of 8 of 10 unseen regular verbs.

#### `adverbs-from-adjectives` · A2 · grammar
- **Form:** *-e*/*-ě* and *-o* adverbs; comparatives in *-eji*/*-ěji*; irregular *líp* (colloquial; formal *lépe*), *víc*/*více* and *dřív*/*dříve* (both standard, the longer more formal), *míň*/*méně*.
- **Meaning and use:** how things are done; predicative weather and feelings with *je* + adverb.
- **Typical errors:** en, fr: adjective for adverb; all: colloquial *líp* in formal writing (*lépe*); *víc* and *dřív* are never errors.
- **Teach and test:** pair cards adjective-adverb. Mastery: 8 of 10 adverbs formed correctly.

#### `consonant-and-vowel-alternations` · A2 · grammar
- **Form:** *k*→*c*, *h*→*z*, *ch*→*š*, *r*→*ř* before *-e*/*-ě*/*-i*; *d, t, n* softening; stem vowel shortening *ů*→*o*, *í*→*e*, *á*→*a*; the fleeting *e* (*pohyblivé e*), lost in oblique cases of *-ek*, *-ec* and similar nouns (*pes*/*psa*, *den*/*dne*, *dárek*/*dárku*) and inserted in the genitive plural of *-ka*, *-la*, *-lo*, *-no* nouns (*sestra*/*sester*, *okno*/*oken*).
- **Meaning and use:** locative and dative singular, nominative plural animate, vocative, every oblique case of fleeting-*e* nouns; why case forms look unlike the dictionary form. The `diminutives` in *-ek* depend on it.
- **Typical errors:** all: endings added without alternation; all: the fleeting *e* kept (*peso* type) or not inserted in the genitive plural; all: failing to find the dictionary form when reading.
- **Teach and test:** alternation table taught with the locative; the genitive singular on every masculine card (`everyday-vocab`) as the hook for the fleeting *e*; reverse lookup items (form → lemma) for both alternations and the fleeting *e*. Mastery: correct alternation in 8 of 10 typed production items.

#### `numerals-ordinal-and-dates` · A2 · grammar
- **Form:** ordinals as adjectives; dates with genitive month (written with a full stop after the day number); *kolikátého*; *oba*/*obě*; collective *dvoje*, *troje* for plural-only nouns (recognised at A2, produced from B1).
- **Meaning and use:** dates, floors, rankings; collectives with *kalhoty*, *dveře* type nouns. Re-levelled from B1 (review A17): dates are needed for forms, appointments and birthdays at A1–A2.
- **Typical errors:** all: cardinal for the date; en: month in the nominative; all: collectives missing.
- **Teach and test:** the A1 chunk in `days-months-seasons` first; dates read, heard and typed. Mastery: 9 of 10 dates, recognition from audio and typed recall on two days.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** ~60 lemmas: shops, quantities, offers, card payment, receipts.
- **Band:** ranks 1,001–3,000; transaction words pinned.
- **Each entry carries:** gender, genitive (quantities), the amount frame.
- **Teach and test:** shopping simulations. Mastery: recall in the right case.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** ~70 lemmas: tickets, passes, apps, platforms, delays, announcements.
- **Band:** ranks 1,001–4,000; announcement words pinned.
- **Each entry carries:** gender, the instrumental for means, direction chunk.
- **Teach and test:** announcement listening. Mastery: key facts from 4 of 5 announcements.

#### `health-vocab` · A2 · vocabulary
- **Scope:** ~50 lemmas: illness, pain, surgery, pharmacy.
- **Band:** ranks 1,001–5,000; emergency words pinned.
- **Each entry carries:** gender, the *bolí mě* frame (accusative experiencer).
- **Teach and test:** doctor role-play. Mastery: describe two symptoms correctly.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** ~40 lemmas (verbs), many reflexive.
- **Band:** ranks 1–3,000.
- **Each entry carries:** *se*/*si*, aspect partner, time frame.
- **Teach and test:** a day described. Mastery: 8 routine verbs with the right clitic.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** ~60 lemmas: sports, hiking, the cottage (*chata*, *chalupa*), going out.
- **Band:** ranks 1,001–5,000.
- **Each entry carries:** gender, the verb it goes with (*hrát* + accusative, *jezdit na* + locative).
- **Teach and test:** hobby talk. Mastery: four hobbies with correct verb frames.

#### `describing-people` · A2 · vocabulary
- **Scope:** ~50 lemmas (adjectives and nouns) for looks and character.
- **Band:** ranks 1,001–4,000.
- **Each entry carries:** hard/soft type, connotation tag.
- **Teach and test:** describe a picture. Mastery: five agreeing descriptors.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** ~40 items, many with a dative person.
- **Band:** ranks 1,001–4,000.
- **Each entry carries:** frame type (nominative, dative experiencer, reflexive).
- **Teach and test:** feeling faces. Mastery: frame correct in 8 of 10.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** ~60 lemmas.
- **Band:** ranks 1,001–5,000.
- **Each entry carries:** gender, animacy (animals are animate masculines), irregular plurals.
- **Teach and test:** picture recall. Mastery: recall with gender.

#### `holidays-and-customs-vocab` · A2 · vocabulary
- **Scope:** ~40 items: Christmas Eve and its customs, Easter, name days (*svátek*, *jmeniny*), state holidays.
- **Band:** placed by can-do, not rank; tagged so they do not distort coverage (§4).
- **Each entry carries:** gender, date, short cultural note.
- **Teach and test:** calendar and greeting-card items. Mastery: recognise and name five holidays; greet correctly for a name day.

#### `vowel-length-contrasts` · A2 · pronunciation
- **Contrast:** length in endings and stems that changes the word or the case.
- **Scoring:** duration ratios when available; transcript today.
- **Minimal-pair families:** *-a/-á* endings, *-e/-é*, stems with *i/í*.
- **Teach and test:** minimal-pair listening then reading. Mastery: 90% discrimination; correct length in read-aloud pairs.

#### `consonant-clusters` · A2 · pronunciation
- **Contrast:** long initial clusters without inserted vowels.
- **Scoring:** transcript today; epenthesis later detectable.
- **Minimal-pair families:** none; cluster ladder (two to four consonants).
- **Teach and test:** build-up drills. Mastery: 8 of 10 cluster words read without an inserted vowel.

#### `glottal-stop-and-linking` · A2 · pronunciation
- **Contrast:** glottal stop before vowel-initial words (Bohemian) against linking (Moravian); both accepted.
- **Scoring:** feedback only.
- **Minimal-pair families:** preposition + vowel-initial word.
- **Teach and test:** listening; no production requirement. Mastery: none counted.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in speech and short writing.
- **Frame by label:** *a*, *ale*, *nebo*, *protože*, *když*, *pak*, *potom*.
- **Register boundary:** neutral.
- **Mastery:** a 5-sentence text with three connectors.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** invitations, accepting, declining, setting time and place.
- **Frame by label:** negative questions (*nechceš?*), the future *půjdeme?*, *bohužel* with a reason.
- **Register boundary:** *ty* with friends, *vy* with colleagues.
- **Mastery:** complete an arrangement with a decline and a counter-offer.

#### `online-transactions` · A2 · phrasing
- **Situation:** booking, ordering, registering online.
- **Frame by label:** form labels, confirmation words, *objednávka*, *rezervace*.
- **Register boundary:** written standard.
- **Mastery:** complete a booking flow and understand its confirmation.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice, message or announcement.
- **Frame by label:** *píše*, *říká* + *že*.
- **Register boundary:** neutral.
- **Mastery:** main point of 4 of 5 notices relayed.

#### `group-task-language` · A2 · phrasing
- **Situation:** small group tasks.
- **Frame by label:** *pojďme*, *můžeme*, *co myslíš/myslíte*, *souhlasím*.
- **Register boundary:** *ty*/*vy* by group.
- **Mastery:** propose, ask opinion and assign one task in a role-play.

#### `telling-what-you-did` · A2 · phrasing
- **Situation:** the weekend, a trip, work.
- **Frame by label:** past *-l* forms, aspect per event, *pak*, *potom*.
- **Register boundary:** neutral.
- **Mastery:** 5 past events with correct aspect in 4.

#### `polite-requests` · A2 · register
- **Situation:** asking strangers, offices, service.
- **Frame by label:** *prosím vás*, the conditional (`conditional-polite`), the conditional of *vadit* with dative *vám*.
- **Register boundary:** the imperative alone is blunt with strangers.
- **Mastery:** 4 of 5 requests in the conditional to strangers.

#### `informal-messages` · A2 · register
- **Situation:** chat with friends.
- **Frame by label:** Common Czech spellings, diacritics often omitted, abbreviations (*jj*, *nn*, *dik*) [I].
- **Register boundary:** never in formal emails.
- **Mastery:** reply to 5 chat messages naturally; formal tasks unaffected.

#### `titles-and-address` · A2 · register
- **Situation:** offices, doctors, universities, letters.
- **Frame by label:** *pane* or *paní* + title in the vocative; academic abbreviations (*Ing.*, *Mgr.*, *MUDr.*, *PhDr.*); *slečna* dated; female surnames in *-ová* (and *-á* from adjectival surnames), and first names and surnames declined in every case on forms and in letters; the *vy* + singular *-l* form and adjective to one person (from `tykani-vs-vykani`).
- **Register boundary:** titles used in address far more than in English-speaking countries; female titles in *-ka*.
- **Mastery:** correct address for 8 of 10 title cards; the mixed agreement typed in 4 of 5 items; a surname given in the right case in 4 of 5 form items.

### B1

#### `conditional-full` · B1 · grammar
- **Form:** *-l* form + *bych*, *bys*, *by*, *bychom* (spoken *bysme*), *byste*, *by*; *byl bych* is the present conditional of *být*; the past conditional, *byl*/*byla bych* + the *-l* form of the main verb, recognised here (produced in `past-conditional-and-concession`).
- **Meaning and use:** hypotheses, wishes, advice (*měl bys*), politeness.
- **Typical errors:** all: *bysme* in formal writing; en: *by* placed by the verb, not in second position; all: the past conditional built without the second *-l* form.
- **Teach and test:** full paradigm with clitic placement; advice and wish prompts. Mastery: 8 of 10 correct forms and placements.

#### `if-clauses-kdyby-jestli` · B1 · grammar
- **Form:** *jestli*/*když* + indicative (real); *kdybych*, *kdybys*, *kdyby*, *kdybychom* (spoken *kdybysme*, same register note as *bysme*), *kdybyste* + *-l* (unreal), main clause in the conditional.
- **Meaning and use:** real against unreal conditions; *kdyby* already contains *by*.
- **Typical errors:** all: *kdyby bych* doubling; en: future after *jestli* missing when the meaning is future.
- **Teach and test:** real/unreal sorting; tile building. Mastery: 8 of 10 correct conditionals.

#### `aby-clauses` · B1 · grammar
- **Form:** *abych*, *abys*, *aby*, *abychom*, *abyste* + *-l* form.
- **Meaning and use:** purpose, wishes and indirect requests after *chtít*, *říct*, *prosit*.
- **Typical errors:** es, pt-BR, fr: indicative or infinitive (subjunctive transfer partly helps); en: infinitive after *chtít* with a different subject.
- **Teach and test:** "want someone to" prompts. Mastery: typed *aby* form with the right person and *-l* form in 8 of 10 fill-blank items, on two days, plus one Text-scene request.

#### `plural-declension-full` · B1 · grammar
- **Form:** all plural cases of nouns and adjectives: *-ů*, *-ům*, *-ech*/*-ích*/*-ách*, *-y*/*-mi*; adjectives *-ých*, *-ým*, *-ými*.
- **Meaning and use:** writing requires them; speech merges many (Common Czech *-ma*, *-ejch*).
- **Typical errors:** all: spoken *-ma* in writing; all: locative plural endings chosen by gender wrongly.
- **Teach and test:** grids, then writing tasks; spoken forms shown beside. Mastery: 80% correct in a 20-item written set.

#### `reflexive-passive-and-byt` · B1 · grammar
- **Form:** *se* + 3rd person; *být* + passive participle agreeing with the subject.
- **Meaning and use:** reflexive passive for general and impersonal statements (signs, recipes); *být* passive in news and formal writing.
- **Typical errors:** en: *být* passive overused in speech; all: agreement of the participle.
- **Teach and test:** sign and recipe reading; transform tasks. Mastery: 8 of 10 correct.

#### `passive-participles` · B1 · grammar
- **Form:** *-n*/*-en*/*-t* long (*-ný*, *-tý*) and short (*-n*, *-na*, *-no*) forms.
- **Meaning and use:** short forms on notices and in the *být* passive; long forms as adjectives.
- **Typical errors:** all: long form after *být* in formal writing (short is standard there [I]).
- **Teach and test:** sign reading; formation from frequent verbs. Mastery: recognition 9 of 10; production 7 of 10.

#### `aspect-in-narrative-and-commands` · B1 · grammar
- **Form:** perfective for sequence events, imperfective for background; imperfective in negative commands; perfective in positive one-off commands.
- **Meaning and use:** narrative grounding and politeness of commands.
- **Typical errors:** all: perfective negative imperative (sounds like a warning); en: imperfective for every narrative event.
- **Teach and test:** story timeline tasks; command pairs. Mastery: correct aspect in 8 of 10 narrative and command items.

#### `prefixed-verbs-meaning` · B1 · grammar
- **Form:** prefixes *na-*, *po-*, *pře-*, *při-*, *vy-*, *za-*, *od-*, *do-*, *roz-*, *s-*/*z-*, *u-*, *v-*, *pod-*.
- **Meaning and use:** prefixes both perfectivise and add meaning; secondary imperfectives in *-ovat*/*-ávat*.
- **Typical errors:** all: assuming every prefix is "empty".
- **Teach and test:** prefix wheels with one root at a time. Mastery: meaning of 8 of 10 new prefixed verbs inferred (recognition), and the right prefixed verb typed for a described action in 4 of 5 items (recall and productive use) (review B3).

#### `indefinite-and-negative-pronouns` · B1 · grammar
- **Form:** *ně-* series, *-koli*/*-koliv* series, *ni-* series; the bookish *-si* series (*kdosi*, *cosi*, *jakýsi*) recognised in writing; spoken Common Czech *nějakej* for *nějaký*; *leda-* (*ledaco*, *ledakdo*) recognised.
- **Meaning and use:** someone, anyone at all, no one; *-koli* for free choice.
- **Typical errors:** en: *ně-* for "anyone" in negatives (needs *ni-*); all: *-koli* overused.
- **Teach and test:** grid of series; context choice. Mastery: choice items for recognition, then the right pronoun typed in 8 of 10 negative and free-choice contexts on a later day.

#### `indirect-speech-and-questions` · B1 · grammar
- **Form:** *že* + original tense; *jestli* (speech) and *zda*/*zdali* (writing) for yes/no; question word for others.
- **Meaning and use:** no backshift; person shifts only.
- **Typical errors:** en, fr, es, pt-BR: backshifting tense; all: *že* plus a question word.
- **Teach and test:** report tasks. Mastery: 8 of 10 without backshift.

#### `verbal-nouns-ni` · B1 · grammar
- **Form:** *-ní*/*-tí* from the passive stem; neuter soft declension.
- **Meaning and use:** activities, processes, signs and forms.
- **Typical errors:** all: formation from the infinitive stem; all: hard endings.
- **Teach and test:** formation from 20 verbs; notice reading. Mastery: 8 of 10 formed.

#### `connector-adverbs` · B1 · grammar
- **Form:** *proto*, *tedy*, *totiž*, *přesto*, *však*, *sice … ale*.
- **Meaning and use:** cohesion; *totiž* and *však* are second-position.
- **Typical errors:** all: *totiž* placed first; en: *však* as clause-initial "but".
- **Teach and test:** paragraph joining. Mastery: 4 connectors used correctly in a 100-word text.

#### `word-order-and-emphasis` · B1 · grammar
- **Form:** theme first, rheme last; clitics second; marked orders for contrast.
- **Meaning and use:** new information at the end; fronting for contrast.
- **Typical errors:** en: SVO kept regardless of information; all: clitics moved with the verb.
- **Teach and test:** answer-to-question ordering tasks. Mastery: 8 of 10 natural orders.

#### `reflexive-svuj` · B1 · grammar
- **Form:** *svůj*, *svá*/*svoje*, *své*/*svoje*, declined like *můj*.
- **Meaning and use:** refers back to the subject; *jeho*/*její* then means someone else.
- **Typical errors:** all learners: *můj* for the subject's own in 3rd-person clauses; en: *jeho* ambiguity missed.
- **Teach and test:** picture pairs (own against other's). Mastery: picture choice for recognition, then *svůj* or *jeho*/*její* typed in 8 of 10 third-person items on a later day.

#### `verb-government` · B1 · grammar
- **Form:** verb + case or preposition as one unit: *čekat na* + acc., *bát se* + gen., *zeptat se* + gen., *věřit* + dat., *starat se o* + acc.
- **Meaning and use:** lexical; cannot be guessed from English.
- **Typical errors:** en, fr, es: calqued prepositions.
- **Teach and test:** verb cards carry their government. Mastery: the preposition and case typed after 16 of 20 verbs, on two days, plus one Text-scene use.

#### `relative-jenz-recognition` · B1 · grammar
- **Form:** *jenž*, *jež*, *jehož*, *jemuž*, *nějž* and others.
- **Meaning and use:** formal relative in writing and news; recognition only.
- **Typical errors:** reading *jež* as a conjunction.
- **Teach and test:** reading items only; recognition-only. Mastery: antecedent identified in 8 of 10 reading items.

#### `i-y-spelling` · B1 · grammar
- **Form:** hard consonants + *y*, soft + *i*, ambiguous (*b, f, l, m, p, s, v, z*) by listed words; *-i*/*-y* in plural and past agreement.
- **Meaning and use:** spelling only (same sound); marked hard by natives.
- **Typical errors:** all: past-tense *-li*/*-ly* agreement; listed words.
- **Before B1 (review B5):** stem *i*/*y* errors are flagged with a note, not marked wrong; the *-i*/*-y* of the past tense and of the nominative plural is graded from A1 with those concepts. From here the listed words and the ambiguous consonants are graded in formal tasks.
- **Teach and test:** rule cards and short dictations. Mastery: 27 of 30 typed words correct in a dictation, on two days.

#### `two-way-prepositions` · B1 · grammar
- **Form:** *na* + locative (where) or accusative (where to); *před*, *za*, *nad*, *pod*, *mezi* + instrumental (where) or accusative (where to); *v* is location-only (direction into a place is *do* + genitive, `motion-to-places`; *v* + accusative only in time and abstract uses). Posture pairs of state and change: *sedět*/*sednout si*, *ležet*/*lehnout si*, *stát*/*stoupnout si*.
- **Meaning and use:** location against motion towards with the same preposition; the state verb takes the location case, the change verb the direction case.
- **Typical errors:** all: instrumental with motion verbs; all: *v* + accusative for "into" (needs *do*); all: *sedět* for "sit down"; en: no case change.
- **Teach and test:** motion/position picture pairs. Mastery: picture choice for recognition, then the case form typed in 8 of 10 location/direction pairs on a later day, plus one posture pair in a Text scene.

#### `time-clauses-nez-dokud` · B1 · grammar
- **Form:** *než*, *dokud*, *dokud ne*, *zatímco*, *jakmile*, *sotva*, *až* + future.
- **Meaning and use:** before, as long as, until, while, as soon as; perfective usual after *než* and *jakmile*.
- **Typical errors:** en: *dokud* without *ne* for "until"; all: *když* for future "as soon as".
- **Teach and test:** timeline items; aspect choice. Mastery: conjunction and aspect typed in 8 of 10 timeline items, on two days.

#### `reflexive-sebe-and-reciprocals` · B1 · grammar
- **Form:** *sebe*/*se*, *sobě*/*si*, *sebou*; reciprocal *se*, *si* with *navzájem*.
- **Meaning and use:** self-reference in all cases; each other.
- **Typical errors:** all: personal pronoun for the subject's self; en: reciprocal *se* misread as reflexive.
- **Teach and test:** pronoun choice items. Mastery: choice items for recognition, then the form of *sebe* typed in 8 of 10 prepositional items on a later day.

#### `causation-nechat-dat` · B1 · grammar
- **Form:** *nechat* (*si*) + infinitive; *dát* (*si*) + infinitive.
- **Meaning and use:** having something done by others; letting something happen.
- **Typical errors:** en: *mít* calque of "have something done"; all: *si* omitted.
- **Teach and test:** service situations (hair, repairs). Mastery: 4 of 5.

#### `impersonal-modal-predicates` · B1 · grammar
- **Form:** *je třeba*, *je potřeba*, *je nutné*, *je možné*, *lze*, *dá se*, *nedá se*.
- **Meaning and use:** general necessity and possibility; *dá se* very frequent in speech, *lze* written.
- **Typical errors:** en: personal subject added; all: *lze* in casual speech.
- **Teach and test:** notice and instruction reading; register choice. Mastery: register choice for recognition, then the frame typed in 8 of 10 items (the dative person where needed), plus one Text-scene use of *dá se*.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** ~120 lemmas: workplaces, schooling, applications, meetings.
- **Band:** ranks 2,001–5,000.
- **Each entry carries:** gender, collocating verbs, formal/informal tag.
- **Teach and test:** CV and meeting tasks. Mastery: 20 sampled lemmas recognised, then typed from a definition or picture prompt in the right form on a later day (16 of 20).

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** ~100 lemmas; many English loans with Czech endings.
- **Band:** ranks 2,001–6,000; pool captions as a check.
- **Each entry carries:** loan flag, gender assigned by Czech ending, Czech-root alternative if any.
- **Teach and test:** app instructions. Mastery: recall and correct inflection of loans.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** ~80 lemmas: renting, panel blocks, bills, repairs.
- **Band:** ranks 2,001–6,000.
- **Each entry carries:** gender, abbreviations from listings (*2+kk*), locative chunk.
- **Teach and test:** listing reading. Mastery: understand a flat listing.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** ~80 lemmas: offices, forms, residence, birth number.
- **Band:** ranks 2,001–8,000; can-do placed.
- **Each entry carries:** gender, formal register tag.
- **Teach and test:** form reading. Mastery: complete a residence-style form.

#### `false-friends` · B1 · vocabulary
- **Scope:** ~40 pairs per native language.
- **Band:** n/a (contrast set).
- **Each entry carries:** misleading partner by native language, real meaning.
- **Teach and test:** contrast items. Mastery: 9 of 10.

#### `everyday-slang-and-loans` · B1 · vocabulary
- **Scope:** ~60 colloquial words from vlogs.
- **Band:** pool-caption rank (§4), not the written list.
- **Each entry carries:** register tag, standard equivalent.
- **Teach and test:** clip-based recognition. Mastery: recognition 9 of 10, then typed recall of the neutral items (offensive ones excluded) in an informal context, 8 of 10 (review B3).

#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** fast-speech reductions of frequent words and greetings.
- **Scoring:** recognition only; never required.
- **Minimal-pair families:** full against reduced forms of fillers.
- **Teach and test:** slowed/normal clip pairs. Mastery: recognition 8 of 10.

#### `intonation-patterns` · B1 · pronunciation
- **Contrast:** statement fall, question rise, list, surprise and polite melodies.
- **Scoring:** feedback only.
- **Minimal-pair families:** same words, different melody.
- **Teach and test:** listening discrimination. Mastery: 8 of 10.

#### `assimilation-across-words` · B1 · pronunciation
- **Contrast:** voicing across word boundaries, prepositions *v*, *s*, *z*, *k*.
- **Scoring:** feedback; transcript cannot show it.
- **Minimal-pair families:** preposition + voiced/voiceless onset.
- **Teach and test:** listening then shadowing. Mastery: none counted *(judgement)*.

#### `discourse-particles` · B1 · phrasing
- **Situation:** everyday talk.
- **Frame by label:** *no*, *jako*, *prostě*, *vlastně*, *teda*, *hele*, *jo*, *fakt*, the tag *že jo*; persuasive *přece*, *vždyť*, softening *snad*.
- **Register boundary:** spoken; *jako* overuse marked in formal talk.
- **Mastery:** function identified in 8 of 10 clip items; two particles used naturally.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** holding the floor.
- **Frame by label:** *ehm*, *no*, *jako*, *prostě*.
- **Register boundary:** spoken only.
- **Mastery:** fillers used in a 1-minute monologue instead of silence.

#### `idioms` · B1 · phrasing
- **Situation:** everyday speech.
- **Frame by label:** ~60 frequent idioms, taught by meaning and register.
- **Register boundary:** tagged neutral/informal.
- **Mastery:** meaning of 8 of 10 in context.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** stories, plots.
- **Frame by label:** *nejdřív*, *pak*, *potom*, *nakonec*, *mezitím*.
- **Register boundary:** neutral.
- **Mastery:** a 6-event story with sequencers and aspect.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** discussions, posts.
- **Frame by label:** *myslím, že*; *podle mě*; *mám pocit, že*.
- **Register boundary:** neutral.
- **Mastery:** opinion with a reason, and a question back.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining.
- **Frame by label:** *protože*, *proto*, *takže*, *totiž*.
- **Register boundary:** neutral.
- **Mastery:** 4 correct cause/result links.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shop, office, flat.
- **Frame by label:** conditional requests, *bohužel*, *nefunguje*.
- **Register boundary:** *vy*, polite.
- **Mastery:** a complaint role-play with a requested solution.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** plans.
- **Frame by label:** future, conditional, *chtěl bych*, *doufám, že*.
- **Register boundary:** neutral.
- **Mastery:** three plans and one hope.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** social media, forums.
- **Frame by label:** reactions, agreement, questions.
- **Register boundary:** informal online.
- **Mastery:** three appropriate replies.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** relaying a text.
- **Frame by label:** impersonal *psát se*, *hlavní*, *podle* + genitive.
- **Register boundary:** neutral.
- **Mastery:** 3-sentence summary with the main points.

#### `checking-understanding` · B1 · phrasing
- **Situation:** clarifying.
- **Frame by label:** the map's clarification frame (*jestli* with *rozumět*); *myslet tím*; repeating back a number or date.
- **Register boundary:** neutral.
- **Mastery:** two clarifications in a role-play.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between people.
- **Frame by label:** *říká, že*; *ptá se, jestli*.
- **Register boundary:** informal.
- **Mastery:** relay a 4-point exchange.

#### `formal-register` · B1 · register
- **Situation:** formal letters and emails.
- **Frame by label:** *Vážený pane*, *Vážená paní* + vocative, *S pozdravem*, capitalised *Vy* in letters.
- **Register boundary:** no Common Czech; diacritics required.
- **Mastery:** a formal email with correct openings and closings.

#### `spoken-vs-written-czech` · B1 · register
- **Situation:** choosing a layer.
- **Frame by label:** standard, colloquial standard, Common Czech, with markers per layer. *Hovorová čeština* is a codified label; linguists also describe the everyday spoken continuum (*běžně mluvená čeština*) between the standard and Common Czech; the three layers are a teaching simplification *(judgement)*.
- **Register boundary:** writing keeps the standard; formal speech close to it.
- **Mastery:** convert 5 Common Czech forms to standard; identify layers in clips.

#### `indirect-politeness` · B1 · register
- **Situation:** softening requests and refusals.
- **Frame by label:** conditional, *asi*, *možná*, diminutives in requests.
- **Register boundary:** neutral to formal.
- **Mastery:** soften 4 of 5 blunt requests.

### B2

#### `passive-and-nominal-style` · B2 · grammar
- **Form:** *být* passive, reflexive passive, verbal nouns, genitive chains, *-ní* + genitive.
- **Meaning and use:** news, reports, administration; impersonal and dense.
- **Typical errors:** all: personal active style in reports (fine but informal); all: genitive chains with wrong case.
- **Teach and test:** active-to-nominal rewriting; reading news. Mastery: rewrite 4 of 5 sentences in nominal style (learner-written, not shown).

#### `adjectival-participles` · B2 · grammar
- **Form:** present active *-oucí*, *-ící*; past active *-vší* (recognised); long participial phrases before the noun.
- **Meaning and use:** written style; compresses relative clauses.
- **Typical errors:** all: wrong stem (*-oucí* versus *-ící* by verb class).
- **Teach and test:** relative-clause-to-participle transformation; reading. Mastery: recognition 9 of 10; formation 7 of 10.

#### `past-conditional-and-concession` · B2 · grammar
- **Form:** past conditional *byl*/*byla bych* + the *-l* form of the main verb (in speech often the present conditional with a past adverb, accepted); *přestože*, *i když*, *ačkoli*/*ačkoliv*, *byť*.
- **Meaning and use:** regret, counterfactuals; concessions, *byť* formal.
- **Typical errors:** all: the past conditional built without the second *-l* form, or used for present hypotheses; all: *byť* in speech.
- **Teach and test:** regret prompts; concession joining. Mastery: 8 of 10.

#### `prefix-figurative-meanings` · B2 · grammar
- **Form:** prefix + *se* combinations meaning "to one's fill" or "enough" (*na-* … *se*, *vy-* … *se*), figurative prefixed verbs.
- **Meaning and use:** idiomatic and very frequent in speech.
- **Typical errors:** all: literal reading of the prefix.
- **Teach and test:** meaning-inference items. Mastery: 8 of 10.

#### `word-formation` · B2 · grammar
- **Form:** suffixes *-ost*, *-tel*, *-ník*, *-ský*, *-ový*, *-ka*; prefixes *ne-*, *pra-*, *před-*, *nad-*.
- **Meaning and use:** decoding and building words.
- **Typical errors:** all: *-ský* against *-ový* chosen wrongly.
- **Teach and test:** word families. Mastery: meaning of 8 of 10 derived words inferred (recognition), and the derived form typed from a known base in 4 of 5 items (recall and productive use) (review B3).

#### `irregular-and-mixed-nouns` · B2 · grammar
- **Form:** *oko/oči*, *ucho/uši*, *ruka/ruce*, *dítě/děti*, *člověk/lidé*, *-ě/-ete* neuters (*kuře*), masculine *-ce* (*soudce*), loans in *-um*, *-ie*; old dual *-ma* in *očima*, *rukama*.
- **Meaning and use:** frequent exceptions; the dual instrumental is standard for body parts.
- **Typical errors:** all: regular endings on these nouns.
- **Teach and test:** paradigm cards for each. Mastery: 80% correct in 20 items.

#### `correlative-structures` · B2 · grammar
- **Form:** *to, co*; *ten, kdo*; *tam, kde*; *tak, aby*; *to, že* in all cases.
- **Meaning and use:** heading a clause with a case-marked *to* when a verb or preposition needs it.
- **Typical errors:** en: omitting the case-marked *to* after a preposition.
- **Teach and test:** joining with prepositions. Mastery: the case-marked *to* typed in 8 of 10 joining items, on two days.

#### `iterative-verbs-and-aspect-nuance` · B2 · grammar
- **Form:** *-va-* iteratives (*chodívat*, *dělávat*); resultative *mít* + passive participle.
- **Meaning and use:** habitual past nuance, "used to"; finer aspect choices (general-factual imperfective).
- **Typical errors:** all: iteratives overused; en: perfective in general-factual questions.
- **Teach and test:** recognition in narrative; contrast items. Mastery: 7 of 10.

#### `reported-speech-pry` · B2 · grammar
- **Form:** *prý*, *údajně*, *prý že*; reporting verbs *tvrdit*, *uvádět*, *popírat*.
- **Meaning and use:** hearsay and distance; *prý* is a sentence particle, free in position (often clause-initial or after the first constituent), not a clitic.
- **Typical errors:** en: *prý* with a first-person source; all: *prý* added to a reporting verb redundantly in writing; en: neutral *říkat* for every report.
- **Teach and test:** news reporting tasks. Mastery: correct use in 4 of 5.

#### `clitic-cluster-order` · B2 · grammar
- **Form:** auxiliaries (*bych*, *jsem*) → reflexive (*se*, *si*) → dative → accusative; 2sg contractions *-s* (*byls*, *ses*, *sis*) replace *jsi* in the cluster.
- **Meaning and use:** fixed cluster order in second position.
- **Typical errors:** all: dative and accusative swapped; *se* before *bych*.
- **Teach and test:** cluster tiles. Mastery: 8 of 10 correct clusters.

#### `numeral-declension` · B2 · grammar
- **Form:** *dvou*, *dvěma*, *tří*, *třem*, *třemi*, *čtyř*, *pěti*; compound numerals.
- **Meaning and use:** numbers after prepositions, in writing and read aloud.
- **Typical errors:** all: nominative numerals after prepositions.
- **Teach and test:** read-aloud of figures in texts (feedback only). Mastery: the numeral typed in the right case after 8 of 10 prepositions, on two days.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** ~150 lemmas.
- **Band:** ranks 3,001–8,000 of the written list (§4).
- **Each entry carries:** gender, collocations, register tag.
- **Teach and test:** news listening. Mastery: gist and key facts.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** ~150 lemmas: government, parliament, regions, elections.
- **Band:** ranks 3,001–8,000.
- **Each entry carries:** gender, Czech institution names.
- **Teach and test:** news reading. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** ~150 lemmas.
- **Band:** ranks 3,001–8,000.
- **Each entry carries:** gender, collocations.
- **Teach and test:** business news. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** ~120 lemmas.
- **Band:** ranks 3,001–9,000.
- **Each entry carries:** gender, Latin/Greek cognate flag.
- **Teach and test:** explainer clips. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** ~120 lemmas, including Czech animation and film traditions.
- **Band:** ranks 3,001–9,000.
- **Each entry carries:** gender, culture note.
- **Teach and test:** review reading. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).

#### `word-building` · B2 · vocabulary
- **Scope:** strategies: root families, prefixes, suffixes, guessing; no lemma target of its own (it serves the frequency band).
- **Band:** n/a.
- **Each entry carries:** root family links in the lexicon.
- **Teach and test:** guess-the-meaning items. Mastery: 7 of 10 unknown words guessed.

#### `moravian-and-bohemian-speech` · B2 · pronunciation
- **Contrast:** Moravian vowel length and *ý* kept, melody; Bohemian *ej*, glottal stop.
- **Scoring:** recognition only; never marked wrong.
- **Minimal-pair families:** none; regional clip pairs.
- **Teach and test:** tagged regional clips. Mastery: region identified in 7 of 10.

#### `reading-aloud-standard` · B2 · pronunciation
- **Contrast:** standard length, assimilation and stress in read text.
- **Scoring:** transcript match plus length feedback.
- **Minimal-pair families:** length in endings.
- **Teach and test:** news paragraphs read aloud. Mastery: 95% word accuracy on a 100-word text.

#### `argument-connectors` · B2 · phrasing
- **Situation:** arguments.
- **Frame by label:** *jednak … jednak*, *navíc*, *nicméně*, *z toho vyplývá*.
- **Register boundary:** written and formal spoken.
- **Mastery:** 4 connectors in a 200-word argument.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** debates.
- **Frame by label:** *sice … ale*, *přestože*, *na druhou stranu*.
- **Register boundary:** neutral.
- **Mastery:** concede and counter in a role-play.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** groups.
- **Frame by label:** inviting views, summarising.
- **Register boundary:** *vy* with mixed groups.
- **Mastery:** run a 5-minute discussion task.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** claims.
- **Frame by label:** *asi*, *pravděpodobně*, *do jisté míry*, conditional.
- **Register boundary:** neutral to formal.
- **Mastery:** hedge 4 of 5 claims.

#### `online-collaboration` · B2 · phrasing
- **Situation:** shared documents, chats.
- **Frame by label:** linking contributions, polite disagreement in writing.
- **Register boundary:** semi-formal online.
- **Mastery:** a collaborative thread task.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing.
- **Frame by label:** *nesouhlasit*, *úplně*, the conditional for softening, *ale* after a concession.
- **Register boundary:** neutral.
- **Mastery:** disagree and defend in a role-play.

#### `reformulating` · B2 · phrasing
- **Situation:** clarifying oneself.
- **Frame by label:** *tedy*, *to znamená*, *jinými slovy*, *chci říct*.
- **Register boundary:** neutral.
- **Mastery:** two reformulations in a monologue.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** mediation of complex texts.
- **Frame by label:** reporting verbs, *prý*, *podle autora*.
- **Register boundary:** neutral to formal.
- **Mastery:** relay an argument with its main supports.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essays, talks.
- **Frame by label:** *za prvé*, *za druhé*, *výhodou je*, *nevýhodou je*.
- **Register boundary:** formal.
- **Mastery:** a structured 250-word argument.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** formal writing.
- **Frame by label:** ~100 fixed pairs (*přijmout* + *rozhodnutí* type).
- **Register boundary:** formal.
- **Mastery:** correct verb for 8 of 10 nouns.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, applications, professional emails.
- **Frame by label:** nominal style, formulae, capitalised *Vy*.
- **Register boundary:** standard only.
- **Mastery:** a cover letter scored by rubric.

#### `everyday-colloquial-czech` · B2 · register
- **Situation:** vlogs, podcasts, talk shows.
- **Frame by label:** Common Czech endings, particles, slang.
- **Register boundary:** answering in kind is accepted in informal tasks.
- **Mastery:** follow a 3-minute vlog; answer naturally.

#### `media-register` · B2 · register
- **Situation:** public service news, commercial TV, portals, tabloids.
- **Frame by label:** headline style, loaded vocabulary.
- **Register boundary:** recognition of stance.
- **Mastery:** identify outlet type and stance in 4 of 5 items.

### C1

#### `transgressives-recognition` · C1 · grammar
- **Form:** present: masculine singular *-a* (*nesa* type) or *-e*/*-ě* (*prose* type), feminine and neuter singular *-ouc* or *-íc*, plural *-ouce* or *-íce*; past: masculine singular *-v* (vowel stems) or *-0* (consonant stems, *přines* type), feminine and neuter singular *-vši*/*-ši*, plural *-vše*/*-še*; fixed phrases.
- **Meaning and use:** literature and fixed phrases; recognition only.
- **Typical errors:** misreading as nouns or adverbs.
- **Teach and test:** reading items only. Mastery: meaning in 8 of 10 reading items.

#### `complex-sentence-architecture` · C1 · grammar
- **Form:** multiple subordination, correlatives, participial phrases, embedded clauses.
- **Meaning and use:** formal writing and reading.
- **Typical errors:** comma errors; lost agreement across long distances.
- **Teach and test:** sentence combining; parsing tasks. Mastery: parsing items for recognition, then 4 of 5 typed sentence-combining items with correct correlatives and commas on two days.

#### `colloquial-syntax` · C1 · grammar
- **Form:** *co* as universal relative, left dislocation with *ten*, ellipsis, broken-off clauses.
- **Meaning and use:** real conversation; recognition first, production in casual tasks.
- **Typical errors:** learners treating it as error.
- **Teach and test:** transcript analysis of clips with Okiri's own captions (ORTOFON data is not licensed for this, §4). Mastery: recognition 8 of 10, then relative *co* or a left-dislocated topic used in an informal Text scene (review B3).

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** ~400 lemmas.
- **Band:** ranks 5,001–12,000, weighted to the non-fiction (O) column of the primary list (§4).
- **Each entry carries:** collocations, register tag.
- **Teach and test:** academic reading. Mastery: 20 sampled lemmas recognised, then typed from a definition prompt in the right form on a later day (16 of 20).

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** ~80 proverbs and references, including film quotations.
- **Band:** placed by culture, not rank.
- **Each entry carries:** literal gloss, meaning, source note.
- **Teach and test:** explain in context. Mastery: 7 of 10.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** ~150 near-synonym sets.
- **Band:** ranks 3,001–12,000.
- **Each entry carries:** register and connotation tags.
- **Teach and test:** best-fit items. Mastery: 8 of 10.

#### `colloquial-lexicon` · C1 · vocabulary
- **Scope:** ~150 slang and colloquial words.
- **Band:** pool-caption rank (§4).
- **Each entry carries:** register, strength, standard equivalent.
- **Teach and test:** clip recognition. Mastery: recognition 9 of 10, then typed recall of the neutral items in an informal context, 8 of 10; offensive items stay recognition-only (`strong-language-awareness`) (review B3).

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** irony, surprise, emphasis, attitude.
- **Scoring:** feedback only.
- **Minimal-pair families:** same words, different attitude.
- **Teach and test:** listening. Mastery: attitude identified in 7 of 10.

#### `dialect-pronunciation` · C1 · pronunciation
- **Contrast:** Central Bohemian, Central Moravian (Hanák), East Moravian, Silesian features.
- **Scoring:** recognition only.
- **Minimal-pair families:** none.
- **Teach and test:** tagged clips. Mastery: region identified in 6 of 10.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** debates.
- **Frame by label:** rhetorical questions, concessions, emphasis particles.
- **Register boundary:** formal spoken.
- **Mastery:** rubric-scored debate turn.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** mediation.
- **Frame by label:** paraphrase, background notes.
- **Register boundary:** neutral.
- **Mastery:** explain 3 references to an outsider.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural conversation.
- **Frame by label:** idioms and colloquial words in context.
- **Register boundary:** informal to neutral.
- **Mastery:** idioms used appropriately in a conversation task.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** humour, comment threads.
- **Frame by label:** understatement, deadpan, ironic particles.
- **Register boundary:** informal.
- **Mastery:** irony detected in 7 of 10 clips.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** chairing.
- **Frame by label:** open questions, weighing views.
- **Register boundary:** formal.
- **Mastery:** rubric-scored chairing task.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** anecdotes.
- **Frame by label:** historic present, aspect, particles for suspense.
- **Register boundary:** informal.
- **Mastery:** a 2-minute anecdote scored by rubric.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining sources.
- **Frame by label:** attribution, *podle*, *jak uvádí*.
- **Register boundary:** formal.
- **Mastery:** a 300-word synthesis of three sources.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** comedy, memes.
- **Frame by label:** puns, diminutive play, deadpan.
- **Register boundary:** informal.
- **Mastery:** explain 3 jokes.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame by label:** reference words, connectors, theme-rheme order.
- **Register boundary:** written.
- **Mastery:** rubric-scored long text.

#### `register-switching` · C1 · register
- **Situation:** changing settings.
- **Frame by label:** standard, colloquial standard, Common Czech switched by context.
- **Register boundary:** the learner chooses deliberately.
- **Mastery:** the same message in three layers.

#### `online-tone-and-register` · C1 · register
- **Situation:** platforms and audiences.
- **Frame by label:** tone markers, emoji norms, diacritics choice.
- **Register boundary:** platform-dependent.
- **Mastery:** adapt one post to three platforms.

#### `strong-language-awareness` · C1 · register
- **Situation:** casual speech, films.
- **Frame by label:** strength scale; *vole* as a friendly filler versus an insult.
- **Register boundary:** recognition only; never taught for production.
- **Mastery:** strength rating in 8 of 10 items.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** literary prose, quality journalism.
- **Frame by label:** participles, *jenž*, nominal style.
- **Register boundary:** written.
- **Mastery:** identify register features in a text.

#### `dialect-awareness` · C1 · register
- **Situation:** regional speech.
- **Frame by label:** dialect groups named and characterised.
- **Register boundary:** recognition only.
- **Mastery:** group identified in 6 of 10.

#### `official-czech` · C1 · register
- **Situation:** letters and decisions from authorities.
- **Frame by label:** nominal style, legal formulae, passive.
- **Register boundary:** formal written.
- **Mastery:** explain an official letter in plain Czech.

### C2

#### `literary-and-archaic-forms` · C2 · grammar
- **Form:** productive transgressives, genitive object, older forms.
- **Meaning and use:** older literature; recognition.
- **Typical errors:** misparsing archaic case uses.
- **Teach and test:** reading only; recognition-only (the full transgressive paradigm included). Mastery: meaning in 7 of 10 items, on two days.

#### `stylistic-word-order` · C2 · grammar
- **Form:** marked orders for rhythm and emphasis.
- **Meaning and use:** literary and rhetorical style.
- **Typical errors:** unnatural fronting.
- **Teach and test:** rewriting for emphasis. Mastery: choice of the natural order in 8 of 10 items, then 4 of 5 typed rewrites scored for the named order (AI-scored).

#### `orthography-and-norm-points` · C2 · grammar
- **Form:** *s-*/*z-* prefixes, *mě*/*mně*, capitals, commas, deliberate Common Czech spellings.
- **Meaning and use:** points natives check in the ÚJČ handbook.
- **Typical errors:** *mě*/*mně*; comma before *a*.
- **Teach and test:** proofreading tasks. Mastery: errors found in 18 of 20 proofreading items, and the corrected form typed in 9 of 10, on two days.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** ~150 near-synonym sets with connotation, including historically loaded words.
- **Band:** ranks 5,001–12,000+.
- **Each entry carries:** connotation, period, register.
- **Teach and test:** best-fit items. Mastery: 8 of 10.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** ~400 rare and literary words.
- **Band:** ranks 8,001–20,000, weighted to the fiction (B) column of the primary list.
- **Each entry carries:** literary/dated tag.
- **Teach and test:** reading. Mastery: 20 sampled lemmas recognised in context on two days, then 10 typed from a definition prompt (8 of 10).

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** length, stress and melody for fine meaning.
- **Scoring:** feedback only.
- **Minimal-pair families:** contrastive stress and length.
- **Teach and test:** shadowing. Mastery: none counted.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** regional speech at natural speed.
- **Scoring:** recognition only.
- **Minimal-pair families:** none.
- **Teach and test:** tagged clips. Mastery: comprehension of regional clips.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** sophisticated texts.
- **Frame by label:** allusions, wordplay.
- **Register boundary:** varied.
- **Mastery:** explain 3 allusions.

#### `building-consensus` · C2 · phrasing
- **Situation:** complex discussions.
- **Frame by label:** summarising agreement, proposing compromise.
- **Register boundary:** formal.
- **Mastery:** rubric-scored consensus task.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysis.
- **Frame by label:** slant, irony, framing.
- **Register boundary:** formal.
- **Mastery:** analysis of a text's framing.

#### `fine-modification` · C2 · phrasing
- **Situation:** fine nuance.
- **Frame by label:** particles (*ani*, *snad*, *přece*), diminutives, degree words.
- **Register boundary:** varied.
- **Mastery:** nuance matched in 8 of 10.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reports, reviews, essays, letters.
- **Frame by label:** genre structure.
- **Register boundary:** written.
- **Mastery:** rubric-scored genre text.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** online conflict.
- **Frame by label:** de-escalation phrases.
- **Register boundary:** online.
- **Mastery:** defuse a conflict thread.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** spontaneous speech.
- **Frame by label:** restructuring without breakdown.
- **Register boundary:** spoken.
- **Mastery:** rubric-scored monologue.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** variation.
- **Frame by label:** what Common Czech, Moravian or standard choices signal.
- **Register boundary:** analytical.
- **Mastery:** explain the social signal of 3 clips.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, diplomacy.
- **Frame by label:** formal public speech conventions.
- **Register boundary:** formal.
- **Mastery:** rubric-scored formal text.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating norms.
- **Frame by label:** address, titles, humour, directness compared.
- **Register boundary:** neutral.
- **Mastery:** mediate a misunderstanding role-play.

---

## §3 Pronunciation, tone and phoneme notes

All [I] unless marked; scoring capabilities from the map's pronunciation section [V-doc:
`docs/curriculum/cs.md`, "Pronunciation inventory notes"].

**Vowels.** Five qualities, each short or long: *a/á*, *e/é*, *i,y/í,ý*, *o/ó*, *u/ú,ů*.
Length is phonemic, written, and independent of stress; it is the main intelligibility feature
after *ř*. Diphthong *ou* is native; *au*, *eu* occur in loans. *ě* is not a vowel of its own: it
marks a preceding palatal (*dě*, *tě*, *ně*) or a /j/ after labials (*bě*, *pě*, *vě*), and /ɲe/
after *m*.

**Consonants.** Voiced/voiceless pairs (*b/p*, *d/t*, *ď/ť*, *g/k*, *v/f*, *z/s*, *ž/š*,
*h/ch*, *dz/c*, *dž/č*); palatals *ď*, *ť*, *ň*, *j*; *ř* (raised alveolar trill with friction,
voiced and voiceless); *h* is voiced glottal, *ch* velar; syllabic *r* and *l* (and *m* in some
words).

**Stress and length.** Fixed initial stress; a one-syllable preposition normally carries the
stress of the following word, though the noun may keep it with long or emphasised words, and
both are accepted (one wording in the map, §2 and here; review A14); length is never a stress
cue. Learners from stress-length languages (en, pt-BR) tend to
lengthen stressed short vowels and shorten unstressed long ones; that is the first thing the
card corrects.

**Connected speech.** Final devoicing; regressive voicing assimilation inside words and across
word boundaries, including prepositions; *v* assimilates but does not trigger voicing [I]; the
glottal stop before vowel-initial words in Bohemian speech; Common Czech vowel changes and
prothetic *v-*; fast-speech reductions of particles and greetings.

**Intonation.** Statements fall; yes/no questions rise at the end (in Bohemian speech often with
a rise-fall on the last stressed syllable [I]); question-word questions fall. Moravian melodies
differ.

**Hard contrasts by native language.**
- **en:** vowel length; *ř*; syllabic *r*/*l*; palatals; no aspiration on *p, t, k*; stress
  moved off the first syllable in names and loans.
- **es:** vowel length; *h* and *ch*; voiced fricatives *z*, *ž*; inserted *e* before *s*-clusters;
  the trill helps with *ř*.
- **zh-Hans:** voiced/voiceless (Mandarin aspiration contrast is not Czech voicing); final
  consonants; clusters and syllabic *r*; pitch must not mark words.
- **hi:** dental *t*, *d* (not retroflex); palatals *ť*, *ď* new; vowel length positive transfer.
- **pt-BR:** vowel length; no nasalisation before *m*, *n*; *ti*/*di* palatalisation must be
  matched to Czech spelling (*ti* is soft, *ty* is hard); no final vowel reduction.
- **fr:** initial stress; vowel length; *h* and *ch*; uvular *r* replaced by a tap or trill.

**Script–sound mapping.** Close to phonemic. Rules the card shows: *i/í* and *y/ý* are the same
sound (spelling only, `i-y-spelling`); *d, t, n* before *i, í, ě* are soft; *ů* = *ú*; *ě*
values above; *c* = /ts/; *ch* is one letter, alphabetised after *h*.

**ASR and TTS.** Czech ASR is mature on read and broadcast speech [V-doc: `docs/languages/cs.md`
§3, Omnilingual ASR `ces_Latn` CER 1.9 on its test set]; Common Czech and Moravian speech raise
errors and the transcript may be normalised to the standard, so grading must compare against
both layers. No commercial pronunciation-assessment benchmark lists cs-CZ (Azure, [V-doc: map]).
TTS is good for the standard but not for Common Czech; Common Czech audio comes from real clips.

**What the pronunciation card must show.** Length marked in colour on every word; soft
syllables flagged; stress dot on the first syllable (or the preposition); *ř* with a "practice
only" tag; the Common Czech form beside the standard in listening items; region tag on Moravian
and Silesian clips. **One fade schedule (S3):** the stress dot goes off after A2; the length
colour and the soft-syllable hint go off after B1; each can be turned back on in settings
*(judgement)*. The fade step is named in `first-syllable-stress`, `vowel-length` and
`palatal-consonants`.

**How pronunciation is proven** [V-doc: `MasteryRule.swift`, `FeedProving.swift`]: by
discrimination and choice items (recognition) and, where a block names it, typed or dictation
items; Say it and read-aloud transcripts give feedback only and prove nothing. Pronunciation is
excluded from level-up (D8).

---

## §4 Frequency vocabulary plan

**Primary source: Czech National Corpus comparative frequency list SYN2015, lemma file
(`syn2015_lemma_utf8.tsv`), CC BY 4.0, already lemmatised by the CNC.**
- **Licence checked at the source today (9 December 2026)** [V]: the page
  https://wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy states, under the download table,
  "Toto dílo podléhá licenci Creative Commons CC BY 4.0 International — Michal Křen" (This work
  is subject to the Creative Commons CC BY 4.0 International licence), with a link to
  creativecommons.org/licenses/by/4.0/. The page has a section "Jak citovat srovnávací
  frekvenční seznamy" (how to cite). The credit line Okiri uses (review B12): "Český národní
  korpus: Srovnávací frekvenční seznamy. Ústav Českého národního korpusu FF UK, Praha 2016;
  Michal Křen; CC BY 4.0; modified (re-ranked, normalised)." The exact wording is to be
  matched to the page's citation text when the credits screen is written.
- **The file** `seznamy:syn2015_lemma_utf8.zip` (1,273,063 bytes) was downloaded today; the TSV
  inside (dated 14 September 2016) has **126,973 lemmas** with frequency ≥ 10, summing to
  **98,386,634 tokens** [V computed]. The word-form file has 334,833 forms [V computed]. Columns
  per the page [V]: rank, form or lemma, frequency, total normalised frequency, normalised
  frequency in fiction (B), in non-fiction (O) and in journalism (P), and a typicality code.
  SYN2015 is 100 million words of written Czech [V].
- **Departures from two Okiri documents, stated (review B6).** (1) `docs/languages/cs.md` §2
  sets "real speech first", makes Okiri pool captions the primary ranking source until ORTOFON
  is cleared, and calls OpenSubtitles "check only". (2) `vocabulary-frequency-plan.md` §1.3(6)
  says not to use raw FrequencyWords (forms only, uncleaned). This plan uses SYN2015 as the
  **interim** primary because pool captions do not exist yet in counted form and ORTOFON is now
  ruled out (below), and uses FrequencyWords only **after** normalisation and lemmatisation,
  which answers the "forms only, uncleaned" objection. **Roles swap as the brief intends:** once
  pool-caption counts reach at least 2 million running words, they become the declared primary
  for A1–B1, with SYN2015 kept as the written check and the reading-difficulty source. **Until
  then the A1–A2 bands are provisional** and must pass the re-ranking pilot (§5 item 4) before
  A1–A2 content is authored. Owner decision logged in §5.
- **Why it is primary for now** *(judgement)*: it is the only licence-clear Czech list that is already
  lemmatised, which removes the hardest dependency (the best Czech lemmatisers are NC, §2.3 of
  `docs/languages/cs.md`); CC BY carries no share-alike; it is balanced across three genres and
  its genre columns let C1–C2 weight non-fiction (`academic-lexicon`) and fiction
  (`rare-and-literary-lexicon`).
- **Its weakness:** it is written Czech. Speech-only items sit low or late. Positions below are
  **line positions in `syn2015_lemma_utf8.tsv`** (the file is in frequency order; its own rank
  column has ties and is blank for many low-frequency lemmas), re-checked by the resolver today
  [V computed]: *čau* line 18,444, *nashle* 36,158, *vole* 24,909, *kámoš* 6,842, *hele*
  4,078 (rank column blank for all five). Some very frequent spoken items still rank well: *jo*
  line 654 (rank column 649), *prostě* 363 (362), *vlastně* 291 (291), *díky* 272 (272).
  The lemma convention is the CNC's (*moci*, not the spoken *moct*) [V computed].

**Spoken companion (re-ranking, not a separate list): FrequencyWords 2018 `cs_full`
(OpenSubtitles 2018 via OPUS), CC BY-SA 4.0 content.**
- **Licence checked today** [V]: the README says "MIT License for code. CC-by-sa-4.0 for
  content."; the `LICENSE` file is the MIT text ("Copyright (c) 2016 Hermit Dave"). URL:
  https://github.com/hermitdave/FrequencyWords.
- **The file** `content/2018/cs/cs_full.txt` was downloaded today: **1,729,647 word-form types,
  243,412,188 tokens** [V computed]. Subtitles keep many spoken forms: *jo* rank 24, *sem* 110,
  *hele* 270, *čau* 628, *jseš* 993, *dobrej* 1,043, *vole* 1,325, *kámoš* 2,284 [V computed],
  though mostly in translated films.
- **Use:** forms are mapped to lemmas (below); a lemma's final rank is the SYN2015 rank adjusted
  upward when its subtitle rank is much higher, so that A1–B1 bands reflect speech *(judgement;
  the formula is fixed after a pilot on the top 3,000)*. Pool-caption counts replace or join it
  once caption storage is cleared (`docs/languages/cs.md` §2.1 row 3).

**Not usable: ORTOFON and ORAL counts.** The CNC data licence agreement was read today [V]: the
user may use the data "for research purposes only", and "shall not use the CNCD itself or any
derivative work (including but not limited to statistics obtained by using it or any derivative
work thereof) based on it (however small the contribution of CNCD to such derivative work is)
in whatever form for commercial purposes of any kind." This overrides the plan in
`docs/languages/cs.md` §2.1 row 1, which hoped for commercial counts. They are usable only
with a separate written commercial licence from the CNC (Faculty of Arts, Charles University).
The comparative SYN lists are a separate publication under CC BY 4.0 and are not affected.

**Fallback if the owner refuses share-alike entirely:** SYN2015 lemma ranks alone (CC BY) plus
the hand-pinned spoken list (`docs/languages/cs.md` §2.2 item 6) and pool-caption counts; the
subtitle re-ranking is dropped.

**Lemmatiser for the subtitle forms and for Okiri's captions** (licences [V] today unless
marked):
1. **Normalise Common Czech first** with Okiri's own rule table (`docs/languages/cs.md` §2.2
   item 2): *-ej* → *-ý*, prothetic *v-*, *-ma* → *-mi*, unified plural adjectives, *sem* →
   *jsem*, dropped *-l*; ambiguous rewrites flagged, not guessed.
2. **Form → lemma** with a model trained on **UD Czech-CAC** (CC BY-SA 4.0, `LICENSE.txt` read
   today) in Stanza or UDPipe (code licences [I], Apache-2.0 and MPL-2.0 per
   `docs/languages/cs.md`), server-side.
3. **Simplemma** (MIT, `LICENSE` read today) for out-of-vocabulary forms. Its README reports
   Czech accuracy 0.95 on UD FicTree [V]; its Czech correction lists are mined from cs_cac and
   cs_cltt, both CC BY-SA 4.0 [V: `licenses/UD_Treebanks.txt`], and its lookup data come from
   lemmatization-lists (ODbL), Kaikki/Wiktionary and others [V]. The ODbL and CC BY-SA terms of
   that data are an open item for shipping it in the app (§5); server-side use shares nothing.
4. **Lemma linking to SYN2015:** the lemma string must match the CNC convention (*moci*,
   *jít*); a small mapping table fixes spoken lemma spellings.
5. **Not used:** MorphoDiTa Czech models and MorfFlex CZ (CC BY-NC-SA, commercial use needs
   written permission [V-doc: `docs/languages/cs.md` S15]), UD Czech-PDT and FicTree (CC
   BY-NC-SA 4.0 [V-doc: S16]), ORTOFON and ORAL data (above). If ÚFAL grants a commercial
   MorphoDiTa licence, it replaces step 2.

**Normalisation rules** [I; *(judgement)* for the choices]:
- Unicode NFC; lower case except proper nouns kept for exclusion; *ů*/*ú*, *ě*/*e*, *i*/*y*
  distinct.
- Drop tokens with digits or non-letters, single letters other than the prepositions and
  conjunctions *v*, *s*, *z*, *k*, *a*, *i*, *o*, *u*, and subtitle artefacts (the SYN files
  already exclude digits and punctuation [V]).
- **Missing diacritics** in subtitles: a form that is not itself Czech and has one restoration
  is merged; ambiguous ones (*byt*/*být* type) are dropped.
- **Common Czech forms** map to the standard lemma (map rule), never to a separate lemma; the
  Common form is stored as a variant for tap-to-learn.
- **English loans** kept when the lemmatiser accepts them with a Czech ending; bare English
  tokens dropped.
- **Lemma linking** for counting: aspect pairs (*dělat*/*udělat*), transparent diminutives and
  feminine job titles stay separate lemmas in the ranking but are linked (owner decision, §5).

**Rank bands per level** (cumulative lemma targets from the map; ranks are SYN2015 lemma ranks
after the spoken re-ranking) *(judgement)*:

| Level | Lemma ranks taught or expected | Cumulative target | SYN2015 lemma coverage at that rank [V computed] | Subtitle form coverage at that many forms [V computed, `cs_full`] |
|---|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | 63.5% | 66.4% |
| A2 | 1,001–2,000 | ~2,000 | 72.0% | 72.7% |
| B1 | 2,001–3,000 | ~3,000 | 76.8% | 76.1% |
| B2 | 3,001–5,000 | ~5,000 | 82.5% | 80.2% |
| C1 | 5,001–8,000+ | ~8,000+ | 87.0% | 83.6% |
| C2 | 8,001–12,000+ | ~12,000+ | 90.3% | 86.4% |

**The rest of each band** (beyond the themed vocabulary concepts of §2) is taught through the
frequency stream: feed tap-to-learn and per-lemma review. It counts toward the receptive lemma
estimate, not toward level-up (§2, evidence convention; review B7).

SYN2015 coverage is of the tokens in the lemma file (lemmas with frequency ≥ 10, 98.4 million
tokens), written Czech. Subtitle coverage counts forms, not lemmas, so it is a floor for spoken
coverage. Can-do-driven items (holidays, admin, regional and slang words) are placed by can-do
and tagged so they do not distort the coverage audit.

**Share-alike consequence** (`vocabulary-frequency-plan.md` §1.2, which this follows):
- **SYN2015 (CC BY 4.0):** no share-alike. If a derived rank table ships in the app, it carries
  the attribution CC BY §3(a) requires (read today [V]: "If You Share the Licensed Material
  (including in modified form), You must: retain … identification of the creator(s) … a
  copyright notice; a notice that refers to this Public License …"), credited to the Czech
  National Corpus (Michal Křen) with the citation the page asks for, and marked as modified.
- **FrequencyWords (CC BY-SA 4.0):** if subtitle counts shape a rank table that ships in the
  app, that table, and only that table, is released under CC BY-SA 4.0 (§3(b), read today [V]:
  "The Adapter's License You apply must be a Creative Commons license with the same License
  Elements, this version or later, or a BY-SA Compatible License."), credited to FrequencyWords
  (Hermit Dave) and OpenSubtitles 2018 via OPUS, with the CC BY credit to the CNC kept (CC BY
  material may be included in a CC BY-SA adaptation), and published DRM-free at a public URL.
- **Server-side only** (Supabase `word_frequency`; clients get "teach next" and per-clip band
  shares): nothing is shared, so share-alike does not trigger; attribution as good practice.
- **CAC-trained lemmatiser:** a model trained on CC BY-SA data, used server-side, shares
  nothing; if a model or a form→lemma table derived from CAC ships in the app, it is released
  under CC BY-SA 4.0 too *(inferred)*.
- **Not released in any case:** lesson content, glosses (kept in a separate file keyed by
  lemma), code, backend, clip pool and user data.

---

## §5 Open questions and owner decisions

1. **Counting rule for aspect pairs, diminutives and feminine forms** in the learner's lemma
   count (map, "Vocabulary targets"): one item or two. Owner decision.
2. **Share-alike or not:** a CC BY-SA rank table in the app (with subtitle re-ranking) or ranks
   server-side only. If share-alike is refused, use the SYN2015-only fallback (§4).
3. **ORTOFON and ORAL:** the CNC licence agreement forbids commercial use of the data and of
   statistics from it [V]. Ask the CNC for a commercial licence of frequency counts only, or
   drop the plan; `docs/languages/cs.md` §2.1 row 1 needs updating by its owner (outside this
   session's files).
4. **Re-ranking formula** for blending SYN2015 with subtitle counts: fix after a pilot on the
   top 3,000 lemmas; a reviewer should check that A1 bands do not lose written survival words.
5. **Simplemma data licences** (ODbL lemmatization lists, Wiktionary-derived data) if the
   lemmatiser or its tables ship in the app; server-side use is fine.
6. **OpenSubtitles provenance:** OPUS gives the subtitles no formal licence [V-doc:
   `vocabulary-frequency-plan.md` §1.1]; counts are facts, but a lawyer should confirm, as for
   Lexique (`vocabulary-frequency-plan.md` §1.5).
7. **Placements by AI judgement only** (the ten added concepts and the re-level): especially
   `consonant-and-vowel-alternations` and `imperative-full-and-at` at A2,
   `numerals-ordinal-and-dates` now A2, and `two-way-prepositions` and `reflexive-svuj` at B1
   (both met as chunks earlier). Neither AI reviewer opened RP-TP or the MŠMT descriptions; the
   check against them is open (`reviews/cs.md`).
8. **`typing-czech-diacritics` category:** under pronunciation (excluded from level-up), as
   Polish's `typing-polish-diacritics`; the shared standard (session 7) should settle one
   category for typing concepts.
9. **Short against long passive participle after *být*** (`passive-participles`) and the
   standard status of *-uju* against *-uji* (`present-conjugation-types`): stated as [I]; check
   against the ÚJČ *Internetová jazyková příručka*.
10. **The index `docs/curriculum/README.md`** still lists cs at 214 concepts (59/40/42/…); it is
    outside this session's files, so the integrator updates it to 224 (60/45/46/32/24/17) and
    extends the cs recognition-only list (map grading notes).
11. **No native-speaker review exists or is planned** for this pass; every Czech label here is
    [I]. The AI reviewers' unresolved items go to the disagreement log in `reviews/cs.md`.
12. **Frequency primary (owner):** SYN2015 as interim primary against the brief's pool-captions
    first order; roles swap at 2M caption words (§4, review B6).
13. **`productive = false` set** for the bundle: the recognition-only list in the map's grading
    notes (five counted for level-up, five pronunciation), and the FE-21-style exemption for
    `relative-jenz-recognition`, `transgressives-recognition` and `literary-and-archaic-forms`.
14. **Per-block productive frames** for grammar concepts are written with the content; the
    evidence convention at the top of §2 governs until then.

---

## §6 Sources

Opened today, 9 December 2026 [V]:
- CNC comparative frequency lists page (CC BY 4.0, columns, download links):
  https://wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy
- SYN2015 lemma and word-form lists, downloaded and counted:
  https://wiki.korpus.cz/lib/exe/fetch.php/seznamy:syn2015_lemma_utf8.zip ;
  https://wiki.korpus.cz/lib/exe/fetch.php/seznamy:syn2015_word_utf8.zip
- CNC data licence agreement (research only, no commercial use of statistics):
  https://lindat.mff.cuni.cz/repository/static/license-cnc-data.html
- FrequencyWords README and LICENSE:
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md ;
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE
- FrequencyWords `cs_full`, downloaded and counted:
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/cs/cs_full.txt
- UD Czech-CAC licence and README:
  https://raw.githubusercontent.com/UniversalDependencies/UD_Czech-CAC/master/LICENSE.txt ;
  https://raw.githubusercontent.com/UniversalDependencies/UD_Czech-CAC/master/README.md
- Simplemma LICENSE, README and treebank licences:
  https://raw.githubusercontent.com/adbar/simplemma/main/LICENSE ;
  https://raw.githubusercontent.com/adbar/simplemma/main/README.md ;
  https://raw.githubusercontent.com/adbar/simplemma/main/licenses/UD_Treebanks.txt
- Creative Commons BY 4.0 and BY-SA 4.0 legal codes:
  https://creativecommons.org/licenses/by/4.0/legalcode.en ;
  https://creativecommons.org/licenses/by-sa/4.0/legalcode.en

Okiri documents [V-doc]:
- `docs/curriculum/cs.md` (the map, revised today), `docs/curriculum/can-do.md`,
  `docs/curriculum/README.md`, `docs/curriculum/notes/README.md` (the standard)
- `docs/languages/cs.md` (§2 frequency plan, §2.3 engine notes, §3 ASR, sources S6, S10–S16)
- `docs/content-sources/by-language/slavic-greek-turkish.md` (Czech section)
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning, share-alike)
- `ios/Okiri/Services/MasteryRule.swift` and `ios/Okiri/Services/FeedProving.swift` (headers:
  the mastery rule and the feed's proving cards; Say it proves nothing), read by the resolver
- `ios/Okiri/Models/ConceptTaxonomy.swift` (skimmed: concepts load as
  `Concept(id:name:category:cefrLevel:prerequisites:description:)`; per-language maps load as
  bundles by code, not appended to the French array)

Reference descriptions named but not opened today [I]: MŠMT reference level descriptions
(A1–B2); RP-TP (Cvejnová et al.); Karlík, Nekula, Rusínová, *Příruční mluvnice češtiny*;
Naughton, *Czech: An Essential Grammar*; Sgall, Hronek et al. and Hronek on Common Czech;
*Nový encyklopedický slovník češtiny*; Palková, *Fonetika a fonologie češtiny*; ÚJČ
*Internetová jazyková příručka*.
