# Slovak (sk): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026. Written to the standard in
`docs/curriculum/notes/README.md`. AI-drafted only: no native speaker or Slovak linguist has
reviewed it, and none is assumed or promised. Two independent AI reviewer passes follow in
`docs/curriculum/reviews/sk.md` (resolver's file, not this one).

**Resolver pass (9 December 2026, session 8).** Both AI reviews were resolved into this file and
the map: one concept added (`telling-the-time`, 228 in all), recognition-only concepts declared, an
evidence convention added at the head of §2, and the blocks named in `reviews/sk.md` rewritten.
Every change is listed in the resolution table there.

**Variety taught:** Standard Slovak (*spisovná slovenčina*) in its real spoken form, to the norm of
the Ľudovít Štúr Institute of Linguistics (JÚĽŠ SAV); accepted spoken variants (*l* for *ľ*, *e* for
*ä*) are not marked wrong in speech; Czech is recognised from B1 and never taught as Slovak [V-doc:
`docs/curriculum/sk.md`, "Variety and orthography"].

**What was verified today (9 December 2026).**
- The map `docs/curriculum/sk.md` after this session's revisions (author, then resolver): 228 concepts (205 counted for
  level-up), `validate.py` OK; all 103 shared ids of `can-do.md` §2 present [V computed: `python3
  docs/curriculum/validate.py docs/curriculum/sk.md`, and an id-by-id check against `can-do.md` §2].
- FrequencyWords: the repository `README.md` ("MIT License for code. CC-by-sa-4.0 for content.") and
  `LICENSE` (MIT), and the file `content/2018/sk/sk_full.txt`, downloaded and counted [V; V computed].
- The Slovak National Corpus (SNK) frequency-list page and the spoken-corpus page: the lists are
  openly downloadable, but **no licence or terms of use are stated** on the list page; the
  downloaded spoken lemma list `s-hovor-6.0-lemma_frequency.txt` has no licence header [V; V
  computed]. The corpora page states that use for research purposes is free after registration [V].
- UD_Slovak-SNK `LICENSE.txt` (CC BY-SA 4.0) and Stanza 1.15.1 on PyPI (Apache License 2.0) [V].
- wordfreq README: Slovak is supported from three sources, data under CC BY-SA 4.0, and the data is
  "unlikely to be updated again" [V].
- The CC BY-SA 4.0 legal code, §3(b) ShareAlike [V].
- The Leipzig Corpora Collection Slovak download page could **not** be read: it returned an
  anti-bot ("Making sure you're not a bot!") page to the script. Leipzig is not cleared here.

**Evidence tags.** [V] opened today at the URL in §6; [V computed] computed today from a named
file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every Slovak form in this file is a label**
(morpheme, ending, particle, function word or single citation form) and is [I] unless tagged.
There are no example sentences (`can-do.md` §3).

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" marks a concept added to the map in this session
(revision note in the map header).

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, existence, location | `byt-present`, `mat-and-nemat`, `locative-place` | Existence with *je*, *sú*; absence with *nie je* and *nemáme*; no zero copula in the standard |
| G2 | Nominal marking | `noun-gender-and-animacy`, `no-articles`, `accusative-singular`, `locative-place`, `genitive-in-chunks`, `instrumental-with`, `genitive-case`, `dative-case`, `locative-instrumental-full`, `plural-and-virile-forms`, `adjective-declension`, added: `noun-declension-patterns`, `stem-alternations-and-mobile-vowels`, `names-and-surnames` | Six cases, three genders, masculine animacy, a separate plural for men. The model-noun patterns, stem changes and surname declension had no home |
| G3 | Pronouns, pro-drop | `personal-pronouns-and-drop`, `possessives`, `demonstratives`, `pronoun-case-forms`, `reflexive-svoj`, `indefinite-negative-pronouns`, added: `reflexive-pronoun-seba-and-reciprocals` | The full reflexive *seba*, *sebe*, *sebou* was missing |
| G4 | Verb agreement | `present-conjugation-types`, `past-tense-l-participle`, `past-tense-full`, `plural-and-virile-forms` | Gender agreement in the past and conditional |
| G5 | Present | `present-conjugation-types` | |
| G6 | Past | `past-tense-l-participle`, `past-tense-full`, `aspect-in-tenses` | One past tense; the pluperfect is literary (`literary-and-archaic-forms`) |
| G7 | Future | `future-and-perfective`, `aspect-in-tenses` | *budem* plus imperfective; perfective present |
| G8 | Aspect | `verbal-aspect-pairs`, `aspect-in-tenses`, `aspect-in-narrative`, `iterative-verbs`, added: `secondary-imperfectives`, `determinate-motion-verbs` | No perfect tense (N/A); resultative states with *mať* plus passive participle noted under `passive-participles` |
| G9 | Negation | `negation-ne`, `indefinite-negative-pronouns`, `genitive-case` (genitive after negation: set phrases only, recognition) | Negative concord |
| G10 | Questions | `yes-no-questions`, `question-words`, `question-intonation`, `indirect-speech-and-ci`, added: `tag-questions` | Tags *však?*, *nie?*, *že?* were not named |
| G11 | Imperatives, hortatives | `imperative-basic`, `imperative-full`, added: `nech-and-wishes` | Third-person *nech* was missing |
| G12 | Modality | `modals-and-infinitive`, `conditional-polite`, `conditional-full`, added: `should-mal-by-and-treba`, `epistemic-modality-and-vraj` | *mal by*, *treba*, *dá sa* and epistemic *musí byť* had no home |
| G13 | Comparison | `comparative-superlative` (re-described: equality), added: `adverbs-from-adjectives` | Adverb formation and adverb comparatives were missing |
| G14 | Quantity | `numbers-time`, `numbers-and-noun-forms`, `numerals-and-case`, `numeral-groups`, `ordinals-and-dates`, `numeral-declension`, added: `quantifiers-and-genitive` | No classifiers (N/A) |
| G15 | Space, motion | `locative-place`, `motion-to-places`, `locative-instrumental-full`, `prefixed-motion-verbs`, `directions-vocab`, added: `location-vs-direction`, `determinate-motion-verbs` | Two-way prepositions (accusative against locative or instrumental) were implicit only |
| G16 | Time | `numbers-time`, `days-months-seasons`, `time-expressions` (re-described: duration, frequency; *o* + accusative against *o* + locative ordinal), `ordinals-and-dates`, added on review: `telling-the-time` | Clock time (*pol*, *štvrť na*, *trištvrte na*, *o* + locative ordinal) had no home (review A3) |
| G17 | Coordination | `conjunctions-a-ale-alebo`, `everyday-connectors` | |
| G18 | Adverbial clauses | `subordinators`, `aby-clauses`, `concessive-clauses`, `cause-and-consequence`, added: `time-clauses` | *kým*, *až*, *odkedy*, *len čo* were missing |
| G19 | Relative clauses | `relative-ktory-co`, `relative-ktory-cases`, added: `correlatives-ten-kto-to-co` | *ten, kto* and *to, čo* had no home |
| G20 | Complement clauses, reported speech | `subordinators`, `indirect-speech-and-ci`, `aby-clauses` | No tense backshift |
| G21 | Conditionals | `conditional-polite`, `conditional-full`, `past-conditional` | |
| G22 | Voice, valency | `reflexive-sa-si`, `reflexive-passive`, `passive-participles`, `nominal-style-and-passive`, added: `causative-dat-nechat`, `reflexive-pronoun-seba-and-reciprocals` | Causative and reciprocal were missing; no applicative (N/A) |
| G23 | Mood | `conditional-polite`, `conditional-full`, `aby-clauses`, added: `nech-and-wishes` (optative *kiežby*), `epistemic-modality-and-vraj` (reportive *vraj*) | No grammatical evidential; *vraj* is a lexical reportive |
| G24 | Non-finite forms | `modals-and-infinitive`, `passive-participles`, `verbal-nouns`, `adverbial-participles`, `adjectival-participles` | No serial verbs (N/A) |
| G25 | Information structure | `clitic-second-position`, `word-order-and-emphasis`, `clitic-cluster-order`, `colloquial-syntax`, `stylistic-word-order`, added: `focus-particles` | Focus words and their scope were missing |
| G26 | Word formation | `prefixed-verbs-meaning`, `verbal-nouns`, `iterative-verbs`, `word-building`, `adjective-declension` (possessive adjectives), added: `diminutives`, `stem-alternations-and-mobile-vowels` | No productive reduplication (N/A) |
| G27 | Discourse particles | `everyday-particles`, `spoken-fillers`, added: `focus-particles`, `attitude-particles`; also `high-frequency-spoken-forms` (pronunciation, not counted for level-up; the productive coverage is the other four) | *predsa*, *hádam*, *azda*, emphatic *-že* were missing |
| G28 | Ellipsis, cohesion | `personal-pronouns-and-drop`, `written-cohesion`, `complex-sentence-architecture`, `colloquial-syntax` | |
| G29 | Honorifics, politeness | `tykanie-and-vykanie`, `titles-and-address`, `polite-requests`, `formal-register`, `conditional-polite` | Grammaticalised as plural *vy* with plural verb agreement; archaic third-person address only for recognition (`literary-and-archaic-forms`) |
| G30 | Literary, archaic | `literary-and-archaic-forms`, `literary-and-journalistic-register`, `rare-and-literary-lexicon` | Recognition only |

### Pronunciation (P)

| # | Area | Covered by |
|---|---|---|
| P1 | Inventory, hard contrasts | `letters-and-diacritics`, `soft-consonants`, `diphthongs-and-a-umlaut`, `syllabic-r-l`, `dz-dz-and-ch`, `consonant-clusters-and-voicing` |
| P2 | Stress, length, tone | `first-syllable-stress`, `vowel-length`, `rhythmic-law`, `vowel-length-contrasts`; no tone or pitch accent (N/A) |
| P3 | Connected speech | `consonant-clusters-and-voicing`, `assimilation-across-words`, `connected-speech-reductions`, `high-frequency-spoken-forms` |
| P4 | Intonation | `question-intonation`, `intonation-patterns`, `emphatic-stress-and-focus`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound, reading aloud | `letters-and-diacritics`, `alphabet-and-spelling-aloud`, `reading-aloud-standard` |
| P6 | Regional accents | `dialect-pronunciation`, `regional-accents`, `soft-consonants` (western *l*) |

### Vocabulary (V)

| # | Area | Covered by |
|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 present [V computed] |
| V2 | Cumulative lemma targets | Map §3 (~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+); rank bands in §4 here |
| V3 | Word formation, collocation | `word-building`, `prefixed-verbs-meaning`, `verb-noun-collocations`, added: `diminutives` |
| V4 | Culture-bound vocabulary | `family-vocab`, `food-drink-vocab`, `titles-and-address`, added: `holidays-and-customs-vocab` (name days), `names-and-surnames` (*-ová*) |

### Register (R)

| # | Area | Covered by |
|---|---|---|
| R1 | Address, politeness | `greetings-politeness`, `tykanie-and-vykanie`, `titles-and-address`, `polite-requests`, `formal-register` |
| R2 | Spoken vs written, online | `high-frequency-spoken-forms`, `informal-messages`, `spoken-vs-standard`, `online-tone-and-register`, `media-register` |
| R3 | Varieties, code-switching | `czech-in-slovak-life`, `everyday-slang-and-loans`, `regional-lexical-variation`, `dialect-awareness`, `language-contact`, `register-switching`, `social-meaning-of-variation` |
| R4 | Strong language | `strong-language-awareness` (recognition only), `colloquial-lexicon` |

### Script and orthography (S)

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | `letters-and-diacritics`, `rhythmic-law`, `i-y-spelling`, `orthography-and-norm-points`, added: `capitals-and-commas`, `spelling-s-z-and-voicing`; Latin script, no script track |
| S2 | Typing and input | added: `typing-slovak-diacritics` |
| S3 | Reading aids and fading | Covered by policy (§3 aids, faded by B1); no concept id. Spelling is close to phonemic and stress is fixed. Two optional aids (a length highlight on long vowels and a softness hint on *de, te, ne, le, di, ti, ni, li* in native words outside the exception list) *(judgement)* |

### Language-specific needs beyond the checklist

| Need | Concept ids |
|---|---|
| Vowel length and the rhythmic law, which change endings | `vowel-length`, `rhythmic-law`, `vowel-length-contrasts`, `adjective-agreement`, `orthography-and-norm-points` |
| Six cases taught as chunks first, paradigms later | `locative-place`, `motion-to-places`, `genitive-in-chunks`, `instrumental-with`, `noun-declension-patterns` |
| Masculine animacy and the plural for men | `noun-gender-and-animacy`, `plural-and-virile-forms`, `numeral-groups`, `stem-alternations-and-mobile-vowels` |
| Short words in second place | `clitic-second-position`, `clitic-cluster-order`, `reflexive-sa-si` |
| Aspect pairs, prefixes and motion verbs | `verbal-aspect-pairs`, `prefixed-verbs-meaning`, `secondary-imperfectives`, `iterative-verbs`, `prefixed-motion-verbs`, `determinate-motion-verbs` |
| Dative experiencer constructions | `dative-experiencer`, `liking-mat-rad-pacit-sa` |
| Soft consonants and the *ä* and *ľ* variation | `soft-consonants`, `diphthongs-and-a-umlaut`, `reading-aloud-standard` |
| *i* or *y* and spelling against sound | `i-y-spelling`, `spelling-s-z-and-voicing` |
| Women's surnames in *-ová* | `names-and-surnames` |
| Czech in Slovak life, and Czech drift in generated text | `czech-in-slovak-life`, `everyday-slang-and-loans` |
| Eastern stress and regional speech | `dialect-pronunciation`, `dialect-awareness`, `regional-lexical-variation` |
| Minority languages (Hungarian, Romani, Rusyn, Ukrainian) | `language-contact` |

---

## §2 Grammar and usage notes, per concept

228 blocks, one per concept id, by level then category, in map order. "Mastery" means the
evidence the mastery engine counts; recognition-only concepts say so. Contrast labels by native
language: en, es, zh-Hans, hi, pt-BR, fr.

**Evidence convention** (added on review, B2; applies to every block) [V-doc:
`ios/Okiri/Services/MasteryRule.swift`, `missingProof`]. The engine counts three kinds of evidence:
**recognition**, **recall** and, for grammar and phrasing, one **productive use**, on at least
`Tuning.masteryProofMinDays` distinct days; a recognition-only concept (`productive == false`, map
header list) needs recognition on those days only. The short words in the "Mastery" lines map onto
it as follows:
- **Recognition** = a multiple-choice or true/false item, a sort or tile choice, or a feed card that
  asks what a tapped form means or does in a real clip (lesson path and feed path both count).
- **Recall** = a fill-blank or translation item typed by the learner on a form or word not shown on
  the same screen (an unseen noun, verb or frame slot).
- **One productive use** = a typed or spoken reply in a scene or Text task in which the target form
  or frame appears, correct, and is credited by the scene's grader (scene target for A1–B1, the AI
  rubric for B2–C2). "Production", "uses", "in role-play", "in writing" in a block mean this.
- **Pronunciation** concepts are proven by discrimination and choice items (recognition) and
  transcript-checked recall; Say it and read-aloud give feedback and prove nothing on their own;
  they never count for level-up (D8).
- **Vocabulary** blocks: recognition in a clip or card, then typed recall in context; themed sets
  are mastered per lemma through spaced recall, and the concept on the share of its pinned lemmas
  recalled. Every vocabulary entry at every level carries the base fields lemma, gender and
  animacy for nouns, aspect partner for verbs and long-vowel marking (B5); a block's "Each entry
  carries" line lists only what it adds.
