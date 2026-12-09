# Cape Verdean Creole (kea, Kriolu): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026. Written by Claude (AI). No
native speaker or Cape Verdean linguist has reviewed it, and none is promised: two independent AI
reviewer passes (`docs/curriculum/reviews/kea.md`, to be written by the resolver) stand in, and
what they cannot settle stays an open item (§5). Standard followed: `docs/curriculum/notes/README.md`.

**Variety taught** (from the map, `docs/curriculum/kea.md`, decisions 1–3): Santiago (Badiu)
Kriolu, written in ALUPEC; São Vicente recognised from B1 and accepted in production at every
level; the other islands recognised at C2; Portuguese-style and chat spellings recognised and
accepted, never required; Portuguese-leaning and diaspora (English, French) insertions accepted as
real usage. Kriolu has **no tone** and **no noun classes, classifiers or evidentials**; its
grammar is carried by preverbal markers (*ta*, *sa ta*, *ka*, *dja*, *ál*), the suffixes *-ba*
and *-du*, verb clitics and word order.

**What was verified today (9 December 2026).**
- The map was re-read in full and re-validated after the additions below
  (`python3 docs/curriculum/validate.py docs/curriculum/kea.md`: 190 concepts, OK) [V computed].
- Licences read at the source: the FineWeb-2 dataset card and the ODC-By 1.0 licence text, the
  Common Crawl Terms of Use, the FLEURS dataset card, the APiCS CLDF `LICENSE` file (§4, §6) [V].
- Files listed at the source: FineWeb-2 `data/kea_Latn/train/000_00000.parquet` (5,058,045
  bytes); FLEURS `data/kea_cv/{train,dev,test}.tsv` [V].
- Counted today from those files (§4) [V computed]: FLEURS 1,931 unique sentences, 42,042
  tokens, 8,006 forms; FineWeb-2 `kea_Latn` 2,880 documents, 2,094 kept after my filter,
  1,077,039 tokens, 77,757 forms.
- Searched and not found: no `kea` corpus among the 104 corpora the Leipzig Corpora Collection
  API lists; no Universal Dependencies repository matching "UD_Cape" in the UniversalDependencies
  GitHub organisation [V].
- **Not re-read today:** the APiCS datasets (AP30, AP32). Forms and example numbers cited from
  them are carried from the map, which read them on 8 December 2026, and are tagged [V-doc
  `kea.md`] here.

**Rules kept here.** No Kriolu sentences: forms are morphemes, particles, single citation forms
and frame labels such as "ka + verb". APiCS examples are cited by number (*ex 30-115*), never
quoted. Tags: [V] read today at a named source; [V computed] computed today; [V-doc] from another
Okiri document (named); [I] my own knowledge, unchecked; *(judgement)* a placement or policy choice.

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" concepts were put into the map on 9 December 2026
(see its "Revision (9 Dec 2026, session 8)" note). No concept was re-levelled or renamed.

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, existence, location | `copula-e`, `copula-sta`, `ten-have-and-there-is`, `past-copula-forms`, `ser-and-serba` | Two copulas, plus subjectless *ten* for existence [V-doc `kea.md` AP30 F73–F78] |
| G2 | Nominal marking | `no-definite-article`, `plural-marking-kea`, `adjective-position-kea`, `demonstratives-es-kel` | No grammatical gender, case, classes or classifiers; optional *-s*; feminine *-a* optional and Portuguese-leaning |
| G3 | Pronouns, possessives, demonstratives, reflexives; pro-drop | `pronouns-kea`, `object-clitics-kea`, `possessive-adjectives-kea`, `independent-possessives`, `demonstratives-es-kel`, `reflexive-kabesa`, `indefinites-kea` | Subject pronouns are normally expressed; Kriolu is not a Portuguese-style pro-drop language [I; verify AP30] |
| G4 | Verb agreement | `no-inflection-kea` | N/A as morphology: no person endings; the concept teaches the absence |
| G5 | Present / non-past | `bare-verb-reading-kea`, `imperfective-ta`, `progressive-sa-ta` | States are present when bare; actions take *ta* or *sa ta* |
| G6 | Past / perfective | `bare-verb-reading-kea`, `anterior-ba`, `tam-combinations-kea`, `past-copula-forms` | Bare action verb = completed past |
| G7 | Future / intention | `imperfective-ta`, added: `future-time-reference-kea` | *ta* is non-past; the new concept teaches how the future is told apart (time words, *sa ta*, intention verbs) |
| G8 | Aspect | `imperfective-ta`, `progressive-sa-ta`, `anterior-ba`, `tam-combinations-kea`, `completive-dja` | The TAM system is the core of the grammar |
| G9 | Negation | `negation-ka`, `negative-concord-kea`, `imperative-and-prohibitive` | *ka* before markers, after *ê* |
| G10 | Questions, tags | `questions-kea`, `question-intonation`, added: `yes-no-answers-and-tags-kea` | Answers and tags were missing |
| G11 | Imperatives, requests, hortatives | `imperative-and-prohibitive`, `polite-requests`, added: `hortative-nu-kea` | The "let's" form was judgement call 6 in the map; now a concept, form [I] |
| G12 | Modality | `modals-kre-pode-sabe`, `modal-al`, added: `necessity-and-possibility-kea` | Need, should and maybe were missing |
| G13 | Comparison, superlative, equality | `comparatives-kea`, added: `superlative-and-equality-kea` | |
| G14 | Quantity | `numbers-time`, `quantifiers-kea`, `indefinites-kea` | No measure words or classifiers |
| G15 | Space, motion, direction | `prepositions-kea`, `motion-to-and-from`, `directions-vocab` | Zero preposition after "go" [V-doc AP30 F79–F81] |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `time-clauses-kea`, `frequency-and-adverbs`, added: `duration-and-ago-kea` | Duration and "ago" were missing |
| G17 | Coordination | `y-versus-ku`, `everyday-connectors` | |
| G18 | Adverbial subordination | `time-clauses-kea`, `purpose-clauses-pa`, `cause-and-consequence`, `concessive-clauses-kea`, `si-clauses-kea` | Concessive forms [I] (map judgement call 11) |
| G19 | Relative clauses | `relative-clauses-ki`, `advanced-relatives-kea` | |
| G20 | Complement clauses, reported speech, indirect questions | `complement-ma`, `reported-speech-kea` | Indirect yes/no questions with *si* |
| G21 | Conditionals | `si-clauses-kea`, `counterfactual-kea` | |
| G22 | Voice and valency | `passive-du`, `reflexive-kabesa`, `double-object-verbs`, added: `causatives-and-labile-verbs-kea` | Causative and labile verbs were missing; no applicative |
| G23 | Mood | `modal-al` (optative, inference), `purpose-clauses-pa` | No subjunctive or evidential morphology: N/A beyond these |
| G24 | Non-finite forms, serial verbs | `verb-chains-kea`, `purpose-clauses-pa`, `passive-du` (participle *-du*) | No infinitive morphology |
| G25 | Information structure | `focus-cleft-kea`, `topic-marking-a`, `stylistic-syntax-kea`, `focus-and-emphasis-prosody` | |
| G26 | Word formation | `word-building`, `reduplication-kea` | Ideophone-like intensifiers are folded into `reduplication-kea` |
| G27 | Discourse particles | `spoken-fillers`, `discourse-particles-kea`, `yes-no-answers-and-tags-kea` | |
| G28 | Ellipsis, cohesion, reference | `written-cohesion`, added: `reference-and-ellipsis-kea` | The grammar side was missing |
| G29 | Honorific and politeness morphology | `polite-address-nhu-nha`, `titles-and-kin-address`, `polite-requests` | Politeness is grammaticalised in the pronoun system (*nhu/nha*, gendered) |
| G30 | Literary, archaic, formal-written grammar | `stylistic-syntax-kea`, added: `literary-and-older-grammar-kea` (recognition only) | |

### Pronunciation (P)

| # | Covered by | Note |
|---|---|---|
| P1 Segments and hard contrasts | `vowels-kea`, `nasal-vowels-kea`, `tx-dj-x-j-sounds`, `syllabic-n-and-prenasals` | §3 below |
| P2 Stress, length, tone | `stress-kea` | No tone [V-doc AP30 F120]; no contrastive length [I] |
| P3 Connected speech | `connected-speech-kea` | |
| P4 Intonation | `question-intonation`, `focus-and-emphasis-prosody`, `expressive-intonation`, `prosody-for-precision` | |
| P5 Script–sound mapping, reading aloud | `alupec-spelling`, `alphabet-and-spelling-aloud`, `portuguese-style-spelling` | |
| P6 Regional accents | `sao-vicente-sounds`, `final-vowels-and-rhythm`, `regional-accents` | |

### Vocabulary (V)

| # | Covered by | Note |
|---|---|---|
| V1 Shared ids of `can-do.md` §2 | All present at their default levels (checked against §2 today [V computed]) | None left out |
| V2 Cumulative lemma target per level | Map summary table: ~1,000 / 2,000 / 3,000 / 4,500 / 6,500+ / 9,000+ | Planning numbers; §4 gives rank bands |
| V3 Word formation and collocation | `word-building`, `verb-noun-collocations`, `reduplication-kea` | |
| V4 Culture-bound vocabulary | `family-vocab`, `food-drink-vocab`, `titles-and-kin-address`, `diaspora-and-emigration-vocab`, `proverbs-and-references`, `song-lyric-lexicon`, added: `festivals-and-religion-vocab-kea` | Religion and festivals were missing |

### Register (R)

| # | Covered by | Note |
|---|---|---|
| R1 Address and politeness | `greetings-politeness`, `polite-address-nhu-nha`, `titles-and-kin-address`, `polite-requests` | |
| R2 Spoken vs written, online | `informal-messages`, `formal-register`, `alupec-careful-writing`, `online-tone-and-register`, `media-kriolu-register` | |
| R3 Varieties and code-switching | `kriolu-and-portuguese`, `sao-vicente-variety`, `portuguese-continuum`, `diaspora-code-switching`, `register-switching`, `diglossia-in-practice-kea`, `social-meaning-of-variation` | |
| R4 Strong language, taboo | `strong-language-awareness`, `false-friends` | Taboo awareness of island and language rivalry is in `managing-online-friction` and `social-meaning-of-variation` |

### Script and orthography (S)

