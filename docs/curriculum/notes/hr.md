# Croatian (hr): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026. Written by Claude to the
standard in `docs/curriculum/notes/README.md`. **AI only:** no native speaker or Croatian linguist
has reviewed any of it, and none is assumed or promised. Two independent AI reviewer passes follow
in `docs/curriculum/reviews/hr.md` (resolver's job).

**Map:** `docs/curriculum/hr.md`, revised today (211 → 226 concepts by the author; 226 → 231 by the
resolver; 207 count for level-up); `python3 docs/curriculum/validate.py docs/curriculum/hr.md`
reports OK [V computed, 9 Dec 2026].

**Resolver revision (9 Dec 2026).** Two independent AI reviewers checked this file and the map;
every finding and its resolution is in `docs/curriculum/reviews/hr.md`. Changes here: comma rules
read at pravopis.hr §8.7 [V]; jat alternations; *između*; reading aid and accent distribution;
*se je*, *ju je*, *si*; kinship, doublets, aspect examples, clock time; constructed clauses turned into
labels; one grading rule for spoken forms; *dj* → *đ* only by lexicon look-up; a Mastery line in
every block (§2 preamble) and a rank band in every vocabulary block; five frequency-band concepts
added; the recognition-only list (§1); `hr_full.txt` downloaded and counted (§4.1); the licence
basis per build option, chain of title and database-right caveat (§4.6); the MMS licence caveat (§3).

**Variety taught** (from the map): Standard Croatian (*hrvatski standardni jezik*), Štokavian-based,
ijekavian, Latin script (*gajica*), *Hrvatski pravopis* (IHJJ 2013) as the orthographic reference;
regional colloquial forms accepted in speech and recognised; Bosnian, Montenegrin and Serbian
recognised from C1 and never called "wrong Croatian" [V-doc: `docs/curriculum/hr.md` header].

**Verified today (9 December 2026):**
- FrequencyWords repository: README licence lines, the MIT `LICENSE` file, and the Croatian
  `content/2018/hr/hr_50k.txt` file downloaded and counted [V; §4].
- wordfreq README: Croatian shares one word list with Bosnian and Serbian; data CC BY-SA 4.0 [V].
- CLASSLA (the Stanza fork for South Slavic): README (standard and non-standard Croatian models)
  and its `LICENSE` file (Apache 2.0, inherited from Stanford Stanza) [V]; PyPI metadata for
  `classla` 2.2.3 states no licence [V].
- ParlaSpeech-HR 2.0 landing page (hdl 11356/1914) links CC BY-SA 4.0 [V].
- UD_Croatian-SET `LICENSE.txt`: CC BY-SA 4.0 [V].
- Not reachable today: the Leipzig Corpora Collection download page (anti-bot challenge), the
  CLARIN.SI repository search (HTTP 429). `hr_full.txt` failed for the author (HTTP 429) and was
  downloaded by the resolver later the same day (§4.1).
- Resolver, 9 December 2026: *Hrvatski pravopis* §8.7 *Zarez*, https://pravopis.hr/pravilo/zarez/60/ [V].

**Evidence tags** as in the standard: [V] opened today (URL in §6); [V computed] computed today from
a named file; [V-doc] from an Okiri document (named); [I] my knowledge, unchecked; *(judgement)* a
choice. **Every Croatian form in this file is a label (morpheme, ending, function word, particle or
single citation form) and is [I] unless tagged otherwise.** No example sentences.

---

## §1 Completeness check

| # | Item | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `biti-present`, `imati-and-nema`, `locative-place`, `demonstratives` | *ima* / *nema* for existence; *ovo je* / *to je* frames |
| G2 | Nominal marking (gender, case, number, definiteness) | `noun-gender-endings`, `no-articles`, `accusative-singular`, `genitive-in-chunks`, `instrumental-with`, `vocative-everyday`, `genitive-case`, `dative-case`, `locative-instrumental-full`, `plurals-and-cases`, `adjective-declension`, `definite-and-indefinite-adjectives`; added: `names-and-their-cases`, `sound-changes-in-endings` | Seven cases incl. vocative; animacy in the masculine accusative; definiteness only through the short/long adjective |
| G3 | Personal, possessive, demonstrative, reflexive pronouns; pro-drop | `personal-pronouns-and-drop`, `possessives`, `demonstratives`, `reflexive-se`, `reflexive-svoj`, `pronoun-case-forms`; added: `reflexive-pronoun-sebe` | Full vs clitic forms are the Croatian core |
| G4 | Verb agreement and person marking | `present-tense-classes`, `perfekt-frequent`, `perfekt-full`, `ti-and-vi` | Gender agreement of the l-participle; plural participle with polite *Vi* |
| G5 | Present / non-past | `present-tense-classes`, `biti-present`, `aspect-in-tenses` | Perfective present only in subordinate and future contexts |
| G6 | Past / perfective | `perfekt-frequent`, `perfekt-full`, `aorist-recognition`, `pluperfect-recognition`, `literary-tenses-recognition` | Perfect produced; aorist, imperfect, pluperfect recognised |
| G7 | Future / intention | `future-cu`, `future-ii-in-clauses`, `aspect-in-tenses` | Future II (*budem* + l-participle) in *ako*/*kad* clauses |
| G8 | Aspect | `verbal-aspect-pairs`, `aspect-in-tenses`, `aspect-in-narrative`, `prefixed-verbs-meaning`; added: `secondary-imperfectives` | Aspect is lexical: pairs, prefixes, -*ava*-/-*iva*- |
| G9 | Negation, negative pronouns, scope | `negation-ne`, `imati-and-nema`, `indefinite-negative-pronouns` | Double negation; preposition inside *ni-* pronouns |
| G10 | Yes/no questions, question words, tags | `yes-no-questions`, `question-words`, `question-intonation`; added: `zar-and-tag-questions` | *li*, *je li*/*jel*, *zar*, *zar ne* |
| G11 | Imperatives, requests, prohibitions, hortatives | `imperative-basic`, `imperative-full`, `polite-requests`; added: `neka-and-wishes` | *nemoj* + infinitive; first-person plural; *neka* + present |
| G12 | Modality | `modals-and-infinitive`, `conditional-polite`, `hedging-and-nuance`; added: `trebati-and-epistemic-modals` | Infinitive after modals is the Croatian norm |
| G13 | Comparison, superlative, equality | `comparative-superlative` (re-described today to name equality) | *kao*, *toliko … koliko* |
| G14 | Numerals, counting, quantifiers | `numbers-time`, `numbers-and-noun-forms`, `numerals-and-case`, `collective-numerals`, `ordinals-and-dates`; added: `quantifiers-and-genitive` | The 1 / 2–4 / 5+ rule drives case |
| G15 | Spatial relations, motion, direction | `locative-place`, `motion-to-places`, `directions-vocab`, `prefixed-motion-verbs`; added: `spatial-prepositions` | Where vs where-to: locative/instrumental vs accusative; posture and placement verbs and *između* + genitive in `spatial-prepositions` |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `time-expressions`, `ordinals-and-dates` | Frequency adverbs taught inside `time-expressions` (now named in its map row) |
| G17 | Coordination | `conjunctions-i-a-ali`, `everyday-connectors` | *a* vs *ali* |
| G18 | Adverbial subordination | `subordinators`, `purpose-da-bi`, `cause-and-consequence`, `concessive-clauses`, `future-ii-in-clauses` | Result *tako da* in `argument-connectors` (now named in its map row) |
| G19 | Relative clauses | `relative-koji`, `relative-koji-cases` | *što* standard after *sve*/*ono*/*nešto* and clauses, also frequent in speech; comma only for non-restrictive relatives |
| G20 | Complement clauses, reported speech, indirect questions | `indirect-speech`, `expressing-opinion`, `purpose-da-bi` | No backshift |
| G21 | Conditionals | `conditional-polite`, `conditional-full`, `past-conditional` | *ako*, *kad bi*, *da* + present |
| G22 | Voice and valency | `passive-participle`, `se-passive-impersonal`, `nominal-style-and-passive`, `reflexive-se`; added: `reflexive-pronoun-sebe` (reciprocal) | No morphological causative: periphrasis with lexical verbs, taught as vocabulary (N/A as grammar) |
| G23 | Mood | `conditional-polite`, `conditional-full`; added: `neka-and-wishes` | No subjunctive or evidential: N/A. Optative only in fixed wishes |
| G24 | Non-finite forms | `modals-and-infinitive`, `adverbial-participles`, `passive-participle`, `verbal-nouns`, `participial-adjectives`, `infinitive-vs-da-construction` | Clipped infinitive of speech noted in `prefixed-motion-verbs` |
| G25 | Information structure | `clitic-second-position`, `word-order-and-emphasis`, `clitic-cluster-order`, `stylistic-word-order`, `colloquial-syntax` | Clitics fixed while content words move |
| G26 | Word formation | `prefixed-verbs-meaning`, `verbal-nouns`, `word-building`, `diminutives-and-endearments`, `croatian-neologisms`; added: `possessive-adjectives-ov-in`, `sound-changes-in-endings` | Compounding is minor |
| G27 | Discourse particles | `everyday-particles`, `spoken-fillers`, `high-frequency-spoken-forms` | *evo*, *eto*, *ajde*, *daj*, *ma*, *baš*, *pa* |
| G28 | Ellipsis, cohesion, reference | `written-cohesion`, `colloquial-syntax`, `personal-pronouns-and-drop`, `complex-sentence-architecture` | Pro-drop as reference tracking |
| G29 | Honorific morphology | `ti-and-vi`, `titles-and-address`, `formal-register` | Grammaticalised only as *Vi* + plural agreement and the vocative of titles |
| G30 | Literary, archaic, formal-written grammar | `literary-tenses-recognition`, `literary-and-archaic-forms`, `participial-adjectives`, `nominal-style-and-passive` | Recognition |
| P1 | Segments and hard contrasts | `letters-and-diacritics`, `one-letter-one-sound`, `c-and-c-pairs`, `syllabic-r`, `vowels-and-length`, `ije-je-spelling` | |
| P2 | Stress, length, tone | `stress-placement`, `vowels-and-length`, `long-and-short-vowels-listening`, `pitch-accent-recognition`, `pitch-accent-and-meaning`; added: `proclitic-stress-shift` | Tone never scored |
| P3 | Connected speech | `voicing-assimilation`, `consonant-clusters`, `connected-speech-reductions`, `high-frequency-spoken-forms`; added: `proclitic-stress-shift` | |
| P4 | Intonation | `question-intonation`, `intonation-patterns`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | `one-letter-one-sound`, `alphabet-and-spelling-aloud`, `reading-aloud-standard` | |
| P6 | Regional accents (recognition) | `dialect-pronunciation`, `regional-accents`, `pitch-accent-recognition` | |
| V1 | Shared vocabulary ids of `can-do.md` §2 | All 103 shared ids are present [V computed: the map passes `validate.py` coverage and every §2 id was matched] | |
| V2 | Cumulative lemma target per level | Map §1 and §3: ~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+; added (resolver): `frequent-words-a2`, `frequent-words-b1`, `frequent-words-b2`, `frequent-words-c1`, `frequent-words-c2` carry each level's untheme'd band | Rank bands and the concept carrying each in §4.5; every vocabulary block names its band |
| V3 | Word formation and collocation | `word-building`, `prefixed-verbs-meaning`, `secondary-imperfectives`, `verb-noun-collocations`, `verb-government` | |
| V4 | Culture-bound vocabulary | `family-vocab`, `croatian-standard-lexicon`, `food-drink-vocab`, `weather-vocab` (bura, jugo); added: `holidays-and-customs-vocab`, `kinship-terms` | |
| R1 | Address and politeness | `ti-and-vi`, `titles-and-address`, `vocative-everyday`, `polite-requests`, `formal-register`; `kinship-terms` (address use) | |
| R2 | Spoken vs written, online | `informal-messages`, `spoken-vs-standard`, `online-tone-and-register`, `media-register` | Diacritic-less texting recognised |
| R3 | Varieties, code-switching | `spoken-vs-standard`, `regional-lexical-variation`, `dialect-awareness`, `neighbouring-standards`, `everyday-slang-and-loans`, `register-switching` | |
| R4 | Strong language, taboo | `strong-language-awareness`, `colloquial-lexicon` | Never produced by Okiri |
| S1 | Orthography | `letters-and-diacritics`, `ije-je-spelling`, `voicing-assimilation`, `standard-doublets`, `orthography-and-norm-points`; added: `capitals-and-punctuation` | Latin script: no script track |
| S2 | Typing and input | added: `typing-croatian-letters`; `informal-messages` (diacritic-less reading) | |
| S3 | Reading aids and their fading | `stress-placement` (neutral stress mark and length macron on new words at A1–A2, faded at B1; named in its map row); the four dictionary accent marks only from `pitch-accent-recognition` | No standard reading aid exists in Croatian text; N/A as a separate concept *(judgement)* |

**Recognition-only concepts** (map descriptions end "recognition only"; for
`ConceptTaxonomy.recognitionOnlyIds`; the grammar ones need the FE-21 owner exemption from the
one-productive-use rule): grammar `aorist-recognition`, `pluperfect-recognition`,
`literary-tenses-recognition`, `colloquial-syntax`, `literary-and-archaic-forms`; vocabulary
`everyday-slang-and-loans`, `regional-lexical-variation`, `colloquial-lexicon`; register
`strong-language-awareness`, `neighbouring-standards`, `dialect-awareness`; pronunciation
`pitch-accent-recognition`, `pitch-accent-and-meaning`, `proclitic-stress-shift`,
`dialect-pronunciation`, `regional-accents` (16 ids). The few aorist chunks natives use are produced
inside `storytelling-and-anecdote`, not in `aorist-recognition`.

[V computed] for the V1 row: the shared-id list of `can-do.md` §2 (103 ids) was compared against
the map's implementation list today; all are present.

**Language-specific concepts Croatian needs beyond the checklist** (already in the map or added):
- clitic placement: `clitic-second-position`, `clitic-cluster-order`;
- the vocative in daily use: `vocative-everyday`, `titles-and-address`;
- case after numerals: `numbers-and-noun-forms`, `numerals-and-case`, `collective-numerals`;
- morphophonology in endings: `sound-changes-in-endings` (added), `voicing-assimilation`,
  `consonant-clusters`;
- the jat reflex: `ije-je-spelling`, `dialect-pronunciation` (ikavian, ekavian recognition);
- possessive adjectives from names: `possessive-adjectives-ov-in` (added);
- aspect morphology: `prefixed-verbs-meaning`, `secondary-imperfectives` (added);
- the neighbour question: `croatian-standard-lexicon`, `infinitive-vs-da-construction`,
  `standard-doublets`, `neighbouring-standards`, `cross-cultural-mediation`;
- the three dialect groups: `dialect-awareness`, `dialect-pronunciation`, `regional-accents`;
- the norm's open points: `orthography-and-norm-points`, `croatian-neologisms`.

Not needed for Croatian (stated, no concept): classifiers, noun classes, lexical tone, serial
verbs, evidentials, focus particles as grammar, reduplication (only expressive, recognition inside
`colloquial-syntax`), ideophones (interjections live in `everyday-particles`) [I].

---

## §2 Grammar and usage notes, per concept

Every concept id of the map appears once, grouped by level then category, in map order (231
blocks). Native-language codes: en, es, zh-Hans, hi, pt-BR, fr.

**Mastery evidence (resolver, 9 Dec 2026).** Every block ends with a **Mastery** line in three
parts, following `MasteryRule` (recognition, recall and, for grammar, one productive use, on two
days; booked from lessons and the For you feed; watching never counts):
- **Lesson path:** the recognition item and the recall item, with a threshold.
- **Feed path:** a graded clip item (pick the form or frame heard, tap the ending, pick the register).
  Where a hand-written "mastery =" line names no feed item, the category default applies: grammar 3
  graded clip items on 2 days; vocabulary 8/10 graded taps per lemma; phrasing and register 3 graded
  clip items.
- **Productive use:** for grammar a typed answer or a Talk/Text scene target; for phrasing and
  register a scene turn. Recognition-only concepts (§1 list) need none.
- **Vocabulary sets:** the concept counts as mastered when 80% of its lemmas are proven.
Category defaults were added by the resolver to the 176 blocks that had no criterion; blocks
edited for review findings keep their hand-written criteria *(judgement)*.

### A1

#### `noun-gender-endings` · A1 · grammar
- **Form:** masculine zero ending (consonant); feminine -*a*; neuter -*o*/-*e*; exceptions learnt per noun (masculine -*a* type *tata*; feminine consonant type *stvar*, *noć*).
- **Meaning and use:** gender drives every agreement (adjective, participle, pronoun); grammatical, not natural, except for persons.
- **Typical errors:** en, zh-Hans, hi-speakers skip gender; es, pt-BR, fr learners transfer their own gender for cognates; everyone treats -*a* masculines as feminine.
- **Teach and test:** noun always shown with a gender colour; sort-by-ending tiles, then agreement with *moj*/*moja*/*moje*; mastery = 90% gender choice on unseen frequent nouns, exceptions flagged.


#### `no-articles` · A1 · grammar
- **Form:** no article morpheme; *jedan* and demonstratives as optional markers.
- **Meaning and use:** definiteness from context, word order (known before new) and demonstratives.
- **Typical errors:** es, pt-BR, fr, en over-use *jedan* and *taj* as articles; zh-Hans and hi have no problem.
- **Teach and test:** recognition first (translate from Croatian, choose "a" or "the" by context); productive check: no stray *jedan*/*taj* in short descriptions.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `personal-pronouns-and-drop` · A1 · grammar
- **Form:** *ja, ti, on, ona, ono, mi, vi, oni, one, ona* (nominative only at A1).
- **Meaning and use:** subject pronoun dropped by default; present only for contrast or emphasis.
- **Typical errors:** en, fr, zh-Hans over-use pronouns; es, pt-BR transfer pro-drop well; three third-plural genders are new to all.
- **Teach and test:** contrast pairs (pronoun vs no pronoun) in listening; production graded neutral on pronoun use but flagged when every clause has one.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `biti-present` · A1 · grammar
- **Form:** clitics *sam, si, je, smo, ste, su*; stressed *jesam, jesi, jest(e), jesmo, jeste, jesu*; negative *nisam, nisi, nije, nismo, niste, nisu*.
- **Meaning and use:** copula and auxiliary; clitic in statements, stressed form in short answers and at the start of yes/no questions.
- **Typical errors:** all groups start a clause with the clitic *sam*; zh-Hans and hi drop the copula.
- **Teach and test:** three-row table (clitic / stressed / negative); short-answer drills; mastery = correct form choice in answer, statement and negation.


#### `present-tense-classes` · A1 · grammar
- **Form:** endings in -*m, -š, -Ø, -mo, -te, -ju/-e/-u* over three theme vowels -*a-*, -*i-*, -*e-*; *mogu* and *hoću* irregular in 1sg.
- **Meaning and use:** present of both aspects; imperfective for the real present.
- **Typical errors:** guessing the present stem from the infinitive (the type *pisati* → *piš-*); en and zh-Hans drop endings.
- **Teach and test:** each verb card carries infinitive + 1sg + 3pl; recall of 3pl ending is the hardest test; mastery = 30 frequent verbs in all persons.


#### `imati-and-nema` · A1 · grammar
- **Form:** *imam … imaju*; *nemam … nemaju*; impersonal *ima* / *nema* + genitive.
- **Meaning and use:** possession and existence; *nema* + genitive is the everyday "there isn't any".
- **Typical errors:** using the nominative after *nema*; using *biti* for existence (es *hay*, fr *il y a* transfer is fine, en "there is" leads to *je*).
- **Teach and test:** shop and café chunks first; then genitive after *nema* as a recognised pattern; full genitive comes at A2.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `negation-ne` · A1 · grammar
- **Form:** *ne* written apart before the verb; fused *nisam*, *nemam*, *neću*; *nitko*, *ništa*, *nikad*, *nigdje* with *ne*.
- **Meaning and use:** negative concord is obligatory.
- **Typical errors:** en drops *ne* with *ništa* (single negation); writing *ne* joined to verbs other than the fused three.
- **Teach and test:** error-spotting on single negation; spelling test on *ne* apart; *neću*/*ne ću* both accepted (map judgement call 3).
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `yes-no-questions` · A1 · grammar
- **Form:** verb + *li*; *je li* / spoken *jel*; intonation only; *da li* (recognised, less typical of the standard).
- **Meaning and use:** *li* attaches after the first word (verb); *je li* is a frame for any statement.
- **Typical errors:** en and fr insert an auxiliary; learners put *li* at the end; *da li* over-produced from other courses.
- **Teach and test:** tile ordering for *li* questions; listening for intonation-only questions; *da li* accepted in speech, the grader notes the Croatian preference.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `question-words` · A1 · grammar
- **Form:** *što* (spoken *šta* accepted), *tko* (spoken *ko*), *gdje* (spoken *di*), *kad(a)*, *kako*, *koliko*, *zašto*, *koji*.
- **Meaning and use:** fronted, no inversion; *koji* agrees like an adjective.
- **Typical errors:** confusing *tko*/*što* (who/what) for es and pt-BR (*que*/*quem*); *koji* left uninflected.
- **Teach and test:** match-the-answer exercises; listening with spoken variants; production must use standard forms in writing.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `clitic-second-position` · A1 · grammar
- **Form:** enclitics (*sam*, *ću*, *mi*, *ga*, *se*, *li*) after the first stressed word or phrase.
- **Meaning and use:** applies in every clause; the anchor is the first constituent, not the verb.
- **Typical errors:** es, pt-BR, fr place clitics before the verb; en puts them after the verb; clitic at clause start.
- **Teach and test:** chunk frames first, then tile drills with one clitic, then two (full cluster at B2); mastery = no clause-initial clitic in free writing.