- **Percentages** in a block are content-QA targets, never the mastery threshold.

### A1

#### `noun-gender-and-animacy` · A1 · grammar
- **Form:** masculine mostly in a consonant; feminine mostly in *-a*, some in a soft consonant (*-osť*, *-eň*); neuter in *-o*, *-e*, *-ie*, *-a* (*-a* after a soft stem, *dievča* type); masculine split into animate (people, animals) and inanimate.
- **Meaning and use:** gender drives every adjective, pronoun and past-tense ending; animacy changes the accusative singular and the nominative plural.
- **Typical errors:** en, zh-Hans, hi-less-so: no gender intuition; es, pt-BR, fr: transfer the gender of the cognate (wrong for many words); everyone treats *-a* masculines (*hrdina*, *kolega*) as feminine.
- **Teach and test:** every noun arrives with a gender colour and an animacy tag; sort-by-ending recognition first, then agreement in pairs with *ten*, *tá*, *to*. Mastery: correct agreement on unseen nouns in tiles and typed answers.

#### `no-articles` · A1 · grammar
- **Form:** none; definiteness through context, word order and *ten*, *tá*, *to*; *jeden* only for "a certain".
- **Meaning and use:** new information goes late in the clause, known information early (`word-order-and-emphasis`).
- **Typical errors:** en, es, pt-BR, fr: inserting *ten* everywhere as "the" or *jeden* as "a"; zh-Hans and hi learners transfer well.
- **Teach and test:** one short explanation, then items where an inserted demonstrative is flagged as unnatural, not wrong. Mastery: no spurious *ten* or *jeden* across production items.

#### `personal-pronouns-and-drop` · A1 · grammar
- **Form:** *ja, ty, on, ona, ono, my, vy, oni, ony*; *oni* for groups with a man, *ony* for all other groups.
- **Meaning and use:** the verb ending carries person; an overt pronoun signals contrast or emphasis.
- **Typical errors:** en, fr, zh-Hans: overusing pronouns (grammatical but heavy); everyone: *oni* against *ony*.
- **Teach and test:** recognition of the person from the ending alone; production with pronoun omitted by default. Mastery: dropped pronouns in neutral answers, kept only for contrast.

#### `byt-present` · A1 · grammar
- **Form:** *som, si, je, sme, ste, sú*; negative *nie som, nie si, nie je, nie sme, nie ste, nie sú*, written as two words.
- **Meaning and use:** identity, origin, job, location, state; *som* and *si* are also the past auxiliary later.
- **Typical errors:** es, pt-BR: looking for a second "be"; everyone: writing *nieje*; zh-Hans: omitting the copula before adjectives.
- **Teach and test:** paradigm in tiles, then the negative as a separate card. Mastery: correct forms in typed and spoken answers, including the separated negative.

#### `present-conjugation-types` · A1 · grammar
- **Form:** first-person endings *-ám, -ím, -em, -iem*, shortened to *-am, -im* after a long stem syllable (rhythmic law); third plural *-ajú, -ia, -ú/-u, -ejú, -ujú* (*-ia* is a listed exception to the rhythmic law) [I]; the stem is learnt from the first person singular. Frequent irregular presents as chunks: *som* (`byt-present`), *idem*, *jem*, *viem*, *chcem* [I].
- **Meaning and use:** covers present and, with perfective verbs, future meaning (`future-and-perfective`).
- **Typical errors:** guessing the class from the infinitive; long *-ám*/*-ím* kept after a long stem syllable (rhythmic law); *viem* and *idem* regularised from the infinitive; es and pt-BR learners mix up the plural endings.
- **Teach and test:** learn each verb as infinitive + first person + third plural; the four irregulars as chunks before the patterns; pattern-sort drills (recognition), then fill-blank on unseen verbs of a known type (recall) and a scene reply (productive). Mastery: correct endings on frequent verbs of all four types and the four irregulars.

#### `mat-and-nemat` · A1 · grammar
- **Form:** *mám, máš, má, máme, máte, majú*; negative with *ne-* attached (*nemám*).
- **Meaning and use:** possession, age (with *rokov*), and the shop question with *máte*; "there is none" through *nie je* or *nemáme* plus genitive in chunks.
- **Typical errors:** en: using *byť* for age; everyone: accusative missing after *mám*.
- **Teach and test:** chunk the shop and age frames, then vary the object. Mastery: asks and answers about having in a transaction task.

#### `negation-ne` · A1 · grammar
- **Form:** *ne-* written together with the verb; *nie* before non-verbs and in *nie je*; negative concord with *nikto, nič, nikdy, nikde*.
- **Meaning and use:** double negation is obligatory, not emphatic.
- **Typical errors:** en: one negative only; everyone: writing *ne* apart from the verb.
- **Teach and test:** spelling card for joined *ne-*; concord in tile builds. Mastery: correct spelling and concord in typed answers.

#### `yes-no-questions` · A1 · grammar
- **Form:** statement word order with rising intonation; answers *áno*, *hej*, *nie*, and the very frequent *no*.
- **Meaning and use:** *hej* and *no* are colloquial yes; *áno* is neutral and written.
- **Typical errors:** en and fr: inverting or adding a question word; everyone: hearing *no* as English "no".
- **Teach and test:** audio-first recognition of rise against fall; *no* as a dedicated listening item. Mastery: understands spoken yes-forms; asks with intonation alone.

#### `question-words` · A1 · grammar
- **Form:** *čo, kto, kde, kam, odkiaľ, kedy, ako, koľko, prečo, aký, ktorý*.
- **Meaning and use:** *kde* for where (place), *kam* for where to, *odkiaľ* for where from; *aký* asks about quality, *ktorý* about choice.
- **Typical errors:** everyone: *kde* for direction; es and pt-BR: *aký* against *ktorý*.
- **Teach and test:** match question word to answer type; listening items with *kam*. Mastery: chooses *kde* or *kam* correctly with motion verbs.

#### `clitic-second-position` · A1 · grammar
- **Form:** *sa, si, som, si, sme, ste, by, mi, ti, mu, ho, ma, ťa* after the first stressed word or phrase.
- **Meaning and use:** governs the shape of almost every past, reflexive and conditional clause.
- **Typical errors:** es, pt-BR, fr: placing the short word before the verb by habit; everyone: starting a clause with *sa*.
- **Teach and test:** fixed frames first (name, liking), then tile-ordering with a slot marker. Mastery: correct position in tile builds and typed answers with a fronted element.

#### `accusative-singular` · A1 · grammar
- **Form:** feminine *-a* to *-u*, soft feminine unchanged; inanimate masculine and neuter unchanged; animate masculine *-a*, with a mobile vowel dropping in frequent nouns (the *pes/psa*, *otec/otca* type, `stem-alternations-and-mobile-vowels`).
- **Meaning and use:** direct objects and many prepositions of direction (`motion-to-places`).
- **Typical errors:** everyone: an animate masculine object left without *-a*; keeping the mobile vowel (the *pesa* type); zh-Hans and en: no ending at all.
- **Teach and test:** visible ending first (feminine), then the animate masculine contrast; a few mobile-vowel nouns (dog, father, a frequent name type) pinned as chunks at A1, the rule at A2. Mastery: correct object form on unseen nouns without a mobile vowel, plus the pinned chunks.

#### `locative-place` · A1 · grammar
- **Form:** *v* or *na* plus locative endings (*-e, -i, -u*); fixed *na* places (post office, station, market, square).
- **Meaning and use:** where something is; the commonest prepositional case in the first weeks.
- **Typical errors:** en, es, fr: one preposition for all places; everyone: wrong locative ending choice.
- **Teach and test:** chunked place cards (*v meste*, *na pošte* as labels), then rule. Mastery: correct preposition and ending on taught places.

#### `motion-to-places` · A1 · grammar
- **Form:** *do* plus genitive (towns, buildings); *na* plus accusative (events, open places, *na* places); *k* or *ku* plus dative (people).
- **Meaning and use:** pairs with `locative-place`: *v* place ↔ *do* goal; *na* place ↔ *na* goal.
- **Typical errors:** everyone: *v* plus locative after motion verbs.
- **Teach and test:** paired cards (where / where to) with the same noun. Mastery: correct goal form after *ísť* in mixed items.

#### `genitive-in-chunks` · A1 · grammar
- **Form:** genitive singular after quantities and after *do, z, od, bez, u*.
- **Meaning and use:** prices, portions and "at someone's place" from week one.
- **Typical errors:** using the nominative after a quantity; *u* read as "at" with a locative.
- **Teach and test:** chunks first, no paradigm; recognition before production. Mastery: produces taught chunks; full case in `genitive-case`.

#### `instrumental-with` · A1 · grammar
- **Form:** *s* or *so* plus instrumental (*-om, -ou*); bare instrumental for transport.
- **Meaning and use:** company and means of transport.
- **Typical errors:** using *s* for transport; *s* against *so* before clusters.
- **Teach and test:** two chunk families (with whom; by what). Mastery: correct ending on taught nouns.

#### `adjective-agreement` · A1 · grammar
- **Form:** hard *-ý, -á, -é*, soft *-í, -ia, -ie*; short *-y, -a, -e* after a long syllable (rhythmic law). The type follows the stem's last consonant: hard *d, t, n, l, g, h, ch, k* take *y*; soft consonants take *i*; ambivalent *b, m, p, r, s, v, z* take the adjective's own type (review A1) [I].
- **Meaning and use:** adjective before the noun, agreeing in gender, number and case.
- **Typical errors:** es, pt-BR, fr: adjective after the noun; everyone: long ending after a long stem; *-í* written after a hard stem.
- **Teach and test:** agreement tiles with gender colours; hard/soft stem sort; rhythmic-law spotting. Mastery: correct nominative and accusative agreement in a typed reply.

#### `possessives` · A1 · grammar
- **Form:** *môj, tvoj, náš, váš* inflect like adjectives; *jeho, jej, ich* never change.
- **Meaning and use:** possession; with family words from day one.
- **Typical errors:** es, fr: making *jeho* agree with the possessed noun; en: *jej* against *jeho* by the possessor.
- **Teach and test:** contrast cards (changing against fixed). Mastery: correct forms with family nouns.

#### `demonstratives` · A1 · grammar
- **Form:** *ten, tá, to*; *tento, táto, toto*; *tamten*; the frame *to je*.
- **Meaning and use:** pointing, and the closest thing Slovak has to "the".
- **Typical errors:** *to je* made to agree (it does not); overuse as an article.
- **Teach and test:** pointing tasks with pictures. Mastery: agreement in noun phrases; invariable *to je*.

#### `modals-and-infinitive` · A1 · grammar
- **Form:** *chcieť, môcť, musieť, smieť, vedieť* plus infinitive in *-ť*.
- **Meaning and use:** *vedieť* for skill, *môcť* for possibility and permission, *smieť* for permission (formal).
- **Typical errors:** en, fr: *môcť* for learnt skills; es: *vedieť* against *poznať*.
- **Teach and test:** skill/possibility sorting; transaction frames. Mastery: correct modal choice in context items.

#### `liking-mat-rad-pacit-sa` · A1 · grammar
- **Form:** *mám rád* (male speaker) and *mám rada* (female speaker); *páči sa mi*; *chutí mi*.
- **Meaning and use:** *mať rád* for lasting liking, *páčiť sa* for what pleases now, *chutiť* for taste.
- **Typical errors:** en: subject and object reversed with *páčiť sa*; everyone: *rád* not agreeing with the speaker.
- **Teach and test:** three frames as chunks, then the thing liked varies. Mastery: picks the right frame for food, people and things.

#### `reflexive-sa-si` · A1 · grammar
- **Form:** *sa* (accusative) and *si* (dative) as second-position words with fixed verbs.
- **Meaning and use:** many everyday verbs are lexically reflexive; *si* adds "for oneself".
- **Typical errors:** clause-initial *sa*; omitting *sa*; *sa* against *si*.
- **Teach and test:** learn the verb with its *sa* or *si*; placement drills. Mastery: correct reflexive in daily-routine items.

#### `past-tense-l-participle` · A1 · grammar
- **Form:** *-l, -la, -lo, -li*; auxiliary *som, si, sme, ste* in first and second person; none in third person.
- **Meaning and use:** the one past tense for all stories.
- **Typical errors:** adding *je* in the third person; participle not agreeing with a female speaker.
- **Teach and test:** speaker-gender toggle in the app; frequent verbs first. Mastery: correct agreement and auxiliary in production.

#### `future-and-perfective` · A1 · grammar
- **Form:** *budem, budeš, bude, budeme, budete, budú*; *budem* plus imperfective infinitive; perfective present for future.
- **Meaning and use:** *byť* itself has its own future; motion verbs often use *pôjdem* type forms [I].
- **Typical errors:** *budem* with a perfective verb; reading perfective present as present.
- **Teach and test:** A1 uses a pinned, reviewed set of about ten frequent perfective verbs taught as chunks (the buy, do, see, call, come type), with *budem* + imperfective; mastery is scored only on that set, and open aspect choice is first graded in `verbal-aspect-pairs` (A2) (review B10). Mastery: talks about tomorrow with both patterns, on the pinned set.

#### `imperative-basic` · A1 · grammar
- **Form:** singular and plural (*-0/-i* and *-te*) of frequent verbs; *nech sa páči* as a fixed offer.
- **Meaning and use:** commands, instructions, offers.
- **Typical errors:** using the infinitive as a command; missing *-te* when addressing *vy*.
- **Teach and test:** recognition from instructions; production of a handful. Mastery: understands classroom and service imperatives.

#### `conjunctions-a-ale-alebo` · A1 · grammar
- **Form:** *a*, *ale*, *alebo*; *aj* for also.
- **Meaning and use:** joining words and clauses.
- **Typical errors:** comma before *a* (not needed in simple joining).
- **Teach and test:** joining tiles. Mastery: correct choice in writing tasks.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** the top spoken lemmas not taught by a themed set; target about 300 within the A1 ~1,000.
- **Frequency band:** ranks 1–1,000 of the §4 list; function words pinned by hand.
- **Each entry carries:** lemma, gender and animacy for nouns, aspect partner for verbs, long-vowel marking, any frequent spoken form.
- **Teach and test:** tap-to-learn in clips and spaced recall. Mastery: recognition in audio and recall in typing.

#### `numbers-time` · A1 · vocabulary
- **Scope:** 0–1,000, euro and cent, the 24-hour clock as read in timetables, phone numbers in pairs; conversational clock time is `telling-the-time`.
- **Frequency band:** pinned; numbers are hand-listed, not ranked.
- **Each entry carries:** long vowels (*dvanásť*), the *-násť* and *-desiat* families.
- **Teach and test:** listening first (prices, times), then typing. Mastery: correct numbers from audio at natural speed (recognition), then typed (recall).

#### `numbers-and-noun-forms` · A1 · vocabulary
- **Scope:** *jeden/jedna/jedno*, *dva/dve*, two-to-four plus nominative plural, five and up plus genitive plural, in price chunks.
- **Frequency band:** pinned chunks.
- **Each entry carries:** noun gender and the three forms (one, two-to-four, five).
- **Teach and test:** price and age chunks; the full rule waits for `numerals-and-case`. Mastery: correct euro forms.

#### `telling-the-time` · A1 · vocabulary
- **Scope:** *hodina*, *hodiny*, *hodín* after one, two to four, five and up, with *je* or *sú*; *o* + locative of the feminine ordinal for "at"; *pol* + genitive ordinal of the **next** hour, *štvrť na*, *trištvrte na* (counted forward); the 24-hour form of timetables beside it; asking with *koľko* (added on review, A3) [I].
- **Frequency band:** pinned chunks for the hours 1–12 and the half and quarter frames.
- **Each entry carries:** the feminine ordinal in the locative and genitive (*piatej* type), the counted-noun form of *hodina*.
- **Typical errors:** en, es, fr, pt-BR: reading *pol* + next hour as half past the next hour (an hour late); *o* + accusative (in) for clock time; *hodiny* after five.
- **Teach and test:** clock-face recognition with audio first; then typed recall of the time from a clock; a scene reply arranging a meeting time (productive). Mastery: correct clock time from audio and in a typed reply, including the forward-counted halves.

#### `family-vocab` · A1 · vocabulary
- **Scope:** ~30 words incl. partners and in-laws basics; colloquial *mama, mamka, oco, ocino*.
- **Frequency band:** mostly top 2,000; pinned.
- **Each entry carries:** gender, animacy, colloquial forms and their address forms (*mami*, *oci*).
- **Teach and test:** family tree tasks. Mastery: describes own family.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** ~60 words; menus and shop signs; everyday dishes by name.
- **Frequency band:** mixed; dish names pinned as culture items.
- **Each entry carries:** gender, countability, the genitive used after quantities.
- **Teach and test:** menu reading, ordering. Mastery: reads a simple menu and orders.

#### `home-vocab` · A1 · vocabulary
- **Scope:** ~40 rooms, furniture and objects.
- **Frequency band:** top 3,000 mostly.
- **Each entry carries:** gender, the *v*/*na* preposition it takes.
- **Teach and test:** picture labelling, locative tasks. Mastery: describes where things are.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** ~12 colour adjectives.
- **Frequency band:** top 3,000.
- **Each entry carries:** hard or soft type and the short form after a long syllable.
- **Teach and test:** agreement with clothing and objects. Mastery: correct agreement.