| # | Covered by | Note |
|---|---|---|
| S1 Orthography | `alupec-spelling`, `portuguese-style-spelling`, `alupec-careful-writing` | Latin script; ALUPEC display |
| S2 Typing and input | added: `typing-alupec-accents` | Was missing |
| S3 Reading aids and fading | `stress-kea`, `alupec-spelling` (policy) | The only aid is the stress accent. Map decision 2: accents on the pronunciation card, plain ALUPEC elsewhere, so there is nothing to fade in running text. If the owner chooses accented display (map judgement call 3), the fade rule is: accents shown A1–A2, on tap B1, off from B2 *(judgement)* |

### Language-specific concepts Kriolu needs beyond the checklist

- **The TAM system:** `bare-verb-reading-kea`, `imperfective-ta`, `progressive-sa-ta`,
  `anterior-ba`, `tam-combinations-kea`, `completive-dja`, `modal-al`, `counterfactual-kea`.
- **Two copulas and their forms:** `copula-e`, `copula-sta`, `past-copula-forms`, `ser-and-serba`.
- **Verb clitics and the possessor-after order:** `object-clitics-kea`, `possessor-di`,
  `independent-possessives`.
- **Gendered polite "you":** `polite-address-nhu-nha`, `titles-and-kin-address`.
- **The Portuguese continuum and diaspora mixing:** `kriolu-and-portuguese`,
  `portuguese-continuum`, `diaspora-code-switching`, `diglossia-in-practice-kea`.
- **Two spellings in daily use:** `alupec-spelling`, `portuguese-style-spelling`,
  `typing-alupec-accents`, `alupec-careful-writing`.
- **Island varieties:** `sao-vicente-variety`, `sao-vicente-sounds`, `regional-accents`.
- **Verb chains (serial-like):** `verb-chains-kea`.
- **Topic *a-* pronouns and clefts:** `topic-marking-a`, `focus-cleft-kea`.
- **Not applicable:** tone, noun classes, classifiers, case, evidentials, honorific verb
  morphology, ideophones as a separate class (folded into `reduplication-kea`) [I].

---

## §2 Grammar and usage notes, per concept

190 blocks, one per concept id, by level then category, in map order. Forms are labels only.
Native-language keys: en, es, zh-Hans (zh), hi, pt-BR (pt), fr.

### A1

#### `no-inflection-kea` · A1 · grammar
- **Form:** one verb form for every person and time; no noun case; plural *-s* and feminine *-a* optional [V-doc `kea.md` AP30 F22, F40, F43].
- **Meaning and use:** frames the whole course: meaning sits in separate words before the verb (*ta*, *sa ta*, *ka*, *dja*) and in context.
- **Typical errors:** pt, es, fr: conjugating (Portuguese person endings on Kriolu verbs); en: adding a past ending.
- **Teach and test:** first card with a contrast table "Portuguese changes the verb / Kriolu adds a word before it"; recognition (pick the unchanged verb), then recall in later concepts. Mastery: no conjugated forms in 20 productive turns, Portuguese-leaning forms accepted but flagged once.

#### `pronouns-kea` · A1 · grammar
- **Form:** short subject set *N, bu, e/el, nu, nhos, es*; stressed set *mi, bo, el, nos, nhos, es*, with topic *a-* (*ami, abo*) [V-doc AP30 F13, F16, F17].
- **Meaning and use:** short forms before the verb or marker; stressed forms alone, after prepositions, and for contrast. No gender in the third person.
- **Typical errors:** pt: *eu/você* for *N/bu*; en: using *mi* as subject everywhere; all: missing the syllabic *N* in fast speech.
- **Teach and test:** chunk with *ê* and *sta* first; item types: choose short vs stressed form, listen and identify the subject; mastery = correct set in 85% of productive slots.

#### `object-clitics-kea` · A1 · grammar
- **Form:** *-m, -(b)u, -l, -nu, -s* attached to the verb, hyphenated in ALUPEC [V-doc AP30 F59].
- **Meaning and use:** direct and indirect objects; parsed in captions from the first week.
- **Typical errors:** pt, es, fr: placing the object before the verb; reading *-l* as part of the verb stem.
- **Teach and test:** recognition first (segment verb + clitic in captions), production from A2 with `double-object-verbs`. Mastery: segmentation 90% on heard items; productive use not required at A1 *(judgement)*.

#### `bare-verb-reading-kea` · A1 · grammar
- **Form:** verb with no marker [V-doc AP30 F51].
- **Meaning and use:** an action verb reads as completed past; a state verb (*sabe*, *kre*, *ten*, *gosta*) as present. São Vicente reads some state verbs as past (AP32 F51).
- **Typical errors:** en, zh: reading a bare action verb as present; pt: expecting a past ending.
- **Teach and test:** contrast pairs (action vs state verb, both bare), tagged by time meaning; mastery = 85% correct time reading in listening items.

#### `imperfective-ta` · A1 · grammar
- **Form:** *ta* + verb [V-doc AP30 F48; FLEURS rank 2, §4].
- **Meaning and use:** habits and the future (non-past imperfective); the most frequent grammar word.
- **Typical errors:** pt, es: reading *ta* as *está*; en: two forms expected for habit and future.
- **Teach and test:** taught with time words that settle habit vs future; item types: choose the reading, fill the marker. Mastery: *ta* produced for habits and plans in 80% of slots.

#### `progressive-sa-ta` · A1 · grammar
- **Form:** *sa ta* + verb; São Vicente *ti ta* [V-doc AP30 F46–F47, AP32 F47].
- **Meaning and use:** action in progress now; *sa* never stands without *ta*.
- **Typical errors:** all: *sa* alone; pt: *está a* / *estou* calques.
- **Teach and test:** contrast with `imperfective-ta` (now vs usually); SV *ti ta* shown as an accepted alternative. Mastery: correct choice of *ta* vs *sa ta* in 80% of items.

#### `copula-e` · A1 · grammar
- **Form:** *ê*; negative *ê ka* (the one place *ka* follows) [V-doc AP30 F73–F74, F101].
- **Meaning and use:** identity, class, job, nationality.
- **Typical errors:** en, zh, fr: no ser/estar split; all: *ka ê* by analogy with `negation-ka`.
- **Teach and test:** taught together with `copula-sta`; sorting items (identity vs state/location). Mastery: 85% correct copula and negative order.

#### `copula-sta` · A1 · grammar
- **Form:** *sta* [V-doc AP30 F75–F76].
- **Meaning and use:** location and temporary states and feelings, as Portuguese *estar*.
- **Typical errors:** es, pt: positive transfer; en, fr, zh: using *ê* for location.
- **Teach and test:** picture sorting with `copula-e`; production in `introducing-yourself` (where you live). Mastery as `copula-e`.

#### `negation-ka` · A1 · grammar
- **Form:** *ka* before the verb and before every marker; after *ê* [V-doc AP30 F100–F101].
- **Meaning and use:** all clause negation.
- **Typical errors:** pt: *não*; all: *ka* after *ta* or *sa ta*.
- **Teach and test:** position drills with the markers learnt so far; error-detection items. Mastery: correct position in 90% of productive negatives.

#### `ten-have-and-there-is` · A1 · grammar
- **Form:** *ten*, *tene* [V-doc AP30 F77–F78].
- **Meaning and use:** possession; with no subject, existence ("there is"); *tene* for having something on you now.
- **Typical errors:** pt-BR: *tem* is the same idea, so positive transfer, but adding *há*; en: inserting a dummy subject.
- **Teach and test:** chunks for family and market; *tene* recognition only at A1 *(judgement)*. Mastery: existence and possession with *ten* in 80% of slots.

#### `questions-kea` · A1 · grammar
- **Form:** *kenha/ken, undi, modi, ki ténpu, ki óra, pamodi, kantu*, often followed by *ki* [V-doc AP30 F12, F19, F103; *kantu* I].
- **Meaning and use:** question word first; yes/no questions by intonation only.
- **Typical errors:** en: inverting subject and verb; pt: *onde, como, quem*.
- **Teach and test:** chunk the six most needed with `everyday-transactions`; listening items for question vs statement. Mastery: understands and asks the six in role-play.

#### `yes-no-answers-and-tags-kea` · A1 · grammar
- **Form:** *sin*, *nau* [I; verify]; short answers that repeat the verb or marker; end-of-statement confirmation tags (forms to verify) *(added 9 Dec 2026)*.
- **Meaning and use:** answering and confirming in every first exchange.
- **Typical errors:** pt: *sim/não* (accepted as Portuguese-leaning); en: bare "yes" where a repeated verb is the natural short answer [I].
- **Teach and test:** listening first, production in role-play; no content until reviewers confirm the forms (§5). Mastery: answers yes/no questions appropriately in 5 exchanges.

#### `no-definite-article` · A1 · grammar
- **Form:** bare noun; *kel/kes*; *un/uns* [V-doc AP30 F9, F28–F29].
- **Meaning and use:** a bare noun can be definite or generic; *kel* points back or out; *un* introduces.
- **Typical errors:** pt, es, fr: inserting *o/a/el/le*; en: translating "the" with *kel* every time.
- **Teach and test:** reading items that ask "which one?" from context; production with *un* and bare nouns. Mastery: no Portuguese articles in 20 productive noun phrases.

#### `plural-marking-kea` · A1 · grammar
- **Form:** *-s* after a vowel, *-is* after a consonant, once per phrase, only when needed [V-doc AP30 F22–F23].
- **Meaning and use:** number is often left to numerals and context.
- **Typical errors:** pt, es, fr, en: marking every word; zh, hi: positive transfer.
- **Teach and test:** recognition of plural with numerals and *kes*; grader never penalises a missing *-s* when plurality is clear. Mastery: no multiple marking in a phrase.

#### `possessive-adjectives-kea` · A1 · grammar
- **Form:** *nha, bu, si, nos, nhos, ses* [V-doc AP30 F37].
- **Meaning and use:** before the noun; *si* is his or her; *bu* is also "you" (subject).
- **Typical errors:** pt: *si* read as Portuguese *seu* "your"; all: confusing possessive *bu* with subject *bu*.
- **Teach and test:** with `family-vocab`; item types: choose the possessor from pictures. Mastery: 85% correct.

#### `possessor-di` · A1 · grammar
- **Form:** thing + *di* + owner; thing + *-l* + owner; juxtaposition; São Vicente always *d'* [V-doc AP30 F2, F38; AP32 F38].
- **Meaning and use:** possession and association; the possessed comes first.
- **Typical errors:** en, zh, hi: owner first.
- **Teach and test:** produce *di* frame first; recognise the other two. Mastery: correct order in 85%.

#### `prepositions-kea` · A1 · grammar
- **Form:** *na, pa, di, ku, riba, dentu* [V-doc AP30 F69, F79].
- **Meaning and use:** basic location, direction, origin, company; none before a named destination after "go".
- **Typical errors:** pt: *em/no/na* split by gender; en: "to" before a place after "go".
- **Teach and test:** picture-location items; frequency order *di > na > pa > ku* [V computed FLEURS §4]. Mastery: 80% correct in descriptions.

