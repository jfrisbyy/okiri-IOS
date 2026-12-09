# Polish (pl): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026, revised by the resolver the
same day after two independent AI reviews (`docs/curriculum/reviews/pl.md`); the resolution note
in the map header lists what changed. Written to the standard in
`docs/curriculum/notes/README.md`. AI-drafted only: no native speaker or Polish linguist has
reviewed it, and none is assumed or promised. Two independent AI reviewer passes follow in
`docs/curriculum/reviews/pl.md` (resolver's file, not this one).

**Variety taught:** Standard Polish (*polszczyzna ogólna*) as it is actually spoken, with the
general pronunciation of national media, written to the spelling rules in force from 1 January
2026, earlier spellings accepted [V-doc: `docs/curriculum/pl.md`, "Variety, orthography and the
frequency-first rules"].

**What was verified today (9 December 2026).**
- The map `docs/curriculum/pl.md` after this session's revision: 225 concepts, `validate.py`
  OK [V computed: `python3 docs/curriculum/validate.py docs/curriculum/pl.md`].
- FrequencyWords: the repository `LICENSE` (MIT) and `README.md` ("MIT License for code.
  CC-by-sa-4.0 for content."), and the file `content/2018/pl/pl_full.txt` downloaded and counted
  [V, URLs in §6; V computed].
- NKJP 1M subcorpus licence wording on two IPI PAN pages [V].
- Morfeusz 2 licence page (two-clause BSD for the program and the inflection data) [V].
- The CC BY-SA 4.0 legal code, §3(b) ShareAlike wording [V].
- The Leipzig Corpora Collection pages could **not** be read: both returned an anti-bot (Anubis)
  proof-of-work page to the script. The download host answered, but no licence text was read.
  Leipzig is therefore not cleared here.

**Evidence tags.** [V] opened today at the URL in §6; [V computed] computed today from a named
file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every Polish form in this file is a label**
(morpheme, ending, particle, function word or single citation form) and is [I] unless tagged:
there are no example sentences (`can-do.md` §3).

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" marks a concept added to the map in this session
(revision note in the map header).

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, existence, location | `byc-present`, `to-jest-and-instrumental-chunks`, `locative-basic` | Existence and its negation (*jest*, *są*; *nie* with *ma*, *było*, *będzie* and the genitive) inside `byc-present` and `genitive-of-negation` |
| G2 | Nominal marking | `noun-gender-and-endings`, `no-articles`, `case-system-intro`, `nominative-plural-basic`, `accusative-singular`, `genitive-case`, `dative-case`, `locative-case-full`, `instrumental-case-full`, `vocative-in-address`, `virile-plural`, `plural-cases-basic`, `plural-declension-full`, `irregular-and-mixed-nouns`, `adjective-declension-singular`, `verb-government` | Seven cases, three singular genders plus masculine animacy, virile versus non-virile plural; no articles; the partitive genitive is named in `genitive-case` and `verb-government` |
| G3 | Pronouns, pro-drop | `personal-pronouns-and-drop`, `possessives-moj-twoj`, `demonstratives-ten-ta-to`, `pronoun-case-forms`, `reflexive-swoj`, `indefinite-and-negative-pronouns`, added: `reflexive-siebie-and-reciprocals` | The reflexive pronoun *siebie* in its cases was missing |
| G4 | Verb agreement | `present-conjugation-types`, `past-tense-gender`, `virile-plural` | Gender in the past and conditional |
| G5 | Present | `present-conjugation-types` | |
| G6 | Past | `past-tense-gender`, `aspect-pairs` | One past tense; aspect does the rest |
| G7 | Future | `future-tense`, `motion-verbs-isc-jechac` | Compound and perfective futures |
| G8 | Aspect | `aspect-pairs`, `aspect-in-narrative-and-commands`, `iterative-verbs-and-aspect-nuance`, `motion-verbs-determinate` | No perfect: N/A as a tense; the colloquial resultative with *mieć* and a passive participle is noted under `iterative-verbs-and-aspect-nuance` |
| G9 | Negation | `negation-nie-and-double`, `genitive-of-negation`, `indefinite-and-negative-pronouns` | Negative concord |
| G10 | Questions | `yes-no-questions-czy`, `question-words`, `question-intonation` | Tag questions *prawda?* and *nie?* added to the description of `yes-no-questions-czy` |
| G11 | Imperatives, hortatives | `imperative-basic`, `aspect-in-narrative-and-commands`, added: `imperative-full-and-niech` | Imperative formation and *niech* were only chunks before |
| G12 | Modality | `modal-verbs`, `conditional-polite`, `conditional-full`, added: `powinien-should` | *powinien* (should) is a defective, gender-inflected modal with no home before |
| G13 | Comparison | `comparative-superlative`, added: `adverbs-from-adjectives` | Adverb formation and adverb comparatives were missing; equality (*tak*, *jak*; *taki sam*) in `comparative-superlative` notes; the comparative correlative *im* … *tym* in `correlative-structures` (B2), recognised from A2 |
| G14 | Quantity | `numbers-time`, `genitive-after-quantities`, `numerals-and-case`, `ordinals-and-dates`, `numeral-declension` | Neuter singular verb with numeral subjects of five and more added to `numerals-and-case`; the compound-numeral rule (22–24 against 12–14 and 21) stated there; `ordinals-and-dates` re-levelled to A2 |
| G15 | Space, motion | `locative-basic`, `motion-to-places`, `motion-verbs-isc-jechac`, `motion-verbs-determinate`, `prefixed-verbs-meaning`, added: `two-way-prepositions` | Location against direction with *nad*, *pod*, *przed*, *za*, *między* was implicit only; the posture and placement verb pairs (*stać*/*stawiać*, *leżeć*/*kłaść*, *wisieć*/*wieszać*) are part of `two-way-prepositions` |
| G16 | Time | `numbers-time`, `days-months-seasons`, `time-expressions`, `ordinals-and-dates`, `time-clauses-zanim-dopoki` | A date chunk at A1 in `days-months-seasons`; ordinals as a system at A2 |
| G17 | Coordination | `conjunctions-i-a-ale`, `everyday-connectors` | |
| G18 | Adverbial clauses | `subordinators-basic`, `zeby-clauses`, `connector-adverbs`, `conditional-past-and-concession`, added: `time-clauses-zanim-dopoki` | *zanim*, *dopóki nie*, *odkąd*, *aż* were missing |
| G19 | Relative clauses | `relative-ktory`, `correlative-structures`, `colloquial-syntax` | Spoken relative *co* recognised |
| G20 | Complement clauses, reported speech | `subordinators-basic`, `zeby-clauses`, `indirect-speech-and-questions`, `reported-speech-podobno` | No tense backshift in Polish |
| G21 | Conditionals | `if-clauses-jesli-gdyby`, `conditional-full`, `conditional-past-and-concession` | |
| G22 | Voice, valency | `reflexive-sie`, `passive-and-impersonal`, `passive-participles`, `passive-and-nominal-style`, added: `causation-kazac-pozwolic`, `reflexive-siebie-and-reciprocals` | Causative and reciprocal were missing; no applicative (N/A) |
| G23 | Mood | `conditional-full`, `zeby-clauses`, `imperative-full-and-niech` (*niech*, *oby*), `reported-speech-podobno` (reportive particles) | No grammatical evidential; *podobno* and *ponoć* are lexical reportives |
| G24 | Non-finite forms | `modal-verbs` (infinitive), `passive-participles`, `verbal-nouns-nie`, `active-participles`, `adverbial-participles-in-writing` | No serial verbs (N/A) |
| G25 | Information structure | `word-order-and-emphasis`, `sie-and-clitic-placement`, `stylistic-word-order`, `colloquial-syntax` | Focus particles under `discourse-particles` |
| G26 | Word formation | `diminutives`, `prefixed-verbs-meaning`, `prefix-figurative-meanings`, `verbal-nouns-nie`, `word-formation`, `word-building` | No productive reduplication (N/A) |
| G27 | Discourse particles | `everyday-spoken-forms`, `discourse-particles`, `spoken-fillers`, `fine-modification` | Enclitic *-że* noted under `discourse-particles` |
| G28 | Ellipsis, cohesion | `personal-pronouns-and-drop`, `written-cohesion`, `complex-sentence-architecture`, `colloquial-syntax` | |
| G29 | Honorifics, politeness | `pan-pani-formal`, `titles-and-address`, `vocative-in-address`, `polite-requests`, `indirect-politeness` | Grammaticalised as third-person address with *pan*, *pani*, *państwo* |
| G30 | Literary, archaic | `literary-forms-recognition`, `literary-and-journalistic-register`, `rare-and-literary-lexicon` | Recognition only |

### Pronunciation (P)

| # | Area | Covered by |
|---|---|---|
| P1 | Inventory, hard contrasts | `letter-sound-correspondence`, `sibilant-series`, `soft-consonants-and-i`, `y-vs-i-vowel`, `nasal-vowels`, `consonant-clusters` |
| P2 | Stress, length, tone | `penultimate-stress`, `stress-exceptions-and-variation`; no length or tone (N/A) |
| P3 | Connected speech | `voicing-assimilation`, `assimilation-across-words`, `nasal-vowel-variants`, `connected-speech-reductions` |
| P4 | Intonation | `question-intonation`, `intonation-patterns`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound, reading aloud | `letter-sound-correspondence`, `alphabet-and-spelling-aloud`, `reading-aloud-standard` |
| P6 | Regional accents | `regional-standard-pronunciation`, `dialect-pronunciation`, `regional-accents` |

### Vocabulary (V)

| # | Area | Covered by |
|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 present [V computed: the map's own statement, re-checked by id against `can-do.md` §2 in this session] |
| V2 | Cumulative lemma targets | Map, "Vocabulary targets per level" (~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+); rank bands in §4 here |
| V3 | Word formation, collocation | `diminutives`, `word-formation`, `word-building`, `verb-noun-collocations`, `prefixed-verbs-meaning` |
| V4 | Culture-bound vocabulary | `family-vocab`, `titles-and-address`, added: `holidays-and-customs-vocab`; food in `food-drink-vocab` |

### Register (R)

| # | Area | Covered by |
|---|---|---|
| R1 | Address, politeness | `pan-pani-formal`, `titles-and-address`, `vocative-in-address`, `polite-requests`, `formal-register`, `feminine-titles-and-forms` |
| R2 | Spoken vs written, online | `everyday-spoken-forms`, `informal-messages`, `spoken-vs-written-polish`, `everyday-colloquial-polish`, `online-tone-and-register` |
| R3 | Varieties, code-switching | `regional-standard-pronunciation`, `regions-and-regional-languages`, `social-meaning-of-variation`, `everyday-slang-and-loans` (English loans with Polish endings) |
| R4 | Strong language | `strong-language-awareness` (recognition only) |

### Script and orthography (S)

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | `letter-sound-correspondence`, `spelling-o-u-rz-z-ch-h`, `orthography-and-norm-points`; Latin script, no script track |
| S2 | Typing and input | added: `typing-polish-diacritics` |
| S3 | Reading aids and fading | N/A as a concept: Polish spelling is close to phonemic and stress is predictable. The only aids are an optional stress dot on the exceptions of `stress-exceptions-and-variation` and the softness hint of `soft-consonants-and-i`; both fade by B1 (§3) *(judgement)* |

### Language-specific needs beyond the checklist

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

---

## §2 Grammar and usage notes, per concept

225 blocks, one per concept id, by level then category, in map order. Recognition-only
concepts say so.

**Mastery evidence in engine terms (resolver, 9 Dec 2026).** Mastery is decided by one rule,
`MasteryRule` [V-doc: `ios/Okiri/Services/MasteryRule.swift`, header]: the engine's estimate at
the earn line (about 85%), correct answers on at least two days, both **recognition** (picking:
multiple choice, true/false, match) and **recall** (producing: typed fill-blank or translation, or
arranged tiles), and for a **grammar** concept one **productive use** (a typed answer, or correct
use in a Talk or Text scene judged by `SceneJudge`). A recognition-only concept (`productive ==
false`) is mastered on recognition alone, on two days. Say it is practice and proves nothing
[V-doc: `ios/Okiri/Services/FeedProving.swift`, header]. The feed proves concepts through the
same evidence (typed-recall cards, MC recognition, Talk and Text scenes), so a learner who only
scrolls can master every concept below. The shorthand in the "Mastery" lines maps onto that rule
as follows; **any percentage in a block is a content-QA target for the item set, not the mastery
threshold**:

| Shorthand in a block | Engine evidence | Feed card |
|---|---|---|
| recognition, discrimination, AXB, comprehension, listening item | recognition (MC or true/false; AXB is MC with three audio options) | MC recognition card |
| recall, dictation, transformation, derivation, tiles | recall (fill-blank, translation or tiles; dictation is typed fill-blank) | typed-recall card |
| production, free answers, "used in", role-play, rubric | productive use: a typed answer (tiles or fill-blank at A1, free typing from A2), or a Talk or Text scene judged against the block's frame | Talk or Text scene |
| SRS (vocabulary) | per-lemma cards supply recognition (MC) and recall (typed); the concept counts as mastered when its scope's core items reach the rule | tap-to-learn, then MC and typed cards |
| transcript match, read-aloud (pronunciation) | feedback only: Say it proves nothing; pronunciation concepts are proven by discrimination (recognition) items and are excluded from level-up (D8) | Say it (practice), MC discrimination |

So every grammar block below is proven by: recognition of the form in MC; recall of the form in a
fill-blank or tiles item; one productive use in a typed answer or a scene using the block's
frame. Vocabulary, phrasing and register blocks need recognition and recall (no productive use
is required by the rule; phrasing blocks use scenes for recall where the frame is a reply).

**Native-language contrasts.** The map's "Contrast notes per native language" are keyed to the
same ids and apply to the blocks below even where a block names no native language.

### A1

#### `noun-gender-and-endings` · A1 · grammar
- **Form:** masculine in a consonant; feminine in *-a* and some soft consonants (*-ść*, *-ń*); neuter in *-o*, *-e*, *-ę*, *-um*; masculine nouns in *-a* (*mężczyzna*, *kolega*) as exceptions.
- **Meaning and use:** gender drives every adjective, past-tense and pronoun form; masculine further splits into personal, animate and inanimate later.
- **Typical errors:** en, zh-Hans: no gender, so agreement is skipped; fr, es, pt-BR: transfer their own gender (Polish *-a* nouns are not all feminine in meaning); hi: two genders only.
- **Teach and test:** every noun card carries its gender colour; recognition (sort by ending), then agreement with *ten*, *ta*, *to*. Mastery: correct gender on 90% of new A1 nouns in agreement items.

#### `no-articles` · A1 · grammar
- **Form:** none; *ten*, *ta*, *to* and *jeden* are not articles.
- **Meaning and use:** definiteness comes from context and word order (known first, new last).
- **Typical errors:** en, es, fr, pt-BR, hi (via English): overusing *ten* for "the" and *jeden* for "a".
- **Teach and test:** one short contrast card; error-spotting items with surplus *ten* (recognition); tile-built noun phrases with no surplus *ten* (recall); a typed answer at A2 (productive). Mastery: per the rule; QA target no surplus demonstratives in five tile or fill-blank items.

#### `personal-pronouns-and-drop` · A1 · grammar
- **Form:** *ja*, *ty*, *on*, *ona*, *ono*, *my*, *wy*, *oni*, *one*.
- **Meaning and use:** the verb ending carries person; the pronoun appears for contrast or emphasis. *oni* for groups with at least one man, *one* otherwise.
- **Typical errors:** en, fr, zh-Hans: always state the pronoun (sounds emphatic); es, pt-BR: drop correctly (positive transfer).
- **Teach and test:** listening for person from the ending; production without pronoun. Mastery: pronoun omitted where neutral in 4 of 5 productions.

#### `byc-present` · A1 · grammar
- **Form:** *jestem*, *jesteś*, *jest*, *jesteśmy*, *jesteście*, *są*; negative existence *nie* with *ma* and the genitive.
- **Meaning and use:** identity, description, location; existence uses *jest* or *są*, its negation never *nie jest*.
- **Typical errors:** all: *nie jest* for "there isn't"; zh-Hans: omitting the copula before adjectives.
- **Teach and test:** paradigm as a chant first (it is irregular and frequent); contrast card for existence versus negated existence. Mastery: all six forms in recall; correct negated existence in context.

#### `to-jest-and-instrumental-chunks` · A1 · grammar
- **Form:** *to* with the nominative for pointing; *być* with the instrumental (*-em*, *-ą*) for roles and jobs.
- **Meaning and use:** two "is" frames; *to* identifies, *być* with instrumental classifies.
- **Typical errors:** all: nominative after *jestem*; en: an article inserted.
- **Teach and test:** learnt as the learner's own job chunk at onboarding; the case is explained at A2 (`instrumental-case-full`). Mastery: the learner's own job and one other in correct form.

#### `present-conjugation-types` · A1 · grammar
- **Form:** *-m/-sz* type (*-am*, *-asz*); *-ę/-isz, -ysz* type; *-ę/-esz* type including *-uję* from *-ować*.
- **Meaning and use:** the 1sg and 2sg forms predict the rest; *-ować* verbs are the largest productive class.
- **Typical errors:** en, zh-Hans: one form for all persons; all: *-ować* conjugated as *-owam*.
- **Teach and test:** verbs taught with 1sg and 2sg as their citation; ending tiles. Mastery: correct person ending across the three types in 20 items.

#### `negation-nie-and-double` · A1 · grammar
- **Form:** *nie* before the verb (written apart from verbs); negative concord with *nikt*, *nic*, *nigdy*, *nigdzie*.
- **Meaning and use:** each negative word plus *nie* on the verb; never a single negative.
- **Typical errors:** en, zh-Hans, hi: dropping *nie* when *nic* is present; es, pt-BR, fr: close transfer (positive).
- **Teach and test:** contrast with English single negation; production with two negatives. Mastery: concord kept in 5 of 5 items.

#### `case-system-intro` · A1 · grammar
- **Form:** case names with their question words: nominative *kto/co*, genitive *kogo/czego*, dative *komu/czemu*, accusative *kogo/co*, instrumental *(z) kim/czym*, locative *o kim/o czym*, vocative.
- **Meaning and use:** orientation only: endings mark role; prepositions and verbs choose the case.
- **Typical errors:** learners try to memorise tables first and stall.
- **Teach and test:** one card and a map of the chunks to come; no test beyond a recognition check that the ending changes meaning. Mastery: none counted on its own *(judgement)*; it unlocks the chunk concepts.

#### `nominative-plural-basic` · A1 · grammar
- **Form:** *-y*, *-i*, *-e*, *-a* (neuter); irregular *ludzie*, *dzieci*.
- **Meaning and use:** non-virile plurals for things, animals and mixed or female groups.
- **Typical errors:** all: *-s* or no ending; choosing *-y* after *k* or *g* (needs *-i*).
- **Teach and test:** spelling rule *k/g* + *-i*; recognition then recall. Mastery: 80% correct on unseen A1 nouns.

#### `accusative-singular` · A1 · grammar
- **Form:** feminine *-a* → *-ę*; masculine animate gains *-a*; masculine inanimate and neuter unchanged; adjectives *-ą* (f).
- **Meaning and use:** direct objects of *mieć*, *lubić*, *chcieć*, *kupić*, *widzieć*.
- **Typical errors:** en, zh-Hans, fr: no change; all: animate *-a* forgotten for people and pets.
- **Teach and test:** stem plus ending tiles; contrast pairs animate and inanimate. Mastery: per the rule, with recall and the productive use in tile or fill-blank items at A1 (free typing from A2).

#### `genitive-of-negation` · A1 · grammar
- **Form:** negated verb + genitive object (*-a*, *-u*, *-y*, *-i*); *nie* with *ma* + genitive.
- **Meaning and use:** obligatory in standard speech; met first in high-frequency chunks.
- **Typical errors:** all: the accusative kept under negation.
- **Teach and test:** chunks first, then transformation items (affirmative to negative). Mastery: genitive under negation in 4 of 5 transformations; native-like chunks in speech.

#### `adjective-agreement-basic` · A1 · grammar
- **Form:** *-y/-i* (m), *-a* (f), *-e* (n) in the nominative; *-ą* feminine and *-ego* animate masculine in the accusative.
- **Meaning and use:** adjectives precede the noun in neutral order and agree in gender, number, case.
- **Typical errors:** fr, es, pt-BR: placing the adjective after the noun; all: *-y* after *k*, *g*.
- **Teach and test:** agreement tiles; colour words as first set. Mastery: agreement right in 85% of noun phrases.

#### `possessives-moj-twoj` · A1 · grammar
- **Form:** *mój*, *twój*, *nasz*, *wasz* agree; *jego*, *jej*, *ich* invariable.
- **Meaning and use:** the agreeing set behaves like adjectives; the invariable set like genitives.
- **Typical errors:** all: making *jego* or *jej* agree; fr: agreeing with possessor, not possessed.
- **Teach and test:** contrast card agreeing vs invariable; family cards. Mastery: 4 of 5 correct in family descriptions.

#### `demonstratives-ten-ta-to` · A1 · grammar
- **Form:** *ten*, *ta*, *to*; *tamten*, *tamta*, *tamto*; accusative *tę* (written norm) beside spoken *tą*.
- **Meaning and use:** this or that, often a weak "the"; *to* also the pointing pronoun.
- **Typical errors:** en: overuse as an article; all: *ta* left unchanged in the accusative.
- **Teach and test:** pointing tasks with images; *tę* required in writing, *tą* accepted in speech *(judgement)*. Mastery: correct gender and case in 8 of 10.

#### `yes-no-questions-czy` · A1 · grammar
- **Form:** *czy* at the start; intonation-only questions; answers *tak*, *nie*, spoken *no*; tags *prawda?*, *nie?*.
- **Meaning and use:** *czy* is standard in writing and careful speech; rising intonation dominates casual speech; tags seek agreement.
- **Typical errors:** en: inverting subject and verb; all: reading *no* as negative.
- **Teach and test:** listening item for *no* as "yes"; written questions with *czy*. Mastery: forms questions both ways; understands *no* in context.

#### `question-words` · A1 · grammar
- **Form:** *co*, *kto*, *gdzie*, *skąd*, *dokąd*, *kiedy*, *jak*, *ile*, *dlaczego*, *czemu*, *który*, *jaki*, *czyj*.
- **Meaning and use:** *dokąd* (where to) is often replaced by *gdzie* in speech; *czemu* is the casual why; *który* selects, *jaki* asks for a quality.
- **Typical errors:** en: *który* versus *jaki* confused; all: *ile* without the genitive.
- **Teach and test:** answer-matching items; *gdzie* for direction accepted. Mastery: comprehension of all; production of the first nine.

#### `locative-basic` · A1 · grammar
- **Form:** *w*/*we*, *na* + locative (*-e* with stem change, *-u*, *-i*/*-y*), as chunks.
- **Meaning and use:** static location; *na* for open spaces, events, institutions by convention (*poczta*, *uczelnia*, *dworzec*).
- **Typical errors:** all: *w* for every place; endings guessed.
- **Teach and test:** place cards list *w* or *na* with the location form; no paradigm yet. Mastery: 10 high-frequency place chunks recalled.

#### `motion-to-places` · A1 · grammar
- **Form:** *do* + genitive; *na* + accusative; for people, *u* + genitive for at someone's place and *do* + genitive for going to a person (contrast taught at A2).
- **Meaning and use:** direction pairs with `locative-basic`: places that take *na* for location take *na* for direction.
- **Typical errors:** all: locative after motion verbs; en: *do* read as "do".
- **Teach and test:** paired cards (where / where to); listening for the difference. Mastery: correct pair for 8 of 10 places.

#### `genitive-after-quantities` · A1 · grammar
- **Form:** *ile*, *dużo*, *mało*, *trochę* + genitive; numbers: 1 agrees (*złoty*); a number whose last digit is 2–4, except 12–14, takes the nominative plural (*złote*: 2–4, 22–24, 32–34, 102…); every other number from 5 up, including 12–14 and compounds ending in 1 (21, 31), takes the genitive plural (*złotych*).
- **Meaning and use:** prices, shopping, counting people.
- **Typical errors:** all: nominative plural after five; *złote* versus *złotych* confused; teens (12–14) treated like 2–4; 22–24 treated like 5+; 21 treated like 1.
- **Teach and test:** price chunks with *złoty* forms; listening at the checkout. Mastery: per the rule; items cover 1, 2–4, 5–21 (incl. 12–14) and 22–24.

#### `instrumental-z` · A1 · grammar
- **Form:** *z*/*ze* + instrumental (*-em*, *-ą*); *ze* before some clusters and in *ze* with *mną*.
- **Meaning and use:** accompaniment and food combinations; also "from" with genitive later, which learners must keep apart.
- **Typical errors:** all: genitive after *z* meaning "with".
- **Teach and test:** chunks (with a friend, with milk) as labels; minimal contrast with *z* + genitive at A2. Mastery: 4 of 5 accompaniment chunks.

#### `vocative-in-address` · A1 · grammar
- **Form:** *-e* (with stem change), *-u*, *-o* (fem.), *-iu* or *-u* for soft and diminutive names; *panie* as the vocative of *pan*.
- **Meaning and use:** direct address; obligatory with *pan* plus name or title; casual address with a nominative first name accepted.
- **Typical errors:** all: no vocative with *pan*; overgeneralising *-e* to feminine names.
- **Teach and test:** listening first (*panie* ranks 118 [V-doc: map, OpenSubtitles ranks]); production for the learner's contacts. Mastery: vocative with *pan*/*pani* in 4 of 5 address items.

#### `modal-verbs` · A1 · grammar
- **Form:** *chcieć*, *móc*, *musieć*, *mieć* (be supposed to); impersonal *trzeba*, *można* + infinitive.
- **Meaning and use:** wants, ability or permission, obligation; *trzeba* is the everyday "one has to".
- **Typical errors:** en: *móc* versus *umieć* (know how) confused; all: conjugating after *trzeba*.
- **Teach and test:** modal plus infinitive frames; contrast card *móc*/*umieć*. Mastery: correct frame in 5 situations.

#### `lubic-and-podobac-sie` · A1 · grammar
- **Form:** *lubić* + accusative or infinitive; *podobać się* with dative experiencer; *smakować* with dative.
- **Meaning and use:** general liking versus appeal on sight versus taste.
- **Typical errors:** es, pt-BR, fr: *gustar*-type transfer to *lubić*; en: subject and object of *podobać się* reversed.
- **Teach and test:** picture tasks splitting the three; recognition then production. Mastery: right verb for 4 of 5 situations.

#### `reflexive-sie` · A1 · grammar
- **Form:** *się*, a clitic; never first in the clause; usually next to its verb, before or after it; clause-final after the verb is normal (the *nazywać się* type in short answers). It is not a strict second-position clitic.
- **Meaning and use:** inherent reflexives (*nazywać się*, *uczyć się*), true reflexives, and later impersonal and reciprocal uses.
- **Typical errors:** en: omitting it; all: *się* put first in the clause, or separated far from its verb in a short clause.
- **Teach and test:** verbs learnt with *się* as part of the citation; placement tiles. Mastery: *się* present and well placed in 4 of 5.

#### `past-tense-gender` · A1 · grammar
- **Form:** *-łem*, *-łam*, *-łeś*, *-łaś*, *-ł*, *-ła*, *-ło*; stem alternations: *-a-* → *-e-* only before the virile *-li* (*miał*, *mieli*; *chciał*, *chcieli*), *ą*/*ę* in *-ął*/*-ęła* verbs (*wziął*, *wzięła*), *ó*/*o* in the masculine singular (*mógł*, *mogła*); see `virile-plural`.
- **Meaning and use:** one past tense; the speaker's gender shows in the first person, the listener's in the second.
- **Typical errors:** all: the masculine as default for female learners; en: forgetting the person ending.
- **Teach and test:** the learner's own gender from onboarding; listening for the addressee's gender. Mastery: own-gender forms 90% right.

#### `imperative-basic` · A1 · grammar
- **Form:** frequent 2sg imperatives as chunks; *proszę* + infinitive; *niech* + *pan*/*pani* + 3sg.
- **Meaning and use:** instructions, invitations and polite commands in service.
- **Typical errors:** en: bare infinitive as a command to friends (sounds officious); all: *ty* imperative to strangers.
- **Teach and test:** recognition in signs and instructions; chunk production. Mastery: understands 10 common commands; produces 3 polite ones.

#### `motion-verbs-isc-jechac` · A1 · grammar
- **Form:** *iść* (*idę*, *idziesz*), *jechać* (*jadę*, *jedziesz*); futures *pójdę*, *pojadę*.
- **Meaning and use:** on foot versus by vehicle, a distinction English does not make.
- **Typical errors:** en, es, fr, pt-BR: *iść* for any travel; zh-Hans: close bridge (*zǒu* vs *zuò chē*).
- **Teach and test:** picture choice items (walking vs vehicle). Mastery: right verb in 9 of 10.

#### `conjunctions-i-a-ale` · A1 · grammar
- **Form:** *i*, *a*, *ale*, *albo*, *lub*; *też*, *także*.
- **Meaning and use:** *a* is the light contrast or topic shift, *ale* a real "but"; *albo* everyday, *lub* written.
- **Typical errors:** all: *i* where *a* is needed in contrasts.
- **Teach and test:** choose-the-connector items in pairs of clauses. Mastery: *a*/*ale*/*i* right in 8 of 10.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** about 300 lemmas of people, objects and daily life from frequency bands 1–1,000 (§4).
- **Entry data:** lemma, gender (and animacy for masculine), nominative plural, the locative with *w*/*na* when a place, aspect partner for verbs, stress if exceptional.
- **Typical errors:** gender guessed from meaning rather than ending.
- **Teach and test:** tap-to-learn in clips; recall with gender. Mastery: per-lemma SRS.

#### `numbers-time` · A1 · vocabulary
- **Scope:** 0–1,000, *dwa*/*dwie*, *złoty* with its three forms, age with *lat*, clock times as fixed chunks (*o* + ordinal, taught as a system in `ordinals-and-dates`, A2).
- **Entry data:** each numeral with its case behaviour (1; last digit 2–4 except 12–14; everything else from 5).
- **Typical errors:** cardinal for clock times; *lata* for ages from 5 to 21 and for 25–31 (*lat*), but *lata* for 22–24.
- **Teach and test:** dictation of prices and times (typed recall); listening at speed (recognition). Mastery: per the rule; QA target 90% on dictation.

#### `family-vocab` · A1 · vocabulary
- **Scope:** close and extended family (~30 lemmas) plus affectionate forms *mama*, *tata*, *babcia*, *dziadek*, *ciocia*, *wujek*.
- **Entry data:** gender, vocative, virile plural where relevant (*bracia*, *rodzice*).
- **Typical errors:** *rodzice* (parents) read as "relatives" (*krewni*).
- **Teach and test:** family-tree tasks with possessives. Mastery: SRS.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** ~60 lemmas from menus and shopping, including mass nouns used in the genitive (*chleb*, *mleko*).
- **Entry data:** gender, accusative and genitive singular.
- **Typical errors:** accusative versus partitive genitive after *poproszę*.
- **Teach and test:** ordering chunks; menu reading. Mastery: SRS plus a correct order.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, objects (~50 lemmas).
- **Entry data:** gender, locative with *w*/*na*.
- **Typical errors:** *w* versus *na* for surfaces.
- **Teach and test:** where-is items. Mastery: SRS.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** 12 basic colours as adjectives.
- **Entry data:** three gender forms, virile plural forms later.
- **Typical errors:** invariable colour words.
- **Teach and test:** agreement drills with clothing. Mastery: agreement in 9 of 10.

#### `body-vocab` · A1 · vocabulary
- **Scope:** ~35 lemmas, with the irregular plurals *ręce*, *oczy*, *uszy*.
- **Entry data:** gender, irregular plural.
- **Typical errors:** regular plural forms for these nouns.
- **Teach and test:** pain frames with *boli*. Mastery: SRS.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** ~30 lemmas; plural-only nouns (*spodnie*, *okulary*).
- **Entry data:** gender or plural-only flag.
- **Typical errors:** singular agreement with plural-only nouns.
- **Teach and test:** shopping role-plays. Mastery: SRS.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** ~25 lemmas; subjectless verbs (*pada*, *grzmi*) and predicative adverbs (*zimno*, *ciepło*).
- **Entry data:** verb or adverb flag.
- **Typical errors:** a dummy subject inserted.
- **Teach and test:** forecast listening. Mastery: SRS.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** ~40 shops and services as on signs.
- **Entry data:** gender, *w* or *na*, location form.
- **Typical errors:** wrong preposition for *poczta*, *dworzec*.
- **Teach and test:** sign reading items. Mastery: SRS.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *prosto*, *w lewo*, *w prawo*, *na lewo*, *na prawo*, *obok*, *naprzeciwko* (~20 items), as fixed chunks; *za* and *przed* with location or direction are taught in `two-way-prepositions` (B1), and the cases behind *obok* at A2 (`genitive-case`).
- **Entry data:** the chunk as a unit; case named but not drilled at A1.
- **Typical errors:** treating *w lewo* and *na lewo* as fully interchangeable: *w lewo* is the usual turning direction; *na lewo* also gives the side or location (on the left).
- **Teach and test:** map tasks; recognition and recall of the chunks only. Mastery: per the rule; QA target a 3-step route followed by audio.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** ~40 jobs with established feminine forms.
- **Entry data:** masculine and feminine form, instrumental for *jestem*.
- **Typical errors:** masculine only for women.
- **Teach and test:** onboarding job; matching. Mastery: own job in correct gender and case.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** 7 days, 12 months (Slavic names), 4 seasons; lower case; a date as a fixed chunk (day ordinal in *-ego* + month in the genitive, the *stycznia* type) for the learner's birthday and today.
- **Entry data:** gender, *w*/*we* + accusative for days (`accusative-singular`), *w* + locative for months, the genitive month form.
- **Typical errors:** capitals (en, fr); Latin month names; nominative month in a date.
- **Teach and test:** calendar items (recognition); typing one's own birth date chunk (recall). Mastery: per the rule on days, months and the two date chunks; date dictation in general is proven in `ordinals-and-dates` (A2).

#### `common-adjectives` · A1 · vocabulary
- **Scope:** ~80 frequent adjectives, including colloquial *fajny*.
- **Entry data:** three gender forms, virile plural, comparative.
- **Typical errors:** *-y* versus *-i* after *k*, *g*.
- **Teach and test:** describing pictures. Mastery: SRS.

#### `common-verbs` · A1 · vocabulary
- **Scope:** top ~150 verbs from bands 1–1,000.
- **Entry data:** conjugation type with 1sg and 2sg, aspect and partner, government (case or preposition).
- **Typical errors:** aspect partner treated as a synonym.
- **Teach and test:** tap-to-learn with the pair shown. Mastery: SRS.

#### `letter-sound-correspondence` · A1 · pronunciation
- **Contrast:** digraphs *cz*, *sz*, *rz*, *ch*, *dz*, *dż*, *dź*; *ó* = *u*; *rz* = *ż* (after voiceless: [ʂ]); *ł* = [w]; *w* = [v]; *h* = *ch* = [x].
- **Scoring:** proven by recognition (hear a word, choose its spelling; see a spelling, choose its audio); read-aloud with ASR transcript is feedback only (§3).
- **Minimal-pair families:** *ł* vs *l*; *w* vs *ł* read by English speakers.
- **Teach and test:** letter-to-sound cards with audio; read-aloud of 30 words as practice. Mastery: QA target 90% on sound-to-spelling choice items.

#### `sibilant-series` · A1 · pronunciation
- **Contrast:** dental *s z c dz*, retroflex *sz ż/rz cz dż*, alveolo-palatal *ś ź ć dź*.
- **Scoring:** discrimination items (AXB, minimal-pair choice) prove it; production is feedback only until phoneme scoring exists (§3).
- **Minimal-pair families:** dental vs retroflex vs alveolo-palatal for each of the four manners.
- **Teach and test:** discrimination first (AXB), then production practice. Mastery: QA target 85% discrimination.

#### `soft-consonants-and-i` · A1 · pronunciation
- **Contrast:** softness spelled by acute (*ś*, *ć*, *ń*, *ź*, *dź*) before consonants and word-finally, by *i* before vowels (*si*, *ci*, *ni*, *zi*, *dzi*); *ki*, *gi* palatalised.
- **Scoring:** reading-choice and discrimination items; transcript feedback only (§3).
- **Minimal-pair families:** *n* vs *ń*; *s* vs *ś* before vowels.
- **Teach and test:** reading items where *i* is not a vowel. Mastery: correct reading of *i* as softness in 9 of 10.

#### `y-vs-i-vowel` · A1 · pronunciation
- **Contrast:** *y* [ɨ] versus *i* [i].
- **Scoring:** discrimination items; transcript feedback only, since ASR often "hears" the difference through spelling (§3).
- **Minimal-pair families:** *y*/*i* after hard versus soft consonants.
- **Teach and test:** discrimination, then minimal-pair reading. Mastery: 80% discrimination.

#### `nasal-vowels` · A1 · pronunciation
- **Contrast:** *ą*, *ę* nasal before fricatives; vowel + nasal consonant before stops; final *ę* oral in speech.
- **Scoring:** feedback only for realisations; transcript checks the word.
- **Minimal-pair families:** *ę* vs *e* at word end (meaning carried by context).
- **Teach and test:** listening first; accept final *e*. Mastery: recognition in 9 of 10.

#### `penultimate-stress` · A1 · pronunciation
- **Contrast:** stress on the second-last syllable, shifting with suffixes.
- **Scoring:** feedback only today; stress detection later.
- **Minimal-pair families:** none lexical; stress-shift pairs (singular vs case form).
- **Teach and test:** clap-and-say; stress marks on early cards. Mastery: QA target 85% on "which syllable is stressed" choice items; comparison against the TTS model line is feedback only, not counted.

#### `voicing-assimilation` · A1 · pronunciation
- **Contrast:** final devoicing; regressive voicing in clusters; progressive devoicing of *w* and *rz* after voiceless consonants.
- **Scoring:** feedback only (transcript cannot see it).
- **Minimal-pair families:** homophones by devoicing (word-final *-d*/*-t*).
- **Teach and test:** dictation that exposes spelling vs sound. Mastery: dictation accuracy.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names including the diacritic letters; spelling an email (*małpa* for @, *kropka* for .).
- **Scoring:** recognition (hear a spelled-out sequence, choose the written form); spelling aloud is practice, transcript feedback only.
- **Minimal-pair families:** *ż* vs *ź* names.
- **Teach and test:** spell own name and email aloud (practice); dictation of spelled-out names (typed recall). Mastery: per the rule on the choice and dictation items.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** rise on yes/no questions without *czy*; fall on wh-questions.
- **Scoring:** feedback only.
- **Minimal-pair families:** statement vs intonation question with identical words.
- **Teach and test:** listening: question or statement. Mastery: 85% discrimination.

#### `typing-polish-diacritics` · A1 · pronunciation
- **Contrast:** nine letters (*ą ć ę ł ń ó ś ź ż*); iOS long press; the Polish programmer's layout (right Alt + base letter; *ż* on Alt+*z*, *ź* on Alt+*x*).
- **Scoring:** exact match in formal tasks; informal answers without diacritics restored and accepted with a note when unambiguous [V-doc: `docs/languages/pl.md` §2.3].
- **Typical errors:** *ż*/*ź* swapped on desktop; combining marks from some keyboards (normalised to NFC).
- **Teach and test:** one input card at onboarding; key-row in answer fields. Mastery: none counted *(judgement: a skill, not knowledge)*; diacritics accuracy tracked.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings, forms, classes.
- **Frame:** *nazywać się* or *mieć na imię*; *jestem* + instrumental job; *mieszkać* + *w* locative; *mieć* + *lat*.
- **Register boundary:** *ty* with peers, *pan*/*pani* with officials and older adults.
- **Teach and test:** guided self-introduction; role-play both registers. Mastery: 6 facts given in one turn.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** small talk, online profiles.
- **Frame:** *lubić*, *nie lubić* + genitive, *podobać się*, *uwielbiać*, *nienawidzić* + genitive.
- **Register boundary:** neutral.
- **Teach and test:** preference surveys. Mastery: three likes and dislikes with correct case.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** shop, café, kiosk, ticket app.
- **Frame:** *poproszę* + accusative or genitive; *chciałbym*/*chciałabym*; *ile* with *kosztować*; the uses of *proszę*.
- **Register boundary:** *pan*/*pani* to staff by default.
- **Teach and test:** checkout role-play. Mastery: a complete transaction.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short posts, reactions, simple forms.
- **Frame:** past tense with gender; form labels (*imię*, *nazwisko*, *data urodzenia*).
- **Register boundary:** informal; a post without diacritics is accepted with a note when the restoration is unambiguous; form fields are graded with diacritics (`typing-polish-diacritics`, A1).
- **Teach and test:** write a 2-line post in a Text scene; fill a form (typed recall). Mastery: per the rule; the scene judge checks the post is understandable and in the learner's gender.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price or place.
- **Frame:** numbers, *o* + locative for times, *w*/*na* locative.
- **Register boundary:** neutral.
- **Teach and test:** read a sign, tell a friend. Mastery: 4 of 5 facts relayed correctly.

#### `greetings-politeness` · A1 · register
- **Situation:** all daily contact.
- **Frame:** *dzień dobry* (day, formal and neutral), *dobry wieczór*, *cześć*, *hej*, *do widzenia*, *na razie*, *pa*, *dziękuję*, *dzięki*, *proszę*, *przepraszam*.
- **Register boundary:** *cześć* only with *ty*-relationships; *dzień dobry* doubles as hello.
- **Teach and test:** choose-the-greeting items by person and time. Mastery: 9 of 10.

#### `pan-pani-formal` · A1 · register
- **Situation:** strangers, service, work, older people.
- **Frame:** *pan*, *pani*, *państwo* + 3rd-person verb; *proszę pana*/*pani* (genitive) to get attention.
- **Register boundary:** *wy* to one person is regional or dated; the older or senior person offers *ty* (*przejście na ty*).
- **Typical errors:** fr, es: *wy* as polite singular; en: *ty* to everyone.
- **Teach and test:** register sorting; conversion items *ty* ↔ *pan*. Mastery: correct address in 9 of 10 scenarios.

#### `everyday-spoken-forms` · A1 · register
- **Situation:** everything heard in clips.
- **Frame:** *no*, *dobra*, *spoko*, *dzięki*, *czemu*, *gdzie* for direction, final *ę* as *e*.
- **Register boundary:** accepted in informal tasks; flagged (not wrong) in formal ones from B1.
- **Teach and test:** listening first (recognition: what *no* or *dobra* does in a clip); recall by choosing and typing the fitting particle as a reply in an informal chat item. Mastery: per the rule (recognition and recall; not grammar, so no productive use required).

### A2

#### `aspect-pairs` · A2 · grammar
- **Form:** perfective by prefix (*z-*, *na-*, *po-*, *prze-*), by suffix change (*-ywać/-iwać*, *-ać* vs *-ić*), by suppletion (*brać*/*wziąć*, *mówić*/*powiedzieć*).
- **Meaning and use:** imperfective for process, repetition, background; perfective for a single completed result. Perfective has no present.
- **Typical errors:** en: perfective for "was doing"; es, pt-BR, fr: imperfect/preterite mapping over-trusted; zh-Hans: *le* equated with perfective.
- **Teach and test:** pairs as one card; timeline tasks; aspect-choice tiles. Mastery: correct aspect in 80% of narrative items.

#### `future-tense` · A2 · grammar
- **Form:** *będę* + imperfective infinitive or *-ł* form; perfective present form = future.
- **Meaning and use:** both compound variants are standard; perfective future for one result.
- **Typical errors:** all: *będę* + perfective; en: present of perfective read as present; es, pt-BR, fr: a synthetic future sought for imperfectives.
- **Teach and test:** plan items with aspect choice. Mastery: 80% correct.

#### `genitive-case` · A2 · grammar
- **Form:** sg *-a*/*-u* (masc., lexical), *-y*/*-i* (fem.), *-a* (neut.).
- **Meaning and use:** possession, after *do*, *z* (from), *od*, *u*, *bez*, *dla*, *obok*, after negation and quantities.
- **Typical errors:** all: *-a* vs *-u* for masculine inanimates (learn per noun); en, zh-Hans: possession by word order (*Anna dom*); es, pt-BR, fr: *de* calqued as *od*.
- **Teach and test:** endings with every new masculine noun; preposition sorting. Mastery: 80% correct endings.

#### `dative-case` · A2 · grammar
- **Form:** sg *-owi* (masc.; *-u* for a few: *bratu*, *ojcu*), *-e*/*-i*/*-y* (fem.) with alternation, *-u* (neut.).
- **Meaning and use:** recipient, beneficiary, experiencer; after *dzięki*, *wbrew*, *ku*, *przeciw*.
- **Typical errors:** all: accusative for recipient; en: *to* calqued as *do*; hi: *ko* maps well to the dative (positive).
- **Teach and test:** give and help frames. Mastery: 75% correct.

#### `locative-case-full` · A2 · grammar
- **Form:** *-e* with alternation (hard stems), *-u* (soft, velar masc. and neut.), *-i*/*-y* (fem. soft).
- **Meaning and use:** after *w*, *na*, *o*, *przy*, *po*.
- **Typical errors:** *-e* without the stem change.
- **Teach and test:** paired with `consonant-alternations`. Mastery: 80% correct.

#### `consonant-alternations` · A2 · grammar
- **Form:** *r*→*rz*, *t*→*ci*, *d*→*dzi*, *s*→*si*, *k*→*c*, *g*→*dz*, *ch*→*sz*, *ł*→*l*; vowel *a*→*e*, *o*→*e*, *o*→*ó*, *ę*→*ą*.
- **Meaning and use:** predictable stem changes across locative, dative, virile plural, comparatives and verbs.
- **Typical errors:** all: no change, or the change applied to the wrong ending.
- **Teach and test:** one table, revisited from each case; generation items. Mastery: change applied in 75% of unseen stems.

#### `instrumental-case-full` · A2 · grammar
- **Form:** sg *-em* (masc., neut.), *-ą* (fem.).
- **Meaning and use:** with, means of transport, after *być*/*zostać*, after *przed*, *za*, *nad*, *pod*, *między* (location).
- **Typical errors:** nominative after *być* with nouns; en, es, fr, pt-BR: *by* or *en*/*em* calqued with *z* or *w* for transport (instead of bare instrumental).
- **Teach and test:** transport and job items. Mastery: 85%.

#### `pronoun-case-forms` · A2 · grammar
- **Form:** long and short forms (*mnie*/*mi*, *ciebie*/*cię*/*ci*, *jego*/*go*, *jemu*/*mu*); *n-* forms after prepositions (*niego*, *niej*, *nim*, *nich*).
- **Meaning and use:** short forms are unstressed clitics; long forms for emphasis and after prepositions.
- **Typical errors:** all: short form after a preposition; long form unemphasised.
- **Teach and test:** pronoun substitution items. Mastery: 80%.

#### `virile-plural` · A2 · grammar
- **Form:** *oni*/*one*; past *-li*/*-ły*; adjectives *-i*/*-y* with alternation; nouns *-i*, *-y*, *-owie*.
- **Meaning and use:** groups with at least one man take virile forms; everything else non-virile.
- **Typical errors:** all: non-virile for mixed groups; en: unaware of the split.
- **Teach and test:** picture groups sorted; past-tense agreement. Mastery: 85% on group descriptions.

#### `plural-cases-basic` · A2 · grammar
- **Form:** locative *-ach*, instrumental *-ami* (*-mi* few), dative *-om*.
- **Meaning and use:** nearly uniform across genders, so easy wins.
- **Typical errors:** singular endings in plural phrases.
- **Teach and test:** chunk then rule. Mastery: 85%.

#### `adjective-declension-singular` · A2 · grammar
- **Form:** *-ego*, *-emu*, *-ym* (m/n); *-ej*, *-ą* (f); surnames in *-ski*/*-ska*.
- **Meaning and use:** agreement through all singular cases.
- **Typical errors:** *-ą* vs *-ej* confused.
- **Teach and test:** noun-phrase tiles. Mastery: 80%.

#### `motion-verbs-determinate` · A2 · grammar
- **Form:** *iść*/*chodzić*, *jechać*/*jeździć*, *lecieć*/*latać*, *nieść*/*nosić*; prefixes *przy-*, *wy-*, *w-*, *po-*, *od-*, *do-*, *prze-*, *z-*.
- **Meaning and use:** one-way now versus habitual or round trips; prefixed forms form aspect pairs with *-chodzić*.
- **Typical errors:** *iść* for habitual going; en, es, fr, pt-BR: one verb for go, so the determinate/indeterminate split is new; zh-Hans: a partial bridge in *qù*/*zǒu* versus *zuò chē*.
- **Teach and test:** timeline pictures; prefix-meaning matching. Mastery: 75%.

#### `comparative-superlative` · A2 · grammar
- **Form:** *-szy*, *-ejszy*; *naj-*; *bardziej*, *najbardziej*; suppletive *lepszy*, *gorszy*, *większy*, *mniejszy*; *niż*, *od* + genitive; equality *tak*… *jak*, *taki sam*.
- **Meaning and use:** synthetic for short adjectives, analytic for long or participial ones.
- **Typical errors:** double comparatives; *od* without the genitive; en: *more* + long adjective over-used with short ones; es, pt-BR, fr: analytic *bardziej* for everything.
- **Teach and test:** comparison of products and places. Mastery: 80%.

#### `dative-experiencer` · A2 · grammar
- **Form:** dative + predicative adverb or reflexive verb (*mi*, *ci*, *mu*, *jej*).
- **Meaning and use:** feelings and states without a nominative subject.
- **Typical errors:** en, fr, es: nominative *ja* inserted.
- **Teach and test:** feelings cards. Mastery: 4 of 5 states expressed.

#### `subordinators-basic` · A2 · grammar
- **Form:** *że*, *bo*, *ponieważ*, *kiedy*, *gdy*, *jak*, *jeśli*, *jeżeli*; comma before them; *żeby*/*aby* + infinitive for purpose with the same subject, as a chunk (*żeby* ranks 77 in the subtitle list [V computed]).
- **Meaning and use:** *bo* is casual and never first; *ponieważ* is written and may lead; *żeby* with a different subject waits for `zeby-clauses` (B1).
- **Typical errors:** *bo* at sentence start; missing comma.
- **Teach and test:** clause-joining items. Mastery: 80% with comma.

#### `conditional-polite` · A2 · grammar
- **Form:** *chciałbym*/*chciałabym*, *mógłby*/*mogłaby* (pan/pani) as chunks.
- **Meaning and use:** politeness in requests.
- **Typical errors:** masculine form by female learners; *-bym* split wrongly.
- **Teach and test:** request role-plays. Mastery: 3 polite requests in own gender.

#### `numerals-and-case` · A2 · grammar
- **Form:** 1 agrees; a number whose last digit is 2–4, except 12–14, + nominative plural (2–4, 22–24, 32–34…); every other number from 5 up, including 12–14 and compounds ending in 1 (21, 31…), + genitive plural, with a neuter singular verb when the numeral is the subject; *dwa*/*dwie*/*dwaj*/*dwóch*.
- **Meaning and use:** counting people and things; ages; prices.
- **Typical errors:** plural verb with 5+ subjects; *dwa* with feminine nouns; 12–14 treated like 2–4 and 22–24 like 5+; en, es, pt-BR, fr: number agreement copied from the native language (plural verb after every number above one).
- **Teach and test:** counting pictures of groups. Mastery: 75%.

#### `time-expressions` · A2 · grammar
- **Form:** *w* + accusative (days), *o* + locative (clock), *za* + accusative (in), *temu* (ago), *od*… *do* + genitive, *przez* + accusative (duration).
- **Meaning and use:** scheduling and narrating.
- **Typical errors:** *w* with clock times; *przez* vs *za*.
- **Teach and test:** calendar tasks. Mastery: 80%.

#### `relative-ktory` · A2 · grammar
- **Form:** *który*, *która*, *które*, *którzy* in all cases; spoken *co*.
- **Meaning and use:** gender and number from the head noun, case from the relative clause.
- **Typical errors:** case copied from the head noun; en: relative left out (*the man I saw*); zh-Hans: relative clause placed before the noun.
- **Teach and test:** sentence-combining tiles (learner's own words). Mastery: 75%.

#### `diminutives` · A2 · grammar
- **Form:** *-ek*, *-ik*, *-ka*, *-ko*, *-eczek*, *-eczka*, *-uś*, *-unia*; name diminutives.
- **Meaning and use:** smallness, affection, politeness softening; extremely frequent in service speech.
- **Typical errors:** reading diminutives as different words; overusing them with strangers in formal settings.
- **Teach and test:** pair with base words; recognition first, then forming the diminutive of known bases (*kawa* → *kawka* type) in fill-blank (recall) and in a typed answer or café scene (productive). Mastery: per the rule; productive items use only transparent, frequent bases.

#### `imperative-full-and-niech` · A2 · grammar
- **Form:** 2sg from the 3sg present stem: zero, *-j*, *-ij*/*-yj*; 1pl *-my*; 2pl *-cie*; *niech* + 3rd person; *oby* recognised.
- **Meaning and use:** commands, suggestions (*-my*), wishes and polite indirect commands (*niech*).
- **Typical errors:** imperative built from the infinitive; aspect ignored (see B1).
- **Teach and test:** derive from 3sg; instruction-writing tasks. Mastery: 75% formation.

#### `powinien-should` · A2 · grammar
- **Form:** *powinienem*, *powinnam*, *powinieneś*, *powinnaś*, *powinien*, *powinna*, *powinno*, *powinni*, *powinny*; *powinno się*.
- **Meaning and use:** advice and expectation; past with *był* recognised. Frequent (four forms in the top 700 [V computed: FrequencyWords `pl_full`, recounted by the resolver 9 Dec 2026: *powinieneś* 412, *powinienem* 464, *powinien* 563, *powinnam* 648]).
- **Typical errors:** treated as a regular verb (*powinię*); gender ignored.
- **Teach and test:** advice tasks in own gender. Mastery: 4 of 5.

#### `adverbs-from-adjectives` · A2 · grammar
- **Form:** *-o* and *-e*/*-ie* (with alternation); comparatives *-ej*; *lepiej*, *gorzej*, *bardziej*, *mniej*.
- **Meaning and use:** manner; also predicative states (`dative-experiencer`).
- **Typical errors:** adjective used as adverb; *-o* vs *-ie* chosen wrongly.
- **Teach and test:** describe how things are done. Mastery: 75%.

#### `ordinals-and-dates` · A2 · grammar
- **Form:** ordinals as adjectives (*pierwszy*, *drugi*, *trzeci*, *piąty* …); dates as day ordinal in the genitive + month in the genitive; clock times with *o* + ordinal locative; years read with ordinals (recognised at A2, produced from B1); collective numerals *dwoje*, *troje*; *oba*, *obie*, *obaj*.
- **Meaning and use:** dates, times, children and mixed pairs. Re-levelled from B1 on 9 Dec 2026 *(judgement)*: dates are A1–A2 survival content in the certificate tradition [I]; A1 keeps only the date chunk of `days-months-seasons`.
- **Typical errors:** cardinals in dates; nominative month; collective numerals ignored for children; en, es, pt-BR, fr: cardinal day numbers transferred from the native language.
- **Teach and test:** date and time dictation (typed recall); calendar choice items (recognition); a booking scene giving a date (productive). Mastery: per the rule.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** ~60 lemmas: quantities, packaging, offers, *BLIK*, card, change.
- **Entry data:** gender, genitive after quantities.
- **Typical errors:** genitive after packaging words.
- **Teach and test:** shopping list and checkout tasks. Mastery: SRS.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** ~60 lemmas: tickets, platforms, delays, apps.
- **Entry data:** gender, instrumental for transport.
- **Typical errors:** *na* vs *do* with stations.
- **Teach and test:** announcement listening. Mastery: SRS.

#### `health-vocab` · A2 · vocabulary
- **Scope:** ~50 lemmas; *boli* + accusative person.
- **Entry data:** gender; pain frame.
- **Typical errors:** nominative person with *boli*.
- **Teach and test:** pharmacy role-play. Mastery: SRS.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** ~40 verbs, many with *się*.
- **Entry data:** aspect pair, *się*.
- **Typical errors:** *się* dropped.
- **Teach and test:** describe a day. Mastery: SRS.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** ~50 lemmas: hobbies, sports, *działka*.
- **Entry data:** *grać w* + accusative; *grać na* + locative (instruments).
- **Typical errors:** the two *grać* frames.
- **Teach and test:** hobby surveys. Mastery: SRS.

#### `describing-people` · A2 · vocabulary
- **Scope:** ~50 adjectives and nouns for appearance and character.
- **Entry data:** virile plural forms.
- **Typical errors:** non-virile adjective for men.
- **Teach and test:** describe a photo. Mastery: SRS.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** ~40 lemmas, adjectives and dative predicatives.
- **Entry data:** personal vs dative construction.
- **Typical errors:** personal construction where dative is needed.
- **Teach and test:** emotion cards. Mastery: SRS.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** ~60 lemmas.
- **Entry data:** gender; animate accusative for animals.
- **Typical errors:** inanimate accusative for animals.
- **Teach and test:** picture description. Mastery: SRS.

#### `holidays-and-customs-vocab` · A2 · vocabulary
- **Scope:** ~40 lemmas: *Wigilia*, *opłatek*, *pasterka*, *Wielkanoc*, *święconka*, *Wszystkich Świętych*, *znicz*, *imieniny*, *andrzejki*, *tłusty czwartek*, *pączek*.
- **Entry data:** capitalisation, gender, the occasion and its expected behaviour (what a guest brings, what is said).
- **Typical errors:** birthday greetings for name days; capitalisation: feast and holy-day names take capitals (*Wigilia*, *Wielkanoc*, *Boże Narodzenie*, *Wszystkich Świętych*), while customs, celebrations and objects are lower case (*imieniny*, *andrzejki*, *tłusty czwartek*, *opłatek*, *pasterka*, *święconka*) [I; check against PWN and the 2026 RJP rules, open in `reviews/pl.md`].
- **Teach and test:** placed by can-do, not frequency: *wigilię* ranks about 17,000 and *imieniny* about 120,000 in the subtitle list [V computed]. Mastery: SRS plus one situational item per feast.

#### `nasal-vowel-variants` · A2 · pronunciation
- **Contrast:** *ę*/*ą* before stops (*en*/*on* with *m*, *n*, *ń*, [ŋ]), before *l*/*ł* (denasalised), final *ą* nasal, final *ę* oral.
- **Scoring:** feedback only.
- **Minimal-pair families:** final *-ą* vs *-a*: feminine instrumental or accusative against the nominative (adjective and noun endings).
- **Teach and test:** listening to grammar-bearing *-ą*. Mastery: 85% discrimination of final *-ą*.

#### `consonant-clusters` · A2 · pronunciation
- **Contrast:** initial clusters of up to four consonants without epenthesis.
- **Scoring:** feedback only (transcript shows dropped or inserted syllables); proven by syllable-count choice items.
- **Minimal-pair families:** none; cluster-length ladders.
- **Teach and test:** build-up drills (practice). Mastery: QA target 80% on syllable-count items.

#### `stress-exceptions-and-variation` · A2 · pronunciation
- **Contrast:** careful norm: antepenultimate in past *-liśmy*/*-liście*, in the conditional singular and 3pl (*-łbym*, *-łbyś*, *-łby*, *-liby*) and in *-yka*/*-ika* loans; fourth from the end in the conditional *-libyśmy*/*-libyście*; everyday penultimate accepted throughout.
- **Scoring:** both accepted.
- **Minimal-pair families:** none.
- **Teach and test:** recognition in news speech. Mastery: recognition only *(judgement)*.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** short connected messages.
- **Frame:** *i*, *a*, *ale*, *bo*, *więc*, *potem*, *później*.
- **Register boundary:** *bo* informal.
- **Teach and test:** join 3 sentences. Mastery: 3 connectors used correctly.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** plans with friends and colleagues.
- **Frame:** *mieć ochotę na* + accusative; *może* + 1pl future; *nie* + *móc* + *bo* for declining.
- **Register boundary:** *ty* vs *pan*/*pani* versions.
- **Teach and test:** chat role-play. Mastery: invite, accept, decline with reason.

#### `online-transactions` · A2 · phrasing
- **Situation:** booking, ordering, registering.
- **Frame:** form labels, confirmation messages, imperatives of apps.
- **Register boundary:** apps use *ty* or impersonal; banks *pan*/*pani* or impersonal.
- **Teach and test:** mock booking flow. Mastery: completed.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice.
- **Frame:** *pisać* or *mówić* + *że*.
- **Register boundary:** neutral.
- **Teach and test:** read and relay. Mastery: main point relayed.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple shared task.
- **Frame:** 1pl imperatives (*-my*), *może*, *myśleć* in questions.
- **Register boundary:** *ty* among peers.
- **Teach and test:** planning task. Mastery: 3 moves used.

#### `telling-what-you-did` · A2 · phrasing
- **Situation:** weekend, trip, work.
- **Frame:** past with gender, aspect, *potem*.
- **Register boundary:** neutral.
- **Teach and test:** 5-event narrative. Mastery: aspect right in 4 of 5.

#### `polite-requests` · A2 · register
- **Situation:** service, offices, neighbours.
- **Frame:** *czy* + conditional of *móc* + *pan*/*pani*; *chwileczkę*.
- **Register boundary:** bare imperative is rude to strangers.
- **Teach and test:** rewrite rude requests politely. Mastery: 4 of 5.

#### `informal-messages` · A2 · register
- **Situation:** chats.
- **Frame:** abbreviations (*nwm*, *pzdr*, *xD*), no diacritics, *hej*.
- **Register boundary:** never in formal emails.
- **Teach and test:** read real-style chats written by Okiri, not quoted (recognition); expand an abbreviation and choose the register (recall); write a short chat message in a Text scene (it serves `cando.a2.writing` and `cando.a2.online`). Mastery: per the rule.

#### `titles-and-address` · A2 · register
- **Situation:** work, university, medicine.
- **Frame:** *pan*/*pani* + first name (vocative), surname, or title (*doktor*, *profesor*, *dyrektor*, *mecenas*).
- **Register boundary:** surname-only address is cold or official; first name alone needs a *ty* relationship.
- **Teach and test:** address choice items. Mastery: 85%.

### B1

#### `conditional-full` · B1 · grammar
- **Form:** *-ł-* form + *-bym*, *-byś*, *-by*, *-byśmy*, *-byście*; past conditional (*byłby* + *-ł*) recognised. Two cases kept apart: (1) the conjunctions *żeby*, *aby*, *gdyby*, *jakby*, always written as one word and taking the person endings (*gdybym*, *żebyś*); (2) the mobile conditional *by* after other words (pronouns, adverbs, and conjunctions such as *czy*), which carries the person ending in speech and is written apart under the 2026 rules.
- **Meaning and use:** hypotheticals, wishes, politeness.
- **Typical errors:** stress put on *-by-* forms wrongly (careful norm in `stress-exceptions-and-variation`); gender omitted; *gdy by* or *że by* written for the conjunctions *gdyby* and *żeby*; *by* written attached after conjunctions such as *czy*, where the 2026 rules write it apart [V-doc: map, RJP-2026; the RJP rule number is not yet cited, open]; en, fr: *would* rendered by a future form.
- **Teach and test:** all persons in own gender; *by* placement tiles. Mastery: 80%.

#### `if-clauses-jesli-gdyby` · B1 · grammar
- **Form:** *jeśli*/*jeżeli*/spoken *jak* + indicative; *gdyby* + person ending + *-ł* form, main clause conditional.
- **Meaning and use:** real versus unreal; no tense backshift.
- **Typical errors:** en, fr, es: conditional inside the *gdyby* clause duplicated; *jeśli* with conditional.
- **Teach and test:** sort real/unreal; transform. Mastery: 75%.

#### `zeby-clauses` · B1 · grammar
- **Form:** *żeby*/*aby* + *-ł* form with person ending (*żebym*, *żebyś*), or + infinitive with the same subject.
- **Meaning and use:** purpose, wishes about others, indirect requests (*chcieć*, *prosić*, *powiedzieć* in request sense).
- **Typical errors:** es, fr, pt-BR: present tense after *żeby* (subjunctive transfer); en: infinitive with a different subject.
- **Teach and test:** same-subject vs different-subject contrast. Mastery: 75%.

#### `plural-declension-full` · B1 · grammar
- **Form:** genitive plural *-ów*, *-i*/*-y*, zero with vowel insertion (*-ek* type); virile accusative = genitive.
- **Meaning and use:** writing and numbers 5+.
- **Typical errors:** *-ów* overused for feminines; zero ending missed; en, zh-Hans: the virile accusative left in the nominative (`virile-plural`).
- **Teach and test:** noun-type sorting; dictionary look-up habit. Mastery: 70% on unseen nouns.

#### `passive-and-impersonal` · B1 · grammar
- **Form:** *-no*/*-to* impersonal; impersonal *się* + 3sg (also on signs); *być*/*zostać* + passive participle **recognised only here**.
- **Meaning and use:** *-no*/*-to* and *się* are far more frequent than *zostać* passives in everyday text [I].
- **Typical errors:** en: *zostać* passive everywhere; a subject added to *-no*/*-to*; plural verb with impersonal *się*.
- **Teach and test:** recognition of all three in notices (including *zostać* passives); recall and the productive use only on *-no*/*-to* and impersonal *się* (transformation items, a typed notice). Productive *być*/*zostać* passives are proven in `passive-participles`, which teaches the participle. Mastery: per the rule.

#### `passive-participles` · B1 · grammar
- **Form:** *-ny*, *-ony*, *-ty* with alternations; short neuter forms on signs; *być*/*zostać* + participle as the passive, with agreement.
- **Meaning and use:** passive voice, adjectives, notices.
- **Typical errors:** *-ony* vs *-ny* stem choice; participle not agreeing with the subject; en: *zostać* passive where *-no*/*-to* is idiomatic.
- **Teach and test:** sign reading (recognition); derivation (recall); a typed *zostać* passive in a report-style item (productive). Mastery: per the rule.

#### `aspect-in-narrative-and-commands` · B1 · grammar
- **Form:** imperfective imperative under negation; perfective for one-off requests; imperfective for invitations.
- **Meaning and use:** narrative background vs events; politeness of the imperfective imperative.
- **Typical errors:** negated perfective imperative (a warning, not a prohibition); en: aspect chosen by English tense; es, pt-BR, fr: imperfect/preterite mapping used for commands, where it does not apply.
- **Teach and test:** narrative tagging; command choice. Mastery: 80%.

#### `prefixed-verbs-meaning` · B1 · grammar
- **Form:** *na-*, *pod-*, *prze-*, *za-*, *wy-*, *od-*, *do-*, *roz-*, *u-* with core meanings.
- **Meaning and use:** prefixes perfectivise and add meaning; derived imperfectives in *-ywać*.
- **Typical errors:** prefixed perfective treated as a synonym of the base.
- **Teach and test:** family cards from one base verb. Mastery: meaning matched 70%.

#### `indefinite-and-negative-pronouns` · B1 · grammar
- **Form:** *-ś* series (*ktoś*, *coś*, *gdzieś*, *kiedyś*, *jakiś*); *-kolwiek*; *byle*; *ni-* series.
- **Meaning and use:** some vs any vs none; *-kolwiek* free choice.
- **Typical errors:** en: "anything" rendered with *nic* without negation.
- **Teach and test:** choose by context. Mastery: 75%.

#### `indirect-speech-and-questions` · B1 · grammar
- **Form:** *że* for statements, *czy* for yes/no, question word for open questions; tense unchanged.
- **Meaning and use:** reporting.
- **Typical errors:** en: backshift; *że* + *czy* doubled.
- **Teach and test:** reporting items. Mastery: 80%.

#### `verbal-nouns-nie` · B1 · grammar
- **Form:** *-nie*, *-cie* from the passive participle stem; aspect kept.
- **Meaning and use:** activities, nominal style, notices.
- **Typical errors:** stem formed from the infinitive.
- **Teach and test:** derivation items. Mastery: 70%.

#### `connector-adverbs` · B1 · grammar
- **Form:** *więc*, *dlatego*, *jednak*, *zatem*, *mimo to*, *przecież*.
- **Meaning and use:** *przecież* marks shared knowledge, often with mild reproach.
- **Typical errors:** *przecież* used as "however".
- **Teach and test:** connector choice; tone listening. Mastery: 75%.

#### `word-order-and-emphasis` · B1 · grammar
- **Form:** neutral SVO; given before new; focus at the end.
- **Meaning and use:** order signals information status, not grammatical role.
- **Typical errors:** en: rigid SVO producing odd focus.
- **Teach and test:** answer-to-question ordering. Mastery: 70%.

#### `reflexive-swoj` · B1 · grammar
- **Form:** *swój* (agrees like *mój*).
- **Meaning and use:** subject-oriented possession, obligatory in standard speech in most contexts.
- **Typical errors:** *jego* where *swój* is needed (changes meaning); en, fr, es, pt-BR: no subject-oriented possessive in the native language, so *mój*/*jego* used throughout; hi: *apnā* is a close bridge (positive).
- **Teach and test:** ambiguity pictures. Mastery: 75%.

#### `verb-government` · B1 · grammar
- **Form:** verbs + case or preposition (*czekać na*, *pytać o*, *bać się* + genitive, *szukać* + genitive, *interesować się* + instrumental); the partitive genitive after perfective verbs of taking and consuming (*napić się* + genitive; *kupić*, *nalać* + genitive of a mass noun, some of).
- **Meaning and use:** learnt as units on each verb card; the partitive genitive means "some of" against the accusative "the whole".
- **Typical errors:** accusative by default; en, es, fr, pt-BR: the native preposition calqued (*czekać dla*); fr: the partitive article sought.
- **Teach and test:** verb cards show government. Mastery: 70%.

#### `mobile-person-endings-recognition` · B1 · grammar
- **Form:** *-(e)m*, *-(e)ś*, *-śmy*, *-ście* attached to a preceding word.
- **Meaning and use:** casual speech only; **recognition only**.
- **Typical errors:** forms misread as a different word (*gdzieś* "somewhere" vs *gdzie* + *-ś*).
- **Teach and test:** listening items only; FE-21 exemption needed [V-doc: map, "Proving content"]. Mastery: recognition 80%.

#### `spelling-o-u-rz-z-ch-h` · B1 · grammar
- **Form:** *ó* where it alternates with *o*; *rz* where it alternates with *r*; *ż* with *g*, *z*, *s*; *h* in loans and *ch* elsewhere.
- **Meaning and use:** spelling only (no sound difference).
- **Typical errors:** all learners and many natives.
- **Teach and test:** word-family items; graded as spelling. Mastery: 80% on dictations.

#### `two-way-prepositions` · B1 · grammar
- **Form:** location *w*/*na* + locative; direction *do* + genitive (w-places) or *na* + accusative (na-places), with *w* + accusative only in fixed chunks (*w prawo*, *w góry*, *w drogę*); *nad*, *pod*, *przed*, *za*, *między* + instrumental (location) or accusative (direction); source *z*, *od*, *spod*, *zza* + genitive. Posture and placement pairs: *stać*/*stawiać*, *leżeć*/*kłaść*, *wisieć*/*wieszać* (location verb + locative or instrumental; placement verb + accusative of direction).
- **Meaning and use:** where vs where to vs where from triads; cross-reference `motion-to-places`.
- **Typical errors:** location case after motion verbs; *w* + accusative produced for going into a shop (the norm is *do* + genitive); *leżeć* used for "put down"; en, es, fr, pt-BR: *in*, *en*, *em* calqued as *w* for direction.
- **Teach and test:** triad cards; picture-motion items; posture and placement pairs with pictures. Mastery: per the rule.

#### `time-clauses-zanim-dopoki` · B1 · grammar
- **Form:** *zanim*, *dopóki* (with *nie* meaning "until"), *odkąd*, *aż*, *jak tylko*, *gdy*.
- **Meaning and use:** *dopóki nie* + perfective = until; *aż* also "until"; *zanim* usually perfective.
- **Typical errors:** en: omitting *nie* after *dopóki*; aspect mismatch. *zanim* ranks 249, *dopóki* 484 in the subtitle list [V computed].
- **Teach and test:** timeline pictures; clause joining. Mastery: 70%.

#### `reflexive-siebie-and-reciprocals` · B1 · grammar
- **Form:** *siebie* (gen./acc.), *sobie* (dat./loc.), *sobą* (instr.); *się*; *nawzajem*; *jeden drugiego*.
- **Meaning and use:** reflexive after prepositions and for emphasis; *się* or *siebie* for reciprocals; *sobie* also as an ethical dative in speech.
- **Typical errors:** *się* after prepositions; *nawzajem* only known as the reply "same to you".
- **Teach and test:** pronoun choice after prepositions. Mastery: 75%.

#### `causation-kazac-pozwolic` · B1 · grammar
- **Form:** *kazać* + dative + infinitive; *pozwolić* + dative + infinitive; *dać* + infinitive; *zmusić* + accusative + *do* + genitive.
- **Meaning and use:** making, letting and forcing; no causative morphology.
- **Typical errors:** accusative person with *kazać*; *zrobić* used as "make someone".
- **Teach and test:** situation items with the four verbs. Mastery: 70%.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** ~120 lemmas: workplaces, contracts (*umowa o pracę*, *umowa zlecenie* as citation terms), schooling, *matura*.
- **Entry data:** gender, government of verbs.
- **Typical errors:** *praca* vs *robota* register.
- **Teach and test:** CV and meeting tasks. Mastery: SRS.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** ~80 lemmas; English loans with Polish inflection and spelling.
- **Entry data:** gender assigned to loans, declension.
- **Typical errors:** loans left uninflected.
- **Teach and test:** app and settings language. Mastery: SRS.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** ~70 lemmas: *blok*, *kamienica*, *czynsz*, *kaucja*, bills.
- **Entry data:** gender, plural-only nouns.
- **Typical errors:** *mieszkanie* vs *pokój*.
- **Teach and test:** rental ad reading. Mastery: SRS.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** ~60 lemmas: *urząd*, *wniosek*, *meldunek*, *PESEL*, *NIP*.
- **Entry data:** gender, abbreviations and how they are read.
- **Typical errors:** abbreviations read letter by letter where a word reading is used.
- **Teach and test:** form reading. Mastery: SRS.

#### `false-friends` · B1 · vocabulary
- **Scope:** ~40 per native language, e.g. labels *ewentualnie*, *aktualny*, *dokładnie*, *konkurs*, *sympatyczny*, *ordynarny*, *pensja*.
- **Entry data:** native-language trap and true meaning.
- **Typical errors:** by native language (en: *aktualny*; es, pt-BR: *ewentualnie*; fr: *sympatyczny*).
- **Teach and test:** keyed contrast cards. Mastery: 85% recognition.

#### `everyday-slang-and-loans` · B1 · vocabulary
- **Scope:** ~50 items (*spoko*, *luz*, *serio*, *ogarnąć*, *masakra*, *beka*).
- **Entry data:** register tag, age tag, date checked (slang ages fast).
- **Typical errors:** slang in formal tasks.
- **Teach and test:** recognition in vlogs; recall by typing the slang word for a gloss in an informal chat item. Mastery: per the rule.

#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** reduced *jest*, *w ogóle*, cluster simplification (*-ść* + consonant), *trzy* as *czy* in fast speech [I].
- **Scoring:** recognition only; never required.
- **Minimal-pair families:** none.
- **Teach and test:** fast vs careful listening pairs. Mastery: dictation of fast clips 70%.

#### `intonation-patterns` · B1 · pronunciation
- **Contrast:** falling statements, list rises, surprise and polite melodies.
- **Scoring:** feedback only.
- **Minimal-pair families:** neutral vs surprised readings of one word.
- **Teach and test:** shadowing. Mastery: discrimination 80%.

#### `assimilation-across-words` · B1 · pronunciation
- **Contrast:** voicing across word boundaries; one-letter prepositions *w*, *z* assimilating to the next word.
- **Scoring:** feedback only.
- **Minimal-pair families:** *w* read [f] before voiceless consonants.
- **Teach and test:** reading phrases. Mastery: feedback.

#### `discourse-particles` · B1 · phrasing
- **Situation:** everyday conversation.
- **Frame:** *no*, *przecież*, *chyba*, *właśnie*, *jakby*, *w sumie*, *czyli*, *weź*, *dobra*, enclitic *-że*, focus particles *nawet*, *tylko*, *też*.
- **Register boundary:** most are spoken; *przecież* can sound reproachful.
- **Teach and test:** clip-based meaning-in-context items. Mastery: 75% comprehension.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** holding the floor.
- **Frame:** *yyy*, *no*, *wiesz*, *znaczy*, *jakby*.
- **Register boundary:** natural in speech, avoided in presentations.
- **Teach and test:** shadowing. Mastery: used in a 1-minute monologue.

#### `idioms` · B1 · phrasing
- **Situation:** everyday speech.
- **Frame:** ~60 frequent idioms, each as a citation form with gloss.
- **Register boundary:** tagged neutral or colloquial.
- **Teach and test:** match meaning; use in context. Mastery: SRS.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling a story or a plot.
- **Frame:** *najpierw*, *potem*, *następnie*, *w końcu*, aspect contrast.
- **Register boundary:** neutral.
- **Teach and test:** retell a clip. Mastery: rated by AI rubric.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** discussion.
- **Frame:** *myśleć* + *że*, *moim zdaniem*, *wydawać się* with dative + *że*.
- **Register boundary:** neutral.
- **Teach and test:** opinion prompts. Mastery: 3 frames used.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining.
- **Frame:** *bo*, *ponieważ*, *dlatego*, *więc*, *przez to*.
- **Register boundary:** *bo* informal.
- **Teach and test:** cause-result chains. Mastery: 4 connectors.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shop, office, landlord.
- **Frame:** conditional requests, *niestety*, *problem z* + instrumental.
- **Register boundary:** *pan*/*pani* throughout.
- **Teach and test:** complaint role-play. Mastery: rubric.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future talk.
- **Frame:** *mieć nadzieję*, *planować*, *zamierzać*, future, conditional.
- **Register boundary:** neutral.
- **Teach and test:** plan description. Mastery: rubric.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** social media, forums.
- **Frame:** reply openers, agreement and disagreement tokens.
- **Register boundary:** informal; diacritics optional.
- **Teach and test:** reply to Okiri-written posts. Mastery: rubric.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a clear text.
- **Frame:** *mówić o* + locative, reporting verbs + *że*.
- **Register boundary:** neutral.
- **Teach and test:** 3-sentence summary. Mastery: rubric.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming details.
- **Frame:** *czyli*, *rozumieć* + *że* in a question, repeat-back with *że*.
- **Register boundary:** neutral.
- **Teach and test:** dialogue gap tasks. Mastery: used twice.

#### `informal-go-between` · B1 · phrasing
- **Situation:** interpreting between friends.
- **Frame:** *mówi*, *pyta*, *czy*, *że*.
- **Register boundary:** informal.
- **Teach and test:** three-way role-play. Mastery: rubric.

#### `formal-register` · B1 · register
- **Situation:** formal letters and emails.
- **Frame:** *Szanowni Państwo*, *Szanowna Pani*, *Szanowny Panie* (vocative), *Z poważaniem*, *Pozdrawiam* (semi-formal); capitalised *Pan*, *Pani* in letters.
- **Register boundary:** *Cześć* never; *Witam* is debated as presumptuous [I].
- **Teach and test:** email openers and closers. Mastery: correct frame in 3 emails.

#### `spoken-vs-written-polish` · B1 · register
- **Situation:** choosing forms by medium.
- **Frame:** relative *co*, *jak* for *jeśli*, particles, *tą* vs *tę*.
- **Register boundary:** spoken forms flagged in formal writing.
- **Teach and test:** convert spoken to written. Mastery: 4 of 5 conversions.

#### `indirect-politeness` · B1 · register
- **Situation:** softening.
- **Frame:** conditional, *chyba*, *może*, *trochę*, diminutives.
- **Register boundary:** over-softening sounds insincere in close relationships.
- **Teach and test:** soften blunt statements. Mastery: rubric.

### B2

#### `passive-and-nominal-style` · B2 · grammar
- **Form:** *-no*/*-to*, *zostać* passive, verbal nouns, genitive chains.
- **Meaning and use:** news, reports, official text.
- **Typical errors:** over-nominalised learner prose; genitive chain endings.
- **Teach and test:** unpacking nominal sentences (recognition); rewriting a verbal clause in the *-no*/*-to* or nominal form in fill-blank (recall); a typed report sentence in nominal style (productive). Mastery: per the rule.

#### `active-participles` · B2 · grammar
- **Form:** adjectival *-ący*; adverbial *-ąc*; *-wszy*/*-łszy* recognised.
- **Meaning and use:** written style; *-ąc* in speech for simultaneous action.
- **Typical errors:** *-ąc* from perfective verbs.
- **Teach and test:** derivation; *-wszy* recognition only. Mastery: 70%.

#### `conditional-past-and-concession` · B2 · grammar
- **Form:** *byłby* + *-ł*; *chociaż*, *choć*, *mimo że*, *nawet jeśli*, *aczkolwiek*.
- **Meaning and use:** regrets, counterfactuals, concessions.
- **Typical errors:** *mimo* + *że* vs *mimo* + genitive confused.
- **Teach and test:** regret and concession prompts. Mastery: 70%.

#### `prefix-figurative-meanings` · B2 · grammar
- **Form:** *na-* + *się* (to satiety), *wy-* + *się* (thoroughly), *roz-* + *się* (inception), *prze-* (excess).
- **Meaning and use:** idiomatic aktionsart.
- **Typical errors:** literal readings.
- **Teach and test:** meaning matching. Mastery: 70%.

#### `word-formation` · B2 · grammar
- **Form:** *-ość*, *-anie*, *-ciel*, *-nik*, *-ski*, *-owy*, *nie-*, augmentative *-isko*, feminine *-ka*.
- **Meaning and use:** productive derivation.
- **Typical errors:** wrong suffix for agent nouns.
- **Teach and test:** derive and guess. Mastery: 70%.

#### `irregular-and-mixed-nouns` · B2 · grammar
- **Form:** *człowiek*/*ludzie*, *rok*/*lata*, *ręka*, *oko*, *ucho*, *dziecko*, *przyjaciel*, masculine *-a* nouns, *-um* loans.
- **Meaning and use:** high frequency, so must be automatic.
- **Typical errors:** regularisation.
- **Teach and test:** targeted SRS. Mastery: 85%.

#### `correlative-structures` · B2 · grammar
- **Form:** *to*, *co*; *ten*, *kto*; *tam*, *gdzie*; *tak*, *żeby*; *tyle*, *ile*; *to*… *że* with case on *to*; comparative correlative *im* … *tym* + comparatives.
- **Meaning and use:** complement clauses after prepositions need *to* in the right case.
- **Typical errors:** omitted correlative after prepositions; en: *the more … the more* rendered word for word instead of *im* … *tym*.
- **Teach and test:** sentence-combining. Mastery: 70%.

#### `iterative-verbs-and-aspect-nuance` · B2 · grammar
- **Form:** *bywać*, *-ywać* iteratives (*czytywać* recognised); colloquial resultative *mieć* + passive participle recognised.
- **Meaning and use:** habitual and stylistic aspect choices.
- **Typical errors:** iteratives produced where plain imperfective suffices; en: *used to* rendered by an iterative every time.
- **Teach and test:** recognition of the rarer iteratives and the *mieć* resultative; recall and productive use on *bywać* and on the aspect choices in fill-blank and a typed answer. Mastery: per the rule (the rarer iteratives are never asked for in production).

#### `reported-speech-podobno` · B2 · grammar
- **Form:** *podobno*, *ponoć*, *rzekomo*, *jakoby*; reporting verbs (*twierdzić*, *zapewniać*, *zarzucać*).
- **Meaning and use:** distance and stance; lexical reportives.
- **Typical errors:** *rzekomo* read as neutral.
- **Teach and test:** stance identification in news. Mastery: 75%.

#### `sie-and-clitic-placement` · B2 · grammar
- **Form:** clitic cluster order (dative before accusative pronoun; *się* placement relative to *nie* and short pronouns).
- **Meaning and use:** clitics normally sit next to their verb; in long sentences they sound natural near the start of the clause. Clause-final *się* after its verb is normal and never an error.
- **Typical errors:** in long sentences, a clitic left far from its verb at the end (a style point, flagged with a note, not marked wrong); dative and accusative short pronouns in the wrong order.
- **Teach and test:** reorder tiles. Mastery: 70%.

#### `numeral-declension` · B2 · grammar
- **Form:** *dwóch*, *dwom*, *dwoma*; *trzech*, *trzem*, *trzema*; *pięciu*, *pięcioma*; *stu*; *tysiąca*.
- **Meaning and use:** written and read-aloud numbers in all cases; speech simplifies.
- **Typical errors:** nominative numerals after prepositions.
- **Teach and test:** reading statistics aloud. Mastery: 65%.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** ~150 lemmas.
- **Entry data:** register tag, collocations.
- **Typical errors:** headline ellipsis misread.
- **Teach and test:** headline paraphrase. Mastery: SRS.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** ~150 lemmas: *Sejm*, *Senat*, *województwo*, *gmina*, *powiat*.
- **Entry data:** capitalisation, abbreviations.
- **Typical errors:** administrative levels confused.
- **Teach and test:** neutral, balanced texts written by Okiri (`docs/languages/pl.md` §6). Mastery: SRS.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** ~120 lemmas.
- **Entry data:** collocations.
- **Typical errors:** loan vs native term register.
- **Teach and test:** report reading. Mastery: SRS.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** ~120 lemmas.
- **Entry data:** Latinate vs native doublets.
- **Typical errors:** stress on Latinate words.
- **Teach and test:** explainer clips. Mastery: SRS.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** ~120 lemmas.
- **Entry data:** genre terms.
- **Typical errors:** none specific.
- **Teach and test:** reviews. Mastery: SRS.

#### `word-building` · B2 · vocabulary
- **Scope:** strategy: roots, prefixes, suffixes; guessing unknown words.
- **Entry data:** root families linked in the lexicon.
- **Typical errors:** false segmentation.
- **Teach and test:** guess-the-meaning items. Mastery: 70%.

#### `regional-standard-pronunciation` · B2 · pronunciation
- **Contrast:** Kraków–Poznań sandhi voicing vs Warsaw devoicing across words; regional melodies.
- **Scoring:** recognition only; never marked wrong.
- **Minimal-pair families:** none.
- **Teach and test:** regional clip listening. Mastery: comprehension.

#### `reading-aloud-standard` · B2 · pronunciation
- **Contrast:** careful nasal vowels, numerals, careful stress of *-liśmy* and the conditional (fourth from the end in *-libyśmy*).
- **Scoring:** feedback only (transcript plus notes); proven by choice items on careful stress and nasal realisation (§3).
- **Minimal-pair families:** none.
- **Teach and test:** read a news paragraph (practice). Mastery: QA target 85% on careful-norm choice items.

#### `argument-connectors` · B2 · phrasing
- **Situation:** argued text.
- **Frame:** *po pierwsze*, *poza tym*, *co więcej*, *niemniej*, *w związku z tym*.
- **Register boundary:** written and formal speech.
- **Teach and test:** essay outlines. Mastery: rubric.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** weighing views.
- **Frame:** *co prawda*… *ale*, *chociaż*, *natomiast*.
- **Register boundary:** neutral to formal.
- **Teach and test:** pros and cons. Mastery: rubric.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** meetings.
- **Frame:** inviting turns with *pan*/*pani* or *ty*; summarising.
- **Register boundary:** formal meetings use *Państwo*.
- **Teach and test:** chair role-play. Mastery: rubric.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** careful claims.
- **Frame:** *chyba*, *raczej*, *prawdopodobnie*, *do pewnego stopnia*, conditional.
- **Register boundary:** neutral.
- **Teach and test:** hedge strong claims. Mastery: rubric.

#### `online-collaboration` · B2 · phrasing
- **Situation:** shared online work.
- **Frame:** linking replies, tagging, disagreement tokens.
- **Register boundary:** platform-dependent.
- **Teach and test:** thread task. Mastery: rubric.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** discussion.
- **Frame:** *zgadzać się* with *nie do końca* for partial disagreement, *z jednej strony*.
- **Register boundary:** directness is higher than in English small talk [I].
- **Teach and test:** debate turns. Mastery: rubric.

#### `reformulating` · B2 · phrasing
- **Situation:** repair.
- **Frame:** *czyli*, *to znaczy*, *innymi słowy*, *chodzi o to*.
- **Register boundary:** neutral.
- **Teach and test:** paraphrase items. Mastery: rubric.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** mediating complex texts.
- **Frame:** reporting verbs, *podobno*, *według* + genitive.
- **Register boundary:** neutral.
- **Teach and test:** argument relay. Mastery: rubric.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essay or talk.
- **Frame:** thesis, reasons, counter-argument, conclusion markers.
- **Register boundary:** formal.
- **Teach and test:** essay. Mastery: rubric.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** formal and work language.
- **Frame:** *podjąć decyzję*, *zadać pytanie*, *wziąć pod uwagę*, *zwrócić uwagę* (citation collocations).
- **Register boundary:** neutral to formal.
- **Teach and test:** collocation matching. Mastery: SRS.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, applications.
- **Frame:** impersonal forms, nominal style, formal openers.
- **Register boundary:** no colloquial particles.
- **Teach and test:** cover letter. Mastery: rubric.

#### `everyday-colloquial-polish` · B2 · register
- **Situation:** vlogs, podcasts.
- **Frame:** particles, reductions, slang.
- **Register boundary:** answering in kind among peers only.
- **Teach and test:** clip comprehension (recognition); replying in kind in an informal Talk or Text scene (recall). Mastery: per the rule.

#### `media-register` · B2 · register
- **Situation:** broadcasters and portals.
- **Frame:** headline style, tabloid vs quality markers.
- **Register boundary:** balanced presentation of outlets (`docs/languages/pl.md` §6).
- **Teach and test:** stance identification. Mastery: 75%.

#### `feminine-titles-and-forms` · B2 · register
- **Situation:** naming women's roles.
- **Frame:** *pani* + masculine title vs feminine derivatives (*-ka*, *-yni*, *-ini*).
- **Register boundary:** every choice valid; Okiri explains what each signals.
- **Teach and test:** recognition of each form and what it signals; recall by typing the form a given speaker or outlet uses in context (both kinds accepted where the context allows either). Mastery: per the rule.

### C1

#### `complex-sentence-architecture` · C1 · grammar
- **Form:** stacked correlatives, participial phrases, embedded *który* and *że* clauses.
- **Meaning and use:** academic, legal and literary writing.
- **Typical errors:** lost agreement across long distance; comma placement.
- **Teach and test:** parse long sentences; build one from parts. Mastery: comprehension 80%, production rubric.

#### `colloquial-syntax` · C1 · grammar
- **Form:** relative *co* with resumptive pronoun; left dislocation with *to*; fragments.
- **Meaning and use:** real conversation; never marked wrong in speech.
- **Typical errors:** learners judge it as error.
- **Teach and test:** recognition in clips; recall by restoring a colloquial frame in fill-blank; productive use of a topic-first frame or relative *co* in an informal Talk scene (accepted, never required in formal tasks). Mastery: per the rule.

#### `adverbial-participles-in-writing` · C1 · grammar
- **Form:** *-ąc*, *-wszy* phrases with shared subject.
- **Meaning and use:** written economy; the same-subject rule is a prescriptive norm natives also break.
- **Typical errors:** dangling participles.
- **Teach and test:** error-spotting; rewrite. Mastery: 80%.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** ~400 lemmas.
- **Entry data:** Latinate vs native pairs, collocations.
- **Typical errors:** calques from English.
- **Teach and test:** article reading. Mastery: SRS.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** ~80 proverbs and references (school canon, film and cabaret lines) as citations.
- **Entry data:** source, period, register.
- **Typical errors:** literal reading.
- **Teach and test:** meaning matching. Mastery: SRS.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonym sets (~100).
- **Entry data:** register and collocation per member.
- **Typical errors:** register clash.
- **Teach and test:** choose-the-best-word. Mastery: 75%.

#### `colloquial-lexicon` · C1 · vocabulary
- **Scope:** ~150 items (*kasa*, *hajs*, *gadać*, *kumpel*, *wkurzać się*).
- **Entry data:** register tag, age tag, offensiveness.
- **Typical errors:** used with *pan*/*pani*.
- **Teach and test:** recognition first; recall by typing the colloquial word for a gloss in an informal context (offensive items are never asked for in recall). Mastery: per the rule.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** irony, emphasis, surprise contours.
- **Scoring:** feedback only.
- **Minimal-pair families:** sincere vs ironic readings.
- **Teach and test:** shadowing; identification. Mastery: 80% identification.

#### `dialect-pronunciation` · C1 · pronunciation
- **Contrast:** Silesian, Podhale (*gwara góralska*), Masovian *mazurzenie*, Kashubian-influenced Polish.
- **Scoring:** recognition only.
- **Minimal-pair families:** *mazurzenie* (*sz* → *s*).
- **Teach and test:** tagged regional clips. Mastery: comprehension.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** debate.
- **Frame:** rhetorical questions, concession-rebuttal.
- **Register boundary:** formal or semi-formal.
- **Teach and test:** debate. Mastery: rubric.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** mediation.
- **Frame:** explaining references to outsiders.
- **Register boundary:** neutral.
- **Teach and test:** explain a reference. Mastery: rubric.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** free conversation.
- **Frame:** idioms in natural positions.
- **Register boundary:** colloquial idioms only with *ty*.
- **Teach and test:** conversation with AI tutor. Mastery: rubric.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** humour, criticism.
- **Frame:** ironic *no*, *jasne*, *super*; understatement by *nie* + a negative adjective (litotes).
- **Register boundary:** irony is common and dry [I].
- **Teach and test:** identification in clips. Mastery: 75%.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** chairing.
- **Frame:** open questions, summaries.
- **Register boundary:** *Państwo* in formal groups.
- **Teach and test:** chair role-play. Mastery: rubric.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** social talk.
- **Frame:** historical present, *no i*, direct speech.
- **Register boundary:** informal.
- **Teach and test:** anecdote. Mastery: rubric.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** reports.
- **Frame:** *według* + genitive, attribution verbs.
- **Register boundary:** formal.
- **Teach and test:** synthesis writing. Mastery: rubric.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** cabaret, stand-up, memes.
- **Frame:** puns, diminutive play.
- **Register boundary:** some humour relies on strong language.
- **Teach and test:** explain the joke. Mastery: rubric.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame:** reference words, connectors, given-new order.
- **Register boundary:** written.
- **Teach and test:** cohesion repair. Mastery: rubric.

#### `register-switching` · C1 · register
- **Situation:** changing relationships.
- **Frame:** *pan*/*pani* ↔ *ty*; formal ↔ colloquial.
- **Register boundary:** switching to *ty* unasked is a breach.
- **Teach and test:** scenario switching. Mastery: rubric.

#### `online-tone-and-register` · C1 · register
- **Situation:** platforms.
- **Frame:** emoji, diacritics, address forms per platform.
- **Register boundary:** LinkedIn-style vs chat.
- **Teach and test:** rewrite across platforms. Mastery: rubric.

#### `strong-language-awareness` · C1 · register
- **Situation:** film and casual speech.
- **Frame:** strength scale of common swear words and euphemisms (named by label in the item bank, not here).
- **Register boundary:** **recognition only** (declared in the map description; `productive` false); never taught for use.
- **Teach and test:** strength-rating items. Mastery: recognition on two days.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** reading literature and quality press.
- **Frame:** participles, inversion, elevated lexicon.
- **Register boundary:** written.
- **Teach and test:** style identification. Mastery: 75%.

#### `regions-and-regional-languages` · C1 · register
- **Situation:** regional identity.
- **Frame:** Kashubian (regional language in law [I]), Silesian status debate, highland speech, borderland Polish.
- **Register boundary:** **recognition only** (declared in the map description); respectful framing; never graded as wrong Polish.
- **Teach and test:** culture cards; tagged clips. Mastery: recognition on two days.

#### `official-polish` · C1 · register
- **Situation:** letters from ZUS, tax office, municipality.
- **Frame:** impersonal and nominal style, legal formulae.
- **Register boundary:** mediation into plain Polish.
- **Teach and test:** explain an official letter. Mastery: rubric.

### C2

#### `literary-forms-recognition` · C2 · grammar
- **Form:** pluperfect (*-ł* + *był*), short adjectives (*zdrów*, *gotów*, *rad*), older case forms.
- **Meaning and use:** **recognition only**, older literature.
- **Typical errors:** misparsing as modern forms.
- **Teach and test:** reading items; FE-21 exemption. Mastery: comprehension.

#### `stylistic-word-order` · C2 · grammar
- **Form:** marked orders, inversion.
- **Meaning and use:** rhythm and emphasis.
- **Typical errors:** unmarked order in rhetorical text.
- **Teach and test:** stylistic rewrites. Mastery: rubric.

#### `orthography-and-norm-points` · C2 · grammar
- **Form:** *nie* together or apart, capitals, hyphens, commas under the 2026 rules.
- **Meaning and use:** points natives look up; pre-2026 spellings accepted.
- **Typical errors:** old rules applied.
- **Teach and test:** proofreading. Mastery: 85%.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** near-synonyms with historical or political loading.
- **Entry data:** connotation notes.
- **Typical errors:** neutral reading of loaded words.
- **Teach and test:** connotation rating. Mastery: 75%.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** rare, literary and dated words beyond rank 12,000.
- **Entry data:** period tag.
- **Typical errors:** none specific.
- **Teach and test:** reading. Mastery: SRS.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** stress, melody and nasal vowels for fine meaning.
- **Scoring:** feedback only.
- **Minimal-pair families:** contrastive focus placement.
- **Teach and test:** shadowing. Mastery: rubric.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** regional speech at natural speed.
- **Scoring:** comprehension.
- **Minimal-pair families:** none.
- **Teach and test:** regional clips. Mastery: 85% comprehension.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** literature, satire.
- **Frame:** allusion to canon and film.
- **Register boundary:** audience-dependent.
- **Teach and test:** explain allusions. Mastery: rubric.

#### `building-consensus` · C2 · phrasing
- **Situation:** negotiation.
- **Frame:** summarising positions, proposals in conditional.
- **Register boundary:** formal.
- **Teach and test:** consensus task. Mastery: rubric.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysis.
- **Frame:** slant, irony, register analysis vocabulary.
- **Register boundary:** formal.
- **Teach and test:** text analysis. Mastery: rubric.

#### `fine-modification` · C2 · phrasing
- **Situation:** nuance.
- **Frame:** particles, diminutives, degree words.
- **Register boundary:** all.
- **Teach and test:** nuance rewrites. Mastery: rubric.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reports, reviews, essays, letters.
- **Frame:** genre templates.
- **Register boundary:** written.
- **Teach and test:** genre writing. Mastery: rubric.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** heated threads.
- **Frame:** de-escalation moves.
- **Register boundary:** online.
- **Teach and test:** reply task. Mastery: rubric.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** fluent repair.
- **Frame:** restructuring mid-utterance.
- **Register boundary:** all.
- **Teach and test:** spontaneous speech. Mastery: rubric.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** sociolinguistic awareness.
- **Frame:** regional, social, generational variation.
- **Register boundary:** descriptive, not judgemental.
- **Teach and test:** discussion. Mastery: rubric.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions.
- **Frame:** formal speech conventions.
- **Register boundary:** formal.
- **Teach and test:** formal letter or speech. Mastery: rubric.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediation.
- **Frame:** address, titles, directness, hospitality norms.
- **Register boundary:** both cultures.
- **Teach and test:** mediation task. Mastery: rubric.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I unless marked; reference descriptions DUN and MAD named in the map].
- **Oral vowels (6):** *i* [i], *y* [ɨ], *e* [ɛ], *a* [a], *o* [ɔ], *u*/*ó* [u]. No length contrast, no
  reduction of unstressed vowels. **Nasal vowels:** *ę*, *ą*, realised as nasal diphthongs before
  fricatives, as vowel + homorganic nasal before stops and affricates, denasalised before *l*,
  *ł*; final *ę* usually oral, final *ą* nasal (`nasal-vowels`, `nasal-vowel-variants`).
- **Consonants:** labials *p b m f w*; dentals *t d n s z c dz*; retroflex (post-alveolar) *sz ż/rz
  cz dż*; alveolo-palatal *ś ź ć dź ń*; palatalised *ki gi* and soft labials before *i*; *j*; *ł*
  [w]; *l*; *r* (tap, trill in emphasis); *k g ch/h* [x]. Voiced obstruents devoice word-finally
  and before voiceless consonants; *w* and *rz* devoice after voiceless consonants.
- **Stress:** fixed penultimate, shifting with suffixes. Careful norm: antepenultimate in past
  *-liśmy*/*-liście*, in the conditional singular and 3pl (*-łbym*, *-łbyś*, *-łby*, *-liby*) and
  in *-yka*/*-ika* loans; fourth from the end in the conditional *-libyśmy*/*-libyście*; everyday
  penultimate accepted throughout (`stress-exceptions-and-variation`). No tone, no pitch accent:
  P2 is stress only.

**Hard contrasts per native language** (feed the pronunciation card and the contrast notes of the
map) [I]:

| Native | Hardest | Positive transfer |
|---|---|---|
| en | three sibilant series (English has two places); *y* vs *i*; nasal vowels; clusters; unaspirated *p t k*; no vowel reduction; reading *w* as [w] | *ł* = English *w*; *sz*, *cz* close to *sh*, *ch* |
| es | *sz*, *ś*, *ż*, *ź*; *cz* vs *ć*; *y*; voiced fricatives; epenthetic *e* before *s*-clusters | trilled *r*; pro-drop; vowel clarity |
| zh-Hans | voiced vs voiceless obstruents; clusters; final consonants; no lexical tone (pitch must not mark words) | *s/sh/x* and *c/ch/q* as a partial bridge to the three series |
| hi | *ś*/*ć* vs *sz*/*cz*; *y*; dental not retroflex *t*, *d* (Polish *sz* is retroflex but *t* is not) | nasal vowels; aspiration control |
| pt-BR | palatalised *t*, *d* before *i* (heard as *ć*, *dź*); final vowel reduction; Polish *ę* before stops | nasal vowels (with care) |
| fr | phrase-final stress; uvular *r*; *h*/*ch*; *y* | nasal vowels (realisations differ) |

**Connected speech (P3):** voicing assimilation inside and across words; Kraków–Poznań voicing
before vowels and sonorants across word boundaries versus Warsaw devoicing
(`regional-standard-pronunciation`); cluster simplification and reduced function words in fast
speech (`connected-speech-reductions`); one-consonant prepositions *w*, *z* fuse with the next
word.

**Intonation (P4):** falling declaratives; rising yes/no questions without *czy*; fall on
wh-questions; list rises; marked contours for surprise, irony and politeness (`question-intonation`,
`intonation-patterns`, `expressive-intonation`).

**Script–sound mapping (P5):** near one-to-one from spelling to sound; the reverse is not
(*ó*/*u*, *rz*/*ż*, *ch*/*h* sound alike; voicing hides spelling). So reading aloud is easy early
and spelling is a B1 concept (`spelling-o-u-rz-z-ch-h`). The softness rule (*i* before a vowel
marks softness and is not a vowel) is the one reading trap (`soft-consonants-and-i`).

**Reading aids (S3) and fading** *(judgement)*: no aid is needed for script. Two optional aids:
a stress dot on words with exceptional stress (A1–A2 cards only), and a softness underline on
*si*, *ci*, *ni*, *zi*, *dzi* before vowels (A1 only). Both are off by default from A2 and removed
at B1.

**ASR and TTS.** Polish is well served: Omnilingual ASR reports `pol_Latn` at CER 1.9 on 667.0 h
[V-doc: `docs/languages/pl.md` S6]; Azure pronunciation assessment lists pl-PL [V-doc:
`docs/curriculum/pl.md`, pronunciation inventory notes]. What ASR **can** score today from the
transcript: word identity, the sibilant series where they change words, *y*/*i*, missing or
inserted syllables in clusters. What it **cannot**: nasal-vowel realisation (several correct
variants), stress placement, voicing assimilation, *r* quality and intonation. These stay
feedback-only until phoneme scoring exists. **How pronunciation concepts are proven** (resolver,
9 Dec 2026): by discrimination and choice items (AXB, minimal-pair choice, sound-to-spelling,
stress-position choice), which are recognition evidence under `MasteryRule`. Production through
Say it or read-aloud is practice with transcript feedback only and proves nothing [V-doc:
`ios/Okiri/Services/FeedProving.swift`]; a transcript match also mostly measures the recogniser's
spelling bias, not the contrast. Pronunciation concepts are excluded from level-up (D8). ASR normalises spoken forms (*e* for final *ę*) into
standard spelling, so the grader must not penalise them. TTS: use a neutral standard voice;
never synthesise regional or dialect speech as a model (real tagged clips only).

**What the pronunciation card must show:** the letter(s) and sound, a minimal-pair family
label, mouth-position note for the three sibilant places, a "said as" note for final *ę* and
for devoicing, and a regional note where it applies.

---

## §4 Frequency vocabulary plan

**Primary source: FrequencyWords 2018 `pl_full` (OpenSubtitles 2018), CC BY-SA 4.0 content,
lemmatised by Okiri with Morfeusz 2.**
- **Licence checked at the source today (9 December 2026)** [V]: the repository README says,
  under "License": "MIT License for code. CC-by-sa-4.0 for content." The `LICENSE` file is the
  MIT licence text ("Copyright (c) 2016 Hermit Dave"), which covers the code only. URL:
  https://github.com/hermitdave/FrequencyWords (README and LICENSE read through
  raw.githubusercontent.com).
- **The file** `content/2018/pl/pl_full.txt` was downloaded today: **1,491,400 word-form types,
  237,307,833 tokens** [V computed], matching the map's figures of 8 December. Format: one
  lower-case form and its count per line. The README names the source as the OPUS
  OpenSubtitles 2018 corpus.
- **Why it is primary for now** *(judgement)*: it is the largest Polish list with a licence that
  allows commercial use; subtitles are the closest open proxy for the speech the feed carries;
  and it is the same list the map already used for its A1 evidence.
- **Reconciliation with the brief and the plan** (resolver, 9 Dec 2026). This deviates from two
  Okiri documents, and says so: `docs/languages/pl.md` §2.1 ranks Okiri pool captions first and
  FrequencyWords sixth, as a word-form check, and `vocabulary-frequency-plan.md` §1.3(6) says not
  to use "raw FrequencyWords (forms only, uncleaned)" [V-doc]. (Lexique, chosen for French, is a
  lemmatised, cleaned list, so it is not a precedent for raw FrequencyWords.) The deviation is
  limited: (a) FrequencyWords is the **interim** primary only, for the lemma table built before
  the pool captions reach the brief's target of at least 2M running words; then the roles swap
  as in the brief, pool captions primary and FrequencyWords a check. (b) What is used is not the
  raw list: Morfeusz 2 lemmatisation, NKJP 1M proportions for ambiguous forms and the
  normalisation below supply the lemmas and the cleaning that the plan's objection is about.
  (c) The brief's rule stands: **subtitle ranks never decide a placement alone**; can-do-driven
  items are placed by can-do. The choice is logged as an owner decision (§5, item 13).
- **Its weaknesses:** word forms, not lemmas; mostly translated English-language films [V-doc:
  `docs/languages/pl.md` §2.1 caveat], so it overstates some words and understates Polish
  realia (*wigilię* ranks about 17,000 and *imieniny* about 120,000 [V computed]); the raw
  subtitles behind it carry no formal licence (§5).

**Companion (written register and lemma calibration): NKJP 1M**, the manually annotated
one-million-word subcorpus of the National Corpus of Polish. **Licence checked today** [V]:
IPI PAN's page says it is "available on CC-BY licence (NKJP tagset)", and the NKJP project
page says "The manually annotated 1-million word subcorpus of the NJKP, available on CC-BY
4.0." (sic). The archive `NKJP-PodkorpusMilionowy-1.2.tar.gz` is listed (170,796,368 bytes per
the server's header today) but was not opened; the licence file inside it is unread. CC BY has
no share-alike, so counts from it carry attribution only.

**Fallback if share-alike is unacceptable to the owner:** NKJP 1M alone (CC BY 4.0) for the
A1–B2 bands (a 1M-word corpus gives stable ranks only to a few thousand lemmas [I]), plus
Okiri's own pool-caption counts for B2–C2 once storage terms are cleared (`docs/languages/pl.md`
§2.1 rows 1–2). **Not cleared today:** the Leipzig Corpora Collection (CC BY per Wiktionary
[V-doc: `vocabulary-frequency-plan.md` §1.1]; its pages returned an anti-bot page today, so the
licence was not read at the source); Spokes and SpokesBiz (CC BY-NC-ND 4.0, NonCommercial
[V-doc: map]); SUBTLEX-PL (research only [V-doc: map]); KWJP (no licence stated [V-doc: map]).

**Lemmatiser:** **Morfeusz 2 with the SGJP/Polimorf inflection data**, IPI PAN. **Licence
checked today** [V]: the licence page states that "Program i zawarte w nim dane fleksyjne
zostają niniejszym nieodpłatnie udostępnione na tzw. dwuklauzulowej licencji BSD" (the program
and its inflection data are released free of charge under the two-clause BSD licence), and its
FAQ answers "Czy istnieje osobna licencja komercyjna na Morfeusza SGJP? Nie." (Is there a
separate commercial licence for Morfeusz SGJP? No.) The same page notes that only the analysis
data (the list of inflected forms), not the whole SGJP dictionary, is BSD. URL:
http://morfeusz.sgjp.pl/doc/license/. **Disambiguation:** forms in a frequency list have no
context, so a tagger cannot be run on them. Method *(judgement)*:
1. Analyse each form with Morfeusz 2. Forms with one lemma add their count to that lemma.
2. Forms with several lemmas (for example *mam*, *są*, *tym*, *mi*) split their count in the
   proportions the same form shows in NKJP 1M (CC BY), where it is hand-disambiguated.
3. Forms absent from NKJP 1M split equally and are flagged; flagged forms in the top 12,000
   lemmas get an LLM check with a confidence flag.
4. Unknown forms (names, English, typos, forms without diacritics) go to the normalisation
   step below; what survives unanalysed is dropped from ranking and logged.
Nothing GPL or NC is used (spaCy `pl_core_news_*` is GPL-3.0 [V-doc: `docs/languages/pl.md`
§2.3]).

**Normalisation** [I unless marked; *(judgement)* for the choices]:
- Unicode NFC; lower case (the file is already lower case [V computed: first lines]).
- Drop tokens with digits or non-letters, single letters other than the prepositions *w*, *z*,
  *o*, *i*, *a*, *u*, and subtitle artefacts.
- **Missing diacritics:** subtitle files sometimes lack them. A diacritic-less form that is not
  itself a Polish form and has exactly one restoration is merged into the restored form; if
  ambiguous (*zona* / *żona*), it is dropped, not guessed.
- **English tokens** (*okej*, *sorry*) are kept when Morfeusz or the Polish loan list accepts
  them, else dropped.
- **Proper names** dropped by the Morfeusz name tags, except place and holiday names that
  vocabulary concepts teach.
- **2026 spelling changes** do not affect lower-case counts except *nie* + participle written
  together; both spellings count to the same lemma.
- **Lemma linking:** aspect pairs (*robić*/*zrobić*), transparent diminutives (*kawka*/*kawa*)
  and feminine job titles stay separate lemmas in the ranking but are linked, so the learner's
  known-lemma count can treat a transparent pair as one item (map, "Vocabulary targets"; the
  counting rule is an open owner decision, §5).

**Rank bands per level** (cumulative lemma targets from the map; lemma ranks after the steps
above) *(judgement)*:

| Level | Lemma ranks taught or expected | Cumulative target | Form coverage at that many forms (not lemmas) [V computed, `pl_full`] |
|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | top 1,000 forms cover 64.1% of tokens |
| A2 | 1,001–2,000 | ~2,000 | 2,000 forms: 70.4% |
| B1 | 2,001–3,000 | ~3,000 | 3,000 forms: 73.9% |
| B2 | 3,001–5,000 | ~5,000 | 5,000 forms: 78.1% |
| C1 | 5,001–8,000+ | ~8,000+ | 8,000 forms: 81.9% |
| C2 | 8,001–12,000+ | ~12,000+ | 12,000 forms: 84.9% |

Form coverage is shown only as a floor: one Polish lemma has many forms, so lemma coverage at
the same count is much higher.

**How the bands relate to the vocabulary concepts** *(judgement)*: the themed vocabulary
concepts name only part of each band (A1 scopes about 950 lemmas, A2 about 450 more, B1 about
420, B2 about 660, C1 about 730; reviewer B's count). The rest of each band is taught through
the frequency stream: tap-to-learn in the feed and per-lemma SRS, in rank order within the
learner's band. That stream counts toward the receptive lemma target (the known-lemma estimate
shown to the learner), **not** toward level-up, which counts concepts only; a vocabulary concept
is mastered on its own named scope. The lemma curve is computed after the Morfeusz step, not
estimated here. Can-do-driven items (holidays, admin, regional words) are placed by can-do, not
by rank, and are tagged so they do not distort the coverage audit.

**Share-alike consequence** (`vocabulary-frequency-plan.md` §1.2, which this follows; CC BY-SA
4.0 §3(b) read today [V]: "if You Share Adapted Material You produce … The Adapter's License You
apply must be a Creative Commons license with the same License Elements, this version or later,
or a BY-SA Compatible License."):
- **Server-side ranking only** (Supabase `word_frequency`, clients get "teach next" and per-clip
  band shares): nothing is shared, so share-alike does not trigger; attribution as good practice.
  This is safe for copyright, but `vocabulary-frequency-plan.md` §1.2 rates the database-right
  side only Medium: if clients come to receive per-lemma ranks for large parts of the list
  through per-clip payloads, insubstantial portions can add up to a substantial one (CC BY-SA 4.0
  §4(b)). Then treat it as the bundled case below, or keep payloads to band shares only
  [V-doc: `vocabulary-frequency-plan.md` §1.2, row A].
- **A lemma-rank table bundled in the app:** that file, and only that file, is released under CC
  BY-SA 4.0, credited to FrequencyWords (Hermit Dave) and OpenSubtitles 2018 via OPUS, marked as
  modified (lemmatised, normalised, re-ranked), and published DRM-free at a public URL. NKJP 1M
  proportions used inside it add a CC BY credit to IPI PAN. Morfeusz 2 is credited under its BSD
  notice wherever its data or program ships (BSD needs the copyright notice kept).
- **Not released:** lesson content, glosses (kept in a separate file keyed by lemma), code,
  backend, clip pool and user data.

---

## §5 Open questions and owner decisions

1. **Counting rule for aspect pairs, diminutives and feminine forms** in the learner's lemma
   count (map, "Vocabulary targets"): one item or two. Owner decision.
2. **Share-alike or not:** ship a CC BY-SA rank table in the app (case B) or keep ranks
   server-side only. If the owner refuses share-alike entirely, use the NKJP 1M fallback (§4).
3. **OpenSubtitles provenance:** OPUS gives the subtitles no formal licence [V-doc:
   `vocabulary-frequency-plan.md` §1.1, inferred there]. Counts are facts, but a lawyer should
   confirm the same answer as for Lexique (`vocabulary-frequency-plan.md` §1.5).
4. **NKJP 1M archive:** the licence was read on two web pages, not in the archive; open it and
   record its licence file before use.
5. **Leipzig:** not verified (anti-bot page). If needed as a CC BY news-register check, read the
   terms in a browser and record them.
6. **Concraft-pl or another tagger model licence** if context tagging of Okiri's own captions is
   added later (code BSD-style [V-doc: `docs/languages/pl.md` S18]; model terms unread).
7. **New concepts and one re-level placed by AI judgement only** (map header): especially
   `powinien-should` at A2 (some programmes put it at A1), `two-way-prepositions` at B1 (some at
   A2) and `ordinals-and-dates`, re-levelled from B1 to A2 by the resolver. Neither AI reviewer
   could test these against PRG and the certificate requirements, which no one has read [I].
8. **Accepting *tą* for *tę*** in speech-like tasks (`demonstratives-ten-ta-to`) and the status of
   *Witam* in emails (`formal-register`): stated as [I]; check against PWN *Poradnia*.
9. **FE-21 exemption** for the recognition-only grammar concepts
   (`mobile-person-endings-recognition`, `literary-forms-recognition`), already asked in the map.
   The other recognition-only concepts (`strong-language-awareness`,
   `regions-and-regional-languages` and four pronunciation concepts, listed in the map's grading
   notes) are not grammar and need only the `productive` flag set to false; the index
   `docs/curriculum/README.md` should list them for pl.
10. **`typing-polish-diacritics` category:** placed under pronunciation (excluded from level-up)
    as Amharic's `script-keyboard-input` is; Greek put its typing concept under grammar. The
    shared standard (session 7) should settle one category.
11. **The index `docs/curriculum/README.md`** still lists pl at 216 concepts (60/40/42/…); it is
    outside this session's files, so the integrator updates it to 225 (61/44/46/33/24/17).
12. **No native-speaker review exists or is planned** for this pass; every Polish label here is
    [I]. The AI reviewers' unresolved items go to the disagreement log in `reviews/pl.md`.
13. **Frequency source order** (§4 reconciliation): FrequencyWords lemmatised through Morfeusz as
    the interim primary, against the brief's pool-captions-first order and
    `vocabulary-frequency-plan.md` §1.3(6). Owner decision: accept the interim order, or wait for
    pool-caption counts before building the lemma table.
14. **Capitalisation of feast and custom names** (`holidays-and-customs-vocab`) and the exact RJP
    2026 rule for *by* after conjunctions (`conditional-full`): check PWN and the RJP rule text
    and cite the item numbers.
15. **Per-block item specifications.** The §2 evidence convention maps every mastery line onto
    `MasteryRule`; the exact productive frame per grammar block is written with the content.

---

## §6 Sources

Opened today, 9 December 2026 [V]:
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
- FrequencyWords LICENSE (MIT, code): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE
- FrequencyWords `pl_full` and `pl_50k`, downloaded and counted:
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/pl/pl_full.txt
- National Corpus of Polish, IPI PAN CLIP page (1M subcorpus "available on CC-BY licence"):
  https://clip.ipipan.waw.pl/NationalCorpusOfPolish ; archive header only:
  https://clip.ipipan.waw.pl/NationalCorpusOfPolish?action=AttachFile&do=get&target=NKJP-PodkorpusMilionowy-1.2.tar.gz
- NKJP tools and resources page ("available on CC-BY 4.0"): http://nkjp.pl/index.php?page=14&lang=1
- Morfeusz 2 licence and FAQ (two-clause BSD, program and inflection data):
  http://morfeusz.sgjp.pl/doc/license/
- Creative Commons BY-SA 4.0 legal code, §3(b): https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
- Leipzig Corpora Collection, attempted, anti-bot page returned (not read):
  https://wortschatz.uni-leipzig.de/en/download/Polish

Okiri documents [V-doc]:
- `docs/curriculum/pl.md` (the map, revised today), `docs/curriculum/can-do.md`,
  `docs/curriculum/README.md`, `docs/curriculum/notes/README.md` (the standard)
- `docs/languages/pl.md` (§2 frequency plan, §2.3 engine notes, sources S6, S16–S18)
- `docs/content-sources/by-language/slavic-greek-turkish.md` (Polish section)
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning, share-alike)
- `ios/Okiri/Models/ConceptTaxonomy.swift` (skimmed: concepts load as
  `Concept(id:name:category:cefrLevel:prerequisites:description:)`, with `productive` set from
  `recognitionOnlyIds`; the file holds the French taxonomy only today). That per-language maps
  load as bundles by code comes from the map's implementation-list note and `lingala-pilot.md`
  §2.1 [V-doc], not from the Swift file.
- `ios/Okiri/Services/MasteryRule.swift`, `ios/Okiri/Services/FeedProving.swift` (headers) and
  `ios/Okiri/Models/Models.swift` (`QuestionType`), for the §2 evidence convention

Reference descriptions named but not opened today [I]: Sadowska (2012); Swan; Dukiewicz and
Sawicka; Wierzchowska; Madelska and Witaszek-Samborska; PRG programmes; PSO certificate
requirements (Dz.U. 2016 poz. 405).