#### `body-vocab` · A1 · vocabulary
- **Scope:** ~30 parts; the irregular plurals *oči* and *uši* (eye, ear); hand has the regular plural [I].
- **Frequency band:** top 3,000.
- **Each entry carries:** gender and any irregular plural.
- **Teach and test:** pictures, then `health-vocab` frames. Mastery: names parts (recall) and the two irregular plurals.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** ~30 items, sizes.
- **Frequency band:** top 5,000.
- **Each entry carries:** gender; plural-only nouns (trousers) flagged.
- **Teach and test:** shopping scenes. Mastery: asks for an item in a size and colour.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** ~20 words and impersonal frames (*prší*, *sneží*, *je teplo*).
- **Frequency band:** top 3,000.
- **Each entry carries:** whether it is an impersonal verb or adverb-plus-*je*.
- **Teach and test:** forecast listening. Mastery: understands a simple forecast.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** ~40 shops, services, stations as on signs.
- **Frequency band:** top 3,000; signs pinned.
- **Each entry carries:** gender and *v* or *na* in both location and direction.
- **Teach and test:** sign reading and directions. Mastery: names and locates places.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *vľavo, vpravo, rovno*, *hore, dole*, position words.
- **Frequency band:** top 2,000.
- **Each entry carries:** location against direction form (*vľavo* and *doľava*).
- **Teach and test:** map tasks from audio. Mastery: follows spoken directions.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** ~30 jobs with feminine forms in *-ka* and *-ička* (*-ová* is a surname suffix, not a job suffix).
- **Frequency band:** top 5,000.
- **Each entry carries:** masculine and feminine pair, animacy.
- **Teach and test:** introductions with job. Mastery: gives own job with the right gender form.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days, months, seasons; *v* with days (*v pondelok*); dates with ordinal and full stop.
- **Frequency band:** pinned.
- **Each entry carries:** lower-case spelling, the form after *v*.
- **Teach and test:** calendar tasks. Mastery: says and writes dates.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** ~80 most frequent adjectives.
- **Frequency band:** ranks 1–1,000 adjectives.
- **Each entry carries:** hard/soft type, irregular comparative where it exists.
- **Teach and test:** opposites, agreement drills. Mastery: describes people and things.

#### `common-verbs` · A1 · vocabulary
- **Scope:** ~100 most frequent verbs.
- **Frequency band:** ranks 1–1,000 verbs.
- **Each entry carries:** first person, third plural, l-participle, aspect partner, *sa* or *si*.
- **Teach and test:** verb cards with three forms. Mastery: present and past forms in production.

#### `letters-and-diacritics` · A1 · pronunciation
- **Contrast:** acute (*dĺžeň*) marks length; the *mäkčeň* marks softness or the hushing sounds and is printed as an apostrophe-like stroke on *ď, ť, ľ* and *Ľ* (not an apostrophe); *ä* has the *dve bodky* and *ô* the *vokáň*.
- **Scoring:** transcript-only today: a word with a wrong diacritic that changes the word is wrong; otherwise feedback.
- **Families:** plain against acute vowel; plain against háček consonant (*s/š, c/č, z/ž, d/ď*).
- **Teach and test:** letter cards with audio; dictation of single words. Mastery: reads and writes all diacritic letters.

#### `vowel-length` · A1 · pronunciation
- **Contrast:** short against long *a, e, i/y, o, u* and long syllabic *ŕ, ĺ*; independent of stress.
- **Scoring:** transcript-only where length changes the word; duration scoring later (MMS).
- **Families:** pairs that differ only in length, taken from a reviewed list (case endings, noun against adjective forms); never invented pairs.
- **Teach and test:** clap-length listening, then minimal-pair choice. Mastery: hears length in endings.

#### `rhythmic-law` · A1 · pronunciation
- **Contrast:** no two long syllables in a row inside a word; endings shorten after a long syllable; listed exceptions (third plural *-ia*, some *-iu* forms, some nouns) [I].
- **Scoring:** spelling-based in writing; feedback only in speech.
- **Families:** adjective endings after long stems; verb first person *-am*/*-im* after a long syllable; *-ia* as an exception.
- **Teach and test:** spot-the-long-syllable drills (recognition), typed endings on unseen long-stem words (recall). Mastery: correct short endings in typed answers.

#### `soft-consonants` · A1 · pronunciation
- **Contrast:** *ď ť ň ľ* against *d t n l*; *de, te, ne, le, di, ti, ni, li* soft in native words, except a short native list (*ten*, *tento*, *jeden*, *teda*, *vtedy*) and the adjective endings *-é, -ého, -ému*, which are hard, and many loans [I; to verify in Kráľ].
- **Scoring:** *ď ť ň* scored later by phoneme scorer; *ľ* against *l* never scored (western plain *l* accepted).
- **Families:** soft against hard before *e* and *i*; native rule against the native exception list and loans.
- **Teach and test:** reading rule with a native exception list plus loans; the softness reading aid never marks the exceptions (§3). Mastery: chooses soft or hard reading of native words and exceptions (recognition) and reads them with softness (feedback).

#### `diphthongs-and-a-umlaut` · A1 · pronunciation
- **Contrast:** *ia, ie, iu, ô* as rising diphthongs; *ä* as open vowel or as *e*.
- **Scoring:** diphthongs with care; *ä* never scored.
- **Families:** *ie* against *é*; *ô* against *ó*.
- **Teach and test:** listening and reading aloud. Mastery: reads diphthongs as one syllable.

#### `syllabic-r-l` · A1 · pronunciation
- **Contrast:** *r* and *l* as syllable nuclei; long *ŕ*, *ĺ*.
- **Scoring:** transcript-only (word identity); later syllable count.
- **Families:** one-syllable words with no vowel letter.
- **Teach and test:** syllable counting and repetition. Mastery: says the words without inserted vowels.

#### `first-syllable-stress` · A1 · pronunciation
- **Contrast:** fixed initial stress; a one-syllable preposition takes the stress of the phrase.
- **Scoring:** feedback only for now.
- **Families:** stress against length (a long vowel need not be stressed).
- **Teach and test:** tapping the stressed syllable. Mastery: no final or penultimate stress habit.

#### `high-frequency-spoken-forms` · A1 · pronunciation
- **Contrast:** written forms against what is heard: *hej*, *no*, *jj*, *čau*, *ahoj*, *vďaka*, reduced *dobre*.
- **Scoring:** recognition only at A1; accepted in speech.
- **Families:** yes-words; greeting and thanks forms.
- **Teach and test:** clip-based listening items. Mastery: understands the forms in real clips.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names incl. *dlhé á*, *mäkké ď* type naming [I]; *ch* as one letter; symbols *zavináč*, *bodka*.
- **Scoring:** transcript-only.
- **Families:** letters with and without marks.
- **Teach and test:** spelling names and emails aloud. Mastery: spells own name and email.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** rising yes/no question against falling statement on the same words.
- **Scoring:** feedback only; ASR cannot score pitch.
- **Families:** statement/question pairs by label.
- **Teach and test:** listening choice. Mastery: hears and produces the rise.

#### `typing-slovak-diacritics` · A1 · pronunciation
- **Contrast:** typing with marks against without; acute and háček dead keys; long-press on phones; the stroke on *ď, ť, ľ* is the *mäkčeň*, never a typed apostrophe.
- **Scoring:** typed answers without marks get a prompt; accepted only where the mark does not change the word (`docs/languages/sk.md` §1) [V-doc].
- **Families:** the 17 marked letters.
- **Teach and test:** an onboarding keyboard tip and a key row in answer fields. Mastery: types marked letters unprompted by A2.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings, class, online profiles.
- **Frame by label:** *volám sa* chunk, *som z*, *bývam v*, age with *mám ... rokov*, *hovorím*; women's surnames in *-ová* in the nominative as part of a name (oblique forms later, `names-and-surnames`).
- **Register boundary:** *ty* among young people, *vy* with adults; *Teší ma* as the polite closing [I].
- **Teach and test:** guided self-introduction; mastery is a spoken and written introduction.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** hobbies, food, music.
- **Frame by label:** the three liking frames; *aj ja*, *ani ja*.
- **Register boundary:** neutral.
- **Teach and test:** choose-and-say tasks. Mastery: states and asks about likes.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** café, market, shop.
- **Frame by label:** *prosím si*, *dám si*, *koľko stojí*, *nech sa páči*, *zaplatím*.
- **Register boundary:** *vy* with staff.
- **Teach and test:** role-play with the agent. Mastery: completes an order and payment.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short posts, reactions, forms.
- **Frame by label:** past participle for what you did; field labels *meno, priezvisko*.
- **Register boundary:** informal online; forms formal.
- **Teach and test:** guided post. Mastery: writes a short post.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price or place.
- **Frame by label:** numbers, *v*/*na* place, *o* plus time.
- **Register boundary:** neutral.
- **Teach and test:** sign-to-message mediation. Mastery: relays details correctly.

#### `greetings-politeness` · A1 · register
- **Situation:** daily greetings and leave-takings.
- **Frame by label:** *dobré ráno, dobrý deň, dobrý večer, dobrú noc, ahoj, čau, dovidenia, ďakujem, prosím, prepáčte*.
- **Register boundary:** *ahoj* and *čau* only with *ty*; *prosím* also means "pardon?" and "you're welcome".
- **Teach and test:** situation-matching. Mastery: picks the right greeting by relationship and time.

#### `tykanie-and-vykanie` · A1 · register
- **Situation:** choosing *ty* or *vy*.
- **Frame by label:** *vy* plus plural verb, including the plural participle for one person (*boli ste*); capital *V* in letters.
- **Register boundary:** offering *ty* is the older or senior person's move [I].
- **Teach and test:** scenario sorting. Mastery: consistent choice through a dialogue.

### A2

#### `past-tense-full` · A2 · grammar
- **Form:** l-participles of all classes (*niesť* to *niesol*, *môcť* to *mohol*, *ísť* to *išiel*); plural *-li*; auxiliary placement in questions and negatives.
- **Meaning and use:** every past narrative; agreement with *vy* in the plural.
- **Typical errors:** irregular participles regularised; auxiliary dropped in the first person; *sa* and *som* in the wrong order (`clitic-cluster-order`).
- **Teach and test:** participle cards for the 50 most frequent irregular verbs. Mastery: correct participles in a short spoken story.

#### `verbal-aspect-pairs` · A2 · grammar
- **Form:** pairs by prefix (*robiť* and *urobiť*), by suffix (*kupovať* and *kúpiť*) or by different roots (*brať* and *vziať*).
- **Meaning and use:** perfective for one completed result; imperfective for process, repetition, habit and the general fact.
- **Typical errors:** en: mapping aspect to the progressive; es, pt-BR, fr: mapping it to preterite and imperfect (closer but not equal); zh-Hans: overusing perfective for any finished event.
- **Teach and test:** every verb card shows its partner; situation-choice items (one result, many times). Mastery: correct aspect choice in context, not in isolation.

#### `aspect-in-tenses` · A2 · grammar
- **Form:** past of both aspects; future = *budem* + imperfective or perfective present; no *budem* + perfective.
- **Meaning and use:** planning and narrating with the right aspect.
- **Typical errors:** *budem urobiť* type forms; perfective present read as present.
- **Teach and test:** time-line choice tasks. Mastery: no *budem* + perfective across production.

#### `genitive-case` · A2 · grammar
- **Form:** singular and plural genitive incl. the lengthened plural stems (*-í-*, *-ie-*, *-ô-* in the stem) and zero endings.
- **Meaning and use:** possession, quantity, absence, after many prepositions, after negation in set phrases.
- **Typical errors:** zero-ending plurals missed; lengthening forgotten; nominative after *veľa*.
- **Teach and test:** zero-ending recognition first. Mastery: correct genitive plural on frequent nouns.

#### `dative-case` · A2 · grammar
- **Form:** singular *-ovi, -u, -e, -i*; plural *-om, -ám, -iam*; *k/ku*, *proti*, *vďaka*, *kvôli*.
- **Meaning and use:** recipients and beneficiaries; dative experiencers.
- **Typical errors:** using *pre* for every "to"; animate masculine *-ovi* missed.
- **Teach and test:** giving and telling frames. Mastery: correct recipient forms.

#### `dative-experiencer` · A2 · grammar
- **Form:** dative pronoun (*mi, ti, mu, jej, nám*) + *je* + a state word (*zima, teplo, dobre, zle, ľúto, smutno*).
- **Meaning and use:** feelings and states without a nominative subject.
- **Typical errors:** en, es, fr: making "I" the subject with *som*; zh-Hans transfers better.
- **Teach and test:** chunk first, then vary the person. Mastery: correct frame for states in speech.

#### `locative-instrumental-full` · A2 · grammar
- **Form:** all locative and instrumental endings; *o, po, pri* + locative; *medzi, nad, pod, pred, za, s* + instrumental.
- **Meaning and use:** talking about, after, along, between, above.
- **Typical errors:** *o* + accusative for "about"; plural instrumental *-mi* against *-ami*.
- **Teach and test:** preposition-case cards. Mastery: correct forms after each preposition.

#### `pronoun-case-forms` · A2 · grammar
- **Form:** long forms (*mňa, teba, jeho, mne, tebe, jemu*) and short forms (*ma, ťa, ho, mi, ti, mu*); *n-* forms after prepositions (*neho, nej, nich*).
- **Meaning and use:** short forms in second place by default; long forms for emphasis, after prepositions and at clause start.
- **Typical errors:** long forms everywhere; *ho* after a preposition.
- **Teach and test:** two-column cards (neutral, stressed). Mastery: correct short form placement and *n-* forms.