#### `imperative-and-prohibitive` · A1 · grammar
- **Form:** bare verb; *ka* + subject pronoun + verb; *nhu/nha* in polite commands [V-doc AP30 F56].
- **Meaning and use:** instructions, warnings, passing on instructions (mediation).
- **Typical errors:** pt: Portuguese imperative endings; all: dropping the pronoun in the prohibitive.
- **Teach and test:** classroom-style instructions in listening; production in relaying tasks. Mastery: follows 8/10 spoken instructions; produces prohibitive correctly.

#### `modals-kre-pode-sabe` · A1 · grammar
- **Form:** *kre, pode, sabe, ten ki* + bare verb [V-doc AP30 F55, F97].
- **Meaning and use:** wanting, ability and permission, know-how, obligation.
- **Typical errors:** pt, es: infinitive endings; en: "to" inserted.
- **Teach and test:** chunks in transactions; contrast *pode* (allowed) with *sabe* (know how). Mastery: 80% correct in role-play.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core people, things and daily-life nouns; top of the frequency list after function words.
- **Size and band:** ~300 lemmas, ranks 1–1,000 of the v0 list (§4).
- **Entry data:** ALUPEC form, accented card form, Portuguese-style variant, etymon note only where it helps, African-origin flag, SV variant where different [I].
- **Teach and test:** picture recall and listening; false-cognate flags start here for pt, es, fr learners.

#### `numbers-time` · A1 · vocabulary
- **Scope:** cardinals, prices in escudos, clock time, dates; ordinals to about five, then cardinal [V-doc AP30 F35].
- **Size and band:** ~60 items; all in ranks 1–1,000.
- **Entry data:** spelled and digit forms; SV pronunciation note.
- **Teach and test:** dictation of prices and times (listening), relaying a number (mediation). Mastery: 90% on prices heard at slow speed.

#### `family-vocab` · A1 · vocabulary
- **Scope:** nuclear and extended family, kin terms used as address (links to `titles-and-kin-address`).
- **Size:** ~40 lemmas. **Entry data:** form, address use, SV variant.
- **Teach and test:** family-tree labelling; introducing family. Content on forms tagged [I] in the map waits for review (*mai*).

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** everyday food and drink, Cape Verdean dishes and staples [V-doc AP30 ex 30-142; *katxupa, grogu* I].
- **Size:** ~60 lemmas. **Entry data:** form, Portuguese-style spelling, culture note.
- **Teach and test:** menu reading, ordering role-play.

#### `home-vocab` · A1 · vocabulary
- **Scope:** house, yard, rooms, household objects. **Size:** ~50 lemmas.
- **Entry data:** form, variants. **Teach and test:** picture labelling; describing your home with `copula-sta` and `ten-have-and-there-is`.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colour terms; green and blue distinct [V-doc AP30 F116].
- **Size:** ~12. **Entry data:** form; whether it takes feminine *-a* in Portuguese-leaning speech [I].
- **Teach and test:** picture matching; adjective position after the noun.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts; hand vs arm distinct, one word for finger and toe [V-doc AP30 F112–F113].
- **Size:** ~35. **Teach and test:** labelling; "where does it hurt" chunk prepared for `health-vocab`.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** clothes, shoes, the *panu* cloth [I]. **Size:** ~30.
- **Teach and test:** picture recall; shopping role-play. Culture note on *panu* waits for review.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** sun, wind, heat, rain (rain is a verb) [V-doc AP30 F65].
- **Size:** ~20. **Teach and test:** weather report listening; *sa ta* + rain verb as a chunk.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** market, square, church, school, health centre, port, airport. **Size:** ~40.
- **Teach and test:** map tasks with `directions-vocab`; signs are often Portuguese (link `relaying-simple-information`).

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *li, la, riba, baxu*, near, far, left, right [V-doc AP30 F33; others I]. **Size:** ~25.
- **Teach and test:** follow-the-route listening; giving directions with imperatives.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs, agent nouns in *-dor*, *-dera* [V-doc AP30 ex 30-158]. **Size:** ~30.
- **Teach and test:** "what do you do" with `copula-e`; recognising the suffixes prepares `word-building`.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days, months, dates; dry and rainy seasons in place of four seasons [I].
- **Size:** ~30. **Teach and test:** calendar items; dates in forms (Portuguese on paper).

#### `common-adjectives` · A1 · vocabulary
- **Scope:** most frequent adjectives, mostly after the noun; *pikinóti/pikininu* for small [V-doc AP30 F109–F110].
- **Size:** ~60. **Entry data:** form, optional feminine, open/closed vowel (e.g. *sábi* vs verb *sabe*).
- **Teach and test:** opposites; describing with *ê* and *sta*.

#### `common-verbs` · A1 · vocabulary
- **Scope:** *bai, ben, fla, odja, faze, kume, obi, txoma, fika* and the rest of the top 50 verbs [V-doc FLEURS counts; AP30 F115].
- **Size:** ~80 verbs, ranks 1–1,000. **Entry data:** one form, *-ba* form, *-du* participle where common, SV form.
- **Teach and test:** verb + marker combinations; listening for the bare-verb past.

#### `vowels-kea` · A1 · pronunciation
- **Contrast:** seven oral vowels with open vs closed *e* and *o*, plus a reduced *a* [V-doc AP30 F121, F123].
- **Scoring:** transcript-only today (word recognised or not); phoneme scoring with forced alignment later (§3).
- **Minimal-pair families:** open vs closed mid vowels in otherwise identical words; stressed *á* vs reduced *a* [I: pairs to be drawn from the v0 list and native-checked].

#### `nasal-vowels-kea` · A1 · pronunciation
- **Contrast:** oral vs nasal vowel, written vowel + *n* in ALUPEC [V-doc AP30 F122].
- **Scoring:** transcript-only now; alignment later. **Pairs:** oral vs nasal vowel before a consonant [I].
- **Notes:** fr and hi learners transfer well; en and zh need perception drills first.

#### `tx-dj-x-j-sounds` · A1 · pronunciation
- **Contrast:** *tx* vs *x*, *dj* vs *j*; *nh* and *lh* [V-doc AP30 F125, F128].
- **Scoring:** transcript-only now. **Pairs:** affricate vs fricative at the same place [I].
- **Notes:** es lacks *x/j*; pt has *x/j* but not *tx/dj* as phonemes; read letters, not Portuguese spelling habits.

#### `syllabic-n-and-prenasals` · A1 · pronunciation
- **Contrast:** syllabic *N* (I) before a verb; Santiago prenasalised onsets (*ng, nd, mb*) vs SV without [V-doc AP30 F129, AP32 F129].
- **Scoring:** recognition of *N* as the subject in listening; no production scoring at A1.
- **Notes:** a missed *N* changes who did it: teach as a listening item first.

#### `alupec-spelling` · A1 · pronunciation
- **Contrast:** one letter per sound; *k, s, z, x, j, tx, dj, nh, lh*; no *h, c, ç, qu* [V-doc map decision 2, W secondary].
- **Scoring:** spelling items accept accented and unaccented ALUPEC and Portuguese-style variants through the normalisation table (§4).
- **Teach and test:** sound-to-letter mapping card; dictation of single words. Mastery: 90% of A1 words read aloud recognisably (transcript check).

#### `portuguese-style-spelling` · A1 · pronunciation
- **Contrast:** *que/ki, tem/ten, um/un, tch/tx, ch/x* [V-doc FineWeb-2 counts; re-seen today in the head of the list, §4]. **Recognition only.**
- **Scoring:** reading items only; never required in production; accepted in answers.
- **Teach and test:** match-the-spelling cards from lyrics and social media captions.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names and digraph names for spelling names, streets, numbers.
- **Scoring:** dictation recognition; letter names [I, from Portuguese letter names; verify].
- **Teach and test:** spelling a name and address aloud; filling a form.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise vs fall turns a statement into a yes/no question [V-doc AP30 F103].
- **Scoring:** listening classification now; pitch-contour scoring later.
- **Teach and test:** same-words pairs heard as question vs statement (pairs come from recorded clips, not invented).

#### `typing-alupec-accents` · A1 · pronunciation
- **Contrast:** typed accented vowels (*é, ê, ó, ô, á, í, ú*) vs plain; hyphenated clitics *(added 9 Dec 2026)*.
- **Scoring:** never scored as an error: the grader folds accents and Portuguese-style forms (§4 normalisation).
- **Teach and test:** one tip card (long-press, Portuguese keyboard); hyphen for clitics shown at A2 with `alupec-careful-writing` later.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting, video call with relatives, class.
- **Frame (labels):** name with *ê* or a name verb, island and town of origin with *di*, where you live with *sta* or *mora* [I], languages you speak.
- **Register boundary:** to elders use `polite-address-nhu-nha`; with peers *bu*.
- **Teach and test:** role-play with Kiri; mastery = five facts given without prompts.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, music, places. **Frame:** *gosta di* + noun or verb; *ka gosta di*; *sábi* "nice" [V-doc AP30 F67].
- **Register boundary:** neutral. **Teach and test:** reaction posts and spoken preferences.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** market stall, shop, aluguer or hiace minibus, taxi [I for transport words].
- **Frame:** greeting first, price question with *kantu*, number, polite thanks.
- **Register boundary:** greet before asking; *nhu/nha* to older vendors.
- **Teach and test:** scene role-play; mastery = completes a purchase with price understood.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** group chats, comments under music videos.
- **Frame:** greeting, short reaction, *gosta* chunk; forms in Portuguese.
- **Register boundary:** chat spelling accepted (`informal-messages` at A2).
- **Teach and test:** write a 2–3 line post; graded for content, not spelling.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price or place from a Portuguese sign or from another person.
- **Frame:** name, number, place in Kriolu; Portuguese source text allowed.
- **Register boundary:** none. **Teach and test:** mediation cards (read Portuguese sign, tell in Kriolu).

#### `greetings-politeness` · A1 · register
- **Situation:** greetings by time of day, health and family enquiries, thanks, leave-taking, vocative *ó* [V-doc AP30 F107; formulas I].
- **Frame:** greet elders first; ask after the family before business.
- **Register boundary:** skipping greetings is rude [I; verify]. **Teach and test:** scene openings in every A1 role-play; formulas wait for reviewer confirmation.