#### `accusative-singular` · A1 · grammar
- **Form:** feminine -*a* → -*u*; masculine inanimate = nominative; masculine animate -*a*; neuter = nominative.
- **Meaning and use:** direct object and motion goal (with *u*/*na*).
- **Typical errors:** forgetting animacy (en, zh-Hans); es *a personal* intuition helps only partly.
- **Teach and test:** object slot drills with *volim*, *imam*, *trebam*; animacy sorting; mastery = 85% correct endings on frequent nouns.


#### `locative-place` · A1 · grammar
- **Form:** -*u* (masculine, neuter), -*i* (feminine) after *u*/*na*; *kod* + genitive for at someone's place.
- **Meaning and use:** static location; *na* with open places, events and islands, learnt per noun.
- **Typical errors:** choosing *u* vs *na* by the native language; sibilarisation in feminine locative (-*ci*) missed (taught fully at A2).
- **Teach and test:** "where is" map tasks; *u*/*na* chosen per noun card; chunk recall for town names.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `motion-to-places` · A1 · grammar
- **Form:** *u*/*na* + accusative (where to) vs + locative (where); *iz*/*s(a)* + genitive (where from).
- **Meaning and use:** the three-way where/where-to/where-from pattern behind directions and travel.
- **Typical errors:** locative after verbs of motion (all groups); *iz* vs *s* mirrors *u* vs *na* and is missed.
- **Teach and test:** triple cards (from / at / to) for the same place; picture-route tasks; mastery = correct case after *ići* and *biti*.


#### `genitive-in-chunks` · A1 · grammar
- **Form:** genitive singular -*a* (masculine, neuter), -*e* (feminine) inside chunks after quantities, *nema*, *iz*, *od*, *do*, *bez*, *kod*.
- **Meaning and use:** most frequent case after the nominative in speech [I].
- **Typical errors:** nominative after quantity words; feminine -*e* confused with plural.
- **Teach and test:** chunk recognition and gap-fill; no paradigm until A2 `genitive-case`.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `instrumental-with` · A1 · grammar
- **Form:** -*om*/-*em* (masculine, neuter), -*om* (feminine); *s* vs *sa* before hard clusters.
- **Meaning and use:** company (with), means of transport without a preposition.
- **Typical errors:** using *s* for the instrument of transport (es *en*, fr *en*); *s* vs *sa* choice.
- **Teach and test:** "with whom / how did you travel" chunks; mastery = transport and company forms in a short travel text.


#### `vocative-everyday` · A1 · grammar
- **Form:** masculine -*e* / -*u* (the latter after soft stems), with palatalisation (-*k* → -*č*); feminine -*o* for many -*a* nouns, -*e* for nouns in -*ica*, and many women's names unchanged [I].
- **Meaning and use:** addressing people in greetings, calls, messages; used constantly.
- **Typical errors:** nominative for address (all groups); applying -*o* to every female name.
- **Teach and test:** name cards show both forms; listening to greetings; graded leniently (meaning correct, form noted) *(judgement)*.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `adjective-agreement` · A1 · grammar
- **Form:** -*i*/-*a*/-*o*(-*e*) nominative; -*og*/-*u*/-*o* accusative singular.
- **Meaning and use:** adjective before the noun, agreeing in gender, number, case.
- **Typical errors:** es, pt-BR, fr post-pose adjectives; animate masculine accusative -*og* missed.
- **Teach and test:** agreement tiles with colour coding; mastery = nominative and accusative singular correct in descriptions.


#### `possessives` · A1 · grammar
- **Form:** *moj, tvoj, njegov, njezin* (*njen* accepted), *naš, vaš, njihov*; agree with the possessed noun.
- **Meaning and use:** agree with the thing owned, not the owner (except the choice of *njegov*/*njezin*).
- **Typical errors:** fr, es, pt-BR handle this; en and zh-Hans forget agreement; *njegov*/*njezin* switched by owned noun's gender.
- **Teach and test:** "whose" picture tasks; *njen* accepted in writing with a note that the standard prefers *njezin* *(judgement)*.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `demonstratives` · A1 · grammar
- **Form:** *ovaj*/*taj*/*onaj* and their -*a*/-*o* forms; *ovo*, *to* as invariable presentatives.
- **Meaning and use:** three-way distance (near me, near you or given, far); *to* also anaphoric.
- **Typical errors:** two-way systems (en, fr) collapse *taj* and *onaj*; es, pt-BR map well (*este/ese/aquel*).
- **Teach and test:** pointing tasks with three distances; *ovo je*/*to je* frames.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `modals-and-infinitive` · A1 · grammar
- **Form:** *htjeti* (*hoću*), *moći* (*mogu*), *morati*, *trebati*, *smjeti* + infinitive -*ti*/-*ći*.
- **Meaning and use:** wanting, ability, obligation, need, permission; infinitive is the Croatian norm.
- **Typical errors:** *da* + present learnt from Serbian materials; conjugating both verbs (es *quiero ir* is fine, but hi and zh-Hans add endings).
- **Teach and test:** modal + infinitive frames; *da* + present accepted in listening, flagged gently in writing *(judgement)*.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `liking-and-drago-mi-je` · A1 · grammar
- **Form:** *volim* + accusative; *sviđa mi se* with the liked thing as subject; *drago mi je*.
- **Meaning and use:** *volim* for liking activities and loving; *sviđa* for things one finds pleasing.
- **Typical errors:** es and pt-BR map *gustar* well; en makes the liker the subject of *sviđati*; dative clitic misplaced.
- **Teach and test:** both frames side by side; mastery = right frame and agreement in *sviđa*/*sviđaju*.


#### `reflexive-se` · A1 · grammar
- **Form:** clitic *se* in second place.
- **Meaning and use:** inherently reflexive verbs, true reflexives, reciprocals; *zovem se* frame.
- **Typical errors:** clause-initial *se*; pre-verbal placement from es, pt-BR, fr.
- **Teach and test:** frequent *se* verbs as units; tile placement drills.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `perfekt-frequent` · A1 · grammar
- **Form:** clitic *biti* + l-participle: -*o*/-*la*/-*lo*, plural -*li*/-*le*/-*la*.
- **Meaning and use:** the only past natives produce routinely; pronoun dropped, clitic second.
- **Typical errors:** missing auxiliary; participle agreeing with the wrong gender; -*o* from -*l* surprises everyone.
- **Teach and test:** ten frequent participles in chunks; learners mark their own gender once in settings; mastery = correct participle gender in self-description.


#### `future-cu` · A1 · grammar
- **Form:** *ću, ćeš, će, ćemo, ćete, će* + infinitive; verb-first order written *radit ću* (infinitive without -*i*), never one word.
- **Meaning and use:** the everyday future of both aspects.
- **Typical errors:** writing one word (Serbian convention); clause-initial *ću*; *htjeti* full form used for the plain future.
- **Teach and test:** both orders (pronoun first, verb first); spelling test on the separated form; neighbour-drift check catches one-word futures.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `imperative-basic` · A1 · grammar
- **Form:** -*i*/-*ite*, -*j*/-*jte*; *izvoli*/*izvolite*.
- **Meaning and use:** instructions and offers; *izvolite* when handing over or inviting to speak.
- **Typical errors:** confusing *izvolite* with please (*molim*); wrong stem from infinitive.
- **Teach and test:** classroom and café commands; *izvolite* vs *molim* contrast items.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `conjunctions-i-a-ali` · A1 · grammar
- **Form:** *i*, *a*, *ali*, *ili*.
- **Meaning and use:** *a* marks mild contrast or topic shift; *ali* a real adversative.
- **Typical errors:** *a* read as "and" always (es *y*); using *ali* for topic shifts.
- **Teach and test:** choose-the-connector items with pairs of clauses described in English; mastery = *a*/*ali* distinction in short texts.


#### `everyday-vocab` · A1 · vocabulary
- **Scope and size:** the top spoken lemmas outside the themed sets, ~400 lemmas, rank band 1–1,000 (§4).
- **Each entry carries:** lemma, gender (nouns), aspect partner (verbs), genitive singular for nouns with stem changes, stress syllable, audio.
- **Teach and test:** spaced recall; listening recognition in feed clips; mastery = recall of form and gender.


#### `numbers-time` · A1 · vocabulary
- **Scope and size:** 0–1,000, euro and cent, 24-hour clock, *sat*/*sata*/*sati* after numerals, *pola* + the next hour (the *pola osam* type = 7:30, a trap for en, es, pt-BR, fr), phone numbers read in the groups they are written in [I]; ~60 lemmas.
- **Each entry carries:** numeral, its case requirement label (1 / 2–4 / 5+), stress.
- **Teach and test:** dictation of prices and times; mastery = 90% on spoken numbers in context.
- **Rank band:** drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (§4.5); items outside the band are pinned by hand and flagged.


#### `numbers-and-noun-forms` · A1 · vocabulary
- **Scope:** *jedan*/*jedna*/*jedno*; the 2–4 form (old dual, genitive-singular-like); genitive plural after 5+.
- **Meaning and use:** prices and ages in chunks (two euros, five euros) before the A2 rule.
- **Typical errors:** plural nominative after all numbers (every group).
- **Teach and test:** price chunks; three-column sorting; full rule in `numerals-and-case`.
- **Size:** ~15 pinned forms (numerals 1–5 and their noun forms) *(judgement)*.
- **Rank band:** drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `family-vocab` · A1 · vocabulary
- **Scope and size:** nuclear family, partners, ~25 lemmas; vocatives *mama*, *tata*, *bako*, *djede* as labels.
- **Each entry carries:** gender, vocative form, irregular plural (*djeca*, *braća*).
- **Teach and test:** family-tree tasks; finer terms in `kinship-terms` (B1).
- **Rank band:** drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `food-drink-vocab` · A1 · vocabulary
- **Scope and size:** ~80 lemmas from menus and shops, coastal and continental dishes.
- **Each entry carries:** gender, mass/count flag (drives genitive singular vs plural after quantities).
- **Teach and test:** menu reading; café roleplay; mass/count checked through `quantifiers-and-genitive`.
- **Rank band:** drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `home-vocab` · A1 · vocabulary
- **Scope and size:** rooms, furniture, objects, ~50 lemmas, with *u*/*na* choice per noun.
- **Each entry carries:** gender, *u*/*na* choice for rooms and places, plural-only flag; rank band 1–2,000.
- **Teach and test:** picture labelling; "where is" with locative.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `colors-vocab` · A1 · vocabulary
- **Scope and size:** ~12 colour adjectives, agreeing forms.
- **Each entry carries:** masculine, feminine, neuter forms; band 1–1,000 for the basic eight colours.
- **Teach and test:** agreement with nouns of three genders; *plav* vs *modar* both shown (regional preference noted) [I].
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `body-vocab` · A1 · vocabulary
- **Scope and size:** ~35 lemmas; irregular plurals *oči*, *uši*, *ruke* (with old dual-like forms).
- **Each entry carries:** gender, irregular plural, dative pain frame link (`health-vocab`); band 1–2,000.
- **Teach and test:** labelling; health dialogues at A2 reuse them.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `clothing-vocab` · A1 · vocabulary
- **Scope and size:** ~30 lemmas; plural-only nouns (*hlače*, *naočale*) flagged.
- **Each entry carries:** gender, plural-only flag, the verb pair for putting on and taking off; band 1–2,000.
- **Teach and test:** shop roleplay with sizes; plural-only agreement tested.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `weather-vocab` · A1 · vocabulary
- **Scope and size:** ~30 lemmas; impersonal weather frames; *bura* and *jugo* as culture items.
- **Each entry carries:** impersonal frame label (neuter *je* + adjective / verb), regional tag for wind names; band 1–2,000.
- **Teach and test:** forecast listening; mastery = describe today's weather in three clauses.


#### `places-town-vocab` · A1 · vocabulary
- **Scope and size:** ~45 lemmas as on signs (*ljekarna*, *pošta*, *kolodvor*), each with *u*/*na*.
- **Each entry carries:** gender, *u*/*na* choice, locative form, sign spelling; band 1–1,000.
- **Teach and test:** sign reading; directions tasks.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `directions-vocab` · A1 · vocabulary
- **Scope and size:** ~20 items: *lijevo*, *desno*, *ravno*, position adverbs.
- **Each entry carries:** adverb vs preposition flag and the case a preposition takes; band 1–1,000.
- **Teach and test:** route listening; map tasks.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `jobs-vocab` · A1 · vocabulary
- **Scope and size:** ~40 job titles with feminine pairs (-*ica*, -*ka*).
- **Each entry carries:** masculine and feminine forms, the place of work with *u*/*na*; band 1–2,000.
- **Teach and test:** self-description; feminine forms required when the learner is female *(judgement)*.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `days-months-seasons` · A1 · vocabulary
- **Scope and size:** 7 days, 12 Croatian month names (*siječanj*, *veljača* …), 4 seasons; lower-case.
- **Each entry carries:** genitive form for dates (*siječnja*).
- **Teach and test:** dates in writing with ordinal full stop; Latin month names (neighbour standards) recognised only.
- **Size:** ~30 lemmas *(judgement)*.
- **Rank band:** drawn first from the A1 band, ranks 1–1,000 (plus pinned hand lists) (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `common-adjectives` · A1 · vocabulary
- **Scope and size:** ~80 most frequent adjectives (rank band from §4), each with three gender forms and comparative.
- **Each entry carries:** short and long masculine forms (recognition), comparative, opposite; band 1–1,000.
- **Teach and test:** opposites pairs; agreement in description tasks.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `common-verbs` · A1 · vocabulary
- **Scope and size:** ~120 most frequent verbs; each card: infinitive, 1sg and 3pl present, l-participle, aspect partner.
- **Each entry carries:** stress syllable, government (case of the object), audio for 1sg and l-participle; band 1–1,000.
- **Teach and test:** conjugation recall; frequency-ordered.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `letters-and-diacritics` · A1 · pronunciation
- **Contrast:** 30 letters; *č ć dž đ š ž*, digraphs *lj nj dž* as single letters.
- **Scoring:** transcript-only today (did ASR return the right letters?); phoneme scoring later.
- **Families:** sibilant vs hushing pairs (*s*/*š*, *z*/*ž*, *c*/*č*); *l*/*lj*, *n*/*nj*.
- **Teach and test:** letter-sound audio grid; dictation of single words.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `one-letter-one-sound` · A1 · pronunciation
- **Contrast:** spelling = sound, including written assimilation.
- **Scoring:** reading-aloud transcripts compared to the target word.
- **Teach and test:** read unseen words aloud from day one; mastery = ASR transcript matches 90% of target words.


#### `c-and-c-pairs` · A1 · pronunciation
- **Contrast:** *č*/*ć* and *dž*/*đ* (retroflex-like vs alveolo-palatal) [I].
- **Scoring:** never scored in speech; spelling tested.
- **Families:** minimal-pair family of the type -*ći* infinitive vs -*či* stems, described by label only.
- **Teach and test:** listening discrimination with standard voices; typing tasks.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `syllabic-r` · A1 · pronunciation
- **Contrast:** *r* as syllable nucleus between consonants.
- **Scoring:** transcript check; later phoneme scoring flags inserted schwa-like vowels.
- **Typical errors:** en, fr, es, pt-BR insert a vowel; zh-Hans uses a retroflex approximant.
- **Teach and test:** short words with syllabic *r*; clap syllables.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `vowels-and-length` · A1 · pronunciation
- **Contrast:** five vowels, short and long, length unwritten.
- **Scoring:** not scored at A1; length listening at A2.
- **Typical errors:** en diphthongises *e*, *o*; pt-BR reduces and nasalises.
- **Teach and test:** vowel audio; mimicry with feedback only.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `ije-je-spelling` · A1 · pronunciation
- **Contrast:** *ije* (long; one syllable is the orthoepic norm, two syllables are widespread, especially in the south: feedback only, never scored) vs *je* (short). The alternation of the two inside one word's forms is taught in `sound-changes-in-endings` (A2).
- **Scoring:** transcript-only; ASR usually returns the standard spelling regardless.
- **Typical errors:** reading *ije* as two full syllables (en, es); writing *je* for *ije* and vice versa.
- **Teach and test:** spelling pairs by label (long reflex vs short reflex); ekavian and ikavian forms recognised later.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `stress-placement` · A1 · pronunciation
- **Contrast:** free stress, never on the last syllable of polysyllables in the standard.
- **Scoring:** stress position on known words (with care, MMS-based later).
- **Reading aid (S3):** at A1–A2 new words carry a neutral stress mark (bold or underline) and a macron on long vowels, faded at B1; the four dictionary accent diacritics, which encode pitch accent, appear only from `pitch-accent-recognition` (B1) *(judgement)*.
- **Distribution:** falling accents only on the first syllable or a one-syllable word; rising accents never on the last syllable; hence "never final" [I].
- **Typical errors:** fr final stress; es and pt-BR penultimate habit.
- **Teach and test:** stress shown with each new word; mimicry.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `high-frequency-spoken-forms` · A1 · pronunciation
- **Contrast:** standard vs spoken short forms (*jel*, *oćeš*, *oću*, *di*, *ko*, *fala*, *ajde*, dropped *h*).
- **Scoring:** accepted in speech and in chat-style and Talk/Text scene answers; in formal-writing tasks corrected, with the standard form shown (the one grading rule, also in `informal-messages` and map frequency-first rule 4).
- **Teach and test:** listening first; learner sees both forms on the word card; recognition test in clips.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names (*a, be, ce, če, će* …) and the symbols of an email address (the @ sign commonly called *et* [I]).
- **Scoring:** transcript of spelled names.
- **Teach and test:** spell your name and email; dictation.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `question-intonation` · A1 · pronunciation
- **Contrast:** rising final melody for intonation-only yes/no questions.
- **Scoring:** feedback only (never scored).
- **Teach and test:** listen-and-choose statement vs question.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `typing-croatian-letters` · A1 · pronunciation
- **Form:** *č ć đ š ž* via long-press (iOS) or the Croatian keyboard layout; *dž*, *lj*, *nj* typed as two letters.
- **Meaning and use:** graded answers need diacritics; the app's key row helps.
- **Typical errors:** typing *dj* for *đ* (accepted with a note only where the target word has *đ*; *dj* is a correct sequence in *gdje*, *djeca*, *djevojka*, *vidjeti*), *c* for *č*/*ć*; using the single-codepoint ligatures (normalised).
- **Teach and test:** onboarding exercise with the key row; mastery = diacritics present in 95% of typed answers by end of A1.


#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting, class, online profile.
- **Frame by label:** name frame with *zvati se*, origin with *iz* + genitive, residence with *u* + locative, age with *imati* + years, languages with *govoriti*.
- **Register boundary:** *ti* among peers, *Vi* with strangers and officials.
- **Teach and test:** model dialogue by label, then roleplay. The case slots (*iz* + genitive, *u* + locative, *imati* + years) are taught here as fixed chunks; the prerequisites `locative-place`, `genitive-in-chunks`, `imati-and-nema` and `numbers-time` come first; mastery = six facts given with the chunk forms, graded on meaning first and on the chunk ending second.


#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** small talk about food, music, sport.
- **Frame by label:** *volim* + accusative/infinitive; *sviđa mi se*; agreement with *i ja* / *ni ja*.
- **Teach and test:** opinion polls in the app; mastery = both frames correct.


#### `everyday-transactions` · A1 · phrasing
- **Situation:** café, bakery, market, kiosk.
- **Frame by label:** request with *molim* / *molim vas*; offer with *izvolite*; *može* as yes; asking the price with *koliko*; *račun*.
- **Register boundary:** *Vi* to staff; *ti* among young people in cafés is common [I].
- **Teach and test:** roleplay with an agent; mastery = complete order and payment.


#### `simple-online-posts` · A1 · phrasing
- **Situation:** short post, reaction, web form (*ime*, *prezime*, *OIB*).
- **Frame by label:** perfect-tense one-liners; emoji conventions.
- **Teach and test:** write a three-line post; fill a form.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price or place from a sign or announcement.
- **Frame by label:** bare facts with numbers and locatives.
- **Teach and test:** mediation item: read a sign (described), tell a friend in Croatian or the native language.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `greetings-politeness` · A1 · register
- **Situation:** greetings by time of day (*dobro jutro*, *dobar dan*, *dobra večer*, *laku noć*), *bok*, *ćao*, *hvala*, *oprosti*/*oprostite*.
- **Register boundary:** *bok* and *ćao* informal; *dobar dan* in shops and with strangers; *doviđenja* on leaving.
- **Teach and test:** situation-match items; agent roleplay.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `ti-and-vi` · A1 · register
- **Form:** *Vi* + 2pl verb; l-participle plural (masculine plural for a man or woman in polite address, with some speakers using singular-gender agreement) [I].
- **Meaning and use:** strangers, elders, officials, service; capital *V* in writing to one person.
- **Typical errors:** en lacks T/V; fr and es transfer the idea; switching mid-conversation.
- **Teach and test:** choose *ti*/*Vi* by situation; agreement check in polite past forms.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


### A2

#### `perfekt-full` · A2 · grammar
- **Form:** all l-participle types (-*ao* from -*al*, -*io*, -*ekao*, -*šao* from *ići*); questions *jesi li* + participle; negative *nisam* + participle.
- **Meaning and use:** the general past; aspect chosen by meaning.
- **Typical errors:** auxiliary dropped in questions; *bio sam* vs *sam bio* order with clitic rules.
- **Teach and test:** paradigm by type; narration of yesterday; mastery = 85% correct auxiliary placement in questions and negatives.


#### `verbal-aspect-pairs` · A2 · grammar
- **Form:** pairs by prefix (*pisati*/*napisati*), by suffix or stem change (*kupovati*/*kupiti*, *uzimati*/*uzeti*), suppletive (the *govoriti*/*reći* type).
- **Meaning and use:** perfective = one completed whole; imperfective = process, habit, repetition, general fact.
- **Typical errors:** en maps aspect to progressive; es and pt-BR to preterite/imperfect; zh-Hans to *le*.
- **Teach and test:** pairs learnt together on cards; choose-the-aspect with context described in English; mastery = 80% in timeline items.


#### `aspect-in-tenses` · A2 · grammar
- **Form:** perfective present after *da*, *ako*, *kad*, *čim*; both aspects in perfect and future.
- **Meaning and use:** perfective present is not a real present.
- **Typical errors:** perfective present used for "now".
- **Teach and test:** contrast items; error-spotting.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `genitive-case` · A2 · grammar
- **Form:** singular -*a*/-*e*; plural -*a* (long, with mobile *a* in many masculines), -*i*, -*iju*, -*ova*; partitive.
- **Meaning and use:** quantity, possession, after many prepositions, negation of existence.
- **Typical errors:** genitive plural shapes; partitive vs accusative choice (some vs the).
- **Teach and test:** paradigm tables by type; partitive contrast items; mastery = correct genitive after numerals 5+.


#### `dative-case` · A2 · grammar
- **Form:** -*u* masculine/neuter, -*i* feminine (with sibilarisation); plural -*ima*/-*ama*; *k(a)*, *prema*.
- **Meaning and use:** recipient, beneficiary, direction towards people.
- **Typical errors:** en uses *za* + accusative for "for/to"; feminine -*ci*/-*zi*/-*si* changes missed (the rule card of `sound-changes-in-endings`, now a prerequisite, is shown with the first dative forms).
- **Teach and test:** give/tell/write frames; mastery = dative recipients in a message.


#### `dative-experiencer` · A2 · grammar
- **Form:** dative clitic + impersonal predicate (the types *hladno mi je*, *žao mi je*, *dosadno mi je*); the possessive dative: a dative clitic (*mi*, *ti*, *mu*) marking the owner of a body part, relative or thing, very frequent in speech [I].
- **Meaning and use:** feelings and states with the experiencer in the dative.
- **Typical errors:** nominative experiencer from en, fr; es and pt-BR *me gusta* intuition helps.
- **Teach and test:** feelings frames; mastery = experiencer form in health and feelings dialogues.


#### `locative-instrumental-full` · A2 · grammar
- **Form:** singular and plural; *o* + locative (about); shared plural -*ima*/-*ama* for D, L, I.
- **Meaning and use:** location, topic, instrument, company.
- **Typical errors:** *o* + accusative; plural endings guessed.
- **Teach and test:** "talk about" frames; DLI plural syncretism shown as one cell.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `pronoun-case-forms` · A2 · grammar
- **Form:** full vs clitic pairs (*mene*/*me*, *meni*/*mi*, *njega*/*ga*, *njemu*/*mu*, *nju*/*je*/*ju*); full after prepositions; *ju* is required before the auxiliary *je* (the *ju je* type), met at once with the perfekt [I].
- **Meaning and use:** clitic by default; full for emphasis, contrast, after prepositions, at clause start.
- **Typical errors:** clitic after a preposition; full form everywhere (en).
- **Teach and test:** emphasis contrast items; tile placement.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `plurals-and-cases` · A2 · grammar
- **Form:** nominative/accusative plural; -*ovi*/-*evi* insertion for short masculines; irregulars *ljudi*, *djeca*, *braća*.
- **Meaning and use:** collective nouns *djeca*, *braća* take singular feminine adjective agreement but plural verbs [I].
- **Typical errors:** -*ovi* insertion missed or over-applied; agreement with *djeca*.
- **Teach and test:** plural recall; agreement check with irregulars.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `adjective-declension` · A2 · grammar
- **Form:** -*og(a)*, -*om(u)*, -*im(a)* etc.; short and long variants.
- **Meaning and use:** agreement in every case; long variants more formal or rhythmic.
- **Typical errors:** endings of the noun copied to the adjective (feminine -*e* vs -*oj*).
- **Teach and test:** table fill; agreement in noun phrases inside sentences described by label.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `comparative-superlative` · A2 · grammar
- **Form:** -*iji*, -*ji* (with jotation), -*ši*; irregular *bolji*, *gori*, *veći*, *manji*; *naj-*; *od* + genitive or *nego*; equality *kao*, *isto kao*, *jednako*, *toliko … koliko* (re-described today).
- **Meaning and use:** comparison of adjectives and adverbs (*bolje*, *više*).
- **Typical errors:** jotation forms (*mlađi*, *skuplji*) guessed; *od* followed by nominative.
- **Teach and test:** comparison tasks; mastery = correct jotated comparatives for 20 frequent adjectives.


#### `numerals-and-case` · A2 · grammar
- **Form:** 1 agrees; 2–4 + "paucal" form (genitive-singular-like noun, adjective -*a*/-*e*); 5+ + genitive plural; compounds follow the last digit; verb agreement neuter singular after 5+ [I].
- **Meaning and use:** every price, age and count.
- **Typical errors:** plural after 2–4; teens treated like 2–4.
- **Teach and test:** price and age generation; mastery = 90% on mixed numerals.


#### `future-ii-in-clauses` · A2 · grammar
- **Form:** *budem*, *budeš* … + l-participle; or perfective present.
- **Meaning and use:** future in *ako*/*kad*/*čim* clauses; *ću* future not used there.
- **Typical errors:** *ću* in the conditional clause (en "will" transfer is rare, es subjunctive transfer common).
- **Teach and test:** if/when frames; recognition of both forms; production of perfective present accepted.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `conditional-polite` · A2 · grammar
- **Form:** *bih, bi, bi, bismo, biste, bi* + l-participle.
- **Meaning and use:** polite wishes and requests.
- **Typical errors:** *bi* for every person (colloquial, accepted in speech) [I]; clitic placement.
- **Teach and test:** café and request frames; written forms graded for person.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `relative-koji` · A2 · grammar
- **Form:** *koji*/*koja*/*koje* agreeing in gender and number; invariable *što*.
- **Meaning and use:** restrictive relatives (narrowing the noun) take no comma; non-restrictive relatives (adding information) are set off by commas [V: pravopis.hr §8.7, read 9 Dec 2026]. *što* is the standard relative after *sve*, *ono*, *nešto* and after a whole clause, and is also frequent in speech after nouns [I].
- **Typical errors:** *što* after a noun in formal writing where *koji* is expected; *koji* after *sve*/*nešto* where *što* is standard; commas around every relative clause (en, de-style habits); agreement with the antecedent missed.
- **Teach and test:** joining two clauses described by label; nominative and accusative relatives.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `subordinators` · A2 · grammar
- **Form:** *da*, *jer*, *kad*, *ako*, *dok*, *iako* (B2 detail).
- **Meaning and use:** clause linking with clitic second in each clause.
- **Typical errors:** clitic placed after the verb rather than after the subordinator.
- **Teach and test:** combining tasks; clitic placement checks.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `reflexive-svoj` · A2 · grammar
- **Form:** *svoj*, *svoja*, *svoje*.
- **Meaning and use:** possession by the clause subject, all persons.
- **Typical errors:** *njegov* for own (en, fr, es); *svoj* with first person over-corrected to *moj* (both accepted for 1st/2nd person in speech) [I].
- **Teach and test:** ambiguity items (his own vs someone else's); mastery = third-person *svoj* correct.


#### `imperative-full` · A2 · grammar
- **Form:** 1pl -*mo*/-*jmo*; *nemoj*/*nemojte* + infinitive.
- **Meaning and use:** suggestions; prohibitions (the negative imperative of perfective verbs is avoided).
- **Typical errors:** *ne* + perfective imperative.
- **Teach and test:** suggestion and warning frames.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `time-expressions` · A2 · grammar
- **Form:** *prije* + genitive, *nakon* + genitive, *za* + accusative, *od … do*, *u* + accusative with days, *kroz*; frequency adverbs (*uvijek*, *često*, *ponekad*, *nikad*).
- **Meaning and use:** ago vs in vs for; frequency.
- **Typical errors:** *prije* vs *za* confusion; days without *u*.
- **Teach and test:** timeline items; diary tasks.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `prefixed-motion-verbs` · A2 · grammar
- **Form:** *doći*, *otići*, *ući*, *izaći*, *prijeći*, *proći* with presents -*đem*, and the spoken clipped infinitives (*ić*, *doć*) recognised.
- **Meaning and use:** direction by prefix; perfectives of *ići*.
- **Typical errors:** present stems (*dođem*) unknown; prefix meaning guessed.
- **Teach and test:** picture direction tasks; conjugation recall.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `reflexive-pronoun-sebe` · A2 · grammar
- **Form:** *sebe*, *sebi*, *sobom*; clitic *se*/*si* (*si* is the dative clitic of *sebi*, standard and more frequent in the north; accepted in writing [I]); reciprocal *jedan drugoga*.
- **Meaning and use:** reflexive for all persons; full form after prepositions and for emphasis.
- **Typical errors:** *mene*/*tebe* where *sebe* is needed; reciprocal expressed only with *se* (ambiguous) or calqued.
- **Teach and test:** preposition frames (for oneself, with oneself); recognition first, then production.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `zar-and-tag-questions` · A2 · grammar
- **Form:** *zar*; tags *zar ne*, *je li tako*, final *ne*; *nije li*.
- **Meaning and use:** surprise or negative expectation; seeking confirmation.
- **Typical errors:** *zar* read as a plain question word; tags over-used.
- **Teach and test:** listening for attitude; choose-the-tag items.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `quantifiers-and-genitive` · A2 · grammar
- **Form:** *puno*, *mnogo*, *malo*, *nekoliko*, *dosta*, *previše* + genitive; *svaki*; *sav*/*sva*/*sve*; *cijeli*.
- **Meaning and use:** genitive plural for countables, singular for mass nouns; verb neuter singular after quantifiers.
- **Typical errors:** nominative after quantifiers; plural verb.
- **Teach and test:** shopping quantity items; mass/count flags from `food-drink-vocab`.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `spatial-prepositions` · A2 · grammar
- **Form:** genitive prepositions (*ispred*, *iza*, *pored*, *blizu*, *iznad*, *ispod*, *oko*, *između*); two-way *za*, *pred*, *nad*, *pod*, *među* (instrumental = where, accusative = where to); posture and placement verbs by label (the *stajati*/*stati*/*staviti*, *sjediti*/*sjesti*, *ležati*/*leći* types): the state verb goes with where, the change verb with where to.
- **Meaning and use:** location and placement.
- **Typical errors:** one case for both static and directed uses; none of the six native groups has a case switch for where vs where to.
- **Teach and test:** picture tasks with static vs movement verbs, then posture-verb pairs; *između* drilled with the genitive (learners transfer the instrumental of *među*); mastery = 80% case choice.


#### `possessive-adjectives-ov-in` · A2 · grammar
- **Form:** -*ov*/-*ev* (after soft stems), -*in*; declined like adjectives.
- **Meaning and use:** single-person owner (names, family nouns); *od* + genitive as the colloquial alternative.
- **Typical errors:** genitive used for everything (correct in speech, less natural in writing); -*ov* on feminine owners.
- **Teach and test:** "whose" with names; mastery = correct -*ov*/-*in* on family and names.


#### `names-and-their-cases` · A2 · grammar
- **Form:** men's names and surnames decline; women's surnames in a consonant do not; foreign names take endings (hyphen use per Pravopis for some vowel-final foreign names [I]).
- **Meaning and use:** reading news, invitations, signatures.
- **Typical errors:** declining women's surnames; not recognising a declined name.
- **Teach and test:** recognition in headlines; production with friends' names.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `sound-changes-in-endings` · A2 · grammar
- **Form:** sibilarisation k/g/h → c/z/s before -*i* (feminine D/L, masculine plural); palatalisation k/g/h → č/ž/š (vocative, verbs); jotation in comparatives and some verbs; mobile *a*; final *l* → *o*; the jat alternation inside one word's forms: long *ije* → short *je* (the *vrijeme*/*vremena*, *dijete*/*djeca*, *lijep*/*ljepši* types), short jat after consonant + *r* written *re* (the *vremena* type; the root of *pogreška*/*pogrješka*), *l*/*n* + short jat → *lj*/*nj* by jotation [I; Pravopis].
- **Meaning and use:** explains "irregular" forms as regular rules; the spelling shows them.
- **Typical errors:** forms left unchanged (*ruki* for *ruci* type).
- **Teach and test:** rule cards with stem → form, each introduced with the case form that triggers it (co-taught with the dative, locative and plural, which now list this concept as a prerequisite); recognition first, production in high-frequency words; no rule names in the learner UI beyond plain labels *(judgement)*.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `capitals-and-punctuation` · A2 · grammar
- **Form:** lower-case days, months, nationality adjectives; capital only on the first word of many multi-word proper names; ordinal full stop; comma rules [V: pravopis.hr §8.7, read 9 Dec 2026]: no comma when a dependent clause (*da*, *ako*, *kad*, *jer*, restrictive *koji*) follows the main clause; a comma after a dependent clause that comes first; commas around non-restrictive relatives; a comma before adversative *a*, *ali*, *nego*, *no*, *već*.
- **Meaning and use:** writing for others.
- **Typical errors:** en capitalises days, months, languages; ordinal full stop omitted; a comma before every *da* or *koji* clause (transfer from German- or Russian-style comma habits).
- **Teach and test:** proofreading items; graded leniently in chat-style tasks, strictly in formal writing *(judgement)*.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `shopping-money-vocab` · A2 · vocabulary
- **Scope and size:** ~60 lemmas (quantities, sizes, payment, receipt, return).
- **Each entry carries:** gender; mass/count; case after quantity.
- **Teach and test:** shopping roleplay.
- **Rank band:** drawn first from the A2 band, ranks 1,001–2,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `travel-transport-vocab` · A2 · vocabulary
- **Scope and size:** ~70 lemmas (ferry, catamaran, bus station, accommodation, beach).
- **Each entry carries:** gender, *u*/*na* choice, instrumental of means of transport; band 1,000–2,000.
- **Teach and test:** timetable reading; booking dialogue.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `health-vocab` · A2 · vocabulary
- **Scope and size:** ~50 lemmas; pain frame with dative (*boli me*, labels only).
- **Each entry carries:** gender, dative-experiencer frame tag, pharmacy sign spelling; band 1,000–2,000.
- **Teach and test:** doctor and pharmacy roleplay.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `daily-routine-vocab` · A2 · vocabulary
- **Scope and size:** ~40 lemmas, mostly *se*-verbs with aspect pairs; the coffee break.
- **Each entry carries:** aspect partner, *se* flag, present stem; band 1–2,000.
- **Teach and test:** describe a typical day.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope and size:** ~50 lemmas (football, water polo, handball, tennis, going out).
- **Each entry carries:** gender, the verb it collocates with (play, go to, train); band 1,000–2,000.
- **Teach and test:** talk about weekends; sports clip comprehension.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `describing-people` · A2 · vocabulary
- **Scope and size:** ~50 adjectives and nouns for appearance and character.
- **Each entry carries:** three gender forms, comparative, register tag for informal descriptors; band 1,000–2,000.
- **Teach and test:** describe a person in a photo.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `feelings-vocab` · A2 · vocabulary
- **Scope and size:** ~35 emotion items with adjective and dative frames.
- **Each entry carries:** adjective vs dative-frame flag, noun of the emotion; band 1,000–2,000.
- **Teach and test:** feelings check-in tasks.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope and size:** ~60 lemmas (sea, island, lake, national parks, animals).
- **Each entry carries:** gender, *u*/*na* choice for places, irregular plurals; band 1,000–2,000.
- **Teach and test:** picture and clip tasks.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `croatian-standard-lexicon` · A2 · vocabulary
- **Scope and size:** ~60 high-frequency pairs where Croatian differs (bread, thousand, train, coffee, week, university, month names), Croatian form produced, neighbouring form recognised.
- **Meaning and use:** avoiding drift; respectful framing ("in Croatian we say").
- **Teach and test:** recognition of both; production of Croatian; never "wrong" labels [V-doc: map header].
- **Rank band:** drawn first from the A2 band, ranks 1,001–2,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `holidays-and-customs-vocab` · A2 · vocabulary
- **Scope and size:** ~40 items (Christmas, Easter, name day *imendan*, Advent, Sveti Nikola, carnival, local feast days), each with its greeting formula by label.
- **Meaning and use:** culture-bound; mostly Catholic calendar with secular celebrations [I].
- **Teach and test:** match greeting to occasion; cultural cards; sensitive-topic rules apply (no politics).
- **Rank band:** drawn first from the A2 band, ranks 1,001–2,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `frequent-words-a2` · A2 · vocabulary
- **Scope and size:** the lemmas of ranks 1,001–2,000 (§4.5) that no themed A2 set covers; ~500 lemmas (themed A2 sets add ~515; the exact number is fixed when the filtered list is lemmatised) *(judgement)*.
- **Each entry carries:** lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio.
- **Rank band:** 1,001–2,000, from the filtered FrequencyWords list checked against ParlaSpeech-HR (§4.1–4.2).
- **Teach and test:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `voicing-assimilation` · A2 · pronunciation
- **Contrast:** regressive voicing written in spelling (adjective type *sladak*/*slatka*).
- **Scoring:** transcript; phoneme scoring later.
- **Teach and test:** spelling-from-sound items; exceptions the spelling keeps (*d* before *s*/*š* in some words) flagged [I].
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `consonant-clusters` · A2 · pronunciation
- **Contrast:** initial clusters; mobile *a* breaking clusters in some forms.
- **Scoring:** transcript; inserted vowels flagged later.
- **Typical errors:** zh-Hans, es, pt-BR insert vowels.
- **Teach and test:** cluster audio drills.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `long-and-short-vowels-listening` · A2 · pronunciation
- **Contrast:** long vs short vowels in endings (genitive plural long -*a*).
- **Scoring:** listening only.
- **Teach and test:** case identification by ear in pairs described by label.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `everyday-connectors` · A2 · phrasing
- **Situation:** linking simple sentences.
- **Frame by label:** *i, ali, a, jer, pa, onda, poslije, zato*.
- **Teach and test:** story-joining items.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** coffee invitation (*na kavu* frame), accepting, declining, fixing time and place.
- **Frame by label:** *može*, *ajmo*, future and modal frames.
- **Register boundary:** informal with friends; *Vi* with colleagues as appropriate.
- **Teach and test:** agent roleplay.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `online-transactions` · A2 · phrasing
- **Situation:** booking, ordering, delivery tracking.
- **Frame by label:** web-form vocabulary; imperatives on websites (2pl).
- **Teach and test:** follow website instructions (described).
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** telling the main point of a short notice.
- **Frame by label:** *piše da*, *kažu da* (reporting frames by label).
- **Teach and test:** mediation items.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `group-task-language` · A2 · phrasing
- **Situation:** planning together.
- **Frame by label:** *što misliš*, suggestions with 1pl imperative.
- **Teach and test:** collaborative task with agents.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `everyday-particles` · A2 · phrasing
- **Situation:** conversation flow.
- **Frame by label:** *evo* (here it is / presenting), *eto* (there, resignation), *ajde* (come on, OK), *daj* (come on, give), *ma* (dismissive), *baš* (really, just), *pa* (well, so), *e* (attention).
- **Register boundary:** spoken and informal online.
- **Teach and test:** clip-based function identification; mastery = choose the particle's function in 8 of 10 clips.


#### `polite-requests` · A2 · register
- **Situation:** service and strangers.
- **Frame by label:** *molim*, *molim vas*, *biste li*, *mogu li dobiti*.
- **Register boundary:** imperative alone sounds abrupt to strangers.
- **Teach and test:** transform blunt requests to polite ones.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `informal-messages` · A2 · register
- **Situation:** chats and texts.
- **Frame by label:** diacritic-less writing (*c* for *č*/*ć*, *s* for *š*), abbreviations, emoji.
- **Register boundary:** recognised, not produced; learners keep diacritics. Spoken forms (*jel*, *di*) are accepted in chat-style answers (rule in `high-frequency-spoken-forms`).
- **Teach and test:** reading chat screenshots (described or generated without sentences in the notes).
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `titles-and-address` · A2 · register
- **Situation:** colleagues, doctors, teachers.
- **Frame by label:** vocatives *gospodine*, *gospođo*, *profesore*, *doktore*; first name + *Vi*.
- **Register boundary:** age and region shift the defaults.
- **Teach and test:** address choice items.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


### B1

#### `conditional-full` · B1 · grammar
- **Form:** *ako* + present/future II (real); *kad bi* / *da* + present / *ako bi* (unreal present) with *bih* in the main clause.
- **Meaning and use:** real vs unreal conditions.
- **Typical errors:** es and pt-BR look for a subjunctive; en "would" in both clauses.
- **Teach and test:** sort real/unreal; produce both.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `purpose-da-bi` · B1 · grammar
- **Form:** *da bi*, *kako bi* + l-participle (conditional); infinitive with same subject; *da* + present after wanting with subject change.
- **Meaning and use:** purpose and desired outcomes.
- **Typical errors:** *za* + infinitive (es *para*, fr *pour* calque).
- **Teach and test:** purpose frames; error-spotting.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `passive-participle` · B1 · grammar
- **Form:** -*n*, -*en*, -*jen*, -*t*; *biti* + participle.
- **Meaning and use:** states and passives in notices and news.
- **Typical errors:** participle agreement; jotation in -*jen*.
- **Teach and test:** sign reading (closed, built, sold).
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `se-passive-impersonal` · B1 · grammar
- **Form:** *se* + 3rd person verb.
- **Meaning and use:** impersonal "one/people" and passive meaning; most frequent passive in speech.
- **Typical errors:** es and fr learners transfer well; en over-uses *biti* passive.
- **Teach and test:** rules and notices; transform items.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `indirect-speech` · B1 · grammar
- **Form:** *da* (statements), *li* / *je li* (yes/no), question words (wh-); no tense backshift.
- **Meaning and use:** reporting speech and thought.
- **Typical errors:** en and fr backshift; *ako* for "whether" (en "if").
- **Teach and test:** report-what-they-said tasks.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `indefinite-negative-pronouns` · B1 · grammar
- **Form:** *ne-* (some-), *ni-* (no-), *i-* (any-), *sva-* (every-); preposition inside (*ni od koga* type).
- **Meaning and use:** with negative concord.
- **Typical errors:** preposition before the negative pronoun; *itko* vs *nitko* scope.
- **Teach and test:** paradigm by prefix; insertion items.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `aspect-in-narrative` · B1 · grammar
- **Form:** perfective for the sequence of events, imperfective for background and repetition.
- **Meaning and use:** storytelling.
- **Typical errors:** all imperfective (en) or all perfective (es preterite transfer).
- **Teach and test:** retell a story from pictures; aspect choice scored.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `prefixed-verbs-meaning` · B1 · grammar
- **Form:** *na-*, *po-*, *pre-*, *pri-*, *raz-*, *za-*, *od-*, *do-*, *iz-*, *u-*, *s(a)-*, *pro-*.
- **Meaning and use:** prefix adds meaning and (usually) perfectivity.
- **Typical errors:** prefix read as pure perfective marker.
- **Teach and test:** family cards around a root; meaning-guess tasks.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `verbal-nouns` · B1 · grammar
- **Form:** -*nje*, -*će* (neuter).
- **Meaning and use:** activities and processes; signs, instructions, news.
- **Typical errors:** using the infinitive where a noun is required (es, pt-BR).
- **Teach and test:** sign reading; nominalisation items.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `relative-koji-cases` · B1 · grammar
- **Form:** *koji* in all cases with prepositions; *kojeg(a)*; *čiji*.
- **Meaning and use:** written relative clauses.
- **Typical errors:** stranded prepositions (en); *što* + resumptive pronoun in writing.
- **Teach and test:** combining items with prepositions.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `word-order-and-emphasis` · B1 · grammar
- **Form:** topic–focus ordering; clitics stay second.
- **Meaning and use:** new information last; contrastive fronting.
- **Typical errors:** rigid SVO; clitic moved with the verb.
- **Teach and test:** choose the order that answers a given question.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `verb-government` · B1 · grammar
- **Form:** dative verbs (*pomoći*, *vjerovati*), genitive verbs (*bojati se*, *sjećati se*), instrumental verbs (*baviti se*), fixed prepositions (*čekati* + accusative).
- **Meaning and use:** valency learnt with the verb.
- **Typical errors:** calqued prepositions (en "wait for" → *za*).
- **Teach and test:** verb cards carry case; gap-fill.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `collective-numerals` · B1 · grammar
- **Form:** *dvoje*, *troje* (mixed or children) + genitive plural; *dvojica*, *trojica* (men) + genitive plural.
- **Meaning and use:** counting people in news and speech.
- **Typical errors:** using *dva* for mixed groups.
- **Teach and test:** news-headline recognition; production with family members.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `ordinals-and-dates` · B1 · grammar
- **Form:** ordinals as adjectives; date in genitive; full stop after figures.
- **Meaning and use:** dates, floors, centuries.
- **Typical errors:** missing full stop; nominative month in dates.
- **Teach and test:** writing dates; reading birthdays.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `aorist-recognition` · B1 · grammar
- **Form:** endings -*h*, -*Ø*, -*Ø*, -*smo*, -*ste*, -*še*.
- **Meaning and use:** narrative writing; spoken chunks for vividness. **Recognition only** (except chunks).
- **Typical errors:** aorist 2/3sg mistaken for the present.
- **Teach and test:** recognition in texts and songs.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `pluperfect-recognition` · B1 · grammar
- **Form:** perfect of *biti* + l-participle.
- **Meaning and use:** past before past in writing. **Recognition only.**
- **Typical errors:** none in recognition; production not required.
- **Teach and test:** timeline ordering in reading.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `secondary-imperfectives` · B1 · grammar
- **Form:** -*ava-*, -*iva-*, -*a-* derivation from prefixed perfectives (the *prepisati*/*prepisivati* and *prodati*/*prodavati* types); the unprefixed *dati*/*davati* pair is a primary pair, not a secondary imperfective.
- **Meaning and use:** each prefixed perfective has an imperfective partner.
- **Typical errors:** using the perfective for habits because the imperfective is unknown.
- **Teach and test:** derive-the-partner tasks; recognition in reading; mastery = produce the imperfective for 20 frequent prefixed verbs.


#### `neka-and-wishes` · B1 · grammar
- **Form:** *neka* + present; optative l-participle in fixed wishes (*živio*, *živjeli*).
- **Meaning and use:** let him / let them, permission, resignation; toasts and wishes.
- **Typical errors:** *neka* + infinitive; treating *živjeli* as a plain past.
- **Teach and test:** situation items (toast, letting someone do something); chunks only for the optative.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `trebati-and-epistemic-modals` · B1 · grammar
- **Form:** personal *trebam* + infinitive; impersonal *treba* + infinitive; *treba mi* + nominative noun; *mora da*, *sigurno*, *vjerojatno*, *valjda*, *možda*.
- **Meaning and use:** need and obligation; degrees of certainty. Reference works differ on the personal use of *trebati*; both accepted *(judgement)*.
- **Typical errors:** *treba* + *da* + present (neighbour form) produced; certainty levels flattened.
- **Teach and test:** sort by certainty; transform need statements.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `work-and-study-vocab` · B1 · vocabulary
- **Scope and size:** ~120 lemmas (contracts, applications, education system terms).
- **Each entry carries:** gender, feminine job pair, collocations; band 2,000–3,000.
- **Teach and test:** CV and interview tasks.
- **Rank band:** drawn first from the B1 band, ranks 2,001–3,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `technology-internet-vocab` · B1 · vocabulary
- **Scope and size:** ~80 lemmas, Croatian terms beside English loans.
- **Each entry carries:** native term, loan term, which one is more frequent in speech [I]; band 2,000–3,000.
- **Teach and test:** app-settings reading; loan vs native term recognition.
- **Rank band:** drawn first from the B1 band, ranks 2,001–3,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `housing-vocab` · B1 · vocabulary
- **Scope and size:** ~70 lemmas (rent, utilities, shared building costs, repairs).
- **Each entry carries:** gender, collocations (pay, rent, repair); band 2,000–3,000.
- **Teach and test:** rental ad reading; complaint roleplay.
- **Rank band:** drawn first from the B1 band, ranks 2,001–3,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope and size:** ~70 lemmas (bank, OIB, insurance, appointments).
- **Each entry carries:** gender, form-label spelling, abbreviation (*OIB*, *HZZO* as labels); band 2,000–3,000.
- **Teach and test:** form filling; official letter gist.
- **Rank band:** drawn first from the B1 band, ranks 2,001–3,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `false-friends` · B1 · vocabulary
- **Scope and size:** ~20 per native language, keyed by native language.
- **Each entry carries:** the native-language look-alike, the real meaning, and the right Croatian word for the look-alike's meaning.
- **Teach and test:** contrast cards; recognition traps.
- **Rank band:** drawn first from the B1 band, ranks 2,001–3,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `everyday-slang-and-loans` · B1 · vocabulary
- **Scope and size:** ~80 recognition items: German loans (north), Italian/Venetian loans (coast), English loans, mild youth slang.
- **Meaning and use:** recognition only; regional tags on each item.
- **Teach and test:** clip-based recognition.
- **Rank band:** drawn first from the B1 band, ranks 2,001–3,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `kinship-terms` · B1 · vocabulary
- **Scope and size:** ~30 lemmas: *stric*/*ujak*/*tetak*, *strina*/*ujna*/*teta*, *svekar*, *svekrva*, *punac*, *punica*, *zet*, *snaha*, the standard affinal set *šurjak*, *djever*, *zaova*, *svastika*, *svak*, *jetrva*; *šogor* and *šogorica* tagged colloquial and widespread, for recognition; *kum*, *kuma*; with possessive adjectives (-*in*/-*ov*) [I].
- **Meaning and use:** side-specific terms; *kum* as a strong social tie; regional variants recognised.
- **Teach and test:** family-tree tasks; address terms in roleplay.
- **Rank band:** drawn first from the B1 band, ranks 2,001–3,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `frequent-words-b1` · B1 · vocabulary
- **Scope and size:** the lemmas of ranks 2,001–3,000 (§4.5) that no themed B1 set covers; ~550 lemmas (themed B1 sets add ~465; the exact number is fixed when the filtered list is lemmatised) *(judgement)*.
- **Each entry carries:** lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio.
- **Rank band:** 2,001–3,000, from the filtered FrequencyWords list checked against ParlaSpeech-HR (§4.1–4.2).
- **Teach and test:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `pitch-accent-recognition` · B1 · pronunciation
- **Contrast:** four accents (short/long, falling/rising) plus post-accent length; distribution: falling accents only on the first syllable or a one-syllable word, rising accents never on the last syllable [I].
- **Scoring:** never scored.
- **Reading aid:** the four dictionary accent marks are introduced here, not before (A1–A2 cards use a neutral stress mark and a macron for length) *(judgement)*.
- **Teach and test:** listening exposure with standard broadcast audio; awareness only.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `intonation-patterns` · B1 · pronunciation
- **Contrast:** statements, questions with/without *li*, lists, contrast.
- **Scoring:** feedback only.
- **Teach and test:** listen-and-label.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** dropped vowels, merged clitics, fast forms (*jel*, Zagreb *nemre*).
- **Scoring:** recognition (transcription tasks), not scored in production.
- **Teach and test:** dictation of fast clips.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `proclitic-stress-shift` · B1 · pronunciation
- **Contrast:** stress moving to a preposition or *ne* in careful standard speech.
- **Scoring:** never scored; recognition.
- **Teach and test:** listening to broadcast speech; awareness that speakers differ.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `spoken-fillers` · B1 · phrasing
- **Situation:** gaining time.
- **Frame by label:** *znači*, *kao*, *ono*, *mislim*, *ovaj*, *dakle*.
- **Register boundary:** spoken; some regional.
- **Teach and test:** clip identification; use in agent conversation.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `idioms` · B1 · phrasing
- **Situation:** everyday idioms.
- **Frame by label:** idioms stored as units with literal gloss and meaning, sourced from dictionaries, not invented.
- **Teach and test:** match idiom and meaning.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `sequencing-a-story` · B1 · phrasing
- **Frame by label:** *prvo*, *zatim*, *onda*, *nakon toga*, *na kraju*.
- **Situation:** telling what happened, in speech and writing, with aspect choice from `aspect-in-narrative`.
- **Teach and test:** retell with sequence markers.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `expressing-opinion` · B1 · phrasing
- **Frame by label:** *mislim da*, *po meni*, the verb *slagati se* and its negation (labels).
- **Situation:** discussions, reviews, comments; *mislim da* + clause with clitic second inside it.
- **Teach and test:** opinion tasks.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `cause-and-consequence` · B1 · phrasing
- **Frame by label:** *jer*, *zato što*, *budući da*, *pa*, *zato*.
- **Situation:** explaining reasons; *budući da* more formal, *jer* everyday.
- **Teach and test:** cause-effect joining.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `complaints-and-problems` · B1 · phrasing
- **Situation:** faulty goods, service problems.
- **Frame by label:** conditional of courtesy; *se*-passive for problems.
- **Register boundary:** *Vi*.
- **Teach and test:** complaint roleplay.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `hopes-plans-ambitions` · B1 · phrasing
- **Frame by label:** *nadam se da*, *volio*/*voljela bih*, *planiram*.
- **Situation:** future plans, wishes, interviews; gendered *volio*/*voljela* by speaker.
- **Teach and test:** talk about plans.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comments, replies, clarification.
- **Frame by label:** agreement and disagreement markers, *@* mentions, clarification questions.
- **Teach and test:** reply to a described post.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** summary of a clear text.
- **Frame by label:** *u tekstu piše da*, *ukratko* (labels), reporting verbs + *da*.
- **Teach and test:** three-sentence summaries graded for content.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `checking-understanding` · B1 · phrasing
- **Frame by label:** *molim?*, *kako?*, and a *li* question with the l-participle of *shvatiti* (label).
- **Situation:** conversations with natives speaking fast; asking without losing face.
- **Teach and test:** clarification requests in agent talk.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people.
- **Frame by label:** *kaže da*, *pita je li*.
- **Teach and test:** three-party mediation tasks.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `formal-register` · B1 · register
- **Frame by label:** *Poštovani* / *Poštovana*, *S poštovanjem*; *Vi* throughout; conditional of courtesy.
- **Register boundary:** emails to institutions.
- **Teach and test:** formal email writing.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `spoken-vs-standard` · B1 · register
- **Frame by label:** *šta*/*što*, *di*/*gdje*, *kaj* (Kajkavian), dropped *h*.
- **Register boundary:** fine in speech; written answers standard.
- **Teach and test:** classify forms as standard or colloquial.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `diminutives-and-endearments` · B1 · register
- **Form:** -*ić*, -*ica*, -*ko*, -*če* (labels).
- **Meaning and use:** smallness, affection, softening (diminutive of coffee as politeness [I]).
- **Teach and test:** recognition; production with family words.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


### B2

#### `adverbial-participles` · B2 · grammar
- **Form:** present -*ći* (from imperfectives, built on the 3pl present stem), past -*vši* / -*avši* (from perfectives); invariable.
- **Meaning and use:** simultaneous or prior action with the same subject; news, instructions and formal writing, rare in conversation.
- **Typical errors:** -*ći* participle confused with -*ći* infinitives (*ići*, *doći*); subject mismatch (dangling participle) from en.
- **Teach and test:** recognition in news first; unpack into a *dok* / *nakon što* clause; production only in formal writing tasks.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `past-conditional` · B2 · grammar
- **Form:** *bio*/*bila bih* + l-participle; condition *da sam* + l-participle; speech often uses the plain conditional for past meaning.
- **Meaning and use:** counterfactual past, regret, reproach.
- **Typical errors:** es and pt-BR look for a pluperfect subjunctive; double *bih* in both clauses.
- **Teach and test:** regret tasks from described situations; recognition of both the full and the plain form; full form required only in formal writing.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `concessive-clauses` · B2 · grammar
- **Form:** *iako*, *premda*, *makar* (+ present or conditional); *unatoč* / *usprkos* + dative (noun phrases).
- **Meaning and use:** concession in argument; *premda* more formal, *makar* also "even if".
- **Typical errors:** *unatoč* + genitive (seen in usage, the norm prefers dative) [I]; *ali* added after *iako* (calque).
- **Teach and test:** joining items; case after *unatoč*; register choice between *iako* and *premda*.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `definite-and-indefinite-adjectives` · B2 · grammar
- **Form:** short (*nov*) vs long (*novi*) masculine singular nominative/accusative inanimate; short-form declension recognised.
- **Meaning and use:** short = indefinite / predicative; long = definite, after demonstratives and possessives; speech mostly long.
- **Typical errors:** short forms used after *taj* (en has no cue); over-correction in speech.
- **Teach and test:** recognition in writing; formal-writing proofreading; never penalised in speech *(judgement)*.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `nominal-style-and-passive` · B2 · grammar
- **Form:** verbal nouns + genitive chains, passive participles, *se*-passive, *vršiti* + noun type constructions.
- **Meaning and use:** official, legal and news style; knowing how to unpack it into plain verbs.
- **Typical errors:** stacking genitives incorrectly; translating literally into the native language.
- **Teach and test:** paraphrase official notices (described) into everyday style and back; mastery = meaning-preserving paraphrase.


#### `clitic-cluster-order` · B2 · grammar
- **Form:** *li* > auxiliary (except *je*) > dative > accusative/genitive > *se* > *je*; *je* may drop after *se* (both occur; *se je* is common in Croatian, the dropped form more typical of the neighbouring standards) [I]; the accusative clitic *je* becomes *ju* before the auxiliary *je* (the *ju je* type) [I].
- **Meaning and use:** fixed regardless of speaker; errors are very noticeable.
- **Typical errors:** *je* placed first; dative after accusative (en, fr order transfer).
- **Teach and test:** tile ordering with three or four clitics; mastery = 90% correct clusters in writing.


#### `infinitive-vs-da-construction` · B2 · grammar
- **Form:** modal + infinitive (Croatian norm) vs modal + *da* + present (neighbour standards and some Croatian speech).
- **Meaning and use:** recognised in listening and accepted for meaning; Croatian form produced in writing.
- **Typical errors:** *da*-construction learnt from Serbian-language materials or media.
- **Teach and test:** tag clips by variety (never by "right/wrong"); written production graded towards the infinitive with a neutral note.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `standard-doublets` · B2 · grammar
- **Form:** two groups. True standard doublets: *njezin*/*njen*, -*oga*/-*og*, some jat-related pairs. Standard vs colloquial: *tko*/*ko*, *što*/*šta*, *je li*/*da li* (*ko* and *šta* are colloquial in Croatian and standard in the neighbouring standards) [I].
- **Meaning and use:** which form formal writing expects; all accepted in speech and in chat-style answers.
- **Typical errors:** colloquial forms in formal writing; over-formal forms in chat.
- **Teach and test:** proofreading for register; choose the formal form for a named reader.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `news-and-media-vocab` · B2 · vocabulary
- **Scope and size:** ~200 lemmas of news and headlines, rank band 3,000–5,000 (§4).
- **Each entry carries:** gender, aspect partner, register tag (headline style).
- **Teach and test:** headline gist; HRT clip comprehension.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `society-politics-vocab` · B2 · vocabulary
- **Scope and size:** ~150 lemmas (Sabor, government, counties, elections, institutions).
- **Each entry carries:** neutral gloss; no partisan examples (sensitive-topic rules).
- **Teach and test:** news reading and summary.
- **Rank band:** drawn first from the B2 band, ranks 3,001–5,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope and size:** ~150 lemmas (companies, markets, prices, tourism, employment).
- **Each entry carries:** collocation partners (verb–noun).
- **Teach and test:** business news gist; job-market texts.
- **Rank band:** drawn first from the B2 band, ranks 3,001–5,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `science-environment-vocab` · B2 · vocabulary
- **Scope and size:** ~150 lemmas (climate, energy, Adriatic protection, research).
- **Each entry carries:** international vs native term pair where both exist (`croatian-neologisms`).
- **Teach and test:** explainer video comprehension.
- **Rank band:** drawn first from the B2 band, ranks 3,001–5,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `arts-culture-vocab` · B2 · vocabulary
- **Scope and size:** ~150 lemmas (film, literature, music, theatre, reviews).
- **Each entry carries:** gender and evaluative collocations.
- **Teach and test:** write a short review; read a review.
- **Rank band:** drawn first from the B2 band, ranks 3,001–5,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `word-building` · B2 · vocabulary
- **Scope:** suffixes -*ost*, -*nje*, -*telj*, -*ač*, -*ica*, -*ski*, -*ni*, -*ov*; prefixes on nouns and verbs; word families.
- **Each entry carries:** root, family members, meaning of the affix.
- **Teach and test:** derive-the-word and guess-the-meaning items; mastery = 70% correct guesses on unseen derived words.
- **Size:** ~40 affixes, ~200 derived lemmas *(judgement)*.
- **Rank band:** drawn first from the B2 band, ranks 3,001–5,000 (§4.5); items outside the band are pinned by hand and flagged.


#### `regional-lexical-variation` · B2 · vocabulary
- **Scope and size:** ~100 recognition items tagged by region (Zagreb and north, Dalmatia, Istria and Kvarner, Slavonia).
- **Meaning and use:** recognition only; standard form produced.
- **Teach and test:** clip-based recognition with region tags; mastery = identify the standard equivalent.
- **Rank band:** drawn first from the B2 band, ranks 3,001–5,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `frequent-words-b2` · B2 · vocabulary
- **Scope and size:** the lemmas of ranks 3,001–5,000 (§4.5) that no themed B2 set covers; ~1,100 lemmas (themed B2 sets add ~900; the exact number is fixed when the filtered list is lemmatised) *(judgement)*.
- **Each entry carries:** lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio.
- **Rank band:** 3,001–5,000, from the filtered FrequencyWords list checked against ParlaSpeech-HR (§4.1–4.2).
- **Teach and test:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `pitch-accent-and-meaning` · B2 · pronunciation
- **Contrast:** forms distinguished only by accent or vowel length (families by label: for neuters the genitive singular vs the genitive plural, the *sela* type; for feminines in -*a* the nominative singular vs the genitive plural, the *žena* type; some noun–noun pairs) [I].
- **Scoring:** never scored; context listening only.
- **Teach and test:** pick the meaning from context in broadcast audio.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `reading-aloud-standard` · B2 · pronunciation
- **Contrast:** careful *ije* (one syllable is the orthoepic norm; two syllables are widespread), pronounced *h*, standard stress, no clipped forms.
- **Scoring:** transcript accuracy against the text; *ije* syllable count and prosody feedback only.
- **Teach and test:** read a news paragraph aloud; compare with a broadcast model.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `argument-connectors` · B2 · phrasing
- **Situation:** essays, presentations, discussions.
- **Frame by label:** *osim toga*, *međutim*, *dakle*, *na primjer*, *tako da*, *s jedne strane … s druge strane*.
- **Teach and test:** outline-to-paragraph tasks; connector choice items.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `concession-and-opposition` · B2 · phrasing
- **Situation:** weighing arguments.
- **Frame by label:** *iako*, *ipak*, *unatoč tome*, *s druge strane*.
- **Teach and test:** pros-and-cons writing; spoken rebuttal with an agent.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** meetings, study groups.
- **Frame by label:** inviting others (*misliti* with *Vi*, label), building on ideas, keeping the floor moving.
- **Teach and test:** agent group discussion; scored on turns that invite or build.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** careful claims.
- **Frame by label:** conditional, *valjda*, *možda*, *čini mi se*, *koliko znam*.
- **Teach and test:** soften-the-claim transformations.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `online-collaboration` · B2 · phrasing
- **Situation:** shared documents, group chats, forums.
- **Frame by label:** linking to others' points, clarifying misunderstandings, *Vi*/*ti* choice online.
- **Teach and test:** comment on a shared plan (described).
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `polite-disagreement` · B2 · phrasing
- **Situation:** work and social disagreement.
- **Frame by label:** acknowledge then contrast (*razumijem*, *ali* by label), conditional softeners.
- **Register boundary:** blunt disagreement among friends is common and not rude [I].
- **Teach and test:** disagreement roleplay graded for softening.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `reformulating` · B2 · phrasing
- **Situation:** not being understood.
- **Frame by label:** *odnosno*, *tj.*, *drugim riječima*, *mislim*.
- **Teach and test:** paraphrase tasks under time limits.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on a complex text in your field.
- **Frame by label:** reporting verbs (*tvrdi*, *navodi*, *ističe*) + *da*.
- **Teach and test:** mediation of an article into the native language or Croatian.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essays and talks.
- **Frame by label:** introduction, development, conclusion markers (*prvo*, *nadalje*, *zaključno*).
- **Teach and test:** structured opinion essay with a rubric.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `verb-noun-collocations` · B2 · phrasing
- **Scope:** collocations that differ from the learner's language (decide, pay attention, take part, make a mistake), keyed by native language.
- **Frame by label:** verb + noun pairs (*donijeti odluku* type).
- **Teach and test:** collocation matching; error-spotting of calques.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `professional-writing-register` · B2 · register
- **Situation:** emails, reports, formal letters.
- **Frame by label:** *Poštovani*, *S poštovanjem*, impersonal *se*, conditional of courtesy.
- **Register boundary:** no colloquial forms or particles.
- **Teach and test:** write a formal email; graded on register markers.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `media-register` · B2 · register
- **Situation:** news anchors vs talk shows, sport commentary and web portals.
- **Frame by label:** standard pronunciation and nominal style vs colloquial particles.
- **Teach and test:** register identification in clips.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


### C1

#### `literary-tenses-recognition` · C1 · grammar
- **Form:** imperfect (-*ah*/-*jah*, 3sg -*aše*/-*jaše*), full aorist paradigm.
- **Meaning and use:** literature, folk songs, older texts. **Recognition only.**
- **Typical errors:** reading imperfect as conditional or present.
- **Teach and test:** public-domain excerpts (e.g. *Priče iz davnine*, V-doc content sources) with tense identification.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `complex-sentence-architecture` · C1 · grammar
- **Form:** several subordinate and relative clauses; clitic second inside each clause.
- **Meaning and use:** essays, legal and academic texts.
- **Typical errors:** clitic drifts to the main clause; agreement lost across distance.
- **Teach and test:** sentence-combining; error-spotting in long sentences.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `colloquial-syntax` · C1 · grammar
- **Form:** verb drop, fronting, repetition, expressive reduplication, afterthoughts.
- **Meaning and use:** fast conversation; mostly recognition.
- **Typical errors:** misparsing fragments.
- **Teach and test:** clip comprehension with fast speech.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `participial-adjectives` · C1 · grammar
- **Form:** adjectives from present (-*ći* + adjective endings) and passive participles.
- **Meaning and use:** technical and formal writing.
- **Typical errors:** declension of participial adjectives left as invariable -*ći*.
- **Teach and test:** technical text reading; production in formal writing.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `academic-lexicon` · C1 · vocabulary
- **Scope and size:** ~300 lemmas (reporting verbs, abstract nouns, hedges), rank band 5,000–8,000 plus written-only items.
- **Each entry carries:** register tag, collocations.
- **Teach and test:** academic abstract reading; summary writing.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** sayings and references taken from dictionaries and public-domain sources, never invented, with usage notes.
- **Each entry carries:** literal gloss, meaning, when it is used.
- **Teach and test:** match proverb and situation.
- **Size:** ~80 items *(judgement)*.
- **Rank band:** drawn first from the C1 band, ranks 5,001–8,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonym sets differentiated by meaning, register and collocation.
- **Each entry carries:** register and collocation tags.
- **Teach and test:** choose-the-best-word items.
- **Size:** ~150 lemmas *(judgement)*.
- **Rank band:** drawn first from the C1 band, ranks 5,001–8,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `colloquial-lexicon` · C1 · vocabulary
- **Scope and size:** ~150 recognition items (Zagreb, Split, youth speech), rude items flagged.
- **Meaning and use:** recognition; rude items never produced by Okiri.
- **Teach and test:** clip recognition; strength rating.
- **Rank band:** drawn first from the C1 band, ranks 5,001–8,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `croatian-neologisms` · C1 · vocabulary
- **Scope:** native coinages beside international words; which readers expect which.
- **Each entry carries:** both forms, register and frequency note.
- **Teach and test:** register choice items.
- **Size:** ~60 pairs *(judgement)*.
- **Rank band:** drawn first from the C1 band, ranks 5,001–8,000 (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `frequent-words-c1` · C1 · vocabulary
- **Scope and size:** the lemmas of ranks 5,001–8,000 (§4.5) that no themed C1 set covers; ~2,500 lemmas (themed C1 sets add ~450; the exact number is fixed when the filtered list is lemmatised) *(judgement)*.
- **Each entry carries:** lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio.
- **Rank band:** 5,001–8,000, from the filtered FrequencyWords list checked against ParlaSpeech-HR (§4.1–4.2); from C1, `hr_full.txt` supplies the ranks.
- **Teach and test:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, insistence, politeness.
- **Scoring:** feedback only, never scored.
- **Teach and test:** identify attitude in clips; imitation with feedback.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `dialect-pronunciation` · C1 · pronunciation
- **Contrast:** Kajkavian, Čakavian and Dalmatian Štokavian features; ikavian reflexes; Slavonian and Istrian accents.
- **Scoring:** never scored.
- **Teach and test:** clip recognition with region tags.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** debates, persuasive talks.
- **Frame by label:** rebuttal markers, rhetorical questions with *zar*.
- **Teach and test:** debate with an agent; rubric for argument and register.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining a custom or allusion to an outsider.
- **Frame by label:** definitions and comparisons.
- **Teach and test:** explain a cultural card to a described listener.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural speech at speed.
- **Frame by label:** idioms from `idioms` used in context.
- **Teach and test:** follow idioms in fast clips; use two in free speech.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `irony-and-understatement` · C1 · phrasing
- **Situation:** comedy, banter, columns.
- **Frame by label:** intonation plus particles (*baš*, *ma*) for irony.
- **Teach and test:** detect irony in clips; explain it.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `steering-a-discussion` · C1 · phrasing
- **Situation:** chairing.
- **Frame by label:** open questions, summarising, weighing.
- **Teach and test:** lead an agent group task.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** anecdotes in conversation.
- **Frame by label:** aorist chunks for vividness, historical present.
- **Teach and test:** tell an anecdote; rubric for timing and tense effect.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** reports from several sources.
- **Frame by label:** reporting verbs, contrast markers.
- **Teach and test:** combine two articles into one account.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** ads, headlines, comedy.
- **Frame by label:** puns explained after the fact.
- **Teach and test:** explain a real headline pun (sourced, not invented).
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame by label:** referential pro-drop, demonstratives, connectors across paragraphs.
- **Teach and test:** paragraph linking in essays.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `register-switching` · C1 · register
- **Situation:** standard ↔ colloquial ↔ regional as the setting changes.
- **Register boundary:** what each listener expects.
- **Teach and test:** rewrite a message for a different listener.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `online-tone-and-register` · C1 · register
- **Situation:** comments, chats, posts.
- **Register boundary:** diacritic-less informal writing vs standard posts.
- **Teach and test:** adapt a comment's tone.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `strong-language-awareness` · C1 · register
- **Scope:** recognition of swearing, its strength and where it is acceptable.
- **Register boundary:** never produced by Okiri content.
- **Teach and test:** rate strength in described clips.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `literary-and-journalistic-register` · C1 · register
- **Situation:** literature, columns, long-form journalism.
- **Register boundary:** stylistic word order, nominal style.
- **Teach and test:** compare a column and a news piece.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `dialect-awareness` · C1 · register
- **Scope:** Kajkavian, Čakavian and Štokavian as equal parts of Croatian (Croatian Language Act 2024) [V-doc: map, ZHJ read 8 Dec 2026].
- **Register boundary:** respectful; dialect is not "bad Croatian".
- **Teach and test:** cultural cards; song and literature recognition.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `neighbouring-standards` · C1 · register
- **Scope:** understanding Bosnian, Montenegrin and Serbian speakers; ekavian forms; Cyrillic recognition.
- **Register boundary:** respectful, no ranking; each labelled with its own language.
- **Teach and test:** labelled clips with comprehension questions.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


### C2

#### `literary-and-archaic-forms` · C2 · grammar
- **Form:** older case endings, archaic word order and forms in classic literature and liturgy.
- **Meaning and use:** **Recognition only.**
- **Teach and test:** public-domain classics with glossing.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `stylistic-word-order` · C2 · grammar
- **Form:** marked orders and clitic placement for rhythm and emphasis.
- **Meaning and use:** literature, speeches, columns.
- **Teach and test:** analyse the effect of order in sourced texts.
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `orthography-and-norm-points` · C2 · grammar
- **Form:** *neću*/*ne ću*, *pogreška*/*pogrješka* (turns on the short-jat-after-consonant-plus-*r* rule of `sound-changes-in-endings`), some capitals.
- **Meaning and use:** choose consciously for a reader; both accepted in grading.
- **Teach and test:** choose for a named reader (school, newspaper, institution).
- **Mastery:** lessons: 8/10 recognition items (pick the form) and 4/5 recall items (type the form); feed: 3 graded clip items (pick the form heard or tap the ending) on 2 different days; productive use: one typed answer or Talk/Text scene target with the form correct, on 2 different days.


#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotation in word choice.
- **Each entry carries:** connotation tag.
- **Teach and test:** rate connotation; rewrite for a different effect.
- **Size:** ~150 lemmas *(judgement)*.
- **Rank band:** drawn first from the C2 band, ranks 8,001–12,000+ (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** rare, literary, archaic words, Kajkavian and Čakavian literary words; recognition.
- **Each entry carries:** source and period.
- **Teach and test:** literary reading.
- **Size:** ~400 lemmas *(judgement)*.
- **Rank band:** drawn first from the C2 band, ranks 8,001–12,000+ (§4.5); items outside the band are pinned by hand and flagged.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `frequent-words-c2` · C2 · vocabulary
- **Scope and size:** the lemmas of ranks 8,001–12,000+ (§4.5) that no themed C2 set covers; ~4,000 lemmas (themed C2 sets are small; the exact number is fixed when the filtered list is lemmatised) *(judgement)*.
- **Each entry carries:** lemma, gender (nouns), aspect partner (verbs), genitive singular where the stem changes, stress syllable, written-only flag, audio.
- **Rank band:** 8,001–12,000+, from the filtered FrequencyWords list checked against ParlaSpeech-HR (§4.1–4.2); from C1, `hr_full.txt` supplies the ranks.
- **Teach and test:** spaced recall in frequency order, inside the level's lessons; listening recognition in feed clips.
- **Mastery:** lessons: each lemma recalled (form, plus gender for nouns) and recognised by ear or in text; feed: graded taps on the lemma in clips (8/10); the concept counts as mastered when 80% of its lemmas are proven.


#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** contrastive emphasis and phrasing.
- **Scoring:** feedback only.
- **Teach and test:** contrastive emphasis tasks.
- **Mastery:** outside level-up (D8); lessons: 8/10 listen-and-choose items on the contrast; feed: 3 graded clip items; speaking is scored only where §3 says the contrast is scored.


#### `regional-accents` · C2 · pronunciation
- **Contrast:** any regional accent at speed (island, Zagorje speech).
- **Scoring:** never scored.
- **Teach and test:** comprehension of regional clips.
- **Recognition only.** **Mastery:** lessons: 7/10 comprehension or identification items; feed: 3 graded clip or text items (identify the form, its meaning or its variety) on 2 different days; no recall or productive use is required (needs the FE-21 exemption, §1).


#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusion to literature, songs, film.
- **Frame by label:** sourced allusions only.
- **Teach and test:** explain allusions in sourced texts.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `building-consensus` · C2 · phrasing
- **Situation:** complex group decisions.
- **Frame by label:** summarising, proposing compromise.
- **Teach and test:** guide an agent group to agreement.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysing slant and irony.
- **Frame by label:** analytical vocabulary.
- **Teach and test:** analyse a sourced article.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `fine-modification` · C2 · phrasing
- **Situation:** fine degree and certainty.
- **Frame by label:** degree adverbs, particles.
- **Teach and test:** nuance rewriting.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `genre-conventions` · C2 · phrasing
- **Situation:** reports, reviews, articles, official letters.
- **Frame by label:** genre templates by label.
- **Teach and test:** write in a named genre.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `managing-online-friction` · C2 · phrasing
- **Situation:** heated threads.
- **Frame by label:** de-escalation moves.
- **Teach and test:** de-escalate a described thread.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** difficulty mid-utterance.
- **Frame by label:** smooth restructuring.
- **Teach and test:** reformulate under time pressure.
- **Mastery:** lessons: 4/5 recognising the frame and its function, 4/5 producing it in a described situation; feed: 3 graded clip items (pick the frame or its function); productive use: one Talk/Text scene turn with the frame in the right register, on 2 different days.


#### `social-meaning-of-variation` · C2 · register
- **Situation:** what regional, urban and standard forms signal.
- **Register boundary:** respectful discussion only.
- **Teach and test:** discuss described speakers.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, diplomacy, law.
- **Register boundary:** formal, impersonal.
- **Teach and test:** read legal and institutional texts.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.


#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating across communities in the region and beyond.
- **Register boundary:** neutral, no ranking of languages.
- **Teach and test:** mediation tasks between described parties.
- **Mastery:** lessons: 8/10 register choices (which form fits this reader or listener); feed: 3 graded clip items (pick the register or address form heard); productive use: one Talk/Text scene turn or typed answer in the right register, on 2 different days.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I unless tagged]:
- **Vowels:** *a, e, i, o, u*, each short or long; length is distinctive and unwritten. Syllabic *r*
  acts as a vowel (`syllabic-r`). The jat reflex *ije* is one long syllable in standard speech
  (`ije-je-spelling`); ikavian and ekavian reflexes are regional or neighbour forms (recognition).
- **Consonants (25):** stops *p b t d k g*; affricates *c*, *č*, *dž*, *ć*, *đ*; fricatives *f*,
  *s z*, *š ž*, *h* (velar); nasals *m n nj*; laterals *l lj*; trill *r*; glide *j*; *v* is an
  approximant. *lj*, *nj*, *dž* are single phonemes written with two letters.
- **Prosody:** free stress, not on the final syllable of polysyllables in the standard; four pitch
  accents (short falling, short rising, long falling, long rising) and post-accent length in the
  described standard; many speakers, including much of Zagreb, have stress without tonal
  contrast. Distribution [I]: falling accents only on the first syllable or a one-syllable word,
  rising accents never on the last syllable, which is why stress is never final in the standard and
  why stress can move onto a proclitic (`proclitic-stress-shift`). Okiri teaches stress and length,
  treats tone as listening only (map judgement call 5).

**Hard contrasts by native language** [I]:
- **en:** pure unreduced vowels; trilled/tapped *r* and syllabic *r*; *lj*, *nj*; *h* as velar
  fricative; *ć*/*č* (and the learner should not worry about producing the difference).
- **es:** *š*, *ž*, *z* (voiced *s*), *dž*; vowel length; clusters at word start.
- **zh-Hans:** voicing contrasts (*b/p*, *d/t*, *g/k* are voiced/voiceless, not aspirated/unaspirated);
  consonant clusters; syllable-final consonants; stress is not lexical tone.
- **hi:** voicing maps well; *ć*/*đ* softer than Hindi affricates; avoid aspirating stops; *v*
  approximant fine.
- **pt-BR:** no vowel reduction or nasalisation; final *l* is a true *l* (and becomes *o* only where
  spelling shows it); *lj*/*nj* map to *lh*/*nh*.
- **fr:** stress not final; *r* trilled, not uvular; *h* pronounced; *lj* new.

**Connected speech:** regressive voicing assimilation (written), clitics phonologically attached to
the preceding word, stress shift onto prepositions and *ne* in careful speech
(`proclitic-stress-shift`), vowel elision and clitic merging in fast speech (`jel`, Zagreb *nemre*),
clipped infinitives (*ić*, *doć*) and dropped *h* in colloquial speech.

**Intonation:** falling statements; rising for intonation-only yes/no questions; *li* questions
need no rise; list and contrast contours (`intonation-patterns`); irony via contour plus particles.

**Script–sound mapping:** near one-to-one; the exceptions a reader meets are length and accent
(unwritten), the *ije*/*je* syllable count, and a few assimilations the spelling keeps unwritten
(Pravopis exceptions) [I].

**What ASR and TTS can do** [V-doc: `docs/languages/hr.md` §0, sources read 8 Dec 2026]:
- ASR: ElevenLabs Scribe lists Croatian in its best accuracy bucket; Deepgram Nova-3 has `hr`;
  Omnilingual `hrv_Latn` CER 2.4; MMS adapter `hrv`. ASR returns standard spelling, so length,
  accent and *č*/*ć* differences are invisible in transcripts.
- TTS: ElevenLabs models list Croatian with `hr-standard` and `hr-zagreb` voices; Azure has two
  `hr-HR` neural voices; MMS-TTS has no Croatian voice. TTS pitch accent quality is unverified [I];
  native-listener checks are not available, so two AI listening checks plus Azure/ElevenLabs
  cross-comparison stand in.
- Pronunciation assessment: Azure does not list `hr-HR`; Okiri uses MMS-based scoring (owner
  decision) [V-doc]. MMS-1b-all is CC BY-NC, so it is pre-commercial only; Omnilingual (Apache-2.0,
  `hrv_Latn`) is the commercial replacement [V-doc: `docs/languages/hr.md` §4 table and risks].

**What the pronunciation card must show:** the word in standard spelling; stress syllable (and,
at A1–A2, a neutral stress mark and a macron on long vowels, faded at B1; the four dictionary accent
diacritics only from B1 `pitch-accent-recognition`); long vowels marked on the card (not in
spelling); *ije* flagged as one syllable in the norm, with two syllables accepted; the spoken short form when one exists
(`high-frequency-spoken-forms`); audio from a standard voice; for *č*/*ć* words a note that the
difference is not scored. Scored automatically: *r* as vowel, *lj*/*nj*, *š*/*ž*, *h*, stress on
known words, inserted vowels in clusters. Feedback only: length, *ije* syllable count, intonation.
Never scored: *č*/*ć*, *dž*/*đ*, pitch accent, regional variants (map §4) [V-doc].

---

## §4 Frequency vocabulary plan

**Principle** (map §3, brief §2): real speech first; ranks are lemma ranks, held server-side.

### 4.1 Primary source: FrequencyWords Croatian (OpenSubtitles 2018), lemmatised by Okiri

- **What:** `content/2018/hr/hr_50k.txt` (and `hr_full.txt`) in the FrequencyWords repository,
  word forms with counts from the OPUS OpenSubtitles 2018 Croatian subtitles.
  https://github.com/hermitdave/FrequencyWords [V, 9 Dec 2026].
- **Licence, quoted at the source today:** README, section "License": "MIT License for code." and
  "CC-by-sa-4.0 for content." The repository `LICENSE` file is the MIT licence ("Copyright (c)
  2016 Hermit Dave … Permission is hereby granted, free of charge …"), covering the code
  [V, read 9 Dec 2026 at
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md and
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE].
- **Commercial use:** allowed (CC BY-SA 4.0 has no NonCommercial term) [V-doc:
  `vocabulary-frequency-plan.md` §1.2, licence text verified there].
- **Upstream caveat:** OPUS OpenSubtitles itself carries no formal licence; OPUS asks for citation
  of Lison & Tiedemann (2016) and a link to opensubtitles.org [V-doc: `vocabulary-frequency-plan.md`
  §1.1, inferred there]. Okiri uses counts, not subtitle text, which the French plan treated the
  same way *(judgement)*.
- **What I computed today from the downloaded `hr_50k.txt`** (SHA-256 prefix `725f57e0bd122f46`)
  [V computed]:
  - 50,000 forms, 202,438,751 tokens counted across them; the top 1,000 forms cover 72.1% and the
    top 5,000 forms 85.8% of those tokens;
  - 19 forms contain Cyrillic letters;
  - **neighbour contamination:** for marker pairs, the ekavian or neighbour-standard form makes up
    8.9–12.3% of the pair's tokens (*lepo*/*lijepo* 11.6%, *gde*/*gdje* 10.1%, *dete*/*dijete* 8.9%,
    *vreme*/*vrijeme* 10.1%, *mleko*/*mlijeko* 10.3%, *hiljada*/*tisuća* 12.3%, *hleb*/*kruh* 10.9%,
    *voz*/*vlak* 11.8%). Roughly a tenth of the counted text is therefore likely Serbian- or
    Bosnian-standard subtitles filed under Croatian, consistent with the map's warning (§3). The
    list must be filtered (4.4) and cannot be used raw.
  - Spoken forms are present at useful ranks (*jel* rank 780, *ajde* 1,266, *bok* 243), so the
    list supports `high-frequency-spoken-forms`.
- `hr_full.txt` failed for the author (GitHub HTTP 429); the resolver downloaded it later on 9 Dec
  2026 (https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hr/hr_full.txt,
  HTTP 200, 18,376,088 bytes, SHA-256 prefix `da16b6f9931902d0`) and counted it [V computed]:
  - 1,517,660 forms, 213,829,154 tokens; form coverage of all tokens: top 5,000 81.2%, top 8,000
    84.6%, top 12,000 87.3%, top 20,000 90.3%, top 50,000 94.7%;
  - count at rank 8,000 is 1,850, at 12,000 is 1,132, at 50,000 is 165; 106,834 forms occur at least
    50 times and 183,938 at least 20 times, so the C1–C2 bands (to rank 12,000+ in lemmas) sit well
    inside the countable range once forms are lemmatised;
  - 10,366 forms contain Cyrillic letters (dropped in 4.4 step 2);
  - the marker shares match the 50k file (*lepo*/*lijepo* 11.6%, *gde*/*gdje* 10.1%,
    *hiljada*/*tisuća* 12.3%, *hleb*/*kruh* 10.9%, *voz*/*vlak* 11.8%), so contamination is the same
    across the long tail.
  The lemma yield (how many lemmas the 12,000-lemma C2 band needs in forms) is computed only when
  CLASSLA runs (§5).
- **Why this one:** the only Croatian list found today with a declared content licence that is spoken-like (subtitle
  dialogue, matching the feed) and has volume. It is forms only, so Okiri lemmatises it.

### 4.2 Fallbacks and checks

| Source | Role | Licence (status today) |
|---|---|---|
| **ParlaSpeech-HR 2.0** (CLARIN.SI, hdl 11356/1914): word-aligned transcripts of 3,061 h of parliamentary speech | Spoken check on the ranking, not the leader (formal, political bias) | CC BY-SA 4.0 [V: landing page links the CC BY-SA 4.0 deed, 9 Dec 2026] |
| **Okiri clip-pool caption counts** | Long-term primary once ≥ 2M words [V-doc brief §2.1] | Okiri's own counts; transcript storage needs the terms review [V-doc] |
| **wordfreq** `hr` | Not used: its README says Bosnian, Croatian and Serbian "use the same underlying word list", so it cannot separate Croatian; data CC BY-SA 4.0; "unlikely to be updated again" | [V, README read 9 Dec 2026] |
| **Leipzig Corpora Collection** (hrv) | Possible CC BY written-register cross-check | **Not verified today** (anti-bot page); do not use until the terms page is read |
| **hrWaC / CLASSLA web corpora, Croatian Wikipedia** | Reading-difficulty profile only | Per corpus; Wikipedia CC BY-SA 4.0 [I / V-doc] |

### 4.3 Lemmatiser and its licence

- **CLASSLA** (the CLARIN.SI fork of Stanford Stanza), with standard and non-standard (Internet)
  Croatian models: README read today confirms Croatian standard and non-standard pipelines and
  `classla.download('hr', type='nonstandard')` [V]. **Code licence:** the repository `LICENSE` is
  the Apache License 2.0 ("Copyright 2019 The Board of Trustees of The Leland Stanford Junior
  University … Licensed under the Apache License, Version 2.0") [V,
  https://raw.githubusercontent.com/clarinsi/classla/master/LICENSE]. PyPI metadata for `classla`
  2.2.3 states no licence [V].
- **Model licence: not verified today** (CLARIN.SI repository returned HTTP 429). The models are
  trained on resources such as UD_Croatian-SET, whose `LICENSE.txt` reads "distributed under the
  Creative Commons Attribution-ShareAlike 4.0 International license (CC BY-SA 4.0)" [V]. Expect the
  models to be CC BY-SA 4.0 [I]. Running a model server-side to produce lemma counts does not share
  the model; the derived rank table is the shared artefact (4.6).
- Clitics (*sam*, *ću*, *mi*, *se*, *li*) count as their own lemmas; *neću*/*nisam*/*nemam* split
  into negation + lemma for ranking but kept as forms for teaching.

### 4.4 Normalisation

1. Unicode NFKC (folds the single-code-point *ǉ ǌ ǆ* into two letters) [V-doc brief §2.3]; lower-case.
2. Drop forms with Cyrillic letters (19 in the 50k file) [V computed].
3. **Neighbour filter on the source, not the list:** rebuild from OPUS per file where possible
   (note: this changes the licence basis, see 4.6), and drop files scoring ekavian or neighbour-marked (markers: *tko*/*ko*, *kruh*/*hleb*,
   *tisuća*/*hiljada*, *vlak*/*voz*, ijekavian vs ekavian, Croatian month names, *da li* ratio,
   one-word futures). If only the aggregated list is used, subtract ekavian forms and
   neighbour-only lemmas from a reviewed marker list, and flag the residual 10% contamination as a
   known bias *(judgement)*.
4. **Diacritic recovery only by lexicon look-up, never as a string rule.** A form with *dj* is mapped
   to *đ* only when a lexicon look-up shows the *dj* form is not a word and the *đ* form is (*dj* is a
   correct and frequent sequence: *gdje*, *djeca*, *djevojka*, *djed*, *vidjeti*); the same for *c* →
   *č*/*ć* and *s* → *š*. Diacritic-less duplicates (*sto* for *što*) are merged only where the
   look-up is unambiguous.
5. Spoken variants (*jel*, *di*, *oćeš*, *ko*) mapped to their standard lemma for ranking and kept as
   spoken-form annotations for `high-frequency-spoken-forms`.
6. No tone or length marks exist in the source; stress/length come from the dictionary side (card
   data), not the frequency list.

### 4.5 Rank bands per level (cumulative lemma targets from the map)

Themed vocabulary sets draw first from their level's band; the rest of each band belongs to the
level's frequency-band concept, so every rank up to the target has a concept that can collect
mastery evidence (resolver, 9 Dec 2026; reviewer B finding B3).

| Level | Cumulative lemmas | Rank band introduced | Concept carrying the untheme'd band | Themed sets (sum of ~N sizes) | Note |
|---|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | `everyday-vocab` | ~1,000 incl. `everyday-vocab` | Plus pinned hand lists (numbers, pronouns, clitics, particles, greetings) |
| A2 | ~2,000 | 1,001–2,000 | `frequent-words-a2` | ~515 | Themed sets fill gaps (holidays, transport) |
| B1 | ~3,000 | 2,001–3,000 | `frequent-words-b1` | ~465 | Admin, housing, work |
| B2 | ~5,000 | 3,001–5,000 | `frequent-words-b2` | ~900 | News and media; ParlaSpeech check most useful here |
| C1 | ~8,000+ | 5,001–8,000 | `frequent-words-c1` | ~450 | `hr_full.txt` counted today (4.1); written-only items flagged |
| C2 | ~12,000+ | 8,001–12,000+ | `frequent-words-c2` | small | Literary and regional items from curated lists, not frequency alone |

Themed-set sums are the author's ~N sizes as computed by reviewer B [V computed by the reviewer];
the band concepts' sizes are the remainder, fixed when the filtered list is lemmatised
*(judgement)*.

### 4.6 Share-alike consequence

Follows `vocabulary-frequency-plan.md` §1.2 [V-doc]: a rank used only server-side to order teaching
shares nothing and needs no release (attribution still given). If Okiri **ships** the derived
lemma–rank table in the app, that file (and only that file) is Adapted Material under CC BY-SA 4.0:
release it under CC BY-SA 4.0, credit FrequencyWords (Hermit Dave) and OPUS OpenSubtitles 2018
(Lison & Tiedemann 2016), say it was lemmatised, filtered and re-ranked, link the licence, and publish
the same file DRM-free at a public URL. ParlaSpeech-derived counts, if merged into the shipped
table, add the CLARIN.SI attribution under the same licence. Lesson content, glosses, the app and
user data are not derived from the list and need not be released; keep glosses in a separate file
keyed by lemma.

**Licence basis per build option** (reviewer B finding B4):
- **Option 1, the FrequencyWords aggregate list, neighbour forms subtracted:** licence declared by
  the compiler, CC BY-SA 4.0 for content [V]; attribution to FrequencyWords (Hermit Dave) and OPUS
  OpenSubtitles 2018 (Lison & Tiedemann 2016, link to opensubtitles.org); share-alike applies only to
  a shipped rank file, as above.
- **Option 2, a per-file rebuild from OPUS OpenSubtitles:** FrequencyWords' content is not used, so
  its CC BY-SA terms do not apply. The source is the raw OPUS corpus, which has no formal licence;
  the basis is "counts are facts", used server-side only, as `vocabulary-frequency-plan.md` §1.1
  reasons; cite Lison & Tiedemann (2016) and link opensubtitles.org [V-doc].
- **Chain of title:** in both options the underlying subtitles carry no licence. The CC BY-SA grant
  is the compiler's, laid over an unlicensed upstream corpus; it does not clear the subtitles
  themselves. This is the same lawyer question as for the other subtitle-based lists.

**Database right** (copied from `vocabulary-frequency-plan.md` §1.2, case A [V-doc]): a rank held
server-side to order teaching shares nothing; confidence is **high** for copyright and **medium**
for the EU database right if clients eventually receive ranks for thousands of lemmas through
per-clip payloads ("insubstantial portions add up"). Clients therefore receive only band shares
and "teach next" lists, never raw ranks.

**Verdict:** a primary list with a declared licence exists (CC BY-SA 4.0 content, declared by the
compiler and verified at the source today; upstream corpus unlicensed), usable for a commercial app
with attribution and share-alike on a shipped rank file only (option 1). Option 2 has no licence
and rests on counts-only, server-side use. Still uncleared: the CLASSLA model licence (read the
CLARIN.SI model entries), the Leipzig terms and the upstream chain of title; none blocks the
server-side build.

---

## §5 Open questions and owner decisions

1. **Neighbour contamination (~10%) in the subtitle list** [V computed, 50k and full files]: rebuild
   per file from OPUS with the marker filter (cleaner data; no licence, counts-only basis), or accept
   the subtracted aggregate FrequencyWords list for v1 (CC BY-SA 4.0 declared by the compiler)? The
   licence basis of each option is in 4.6. *(owner)*
2. **CLASSLA model licence:** confirm the CLARIN.SI entry for the Croatian standard and non-standard
   lemmatisation models (expected CC BY-SA 4.0) before the build.
3. **Shipped vs server-side ranks:** if ranks ship in the app, the CC BY-SA release of the rank file
   and a credits entry are required (4.6). *(owner)*
4. **New A2 grammar load:** A2 grammar grew from 20 to 28 concepts today. Resolved: both stay at A2
   (reviewer B: the A2 writing and online can-dos need the punctuation; names are recognition first,
   with `locative-instrumental-full` now a prerequisite). `future-ii-in-clauses` stays at A2 pending
   the B1 reference description (some course practice puts it at B1 [I]).
5. **Polite *Vi* agreement** for a single woman (masculine plural participle vs singular feminine in
   some speech): which does the grader accept? [I] Accept both, produce the standard *(judgement)*.
6. **`trebati` norm:** reference works differ on personal *trebam* + infinitive; both accepted
   (`trebati-and-epistemic-modals`). Confirm against the Pravopis/IHJJ advice pages.
7. **Counts elsewhere:** `docs/curriculum/README.md` index and the brief `docs/languages/hr.md` still
   say 211 concepts; outside this session's files, to be updated by the resolver or owner.
8. **Pitch accent and TTS:** no native listener exists; two AI checks plus vendor comparison stand
   in. Accent errors in TTS cannot be caught reliably and are an accepted risk.
9. All open judgement calls of the map §6 remain open (spoken-forms policy, neighbour wording,
   orthography reference, Croaticum placements, *č*/*ć* not scored), each with what would settle it;
   no native-speaker check is assumed.
10. **Reference inventory not read:** *Hrvatski B1: opisni okvir referentne razine B1* (Grgić,
    Gulešić Machata, Novak Milić, c. 2012) [I] and Croaticum level contents; until read, all
    placements are [I].
11. **Recognition-only exemption:** the five grammar ids in the §1 list need the FE-21 owner exemption
    and an entry in `ConceptTaxonomy.recognitionOnlyIds` (Swift, outside this file).
12. **Category of typing concepts** (`typing-croatian-letters`) and of `high-frequency-spoken-forms`
    (pronunciation today): settle one category for typing concepts across all maps (cs, pl, sk, tr and
    vi use pronunciation, ha grammar); a session-wide owner decision.
13. **Lemma yield of `hr_full.txt`:** how many forms the C2 band (12,000+ lemmas) needs is computed
    when CLASSLA runs.
14. **Seven grammar and register points checked only from memory [I]:** *se je* vs dropped *je*, *si*
    as standard, the possessive dative, *ko*/*šta* status, phone-number grouping, the affinal
    kinship set, the *sela*/*žena* length families. A source read (HG, HJP) would settle each.

---

## §6 Sources

Read today (9 December 2026):
- FrequencyWords README and LICENSE; Croatian list `content/2018/hr/hr_50k.txt`.
  https://github.com/hermitdave/FrequencyWords ;
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md ;
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE ;
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hr/hr_50k.txt [V; V computed]
- wordfreq README. https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md [V]
- CLASSLA README and LICENSE. https://github.com/clarinsi/classla ;
  https://raw.githubusercontent.com/clarinsi/classla/master/LICENSE ; PyPI
  https://pypi.org/pypi/classla/json [V]
- ParlaSpeech-HR 2.0. http://hdl.handle.net/11356/1914 [V: CC BY-SA 4.0 link]
- UD_Croatian-SET LICENSE.txt.
  https://raw.githubusercontent.com/UniversalDependencies/UD_Croatian-SET/master/LICENSE.txt [V]
- Resolver: `content/2018/hr/hr_full.txt`,
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hr/hr_full.txt
  [V computed]; *Hrvatski pravopis* §8.7 *Zarez*, https://pravopis.hr/pravilo/zarez/60/ [V].
- Tried, not reachable: Leipzig Corpora Collection https://wortschatz.uni-leipzig.de/en/download/Croatian
  (anti-bot page); CLARIN.SI repository search (HTTP 429); `hr_full.txt` (HTTP 429 for the author;
  fetched by the resolver).

Okiri documents [V-doc]:
- `docs/curriculum/hr.md` (the map, revised today), `docs/curriculum/can-do.md`,
  `docs/curriculum/notes/README.md`, `docs/curriculum/README.md`.
- `docs/languages/hr.md` (readiness brief: speech vendors, frequency plan, engine notes).
- `docs/content-sources/by-language/slavic-greek-turkish.md` (Croatian section).
- `docs/vocabulary-frequency-plan.md` §1 (licence reasoning, CC BY-SA clauses).
- `ios/Okiri/Models/ConceptTaxonomy.swift` (ids permanent; re-levelling refreshes stored concepts).

Reference works cited from knowledge [I]: Barić et al., *Hrvatska gramatika*; IHJJ, *Hrvatski
pravopis* (2013); Hrvatski jezični portal; Croaticum course levels; *Zakon o hrvatskom jeziku*
(2024; read 8 Dec 2026 per the map). Lison, P. & Tiedemann, J. (2016), OpenSubtitles2016, LREC.