#### `plural-and-virile-forms` · A2 · grammar
- **Form:** plural for men (*-i, -ia, -ovia* on nouns; *-í* on adjectives; *-li* on participles is common to all) against the other plural (*-y, -e, -á* on adjectives); the consonant changes *k* to *c*, *h* to *z*, *ch* to *s* before the men's *-i* (`stem-alternations-and-mobile-vowels`); the men's *-i* against the others' *-y* is also the first *i*/*y* spelling rule learners need.
- **Meaning and use:** groups with at least one man take the men's forms.
- **Typical errors:** men's adjective ending on all plurals; *-ovia* overgeneralised; no consonant change before *-i*; *-y* written for men.
- **Teach and test:** group pictures with mixed gender; sort tasks; typed plurals of unseen men's nouns with a consonant change. Mastery: correct adjective and noun plural for people, spelled right.

#### `adjective-declension` · A2 · grammar
- **Form:** hard and soft adjective endings in six cases; possessive adjectives in *-ov* and *-in*.
- **Meaning and use:** every noun phrase in the oblique cases.
- **Typical errors:** soft endings regularised to hard; rhythmic-law shortening missed.
- **Teach and test:** endings as one table with colour by case; gap fills. Mastery: correct adjective endings in typed answers.

#### `comparative-superlative` · A2 · grammar
- **Form:** *-ší, -ejší*; irregular *lepší, horší, väčší, menší*; *naj-*; *ako* or *než*; equality with *taký ... ako*, *rovnako ... ako*, *rovnaký ako* (re-described today).
- **Meaning and use:** comparing things, people and prices.
- **Typical errors:** *viac* + adjective instead of the synthetic form; *naj-* written apart.
- **Teach and test:** compare-two-pictures tasks. Mastery: correct forms incl. irregulars and equality.

#### `numerals-and-case` · A2 · grammar
- **Form:** one / two-to-four / five-plus rule; *dvaja, traja, štyria* for men; verb agreement after numbers (plural for two-to-four, neuter singular for five-plus in the past).
- **Meaning and use:** prices, ages, counts of people.
- **Typical errors:** plural verb after five-plus; *dva* for men.
- **Teach and test:** counting people against things. Mastery: correct numeral forms and agreement.

#### `conditional-polite` · A2 · grammar
- **Form:** l-participle + *by* + person auxiliary (*by som*, *by si*), *by* in second place.
- **Meaning and use:** polite wishes and requests.
- **Typical errors:** *by* at the clause start; auxiliary omitted.
- **Teach and test:** request chunks first, then free production. Mastery: polite requests in role-play.

#### `relative-ktory-co` · A2 · grammar
- **Form:** *ktorý, ktorá, ktoré* agreeing in gender and number; invariable *čo* in speech.
- **Meaning and use:** defining relatives; *čo* is colloquial.
- **Typical errors:** case of *ktorý* copied from the antecedent; missing comma.
- **Teach and test:** joining two clauses with tiles. Mastery: nominative and accusative *ktorý* correct.

#### `subordinators` · A2 · grammar
- **Form:** *že, lebo, pretože, keď, ak, kým*; comma before each.
- **Meaning and use:** reasons, conditions, time, reported content.
- **Typical errors:** omitting the comma; *keď* against *ak*.
- **Teach and test:** connector choice tasks. Mastery: correct connector and comma in writing.

#### `reflexive-svoj` · A2 · grammar
- **Form:** *svoj, svoja, svoje*, agreeing like *môj*.
- **Meaning and use:** possession by the clause subject in any person; *jeho* when the owner is someone else.
- **Typical errors:** en, es, fr: *môj* or *jeho* where *svoj* is required.
- **Teach and test:** two-owner picture tasks. Mastery: correct *svoj* against *jeho* in third person.

#### `imperative-full` · A2 · grammar
- **Form:** first person plural (*-me*); negative commands mostly imperfective.
- **Meaning and use:** suggestions, warnings.
- **Typical errors:** negative perfective commands where a warning is not meant.
- **Teach and test:** sign and instruction reading. Mastery: correct aspect in negative commands.

#### `time-expressions` · A2 · grammar
- **Form:** *pred* + instrumental (ago), *o* + accusative (in) against *o* + locative ordinal (at, clock time; `telling-the-time`), *za* (within), *od ... do*, *cez*, *počas*; duration in the accusative; frequency words *často, vždy, nikdy, každý deň* (re-described by the author; the *o* contrast added on review, A3).
- **Meaning and use:** when, how long, how often.
- **Typical errors:** *o* against *za*; *pred* + genitive; *o* + accusative for clock time.
- **Teach and test:** time-line items. Mastery: correct preposition and case.

#### `prefixed-motion-verbs` · A2 · grammar
- **Form:** *ísť* and *chodiť*; *prísť, odísť, vojsť, vyjsť, prejsť, zísť* with their present forms (*prídem*, *odídem*).
- **Meaning and use:** arriving, leaving, entering, crossing.
- **Typical errors:** *ísť* for repeated going; irregular present forms regularised.
- **Teach and test:** route-animation tasks. Mastery: correct prefix for direction.

#### `noun-declension-patterns` · A2 · grammar
- **Form:** twelve model nouns: masculine *chlap, hrdina, dub, stroj*; feminine *žena, ulica, dlaň, kosť*; neuter *mesto, srdce, vysvedčenie, dievča* [I].
- **Meaning and use:** the reference frame Slovak teaching uses; every new noun is tagged with its model.
- **Typical errors:** *dlaň* and *kosť* types confused; *dievča* type plural (*-tá* or *-ence*) unknown.
- **Teach and test:** taught after the cases are met in chunks; one model per session; sort-by-model items. Mastery: correct forms on unseen nouns of a known model.

#### `stem-alternations-and-mobile-vowels` · A2 · grammar
- **Form:** mobile vowels (*-e-*, *-o-*, *-ie-* appearing or dropping); lengthening in the genitive plural; consonant changes *k* to *c*, *h* to *z*, *ch* to *s* in the plural for men; *k* to *č*, *h* to *ž* in verb stems.
- **Meaning and use:** explains forms learners otherwise meet as irregular; already visible in the A1 accusative and genitive chunks.
- **Typical errors:** keeping the mobile vowel in all forms; no consonant change in men's plurals.
- **Teach and test:** early in A2, after `accusative-singular` and `genitive-case` (review B3), before `plural-and-virile-forms`; recognition first (link form to dictionary form), production on frequent nouns. Mastery: recovers the lemma from an altered form (recognition) and types the oblique form of a frequent noun (recall).

#### `names-and-surnames` · A2 · grammar
- **Form:** first names decline as common nouns; women's surnames in *-ová* and adjectival *-ská* decline as adjectives in the oblique cases (the nominative is met earlier in `introducing-yourself` and `titles-and-address`); family plural in *-ovci*.
- **Meaning and use:** addressing, introducing, reading news about people; foreign women's names often get *-ová* in the press [I].
- **Typical errors:** leaving names undeclined; dropping *-ová* or treating it as optional.
- **Teach and test:** name cards in several cases; reading tasks with news names. Mastery: correct case forms of names in typed answers.

#### `reflexive-pronoun-seba-and-reciprocals` · A2 · grammar
- **Form:** *seba, sebe, sebou*; short *sa, si*; reciprocal *sa* with *navzájom*, *jeden druhého*.
- **Meaning and use:** after prepositions and for emphasis the long form is required.
- **Typical errors:** personal pronoun instead of reflexive after a preposition; reciprocal meaning missed.
- **Teach and test:** contrast items (to me against to himself). Mastery: correct long forms after prepositions.

#### `tag-questions` · A2 · grammar
- **Form:** final *však?*, *nie?*, *že?*, *či nie?*, colloquial *hej?*; initial *či* in some spoken questions (recognition).
- **Meaning and use:** seeking agreement or confirmation.
- **Typical errors:** en: building an English-style tag with a verb.
- **Teach and test:** listening items in clips; production of *však?* and *nie?*. Mastery: uses one tag naturally in dialogue.

#### `should-mal-by-and-treba` · A2 · grammar
- **Form:** *mal by som*, *mala by si* (should); *treba*, *netreba* + infinitive; *potrebovať*; *dá sa* and *nedá sa*.
- **Meaning and use:** advice, need, possibility.
- **Typical errors:** *musieť* for advice; *treba* given a subject.
- **Teach and test:** advice role-plays. Mastery: gives advice with *mal by*.

#### `adverbs-from-adjectives` · A2 · grammar
- **Form:** *-o, -e, -y* (language adverbs *po slovensky*, *anglicky*); comparatives *lepšie, horšie, viac, menej*; *naj-*.
- **Meaning and use:** manner, degree, languages with *po* (*po slovensky*).
- **Typical errors:** adjective form for the adverb; *slovenský* for "in Slovak".
- **Teach and test:** paired adjective/adverb cards. Mastery: correct adverb in production.

#### `quantifiers-and-genitive` · A2 · grammar
- **Form:** *veľa, málo, trochu, pár, niekoľko, koľko, dosť* + genitive; neuter singular verb in the past.
- **Meaning and use:** amounts in shops and descriptions.
- **Typical errors:** nominative after the quantifier; plural verb.
- **Teach and test:** shopping and description items. Mastery: correct genitive after quantifiers.

#### `location-vs-direction` · A2 · grammar
- **Form:** *na, pod, nad, pred, za, medzi* + accusative (direction) or + locative/instrumental (position); paired with *kam* and *kde*.
- **Meaning and use:** putting things somewhere against where they are.
- **Typical errors:** position case after motion verbs.
- **Teach and test:** drag-and-drop scenes with a verb of placing against a verb of being. Mastery: correct case choice on mixed items.

#### `focus-particles` · A2 · grammar
- **Form:** *aj, ani, len, iba, až, už, ešte, ešte nie, práve, hlavne*.
- **Meaning and use:** scope depends on position; *až* means "not until" with time and "as many as" with numbers.
- **Typical errors:** *už nie* against *ešte nie*; *až* read as "until".
- **Teach and test:** meaning-choice items from clips. Mastery: correct reading of *až* and *už/ešte* in listening.

#### `capitals-and-commas` · A2 · grammar
- **Form:** capital for proper names and nationality nouns (*Slovák*); lower case for adjectives and language names (*slovenský*, *slovenčina*), days and months; comma before every subordinate clause and before *ale*.
- **Meaning and use:** basic writing correctness for messages and forms.
- **Typical errors:** en: capitals on languages and days; everyone: missing comma before *že*.
- **Teach and test:** proofreading items. Mastery: correct capitals and commas in short writing.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** ~60 words: quantities, sizes, payment, receipts, returns.
- **Frequency band:** top 3,000 plus pinned shop words.
- **Each entry carries:** gender; the genitive form used after quantities.
- **Teach and test:** shop role-plays, receipt reading. Mastery: completes a purchase and a return.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** ~70 words: trains, buses, tickets, accommodation, mountain huts.
- **Frequency band:** top 5,000 plus pinned travel words.
- **Each entry carries:** gender; transport in the instrumental.
- **Teach and test:** timetable and announcement listening. Mastery: buys a ticket and follows an announcement.

#### `health-vocab` · A2 · vocabulary
- **Scope:** ~50 words: symptoms, doctor, pharmacy.
- **Frequency band:** top 5,000.
- **Each entry carries:** the dative-experiencer or *bolí ma* frame it uses.
- **Teach and test:** doctor role-play. Mastery: describes symptoms.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** ~40 reflexive and routine verbs with time words.
- **Frequency band:** top 3,000.
- **Each entry carries:** *sa* or *si*, aspect partner.
- **Teach and test:** describe-your-day tasks. Mastery: narrates a routine.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** ~50 words: ice hockey, football, hiking, skiing, music.
- **Frequency band:** top 5,000 plus culture pins.
- **Each entry carries:** the verb that collocates (*hrať* + accusative, *ísť na*).
- **Teach and test:** sports-clip listening. Mastery: talks about free time.

#### `describing-people` · A2 · vocabulary
- **Scope:** ~50 adjectives and nouns for appearance and character.
- **Frequency band:** top 5,000.
- **Each entry carries:** hard/soft type; men's plural form.
- **Teach and test:** describe-a-photo tasks. Mastery: describes a person.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** ~40 emotion words.
- **Frequency band:** top 5,000.
- **Each entry carries:** which frame it takes (adjective with *som*, dative experiencer, reflexive verb).
- **Teach and test:** frame-choice items. Mastery: expresses feelings with the right frame.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** ~60 words: mountains, forests, caves, rivers, animals.
- **Frequency band:** top 8,000; Slovak landscape words pinned.
- **Each entry carries:** animacy for animals.
- **Teach and test:** picture and clip tasks. Mastery: describes a trip in nature.

#### `diminutives` · A2 · vocabulary
- **Scope:** suffixes *-ík, -ček, -ka, -ko, -čko* and doubled forms; pet forms of first names (*Janko*, *Zuzka* type).
- **Frequency band:** recognition of frequent diminutives within the top 3,000; productive use of ten or so.
- **Each entry carries:** base word link, tone (tender, ironic, neutral lexicalised).
- **Teach and test:** link-to-base recognition; tone judgement items. Mastery: recognises diminutives in clips and links them to the base lemma.

#### `holidays-and-customs-vocab` · A2 · vocabulary
- **Scope:** ~40 words: Christmas Eve, Easter and its Monday customs, name days (*meniny*), All Saints' Day, state holidays.
- **Frequency band:** pinned by can-do, not by rank.
- **Each entry carries:** date, greeting label, cultural note.
- **Teach and test:** calendar and greeting tasks around the real date. Mastery: gives the right greeting for an occasion.

#### `vowel-length-contrasts` · A2 · pronunciation
- **Contrast:** long against short in endings where length marks case or number.
- **Scoring:** transcript-only; duration later.
- **Families:** ending pairs from a reviewed list.
- **Teach and test:** listening choice of form. Mastery: identifies case from length.

#### `consonant-clusters-and-voicing` · A2 · pronunciation
- **Contrast:** final devoicing; regressive voicing assimilation; *v* as a short *u*-like glide before consonants and finally; voicing carried across words.
- **Scoring:** feedback only; ASR hides voicing.
- **Families:** written voiced said voiceless; cluster onsets.
- **Teach and test:** listen-and-spell items linked to `spelling-s-z-and-voicing`. Mastery: no epenthetic vowels in clusters.

#### `dz-dz-and-ch` · A2 · pronunciation
- **Contrast:** *dz*, *dž* as single sounds; *ch* as velar fricative and one letter after *h* in the alphabet.
- **Scoring:** *ch* scorable; *dz*, *dž* with care.
- **Families:** *ch* against *h* and *k*.
- **Teach and test:** reading and dictionary-order items. Mastery: correct *ch* and dictionary lookup.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** linking simple sentences in speech and messages.
- **Frame by label:** *a, ale, lebo, potom, tak, preto*.
- **Register boundary:** *lebo* spoken, *pretože* neutral.
- **Teach and test:** story-joining tasks. Mastery: varied connectors in a short text.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** suggesting, accepting, declining, fixing time and place.
- **Frame by label:** *poďme*, *nechceš*, *môžeme*, *o* + time, *v* + day.
- **Register boundary:** *ty* with friends; polite refusal with a reason.
- **Teach and test:** message exchange tasks. Mastery: arranges a meeting.