#### `kriolu-and-portuguese` · A1 · register
- **Situation:** who uses which language where: Kriolu at home and in most speech, Portuguese in school, forms and most writing [V-doc AP30, AP32 descriptions; Afrobarometer 2025].
- **Register boundary:** never present Kriolu as broken Portuguese.
- **Teach and test:** culture card plus "which language here?" sorting items (sign, home, radio).

#### `polite-address-nhu-nha` · A1 · register
- **Form:** *nhu* (tonic *nho*) to a man, *nha* to a woman, *bu* to peers and children, *nhos* any group; SV *bosê* [V-doc AP30 F18, AP32 F13].
- **Meaning and use:** first-day politeness to older strangers.
- **Typical errors:** en: no polite "you"; pt: *você/o senhor* calques; all: *nhu* to a woman.
- **Teach and test:** choose the form from a picture of the addressee; mastery = correct choice in 90% of scenes.

### A2

#### `anterior-ba` · A2 · grammar
- **Form:** verb + *-ba* (*tenba, kreba*) [V-doc AP30 F43, F45].
- **Meaning and use:** past of states; with actions, a past before another past.
- **Typical errors:** pt: Portuguese imperfect endings; en: adding *-ba* to every past action.
- **Teach and test:** contrast with `bare-verb-reading-kea` (bare action = past, *-ba* state = past); narrative listening items. Mastery: *-ba* on state verbs in past contexts in 75% of slots.

#### `tam-combinations-kea` · A2 · grammar
- **Form:** *ta* + verb + *-ba*; *sa ta* + verb + *-ba* [V-doc AP30 F49].
- **Meaning and use:** used to / would; was doing.
- **Typical errors:** all: dropping *-ba* (heritage learners especially); pt: *estava a* calques.
- **Teach and test:** childhood memories and interrupted actions; recognition then production. Mastery: 70% correct combination in narratives.

#### `completive-dja` · A2 · grammar
- **Form:** *dja* before the verb or phrase [V-doc AP30 ex 30-162].
- **Meaning and use:** already; a state now reached. Full range of readings [I] (map judgement call 5).
- **Typical errors:** pt: *já* positive transfer; en: placing it at the end.
- **Teach and test:** "already vs not yet" pairs with `negation-ka`; mastery = correct use in 75% of slots; readings beyond "already" wait for review.

#### `past-copula-forms` · A2 · grammar
- **Form:** *éra*; *stába*; *tenba*; *ser* after markers and prepositions [V-doc AP30 F54].
- **Meaning and use:** was, had; frequent in narratives (FineWeb-2 counts in the map).
- **Typical errors:** pt: *foi/estava* (accepted as Portuguese-leaning, flagged once); all: *ê* + *-ba*.
- **Teach and test:** paradigm card; fill-the-form; mastery 80%.

#### `negative-concord-kea` · A2 · grammar
- **Form:** *náda, ningen, nunka* + *ka* before the verb [V-doc AP30 F102].
- **Meaning and use:** nothing, nobody, never keep *ka*.
- **Typical errors:** en: dropping *ka* ("double negative" avoidance); pt, es, fr: positive transfer of concord but *não* for *ka*.
- **Teach and test:** error spotting; production in complaints. Mastery: 85%.

#### `double-object-verbs` · A2 · grammar
- **Form:** verb + recipient + thing, no preposition; clitic recipient [V-doc AP30 F60–F61].
- **Meaning and use:** give, send, tell, show.
- **Typical errors:** pt, es, fr: *a/pa* before the recipient (accepted as Portuguese-leaning and flagged once *(judgement)*).
- **Teach and test:** giving tasks; reorder items. Mastery 75%.

#### `adjective-position-kea` · A2 · grammar
- **Form:** noun + adjective; a few frequent adjectives before the noun; optional feminine *-a* [V-doc AP30 F3, F40].
- **Meaning and use:** description; pre-noun position shifts nuance [I].
- **Typical errors:** en, zh, hi: adjective first; pt: compulsory agreement.
- **Teach and test:** describing pictures; agreement never marked wrong either way.

#### `comparatives-kea` · A2 · grammar
- **Form:** *más* + adjective + *ki / di ki*; *mutu* before, *dimás* after [V-doc AP30 F8, F41–F42].
- **Meaning and use:** more than, very, too.
- **Typical errors:** pt: *do que*; es: *más ... que* positive; en: "more" word order fine.
- **Teach and test:** comparison of prices and islands; mastery 80%.

#### `demonstratives-es-kel` · A2 · grammar
- **Form:** *es, kel/kes* + noun + *li / la* [V-doc AP30 F32–F33].
- **Meaning and use:** this and that by distance, sharpened by place adverbs; same forms as pronouns.
- **Typical errors:** pt: *este/esse/aquele* three-way; all: forgetting *li/la*.
- **Teach and test:** pointing tasks in a market scene; mastery 80%.

#### `independent-possessives` · A2 · grammar
- **Form:** *di* + pronoun form: *di meu, di bo, di nho, di nha, di sel, di nos, di nhos, di ses* [V-doc AP30 F39].
- **Meaning and use:** mine, yours, as predicate or alone.
- **Typical errors:** pt: *meu/o meu*; all: *nha* (my) for *di meu*.
- **Teach and test:** "whose is it?" items; mastery 75%.

#### `motion-to-and-from` · A2 · grammar
- **Form:** go + place with no preposition; come and return + *di* + origin [V-doc AP30 F79–F81].
- **Meaning and use:** travel between islands and abroad.
- **Typical errors:** en, pt: "to/para" inserted (accepted, flagged once); all: missing *di* for origin.
- **Teach and test:** travel-story listening; mastery 75%.

#### `time-clauses-kea` · A2 · grammar
- **Form:** *kántu, óra ki, inkuántu, antis di, dipôs di* [V-doc AP30; *óra ki* I].
- **Meaning and use:** when, while, before, after.
- **Typical errors:** pt: *quando* spelling (accepted); all: wrong TAM inside the clause.
- **Teach and test:** sequencing routines and stories; mastery 70%.

#### `quantifiers-kea` · A2 · grammar
- **Form:** *txeu, tudu, algun, kada, poku* [V-doc FLEURS counts; AP30].
- **Meaning and use:** amounts; *txeu* follows the noun or verb.
- **Typical errors:** pt: *muito* before the noun; *txeu* placed first.
- **Teach and test:** shopping and routine items; mastery 80%.

#### `y-versus-ku` · A2 · grammar
- **Form:** *y* (clauses), *ku* (nouns and pronouns) [V-doc AP30 F71–F72].
- **Meaning and use:** "and" split by what it joins.
- **Typical errors:** all: *y* between nouns; pt: *e* (accepted in spelling variant *e/i/y*).
- **Teach and test:** joining items; mastery 80%.

#### `reflexive-kabesa` · A2 · grammar
- **Form:** possessive + *kabésa*; reciprocal *kunpanheru* [V-doc AP30 F87, F89].
- **Meaning and use:** myself, yourself, each other.
- **Typical errors:** pt: *se/me* clitics; en: "self" forms translated literally.
- **Teach and test:** advice and complaint contexts; recognition of the reciprocal first. Mastery 70%.

#### `future-time-reference-kea` · A2 · grammar
- **Form:** *ta* + verb + time word; *sa ta* for an arranged near future; intention with *kre* or *bai* + verb [readings beyond *ta* I; verify] *(added 9 Dec 2026)*.
- **Meaning and use:** plans, appointments, predictions.
- **Typical errors:** pt: *vou* + infinitive calque; en: "will" sought as a separate word.
- **Teach and test:** after `imperfective-ta`; schedule and plan tasks. Content on *bai* + verb waits for review (§5). Mastery: future reference made clear in 80% of planning turns.

#### `hortative-nu-kea` · A2 · grammar
- **Form:** *nu* + bare verb [I; verify]; polite suggestion with *pode* *(added 9 Dec 2026)*.
- **Meaning and use:** "let's", suggestions in arrangements and group tasks.
- **Typical errors:** pt: *vamos* (accepted as Portuguese-leaning); en: "let" translated.
- **Teach and test:** listening first; production only after reviewers confirm the frame. Mastery: suggests in 3 arrangement scenes.

#### `superlative-and-equality-kea` · A2 · grammar
- **Form:** *kel más* + adjective; *más ... di tudu*; *sima*; *tantu ... sima* [I; verify] *(added 9 Dec 2026)*.
- **Meaning and use:** the most; as ... as; like.
- **Typical errors:** pt: *o mais*, *tão ... quanto*; es: *el más*.
- **Teach and test:** follows `comparatives-kea`; comparison of islands, singers, prices. Mastery 75%.

#### `duration-and-ago-kea` · A2 · grammar
- **Form:** *desdi* (since); *dja* with *ten* for duration so far; the "ago" construction [I; verify] *(added 9 Dec 2026)*.
- **Meaning and use:** how long you have lived somewhere, how long ago something happened.
- **Typical errors:** pt: *há ... que* calque; en: "for" translated.
- **Teach and test:** life-story questions; dictation of durations. Mastery 70%.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** shops, prices, escudos and euros, remittance words. **Size:** ~60; ranks 1,001–2,000.
- **Teach and test:** price comparison, sending money scene.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** boats and planes between islands, minibuses, travel abroad [V-doc AP30 ex 30-118]. **Size:** ~60.
- **Teach and test:** ticket and timetable reading (often Portuguese); route tasks.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, pain, health centre, medicine [V-doc AP30 ex 30-138, 30-96, 30-120]. **Size:** ~50.
- **Teach and test:** doctor scene; links to `experiencer-expressions` at B1.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** waking, work, meals, fetching water, school, evenings. **Size:** ~50.
- **Teach and test:** routine narration with *ta*; habits vs today with *sa ta*.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** football, music, dance, beach, festivals. **Size:** ~50.
- **Teach and test:** likes and invitations; music clips from the feed.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character [V-doc AP30 ex 30-30]. **Size:** ~60.
- **Teach and test:** describe a person; sensitivity note: no colourism or body-shaming items *(judgement)*.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** feelings with `copula-sta`; *sodadi* [I] as a culture key word. **Size:** ~40.
- **Teach and test:** how-are-you exchanges; song excerpts (lyrics counted, not reproduced).

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** islands, sea, mountains, drought, farm animals [V-doc AP30 examples]. **Size:** ~60.
- **Teach and test:** picture recall; folk-tale animals prepare `proverbs-and-references`.

#### `stress-kea` · A2 · pronunciation
- **Contrast:** stressed syllable placement; open vs closed vowel distinguishing words (*sábi* vs *sabe*) [V-doc AP30 F110].
- **Scoring:** transcript-only now; stress placement via alignment later (§3).
- **Pairs:** stress-shift pairs and open/closed pairs from the v0 list [I: to be drawn and native-checked].

#### `connected-speech-kea` · A2 · pronunciation
- **Contrast:** contractions *k'el, p'el, k'ál*; clitics fused to verbs [V-doc AP30 ex 30-113, 30-192, 30-109].
- **Scoring:** listening recognition only (dictation with contractions expanded or kept, both accepted).
- **Teach and test:** slow vs natural speed clip pairs.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in messages and talk. **Frame:** *y, más/ma, pamodi, nton* as labels [V-doc].
- **Register boundary:** *mas* vs *más*: spelling of "but" vs "more" varies in chat [V computed FineWeb-2 head, §4]; never penalised.
- **Teach and test:** sentence joining; mastery = 3 connectors used in a short text.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, refusing, arranging time and place. **Frame:** question + `future-time-reference-kea` + `hortative-nu-kea`.
- **Register boundary:** polite refusals to elders [I].
- **Teach and test:** chat and voice role-play.

#### `online-transactions` · A2 · phrasing
- **Situation:** top-ups, bookings, online purchases (interfaces in Portuguese). **Frame:** Kriolu chat around Portuguese forms.
- **Register boundary:** none. **Teach and test:** complete a booking with a Kriolu chat explanation.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice or voice message. **Frame:** who, what, when.
- **Register boundary:** none. **Teach and test:** mediation from short Portuguese or Kriolu messages.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple shared task. **Frame:** asking what others think, suggesting with *pode* and `hortative-nu-kea`.
- **Teach and test:** pair tasks with Kiri.

#### `polite-requests` · A2 · register
- **Situation:** asking for things and help. **Frame:** *nhu/nha* + *pode* + verb; please and thanks formulas [I; verify].
- **Register boundary:** *bu* + bare imperative to an older stranger is rude [I].
- **Teach and test:** request scenes graded for address choice. Mastery: polite form in 90% of requests to elders.

#### `informal-messages` · A2 · register
- **Situation:** chat style: dropped vowels, *k* for *ki*, *n* for *N*, mixed spellings [V-doc FineWeb-2 samples].
- **Register boundary:** fine with peers; not in messages to officials.
- **Teach and test:** read chat threads; write one; spelling folded by the grader.

#### `titles-and-kin-address` · A2 · register
- **Situation:** *nhu/nha* before names and roles; *tia/tiu* for elders; older *nhára* [V-doc AP30].
- **Register boundary:** current use in town and diaspora unverified (map judgement call 7).
- **Teach and test:** address-choice items in scenes.

### B1

#### `relative-clauses-ki` · B1 · grammar
- **Form:** noun + *ki* + clause; gap for subjects and usually objects; optional resumptive pronoun [V-doc AP30 F92–F93].
- **Meaning and use:** identifying people and things.
- **Typical errors:** pt: *que/quem/onde* split (accepted spelling *ke/que*); en: "who/which" split.
- **Teach and test:** joining two facts; reading items. Mastery 75%.

#### `complement-ma` · B1 · grammar
- **Form:** *ma* (also *kuma*) after saying, thinking, knowing; *ki* elsewhere [V-doc AP30 F95–F96].
- **Meaning and use:** reported content and opinions; very frequent.
- **Typical errors:** pt, es, fr: *que* (accepted as Portuguese-leaning, flagged once); all: *ma* read as "but" or "more".
- **Teach and test:** opinion and report tasks; disambiguation of *ma* in listening. Mastery 80%.

#### `purpose-clauses-pa` · B1 · grammar
- **Form:** *pa* + verb; *pa* + new subject + verb [V-doc AP30 F97–F98].
- **Meaning and use:** in order to; want someone to.
- **Typical errors:** pt: subjunctive sought; en: "to" infinitive with a new subject.
- **Teach and test:** plans and requests; mastery 75%.

#### `si-clauses-kea` · B1 · grammar
- **Form:** *si* + *ta* (real); *si* + *éra* or *-ba* (unreal, developed at B2) [V-doc AP30 ex 30-116].
- **Meaning and use:** conditions and promises.
- **Typical errors:** pt: future subjunctive; en: "will" in the if-clause.
- **Teach and test:** real conditions only at B1; unreal recognised. Mastery 75%.

#### `passive-du` · B1 · grammar
- **Form:** verb + *-du*; past *-da* [V-doc AP30 F90].
- **Meaning and use:** agentless passive in news and notices.
- **Typical errors:** pt: *ser* + participle (accepted, Portuguese-leaning); all: adding an agent with *pa*.
- **Teach and test:** reading-first (news headlines retold); production from B2. Mastery at B1: recognition 85%.

#### `focus-cleft-kea` · B1 · grammar
- **Form:** (*ê*) + focused phrase + *ki* [V-doc AP30 F104].
- **Meaning and use:** contrast and correction; question words use the same *ki*.
- **Typical errors:** en: stress only; pt: *é que* positive transfer.
- **Teach and test:** correction dialogues; mastery 70%.

#### `reported-speech-kea` · B1 · grammar
- **Form:** *fla ma*; *purgunta si*; pronoun shifts [V-doc AP30].
- **Meaning and use:** retelling, mediation between relatives.
- **Typical errors:** pt: *disse que*; all: not shifting pronouns.
- **Teach and test:** relay tasks (`informal-go-between`). Mastery 75%.

#### `verb-chains-kea` · B1 · grammar
- **Form:** verbs in sequence for one event; aspect can change inside the chain [V-doc AP30 F53, F85].
- **Meaning and use:** motion + action, take + put.
- **Typical errors:** pt, en: inserting "and" or "to" (accepted but unnatural).
- **Teach and test:** recognition in stories first; production of 3–4 common chains. Mastery 70%.

#### `indefinites-kea` · B1 · grammar
- **Form:** *algen, algun kusa, tudu algen*; *ningen, nada* with *ka* [V-doc AP30 F21].
- **Meaning and use:** someone, something, everyone, generic "one".
- **Typical errors:** pt: *alguém/alguma coisa* (spelling variants accepted).
- **Teach and test:** general statements; mastery 75%.

#### `experiencer-expressions` · B1 · grammar
- **Form:** *ten médu*, *sta ku médu*, *ten dór di kabésa*, *gosta di* [V-doc AP30 F66–F68].
- **Meaning and use:** fear, pain, liking; body part can be subject.
- **Typical errors:** en: "I am afraid" translated with *ê*.
- **Teach and test:** health and feelings scenes; mastery 75%.

#### `frequency-and-adverbs` · B1 · grammar
- **Form:** *txeu bes, sénpri, inda* and positions [V-doc AP30 F11].
- **Meaning and use:** often, always, still/yet.
- **Typical errors:** pt: *muitas vezes*; all: position errors.
- **Teach and test:** routine descriptions; mastery 75%.

#### `necessity-and-possibility-kea` · B1 · grammar
- **Form:** *meste, ten ki, debe, talvês* + bare verb [*ten ki* V-doc; others I; verify] *(added 9 Dec 2026)*.
- **Meaning and use:** need, obligation, advice, possibility; *debe* is Portuguese-leaning.
- **Typical errors:** pt: *precisar de* calque; en: "must" vs "have to" distinction imported.
- **Teach and test:** advice and problem-solving tasks; mastery 75%; content waits for verified forms.

#### `causatives-and-labile-verbs-kea` · B1 · grammar
- **Form:** *faze* + verb (make), *dexa* + verb (let) [I; verify]; verbs used with and without an object *(added 9 Dec 2026)*.
- **Meaning and use:** causing and allowing; "the door opened" vs "I opened the door" with one verb [I].
- **Typical errors:** pt: reflexive *se* (flagged as Portuguese-leaning *(judgement)*); en: "get someone to".
- **Teach and test:** recognition in stories; production of make and let. Mastery 70%.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** jobs, school, university, exams, work abroad [V-doc AP30 ex 30-101]. **Size:** ~80; ranks 2,001–3,000.
- **Teach and test:** CV-style talk; interviews from the feed.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phones, apps, posts, calls abroad; Portuguese and English loans. **Size:** ~60.
- **Entry data:** loan source; accepted spellings. **Teach and test:** online tasks.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, building over years with remittances, rooms. **Size:** ~50.
- **Teach and test:** describe and compare housing.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** documents, offices, appointments; forms are in Portuguese. **Size:** ~50.
- **Teach and test:** mediation: explain a Portuguese form in Kriolu.

#### `false-friends` · B1 · vocabulary
- **Scope:** words that look Portuguese, French or English but differ (*kása* "house" and "marry") [V-doc AP30 F37], keyed by native language.
- **Size:** ~60 entries per native language. **Teach and test:** contrast cards; pt learners first.

#### `diaspora-and-emigration-vocab` · B1 · vocabulary
- **Scope:** emigration, return, remittances, packages, diaspora places (*Mérka*) [V-doc FineWeb-2 sample]. **Size:** ~50.
- **Teach and test:** diaspora vlogs; heritage learners' own stories.

#### `festivals-and-religion-vocab-kea` · B1 · vocabulary
- **Scope:** Catholic practice, saints' days and June festivals, *tabanka*, baptism, weddings, wakes and mourning (*nojo* [I]) *(added 9 Dec 2026)*.
- **Size:** ~50. **Entry data:** form, island where the custom is strongest [I].
- **Teach and test:** festival clips; culture notes need reviewer framing (§5).

#### `final-vowels-and-rhythm` · B1 · pronunciation
- **Contrast:** Santiago keeps unstressed final vowels; northern varieties drop them [V-doc AP30, AP32].
- **Scoring:** listening identification of variety; no production scoring.
- **Teach and test:** paired clips Santiago vs São Vicente.

#### `sao-vicente-sounds` · B1 · pronunciation
- **Contrast:** vowel deletion, complex codas, no prenasals [V-doc AP32 F119, F129]. **Recognition only.**
- **Scoring:** never scored; SV realisations accepted in learner speech.
- **Teach and test:** identify the variety; dictation with SV forms accepted.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** hesitation, back-channel. **Frame:** *bon, nton* as labels [V-doc AP30].
- **Register boundary:** informal speech. **Teach and test:** spot fillers in clips; use two in a recorded answer.

#### `idioms` · B1 · phrasing
- **Situation:** frequent fixed expressions, many body-based (*águ di odju*) [V-doc AP30 F111].
- **Teach and test:** meaning-matching from clips; production at C1 (`idiomatic-fluency`).

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling what happened. **Frame:** bare verb for events, *-ba* for background, time words.
- **Teach and test:** retell a folk-tale clip; mastery = coherent 6-event retelling.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and asking opinions. **Frame:** opinion verb + *ma* [V-doc AP30 ex 30-40].
- **Register boundary:** soften with elders (`polite-disagreement` at B2).
- **Teach and test:** comment on a clip.