#### `online-transactions` · A2 · phrasing
- **Situation:** booking, ordering, delivery.
- **Frame by label:** website imperatives, form labels, confirmation wording.
- **Register boundary:** formal *vy* on websites.
- **Teach and test:** mock booking flows. Mastery: completes a booking.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a message or announcement.
- **Frame by label:** *povedal, že*, *píšu, že*.
- **Register boundary:** neutral.
- **Teach and test:** mediation tasks. Mastery: relays the main point.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple shared tasks.
- **Frame by label:** *čo myslíš*, *môžeme*, *súhlasím*, *dobre*.
- **Register boundary:** *ty* or *vy* by group.
- **Teach and test:** agent group tasks. Mastery: suggests and agrees.

#### `everyday-particles` · A2 · phrasing
- **Situation:** conversation tone.
- **Frame by label:** *no, však, teda, fakt, proste, veď, akože*.
- **Register boundary:** *akože* and *proste* colloquial; avoid in formal writing.
- **Teach and test:** clip listening with function labels; *no*, *teda*, *proste* are frequent in the cleared list (FrequencyWords `sk_full` form ranks *no* 45, *teda* 204, *proste* 348 [V computed, §4; re-computed by Reviewer B]); the SNK spoken lemma ranks (*no* 10, *teda* 52, *proste* 89) are a reference note only, not a teaching source (review B7). Mastery: recognises functions; uses *no* and *však* in a scene reply.

#### `polite-requests` · A2 · register
- **Situation:** asking strangers and staff.
- **Frame by label:** *prosím*, *mohli by ste*, *chcel by som*, *bolo by možné*.
- **Register boundary:** conditional softening with *vy*.
- **Teach and test:** request upgrades (plain to polite). Mastery: polite request in role-play.

#### `informal-messages` · A2 · register
- **Situation:** chats and texts.
- **Frame by label:** *jj, nn, dik*, missing diacritics (read only).
- **Register boundary:** never produced in formal writing.
- **Teach and test:** chat reading tasks. Mastery: reads informal chats.