#### `cause-and-consequence` · B1 · phrasing
- **Frame:** *pamodi, pamô* (because), *nton* (so) [V-doc AP30]. **Teach and test:** explain reasons in a short text.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shop, landlord, service. **Frame:** polite address + problem + request.
- **Register boundary:** politeness to elders even when complaining [I]. **Teach and test:** complaint role-play.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** emigration, return, studies. **Frame:** `future-time-reference-kea`, `purpose-clauses-pa`, *kre*.
- **Teach and test:** short talk on plans.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comments under clips and posts; asking for clarification.
- **Register boundary:** chat spelling accepted. **Teach and test:** reply threads.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** a short article or message in Kriolu, Portuguese or English summarised in Kriolu.
- **Teach and test:** mediation cards; graded on content and Kriolu grammar markers.

#### `checking-understanding` · B1 · phrasing
- **Situation:** repeating back, confirming a detail. **Frame:** question words + tags (`yes-no-answers-and-tags-kea`).
- **Teach and test:** live calls with Kiri.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a grandmother on Santiago and a grandchild abroad.
- **Frame:** `reported-speech-kea`. **Register boundary:** polite forms toward the elder.
- **Teach and test:** three-party mediation scene.

#### `formal-register` · B1 · register
- **Situation:** meetings, radio, church, speeches: careful, Portuguese-leaning Kriolu.
- **Register boundary:** recognise both; use polite forms. **Teach and test:** classify clips formal vs everyday.

#### `sao-vicente-variety` · B1 · register
- **Form:** SV *ta* present, *tá/táva* past, *ti ta*, *bosê, bzot, uk* [V-doc AP32]. **Recognition only.**
- **Meaning and use:** Mindelo and much of the diaspora; never marked wrong in learner production.
- **Teach and test:** parallel captions Santiago/SV; identify the variety and meaning.

#### `portuguese-continuum` · B1 · register
- **Situation:** Portuguese-leaning forms in town, media and writing (*foi, tinha, pode, ser*) [V computed FLEURS counts today, §4].
- **Register boundary:** accepted in answers; flagged only where a frequent Kriolu form is avoided.
- **Teach and test:** spot the Portuguese-leaning form; say it the everyday way.

#### `diaspora-code-switching` · B1 · register
- **Situation:** English insertions in US diaspora speech, French in France and Luxembourg [I].
- **Register boundary:** natural usage; not an error.
- **Teach and test:** diaspora clip listening once samples exist (§5).

### B2

#### `modal-al` · B2 · grammar
- **Form:** *ál* + verb; *k'ál* [V-doc AP30 F43 comment, ex 30-98, 30-109].
- **Meaning and use:** wishes and blessings; strong inference; with *ka* for shouldn't. Readings to verify (map judgement call 5).
- **Typical errors:** pt: *há de* or subjunctive sought; all: confusing *ál* with *la*.
- **Teach and test:** blessings and inference in clips; recognition first. Mastery: 70% correct reading.

#### `counterfactual-kea` · B2 · grammar
- **Form:** *éra* and *-ba* in both clauses [V-doc AP30 ex 30-116].
- **Meaning and use:** would have, if it had been.
- **Typical errors:** pt: pluperfect subjunctive; en: tense backshift only in one clause.
- **Teach and test:** regrets and hypotheticals; mastery 65%.

#### `topic-marking-a` · B2 · grammar
- **Form:** *ami, abo, ael* first, short form repeated; nouns fronted or moved to the end [V-doc AP30 F16].
- **Meaning and use:** topic and contrast in conversation.
- **Typical errors:** all: reading the repeated pronoun as an error.
- **Teach and test:** conversation clips; production in debates. Mastery 70%.

#### `concessive-clauses-kea` · B2 · grammar
- **Form:** [I; verify with L12] (map judgement call 11).
- **Meaning and use:** even if, although, despite.
- **Typical errors:** pt: *embora* + subjunctive (Portuguese-leaning, accepted).
- **Teach and test:** no content until forms are verified; then argument texts.

#### `advanced-relatives-kea` · B2 · grammar
- **Form:** relatives on indirect objects and instruments keep a pronoun; no preposition stranding [V-doc AP30 F93–F94].
- **Typical errors:** en: stranded prepositions; pt: *com que / a quem*.
- **Teach and test:** reading-first; writing tasks. Mastery 65%.

#### `ser-and-serba` · B2 · grammar
- **Form:** *ser* after markers, verbs and prepositions; past *sérba* [V-doc AP30 F54].
- **Typical errors:** pt: conjugated *ser*.
- **Teach and test:** paradigm card plus clips. Mastery 75%.

#### `reference-and-ellipsis-kea` · B2 · grammar
- **Form:** short pronouns and clitics; *kel* for what was just mentioned; dropped objects in short answers; repeated pronouns [object dropping I; verify] *(added 9 Dec 2026)*.
- **Meaning and use:** cohesion across sentences in speech and writing.
- **Typical errors:** en: repeating full nouns; pt: Portuguese clitic placement.
- **Teach and test:** "who is *el* here?" reading items; rewrite tasks. Mastery 70%.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** radio, TV, online news; much shared with Portuguese. **Size:** ~100; ranks 3,001–4,500.
- **Teach and test:** retold Portuguese news in Kriolu (content-sources plan).

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** government, elections, migration, independence history, the language question. **Size:** ~100.
- **Teach and test:** neutral framing; never take sides on officialisation *(judgement)*.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** tourism, trade, remittances, small business. **Size:** ~80.
- **Teach and test:** business clip summaries.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** drought, desertification, sea, Fogo volcano, climate. **Size:** ~80.
- **Teach and test:** explainer clips; mediation from Portuguese.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** morna, koladera, funaná, batuku, tabanka, literature, festivals. **Size:** ~80.
- **Teach and test:** music-feed tie-ins; artist interviews.

#### `word-building` · B2 · vocabulary
- **Scope:** *-inhu*, *-dor/-dera*, *-du*, compounds [V-doc AP30 F109].
- **Teach and test:** derive and parse items; supports receptive growth above B2.

#### `focus-and-emphasis-prosody` · B2 · pronunciation
- **Contrast:** pitch and stress on the focused word, with clefts and topic pronouns [I].
- **Scoring:** listening (which word is focused); production scoring later.
- **Teach and test:** paired clips with different focus.

#### `argument-connectors` · B2 · phrasing
- **Frame:** moreover, however, therefore; *entantu, através* attested [V-doc FLEURS counts].
- **Teach and test:** argument outline in Kriolu.

#### `concession-and-opposition` · B2 · phrasing
- **Frame:** depends on `concessive-clauses-kea`; until verified, taught with *más* (but) and Portuguese-leaning forms marked as such.
- **Teach and test:** concede-then-oppose turns.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting reactions, giving the floor. **Register boundary:** address elders first [I].
- **Teach and test:** group-discussion simulation.

#### `hedging-and-nuance` · B2 · phrasing
- **Frame:** *ál* (inference), *talvês*, opinion verbs + *ma*. **Teach and test:** soften three claims.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group chats, shared documents. **Teach and test:** linking and clarifying messages.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing, especially with elders. **Register boundary:** *nhu/nha* + softeners; never contradict an elder bluntly [I; verify].
- **Teach and test:** scene with an elder character.

#### `reformulating` · B2 · phrasing
- **Situation:** saying it another way. **Teach and test:** paraphrase items.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on arguments from Kriolu, Portuguese or English texts. **Teach and test:** mediation essays.

#### `structuring-an-argument` · B2 · phrasing
- **Frame:** intro, development, conclusion with `argument-connectors`. **Teach and test:** 200-word text.

#### `verb-noun-collocations` · B2 · phrasing
- **Frame:** *faze, da, toma, ten* + noun. **Teach and test:** collocation matching from the v0 list (bigram counts, §4).

#### `professional-writing-register` · B2 · register
- **Situation:** letters, reports, emails in Kriolu; knowing when Portuguese is expected.
- **Register boundary:** official mail is in Portuguese. **Teach and test:** choose language and write.

#### `alupec-careful-writing` · B2 · register
- **Situation:** consistent ALUPEC, hyphenated clitics (*kunpanha-m*), accents, word division [V-doc AP30 ex 30-36].
- **Register boundary:** careful writing vs chat. **Teach and test:** proofreading tasks.

#### `media-kriolu-register` · B2 · register
- **Situation:** radio talk, interviews, Kriolu columns with Portuguese terms and calques.
- **Teach and test:** clip comprehension and summaries.

### C1

#### `discourse-particles-kea` · C1 · grammar
- **Form:** *nton*, vocative *ó* [V-doc AP30 F107]; others [I].
- **Meaning and use:** insistence, softening, surprise, shared knowledge.
- **Typical errors:** all: omitting them (sounds flat) or overusing.
- **Teach and test:** clip-based recognition; inventory to be drawn from corrected captions (§5).

#### `reduplication-kea` · C1 · grammar
- **Form:** doubled words for intensity, repetition, sound pictures [V-doc AP30 F26, F52 comment].
- **Meaning and use:** vivid speech, stories.
- **Typical errors:** all: unproductive reduplication of arbitrary words.
- **Teach and test:** recognition first; produce frequent ones only.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** academic and technical terms in Kriolu, a register still being built; Portuguese loans.
- **Teach and test:** mediation of academic texts; ranks 4,501–6,500.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** proverbs, Nhu Lobu and Xibinhu tales, history, famines, emigration [V-doc AP30; FineWeb-2 proverb site].
- **Teach and test:** meaning and use of proverbs quoted from sources (never invented).

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near synonyms, Portuguese-like vs older words (*pikénu* vs *pikinóti*) [V-doc AP30 F109].
- **Teach and test:** choose-the-best-word items.

#### `song-lyric-lexicon` · C1 · vocabulary
- **Scope:** lyric vocabulary of morna, koladera, funaná, batuku. **Recognition only.**
- **Teach and test:** lyric listening with glosses; lyrics counted, not reproduced (copyright).

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** irony, surprise, emotion [I]. **Scoring:** listening only; later prosody scoring.
- **Teach and test:** comedy clips.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** extended debate. **Teach and test:** argue a case with Kiri.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining proverbs and references to outsiders and back. **Teach and test:** mediation tasks.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** idioms in natural use. **Teach and test:** productive use in free talk.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** comedy sketches, social media. **Teach and test:** detect irony in clips.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group. **Teach and test:** chair a simulated meeting.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** the *stória* told at night [V-doc AP30 source]. **Teach and test:** tell a story with background *-ba* and event verbs.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combine Portuguese and English sources into Kriolu. **Teach and test:** synthesis essay.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns, teasing, sketches. **Teach and test:** explain the joke.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long written Kriolu. **Teach and test:** cohesion edits, linked to `reference-and-ellipsis-kea`.

#### `register-switching` · C1 · register
- **Situation:** everyday, formal and Portuguese-leaning Kriolu by situation. **Teach and test:** rewrite for a new audience.

#### `online-tone-and-register` · C1 · register
- **Situation:** adapting tone online. **Teach and test:** reply to the same post in two tones.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults and swearing and their force. **Register boundary:** recognition; never required in production.
- **Teach and test:** glossed recognition from clips; content needs reviewer sign-off on force ratings.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** poetry, prose, columns. **Teach and test:** style analysis.

#### `batuku-and-finason-register` · C1 · register
- **Situation:** sung and improvised batuku and finason. **Recognition only.**
- **Teach and test:** listening with glosses; culture framing by reviewers.

#### `diglossia-in-practice-kea` · C1 · register
- **Situation:** when Kriolu, Portuguese or English is expected or marked [V-doc Afrobarometer 2025].
- **Register boundary:** answering a Kriolu speaker in Portuguese can sound distant [I].
- **Teach and test:** scenario judgement items.

### C2

#### `stylistic-syntax-kea` · C2 · grammar
- **Form:** fronting, clefts and topic pronouns for rhetorical effect [I].
- **Meaning and use:** speeches, sermons, literature.
- **Teach and test:** analyse and imitate structure (not text) of authentic passages.

#### `literary-and-older-grammar-kea` · C2 · grammar
- **Form:** older forms in classic mornas and early prose, Brava and Fogo forms, Portuguese-leaning literary syntax [I]. **Recognition only.** *(added 9 Dec 2026)*.
- **Meaning and use:** reading Tavares-era texts and other islands' literature.
- **Teach and test:** glossed reading of public-domain texts only (content-sources §8); needs AP31 and literature sources before content.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotations of near synonyms and Portuguese-like vs older words. **Teach and test:** connotation ranking items.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** writers' vocabulary, rural and archaic words; ranks 6,501–9,000+.
- **Teach and test:** glossed literary reading.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** full prosodic control. **Scoring:** later, with native-rated data only.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** Fogo, Brava, Maio, Santo Antão, São Nicolau, Boa Vista, Sal, rural Santiago, diaspora accents. Recognition.
- **Scoring:** listening only. **Teach and test:** identify island from clips once a labelled set exists.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** literature, songs, satire. **Teach and test:** explain allusions.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding towards agreement. **Teach and test:** mediation simulation.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, irony in a text. **Teach and test:** text analysis.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise modification of claims. **Teach and test:** revise claims for precision.

#### `genre-conventions` · C2 · phrasing
- **Situation:** speeches, sermons, reviews, morna lyrics. **Teach and test:** genre identification and writing.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** heated threads, including island and language arguments. **Register boundary:** never rank varieties.
- **Teach and test:** de-escalation replies.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring around a gap. **Teach and test:** live-call observation.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what accents, Portuguese-leaning forms and diaspora English signal; Badiu and Sampadjudu identities.
- **Register boundary:** sensitive; native framing needed (§5). **Teach and test:** discussion tasks, no ranking.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutional Kriolu, a register still being built. **Teach and test:** formal statements in Kriolu.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** islands, diaspora, outsiders. **Teach and test:** three-party mediation.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory (Santiago, the taught variety).** Carried from the map's pronunciation notes, which
read AP30 and AP32 on 8 December 2026 [V-doc `kea.md`]; phonetic symbols are my rendering [I].
- **Oral vowels:** seven, *i e ɛ a ɔ o u*, four heights [V-doc AP30 F121]; a mid central vowel
  [ɐ] as a major allophone of unstressed *a* [V-doc AP30 F123].
- **Nasal vowels:** prominent, written vowel + *n* (and *m* before *p, b* in some spellings) [V-doc
  AP30 F122; spelling detail I].
- **Consonants:** *p b t d k g f v s z ʃ ʒ tʃ dʒ m n ɲ l ʎ* and a rhotic [I for the rhotic's
  realisation]; [ʃ ʒ] major in Santiago, limited in São Vicente [V-doc AP30, AP32 F125]; [ɲ]
  major [V-doc F128]; prenasalised onsets in Santiago only [V-doc AP30, AP32 F129]; no [h] [V-doc
  F130]; no interdental fricatives [V-doc F127]; codas limited to *l, r, s* in Santiago [V-doc
  AP30 F119].
- **Prosody:** **no tone** [V-doc AP30 F120, AP32 F120]; lexical stress, usually on the
  penultimate syllable with marked exceptions [I]; no contrastive vowel length [I].
- **São Vicente:** unstressed vowel deletion and complex codas, no prenasals [V-doc AP32 F119,
  F129]. Shown and accepted, never scored as an error.

**Hard contrasts per native language** [I unless tagged]:

| Native | Hard for them | Concept ids |
|---|---|---|
| en | open vs closed *e/o*; pure (non-diphthongised) vowels; nasal vowels; unaspirated *p t k*; tap *r*; syllabic *N* | `vowels-kea`, `nasal-vowels-kea`, `syllabic-n-and-prenasals` |
| es | *x* [ʃ] and *j* [ʒ]; *z* [z]; open vs closed mid vowels; nasal vowels | `tx-dj-x-j-sounds`, `vowels-kea`, `nasal-vowels-kea` |
| zh-Hans | voiced stops *b d g*; [ʒ]; codas *l, r, s*; open vs closed mid vowels; prenasals | `tx-dj-x-j-sounds`, `vowels-kea`, `syllabic-n-and-prenasals` |
| hi | [z] and [ʒ]; open vs closed *o*; nasal vowels transfer well | `tx-dj-x-j-sounds`, `vowels-kea` |
| pt-BR | Kriolu final *-u, -i* are full vowels in Santiago; *t, d* before *i* stay [t d] (no Brazilian [tʃ dʒ]), while *tx, dj* are the affricates; *x* is always [ʃ]; Portuguese spelling habits (*c, ç, qu, h, lh*) | `alupec-spelling`, `tx-dj-x-j-sounds`, `final-vowels-and-rhythm` |
| fr | *u* [u] vs French [y]; tx and dj; stress on the penultimate, not the last syllable; nasal vowels close but not identical | `vowels-kea`, `tx-dj-x-j-sounds`, `stress-kea` |

**Connected speech** (`connected-speech-kea`): *ki* + *el* → *k'el*, *pa* + *el* → *p'el*, *ka*
+ *ál* → *k'ál* [V-doc AP30 ex 30-113, 30-192, 30-109]; clitics fuse to the verb; the syllabic
*N* merges into a following nasal or prenasal onset in fast speech [I]. São Vicente deletion
makes words shorter than their ALUPEC Santiago spelling.

**Intonation** (`question-intonation`, `focus-and-emphasis-prosody`, `expressive-intonation`,
`prosody-for-precision`): yes/no questions by a final rise alone [V-doc AP30 F103]; focus by pitch
on the focused word alongside clefts [I]; emotion and irony [I]. No item may invent a
question/statement pair: pairs are cut from recorded clips.

**Script–sound mapping (ALUPEC, display default)** [V-doc map decision 2; letter values W
secondary, I in detail]:

| Letter(s) | Sound | Portuguese-style spelling seen |
|---|---|---|
| *k* | [k] | *c, qu* |
| *s* / *z* | [s] / [z] | *ç, ss, s* between vowels |
| *x* / *j* | [ʃ] / [ʒ] | *ch, x* / *j, g* |
| *tx* / *dj* | [tʃ] / [dʒ] | *tch* / *dj* |
| *nh* / *lh* | [ɲ] / [ʎ] | same |
| vowel + *n* | nasal vowel | *ã, õ, vowel + m* |
| accented vowel | stress and vowel quality (careful writing, Lang, FLEURS) | often absent |