#### `titles-and-address` · A2 · register
- **Situation:** addressing people at work and in letters.
- **Frame by label:** *pán*, *pani* + surname (women's *-ová* surnames in the nominative) or title; academic titles.
- **Register boundary:** titles expected in formal letters and at universities [I].
- **Teach and test:** address-choice items. Mastery: correct address in a formal email.

### B1

#### `conditional-full` · B1 · grammar
- **Form:** *ak* + indicative for real conditions; *keby* + l-participle for unreal ones, with *by* in the main clause; person forms *keby som*, *keby si*.
- **Meaning and use:** plans, advice, hypotheticals.
- **Typical errors:** *ak* with the conditional; *keby* + *by* doubled in the same clause.
- **Teach and test:** real/unreal sorting, then clause building. Mastery: correct pattern in a hypothetical task.

#### `aby-clauses` · B1 · grammar
- **Form:** *aby* + l-participle (*aby som*, *aby si*); same-subject purpose with *aby* or infinitive.
- **Meaning and use:** purpose; wanting someone else to act.
- **Typical errors:** *že* after *chcieť* with a different subject; present tense after *aby*.
- **Teach and test:** want-someone-to frames. Mastery: correct *aby* clause in production.

#### `passive-participles` · B1 · grammar
- **Form:** *-ný*, *-tý* (*zatvorený*, *umytý*); *byť* + participle.
- **Meaning and use:** states and passives in signs, news and instructions; resultative *mať* + neuter participle in speech [I].
- **Typical errors:** wrong suffix choice; agreement lost.
- **Teach and test:** sign reading. Mastery: understands and forms frequent participles.

#### `reflexive-passive` · B1 · grammar
- **Form:** *sa* + third person verb.
- **Meaning and use:** general and passive meaning; the most frequent passive in speech.
- **Typical errors:** using *byť* + participle in speech where natives use *sa*.
- **Teach and test:** sign and recipe reading. Mastery: understands and uses the *sa* passive.

#### `indirect-speech-and-ci` · B1 · grammar
- **Form:** *že* for statements, *či* for yes/no questions, question words for wh-questions; no tense backshift.
- **Meaning and use:** reporting and asking indirectly.
- **Typical errors:** en, fr: backshifting tense; *ak* for "whether".
- **Teach and test:** report-what-they-said tasks. Mastery: correct *či* and no backshift.

#### `indefinite-negative-pronouns` · B1 · grammar
- **Form:** *niekto, niečo, niekde, niekedy*; *nikto, nič, nikde, nikdy*; *hocikto, ktokoľvek*; *každý, všetko*.
- **Meaning and use:** some-, no-, any- series; double negation.
- **Typical errors:** *niekto* in negative clauses; *ktokoľvek* overused.
- **Teach and test:** series tables, then context choice. Mastery: correct series in context.

#### `aspect-in-narrative` · B1 · grammar
- **Form:** perfective chain for events, imperfective for background and repetition.
- **Meaning and use:** storytelling.
- **Typical errors:** all-perfective or all-imperfective stories.
- **Teach and test:** retell a clip story; aspect choice in a narrative gap fill. Mastery: plausible aspect choice across a story.

#### `prefixed-verbs-meaning` · B1 · grammar
- **Form:** *na-, po-, pre-, pri-, roz-, za-, vy-, od-, do-, u-, z-/s-* and their typical meanings.
- **Meaning and use:** prefixes perfectivise and shift meaning.
- **Typical errors:** assuming a prefix only perfectivises.
- **Teach and test:** prefix-family cards around frequent roots. Mastery: infers the meaning of an unseen prefixed verb.

#### `verbal-nouns` · B1 · grammar
- **Form:** *-nie*, *-tie* (from verbs).
- **Meaning and use:** signs, instructions, news.
- **Typical errors:** wrong stem; treating as masculine.
- **Teach and test:** sign reading. Mastery: recognises and forms frequent ones.

#### `relative-ktory-cases` · B1 · grammar
- **Form:** *ktorý* in all cases and after prepositions; *čí* for whose.
- **Meaning and use:** richer description in writing.
- **Typical errors:** case of the antecedent copied.
- **Teach and test:** clause joining with prepositions. Mastery: correct oblique *ktorý*.

#### `word-order-and-emphasis` · B1 · grammar
- **Form:** given before new; second-position short words kept.
- **Meaning and use:** topic and focus without articles.
- **Typical errors:** rigid subject-verb-object order; new information placed early.
- **Teach and test:** "which order answers this question" items. Mastery: natural order in answers.

#### `verb-government` · B1 · grammar
- **Form:** verbs with genitive, dative or instrumental objects; fixed prepositions (*čakať na*, *báť sa*, *zaoberať sa*).
- **Meaning and use:** learnt per verb.
- **Typical errors:** accusative everywhere.
- **Teach and test:** verb cards show the case. Mastery: correct government on frequent verbs.

#### `ordinals-and-dates` · B1 · grammar
- **Form:** ordinals as adjectives; date in the genitive; full stop after a written ordinal.
- **Meaning and use:** dates, floors, centuries.
- **Typical errors:** cardinal for dates; missing full stop.
- **Teach and test:** date reading and writing. Mastery: correct spoken and written dates.

#### `i-y-spelling` · B1 · grammar
- **Form:** *i/í* against *y/ý* after the ambivalent consonants *b, m, p, r, s, v, z* (and *f* in loans): the listed words (*vybrané slová*) and their families (review A1: *l* removed; it is a hard consonant in Slovak) [I].
- **Meaning and use:** written correctness; no sound difference after the ambivalent consonants (after *d, t, n, l*, *i* marks a soft and *y* a hard consonant, `soft-consonants`).
- **Typical errors:** spelling by guess; the Czech consonant set carried over.
- **Teach and test:** the hard/soft rule for endings is already known (A1–A2); here word-family lists, then dictation (recall). Mastery: correct spelling of the listed words in typed writing tasks.

#### `numeral-groups` · B1 · grammar
- **Form:** *dvaja, traja, štyria*; *piati* or *päť* + genitive for men; generic numerals *dvoje, troje* (*druhové číslovky*).
- **Meaning and use:** counting men; *dvoje, troje* for plural-only nouns and for sets or kinds; children are counted with *dve*, *tri* (review A9) [I].
- **Typical errors:** *dva* with men; generic numerals with ordinary nouns such as children.
- **Teach and test:** counting-people tasks; plural-only noun items. Mastery: correct forms for men in typed replies; generic numerals by recognition.

#### `secondary-imperfectives` · B1 · grammar
- **Form:** prefixed perfective + *-ovať, -ávať, -ievať, -ať* to make a new imperfective (*prepísať* to *prepisovať* type).
- **Meaning and use:** process or repetition of a prefixed meaning.
- **Typical errors:** using the unprefixed verb and losing the meaning.
- **Teach and test:** triplet cards (base, prefixed, secondary). Mastery: produces the secondary imperfective of taught verbs.

#### `determinate-motion-verbs` · B1 · grammar
- **Form:** *niesť/nosiť, viesť/vodiť, viezť/voziť, letieť/lietať, bežať/behať* and their prefixed forms.
- **Meaning and use:** one trip in one direction against repeated or round trips.
- **Typical errors:** one verb for both; prefixed forms built on the wrong member.
- **Teach and test:** animation choice items. Mastery: correct member in context.

#### `nech-and-wishes` · B1 · grammar
- **Form:** *nech* + present; *kiež*, *kiežby* + l-participle.
- **Meaning and use:** third-person commands and permission; set wishes; regret.
- **Typical errors:** imperative used for third person.
- **Teach and test:** wish and permission frames. Mastery: understands and uses *nech* frames.

#### `epistemic-modality-and-vraj` · B1 · grammar
- **Form:** *musí byť*, *môže byť*; *asi, možno, určite, isto*; reportive *vraj, údajne*.
- **Meaning and use:** degrees of certainty; distancing from hearsay, frequent in news and gossip.
- **Typical errors:** *musieť* read only as obligation; *vraj* misread as "true".
- **Teach and test:** certainty scale items; news-sentence source tasks. Mastery: picks the right certainty marker.

#### `time-clauses` · B1 · grammar
- **Form:** *kým*, *kým nie*, *až*, *odkedy*, *predtým ako*, *potom ako*, *len čo*, *keď*.
- **Meaning and use:** ordering events; aspect inside the clause matters.
- **Typical errors:** *kým* meaning while against until; missing *nie*.
- **Teach and test:** time-line ordering. Mastery: correct connector and aspect.

#### `correlatives-ten-kto-to-co` · B1 · grammar
- **Form:** *ten, kto*; *to, čo*; relative *kde, kam, kedy, aký*; *tak ... ako*, *taký ... že*.
- **Meaning and use:** headless relatives, frequent in proverbs and speech.
- **Typical errors:** *ktorý* where *kto* is natural; case of *ten* forgotten.
- **Teach and test:** joining tasks. Mastery: correct correlative pairs.

#### `causative-dat-nechat` · B1 · grammar
- **Form:** *dať* or *nechať* + infinitive, often with *si*.
- **Meaning and use:** having something done; letting something happen.
- **Typical errors:** en: transferring "make" or "have" with the wrong verb.
- **Teach and test:** service scenarios. Mastery: uses *dať si* + infinitive.

#### `spelling-s-z-and-voicing` · B1 · grammar
- **Form:** etymological spelling of devoiced consonants; prepositions *s/so* + instrumental against *z/zo* + genitive; prefixes *s-, z-, vz-*.
- **Meaning and use:** writing by word family, not by sound.
- **Typical errors:** *z* and *s* swapped (meaning changes with case); spelling by sound.
- **Teach and test:** dictation and case-cue items. Mastery: correct preposition by case.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** ~80 words: workplace, contracts, applications, school system.
- **Frequency band:** top 5,000.
- **Each entry carries:** gender, government of verbs.
- **Teach and test:** job-ad reading. Mastery: talks about work or study.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** ~60 words; Slovak terms beside English loans.
- **Frequency band:** top 5,000 plus loans.
- **Each entry carries:** loan status and inflection of loans.
- **Teach and test:** app-instruction reading. Mastery: understands tech instructions.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** ~50 words: renting, utilities, repairs.
- **Frequency band:** top 8,000.
- **Each entry carries:** gender, countability.
- **Teach and test:** rental ad and complaint tasks. Mastery: deals with a landlord.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** ~60 words: bank, forms, birth number, insurance, letters.
- **Frequency band:** pinned by can-do.
- **Each entry carries:** formal register tag.
- **Teach and test:** form filling. Mastery: completes an official form.

#### `false-friends` · B1 · vocabulary
- **Scope:** lists keyed by native language (map §5).
- **Frequency band:** within the top 5,000.
- **Each entry carries:** the misleading native word and the right Slovak equivalent.
- **Teach and test:** meaning-choice traps. Mastery: avoids listed traps.

#### `everyday-slang-and-loans` · B1 · vocabulary
- **Scope:** recognition of English, German and Hungarian loans, frequent Czech words, mild youth slang.
- **Frequency band:** as heard in the pool captions.
- **Each entry carries:** origin tag (incl. Czech), register.
- **Teach and test:** clip recognition. Feed rule (review B8): clips with strong language are kept out of A1–B1 feeds; from B2 they carry a strength label (mild, strong, taboo) taken from `strong-language-awareness`'s scale. Mastery: recognition only.

#### `intonation-patterns` · B1 · pronunciation
- **Contrast:** statement, question, list and contrast contours.
- **Scoring:** feedback only.
- **Families:** contour labels, not sentences.
- **Teach and test:** listening choice. Mastery: hears contrast and list contours.

#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** careful against fast forms of frequent words.
- **Scoring:** recognition; ASR normalises them.
- **Families:** reduced function words, swallowed syllables.
- **Teach and test:** clip dictation. Mastery: transcribes fast speech.

#### `assimilation-across-words` · B1 · pronunciation
- **Contrast:** voicing carried over word boundaries before vowels and sonorants (a Slovak feature) [I].
- **Scoring:** feedback only.
- **Families:** final obstruent + vowel-initial word.
- **Teach and test:** listening. Mastery: links phrases naturally.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** gaining time.
- **Frame by label:** *no, akože, proste, vlastne, teda, že*.
- **Register boundary:** keep out of formal speech.
- **Teach and test:** shadowing. Mastery: one or two fillers used naturally.

#### `idioms` · B1 · phrasing
- **Situation:** everyday speech.
- **Frame by label:** idioms named by key word only; content from reviewed lists.
- **Register boundary:** mark colloquial ones.
- **Teach and test:** meaning matching in clips. Mastery: recognises frequent idioms.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling what happened.
- **Frame by label:** *najprv, potom, nakoniec, zrazu*.
- **Register boundary:** neutral.
- **Teach and test:** retelling. Mastery: ordered story.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** discussions.
- **Frame by label:** *myslím si, že*; *podľa mňa*; *súhlasím*.
- **Register boundary:** neutral.
- **Teach and test:** opinion prompts. Mastery: gives and justifies an opinion.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining reasons.
- **Frame by label:** *lebo, pretože, keďže, preto, takže*.
- **Register boundary:** *keďže* more formal.
- **Teach and test:** reason-result tasks. Mastery: varied connectors.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shops, services, landlords.
- **Frame by label:** conditional of courtesy; *sa* passive for problems.
- **Register boundary:** *vy*, polite firmness.
- **Teach and test:** complaint role-play. Mastery: resolves a problem.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future plans.
- **Frame by label:** *dúfam, že*; *chcel by som*; *plánujem*.
- **Register boundary:** neutral.
- **Teach and test:** plan talk. Mastery: describes plans.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment threads.
- **Frame by label:** reply openers, clarification questions.
- **Register boundary:** online informal; respectful.
- **Teach and test:** reply tasks. Mastery: appropriate reply.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a text.
- **Frame by label:** *podľa autora*, *podľa textu*; reporting verbs *tvrdiť, uvádzať, písať* + *že*.
- **Register boundary:** neutral to formal.
- **Teach and test:** summary writing. Mastery: accurate summary.

#### `checking-understanding` · B1 · phrasing
- **Situation:** clarifying.
- **Frame by label:** *prosím?*, *ako prosím?*, *rozumiem dobre, že*.
- **Register boundary:** *čo?* is blunt.
- **Teach and test:** repair dialogues. Mastery: checks a detail politely.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between people.
- **Frame by label:** indirect speech with *že* and *či*.
- **Register boundary:** informal.
- **Teach and test:** three-party agent tasks. Mastery: relays accurately.

#### `formal-register` · B1 · register
- **Situation:** formal letters and speech.
- **Frame by label:** *Vážený pán*, *Vážená pani*, *S pozdravom*; conditional of courtesy.
- **Register boundary:** capital *V* in addressing; no colloquial forms.
- **Teach and test:** letter writing. Mastery: correct formal letter.

#### `spoken-vs-standard` · B1 · register
- **Situation:** knowing what is colloquial.
- **Frame by label:** spoken variants labelled against standard.
- **Register boundary:** writing stays standard.
- **Teach and test:** classify-the-form items. Mastery: correct classification.

#### `czech-in-slovak-life` · B1 · register
- **Situation:** Czech media and bohemisms in Slovak speech.
- **Frame by label:** Czech-only letters *ř, ě, ů* and frequent Czech-only function words, as labels.
- **Register boundary:** recognise; answer in Slovak; never "wrong", always "in Slovak we say".
- **Teach and test:** Czech-or-Slovak recognition items; Czech words in FrequencyWords `sk` are rare (Czech-letter types 0.005% of tokens) [V computed, §4]. Mastery: recognition only.

### B2

#### `adverbial-participles` · B2 · grammar
- **Form:** present *-úc, -iac* (*-uc, -ac* after a long syllable); past *-vši* for recognition only (practically obsolete, `literary-and-archaic-forms`) (review A8) [I].
- **Meaning and use:** written and news style; rare in conversation.
- **Typical errors:** using them in speech; wrong subject (dangling); producing *-vši* forms.
- **Teach and test:** rewrite a *keď* clause into an *-úc*/*-iac* form and back. Mastery: recognition in reading; the productive part is *-úc*/*-iac* in a formal written reply (AI rubric).

#### `adjectival-participles` · B2 · grammar
- **Form:** active *-úci, -iaci*; passive *-ný, -tý* used attributively.
- **Meaning and use:** compact noun phrases in news and official text.
- **Typical errors:** active/passive confusion.
- **Teach and test:** unpack-the-phrase items. Mastery: understands long participle phrases.

#### `past-conditional` · B2 · grammar
- **Form:** *by* + *bol* + l-participle (the full past conditional, structure label only) and the simple conditional used for the past in speech.
- **Meaning and use:** regrets and counterfactual past; natives often use the simple form.
- **Typical errors:** overproducing the full form in speech.
- **Teach and test:** recognition of both; production of the simple form with a time cue. Mastery: understands both forms.

#### `concessive-clauses` · B2 · grammar
- **Form:** *hoci, aj keď, i keď, napriek tomu, že*.
- **Meaning and use:** concession in argument.
- **Typical errors:** *ale* doubled after *hoci*.
- **Teach and test:** argument joining. Mastery: correct concessive in writing.

#### `nominal-style-and-passive` · B2 · grammar
- **Form:** verbal nouns, participles, genitive chains.
- **Meaning and use:** official and news register; mediation back into verbs.
- **Typical errors:** imitating it in speech.
- **Teach and test:** denominalisation tasks. Mastery: paraphrases a nominal text with verbs.

#### `clitic-cluster-order` · B2 · grammar
- **Form:** order by label: *by*, then the auxiliary *som/si/sme/ste*, then *sa/si*, then the dative, then the accusative short pronoun [I]; the same order as Czech (review A6).
- **Meaning and use:** any clause with several short words.
- **Typical errors:** dative and accusative swapped; *sa* before the auxiliary; the auxiliary before *by*.
- **Teach and test:** tile-ordering with three short words. Mastery: correct order in production.

#### `iterative-verbs` · B2 · grammar
- **Form:** *-ávať, -ievať* (*chodievať, robievať*).
- **Meaning and use:** habitual past, memories, storytelling.
- **Typical errors:** confused with secondary imperfectives.
- **Teach and test:** memory narratives. Mastery: recognises and uses a few.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** ~150 words of news and headlines.
- **Frequency band:** FrequencyWords bands 3,001–5,000 plus can-do pins from news headlines; no cleared written-register list exists today (SNK prim-11.0 is research-only, §4) (review B4).
- **Each entry carries:** base fields plus register tag and collocations.
- **Teach and test:** headline reading. Mastery: follows a news item.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** ~120 words: government, National Council, elections, regions.
- **Frequency band:** 3,001–8,000.
- **Each entry carries:** institution names as culture items.
- **Teach and test:** news listening. Mastery: understands political news.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** ~120 words: companies, car industry, markets.
- **Frequency band:** 3,001–8,000.
- **Each entry carries:** base fields (lemma, gender and animacy, aspect partner, length) plus collocations.
- **Teach and test:** business news. Mastery: discusses economic topics.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** ~120 words: climate, energy, forests, research.
- **Frequency band:** 3,001–8,000.
- **Each entry carries:** base fields plus an international-word note.
- **Teach and test:** explainer clips. Mastery: summarises a science item.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** ~100 words: film, literature, music, theatre.
- **Frequency band:** 3,001–8,000.
- **Each entry carries:** base fields plus evaluative collocations.
- **Teach and test:** review reading. Mastery: talks about a work.

#### `word-building` · B2 · vocabulary
- **Scope:** noun, adjective and verb suffixes and prefixes; word families.
- **Frequency band:** families of the top 5,000.
- **Each entry carries:** base lemma link.
- **Teach and test:** family completion. Mastery: infers meanings of unseen derived words.

#### `regional-lexical-variation` · B2 · vocabulary
- **Scope:** everyday words that differ west, centre and east (recognition).
- **Frequency band:** from tagged pool captions.
- **Each entry carries:** region tag, standard equivalent.
- **Teach and test:** region-tagged clips. Mastery: recognition only.

#### `emphatic-stress-and-focus` · B2 · pronunciation
- **Contrast:** emphatic stress and pitch moving to the focused word.
- **Scoring:** feedback only.
- **Families:** contour labels.
- **Teach and test:** "which word is stressed" items. Mastery: hears focus.

#### `reading-aloud-standard` · B2 · pronunciation
- **Contrast:** careful news-reading norm: *ľ*, open *ä*, length, initial stress, and the soft *de, te, ne, le* with its native exceptions (*ten*, *jeden*, adjective *-é, -ého, -ému*) read hard.
- **Scoring:** length and stress later by phoneme scorer; *ľ*, *ä* feedback only.
- **Families:** norm against everyday variants.
- **Teach and test:** reading a short news text. Mastery: clear standard reading.

#### `argument-connectors` · B2 · phrasing
- **Situation:** essays and debates.
- **Frame by label:** *okrem toho, navyše, na druhej strane, preto, napríklad, teda*.
- **Register boundary:** written and formal spoken.
- **Teach and test:** argument building. Mastery: varied connectors.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and opposing.
- **Frame by label:** *síce ... ale*, *napriek tomu*, *naopak*.
- **Register boundary:** neutral to formal.
- **Teach and test:** debate turns. Mastery: concedes then opposes.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** keeping a discussion going.
- **Frame by label:** invitations to speak, building-on frames.
- **Register boundary:** *vy* with groups of adults.
- **Teach and test:** group agent tasks. Mastery: brings others in.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** conditional, *asi, možno, zdá sa mi*.
- **Register boundary:** neutral.
- **Teach and test:** hedge-the-claim tasks. Mastery: appropriate hedging.

#### `online-collaboration` · B2 · phrasing
- **Situation:** shared documents and threads.
- **Frame by label:** by citation form: *súhlasiť s* + instrumental, *doplniť*, *nadviazať na* (referring to another post), clarification with *myslieť tým* and *rozumieť*, proposals with *navrhnúť* and the polite conditional (`conditional-polite`) [I].
- **Register boundary:** online neutral; *vy* to groups, *ty* in informal threads.
- **Teach and test:** feed card: label the function of a reply in a real thread (recognition); fill-blank on the frames (recall); a Text task adding a constructive reply to a thread, graded by the AI rubric for a reference to another post and a proposal (productive). Mastery: that reply, on two days.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without offence.
- **Frame by label:** *súhlasiť* and *nesúhlasiť* with softeners (*úplne*, *celkom*), concession with *ale* and *síce*.
- **Register boundary:** directness norms *(judgement)*.
- **Teach and test:** role-play. Mastery: disagrees politely.

#### `reformulating` · B2 · phrasing
- **Situation:** not understood.
- **Frame by label:** *teda, čiže, inými slovami*.
- **Register boundary:** neutral.
- **Teach and test:** paraphrase tasks. Mastery: successful rephrase.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on complex arguments.
- **Frame by label:** reporting verbs, indirect speech.
- **Register boundary:** formal.
- **Teach and test:** mediation. Mastery: accurate relay.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** for-and-against texts.
- **Frame by label:** connector labels: openers (*v prvom rade*, *na jednej strane* / *na druhej strane*), adding (*okrem toho*, *navyše*), contrast (*avšak*, *naopak*), concluding (*na záver*, *celkovo*, *vyplývať z*) [I].
- **Register boundary:** written; *avšak* and *vyplývať z* are formal.
- **Teach and test:** ordering scrambled paragraph openers (recognition); connector fill-blank (recall); a short for-and-against Text task graded by the AI rubric for three moves and correct connectors (productive). Mastery: that text.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** choosing the verb for a noun.
- **Frame by label:** *prijať rozhodnutie* (not the calque *urobiť rozhodnutie*), *rozhodnúť sa*, *venovať pozornosť* type pairs by label (review A11) [I].
- **Register boundary:** neutral.
- **Teach and test:** collocation choice. Mastery: natural collocations.

#### `attitude-particles` · B2 · phrasing
- **Situation:** attitude in conversation.
- **Frame by label:** *predsa, hádam, azda, vari, snáď, sotva*, emphatic *-že*.
- **Register boundary:** *vari* and *-že* more regional or old-fashioned [I].
- **Teach and test:** clip listening with attitude labels (recognition). Mastery: recognition for all; the productive part is *predsa*, *veď* and *hádam* in a scene reply; *vari*, *azda*, *sotva* and *-že* are recognition only.

#### `professional-writing-register` · B2 · register
- **Situation:** emails, reports, letters.
- **Frame by label:** openings, closings, impersonal *sa*.
- **Register boundary:** titles in address.
- **Teach and test:** email tasks. Mastery: correct professional email.

#### `media-register` · B2 · register
- **Situation:** news against talk shows and portals.
- **Frame by label:** standard anchor speech against loose talk.
- **Register boundary:** recognise both.
- **Teach and test:** clip classification. Mastery: classifies register.

### C1

#### `complex-sentence-architecture` · C1 · grammar
- **Form:** multi-clause sentences with participles, relatives and concessions; comma rules.
- **Meaning and use:** essays, legal and academic texts.
- **Typical errors:** agreement lost across clauses; comma omissions.
- **Teach and test:** sentence combining. Mastery: correct long sentences in writing.

#### `colloquial-syntax` · C1 · grammar
- **Form:** dropped verbs, fronting, repetition, *čo* relatives.
- **Meaning and use:** fast conversation (recognition first).
- **Typical errors:** reading colloquial syntax as errors.
- **Teach and test:** clip analysis. Mastery: understands fast speech.

#### `numeral-declension` · C1 · grammar
- **Form:** *dvoch, troch, štyroch, piatich* and other oblique forms.
- **Meaning and use:** after prepositions and in formal texts; speech often avoids them.
- **Typical errors:** undeclined numerals in writing.
- **Teach and test:** formal text gap fills. Mastery: correct forms in writing.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** hedges, reporting verbs, abstract nouns.
- **Frequency band:** FrequencyWords bands 5,001–8,000 plus can-do pins (hedges, reporting verbs); no cleared written list exists today, and SNK prim-11.0 is research-only (§4, review B4).
- **Each entry carries:** base fields plus register and collocations.
- **Teach and test:** academic reading. Mastery: uses them in writing.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** common sayings and cultural references (named by key word; texts from reviewed sources).
- **Frequency band:** pinned.
- **Each entry carries:** usage context.
- **Teach and test:** meaning and use items. Mastery: recognises and explains.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonym sets.
- **Frequency band:** 5,001–12,000.
- **Each entry carries:** base fields plus register and collocation differences.
- **Teach and test:** choice items between two near-synonyms in a real sentence context from captions (recognition); typed choice with a reason label (recall); a rewrite task in which the AI rubric checks the chosen synonym fits register and collocation (productive). Mastery: that rewrite.

#### `colloquial-lexicon` · C1 · vocabulary
- **Scope:** city and youth colloquial words; rude ones flagged.
- **Frequency band:** from pool captions.
- **Each entry carries:** register and offence level.
- **Teach and test:** recognition in clips. Mastery: recognition only.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, insistence, politeness contours.
- **Scoring:** feedback only.
- **Families:** contour labels.
- **Teach and test:** emotion identification. Mastery: identifies attitude.

#### `dialect-pronunciation` · C1 · pronunciation
- **Contrast:** eastern penultimate stress and no phonemic vowel length (and none of the standard diphthongs); western speech without *ľ*, *ä*, *ô* or the rhythmic law; central speech closest to the standard (review A7) [I].
- **Scoring:** recognition only; never scored.
- **Families:** region labels.
- **Teach and test:** region-identification from real tagged clips only; a note that eastern speech sounds "short" because it has no length. Mastery: recognition only.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** debates.
- **Frame by label:** rebuttal and floor-holding frames.
- **Register boundary:** formal spoken.
- **Teach and test:** agent debates. Mastery: persuasive turns.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining to outsiders.
- **Frame by label:** paraphrase and background frames.
- **Register boundary:** neutral.
- **Teach and test:** mediation. Mastery: clear explanation.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** idioms at speed.
- **Frame by label:** reviewed idiom lists by label (only idioms seen in at least two tagged pool clips), each with register and a literal gloss.
- **Register boundary:** mark colloquial.
- **Teach and test:** feed card: meaning of an idiom in a real clip (recognition); idiom completion (recall); one idiom used appropriately in a scene reply, graded by the AI rubric (productive). Mastery: recognition at speed plus that one use.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** comedy and comment.
- **Frame by label:** ironic particles and intonation.
- **Register boundary:** context-dependent.
- **Teach and test:** sincere-or-ironic items. Mastery: identifies irony.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** chairing.
- **Frame by label:** by citation form: opening with *začať* and *téma*, turn-giving with *pán*/*pani* + surname and *myslieť si o*, summarising with *zhrnúť*, closing with *na záver* [I].
- **Register boundary:** formal *vy*.
- **Teach and test:** labelling chair moves in a recorded debate clip (recognition); frame recall; a multi-turn scene as chair, graded by the AI rubric for opening, two turn-gives, a summary and a close (productive). Mastery: that scene.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** anecdotes.
- **Frame by label:** aspect, *iterative-verbs*, timing devices.
- **Register boundary:** informal.
- **Teach and test:** telling an anecdote. Mastery: effective timing.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining sources.
- **Frame by label:** comparison and attribution frames.
- **Register boundary:** written.
- **Teach and test:** synthesis writing. Mastery: coherent synthesis.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** comedy, ads, headlines.
- **Frame by label:** puns on case, length and prefixes.
- **Register boundary:** recognition first.
- **Teach and test:** explain-the-joke. Mastery: explains wordplay.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame by label:** reference chains, paragraph links.
- **Register boundary:** written.
- **Teach and test:** cohesion editing. Mastery: clear reference.

#### `register-switching` · C1 · register
- **Situation:** changing settings.
- **Frame by label:** standard, colloquial, regional.
- **Register boundary:** switch to standard in formal contexts.
- **Teach and test:** rewrite tasks. Mastery: appropriate switches.

#### `online-tone-and-register` · C1 · register
- **Situation:** comments and chats.
- **Frame by label:** tone markers, emoji conventions.
- **Register boundary:** platform norms.
- **Teach and test:** tone adjustment. Mastery: fitting tone.

#### `strong-language-awareness` · C1 · register
- **Situation:** swearing in media.
- **Frame by label:** strength scale, no forms produced by Okiri.
- **Register boundary:** never produced by Okiri content.
- **Teach and test:** strength rating. Mastery: recognition only.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** literature and long-form journalism.
- **Frame by label:** style features.
- **Register boundary:** written.
- **Teach and test:** style analysis. Mastery: identifies style.

#### `dialect-awareness` · C1 · register
- **Situation:** dialects in song, comedy, life.
- **Frame by label:** west, centre, east.
- **Register boundary:** respectful description.
- **Teach and test:** region knowledge items. Mastery: recognition only.

#### `language-contact` · C1 · register
- **Situation:** Hungarian south, Romani, Rusyn, Ukrainian in the east, bilingual signs.
- **Frame by label:** sign and name conventions.
- **Register boundary:** respectful description, never mimicry *(judgement)*.
- **Teach and test:** knowledge items. Mastery: recognition only.

### C2

#### `literary-and-archaic-forms` · C2 · grammar
- **Form:** older word order, pluperfect *bol* + participle, the past adverbial participle in *-vši* (review A8), archaic third-person address, folk and liturgical forms.
- **Meaning and use:** classic literature and folk texts (recognition only).
- **Typical errors:** reading archaic forms as errors.
- **Teach and test:** annotated public-domain passages (Dobšinský etc.). Mastery: recognition only.

#### `stylistic-word-order` · C2 · grammar
- **Form:** marked orders and short-word placement for style.
- **Meaning and use:** literature, journalism, speeches.
- **Typical errors:** unmotivated marked order.
- **Teach and test:** compare orderings. Mastery: explains stylistic effect.

#### `orthography-and-norm-points` · C2 · grammar
- **Form:** comma rules, capitals, rhythmic-law exceptions.
- **Meaning and use:** careful writing to the PSP.
- **Typical errors:** hypercorrection of rhythmic-law exceptions.
- **Teach and test:** proofreading. Mastery: error-free formal writing.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotation sets.
- **Frequency band:** 8,001–12,000+.
- **Each entry carries:** connotation tag.
- **Teach and test:** choice items. Mastery: precise connotation.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** rare, literary, archaic words.
- **Frequency band:** beyond 12,000.
- **Each entry carries:** era and style tag.
- **Teach and test:** reading. Mastery: recognition only.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** fine prosodic distinctions.
- **Scoring:** feedback only.
- **Families:** contour labels.
- **Teach and test:** shadowing. Mastery: clear nuance.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** any regional accent at speed.
- **Scoring:** recognition only.
- **Families:** region labels.
- **Teach and test:** real tagged clips. Mastery: recognition only (understands regional speech).

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusion to literature, songs, film.
- **Frame by label:** references named, not quoted.
- **Register boundary:** context-dependent.
- **Teach and test:** source identification. Mastery: explains allusion.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding to agreement.
- **Frame by label:** summary and compromise frames.
- **Register boundary:** formal.
- **Teach and test:** agent meetings. Mastery: reaches consensus.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysing slant and irony.
- **Frame by label:** analytic verbs and nouns by citation form (*naznačovať*, *zdôrazňovať*, *irónia*, *podtext*, *zaujatosť*), hedges (*zdať sa*, *možno*) [I].
- **Register boundary:** written.
- **Teach and test:** choose the device a passage uses (recognition); fill-blank on analytic frames (recall); a short written analysis of a real text, graded by the AI rubric for naming a device, quoting it and stating its effect (productive). Mastery: that analysis.

#### `fine-modification` · C2 · phrasing
- **Situation:** shades of degree and certainty.
- **Frame by label:** degree adverbs (*celkom*, *dosť*, *pomerne*, *mierne*, *úplne*), certainty markers (*určite*, *asi*, *pravdepodobne*, *sotva*), softeners (*trochu*, *akosi*) [I].
- **Register boundary:** neutral; *akosi* colloquial.
- **Teach and test:** order markers on a scale (recognition); choose the marker that fits a stated degree (recall); a spoken or written reply in which the AI rubric checks that two claims are modified to the asked degree (productive). Mastery: that reply.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reports, reviews, official letters.
- **Frame by label:** genre templates.
- **Register boundary:** genre norms.
- **Teach and test:** genre writing. Mastery: conventional texts.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** online conflict.
- **Frame by label:** de-escalation by citation form (*chápať*, *vyjadriť sa*, *vrátiť sa k*), boundary setting with *nesúhlasiť* + *ale*, moving to private messages [I].
- **Register boundary:** tactful; *vy* with strangers.
- **Teach and test:** rate replies in a real thread as escalating or calming (recognition); frame recall; a Text task answering a hostile comment, graded by the AI rubric for acknowledgement, a boundary and no insult (productive). Mastery: that reply.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** smooth restructuring.
- **Frame by label:** repair markers (*teda*, *čiže*, *alebo skôr*, *lepšie povedané*, *vlastne*) [I].
- **Register boundary:** spoken.
- **Teach and test:** spot repairs in real clips (recognition); marker recall; a spoken scene in which the AI rubric credits a repair with a marker after a change of plan (productive). Mastery: that scene.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what forms signal.
- **Frame by label:** regional, urban, standard.
- **Register boundary:** respectful.
- **Teach and test:** discussion. Mastery: explains variation.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, law, diplomacy.
- **Frame by label:** legal formulas.
- **Register boundary:** formal.
- **Teach and test:** document reading. Mastery: understands and writes.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between communities.
- **Frame by label:** mediation frames.
- **Register boundary:** sensitive.
- **Teach and test:** mediation tasks. Mastery: effective mediation.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I unless marked; reference: Kráľ, *Pravidlá slovenskej výslovnosti*, named in the map,
not opened today].
- **Vowels:** short *a, ä, e, i/y, o, u* and long *á, é, í/ý, ó, ú*; *i* and *y* are the same vowel
  (after *b, m, p, r, s, v, z* the choice is spelling only, `i-y-spelling`; after *d, t, n, l* it
  marks a soft or hard consonant). *ä* is an open front vowel in careful speech and *e* for most
  speakers; both accepted. **Diphthongs:** *ia, ie, iu, ô* (rising, said as one syllable; *ô* as
  *uo*). Long diphthongs count as long syllables for the rhythmic law.
- **Syllabic sonorants:** *r, l* and long *ŕ, ĺ* as syllable nuclei.
- **Consonants:** labials *p b m f v*; dentals and alveolars *t d n s z c dz l r*; post-alveolars *š ž
  č dž*; palatals *ť ď ň ľ j*; velars *k g ch h* (*h* voiced glottal, *ch* voiceless velar). *v*
  becomes a short *u*-like glide before a consonant and word-finally; *ľ* is often plain *l*,
  especially in the west.
- **Length:** phonemic, written with the acute, independent of stress; constrained by the rhythmic
  law (`rhythmic-law`), with listed exceptions.
- **Stress:** fixed on the first syllable of the word or of a preposition + word unit; no lexical
  tone, no pitch accent: P2 is stress plus length. Eastern dialects stress the penultimate syllable
  and have no phonemic length; western dialects lack the rhythmic law, *ä* and *ô* (recognition
  only, `dialect-pronunciation`) [I].

**Hard contrasts per native language** (feed the pronunciation card and the map's §5 contrast
notes) [I]:

| Native | Hardest | Positive transfer |
|---|---|---|
| en | phonemic length independent of stress (English lengthens stressed vowels); unaspirated *p t k*; *ť ď ň*; syllabic *r l*; trilled or tapped *r*; *ch*; initial stress on cognates | *š ž č* close to English *sh*, *zh*, *ch* |
| es | length; voiced fricatives *z ž*; *h* against *ch* (Spanish *j* is close to *ch*); *š* against *s*; clusters (epenthetic *e* before *s*-clusters) | *ň* = *ñ*; trilled *r*; five-vowel clarity; pro-drop |
| zh-Hans | voiced against voiceless obstruents; clusters and syllabic *r l*; final consonants; length must not be mapped to tone; pitch must not mark words | aspiration control is learnable; *š/č* partially map to *sh/ch* |
| hi | dental *t d* (not retroflex); *ť ď* are palatal stops with no affrication: do not substitute च/ज (affricates), which sound like Slovak *č*, *dž*; *v* glide; stress | length is familiar; dental *t d* transfer well; voiced aspiration control |
| pt-BR | final vowel reduction and raising; nasal vowels must be unlearnt; *t d* palatalised before *i* in Brazil (heard as *ť ď* or *č dž*) | *nh* ≈ *ň*, *lh* ≈ *ľ* |
| fr | final stress habit; uvular *r*; *h* and *ch*; length | *š ž* = French *ch*, *j*; *ň* = *gn* |

**Connected speech (P3):** regressive voicing assimilation inside words and across word
boundaries; final devoicing before a pause; voicing of a final obstruent before a vowel or sonorant
of the next word in Slovak speech (unlike Czech) [I]; prepositions *v*, *s*, *z*, *k* fuse with the
next word and assimilate; reductions of frequent words in fast speech (`connected-speech-reductions`).

**Intonation (P4):** falling statements; rising yes/no questions without any word-order change
(`question-intonation`); falling wh-questions; list rises; contrastive focus with pitch and added
stress (`emphatic-stress-and-focus`); attitude contours (`expressive-intonation`).

**Script–sound mapping (P5):** close to one-to-one from spelling to sound except (a) *i/y* and
*í/ý* sound alike, except after *d, t, n, l*, where *i* marks a soft consonant and *y* a hard one
(`soft-consonants`), (b) *ä* has two accepted realisations, (c) soft *de, te, ne, le, di, ti, ni, li*
in native words have no háček but are soft, except a short native list (*ten*, *tento*, *jeden*,
*teda*, *vtedy*) and the adjective endings *-é, -ého, -ému*, while many loans keep them hard, (d) voicing
assimilation and final devoicing are not written (`spelling-s-z-and-voicing`), (e) *v* has a glide
realisation. Reading aloud is learnable at A1; writing needs B1 spelling concepts.

**Reading aids (S3) and fading** *(judgement)*: Slovak needs no script aid. Two optional aids:
(1) a length highlight on long vowels and long syllabic *ŕ ĺ* (helps `vowel-length` and the
rhythmic law), on by default at A1, off by default at A2, removed at B1; (2) a softness dot under
*d, t, n, l* before *e, i* in native words, A1 only, never on the native exceptions (*ten*,
*tento*, *jeden*, *teda*, *vtedy*, adjective *-é, -ého, -ému*) or on loans. Neither ever appears in typed-answer grading.

**ASR and TTS.** Slovak is well served [V-doc: `docs/languages/sk.md` §0]: ElevenLabs Scribe puts
`slk` in its ≤ 5% WER bucket; Deepgram Nova-3 lists `sk`; Omnilingual ASR `slk_Latn` CER 4.5 on
219.6 h; MMS adapter `slk`; Azure has `sk-SK` speech-to-text and two neural voices but **no**
pronunciation assessment for `sk-SK`; MMS-TTS has no Slovak voice. What transcript-based ASR **can**
score today: word identity, so length or softness errors that change the word; missing syllables in
clusters; *ch* against *h* or *k* where words differ. What it **cannot**: length where it does not
change the word, stress, *ľ* against *l*, *ä*, voicing assimilation, intonation; ASR also
normalises spoken forms into standard spelling, so the grader must not penalise them. These stay
feedback-only until MMS-based phoneme scoring exists. TTS: a neutral standard voice (Azure or
ElevenLabs) for models; ElevenLabs library voices labelled `sk-eastern` and `sk-western` [V-doc:
`docs/languages/sk.md` S9] may be used for recognition clips only after a native check, never as a
production model; prefer real tagged clips for regional speech.

**What the pronunciation card must show:** the letter(s) and sound; a length bar for long vowels;
the softness rule with its native exception list and loans; a "said as" note for *v*, *ä*, *ľ* and devoicing;
a stress mark on the first syllable (on the preposition when one precedes); a regional note where
it applies; and a minimal-pair family label taken from a reviewed list, never generated.

---

## §4 Frequency vocabulary plan

**Primary source: FrequencyWords 2018 `sk_full` (OpenSubtitles 2018), CC BY-SA 4.0 content,
lemmatised by Okiri with Stanza (Apache 2.0) using a model trained on UD_Slovak-SNK (CC BY-SA 4.0).**
- **Licence checked at the source today (9 December 2026)** [V]: the repository README says, under
  "License": "MIT License for code. CC-by-sa-4.0 for content." The `LICENSE` file is the MIT licence
  text ("Copyright (c) 2016 Hermit Dave"), which covers the code only. URL:
  https://github.com/hermitdave/FrequencyWords (README and LICENSE read through
  raw.githubusercontent.com). The README names the source: "The data used to generate 2018 lists can
  be found at http://opus.nlpl.eu/OpenSubtitles2018.php".
- **The file** `content/2018/sk/sk_full.txt` was downloaded today: **750,446 word-form types,
  50,858,874 tokens**, lower case throughout (0 upper-case forms in the top 20,000) [V computed].
  Format: one form and its count per line.
- **Czech contamination is low:** forms containing the Czech-only letters *ř, ě, ů* are 1,353 types
  and 2,678 tokens, 0.005% of tokens [V computed]. Czech-only function words are rare (for example
  the Czech forms of "still" and "now" occur 6 and 22 times) [V computed]. The Czech filter of the
  map (§3) is still applied, but this list is not a Czech-mixed list.
- **Spoken particles are visible:** *hej* ranks 48, *no* 45, *teda* 204, *proste* 348, *veď* 328,
  *akože* 1,287, *čau* 706, *jj* 10,001 [V computed]; chat abbreviations are under-represented, as
  expected from subtitles.
- **Why it is primary** *(judgement)*: it is the only sizeable, current, subtitle-based Slovak list
  whose licence was read at the source today and allows commercial use (wordfreq, also read today,
  is CC BY-SA too but is no longer updated and gives forms only); subtitles are the closest open proxy for the speech
  the feed carries (as Lexique was chosen for French, `vocabulary-frequency-plan.md` §1.3); the
  Polish and Croatian notes use the same source, so one pipeline serves all three.
- **Its weaknesses:** word forms, not lemmas; mostly translated English-language films, so it
  overstates foreign realia and dubbing language and understates Slovak life: *dolárov* ranks 626
  against *eur* 10,176; *FBI* 1,163; the address *pane* 123; *meniny* 56,697; *halušky* 80,506
  [V computed]. Hand pins (`numbers-time`, `holidays-and-customs-vocab`, `everyday-admin-vocab`)
  correct this by can-do, not by rank. The raw subtitles behind it carry no formal licence (§5).
- **Departure from the plan, stated** (review B6): `vocabulary-frequency-plan.md` §1.3 item 6 says
  not to use raw FrequencyWords (forms only, uncleaned) [V-doc]. Here it is not used raw: the Stanza
  lemmatisation, the Czech filter and the normalisation below are the cleaning, and no lemmatised,
  cleaned Slovak list comparable to Lexique exists under a commercial licence. The brief
  (`docs/languages/sk.md` §2.1) puts pool captions and OpenSubtitles counts server-side and never
  shown to learners [V-doc]; FrequencyWords is the **interim** primary until Okiri's own pool
  captions reach about 2 million running words, after which the pool counts lead and FrequencyWords
  becomes a check. That role order is an owner decision (§5 item 14).

**Spoken calibration (not cleared for product use): SNK spoken corpus lemma list,
`s-hovor-6.0-lemma_frequency.txt`.** The SNK frequency-list page offers lemma and word-form lists for
the public corpora, including the spoken corpus s-hovor-6.0 (6.6 million tokens, 5.5 million words)
and the written prim-11.0-public-all (1,859 million tokens) [V]. **No licence or terms of use are
stated on that page**, and the downloaded spoken lemma file has no licence header [V; V computed:
the only matches for "licen" or "copyright" are Slovak words in the list]. The corpora page states
"Využitie na vedecko-výskumné ciele je bezplatné" (use for scientific research purposes is free)
after registration [V]. So: **not cleared** for commercial use. It was opened today only to check the
plan: 90,946 lemmas, 5,469,884 word tokens; the top 1,000 lemmas cover 81.9% of tokens, 2,000
87.1%, 3,000 89.7%, 5,000 92.5%, 8,000 94.7%, 12,000 96.2% [V computed]. These figures may be cited
as facts about the corpus; the list itself is not to be stored in the product, shipped, or used to
set ranks until JÚĽŠ SAV gives written terms (§5).

**Fallbacks.**
- If share-alike is unacceptable to the owner: **wordfreq** is no help (its Slovak data is also CC
  BY-SA 4.0 [V], built from Wikipedia, subtitles and web text, and no longer updated [V]). The
  realistic fallback is Okiri's own pool-caption counts (counting only, never redistributed;
  `docs/languages/sk.md` §2.1 row 1) once they reach about 2 million running words, plus the SNK
  lists if JÚĽŠ grants commercial terms. Common Voice `sk` text is CC0 [V-doc: map §3] but too small
  and read-aloud to rank vocabulary.
- **Not cleared today:** the Leipzig Corpora Collection (CC BY per earlier Okiri notes [V-doc:
  `vocabulary-frequency-plan.md` §1.1]; its Slovak page returned an anti-bot page today, so no
  licence text was read); SNK lists (no stated licence, research use); SUBTLEX-style Slovak lists
  (none known to me [I]).

**Lemmatiser:** **Stanza** (Stanford NLP), version 1.15.1 on PyPI, licence "Apache License 2.0"
[V], with its Slovak model trained on **UD_Slovak-SNK**, whose `LICENSE.txt` reads: "The treebank is
licensed under the Creative Commons License Attribution-ShareAlike 4.0 International." [V]. The
licence of the trained model weights is not stated in what I read today; they derive from a CC BY-SA
treebank, so treat model outputs used in a shipped file as falling under the same share-alike as
the content *(judgement; §5 item 3)*. **Method** *(judgement)*:
1. Forms in a frequency list have no context, so run Stanza's lemmatiser on each form alone and,
   for forms it marks ambiguous or low-confidence, on each form inside short contexts drawn from
   Okiri's own pool captions (never from OpenSubtitles text, which is not stored).
2. Forms with one plausible lemma add their count to it; ambiguous frequent forms (*je*, *sa*,
   *si*, *ho*, *to*, *tom*, *mi*) split by hand rules for the top 500 forms, reviewed by a second AI
   pass.
3. Unknown forms go to normalisation (below); what survives unanalysed is dropped from ranking and
   logged.
Nothing GPL or NonCommercial is used. MorphoDiTa-style Slovak models and the SNK morphological
database were not checked today and are not in the plan until their licences are read (§5).

**Normalisation** [I unless marked; *(judgement)* for the choices]:
- Unicode NFC (decomposed accents from some keyboards composed); the file is already lower case
  [V computed].
- Drop tokens with digits or non-letters, single letters other than the prepositions and conjunctions
  *a, i, k, o, s, u, v, z*, and subtitle artefacts.
- **Missing diacritics:** a diacritic-less form that is not itself Slovak and has exactly one
  restoration is merged into the restored form; if ambiguous (length or softness changes the word),
  it is dropped, not guessed.
- **Czech forms:** forms with *ř, ě, ů* or on a reviewed Czech-only word list are removed from the
  Slovak ranking and kept in a separate tagged table that feeds `czech-in-slovak-life` (recognition).
- **English tokens** kept only when they are established loans with Slovak inflection.
- **Proper names** dropped, except place, holiday and institution names that vocabulary concepts
  teach.
- **Lemma linking:** aspect pairs, secondary imperfectives and iteratives, diminutives, and
  masculine/feminine job titles stay separate lemmas in the ranking but are linked, so the learner's
  known-lemma count can treat a transparent pair as one item (owner decision, §5).
- **Spoken-form table:** colloquial forms (*hej*, *no*, *jj*, *čau*) keep their own rows linked to
  standard equivalents, for `high-frequency-spoken-forms`.

**Rank bands per level** (cumulative lemma targets from the map §3; lemma ranks after the steps
above) *(judgement)*:

| Level | Lemma ranks taught or expected | Cumulative target | Form coverage at that many forms, FrequencyWords `sk_full` [V computed] | Lemma coverage at that many lemmas, SNK spoken (reference only) [V computed] |
|---|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | 67.5% | 81.9% |
| A2 | 1,001–2,000 | ~2,000 | 73.6% | 87.1% |
| B1 | 2,001–3,000 | ~3,000 | 76.8% | 89.7% |
| B2 | 3,001–5,000 | ~5,000 | 80.6% | 92.5% |
| C1 | 5,001–8,000+ | ~8,000+ | 84.0% | 94.7% |
| C2 | 8,001–12,000+ | ~12,000+ | 86.7% | 96.2% |

**How the bands are delivered** (review B4) *(judgement)*: concepts own only part of each band
(`everyday-vocab` about 300 lemmas at A1; the themed sets about 460 at A2, 250 at B1, 610 at B2,
and unsized sets at C1–C2). The rest of each band is taught by the frequency stream, not by
concepts: feed tap-to-learn and per-lemma spaced recall, in rank order after the steps above. It
counts toward the learner's receptive lemma estimate (the map's cumulative targets), **not** toward
level-up, which counts concepts only (D8). No cleared written-register list exists today, so
written-skewed sets (`news-and-media-vocab`, `academic-lexicon`) use FrequencyWords bands plus
can-do pins.

Form coverage is a floor: one Slovak lemma has many forms, so lemma coverage at the same count is
much higher, as the SNK spoken column shows. The Okiri lemma curve is computed after the Stanza step,
not estimated here. Can-do-driven items (holidays, admin, regional words) are placed by can-do, not
by rank, and tagged so they do not distort the coverage audit.

**Share-alike consequence** (`vocabulary-frequency-plan.md` §1.2, which this follows; CC BY-SA 4.0
§3(b) read today [V]: "if You Share Adapted Material You produce, the following conditions also
apply. 1. The Adapter's License You apply must be a Creative Commons license with the same License
Elements, this version or later, or a BY-SA Compatible License."):
- **Server-side ranking only** (Supabase `word_frequency`; clients receive "teach next" and per-clip
  band shares): the list is used, not distributed, so share-alike does not trigger; attribution as
  good practice. Confidence is High for copyright but only **Medium** for the database right if
  clients eventually receive ranks for thousands of lemmas through per-clip payloads
  ("insubstantial portions add up") [V-doc: `vocabulary-frequency-plan.md` §1.2 row A]; so clients
  get band shares only, or the payloads are treated as the bundled case below (review B6).
- **A lemma-rank table bundled in the app** (this differs from the brief's server-only plan and
  needs the owner decision in §5 item 1): that file, and only that file, is released under CC
  BY-SA 4.0, credited to FrequencyWords (Hermit Dave) and OpenSubtitles 2018 via OPUS, and to
  UD_Slovak-SNK for the lemmatiser model, marked as modified (lemmatised, normalised, Czech-filtered,
  re-ranked), and published DRM-free at a public URL.
- **Not released:** lesson content, glosses (kept in a separate file keyed by lemma), code, backend,
  clip pool and user data. Nothing from the SNK lists enters any shipped or stored file.

---

## §5 Open questions and owner decisions

1. **Share-alike or not:** ship a CC BY-SA rank table in the app or keep ranks server-side only. If
   share-alike is refused entirely, Slovak has no cleared list today; the pool-caption fallback
   needs about 2 million running words first (§4).
2. **SNK terms:** write to JÚĽŠ SAV (Slovak National Corpus) asking whether the published frequency
   lists (spoken s-hovor-6.0 and written prim-11.0) may be used commercially for ranking, and on
   what attribution. Until then they are research-only reference (§4).
3. **Stanza Slovak model licence:** the weights' terms were not read today; confirm on the Stanza
   models page and record. If unclear, treat outputs as CC BY-SA-derived.
4. **OpenSubtitles provenance:** OPUS gives the subtitles no formal licence [V-doc:
   `vocabulary-frequency-plan.md` §1.1]. Counts are facts, but a lawyer should confirm the same
   answer as for Lexique (`vocabulary-frequency-plan.md` §1.5).
5. **Leipzig:** not verified (anti-bot page). If a CC BY news-register check is wanted, read the
   terms in a browser and record them.
6. **Counting rule** for aspect pairs, iteratives, diminutives and feminine job titles in the
   learner's lemma count: one item or two. Owner decision.
7. **A2 load:** A2 now has 52 concepts (49 counted), against 60 at A1 (after `telling-the-time`) and 46 at B1. If the reviewers
   judge A2 too heavy, candidates to move to B1 with a re-level note are `capitals-and-commas`,
   `names-and-surnames` (oblique forms only) and `stem-alternations-and-mobile-vowels` (production
   part) *(judgement)*.
8. **New concepts placed by AI judgement only** (23, map header): especially `location-vs-direction`
   at A2 (some courses at B1), `nech-and-wishes` and `causative-dat-nechat` at B1, and
   `attitude-particles` at B2. The placements have not been tested against Slovake.eu's level
   contents or the Comenius University certificate, which no one has read in full [V-doc: map §6].
9. **Clitic cluster order** (closed on review, A6): *by*, then the auxiliary, then *sa/si*, then
   dative, then accusative; the same order as Czech. Still [I]: no reference grammar was opened.
10. **Voicing across word boundaries** (`assimilation-across-words`) is described as voicing before
    vowels and sonorants [I]; confirm in Kráľ before it reaches the pronunciation card.
11. **`typing-slovak-diacritics` category:** placed under pronunciation (excluded from level-up), as
    pl and hr did; the shared standard (session 7) should settle one category.
12. **The index `docs/curriculum/README.md`** still lists sk at 204 concepts (58/39/38/28/24/17) and
    says "sk has none" recognition-only concepts; it is outside this session's files, so the
    integrator updates it to 228 (60/52/46/29/24/17) and adds the sk recognition-only list from the
    map header.
13. **No native-speaker review exists or is planned** for this pass; every Slovak label here is [I].
    Unresolved reviewer items go to the disagreement log in `reviews/sk.md`.
14. **Frequency role order** (review B6): FrequencyWords as the interim primary until pool captions
    reach about 2 million words, against the brief's pool-captions-first order. Owner decision.
15. **Softness exceptions and the dialect features** (review A2, A7): the native exception list
    (*ten*, *tento*, *jeden*, *teda*, *vtedy*, adjective *-é, -ého, -ému*) and the eastern/western
    features are [I]; verify in Kráľ and a Slovak dialectology before the pronunciation card ships.
16. **Recognition-only flag:** the `productive == false` list in the map header has to reach the
    bundle loader (integrator); until then those concepts cannot be mastered (review B1).

---

## §6 Sources

Opened today, 9 December 2026 [V]:
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
- FrequencyWords LICENSE (MIT, code): https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE
- FrequencyWords `sk_full`, downloaded and counted:
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/sk/sk_full.txt
- Slovak National Corpus, corpora page (prim-11.0, research use free after registration):
  https://korpus.sk/korpusy-a-databazy/korpusy-snk/
- SNK frequency lists page (no licence stated): https://korpus.sk/frekvencne-zoznamy
- SNK spoken corpus page (s-hovor-7.0: 869 recordings, over 851 hours): https://korpus.sk/slovensky-hovoreny-korpus/
- SNK spoken lemma list, downloaded and counted (reference only):
  https://korpus.juls.savba.sk/files/s-hovor-6.0/s-hovor-6.0-lemma_frequency.txt.bz2
- UD_Slovak-SNK licence (CC BY-SA 4.0):
  https://raw.githubusercontent.com/UniversalDependencies/UD_Slovak-SNK/master/LICENSE.txt
- Stanza on PyPI (1.15.1, Apache License 2.0): https://pypi.org/pypi/stanza/json
- wordfreq README (Slovak from three sources; CC BY-SA 4.0 data; not to be updated):
  https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md
- Creative Commons BY-SA 4.0 legal code, §3(b): https://creativecommons.org/licenses/by-sa/4.0/legalcode.txt
- Leipzig Corpora Collection, attempted, anti-bot page returned (not read):
  https://wortschatz.uni-leipzig.de/en/download/Slovak
- Two fetches returned HTTP 429 and were not read: the UD_Slovak-SNK README and the Stanza
  repository LICENSE on raw.githubusercontent.com.

Okiri documents [V-doc]:
- `docs/curriculum/sk.md` (the map, revised today), `docs/curriculum/can-do.md`,
  `docs/curriculum/README.md`, `docs/curriculum/notes/README.md` (the standard)
- `docs/languages/sk.md` (§0 vendors, §1 dialect, §2 frequency plan and engine notes, §9 sources)
- `docs/content-sources/by-language/slavic-greek-turkish.md` (Slovak section)
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning, share-alike)
- `docs/curriculum/notes/pl.md` (format of a sibling notes file)
- `ios/Okiri/Models/ConceptTaxonomy.swift` (skimmed: concepts are
  `Concept(id:name:category:cefrLevel:prerequisites:description:)`; ids are permanent; re-levelled
  concepts refresh on load; recognition-only ids are a separate set)

Reference descriptions named but not opened today [I]: *Morfológia slovenského jazyka* (1966);
Pauliny, *Slovenská gramatika*; *Pravidlá slovenského pravopisu* (2013); *Krátky slovník slovenského
jazyka*; Kráľ, *Pravidlá slovenskej výslovnosti*; Slovake.eu level contents; Comenius University
certificate requirements.