**ASR and TTS today** [V-doc `docs/languages/kea.md` §4]: caption and learner ASR route through
Omnilingual `kea_Latn` (Apache-2.0; CER 3.6 on Meta's test set, real-clip accuracy unmeasured),
BuzzASR Whisper (MIT) as cross-check, MMS `kea` only pre-commercially (CC BY-NC); Portuguese
recognisers for Portuguese spans only. **No vendor TTS speaks Kriolu**: native recordings and an
own voice are on the critical path. Consequences: pronunciation feedback is transcript-only until
forced alignment is built; then it scores vowel identity (open/closed, reduced *a*), nasal
vowels, *tx/dj* vs *x/j*, syllabic *N* and stress placement, against a set of accepted
realisations (Santiago and São Vicente). There is no tone to score.

**What the pronunciation card must show:** the ALUPEC form with stress accent; open/closed
vowel quality; nasal vowel marking; the São Vicente realisation where it differs (recognition);
the Portuguese-style spelling the learner may meet; a native recording (never a Portuguese TTS
voice unless natives rated it ≥ 4/5, per the brief); and, for pt learners, the one Portuguese
habit to drop.

---

## §4 Frequency vocabulary plan

**Decision.** Primary v0 source: **FineWeb-2 `kea_Latn`** (Hugging Face, ODC-By 1.0), filtered
and spelling-folded. Companion column: **FLEURS `kea_cv` transcripts** (CC BY 4.0). Long-term
primary: **Okiri's own corrected clip-pool captions** once about 20 hours exist
(`docs/languages/kea.md` §2). Both v0 sources are licence-clear for a commercial app with
attribution; **neither carries share-alike** *(judgement on application; licence texts [V])*.

### Licences checked at the source today (9 December 2026)

| Source | URL read | Licence wording (quoted) |
|---|---|---|
| FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | YAML header `license: odc-by`; "The dataset is released under the **Open Data Commons Attribution License (ODC-By) v1.0** [license](https://opendatacommons.org/licenses/by/1-0/). The use of this dataset is also subject to [CommonCrawl's Terms of Use](https://commoncrawl.org/terms-of-use)." [V] |
| ODC-By 1.0 licence text | https://opendatacommons.org/licenses/by/1-0/ | §4.3: "Creating and Using a Produced Work does not require the notice in Section 4.2. However, if you Publicly Use a Produced Work, You must include a notice … that Content was obtained from the Database … and that it is available under this License." §2.4: "this License does not cover any rights (other than Database Rights or in contract) in individual Contents contained in the Database." No share-alike term in the text [V] |
| Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | "CC strongly recommends that you obtain the advice of legal counsel before making any use, including commercial use, of the Service and/or the Crawled Content. BY USING THE CRAWLED CONTENT, YOU AGREE TO RESPECT THE COPYRIGHTS AND OTHER APPLICABLE RIGHTS OF THIRD PARTIES IN AND TO THE MATERIAL CONTAINED THEREIN." [V] |
| FLEURS dataset card | https://huggingface.co/datasets/google/fleurs/raw/main/README.md | YAML header `license: - cc-by-4.0`; "All datasets are licensed under the [Creative Commons license (CC-BY)]" [V] |
| APiCS CLDF (sanity check only) | https://raw.githubusercontent.com/cldf-datasets/apics/master/LICENSE | File headed "Attribution 4.0 International" (CC BY 4.0) [V] |

Files confirmed at the source today: `data/kea_Latn/train/000_00000.parquet` (5,058,045 bytes;
one file) and `data/kea_cv/{train,dev,test}.tsv` [V, Hugging Face API listing].

**Candidates checked and not available for `kea`:** Leipzig Corpora Collection (no `kea` corpus
among the 104 listed by its API today [V]; the full download portal was not checked);
Universal Dependencies (no matching repository found today [V]); wordfreq and FrequencyWords
(no Kriolu list [I]; OpenSubtitles has no Kriolu subtitles to my knowledge [I]); Wikipedia and
Common Voice (none for `kea` [V-doc `docs/languages/kea.md` §2]). Lang's 2002 dictionary and 2012
grammar: copyright, used only to check lemma forms by hand if licensed, never to rank [I].

### Counts made today [V computed]

Tokeniser: a lower-casing letter regex that keeps one hyphenated clitic (my script, Okiri's own
code, no third-party licence). FLEURS: column 3 (raw transcription), one count per sentence id.
FineWeb-2: jw.org documents removed (505), `.pdf` URLs removed, and documents dropped where a
10-word Portuguese marker set outnumbers a 9-word Kriolu marker set. My filter is simpler than
the map's 8 December filter (1,853 documents, 802,740 words), so the totals differ; the head and
the curve agree.

| Corpus | Docs / sentences | Tokens | Forms | Top 100 | Top 500 | Top 1,000 | Top 2,000 | Top 5,000 |
|---|---|---|---|---|---|---|---|---|
| FLEURS `kea_cv` | 1,931 sentences | 42,042 | 8,006 | 49.5% | 65.4% | 73.6% | 82.2% | 92.9% |
| FineWeb-2 `kea_Latn` (filtered) | 2,094 of 2,880 docs | 1,077,039 | 77,757 | 41.4% | 57.2% | 64.2% | 71.2% | 80.2% |

Head of FineWeb-2 (forms, unfolded): *di, ta, na, de, pa, ki, e, ku, un, ka, é, i, ma, um, a,
que, n, bu, y, es, d, el, si, nu, sta, nha, o, mas, kel, nos, da, ten, tudu, se, li, tem, dia, ê,
mi, dja*. Spelling pairs (*di/de, un/um, ki/que, ten/tem, y/i/e*) split counts until folded,
which is why the curve is flat. Head of FLEURS: *di, ta, na, y, pa, un, ki, é, ku, es, más, ka,
el, ô, ma, ten, bu, pode*; Portuguese-leaning *ser* 192, *foi* 166 (`portuguese-continuum`).

### Lemmatiser, segmenter and normalisation

- **No Kriolu lemmatiser, tagger or treebank exists that I found** [I; UD search today V]. Kriolu
  verbs do not conjugate, so lemmatisation is mostly **spelling folding plus a few suffix and
  clitic rules**, written as Okiri's own code (no third-party licence):
  1. lower-case; strip stress accents into a separate field (keep *ê*/*é* distinct only on the
     card); 
  2. fold spelling variants to one ALUPEC key: *di/de*, *un/um*, *ten/tem*, *ki/ke/que*,
     *y/i/e* "and", *kusa/kuza*, *txeu/tchéu*, *tx/tch*, *x/ch*, *k/c/qu* (table seeded from
     FineWeb-2 variant pairs and FLEURS, then reviewed by the two AI reviewers; no native review);
  3. split hyphenated clitics (*faze-m* → *faze* + *-m*) and count clitics as their pronoun lemma;
  4. strip *-ba* (anterior), *-du*/*-da* (passive) and plural *-s/-is* to the base when the base is
     a known lemma (closed list, to avoid stripping lexical *-s*);
  5. tag Portuguese-only tokens `pt` and English `en` but keep them; tag São Vicente forms `sv`
     (*tá, táva, bzot*) and map them to their Santiago lemma for ranking;
  6. drop numbers, URLs and names (capitalised mid-sentence forms not in the lemma table).
- **Exclusions from ranking:** jw.org and Bible text; mined sentence-pair sets; lyrics (count
  only for `song-lyric-lexicon`, never stored as text).

### Rank bands per level (cumulative lemma targets from the map)

| Level | Cumulative target | Rank band (folded lemmas) | Notes |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | Function words and A1 grammar markers first, then the shared A1 vocabulary ids |
| A2 | ~2,000 | 1,001–2,000 | |
| B1 | ~3,000 | 2,001–3,000 | Includes `festivals-and-religion-vocab-kea`, `diaspora-and-emigration-vocab` |
| B2 | ~4,500 | 3,001–4,500 | Portuguese loans grow; recognition for pt/es/fr learners inflated, tracked separately |
| C1 | ~6,500+ | 4,501–6,500 | Lyric and proverb lexicon from the clip pool, not from FineWeb-2 |
| C2 | ~9,000+ | 6,501–9,000+ | Literary and island-specific words; FineWeb-2 is too thin here |

Ranking: FineWeb-2 folded counts, weighted with FLEURS (read speech) as a second column; the
clip-pool counts replace both once ~20 hours of corrected captions exist, re-ranked with genre
weights (`lingala-frequency.md` §8.5 pattern). Above B2 the targets are planning numbers.

### Attribution and the share-alike consequence (`vocabulary-frequency-plan.md` §1.2)

- **No share-alike applies.** ODC-By 1.0 and CC BY 4.0 are attribution-only. Unlike Lexique's
  CC BY-SA, bundling a derived rank table in the app does **not** require releasing that table
  under the same licence *(judgement on the application; licence texts [V])*.
- **What attribution requires.** If Okiri ships the derived rank table in the app (case B of
  the plan), it is publicly using a Produced Work (or conveying a Derivative Database) built
  from FineWeb-2: add the ODC-By notice ("Contains information from FineWeb-2, made available
  under the ODC Attribution License", with the licence URI) and the FLEURS CC BY 4.0 credit in
  About → Credits and in the table's header. Server-only use needs no notice, though credit is
  good practice.
- **Contents stay the authors'.** ODC-By §2.4 does not license the web texts themselves, and the
  Common Crawl terms ask users to respect third-party copyright. Okiri ships **counts only**,
  never FineWeb-2 sentences, and never uses those texts as lesson examples *(judgement)*. The
  Common Crawl advice to take legal counsel before commercial use goes on the lawyer list with
  `vocabulary-frequency-plan.md` §1.5.
- **Keep glosses separate.** Okiri's glosses and lesson content stay in their own files keyed by
  lemma, as for French.

**Verdict:** a licence-clear primary source exists (FineWeb-2 ODC-By, with FLEURS CC BY), but it
is web and read-translation text, not speech. What would make the list strong rather than merely
clear: the clip-pool captions (Okiri's own) and licensed radio transcripts (`docs/languages/kea.md`
§2, row 5).

---

## §5 Open questions and owner decisions

1. **Forms of the eleven added concepts** are [I]: *sin/nau* and tags, *nu* + verb, *bai* + verb
   for intention, *kel más* / *sima* / *tantu ... sima*, *desdi* and the "ago" frame, *meste*,
   *debe*, *talvês*, *faze/dexa* causatives, object dropping, *nojo*. No content on them until a
   reviewer pass checks them against L12 (Lang 2012, on Erlangen OPUS) or AP30 again.
2. **No Kriolu speaker is available**, and none is promised. Items the map marked "verify with
   reviewers" (greeting formulas, *nhu/nha* in town and diaspora, politeness to elders, strong
   language force) stay open; the AI reviewers can only check them against written sources.
3. **FE-21 exemption** for `literary-and-older-grammar-kea`, the map's first recognition-only
   grammar concept. `docs/curriculum/README.md` still says "kea: none" in its recognition-only
   list and 179 in its totals table; that file is outside this task's scope and needs updating
   by whoever owns it.
4. **Accent display** (map judgement call 3): plain ALUPEC with accents on the card, or accented
   display with the fade rule in §1 (S3)?
5. **Legal check:** Common Crawl's advice on commercial use, and whether the ODC-By notice in
   Credits is enough for a bundled table (add to `vocabulary-frequency-plan.md` §1.5's list).
6. **Spelling folding table** is the single biggest frequency risk; it is reviewed by AI only.
7. **Heritage path** and **grader leniency** on Portuguese-leaning forms (map calls 8–9) remain
   owner decisions.
8. **Discourse particles and tags** need an inventory from corrected captions; none is invented.

---

## §6 Sources

Read today (9 December 2026):
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md [V]
- FineWeb-2 `kea_Latn` file listing and parquet: https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2/tree/main/data/kea_Latn/train [V; counted]
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/ [V]
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use [V]
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs/raw/main/README.md [V]
- FLEURS `kea_cv` transcripts: https://huggingface.co/datasets/google/fleurs/tree/main/data/kea_cv [V; counted]
- APiCS CLDF licence: https://raw.githubusercontent.com/cldf-datasets/apics/master/LICENSE [V]
- Leipzig Corpora Collection API corpus list: https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora [V; no `kea`]
- GitHub repository search, UniversalDependencies organisation, "UD_Cape" [V; none]

Okiri documents used [V-doc]:
- `docs/curriculum/kea.md` (the map, including its APiCS AP30/AP32 readings of 8 December 2026)
- `docs/curriculum/can-do.md`; `docs/curriculum/README.md`; `docs/curriculum/notes/README.md`
- `docs/languages/kea.md` (§2 frequency plan, §4 speech routing)
- `docs/content-sources/by-language/african-creole.md` §8
- `docs/vocabulary-frequency-plan.md` §1

Cited through the map, not read today: Lang 2013 (APiCS 30); Swolkien 2013 (APiCS 32);
Baptista 2013 (APiCS 31); Lang et al. 2002 dictionary and 2012 grammar; Baptista 2002; Veiga
1982; Wikipedia "Cape Verdean Creole"; Afrobarometer 2025.
