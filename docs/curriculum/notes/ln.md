# Lingala (ln): teaching notes, completeness check and frequency plan

**Status:** author draft for session 8 (languages B) of the 24-hour push, 9 December 2026.
AI-written. No native-speaker review is assumed or promised: none exists for this work, and the
map's own header records the owner decision that there are no native or volunteer reviewers.
Two independent AI reviewer passes and their resolution are in
`docs/curriculum/reviews/ln.md` (resolver pass, 9 December 2026: 20 findings, all applied in
full or in part; see that file for what changed and what stays open). Written in the interim format of
`docs/curriculum/notes/README.md`, which was marked superseded by `docs/languages/STANDARD.md`
during this session; migration to that standard is a separate step (§5, item 1).

**Levels:** no Lingala CEFR or exam inventory exists. Placements follow the CEFR can-dos,
the balanced v2 frequency ranks and judgement; Bokamba & Bokamba 2004 (NALRC, *Tósolola na
Lingála*) is the nearest functional syllabus and was named but not read [V-doc map §2.3].

**Variety taught** (from the map, `docs/curriculum/ln.md` §1): everyday Kinshasa
(south-western) Lingala, five vowels, reduced noun-class concord, *-ko-* for the future only,
tone taught by ear and never typed. The formal register of news, church and print (seven
vowels, fuller concord, *-ko-* also for the present) is recognised from B1, understood at B2
and produced only at C1–C2 in prepared text. French insertion is part of the variety, taught
as normal Kinshasa speech with explicit norms (map §8).

**What was verified today (9 December 2026).**
- The map passes `validate.py` with **218 concepts** (207 before this session, 11 added), 202
  counted for level-up [V computed, `python3 docs/curriculum/validate.py docs/curriculum/ln.md`].
- The map's implementation list was **already** in ```` ```concepts ```` blocks when this
  session started (last committed in `ed4446f`); the task's premise that Swift blocks made
  `validate.py` fail was out of date. `docs/curriculum/README.md` still says it fails (§5, item
  2). The stale "Swift lines" text in map §13 is now marked superseded.
- Licences opened at the source today (§4, §6) [V]: the WAXAL dataset card
  (`google/WaxalNLP`), the FLEURS card, the FineWeb-2 card, the CSRC repackaging card, the
  `facebook/mms-1b-all` model card, the `facebook/omniASR-CTC-1B` model card and the
  `facebook/omnilingual-asr-corpus` card, the CC BY-SA 4.0 legal code and the ODC-By 1.0
  licence text.
- FrequencyWords has no Lingala list today (`content/2018/ln/ln_50k.txt` returns 404) [V].
- At the resolver pass, APiCS examples 60-173 and 60-135 were re-read at the source
  (https://apics-online.info/sentences/60-173, …/60-135) [V]: 60-173 gives the subjunctive
  ná-li-a against na-li-á (-í form, glossed PRS.PRF), and 60-135 glosses the complementiser
  as short *te*.
  GitHub rate-limited the other requests (HTTP 429), so the Omnilingual ASR GitHub LICENSE
  file itself was not read; its licence is taken from the Hugging Face model card [V].
- Ranks of individual forms in Okiri's balanced v2 Lingala list were read today from
  `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv` [V computed].

**Evidence tags.** [V] opened today at a source in §6; [V computed] computed today from a
named file; [V-doc] taken from an Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every grammar, usage and error claim in §2 and
§3 is [I] unless it carries another tag.** Where a claim restates the map, the map's row cites
APiCS (Meeuwis 2013, read for the map on 7 December) or a WAXAL count; those are tagged
[V-doc map] here, because this session did not reopen APiCS. Typical-error notes by native
language are [I] throughout: no learner-corpus evidence exists for Lingala as a foreign
language that I know of.

**No invented Lingala sentences.** Forms below are morphemes, particles, affixes, function
words and single citation forms, used as labels (`can-do.md` §3). Where an example would help,
the map cites an APiCS example number instead; content generation must use attested text only
(map §12, item 2).

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks the 11 concepts added to
the map today (map header, "Revision (9 Dec 2026, session 8)").

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | be, there is, location | `copula-to-be`, `having-and-there-is`, `preposition-na`, added: `locative-relational-nouns` | One "be" for identity, description and location; "have" = "be with" |
| G2 | Nominal marking | `noun-classes-and-plurals`, `supplementary-ba-plural`, `associative-plural-ba`, `no-articles-specific-reference`, `adjectives-after-noun`, `noun-derivation-and-class-shifts`, `formal-morphology-recognition`, `formal-concord-production` | No articles, no case, no gender; class concord is light in Kinshasa and full in the formal register |
| G3 | Pronouns, pro-drop | `independent-pronouns`, `subject-markers`, `possessive-na-pronoun`, `demonstratives-lingala`, `reflexive-mi`, `objects-after-the-verb` | Pro-drop through the subject prefix; no object prefixes in Kinshasa (map §5) |
| G4 | Verb agreement | `subject-markers`, `formal-morphology-recognition` | Person and animacy in Kinshasa; class agreement in formal Lingala |
| G5 | Present | `present-perfect-i`, `progressive-be-ko`, `habitual-aka`, `aspect-choice-present` | No single "present tense": -í, -aka and the progressive share it |
| G6 | Past / perfective | `past-aki`, `present-perfect-i`, `past-progressive`, `past-distinctions` | Finer pasts are B2 recognition (map §0, weakness 3) |
| G7 | Future | `future-ko`, `unmarked-verb-form`, `imminence-and-volition` | |
| G8 | Aspect | `progressive-be-ko`, `habitual-aka`, `past-progressive`, `aspectual-auxiliaries`, `aspect-choice-present`, `narrative-aspect-control` | |
| G9 | Negation | `negation-te`, `prohibitive`, `indefinites-and-negation` | One clause-final té; scope after the object |
| G10 | Questions | `questions-lingala`, `question-intonation`, `reported-questions-and-commands`, added: `yes-no-answers-and-tags` | Answers and tags were missing |
| G11 | Imperatives, hortatives | `imperative-lingala`, `subjunctive-hortative`, `prohibitive`, `polite-requests` | "let's" = subjunctive |
| G12 | Modality | `ability-and-obligation`, `likes-wants-needs`, `imminence-and-volition`, `modality-nuance`, `hedging-and-nuance` | Permission through the circumstantial "can" verb (named in the `ability-and-obligation` row since the resolver pass) |
| G13 | Comparison | `comparison-surpass`, added: `superlative-and-equality` | Superlative and equality were implicit only |
| G14 | Quantity | `numbers-time`, `ordinals-and-dates`, `degree-words`, added: `quantifiers-and-distributives` | No classifiers; "all, many, few, other, each" were missing |
| G15 | Space, motion | `preposition-na`, `travel-directions-vocab`, `places-transport-vocab`, added: `locative-relational-nouns` | Direction is in the motion verb; place in relational nouns + ya |
| G16 | Time | `days-and-time-words`, `numbers-time`, `time-and-purpose-clauses`, `ordinals-and-dates`, added: `duration-frequency-and-since` | Frequency, duration and "since" were missing |
| G17 | Coordination | `everyday-connectors` (re-described to name "or"), `preposition-na`, `inclusory-conjunction` | na never joins clauses |
| G18 | Adverbial clauses | `time-and-purpose-clauses`, `if-clauses`, `cause-and-consequence`, `concession-and-opposition`, `clause-chaining` | |
| G19 | Relatives | `relative-clauses-lingala`, `advanced-relative-clauses` | |
| G20 | Complements, reported speech | `that-clauses-and-reported-speech`, `reported-questions-and-commands` | No backshift |
| G21 | Conditionals | `if-clauses`, `counterfactual-conditions` | |
| G22 | Voice, valency | `passive-am`, `agentless-neuter`, `impersonal-they`, `applicative-el`, `causative-is`, `reciprocal-an`, `reversive-ol`, `combined-extensions`, `extension-stacking`, `experiencer-constructions` | The extension system is the B1–B2 centre |
| G23 | Mood | `subjunctive-hortative`, `modality-nuance` | No grammatical evidential; hearsay through `that-clauses-and-reported-speech` and `impersonal-they` |
| G24 | Non-finite forms | `infinitive-ko`, `infinitives-as-nouns`, `clause-chaining`, `aspectual-auxiliaries` | Consecutive verbs without a connector at C1 (`clause-chaining`); no full serial-verb system claimed |
| G25 | Information structure | `focus-nde`, `additive-focus-pe`, `verb-doubling-focus`, `clefts-and-highlighters`, `topic-fronting`, `information-structure-control` | |
| G26 | Word formation | `noun-derivation-and-class-shifts`, `word-building`, `iconic-reduplication`, `lexicalised-extensions`, `reversive-ol` | |
| G27 | Discourse particles | `spoken-fillers`, `vocatives-clicks-and-interjections`, `additive-focus-pe` | Restrictive kaka ("only") sits in `spoken-fillers` (rank 69 in balanced v2 [V computed]) |
| G28 | Cohesion, reference | added: `reference-tracking-yango`, `written-cohesion`, `clause-chaining`, `demonstratives-lingala` | yango is rank 7 in balanced v2 [V computed]. It is recognised from A1 as the inanimate free pronoun (`independent-pronouns`); its discourse uses are B1 |
| G29 | Honorific morphology | N/A as morphology: no polite pronoun or honorific verb form (APiCS F18 [V-doc map]). Respect is lexical and pragmatic: `respectful-address`, `polite-requests`, `respect-and-indirectness`, `public-speaking-and-ceremony` | |
| G30 | Literary, archaic, formal-written | `formal-register`, `formal-morphology-recognition`, `archaic-and-religious-lexicon`, `headline-and-announcement-style`, `broadcast-and-church-register` | Older missionary orthography is a note in `archaic-and-religious-lexicon` *(judgement)* |

### Pronunciation (P)

| # | Area | Covered by |
|---|---|---|
| P1 | Segments, hard contrasts | `vowels-and-open-syllables`, `prenasalised-consonants`, `open-and-close-e-o`, `french-sounds-in-loanwords` |
| P2 | Tone | `two-level-tones`, `lexical-tone-pairs`, `grammatical-tone`, `tone-in-connected-speech` |
| P3 | Connected speech | `tone-in-connected-speech`, `spoken-contractions`, `spoken-reductions` |
| P4 | Intonation | `question-intonation`, `emphatic-prosody`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound mapping, reading aloud | added: `alphabet-and-spelling-aloud`; `spoken-vs-written-lingala` (B1) |
| P6 | Regional accents | `variety-pronunciation`, `french-accented-lingala`, `open-and-close-e-o`, `social-meaning-of-variation` |

### Vocabulary (V)

| # | Area | Covered by | Note |
|---|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | 80 shared ids reused (map, companion change 6); added today: `clothing-vocab`, `alphabet-and-spelling-aloud`, `false-friends`, `science-environment-vocab`, `verb-noun-collocations` | Replaced by Lingala-specific ids with the same target: `likes-and-dislikes` → `likes-wants-needs`; `weather-vocab`, `nature-and-animals-vocab` → `weather-nature-vocab`; `places-town-vocab` → `places-transport-vocab`; `directions-vocab`, `travel-transport-vocab` → `travel-directions-vocab`; `days-months-seasons` → `days-and-time-words`; `common-adjectives` → `quality-words`; `shopping-money-vocab` → `market-money-vocab`; `online-transactions` → `mobile-money-and-online-transactions`; `leisure-sports-vocab` → `leisure-music-sport-vocab`; `technology-internet-vocab` → `technology-phone-vocab`; `housing-vocab`, `everyday-admin-vocab` → `housing-and-admin-vocab`; `idioms` → `everyday-idioms` (B2, not B1: idioms need attestation, map §12); `storytelling-and-anecdote` → `oral-storytelling-conventions`; `academic-lexicon` → `academic-and-administrative-lingala`; `proverbs-and-references` → `proverbs-recognition`, `proverbs-in-use`; `rare-and-literary-lexicon` → `archaic-and-religious-lexicon`; `literary-and-journalistic-register` → `broadcast-and-church-register`, `political-speech-register`; `regional-accents` → `variety-pronunciation`. **Left out with reason:** `professional-writing-register` (professional writing in Kinshasa is in French; formal written Lingala is `formal-concord-production`, `institutional-and-diplomatic-register`); `idiomatic-fluency` and `irony-and-understatement` (covered by `proverbs-in-use`, `wordplay-and-humour`, `respect-and-indirectness`, `expressive-intonation`) *(judgement)* |
| V2 | Cumulative lemma targets | Map §9: ~1,000 / 2,000 / 3,000 / 4,500 / 6,000 / 7,500+, plus the French-in-Kinshasa layer | Bands in §4.6 below |
| V3 | Word formation, collocation | `word-building`, `noun-derivation-and-class-shifts`, `lexicalised-extensions`, `iconic-reduplication`, added: `verb-noun-collocations` | |
| V4 | Culture-bound vocabulary | `family-vocab`, `respectful-address`, `food-drink-vocab`, `church-and-religion-vocab`, `music-and-lyrics-vocab`, `arts-culture-vocab` (sape), `kinshasa-slang-lexicon`, `market-money-vocab`, `mobile-money-and-online-transactions` | |

### Register (R)

| # | Area | Covered by |
|---|---|---|
| R1 | Address and politeness | `greetings-politeness`, `respectful-address`, `polite-requests`, `vocatives-clicks-and-interjections`, `respect-and-indirectness` |
| R2 | Spoken vs written, online | `spoken-contractions`, `informal-messages`, `spoken-vs-written-lingala`, `online-tone-and-register`, `written-cohesion` |
| R3 | Varieties, code-switching | `french-in-lingala-awareness`, `code-switching-norms`, `code-switching-in-practice`, `code-switching-as-strategy`, `code-switching-native-control`, `variety-pronunciation`, `lingala-varieties-lexicon`, `mediating-between-varieties`, `kinshasa-street-register`, `youth-language-awareness` |
| R4 | Strong language, taboo | `strong-language-awareness` (C1); a "words to avoid" note is carried from A2 in `informal-messages` (with the A2 feed policy) and at B2 in `kinshasa-street-register` *(judgement)* |

### Script and orthography (S)

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | added: `alphabet-and-spelling-aloud` (letters, ɛ/ɔ, optional accents, variants); `spoken-vs-written-lingala` (B1) |
| S2 | Typing and input | `alphabet-and-spelling-aloud`, `informal-messages`: learners type without tone marks and with e/o; the grader folds ɛ→e, ɔ→o and strips accents (`lingala-pilot.md` §8.1 [V-doc]) |
| S3 | Reading aids and fading | `alphabet-and-spelling-aloud` (the map row names the aid and its fade since the resolver pass): tone-marked forms (acute for high) shown as an audio-linked reading aid at A1–A2, faded from the start of B1 (a level trigger, not a pronunciation concept) *(judgement)* |

### Language-specific concepts beyond the checklist

- **Tone:** `two-level-tones`, `lexical-tone-pairs`, `grammatical-tone` (the subjunctive's
  high-tone subject prefix), `tone-in-connected-speech`, `emphatic-prosody`.
- **Noun classes and the ba- system:** `noun-classes-and-plurals`, `supplementary-ba-plural`,
  `associative-plural-ba`, `noun-derivation-and-class-shifts`, `word-building`.
- **Verb extensions:** `applicative-el`, `causative-is`, `reciprocal-an`, `passive-am`,
  `agentless-neuter`, `reversive-ol`, `combined-extensions`, `extension-stacking`,
  `lexicalised-extensions`.
- **The -í form and aspect choice:** `present-perfect-i`, `aspect-choice-present`.
- **Focus system:** `focus-nde`, `additive-focus-pe`, `verb-doubling-focus`,
  `clefts-and-highlighters`, `topic-fronting`.
- **Possession:** `connective-ya`, `possessive-na-pronoun`, `inclusory-conjunction`.
- **Reduplication and ideophones:** `iconic-reduplication`, `quantifiers-and-distributives`
  (distributive numerals), `ideophones-and-expressive-words`.
- **French in Lingala:** `french-in-lingala-awareness`, `french-nouns-in-lingala`,
  `french-verbs-in-lingala`, `french-sounds-in-loanwords`, `false-friends`, the four
  code-switching concepts.
- **Two grammars:** `formal-register`, `formal-morphology-recognition`,
  `formal-concord-production`, `dual-grammar-control`.
- **Paralinguistics:** `vocatives-clicks-and-interjections` (dental and bilabial clicks).
- **Not applicable to Lingala:** classifiers, case, grammatical gender, evidentials,
  honorific morphology, a separate script.

---

## §2 Grammar and usage notes, per concept

218 blocks, one per concept id, in implementation-list order (level, then category).

**Mastery and evidence (added at the resolver pass).** Every "Mastery" clause below is written
against the rule the app enforces (`ios/Okiri/Services/MasteryRule.swift` [V-doc]): correct
answers on **two different days**, with **both recognition and recall**, and for a grammar
concept **one productive use** (a typed answer or correct use in a Talk/Text scene). Say it is
practice and proves nothing. A concept on the recognition-only list (map §12 item 1, carried
to the bundle's `recognitionOnlyIds`) is mastered on recognition alone, on two days; a
recognition-only **grammar** concept also needs the FE-21 exemption. A block's own threshold
(for example "8 of 10") is added to its profile; it never replaces it.

**Default profile.** Every block uses the profile of its category: G for grammar, V for
vocabulary, P for pronunciation, F for phrasing and register at A1–B1, O for phrasing and
register at B2–C2, and R for the 15 recognition-only ids of map §12, whatever its category.
A block that names a profile says so. Where a block's Mastery clause names only understanding
("follows", "understands", "recognised"), that is its listening or reading threshold; the
profile's recall item, and for grammar its productive item, still apply.

| Profile | Used for | Lesson path evidence | Feed evidence today |
|---|---|---|---|
| G | grammar | recognition: choose-the-form; recall: typed gap fill; productive: typed answer in a frame that forces the form, or a scene target matched at morpheme level (`lingala-pilot.md` §8.2) | recognition by micro-lesson MCQ; recall and productive through concept-tagged quick checks that reuse the authored typed items (`curriculum-map.md` §2 gap 3, §3 status) |
| V | vocabulary | recognition: audio or picture choice; recall: typed form from gloss or picture; per lemma through the vocabulary model | the same, per lemma |
| P | pronunciation | audio choice (two recordings, pick one) for recognition; recall where a typed spelling can carry it; tone never typed | **lesson only** until audio-choice quick checks exist; not counted for level-up (D8) |
| F | phrasing, register (A1–B1) | recognition: pick the fitting turn; recall: typed turn or frame; scene target forms for the situation | recognition and recall as for G; scene targets wait for Talk/Text cards |
| O | phrasing, register and production tasks (B2–C2) | F, plus one open task scored on its machine-checkable parts (below) on two days | **lesson only** until the mediation format (g) and scene cards exist |
| R | recognition-only ids (map §12) | recognition on two days, from attested audio or text | micro-lesson MCQ; audio items lesson only |

**Profile O, the open-task check.** A pass needs all of: (1) the required target forms,
found by morpheme matchers; (2) the task's structural moves (for example claim, reason,
concession, close), each tagged by the checker; (3) every Lingala word form attested in the
§12 attestation lists, with no unattested proverb, idiom or slang; (4) the length or time
limit. Any AI judge checks only structure and target forms, **never Lingala naturalness or
quality**: no C1/C2-quality judgement exists without a native judge (map §12 item 3;
`lingala-pilot.md` §5.3). Items keep the experimental label; the label is not evidence.

**Item types and the feed.** Audio-choice items (tone, clicks, contractions, question
intonation, yes/no exchanges, "statement or question?") have no feed format today, nor do
free responses (B2–C2 mediation and open tasks). The concepts that today can be proved **on
the lesson path only** are: the 16 pronunciation concepts; `yes-no-answers-and-tags`,
`spoken-contractions`, `vocatives-clicks-and-interjections` (audio); and every B2–C2 concept
on profile O. This list is an engine dependency: audio-choice quick checks, the mediation
format (g) and Talk/Text scene cards (`curriculum-map.md` §3 item 0).

### A1

#### `noun-classes-and-plurals` · A1 · grammar
- **Form:** singular/plural prefix pairs mo-/ba- (people), mo-/mi-, li-/ma-, lo-/ma-, e-/bi-; class 9/10 nouns (often N-initial) with no number change [V-doc map].
- **Meaning and use:** every noun is stored with its pair; the plural is a prefix swap, not a suffix. In Kinshasa, agreement beyond the plural is light, so the class matters mostly for forming the plural.
- **Typical errors:** en, es, pt-BR, fr: adding a plural suffix or leaving the singular prefix on; fr: hunting for gender; zh-Hans, hi: dropping the plural where context gives number.
- **Teach and test:** two pairs at a time with frequent nouns (people first); sg/pl recall, sort-by-prefix, listening for the plural. Mastery: correct plurals on unseen nouns of a regular pair, and no plural forced on class 9/10.

#### `subject-markers` · A1 · grammar
- **Form:** one prefix per person and number on every verb (na-, o-, a-, to-, bo-, ba- in the frequency build's analysis [V-doc `lingala-frequency.md` §1.3]); a distinct third-person prefix for inanimate subjects (e-) [V-doc map].
- **Meaning and use:** the prefix is the subject; a free pronoun is added only for emphasis or contrast.
- **Typical errors:** en, fr, pt-BR: adding a free pronoun every time; all: using the animate prefix for things (the animacy split, not he/she).
- **Teach and test:** persons with one form (-í) first; transformation drills (change the subject), "who did it" listening. Mastery: correct prefix, including animate/inanimate, in short free answers.

#### `independent-pronouns` · A1 · grammar
- **Form:** one free pronoun for each of the six persons, plus the inanimate third-person *yango* (rank 7 in balanced v2 [V computed]); the third person thus splits animate and inanimate. Short forms of "I" and "it" in fast speech [V-doc map, WAXAL count].
- **Meaning and use:** emphasis, contrast, one-word answers, after na, and as objects. No polite "you": the plural is only rarely used for one person (APiCS F18 [V-doc map]).
- **Typical errors:** fr, es, pt-BR: using the plural as a polite singular (vous/usted logic); all: using the animate third person for objects.
- **Teach and test:** contrastive "me / you" chunks, answers to "who?"; recognise the short forms by ear before producing them; *yango* recognised as "it, that" from A1 (its discourse uses are B1, `reference-tracking-yango`). Mastery: pronouns used where emphatic or after na, not as default subjects.

#### `infinitive-ko` · A1 · grammar
- **Form:** ko- + root + final vowel; written joined or apart in informal text [V-doc `lingala-frequency.md` §1.3].
- **Meaning and use:** the dictionary form, and the form after "want to", "go to", auxiliaries and the prohibitive.
- **Typical errors:** all: confusing the infinitive ko- with the future marker -ko- (different slot: before the root after a subject prefix); en: dropping ko- after "want".
- **Teach and test:** every verb is introduced in the infinitive; recognise ko- in two positions (start of word vs after the subject prefix). Mastery: correct infinitive after "want", "go" and "must" in gap fills.

#### `copula-to-be` · A1 · grammar
- **Form:** one verb "be" (citation form with -zal-), contracted short forms with -za in everyday speech; the short third-person inanimate form outnumbers the full one about 3:1 in the map's WAXAL sample [V-doc map].
- **Meaning and use:** identity, description and location; may be left out only in the present.
- **Typical errors:** es, pt-BR: looking for a ser/estar split; fr, en: producing only the full form and not recognising the short form; hi: verb-final placement.
- **Teach and test:** short form first for listening, both forms accepted in writing; identity, description and location chunks. Mastery: recognises short and full forms in audio; uses the copula correctly in all three functions.

#### `having-and-there-is` · A1 · grammar
- **Form:** "be" + na ("be with") for possession; existence stated with no dummy subject (APiCS F64, F77 [V-doc map]).
- **Meaning and use:** owning, having children or time, and "there is / there are".
- **Typical errors:** en, fr, es, pt-BR: looking for a "have" verb or a dummy "there/il y a"; fr: literal *il y a* calques.
- **Teach and test:** chunk "be with" with family and objects; contrast with location ("be at"). Mastery: possession and existence produced without a dummy subject.

#### `present-perfect-i` · A1 · grammar
- **Form:** high-tone -í ending after the subject prefix and root (Brisard & Meeuwis 2009, via APiCS F51 [V-doc map]). After a vowel-final root it surfaces as a high final -á: na-li-á, ex. 60-173 [V, re-read today], so with those roots it is spelt like the subjunctive and the unmarked form.
- **Meaning and use:** on state verbs the present state ("know", "be afraid", "be tired"); on action verbs a past action whose result holds now. The central everyday form.
- **Typical errors:** en: reading it as "have done" only; fr: mapping it to the *passé composé*; es, pt-BR: using it for every past.
- **Teach and test:** state verbs first, as present-tense chunks; then action verbs with a visible result; contrast with -ákí at A2. Mastery: chooses -í for current states in free answers.

#### `progressive-be-ko` · A1 · grammar
- **Form:** "be" + infinitive, and the contracted -zo- form (802 tokens in the map's 43,693-token WAXAL sample [V-doc map]).
- **Meaning and use:** an action in progress now; also a habit limited in time (map `habitual-aka`).
- **Typical errors:** all: producing only the full form and failing to hear -zo-; zh-Hans: leaving the action unmarked.
- **Teach and test:** -zo- forms in listening first; production of either form accepted. Mastery: identifies -zo- in fast audio; describes what someone is doing.

#### `future-ko` · A1 · grammar
- **Form:** -ko- between subject prefix and root, the only tense marker before the root in Kinshasa Lingala [V-doc map, APiCS F43]. The contracted progressive -zo- (an aspect form, from "be" + ko-) also sits in that slot.
- **Meaning and use:** future plans and predictions. In formal Lingala -ko- also marks the present (B1 recognition, `formal-register`).
- **Typical errors:** all: confusing -ko- with the infinitive ko-; all: mishearing -zo- and -ko- in fast speech (same slot, one consonant apart); fr, es: using "go + infinitive" calques.
- **Teach and test:** contrast -zo- (now) and -ko- (later) in listening; plans for tomorrow. Mastery: correct future in short plans; the two ko's told apart.

#### `negation-te` · A1 · grammar
- **Form:** clause-final particle té after the verb and its object; the tense form is unchanged (APiCS F100, F101 [V-doc map]).
- **Meaning and use:** negating any clause; also the bare "no" answer (`yes-no-answers-and-tags`).
- **Typical errors:** fr: placing té right after the verb, before the object; en, es, pt-BR, hi: putting the negator before the verb; all: changing the tense in the negative.
- **Teach and test:** affirmative/negative pairs with an object present, so placement is tested; té also as the tag. Mastery: té placed after the object in free answers.

#### `questions-lingala` · A1 · grammar
- **Form:** yes/no by intonation only; question words for who, what, where, when, how, how many, why, at the start or in place; "when" and "how" built on nouns for "moment" and "manner" [V-doc map].
- **Meaning and use:** basic information exchange; in-place questions are frequent in speech.
- **Typical errors:** en: do-support calques; fr, es: inverting the verb; all: adding a question particle that does not exist.
- **Teach and test:** question-word chunks with answers; in-place and fronted orders both accepted. Mastery: asks and answers the six basic questions.

#### `connective-ya` · A1 · grammar
- **Form:** noun + ya + noun, owned thing first; ya invariable for noun class in Kinshasa [V-doc map]. ya is rank 1 in balanced v2 [V computed].
- **Meaning and use:** "of", and descriptions (a colour, the sex of an animal, a material).
- **Typical errors:** en: possessor-first order; fr: fine order but expects agreement in formal texts; all: using ya for pronoun possessors (see `possessive-na-pronoun`).
- **Teach and test:** "X of Y" chunks with family and objects. Mastery: correct order in description tasks.

#### `possessive-na-pronoun` · A1 · grammar
- **Form:** noun + na + independent pronoun (443 vs 5 against ya + pronoun in the map's WAXAL sample [V-doc map]); ya + pronoun for stand-alone "mine" and for contrast before the noun.
- **Meaning and use:** "my", "your", "our" in everyday speech.
- **Typical errors:** all: ya + pronoun by analogy with `connective-ya`; fr, es: pronoun before the noun.
- **Teach and test:** family members with the na pattern; "mine/yours" separately later. Mastery: na pattern used by default for pronoun possessors.

#### `demonstratives-lingala` · A1 · grammar
- **Form:** two-way contrast; demonstrative after the noun, before it for contrast; same stems as pronouns with a plural prefix [V-doc map]. The form oyo is rank 4 in balanced v2 [V computed].
- **Meaning and use:** pointing, choosing at the market, and introducing relatives (`relative-clauses-lingala`).
- **Typical errors:** en, fr, es: placing it before the noun by default; all: three-way systems imposed (es, pt-BR).
- **Teach and test:** pointing tasks with pictures; contrastive order heard, not drilled early. Mastery: correct post-nominal order.

#### `adjectives-after-noun` · A1 · grammar
- **Form:** adjective after the noun; a few change for plural, none for class in Kinshasa [V-doc map].
- **Meaning and use:** a small adjective set; many qualities are verbs or ya phrases.
- **Typical errors:** en, zh-Hans, hi: adjective before the noun; fr, es: agreement for gender.
- **Teach and test:** describe-the-picture; recognise quality verbs. Mastery: post-nominal order in descriptions.

#### `preposition-na` · A1 · grammar
- **Form:** one preposition na for with, and (between nouns only), at/in/to/from, by (agent); optional after motion verbs [V-doc map]. Rank 2 in balanced v2 [V computed].
- **Meaning and use:** the all-purpose link; direction comes from the verb, not the preposition.
- **Typical errors:** en, fr, es, pt-BR: joining clauses with na; all: looking for separate into/out of; reading: in unmarked informal text the 1sg subject prefix na- is often written detached, so it looks like the preposition na; it is resolved by position (directly before a verb root) [I].
- **Teach and test:** meaning-from-context tasks (with / at / and); a "never between clauses" contrast item. Mastery: na used for its noun-level functions, not clause linking.

#### `no-articles-specific-reference` · A1 · grammar
- **Form:** no articles; "one" or "other" after the noun for "a certain" [V-doc map].
- **Meaning and use:** definiteness from context; specific plurals with ba- at A2.
- **Typical errors:** fr, es, pt-BR, en: inserting a word for "the"; hi, zh-Hans: little interference.
- **Teach and test:** translation-recognition items where the article disappears. Mastery: no inserted article in free writing.

#### `imperative-lingala` · A1 · grammar
- **Form:** bare root + final vowel for one person; a plural form for several; softeners (map: plural and softening are *(judgement)*).
- **Meaning and use:** instructions, invitations to eat or sit, directions.
- **Typical errors:** all: using the bare imperative to elders (politeness is `polite-requests`, A2); fr: tu/vous imperative logic.
- **Teach and test:** classroom and taxi commands; singular vs plural. Mastery: correct number; softened form with an elder.

#### `locative-relational-nouns` · A1 · grammar
- **Form:** na + relational noun + ya + noun for inside, on top of, under, in front of, behind, beside (kati, likoló, nsé, liboso, sima, pembeni: ranks 15, 37, 451, 22, 188, 260 in balanced v2); place adverbs awa, wana, kuna (ranks 27, 17, 70) [V computed]. Added today.
- **Meaning and use:** where things and people are; liboso and sima also mean "before" and "after" in time [I].
- **Typical errors:** en, fr, es: looking for a single preposition ("in", "sur"); all: dropping ya; hi: postposition order.
- **Teach and test:** picture-location tasks (WAXAL-style descriptions are exactly this); listen-and-place. Mastery: produces the three-part pattern for five positions.

#### `yes-no-answers-and-tags` · A1 · grammar
- **Form:** the yes words (iyo and ee, [I]); in balanced v2 ee is rank 831 (perhaps as an interjection; its meaning there is unverified) and iyo is absent from the top 1,000 [V computed, corrected at the resolver pass]; té as "no", echo questions, and té? as a tag [I]. Added today.
- **Meaning and use:** answering and confirming; the tag invites agreement. Whether a negative question is answered by polarity or by agreement is unverified (§5).
- **Typical errors:** zh-Hans: answering by repeating the verb only; en: overusing the tag; all: confusing té the negator with the tag in listening.
- **Teach and test:** audio exchanges only, from attested sources; recognition before production. Interim attested sources until conversational captions are counted: the FSI *Lingala Basic Course* dialogues (US government work, public domain in the US [I], by analogy with FSI Swahili in `african-creole.md` §2.2 [V-doc]) and the CC BY 4.0 African Storybook Lingala books (`african-creole.md` §2.2 [V-doc]). Mastery: answers yes/no questions (typed recall of the answer word in a frame) and recognises the tag. Lesson path only today (audio). Not in the reading-unlock base set until items exist (map §13 companion item 3).

### A1 vocabulary

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core nouns and function words of daily life: people, things, here/there, all/some.
- **Size and band:** about 300 lemmas from ranks 1–500 of the radio-free ranking (§4.2), stem-grouped (§4.6). Frequent function words in this band whose grammar comes later (yango 7, ete 18, ndé 28, soki 35, kaka 69 [V computed]) are glossed as chunks here; their grammar is proved in their own concepts.
- **Entry data:** class pair (nouns), tone pattern from audio (not typed), French-loan flag, variant spellings (pe/mpe, o/u).
- **Teach and test:** frequency order within the concept; listening recognition first, recall second. Mastery: profile V per lemma; the concept is mastered at 90% recognition and 70% typed recall over a sample of the band, on two days *(judgement on the thresholds)*.

#### `numbers-time` · A1 · vocabulary
- **Scope:** Lingala numerals (after the noun) and the French numbers Kinshasa speakers use for prices, times, dates and phone numbers [V-doc map].
- **Size and band:** 1–10, tens, hundred, thousand in Lingala; French numbers as a recognition-plus-production set. Digits are not ranked in the frequency build [V-doc `lingala-frequency.md` §7].
- **Entry data:** which numerals take a class prefix [I], the French equivalent, typical context (price, time).
- **Teach and test:** prices and times in French first for survival, Lingala numerals for counting things. Mastery: understands a spoken price in either language.

#### `family-vocab` · A1 · vocabulary
- **Scope:** nuclear and extended kin, and kin terms used as respectful titles (mother, father, elder sibling) [V-doc map].
- **Size and band:** about 30 lemmas; kin terms are high-frequency in conversation, under-ranked in picture and news corpora [V-doc `lingala-frequency.md` §7].
- **Entry data:** class pair, title use, sex-neutral vs specific terms [I].
- **Teach and test:** family tree, then address use in `respectful-address`. Mastery: describes own family; recognises titles in greetings.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** everyday Congolese foods (staples, cassava leaves, fish), drinks, meals.
- **Size and band:** about 40 lemmas; some are prompt-skew in WAXAL (flagged in the build) [V-doc `lingala-frequency.md` §6].
- **Entry data:** class pair, French loans flagged, culture note for dishes.
- **Teach and test:** market and meal scenes; picture matching, ordering. Mastery: orders and names a meal.

#### `home-vocab` · A1 · vocabulary
- **Scope:** house, compound, rooms, everyday objects; many object names are French loans with ba-.
- **Size and band:** about 40 lemmas.
- **Entry data:** class pair or ba- plural, loan flag.
- **Teach and test:** room-and-object pictures with `locative-relational-nouns`. Mastery: describes where things are at home.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts; one word for hand/arm, one for finger/toe, one for body hair/feather (APiCS F112–114 [V-doc map]).
- **Size and band:** about 25 lemmas.
- **Entry data:** class pair; polysemy note keyed by native language.
- **Teach and test:** point-and-name; the polysemous words with pictures of both meanings. Mastery: names body parts; resolves hand/arm with ya when needed.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** a few basic colour terms; other colours as ya + noun or a French loan (APiCS F116 [V-doc map]). French colour loans are frequent in WAXAL (couleur 319, rouge 132, bleu 125) [V-doc `lingala-frequency.md` §3.1].
- **Size and band:** about 10 items, loans included.
- **Entry data:** native vs loan, the ya pattern.
- **Teach and test:** both systems accepted. Mastery: describes colours of clothes and objects.

#### `market-money-vocab` · A1 · vocabulary
- **Scope:** goods, prices, money, quantities, small units.
- **Size and band:** about 40 lemmas; thin in every corpus (the word for price is absent from the spoken build) [V-doc `lingala-frequency.md` §6], so ranks come later from captions.
- **Entry data:** loan flag, measure words used at the market [I].
- **Teach and test:** market role-plays (audio from captions). Mastery: understands and asks a price.

#### `places-transport-vocab` · A1 · vocabulary
- **Scope:** town places, taxi, bus, motorbike taxi, stops, basic directions.
- **Size and band:** about 40 lemmas; taxi, bus are loans (taxi 100, bus 125 in the spoken build) [V-doc `lingala-frequency.md` §3.1].
- **Entry data:** loan flag, Kinshasa-specific names flagged.
- **Teach and test:** taxi scenes; map tasks with `locative-relational-nouns`. Mastery: names destinations and asks the way.

#### `days-and-time-words` · A1 · vocabulary
- **Scope:** days, parts of the day, time words; lobí for both "yesterday" and "tomorrow", the tense decides, and lelo "today" [I; lelo rank 100 in balanced v2, V computed]. The stemmer groups the form lobi under the verb "say" (rank 196), so its rank is not usable [V computed].
- **Size and band:** about 25 items; days often said in French [I].
- **Entry data:** Lingala and French forms, the yesterday/tomorrow note.
- **Teach and test:** schedule tasks; the yesterday/tomorrow item paired with -ákí vs -ko-. Mastery: says when something happened or will happen.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the most frequent verbs, in the infinitive; polysemous ones (hear/smell) [V-doc map].
- **Size and band:** about 80 verbs from the radio-free ranking's stems (§4.2, §4.6).
- **Entry data:** infinitive, tone of root [I], extensions listed as linked lemmas.
- **Teach and test:** verb + -í and -zo- chunks; picture actions. Mastery: recognises the top 80 verbs in audio and produces 50.

#### `quality-words` · A1 · vocabulary
- **Scope:** the small set of true adjectives plus frequent describing verbs and ya phrases.
- **Size and band:** about 30 items.
- **Entry data:** adjective vs verb vs ya phrase; plural behaviour.
- **Teach and test:** describe-the-picture. Mastery: describes people and things with all three means.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** clothes, cloth (the pagne), shoes, colours of clothing; many items are French loans with ba- (robe 170, pantalon 111, chemise 93 in the spoken build) [V-doc `lingala-frequency.md` §3.1]. Added today.
- **Size and band:** about 25 items; over-ranked in WAXAL (picture prompts), so order by the radio-free ranking with its prompt-skew flags (§4.2).
- **Entry data:** native vs loan, ba- plural, the elamba (cloth, clothes) family (rank 549) [V computed].
- **Teach and test:** dress-the-person pictures; links to `arts-culture-vocab` (sape) at B2. Mastery: describes what someone is wearing.

### A1 pronunciation

#### `two-level-tones` · A1 · pronunciation
- **Contrast:** high vs low on every syllable; falls and rises are H+L and L+H on one syllable, never a third level (APiCS F120 [V-doc map]).
- **Scoring:** transcript-only today: tone cannot be scored, because ASR output and everyday spelling carry no tone. Pitch-contour view against native audio, no score (map §10.2).
- **Minimal-pair families:** two-syllable patterns HH, HL, LH, LL first.
- **Teach and test:** hear-and-choose (two recordings), contour imitation. Mastery: 80% on two-way tone discrimination items, on two days (profile P). **Release gate:** it is a prerequisite of `subjunctive-hortative` and `question-intonation`, so 40 concepts wait on it (A1 2, A2 5, B1 5, B2 9, C1 10, C2 9; Reviewer B4, re-computed at the resolver pass from the implementation list [V computed]). No ln A2 content ships until this concept has native-audio items on the lesson path; relaxing the edge is an owner decision (§5).

#### `lexical-tone-pairs` · A1 · pronunciation
- **Contrast:** words that differ only in tone, from the attested pairs (APiCS ex. 60-171–175 [V-doc map]).
- **Scoring:** audio choice only; never typed (map §12).
- **Minimal-pair families:** noun pairs, then verb roots.
- **Teach and test:** pick-the-picture from audio. Mastery: correct on the attested pairs.

#### `vowels-and-open-syllables` · A1 · pronunciation
- **Contrast:** five pure vowels, no nasal vowels, no schwa, no length; CV syllables, no codas (APiCS [V-doc map]).
- **Scoring:** transcript match for words; vowel quality by phoneme scoring later.
- **Minimal-pair families:** vowel-only word differences (by label), loan words fitted to CV.
- **Teach and test:** listen-and-repeat; English natives against gliding; French natives against nasalising. Mastery: no glides or reductions in read-aloud.

#### `prenasalised-consonants` · A1 · pronunciation
- **Contrast:** mb, nd, ng [ŋg], nz as single onsets (APiCS F118 [V-doc map]).
- **Scoring:** transcript match; later phoneme scoring on word-initial clusters.
- **Minimal-pair families:** word-initial prenasalised vs plain stop.
- **Teach and test:** word-initial drills; no epenthetic vowel before the nasal. Mastery: word-initial mb/nd said as one sound.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** statement vs yes/no question by melody alone (APiCS F103 [V-doc map]).
- **Scoring:** recognition items; production judged by ASR punctuation is unreliable, so no score *(judgement)*.
- **Minimal-pair families:** same clause as statement and question (from captions, attested only).
- **Teach and test:** "statement or question?" listening. Mastery: 80% on recognition, two days (profile P); lesson path only today.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter-to-sound mapping (one letter, one sound except mb/nd/ng/nz and ny), tone marks absent in everyday writing, ɛ/ɔ and accents in dictionaries and courses, spelling variants (pe/mpe, o/u, ndaku/ndako) [V-doc `lingala-frequency.md` §1.3, §7]; the detached 1sg prefix na- against the preposition na in unmarked informal text, resolved by position before a verb root [I]. Added today.
- **Scoring:** typed answers normalised (accents stripped, ɛ→e, ɔ→o) as `lingala-pilot.md` §8.1 [V-doc]; spelling-aloud items scored on the letter sequence.
- **Reading aid:** tone-marked forms (acute = high) shown with audio at A1–A2, faded from the start of B1 (a level trigger, named in the map row) *(judgement)*. Letter names said aloud are commonly French in Kinshasa [I].
- **Teach and test:** read-aloud of known words, dictation of names and addresses. Mastery: spells a name and an address aloud; reads unmarked text aloud at word level.

### A1 phrasing

#### `introducing-yourself` · A1 · phrasing
- **Situation:** meeting someone: name, origin, where you live, family, languages.
- **Frame by label:** greeting → name with "be" or "call" → origin with na → family with `possessive-na-pronoun`.
- **Register boundary:** add a kin title to an older person (`respectful-address`).
- **Teach and test:** scripted dialogue from attested captions, then personalised. Mastery: profile F; in a scene, a self-introduction that hits the target forms (name, origin with na, one family item with the na + pronoun possessive) on two days.

#### `likes-wants-needs` · A1 · phrasing
- **Situation:** saying what you like, want and need; one verb covers like, want and love (APiCS F67 [V-doc map]).
- **Frame by label:** that verb in -í + noun, or + infinitive for "want to".
- **Register boundary:** blunt "I want" to elders is softened at A2 (`polite-requests`).
- **Teach and test:** preference surveys, menu choices. Mastery: states three likes and one need.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** market, shop, taxi: asking a price, paying, giving a destination.
- **Frame by label:** greeting → "how much" question → number (often French) → thanks.
- **Register boundary:** greet before asking; a kin title to the seller [I] (hence the `respectful-address` prerequisite added at the resolver pass).
- **Teach and test:** role-play with attested audio: Okiri captions once counted; until then the FSI *Lingala Basic Course* dialogues and African Storybook Lingala (see `yes-no-answers-and-tags`). Mastery: profile F; scene targets greeting, the "how much" question and a number, on two days.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** a short post, greeting or reaction in a group chat; a simple form.
- **Frame by label:** greeting + one statement; emoji and French reactions are normal.
- **Register boundary:** spelling is free; no tone marks expected.
- **Teach and test:** write a greeting post; fill a form. Mastery: profile F; a two-line post containing a greeting and one statement with a correct subject prefix (matcher-checked), on two days.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a price, time, name or place from a sign or a person, often heard in French.
- **Frame by label:** "he/she says" + the item; numbers in French accepted.
- **Register boundary:** none at this level.
- **Teach and test:** listen-and-pass-on tasks. Mastery: relays one item correctly.

### A1 register

#### `greetings-politeness` · A1 · register
- **Situation:** greetings by time and relation, asking after health and family, thanks, leave-taking.
- **Frame by label:** greeting → health question → family question → reply; greeting is expected before business [I].
- **Register boundary:** extended greeting with elders; short forms among peers; French greetings common in town.
- **Teach and test:** audio from captions; sequencing tasks. Mastery: a full greeting exchange with an older person.

#### `respectful-address` · A1 · register
- **Situation:** addressing elders and strangers without a polite pronoun (APiCS F18 [V-doc map]).
- **Frame by label:** kin titles (mother, father, elder, uncle) as address terms; French titles in offices.
- **Register boundary:** a first name alone to an elder is rude [I].
- **Teach and test:** choose-the-address-form scenarios. Mastery: picks the right title for age and setting.

#### `french-in-lingala-awareness` · A1 · register
- **Situation:** hearing French words, numbers and phrases inside Lingala; loans are 3.3% of running words but sit in 44% of WAXAL utterances [V-doc `lingala-frequency.md` §3.1].
- **Frame by label:** French nouns with Lingala plurals; French numbers.
- **Register boundary:** French share varies with speaker and setting (map §8).
- **Teach and test:** recognition; French-native learners get the loans as known items. Mastery: understands Lingala speech with French insertions at A1 topics.

### A2

#### `past-aki` · A2 · grammar
- **Form:** -ákí after the root (extensions between root and -ákí) [V-doc map].
- **Meaning and use:** completed past events, as against -í, which foregrounds the present result.
- **Typical errors:** fr: mapping -í/-ákí to passé composé/passé simple; en: -ákí for "have done"; all: forgetting that extensions come before -ákí.
- **Teach and test:** "yesterday" narratives vs "it is done now" contrasts. Mastery: correct -ákí vs -í choice in 8 of 10 contexts.

#### `habitual-aka` · A2 · grammar
- **Form:** -aka ending; 362 habitual forms in the map's WAXAL sample, 74 of them "they call it …" [V-doc map].
- **Meaning and use:** repeated, discontinuous habits; how things are usually called or done.
- **Typical errors:** en, fr: using the progressive or -í for habits; all: hearing -aka as -ákí (tone and vowel).
- **Teach and test:** routines and "what do they call it" chunks. Mastery: habitual in routine descriptions.

#### `past-progressive` · A2 · grammar
- **Form:** past of "be" + infinitive [V-doc map].
- **Meaning and use:** "was doing" for background in stories.
- **Typical errors:** fr: imparfait for all background; en: overuse.
- **Teach and test:** background/foreground in picture stories. Mastery: one background clause in a short story.

#### `subjunctive-hortative` · A2 · grammar
- **Form:** final -a with a high tone on the subject prefix (APiCS ex. 60-140 [V-doc map]; ex. 60-173 ná-li-a [V, re-read today]); same spelling as the unmarked form, and, with vowel-final roots, as the -í form.
- **Meaning and use:** let's, so that, wishes, soft commands, "want someone to".
- **Typical errors:** all: not hearing it (tone only); fr, es, pt-BR: looking for conjunction triggers.
- **Teach and test:** audio-only recognition first. Typed answers cannot check the tone (the grader strips tone marks, `lingala-pilot.md` §8.1 [V-doc]), so productive evidence comes from context-forced frames ("let's", "so that", "want someone to") where only the subjunctive's spelling fits against -ko-, -í (consonant-final roots) or the infinitive; the tone itself is proved in `grammatical-tone` (audio). Mastery: profile G with those frames.

#### `prohibitive` · A2 · grammar
- **Form:** infinitive + té [V-doc map].
- **Meaning and use:** "don't …" to one or many.
- **Typical errors:** all: negating the imperative with té after the bare root; fr: ne… pas logic.
- **Teach and test:** sign and rule tasks. Mastery: correct prohibitive for five verbs.

#### `objects-after-the-verb` · A2 · grammar
- **Form:** objects as nouns or independent pronouns after the verb; no object prefixes in Kinshasa; both orders after "give" [V-doc map].
- **Meaning and use:** who does what to whom.
- **Typical errors:** fr, es, pt-BR: clitic pronoun before the verb; hi: object-before-verb order.
- **Teach and test:** pronoun replacement drills. Mastery: correct post-verbal pronoun objects.

#### `supplementary-ba-plural` · A2 · grammar
- **Form:** ba- added to a noun (singular or plural) for a specific/definite plural; not on nouns already in ba- [V-doc map].
- **Meaning and use:** "the (those) Xs"; very frequent with French loans.
- **Typical errors:** fr: using ba- for generic plurals; all: doubling ba-.
- **Teach and test:** specific vs generic contrasts with pictures. Mastery: ba- for specific plurals only.

#### `associative-plural-ba` · A2 · grammar
- **Form:** ba- + a person's name [V-doc map].
- **Meaning and use:** "X and co., X's group or family".
- **Typical errors:** all: reading it as a plural of the name.
- **Teach and test:** recognition in captions, then production with names. Mastery: understands and uses it with names.

#### `relative-clauses-lingala` · A2 · grammar
- **Form:** relative after the noun, introduced by the "this" form or nothing; gap for subject and object; resumptive na + pronoun for instruments [V-doc map].
- **Meaning and use:** identifying people and things.
- **Typical errors:** en: "who/which" calques; zh-Hans, hi: prenominal relatives.
- **Teach and test:** "the one who …" picture identification. Mastery: subject and object relatives in descriptions.

#### `comparison-surpass` · A2 · grammar
- **Form:** the verb "surpass" as main verb or as infinitive after the adjective (APiCS F42 [V-doc map]).
- **Meaning and use:** comparing people, prices, places.
- **Typical errors:** fr, es, pt-BR, en: "more … than" calques.
- **Teach and test:** compare-two-pictures. Mastery: comparative sentences with both patterns recognised.

#### `ability-and-obligation` · A2 · grammar
- **Form:** two "can" verbs (circumstantial, also "may" and permission; know-how); "must" with impersonal "it is necessary" + subjunctive; French faut in speech [V-doc map].
- **Meaning and use:** ability, permission, obligation. The "must" frame is taught as a chunk here; no `subjunctive-hortative` prerequisite was added, so as not to lengthen the tone chain (reviews D3).
- **Typical errors:** en, fr: one "can" for both; all: infinitive instead of subjunctive after "must".
- **Teach and test:** can/know-how contrasts; rules. Mastery: right "can" verb in context.

#### `reflexive-mi` · A2 · grammar
- **Form:** -mí- before the root [V-doc map].
- **Meaning and use:** "oneself"; distinct from the intensifier "himself".
- **Typical errors:** fr: se-verbs carried over where Lingala has none; all: confusing reflexive and intensifier.
- **Teach and test:** grooming verbs. Mastery: reflexive on five verbs.

#### `applicative-el` · A2 · grammar
- **Form:** -el- extension. In Kinshasa spelling the extensions show one shape; dictionaries and formal (seven-vowel) text show harmony variants with ɛ/ɔ after open-vowel roots (-ɛl-/-el- type). The grader folds ɛ→e and ɔ→o, so the variants are recognition only [I; to check against Meeuwis 2020 ch. 6, §5].
- **Meaning and use:** for/to someone, at a place, for a purpose.
- **Typical errors:** en, fr: adding a preposition instead of the extension.
- **Teach and test:** verb pairs base/applicative with pictures. Mastery: recognises and forms applicatives of taught verbs.

#### `causative-is` · A2 · grammar
- **Form:** -is- extension; many lexicalised causatives [V-doc map]. Harmony variants with ɛ/ɔ in dictionaries and formal text, recognition only, as in `applicative-el` [I].
- **Meaning and use:** make or let someone do; drifted meanings learnt as words.
- **Typical errors:** fr: faire + infinitive calque; all: over-generalising to lexicalised verbs.
- **Teach and test:** base/causative pairs. Mastery: forms causatives of taught verbs.

#### `reciprocal-an` · A2 · grammar
- **Form:** -an- extension.
- **Meaning and use:** "each other"; same form as the neuter at B1.
- **Typical errors:** fr: se + verb; en: "each other" phrase.
- **Teach and test:** pictures of mutual action. Mastery: reciprocal on five verbs.

#### `indefinites-and-negation` · A2 · grammar
- **Form:** generic noun + "one" for someone/something; with té for nobody/nothing; nanu … té "not yet" (7 of 12 nanu with té nearby in the map's sample [V-doc map]); "never", "no longer" *(judgement)*.
- **Meaning and use:** negative indefinites without special pronouns.
- **Typical errors:** fr, es, pt-BR: negative concord words (personne, nada) looked for; en: "anybody" calques.
- **Teach and test:** question-answer pairs (who came? nobody). Mastery: nobody/nothing/not yet produced.

#### `ordinals-and-dates` · A2 · grammar
- **Form:** ya + cardinal for ordinals, "first" special; dates often in French [V-doc map].
- **Meaning and use:** order, floors, dates.
- **Typical errors:** all: ordinal suffix calques.
- **Teach and test:** calendars and queues. Mastery: says and understands a date.

#### `french-nouns-in-lingala` · A2 · grammar
- **Form:** French noun + ba- plural, Lingala modifiers after it, Lingala pronunciation for many speakers [V-doc map].
- **Meaning and use:** everyday objects, jobs, technology.
- **Typical errors:** fr: French article and plural kept; en: English loans substituted.
- **Teach and test:** loan recognition and plural formation. Mastery: loans used with Lingala morphology.

#### `degree-words` · A2 · grammar
- **Form:** degree words after the adjective; mwâ "a bit" before it and before nouns (187 tokens in the map's sample [V-doc map]).
- **Meaning and use:** very, too, a bit, a little.
- **Typical errors:** en, fr: "very" before the adjective; all: mwâ after.
- **Teach and test:** grading tasks. Mastery: correct position of both kinds.

#### `inclusory-conjunction` · A2 · grammar
- **Form:** plural pronoun + na + other person ("we with Marie") (APiCS F20 [V-doc map]).
- **Meaning and use:** "Marie and I", "you and your brother".
- **Typical errors:** en, fr, es: "Marie and I" calque read as three people.
- **Teach and test:** count-the-people listening items. Mastery: produces and interprets the pattern.

#### `quantifiers-and-distributives` · A2 · grammar
- **Form:** nyonso "all", mingi "many/much", moke "few/little", mosusu "other/some" after the noun (ranks 49, 26, 93, 34 in balanced v2 [V computed]); repeated numeral for "one by one", "each" [I]. Added today.
- **Meaning and use:** quantity and distribution; mingi also "very" after verbs [I].
- **Typical errors:** fr, es, en: quantifier before the noun; all: plural agreement on the quantifier.
- **Teach and test:** count-and-share pictures. Mastery: four quantifiers in place.

#### `superlative-and-equality` · A2 · grammar
- **Form:** "surpass" + all/everyone for the superlative; lokola "like, as" (rank 75 [V computed]) and "the same" for equality [I]. Added today.
- **Meaning and use:** the best, the biggest, as big as, like.
- **Typical errors:** fr, es, en: "the most" calques; all: lokola misused as "because".
- **Teach and test:** ranking pictures. Mastery: superlative and equality in descriptions.

#### `duration-frequency-and-since` · A2 · grammar
- **Form:** mbala "time(s)" with numbers and mingi (rank 77); banda "since, from" (rank 320) [V computed]; "until" and durations with time nouns [I]. Added today.
- **Meaning and use:** how often, how long, since when; French time phrases common.
- **Typical errors:** en, fr: "for/depuis" calques; all: tense choice with "since" (-í vs progressive) [I].
- **Teach and test:** routines and timelines. Mastery: answers how often / how long / since when.

### A2 vocabulary

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, symptoms, doctor, pharmacy; many medical terms French.
- **Size and band:** about 40 items.
- **Entry data:** loan flag; experiencer pattern note (`experiencer-constructions`).
- **Teach and test:** pharmacy role-play. Mastery: describes a symptom.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** routine actions and household tasks.
- **Size and band:** about 40 items, mostly verbs.
- **Entry data:** verb infinitive, habitual -aka use.
- **Teach and test:** describe-your-day. Mastery: a routine in 6 steps.

#### `travel-directions-vocab` · A2 · vocabulary
- **Scope:** travel in and out of town, directions, landmarks (covers shared `directions-vocab` and `travel-transport-vocab`).
- **Size and band:** about 40 items.
- **Entry data:** motion verbs with built-in direction.
- **Teach and test:** route tasks on a map. Mastery: gives a 3-step direction.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character.
- **Size and band:** about 40 items.
- **Entry data:** adjective vs verb vs ya phrase.
- **Teach and test:** describe-a-person. Mastery: 5-line description.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** emotions and states, many as state verbs in -í.
- **Size and band:** about 30 items.
- **Entry data:** state verb flag, experiencer pattern.
- **Teach and test:** emotion faces; "how do you feel". Mastery: three feelings with -í.

#### `leisure-music-sport-vocab` · A2 · vocabulary
- **Scope:** music, dance, football, going out.
- **Size and band:** about 40 items; sport is a frequent loan (200 in the spoken build) [V-doc `lingala-frequency.md` §3.1].
- **Entry data:** loan flag.
- **Teach and test:** weekend-plans tasks. Mastery: talks about a hobby.

#### `jobs-vocab` · A2 · vocabulary
- **Scope:** jobs and workplaces, many French.
- **Size and band:** about 30 items.
- **Entry data:** loan flag, agent-noun prefix where native.
- **Teach and test:** who-does-what. Mastery: says own and family jobs.

#### `weather-nature-vocab` · A2 · vocabulary
- **Scope:** weather, rainy/dry seasons, river, animals; rain "falls" or "hits"; animal sex with ya (APiCS F65, F117 [V-doc map]).
- **Size and band:** about 40 items.
- **Entry data:** class pair, collocating verb.
- **Teach and test:** weather reports, animal pictures. Mastery: describes the weather.

### A2 pronunciation

#### `grammatical-tone` · A2 · pronunciation
- **Contrast:** (1) subjunctive vs the unmarked verb form: same spelling, subject-prefix tone only (the unmarked form is B2, `unmarked-verb-form`; recognition here) [V-doc map]; (2) subjunctive vs the -í form of vowel-final roots: the prefix tone and the final tone both differ (ná-li-a vs na-li-á, ex. 60-173 [V, re-read today]); with consonant-final roots the two are spelt differently, so they are not a tone pair; (3) complementiser te vs negator té (te, ex. 60-135 [V]) [V-doc map §10.2].
- **Scoring:** audio choice only; the scene judge never scores tone (`lingala-pilot.md` §8.2 [V-doc]).
- **Minimal-pair families:** prefix-tone-only (subjunctive / unmarked); prefix-and-final-tone (subjunctive / -í on vowel-final roots); te / té.
- **Teach and test:** "which meaning?" listening on attested pairs. Mastery: 75% over the three attested families, on two days (profile P); this carries the subjunctive's audio evidence.

#### `french-sounds-in-loanwords` · A2 · pronunciation
- **Contrast:** r (trilled or uvular), sh, zh in loans and names; adapted vs French-like pronunciation (APiCS F333 [V-doc map]).
- **Scoring:** both pronunciations accepted.
- **Minimal-pair families:** none; social contrast.
- **Teach and test:** recognition of both; note on social meaning. Mastery: understands loans in either pronunciation.

#### `open-and-close-e-o` · A2 · pronunciation
- **Contrast:** five vowels in Kinshasa vs seven (ɛ, ɔ) in north-western and formal Lingala; close o raised towards u in Kinshasa (APiCS F327 [V-doc map]).
- **Scoring:** recognition only (map §12); grader folds ɛ→e, ɔ→o.
- **Minimal-pair families:** none taught as meaningful in Kinshasa *(judgement)*.
- **Teach and test:** "which variety?" listening. Mastery: recognises both systems.

### A2 phrasing

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining short clauses: and, or, but, because, so, then, when; juxtaposition or pé, never na (APiCS F72 [V-doc map]). "Or" (to, rank 21 [V computed]) named in today's re-description.
- **Frame by label:** clause + connector + clause; French mais, donc frequent.
- **Register boundary:** French connectors are unmarked in speech; Lingala ones in formal text.
- **Teach and test:** join-the-sentences tasks with an explicit na trap. Mastery: 5 connectors in a short text, no na between clauses.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** suggesting, accepting, declining, fixing time and place.
- **Frame by label:** subjunctive "let's" → time/place → accept/decline with reason.
- **Register boundary:** declining an elder needs a reason and a title.
- **Teach and test:** chat-message tasks. Mastery: makes and declines an invitation politely.

#### `bargaining` · A2 · phrasing
- **Situation:** market haggling: offer, counter-offer, close.
- **Frame by label:** price question → reaction → counter-offer with numbers (often French) → agreement.
- **Register boundary:** joking and kin titles are normal; aggression is not [I].
- **Teach and test:** scripted then free role-play with caption audio. Mastery: reaches a price in a role-play.

#### `mobile-money-and-online-transactions` · A2 · phrasing
- **Situation:** paying, transferring, ordering by phone or online.
- **Frame by label:** mostly French technical terms in a Lingala frame.
- **Register boundary:** service messages are often French; Lingala for confirming with a person.
- **Teach and test:** follow-the-steps tasks. Mastery: completes a simulated transfer.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on the gist of a short text or announcement, including one heard in French.
- **Frame by label:** "they said that" + main point.
- **Register boundary:** none.
- **Teach and test:** listen-summarise-in-one-line. Mastery: main point relayed accurately.

#### `group-task-language` · A2 · phrasing
- **Situation:** asking opinions, suggesting, agreeing in a shared task.
- **Frame by label:** "what do you think?" → suggestion with subjunctive → agreement.
- **Register boundary:** deference to older group members.
- **Teach and test:** group-chat simulation. Mastery: three moves in a shared task.

### A2 register

#### `polite-requests` · A2 · register
- **Situation:** asking for things politely.
- **Frame by label:** subjunctive + title + courtesy word [V-doc map].
- **Register boundary:** bare imperatives to elders are rude [I].
- **Teach and test:** "rephrase politely" items. Mastery: polite request to an elder.

#### `informal-messages` · A2 · register
- **Situation:** texting: spelling variation, abbreviations, French mixed in.
- **Frame by label:** no tone marks; variant spellings accepted.
- **Register boundary:** chat spelling is not used in formal writing. **Words to avoid:** a short note on the strong words learners will meet in chats and in rumba and street-talk feed clips from A2, for recognition and avoidance only (attested items, never taught for use); the A2 feed policy carries the same note *(judgement)*.
- **Teach and test:** read real-style messages (attested only); write a reply. Mastery: profile F; a reply that answers the message's question with a correct subject prefix and té placement (matcher-checked), on two days.

#### `spoken-contractions` · A2 · register
- **Situation:** the short copula, -zo-, short pronouns, short "and/also" (735 vs 46) and "because" (52 vs 7) in the map's sample [V-doc map].
- **Frame by label:** short form ↔ full form pairs.
- **Register boundary:** full forms in formal register (B1).
- **Teach and test:** match short to full; dictation from fast audio. Mastery: understands contracted speech at A2 topics.

#### `vocatives-clicks-and-interjections` · A2 · register
- **Situation:** calling someone (optional vocative particle after the name); dental click for disapproval, bilabial click for attention (APiCS F108 [V-doc map]).
- **Frame by label:** audio only.
- **Register boundary:** the dental click can be rude to elders [I].
- **Teach and test:** recognise the meaning of each click in audio. Mastery: profile R (recognition only, map §12 since the resolver pass); lesson path only (audio).

### B1

#### `passive-am` · B1 · grammar
- **Form:** -am- extension; agent with na; some passives are everyday words ("be born") [V-doc map].
- **Meaning and use:** promoting the patient; less frequent in speech than `impersonal-they` [I].
- **Typical errors:** en, fr, es: "be + participle" calques; all: forgetting na for the agent.
- **Teach and test:** active/passive pairs from news captions. Mastery: forms passives of taught verbs; understands agent na.

#### `agentless-neuter` · B1 · grammar
- **Form:** -an- with neuter meaning, same shape as the reciprocal [V-doc map].
- **Meaning and use:** "be known", "be visible": affected subject, no agent possible.
- **Typical errors:** all: reading every -an- as "each other".
- **Teach and test:** disambiguation items (reciprocal or neuter?). Mastery: 80% on disambiguation.

#### `impersonal-they` · B1 · grammar
- **Form:** active verb with the third-person plural subject prefix for "people in general" [V-doc map].
- **Meaning and use:** the everyday alternative to the passive; also hearsay "they say".
- **Typical errors:** en, fr: forcing a passive; fr: "on" mapped to a pronoun.
- **Teach and test:** rewrite passives as "they" forms. Mastery: uses "they" for unknown agents.

#### `reversive-ol` · B1 · grammar
- **Form:** -ol- pairs learnt lexically (open/close and similar; 11 tokens of a reversive "open" in the map's sample [V-doc map]); -ɔl- spellings in dictionaries and formal text, recognition only (`applicative-el`) [I].
- **Meaning and use:** undoing an action; not productive.
- **Typical errors:** all: over-generalising -ol- to new verbs.
- **Teach and test:** pair cards. Mastery: knows the taught pairs.

#### `combined-extensions` · B1 · grammar
- **Form:** two extensions on one verb, fixed order; reflexive + causative; passive inside the progressive [V-doc map].
- **Meaning and use:** "get oneself …-ed", "do for someone each other" type meanings.
- **Typical errors:** all: wrong order; en, fr: adding prepositions as well.
- **Teach and test:** build-the-verb tasks with known roots. Mastery: correct order on taught combinations.

#### `focus-nde` · B1 · grammar
- **Form:** highlighter ndé after the focused phrase (rank 28 in balanced v2 [V computed]; 161 in the map's sample [V-doc map]); a focused object moves to the front, a focused subject stays.
- **Meaning and use:** contrast and correction ("it is X that …").
- **Typical errors:** en, fr: clefts calqued word for word; all: placing ndé before the phrase.
- **Teach and test:** "who/what exactly?" answer tasks. Mastery: focus on subject and object correctly placed.

#### `additive-focus-pe` · B1 · grammar
- **Form:** pé (mpe in full; ranks 6 and 11 [V computed]) before or after the focused word; subject focus needs a pronoun subject [V-doc map].
- **Meaning and use:** "also, too".
- **Typical errors:** all: pé on a prefix-only subject; fr: aussi position calque.
- **Teach and test:** "me too" exchanges. Mastery: "also" on subject and object.

#### `if-clauses` · B1 · grammar
- **Form:** sókí (rank 35 [V computed]) for "if" and "whether"; French si in speech [V-doc map].
- **Meaning and use:** real and hypothetical conditions.
- **Typical errors:** fr, es: tense-sequence rules imported; en: will in the if-clause.
- **Teach and test:** plan-with-conditions tasks. Mastery: real conditions produced; hypothetical recognised.

#### `that-clauses-and-reported-speech` · B1 · grammar
- **Form:** complementiser in a short form te (APiCS ex. 60-135 [V, re-read today]) and a full form ete (rank 18 [V computed]), or none; direct quotation common; no backshift [V-doc map]. Only the short te is homographic with the negator té, and the two differ by tone, not spelling (map §10.2, `grammatical-tone`); unaccented te is rank 8 in balanced v2 and pools both [V computed].
- **Meaning and use:** reporting speech, thought, knowledge; "seem" via "think".
- **Typical errors:** en, fr: backshifting tenses; all: reading the short complementiser te as the negator in unmarked text (a clause-initial te after a verb of saying is "that"; a clause-final té is "not") *(judgement)*.
- **Teach and test:** report-what-she-said tasks. Mastery: reports a statement without backshift.

#### `time-and-purpose-clauses` · B1 · grammar
- **Form:** when, before, after, until; "so that" + subjunctive [V-doc map]; mpo/mpona (ranks 24, 19 [V computed]) for purpose and cause [I].
- **Meaning and use:** sequencing and purpose.
- **Typical errors:** fr: pour que with indicative; all: infinitive where subjunctive is needed.
- **Teach and test:** timeline and purpose tasks. Mastery: purpose with subjunctive.

#### `imminence-and-volition` · B1 · grammar
- **Form:** constructions for "about to", "nearly", overlapping with "want" (Meeuwis 1997, not read [V-doc map]).
- **Meaning and use:** something is on the point of happening.
- **Typical errors:** all: reading "want" literally for inanimate subjects.
- **Teach and test:** recognition from captions, then choose-and-type the construction in "about to" frames. Mastery: profile G; recognition of imminence readings plus typed recall and one productive use in a frame where only "about to" fits.

#### `noun-derivation-and-class-shifts` · B1 · grammar
- **Form:** class prefixes deriving agent, abstract and instrument nouns from verbs; class shifts that change meaning [V-doc map].
- **Meaning and use:** vocabulary expansion; abstract nouns of news.
- **Typical errors:** all: wrong prefix for the derived type.
- **Teach and test:** verb → noun derivation with known roots. Mastery: profile G; recognition (meaning of derived nouns), typed recall of the derived noun from a known verb, and one productive use, all only for derived forms attested in the frequency list or captions.

#### `french-verbs-in-lingala` · B1 · grammar
- **Form:** French verbs inside Lingala verb frames (Lingala prefixes and tense/aspect) [V-doc map].
- **Meaning and use:** technical and modern actions.
- **Typical errors:** fr: conjugating in French; en: English verbs substituted.
- **Teach and test:** recognition then production with attested verbs only. Mastery: profile G; recognises French verbs in Lingala frames and types one attested French verb with the right Lingala prefix and tense in a frame.

#### `iconic-reduplication` · B1 · grammar
- **Form:** repeated word or root for intensity or repetition; only iconic uses (APiCS [V-doc map]).
- **Meaning and use:** emphasis, repetition.
- **Typical errors:** all: reduplicating for plural.
- **Teach and test:** recognition with attested items, then typed recall. Mastery: profile G; interprets reduplicated forms, and types an attested reduplicated form in an intensity or repetition frame (never for plural).

#### `experiencer-constructions` · B1 · grammar
- **Form:** "I like X" or "X pleases me" (causative); "I feel pain in the head" or "the head hurts me" (APiCS F66–68 [V-doc map]).
- **Meaning and use:** feelings and pain.
- **Typical errors:** es, pt-BR: gustar-type calques where Lingala uses the experiencer subject; en: "I have pain".
- **Teach and test:** doctor and preference tasks with both patterns. Mastery: both patterns recognised; one produced.

#### `reference-tracking-yango` · B1 · grammar
- **Form:** the discourse uses of yango (rank 7 in balanced v2 [V computed]), the inanimate free pronoun already recognised from A1 (`independent-pronouns`): anaphora across sentences ("that one, the aforementioned"), and the fixed links for "that is why", yango wana (wana rank 17) and yango ndé [I]. Added today; re-described at the resolver pass.
- **Meaning and use:** pointing back across sentences; the backbone of cohesion in speech and news.
- **Typical errors:** en, fr: repeating the full noun or using a subject pronoun where yango is expected; all: reading yango as a person.
- **Teach and test:** "what does yango refer to?" items on attested passages; summary tasks. Mastery: profile G; resolves yango correctly in 8 of 10 passages, plus typed recall and one productive use of a "that is why" link in a cause-result frame.

### B1 vocabulary

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** work, school, university; mostly French terms.
- **Size and band:** about 60 items.
- **Entry data:** loan flag; Lingala coinages where attested.
- **Teach and test:** CV and timetable tasks. Mastery: talks about work or study.

#### `technology-phone-vocab` · B1 · vocabulary
- **Scope:** phones, internet, social media, much of it French (covers shared `technology-internet-vocab`).
- **Size and band:** about 40 items.
- **Entry data:** loan flag; French verbs in Lingala frames.
- **Teach and test:** phone-problem tasks. Mastery: explains a phone problem.

#### `news-and-public-life-vocab` · B1 · vocabulary
- **Scope:** politics, society, events in news; about 43 of the balanced v2 top 500 are news-skew [V-doc `lingala-frequency.md` §8.5].
- **Size and band:** about 80 items, recognition first.
- **Entry data:** skew flag, formal-register flag.
- **Teach and test:** headline matching. Mastery: follows a headline.

#### `music-and-lyrics-vocab` · B1 · vocabulary
- **Scope:** rumba and gospel lyric vocabulary.
- **Size and band:** about 60 items; web lyric pages skew the web list [V-doc `lingala-frequency.md` §5.2].
- **Entry data:** register (lyrical, churchly), attestation source.
- **Teach and test:** lyric gap-fills from licensed clips only. Mastery: understands a chorus.

#### `church-and-religion-vocab` · B1 · vocabulary
- **Scope:** church vocabulary for recognition; religious sites were 18% of web documents before filtering [V-doc `lingala-frequency.md` §5.2].
- **Size and band:** about 50 items.
- **Entry data:** register flag (churchly), recognition-first.
- **Teach and test:** sermon-excerpt recognition. Mastery: follows announcements in church settings.

#### `housing-and-admin-vocab` · B1 · vocabulary
- **Scope:** renting, services, offices, forms (covers shared `housing-vocab`, `everyday-admin-vocab`).
- **Size and band:** about 50 items, French-heavy.
- **Entry data:** loan flag.
- **Teach and test:** rent-a-room tasks. Mastery: handles a rental conversation.

#### `false-friends` · B1 · vocabulary
- **Scope:** French words used in Kinshasa Lingala with shifted or narrower meanings, keyed by native language (French natives first). Added today.
- **Size and band:** open; only meanings attested in Okiri's captions are taught (map §12) *(judgement)*.
- **Entry data:** French meaning, Kinshasa meaning, attestation reference.
- **Teach and test:** meaning-in-context choice. Mastery: picks the Kinshasa meaning in context.

### B1 pronunciation

#### `tone-in-connected-speech` · B1 · pronunciation
- **Contrast:** tone spreading and stability across words (Meeuwis 2020 ch. 2 topic only [V-doc map]).
- **Scoring:** audio choice on attested phrase pairs (pick the phrase you heard, or "same or different tone?"); shadowing with contour view is practice, not scored.
- **Minimal-pair families:** phrase pairs from captions.
- **Teach and test:** shadowing of attested phrases, then audio discrimination. Mastery: 75% on phrase-pair discrimination, on two days (profile P); carries cando.b1.phonology's scored evidence.

### B1 phrasing

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and asking opinions, agreeing, disagreeing.
- **Frame by label:** "think that" + clause; "what do you think?".
- **Register boundary:** open disagreement with elders is softened (B2).
- **Teach and test:** opinion prompts. Mastery: opinion with one reason.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling events in order.
- **Frame by label:** -ákí events + time links (then, after, when).
- **Register boundary:** none.
- **Teach and test:** picture-story telling. Mastery: 6-event story in order.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** reasons and results.
- **Frame by label:** because, that is why (yango-based), so.
- **Register boundary:** French donc and parce que in speech.
- **Teach and test:** why-chains. Mastery: two causes and a result.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** saying what is wrong, asking for a fix.
- **Frame by label:** problem → past event → request with subjunctive.
- **Register boundary:** indirectness with superiors (B2).
- **Teach and test:** complaint role-plays. Mastery: complains and gets a fix.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** wishes, intentions, plans.
- **Frame by label:** -ko- future, "want to", if-clauses.
- **Register boundary:** religious formulas for wishes are common [I].
- **Teach and test:** plan-your-year task. Mastery: three plans with a condition.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** commenting and replying in detail.
- **Frame by label:** reaction + opinion + reason.
- **Register boundary:** Lingala/French mixing is normal online.
- **Teach and test:** reply-to-a-post. Mastery: a reasoned reply.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on information from a clear text.
- **Frame by label:** reported speech + main points.
- **Register boundary:** none.
- **Teach and test:** summarise a story card. Mastery: accurate 3-point summary.

#### `checking-understanding` · B1 · phrasing
- **Situation:** repeating back, asking for clarification.
- **Frame by label:** echo questions, "you mean …?".
- **Register boundary:** polite clarification with elders.
- **Teach and test:** clarification dialogues. Mastery: clarifies a misunderstanding.

#### `informal-go-between` · B1 · phrasing
- **Situation:** passing on in Lingala what someone said in French.
- **Frame by label:** reported speech, simplifications.
- **Register boundary:** keep French terms the listener knows.
- **Teach and test:** French audio → Lingala relay. Mastery: relays the gist accurately.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** fillers and discourse words ("like this", "so", "only", "really"; French bon, donc) [V-doc map]; kaka "only" rank 69, bongo rank 59 [V computed].
- **Frame by label:** turn-initial and turn-final fillers.
- **Register boundary:** fewer in formal register.
- **Teach and test:** "what does this filler do?" items. Mastery: recognises and uses three fillers.

### B1 register

#### `formal-register` · B1 · register
- **Situation:** recognising news, church and print: fuller concord, -ko- for present, full forms, formal words [V-doc map]. Recognition only (map §12).
- **Frame by label:** short ↔ full form pairs; concord markers.
- **Register boundary:** not produced before C1.
- **Teach and test:** "street or formal?" listening. Mastery: recognition.

#### `spoken-vs-written-lingala` · B1 · register
- **Situation:** how written Lingala varies: spelling variants, no tone marks, contractions written or not.
- **Frame by label:** variant tables (pe/mpe, eza/ezali) [V-doc `lingala-frequency.md` §7].
- **Register boundary:** formal print uses fuller forms.
- **Teach and test:** match variants. Mastery: reads variants without stalling.

#### `code-switching-norms` · B1 · register
- **Situation:** when French insertion is natural, marked or signals social position.
- **Frame by label:** numbers, times, technical words unmarked; whole French clauses marked (map §8).
- **Register boundary:** rural, church and elder settings want less French.
- **Teach and test:** "natural or marked?" judgements. Mastery: 80% agreement with map §8 rules.

### B2

#### `verb-doubling-focus` · B2 · grammar
- **Form:** the verb repeated as an infinitive for contrastive focus on the action; impossible in time clauses [V-doc map].
- **Meaning and use:** "she LENT it (not gave)".
- **Typical errors:** en, fr: stress or a cleft instead; all: doubling in a time clause.
- **Teach and test:** contrast-correction items with attested audio. Mastery: recognises and produces doubling for contrast.

#### `clefts-and-highlighters` · B2 · grammar
- **Form:** subject and object clefts; "it is … that" built on the inanimate pronoun + ndé; choice of highlighter [V-doc map].
- **Meaning and use:** strong focus in argument and news.
- **Typical errors:** fr: c'est … que calqued with the wrong pronoun; all: overuse.
- **Teach and test:** choose-the-highlighter tasks. Mastery: appropriate cleft in argument.

#### `topic-fronting` · B2 · grammar
- **Form:** topic fronted with a resumptive pronoun; contrastive pronoun-first possessive [V-doc map].
- **Meaning and use:** organising talk by topic, distinct from focus.
- **Typical errors:** all: confusing topic with focus; dropping the resumptive.
- **Teach and test:** topic vs focus judgement items. Mastery: correct choice in 8 of 10.

#### `advanced-relative-clauses` · B2 · grammar
- **Form:** relatives on instruments, places, times (resumptive na + pronoun, or applicative verb); headless relatives; nested relatives [V-doc map].
- **Meaning and use:** dense description and argument.
- **Typical errors:** en, fr: "where/when" calques; all: missing the resumptive.
- **Teach and test:** combine-the-sentences. Mastery: place and instrument relatives produced.

#### `counterfactual-conditions` · B2 · grammar
- **Form:** unreal and past-unreal conditions; "even if" with ata [V-doc map]; the exact TAM combination is not documented in sources read *(judgement)*.
- **Meaning and use:** regret, speculation, concession.
- **Typical errors:** fr, es: conditional mood looked for.
- **Teach and test:** recognition from captions first. Mastery: understands past-unreal conditions; produces "even if".

#### `reported-questions-and-commands` · B2 · grammar
- **Form:** indirect questions with sókí or a question word; reported commands with subjunctive [V-doc map].
- **Meaning and use:** relaying questions and requests.
- **Typical errors:** en: backshift; all: infinitive for reported commands.
- **Teach and test:** relay-the-question tasks. Mastery: both types reported correctly.

#### `extension-stacking` · B2 · grammar
- **Form:** applicative + passive, causative + applicative, reciprocal + applicative, causative + passive; attested orders only [V-doc map].
- **Meaning and use:** beneficiary as subject, and other complex valency.
- **Typical errors:** all: unattested orders.
- **Teach and test:** decompose-the-verb tasks, then build-the-verb. Mastery: profile G; analyses stacked verbs in news text, types the stacked form of a taught verb from its parts, and uses one attested stacked form in a frame (only attested orders and forms).

#### `aspect-choice-present` · B2 · grammar
- **Form:** -í vs -aka vs progressive for present reference [V-doc map].
- **Meaning and use:** continuous state, discontinuous habit, time-limited habit; speaker's view.
- **Typical errors:** all: one form for everything; fr: présent mapped to the progressive.
- **Teach and test:** choose-the-form with context. Mastery: 80% appropriate choice.

#### `past-distinctions` · B2 · grammar
- **Form:** past habitual, recent vs remote past, past before past, some by tone (Meeuwis 1995, not read [V-doc map]). Recognition only.
- **Meaning and use:** finer time reference in narrative.
- **Typical errors:** all: forcing English/French tense distinctions.
- **Teach and test:** recognition from captions. Mastery: recognition; needs the FE-21 exemption (map §12).

#### `unmarked-verb-form` · B2 · grammar
- **Form:** no tense marker; signals an unconditional future (APiCS [V-doc map]).
- **Meaning and use:** certainty, promises.
- **Typical errors:** all: confusing it with the subjunctive (tone) or the -ko- future.
- **Teach and test:** audio discrimination. Mastery: profile R. Recognition only (map §12 since the resolver pass): it is spelt like the subjunctive, so a typed answer cannot show it was meant; as a grammar id it needs the FE-21 exemption.

#### `aspectual-auxiliaries` · B2 · grammar
- **Form:** begin, finish, keep on + infinitive; still and already; nanu (rank 371 [V computed]) [V-doc map].
- **Meaning and use:** phase of an action.
- **Typical errors:** fr: déjà/encore calques.
- **Teach and test:** timeline items. Mastery: four auxiliaries used.

#### `infinitives-as-nouns` · B2 · grammar
- **Form:** infinitive as subject, object, after ya; verb-derived abstract nouns [V-doc map].
- **Meaning and use:** argument and headlines.
- **Typical errors:** en: gerund calques with -ing logic.
- **Teach and test:** nominalise-the-sentence. Mastery: infinitive used as a noun.

#### `formal-morphology-recognition` · B2 · grammar
- **Form:** class concord on adjectives, connectives and demonstratives; -ko- for present (APiCS F328 [V-doc map]). Recognition only.
- **Meaning and use:** understanding news and church Lingala.
- **Typical errors:** all: reading -ko- as future in formal text.
- **Teach and test:** formal-text comprehension. Mastery: comprehension; needs the FE-21 exemption.

### B2 vocabulary

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** bulletin vocabulary: politics, security, health campaigns, economy, sport results.
- **Size and band:** about 150 items from the web and FLEURS columns (radio-free, §4.2) until the radio is re-transcribed with a commercially licensed model; news-skew flags from `lingala-frequency.md` §8.5 [V-doc].
- **Entry data:** news-skew flag, French loan flag.
- **Teach and test:** bulletin comprehension. Mastery: follows a bulletin item.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** government, elections, rights, churches in public life.
- **Size and band:** about 100 items.
- **Entry data:** partisan-sensitivity flag *(judgement)*.
- **Teach and test:** article reading. Mastery: discusses a social issue.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** trade, prices, wages, informal economy, mobile money.
- **Size and band:** about 80 items.
- **Entry data:** loan flag.
- **Teach and test:** market-economy discussion. Mastery: explains a price rise.

#### `word-building` · B2 · vocabulary
- **Scope:** class prefixes as word-building; diminutive mwâ; guessing words from root + prefix [V-doc map].
- **Size and band:** productive patterns, not a list.
- **Entry data:** root links in the lexicon.
- **Teach and test:** guess-the-meaning items. Mastery: 70% correct guesses.

#### `lexicalised-extensions` · B2 · vocabulary
- **Scope:** extended verbs with drifted meaning, learnt as their own lemmas linked to the base [V-doc map §9 counting rule].
- **Size and band:** about 60 items.
- **Entry data:** base verb, extension, drift note.
- **Teach and test:** pair cards. Mastery: knows the taught set.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** rumba, gospel, theatre, dance, fashion and the sape, film and TV.
- **Size and band:** about 80 items.
- **Entry data:** culture note.
- **Teach and test:** culture articles and clips. Mastery: discusses an artist.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** public-health campaigns, river and forest, floods and erosion, climate, basic science; mostly French in a Lingala frame. Added today.
- **Size and band:** about 60 items from the news-skew forms of the web and FLEURS columns (radio-free, §4.2) [V-doc `lingala-frequency.md` §8.5 for the flags].
- **Entry data:** loan flag; Lingala coinages only where attested.
- **Teach and test:** health-campaign and environment news items. Mastery: follows a health-campaign announcement.

### B2 pronunciation

#### `spoken-reductions` · B2 · pronunciation
- **Contrast:** contractions, dropped syllables and vowel merging across words in fast speech.
- **Scoring:** dictation from fast audio, transcript scored.
- **Minimal-pair families:** reduced vs full phrases (attested).
- **Teach and test:** talk-show dictation. Mastery: 80% dictation accuracy on reduced phrases.

#### `emphatic-prosody` · B2 · pronunciation
- **Contrast:** stress and pitch for emphasis while keeping lexical tones (APiCS ex. 60-151 comment [V-doc map]).
- **Scoring:** none automated; imitation with contour view.
- **Minimal-pair families:** neutral vs emphatic versions.
- **Teach and test:** shadowing. Mastery: 75% on attested emphatic-against-neutral audio pairs, on two days (profile P); shadowing is practice, self-assessed.

#### `variety-pronunciation` · B2 · pronunciation
- **Contrast:** Brazzaville, north-western and formal pronunciations: seven vowels, less o-raising, French-like phonology.
- **Scoring:** recognition only.
- **Minimal-pair families:** variety pairs of the same word.
- **Teach and test:** "which variety?" listening. Mastery: recognition.

### B2 phrasing

#### `argument-connectors` · B2 · phrasing
- **Situation:** linking an argument; Lingala and French connectors (kasi rank 16 vs French mais [V computed; V-doc map]).
- **Frame by label:** in addition, however, therefore, on the other hand, finally.
- **Register boundary:** French connectors unmarked in speech; Lingala ones in formal text.
- **Teach and test:** connect-the-argument. Mastery: five connectors in an argument.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** claim, reasons, example, conclusion.
- **Frame by label:** announcing structure; yango-based conclusions.
- **Register boundary:** proverbs can close arguments (C1).
- **Teach and test:** short spoken argument. Mastery: four-part argument.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims: "I think that", the circumstantial "can" for "may", "a bit", "maybe" [V-doc map].
- **Frame by label:** think + ete clause.
- **Register boundary:** more hedging with elders.
- **Teach and test:** hedge-the-claim items. Mastery: three hedges.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without offence, especially upward.
- **Frame by label:** title + concession + softened counterpoint.
- **Register boundary:** blunt disagreement with elders is face-threatening [I].
- **Teach and test:** disagreement role-plays. Mastery: disagrees politely with a senior.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and contrasting: even if (ata), although, whereas, however.
- **Frame by label:** concession clause + main clause.
- **Register boundary:** French bien que and quand même common [I].
- **Teach and test:** contrast tasks. Mastery: concession in argument.

#### `narrating-with-tense-shifts` · B2 · phrasing
- **Situation:** keeping a story's time frame with past, habitual, progressive and -í; quoting speech directly.
- **Frame by label:** foreground/background marking.
- **Register boundary:** none.
- **Teach and test:** retell a story from audio. Mastery: consistent time frame.

#### `reformulating` · B2 · phrasing
- **Situation:** saying something again in other words.
- **Frame by label:** "I mean", "in other words".
- **Register boundary:** none.
- **Teach and test:** paraphrase tasks. Mastery: two paraphrases of one idea.

#### `following-news-broadcasts` · B2 · phrasing
- **Situation:** bulletin structure: headlines, reports, quoted officials, French sound bites.
- **Frame by label:** recognition of bulletin formulas.
- **Register boundary:** formal register throughout.
- **Teach and test:** bulletin comprehension (licensed audio only: CSRC is CC BY 4.0 [V]; Radio Okapi has no reuse licence [V-doc `lingala-frequency.md` §8.1]). Mastery: main points of a bulletin at broadcast speed.

#### `call-in-and-talk-show-talk` · B2 · phrasing
- **Situation:** radio and TV call-ins and talk shows.
- **Frame by label:** greeting the host → taking the floor → point → closing.
- **Register boundary:** partisan shows need a label (`african-creole.md` §2.2 [V-doc]).
- **Teach and test:** simulated call-in. Mastery: makes a point on air.

#### `everyday-idioms` · B2 · phrasing
- **Situation:** figurative everyday expressions, many on body parts and on eat, see, hear [V-doc map].
- **Frame by label:** idiom as a unit with literal gloss.
- **Register boundary:** attested idioms only (map §12).
- **Teach and test:** meaning-in-context. Mastery: understands 30 idioms.

#### `proverbs-recognition` · B2 · phrasing
- **Situation:** noticing a proverb, its introducing formula, its gist. Recognition only.
- **Frame by label:** introducing formulas.
- **Register boundary:** no proverb item without attestation (map §12; `african-creole.md` §2.2a [V-doc]).
- **Teach and test:** "is this a proverb? what does it advise?". Mastery: recognition.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on detailed arguments of a longer text or talk.
- **Frame by label:** reported speech + argument connectors.
- **Register boundary:** none.
- **Teach and test:** relay tasks. Mastery: accurate relay of three arguments.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting reactions, building on ideas, keeping disagreement civil.
- **Frame by label:** invitation → summary → question.
- **Register boundary:** deference to elders.
- **Teach and test:** group simulation. Mastery: facilitates a 5-turn discussion.

#### `online-collaboration` · B2 · phrasing
- **Situation:** coordinating in a chat thread.
- **Frame by label:** linking to others' posts, resolving misunderstandings.
- **Register boundary:** mixed Lingala/French normal.
- **Teach and test:** thread tasks. Mastery: coordinates a task.

#### `french-to-lingala-mediation` · B2 · phrasing
- **Situation:** passing on official, medical or administrative French information in Lingala (APiCS F321, F322 [V-doc map]).
- **Frame by label:** French term kept + Lingala explanation.
- **Register boundary:** accuracy over fluency for medical content.
- **Teach and test:** French notice → Lingala relay. Mastery: accurate relay of a notice.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb + noun pairs on light verbs (hit, do, take, give, eat) learnt as units. Added today.
- **Frame by label:** collocation cards with a literal gloss; attested pairs only (map §12).
- **Register boundary:** some pairs are street register.
- **Teach and test:** "which verb goes with this noun?" items. Mastery: 20 collocations recognised, 10 produced.

### B2 register

#### `broadcast-and-church-register` · B2 · register
- **Situation:** formal Lingala in news, sermons and announcements.
- **Frame by label:** full forms, concord, Bible-derived words.
- **Register boundary:** comprehension, not production.
- **Teach and test:** comprehension of sermons and bulletins. Mastery: follows a sermon excerpt.

#### `kinshasa-street-register` · B2 · register
- **Situation:** fast informal Kinshasa talk: French insertion, contractions, nicknames, common slang.
- **Frame by label:** recognition of slang (attested only).
- **Register boundary:** carries the early "words to avoid" note for R4 *(judgement)*.
- **Teach and test:** street-talk listening. Mastery: follows a casual exchange.

#### `code-switching-in-practice` · B2 · register
- **Situation:** when French is unmarked (numbers, technical, school, discourse words) and when it is marked (whole French clauses with elders, in rural or church settings) [V-doc map].
- **Frame by label:** setting × topic grid.
- **Register boundary:** map §8.
- **Teach and test:** scenario judgements. Mastery: 80% agreement with map §8.

#### `respect-and-indirectness` · B2 · register
- **Situation:** deference to elders, in-laws, authorities; refusing and criticising without loss of face.
- **Frame by label:** titles, subjunctive, indirect formulas.
- **Register boundary:** in-law avoidance norms vary [I].
- **Teach and test:** refusal scenarios. Mastery: refuses an elder's request politely.

### C1

#### `narrative-aspect-control` · C1 · grammar
- **Form:** the full TAM set across long narrative: foreground/background, flashback, vivid present.
- **Meaning and use:** storytelling and reports.
- **Typical errors:** all: drifting time frame; en, fr: present for vividness overused.
- **Teach and test:** long retelling, checked on its machine-checkable parts (profile O). Mastery: profile O with the target forms -ákí, -aka, -í and the progressive each used and matched by morpheme matchers in a 2-minute retelling; no AI judgement of naturalness. Experimental label (map §12).

#### `information-structure-control` · C1 · grammar
- **Form:** word order, topic, focus, verb doubling combined.
- **Meaning and use:** steering emphasis across extended speech.
- **Typical errors:** all: overusing ndé.
- **Teach and test:** rewrite-for-emphasis tasks. Mastery: appropriate emphasis choices.

#### `formal-concord-production` · C1 · grammar
- **Form:** formal class concord and -ko- for present in prepared text.
- **Meaning and use:** speeches, announcements, letters.
- **Typical errors:** all: mixing street and formal forms (`dual-grammar-control` at C2).
- **Teach and test:** prepared announcement; grader expects formal forms (map §12, item 4). Mastery: consistent formal concord in a short prepared text.

#### `clause-chaining` · C1 · grammar
- **Form:** consecutive verbs with no connector, juxtaposed clauses, embedded relatives and purpose clauses [V-doc map].
- **Meaning and use:** long spoken sentences.
- **Typical errors:** en, fr: over-connecting with et/and.
- **Teach and test:** listening analysis, then production. Mastery: chains three clauses naturally.

#### `modality-nuance` · C1 · grammar
- **Form:** epistemic "can", necessity, the unconditional future, subjunctive wishes.
- **Meaning and use:** degrees of certainty and obligation.
- **Typical errors:** all: binary certainty.
- **Teach and test:** "how sure is the speaker?" items. Mastery: 80% correct.

### C1 vocabulary

#### `ideophones-and-expressive-words` · C1 · vocabulary
- **Scope:** ideophones and expressive adverbs for sound, manner, intensity. No source read [V-doc map §0].
- **Size and band:** attested items only; size open.
- **Entry data:** register, typical verb, audio.
- **Teach and test:** recognition from captions. Mastery: profile R (recognition only, map §12 since the resolver pass).

#### `kinshasa-slang-lexicon` · C1 · vocabulary
- **Scope:** street and youth slang; sources (French, English, other languages, inversion); dates fast. Recognition, sparing use.
- **Size and band:** attested items only.
- **Entry data:** first-attested date, source language, offensiveness flag.
- **Teach and test:** recognition. Mastery: recognition; recognition-only list (map §12).

#### `lingala-varieties-lexicon` · C1 · vocabulary
- **Scope:** lexical differences between Kinshasa, Brazzaville and north-western Lingala.
- **Size and band:** attested pairs only.
- **Entry data:** variety tags.
- **Teach and test:** "which variety?" items. Mastery: profile R (recognition only, map §12 since the resolver pass).

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms and Lingala/French doublets.
- **Size and band:** about 100 pairs.
- **Entry data:** register and connotation tags.
- **Teach and test:** choose-the-word tasks. Mastery: 80% appropriate choice.

#### `academic-and-administrative-lingala` · C1 · vocabulary
- **Scope:** Lingala of school, health, courts and administration: mostly French in a Lingala frame plus existing coinages.
- **Size and band:** about 150 items.
- **Entry data:** coinage vs loan.
- **Teach and test:** administrative explanations. Mastery: explains a procedure.

### C1 pronunciation

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** irony, surprise, anger, teasing, storyteller voice, over tone.
- **Scoring:** none automated.
- **Minimal-pair families:** attitude pairs.
- **Teach and test:** "which attitude?" listening. Mastery: recognition 80%.

#### `french-accented-lingala` · C1 · pronunciation
- **Contrast:** educated speakers' French r, vowel quality, French stress (APiCS F333 [V-doc map]). Recognition only.
- **Scoring:** recognition.
- **Minimal-pair families:** none.
- **Teach and test:** speaker-profile listening. Mastery: recognition.

### C1 phrasing

#### `proverbs-in-use` · C1 · phrasing
- **Situation:** advising, rebuking or closing an argument with a proverb; quoting the first half.
- **Frame by label:** introducing formula + first half.
- **Register boundary:** age and status govern who may use proverbs with whom [I]; attested proverbs only.
- **Teach and test:** "which proverb fits?" items. Mastery: appropriate use of three attested proverbs.

#### `figurative-language-of-songs` · C1 · phrasing
- **Situation:** rumba and gospel imagery; libanga (names called out in songs).
- **Frame by label:** quoting a line in talk.
- **Register boundary:** lyrics are copyrighted: two lines at most, as in the social-song rules [V-doc `african-creole.md` §2.1].
- **Teach and test:** lyric interpretation. Mastery: explains an image.

#### `oral-storytelling-conventions` · C1 · phrasing
- **Situation:** telling a tale the Kinshasa way: openings, closings, participation, voices.
- **Frame by label:** formulas (attested only; none recorded yet [V-doc `african-creole.md` §2.2a]).
- **Register boundary:** none.
- **Teach and test:** retelling of an attested tale. Mastery: profile O; structural moves (an opening formula, a narrative past, the audience-response turn and a closing formula, each only in its attested form) found by the checker, on two days. The experimental label stays; it is not evidence.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** arguing at length, rebutting, persuading.
- **Frame by label:** structure + concession + rebuttal.
- **Register boundary:** respect norms persist.
- **Teach and test:** debate simulation. Mastery: profile O (claim, reason, concession, rebuttal moves; target connectors matched); AI judges check structure and target forms only, never Lingala quality.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** teasing, banter, puns, théâtre populaire comedy.
- **Frame by label:** none fixed.
- **Register boundary:** teasing elders is limited [I].
- **Teach and test:** "why is it funny?" items from licensed clips. Mastery: explains a joke.

#### `media-commentary` · C1 · phrasing
- **Situation:** discussing news: summary, fact vs opinion, comparing Lingala and French outlets.
- **Frame by label:** reported speech + evaluation.
- **Register boundary:** partisan sources labelled.
- **Teach and test:** compare two reports. Mastery: profile O.

#### `public-speaking-and-ceremony` · C1 · phrasing
- **Situation:** weddings, mourning, church and community meetings.
- **Frame by label:** address → opening → thanks → closing.
- **Register boundary:** formal concord expected in some settings.
- **Teach and test:** prepared speech. Mastery: profile O.

#### `written-cohesion` · C1 · phrasing
- **Situation:** writing a longer Lingala text that hangs together with consistent spelling.
- **Frame by label:** yango reference, connectors, paragraphing.
- **Register boundary:** few written models exist [V-doc map].
- **Teach and test:** 200-word text. Mastery: profile O.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining Lingala and French sources into one Lingala account.
- **Frame by label:** attribution + synthesis.
- **Register boundary:** none.
- **Teach and test:** two-source summary. Mastery: profile O.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** weighing viewpoints, summarising, steering to a conclusion.
- **Frame by label:** summary → proposal.
- **Register boundary:** deference.
- **Teach and test:** group simulation. Mastery: profile O.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining a proverb, song reference or custom to an outsider.
- **Frame by label:** reference → literal → meaning → context.
- **Register boundary:** none.
- **Teach and test:** explain-to-a-friend tasks. Mastery: accurate explanation.

### C1 register

#### `register-switching` · C1 · register
- **Situation:** moving between street, neutral and formal Lingala in one conversation.
- **Frame by label:** marker sets per register.
- **Register boundary:** map §8.
- **Teach and test:** audience-change role-play. Mastery: profile O.

#### `youth-language-awareness` · C1 · register
- **Situation:** Indoubil, Langila, Yabacrâne: origins, users, processes. Recognition only; sources recalled, not read [V-doc map §14].
- **Frame by label:** none.
- **Register boundary:** never produced.
- **Teach and test:** recognition. Mastery: recognition.

#### `code-switching-as-strategy` · C1 · register
- **Situation:** switching to French for authority, quotation, precision, distance; back to Lingala for solidarity and humour.
- **Frame by label:** switch functions.
- **Register boundary:** map §8.
- **Teach and test:** "why did they switch?" items. Mastery: 80% correct.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults, taboo words, euphemism around death, sex, illness. Recognition only.
- **Frame by label:** strength scale.
- **Register boundary:** never produced in items.
- **Teach and test:** strength ranking. Mastery: recognition.

#### `online-tone-and-register` · C1 · register
- **Situation:** spelling choices, mixing, reading tone online.
- **Frame by label:** tone cues.
- **Register boundary:** none.
- **Teach and test:** tone judgement on messages. Mastery: 80% correct.

#### `political-speech-register` · C1 · register
- **Situation:** speeches and rallies: slogans, call-and-response, proverbs, religious allusion.
- **Frame by label:** rhetorical devices.
- **Register boundary:** partisan content labelled; no endorsement.
- **Teach and test:** analysis of licensed clips. Mastery: identifies three devices.

### C2

#### `dual-grammar-control` · C2 · grammar
- **Form:** consistent street and formal concord, switched deliberately.
- **Meaning and use:** native-like register control.
- **Typical errors:** all: accidental mixing.
- **Teach and test:** paired tasks in both registers. Mastery: profile O; in the formal task the formal concord and the formal -ko- present appear where the matcher expects them, and in the Kinshasa task they do not, on two days. No native judgement exists (map §12, item 3); the experimental label stays and is not evidence.

#### `headline-and-announcement-style` · C2 · grammar
- **Form:** compressed, noun-heavy style.
- **Meaning and use:** headlines, captions, announcements.
- **Typical errors:** all: full clauses where nominal style is expected.
- **Teach and test:** write-the-headline. Mastery: profile O.

### C2 vocabulary

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** social and emotional charge of near-synonyms and doublets.
- **Size and band:** open.
- **Entry data:** connotation tags.
- **Teach and test:** connotation judgement. Mastery: 80% agreement with tagged items.

#### `archaic-and-religious-lexicon` · C2 · vocabulary
- **Scope:** older missionary and Bible vocabulary; older orthography of 1900s–1930s print (the 1904 grammar and 1937 reader on archive.org [V-doc `african-creole.md` §2.1]). Recognition only.
- **Size and band:** open.
- **Entry data:** period and source tags.
- **Teach and test:** recognition in hymns and sermons. Mastery: recognition.

### C2 pronunciation

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** tone, pitch and rhythm together for fine meaning.
- **Scoring:** audio choice on attested pairs of the same words said with different prosody (which meaning was meant?); shadowing is practice only.
- **Minimal-pair families:** attested prosodic pairs from captions (focus placement, emphatic vs neutral).
- **Teach and test:** shadowing of expert speakers, then audio discrimination. Mastery: 75% on attested prosodic pairs, on two days (profile P); carries cando.c2.phonology's scored evidence.

### C2 phrasing

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** twisted proverbs, allusions to songs, sermons, politics.
- **Frame by label:** none fixed; attested only.
- **Register boundary:** none.
- **Teach and test:** explain-the-allusion. Mastery: profile O.

#### `fine-modification` · C2 · phrasing
- **Situation:** degree, limitation, modal nuance to pin down claims.
- **Frame by label:** hedges + degree words.
- **Register boundary:** none.
- **Teach and test:** refine-the-claim. Mastery: profile O.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** backtracking and rebuilding a sentence smoothly.
- **Frame by label:** repair markers.
- **Register boundary:** none.
- **Teach and test:** spontaneous speaking with interruptions. Mastery: profile O.

#### `genre-conventions` · C2 · phrasing
- **Situation:** sermon, bulletin, mourning speech, song dedication, theatre scene.
- **Frame by label:** genre templates.
- **Register boundary:** sacred genres handled respectfully.
- **Teach and test:** produce a non-professional genre. Mastery: profile O.

#### `writing-for-broadcast` · C2 · phrasing
- **Situation:** news item, announcement or communiqué in broadcast Lingala.
- **Frame by label:** bulletin template; formal concord expected.
- **Register boundary:** formal grader mode (map §12).
- **Teach and test:** write a 100-word item. Mastery: profile O.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, understatement and irony in a report, sermon or speech.
- **Frame by label:** analysis frame.
- **Register boundary:** none.
- **Teach and test:** text analysis. Mastery: profile O.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding complex discussion to agreement.
- **Frame by label:** linking and weighing contributions.
- **Register boundary:** deference.
- **Teach and test:** group simulation. Mastery: profile O.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** defusing misunderstandings and emotional reactions online.
- **Frame by label:** de-escalation moves.
- **Register boundary:** none.
- **Teach and test:** thread simulation. Mastery: profile O.

### C2 register

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what French share, contractions, vowel quality and slang signal (APiCS F333 [V-doc map]).
- **Frame by label:** variable × meaning grid.
- **Register boundary:** none.
- **Teach and test:** speaker-profile analysis. Mastery: profile O.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** official statements, communiqués, formal addresses, euphemism.
- **Frame by label:** institutional formulas.
- **Register boundary:** formal concord.
- **Teach and test:** draft a communiqué. Mastery: profile O.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between Lingala speakers and another community.
- **Frame by label:** cultural explanation + reformulation.
- **Register boundary:** none.
- **Teach and test:** mediation simulation. Mastery: profile O.

#### `mediating-between-varieties` · C2 · register
- **Situation:** between Kinshasa, Brazzaville, north-western and formal written Lingala.
- **Frame by label:** variety correspondences.
- **Register boundary:** none.
- **Teach and test:** variety-to-variety relay. Mastery: profile O.

#### `code-switching-native-control` · C2 · register
- **Situation:** matching French amount and kind to listener and setting; knowing when not to switch.
- **Frame by label:** map §8.
- **Register boundary:** none.
- **Teach and test:** scenario production judged against map §8. Mastery: profile O; experimental label (not evidence).

---

## §3 Pronunciation, tone and phoneme notes

The map's §10 holds the inventory tables with their APiCS sources [V-doc map]; this section
adds what the pronunciation card and the graders need.

**Inventory (Kinshasa Lingala).**
- **Vowels:** five pure vowels *i, e, a, o, u*; no nasal vowels, no schwa, no length, no
  diphthongs. North-western and formal Lingala (and dictionaries) add *ɛ, ɔ*; close *o*
  raises towards *u* in Kinshasa [V-doc map §10.1].
- **Consonants:** plain stops *p b t d k g*; fricatives *f v s z*; nasals *m n*; liquids
  and glides *l, y, w*; prenasalised *mb nd ng nz* as single onsets; *mp nt nk ns* with
  spelling variation. No *h*; *r*, *sh*, *zh* only in loans and names; no affricates,
  aspiration, ejectives or implosives [V-doc map §10.3]. (The *l*/*d* and *l*/*r* status of
  loans is [I].)
- **Syllables:** CV (prenasalised stops count as one C); no codas, no clusters [V-doc map].
- **Tone:** two levels, high and low, lexical and grammatical; contours are H+L and L+H on one
  syllable [V-doc map §10.2]. Downdrift is *(judgement)* only.
- **Rhythm:** syllable-timed, no vowel reduction *(judgement)*.

**Hard contrasts by native language** [I unless marked].
| Native | Main difficulties | Concepts |
|---|---|---|
| en | tone at all; vowel glides on *e, o*; reduction to schwa; aspiration on *p t k* (harmless but marked); word-initial *mb, nd, ng* | `two-level-tones`, `vowels-and-open-syllables`, `prenasalised-consonants` |
| fr | nasalising vowels before *mb, nd*; final-syllable prominence overriding tone; *e/ɛ* expected to contrast; uvular *r* in loans (accepted) | `prenasalised-consonants`, `two-level-tones`, `open-and-close-e-o` |
| es | tone; stress-accent habits; otherwise close vowel system (five vowels match well) | `two-level-tones`, `lexical-tone-pairs` |
| pt-BR | nasal vowels; vowel reduction in unstressed syllables; tone | `vowels-and-open-syllables`, `two-level-tones` |
| zh-Hans | tone transfer: Mandarin contours imposed on two-level tone; voiced vs voiceless stops (Mandarin contrasts aspiration) | `two-level-tones`, `prenasalised-consonants` |
| hi | voiced/voiceless fine; retroflex vs dental *t, d* irrelevant; tone new; schwa deletion habits | `two-level-tones`, `vowels-and-open-syllables` |

**Connected speech.** Contractions of the copula, progressive (*-zo-*), pronouns,
"and/also" and "because" dominate spontaneous speech [V-doc map §2.2]; vowels merge across
word boundaries in fast speech (`spoken-reductions`, [I]). Tone in connected speech is
`tone-in-connected-speech`, held as *(judgement)* until Meeuwis 2020 ch. 2 is read.

**Intonation.** Yes/no questions by intonation alone (APiCS F103 [V-doc map]). Emphasis
rides on top of tone (`emphatic-prosody`). Expressive intonation and its interaction with tone
are undocumented in sources read.

**Script–sound mapping.** Latin alphabet; everyday writing has no tone marks; dictionaries and
courses use acute (high), sometimes circumflex and caron for contours, and *ɛ, ɔ*. Spelling is
not standardised: *pe/mpe*, *eza/ezali*, *ndaku/ndako*, joined or separated *ko*,
detached prefixes [V-doc `lingala-frequency.md` §1.2, §7]. A detached 1sg prefix *na-* looks
like the preposition *na* (rank 2); position before a verb root tells them apart [I]
(`alphabet-and-spelling-aloud`, `preposition-na`). One letter = one sound, except the
prenasalised digraphs and *ny*.

**What ASR and TTS can and cannot do.**
- **ASR:** MMS (`facebook/mms-1b-all`, CC BY-NC 4.0 [V]) gave 28.6% WER on 100 WAXAL clips
  in Okiri's calibration [V-doc `lingala-frequency.md` §8.2]. It writes no tone marks, so
  **tone is never scorable from a transcript**. Omnilingual ASR (`facebook/omniASR-CTC-1B`,
  Apache-2.0 [V]) is the commercially usable candidate; its Lingala accuracy has not been
  measured *(judgement: measure on the same 100 clips before use)*.
- **Scoring today:** transcript-only (word match with spelling normalisation). Tone, vowel
  quality and prenasalisation are shown, not scored. Phoneme scoring waits for a calibrated
  model (map §10).
- **TTS:** the ElevenLabs Lingala voice is named as a reference-audio source in the map §10
  [V-doc map]; whether it realises grammatical tone correctly (the subjunctive's high
  prefix) is unchecked. **Tone items use native caption audio only** until a TTS tone check
  passes *(judgement)*.

**What the pronunciation card must show.** The word in everyday spelling; the tone pattern
as an H/L label line (and a tone-marked spelling as an aid at A1–A2, `alphabet-and-spelling-aloud`);
native audio cut from caption timestamps; the pitch contour of the learner against the
native; a note for the learner's native language from the table above; for loans, both the
adapted and the French-like pronunciation, labelled "both accepted".

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: WAXAL `lin_asr` transcripts (licence checked today)

- **What:** Google's WAXAL ASR dataset, Lingala config, image-prompted spontaneous speech;
  all 18,109 labelled transcripts, 499,081 words, already counted by Okiri's build
  [V-doc `lingala-frequency.md` §1.1, §2]. It is the largest licence-clear spoken Lingala
  text available, and the existing Okiri list is built on it.
- **Licence at the source (opened 9 December 2026),**
  https://huggingface.co/datasets/google/WaxalNLP (raw `README.md`) [V]:
  - metadata: `license: - cc-by-sa-4.0 - cc-by-4.0`;
  - the ASR provider table: "Digital Umuganda | Fula, Lingala, Shona, Malagasy, Amharic,
    Oromo, Sidama, Tigrinya, Wolaytta | `CC-BY-SA-4.0`";
  - the source table: "Digital Umuganda | [AfriVoice](DigitalUmuganda/AfriVoice) |
    `CC-BY-SA 4.0`";
  - "Please check the license for the specific languages you are using, as they may differ
    between providers." Card version 2.0.0, "Last Updated: 03/2026".
  - **So Lingala is CC BY-SA 4.0**, not CC BY.
- **CC BY-SA 4.0 legal code** (https://creativecommons.org/licenses/by-sa/4.0/legalcode.en,
  opened today) [V]: §3(b): "if You Share Adapted Material You produce, the following
  conditions also apply. The Adapter's License You apply must be a Creative Commons license
  with the same License Elements, this version or later, or a BY-SA Compatible License."
  §4 (database rights): if You include "all or a substantial portion of the database contents
  in a database in which You have Sui Generis Database Rights, then the database … (but not
  its individual contents) is Adapted Material". Commercial use is not restricted.
- **Verdict: cleared for commercial use, with attribution and share-alike on anything
  derived that is shared** *(judgement, not legal advice)*; consequences in §4.7.

### 4.2 Companions, the radio problem, and the fallback

| Resource | Licence (status today) | Role |
|---|---|---|
| FLEURS `ln_cd` (`google/fleurs`) | `license: - cc-by-4.0` [V, card metadata] | Read-speech companion (43,690 words); attribution only |
| FineWeb-2 `lin_Latn` (`HuggingFaceFW/fineweb-2`) | "released under the **Open Data Commons Attribution License (ODC-By) v1.0** … also subject to CommonCrawl's Terms of Use" [V, card]; ODC-By §3 "These rights explicitly include commercial use" [V, licence text] | Web comparison (4.36M words after filtering religion and French [V-doc `lingala-frequency.md` §5.2]); news, Wikipedia and lyric skew. Never ship or show its text |
| CSRC Lingala radio audio (`BantuLanguagesInitiative/CSRC`) | "The original dataset is distributed under Creative Commons Attribution 4.0 International (CC BY 4.0). This repackaged release is also distributed under CC BY 4.0" [V, card] | Radio column of balanced v2 |
| MMS `facebook/mms-1b-all` (the model that transcribed the radio) | `license: cc-by-nc-4.0`; "**License:** CC-BY-NC 4.0 license" [V, model card] | **Treated as blocking commercial use of today's radio transcripts** *(conservative judgement: whether a model-weights NC licence binds the model's outputs is uncertain)*. `lingala-frequency.md` §8.2 already says they are "for pre-commercial research use" [V-doc] |
| Omnilingual ASR `facebook/omniASR-CTC-1B` | `license: apache-2.0`; "Apache-2.0 (for the model and code), CC-BY-4.0 for the `facebook/omnilingual-asr-corpus` dataset" [V, model card]. The GitHub LICENSE file was not read (HTTP 429) | **What would clear the radio column:** re-transcribe the CSRC sample with it. Lingala support and WER not checked today |
| Lexique 4.15 | CC BY-SA 4.0 [V-doc `vocabulary-frequency-plan.md` §1.1] | Only to tag French loans; already share-alike, so it adds no new obligation |
| FrequencyWords | No Lingala list (`content/2018/ln/ln_50k.txt` 404) [V] | None |
| Leipzig Corpora Collection | Not checked today (its download page is behind an anti-bot challenge for other sessions [V-doc `notes/sw.md` §4.2]) | None until read at the source |
| Okiri captions of feed clips | Okiri's own counts; transcript storage terms open [V-doc `vocabulary-frequency-plan.md` §1.1] | The long-term primary for conversation |

**The commercial ranking today.** Balanced v2 (`lingala-frequency.md` §8.5) mixes in the
MMS radio column, so **as built it is treated as not commercially clear** *(conservative
judgement, see the MMS row)*. Until the radio is
re-transcribed with a commercially licensed model, the ranking used for the shipped
curriculum drops the radio column: WAXAL 0.30, web 0.20, FLEURS 0.15 (renormalised), with
the same 4× cap. Computed today within the balanced v2 top-1,000 candidate set, that
radio-free ranking shares **379 of its top 500** and **117 of its top 150** with balanced v2
[V computed, `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv`, corpus sizes from
`lingala-frequency.md` §2]. No top-1,000 form depends on radio alone [V computed]. The
radio-free list is more picture-skewed, so keep the `prompt-skew` flags and delay those words
(`lingala-frequency.md` §6, item 3).

**Caveat (resolver pass, Reviewer B5).** That re-weighting was done inside the balanced v2
top-1,000 file, whose members were chosen by radio-weighted scores, so it is a re-ordering of
v2's candidates, not a true radio-free list. Reviewer B reproduced the 117/150 and 379/500
overlaps. The shipped list must be **rebuilt from the full per-source form counts**
(`ios/tools/frequency/ln/build_ln_frequency.py` with the radio input left out); the raw
per-source counts are not in the repository, so this was not done today (§5). Until then,
every vocabulary block below orders by "the radio-free ranking (§4.2)", meaning this rebuild,
and the v2 ranks quoted in §1 and §2 are evidence of frequency only, not the shipped order.

**Fallback** if WAXAL's terms change: FLEURS (CC BY) + FineWeb-2 (ODC-By) + CSRC
re-transcribed with Omnilingual ASR (CC BY audio, Apache-2.0 model): all non-share-alike, but
news- and read-speech-heavy.

### 4.3 Lemmatiser and segmenter

- **Segmenter:** `ios/tools/frequency/ln/lntext.py`, Okiri's own tokeniser (lower-casing,
  tone marks stripped, ɛ→e and ɔ→o folded, hyphens and apostrophes split, digits counted
  apart) [V-doc `lingala-frequency.md` §1.2]. Okiri-owned code; no third-party licence.
- **Segmenter caveat:** a detached 1sg prefix *na-* in informal text is counted as the
  preposition *na* by the tokeniser; the build should re-attach *na* directly before a known
  verb root (or flag the merge) before ranks are trusted for *na* [I] (Reviewer A5).
- **Lemmatiser:** Okiri's conservative stemmer in `build_ln_frequency.py`: subject prefix +
  optional tense marker + known root + ending, verbs known from a seed list or an attested
  infinitive; regular noun-class pairs grouped; the supplementary ba- plural grouped;
  extended verbs kept as their own stems [V-doc `lingala-frequency.md` §1.3]. Okiri-owned
  code. Measured quality: about 96% plausible on 150 checked pairs from the top 500, expected
  5–10% wrong in the tail [V-doc].
- **No public Lingala lemmatiser or Universal Dependencies treebank** is known to me [I];
  none was found by the earlier build [V-doc].

### 4.4 Normalisation

- NFC; lower-case; tone diacritics stripped for counting (kept in a separate display field
  from dictionaries or tone-marked web text).
- ɛ→e, ɔ→o (variety and transcriber inconsistency), as the grader does.
- Variant merging at stem level: *pe/mpe*, o/u alternations, joined vs separated *ko*,
  detached prefixes; the variant table `variants_top3000.tsv` records every merge [V-doc].
- Short and full copula and pronoun forms counted under one stem, the more frequent form taught
  first.
- French loans tagged `fr-loan` and kept; French function words in the `fr-in-ln` recognition
  group; digits (French numbers) handled by `numbers-time`, not ranks [V-doc
  `lingala-frequency.md` §6, §8.5].
- Each entry carries: stem, class pair (nouns), loan flag, skew flags (prompt, news),
  register flag, tone pattern when known.

### 4.5 Coverage today [V-doc]

Pooled spoken corpus (542,771 words): top 500 stems 89.1%, top 1,000 stems 92.6%; on FLEURS
the top 1,000 stems cover 84.5% [V-doc `lingala-frequency.md` §3]. A WAXAL-ranked top 500
covers only 43% of radio [V-doc §8.4]: **no available corpus is conversation**, so every
figure is an upper bound for conversation.

### 4.6 Rank bands per level

Cumulative receptive targets from the map §9 (planning numbers, *(judgement)*), by stems:

| Level | Cumulative Lingala lemmas | Rank band owned | Rankable today? |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 (core tiers 1–150, 151–500, 501–1,000) | Yes |
| A2 | ~2,000 | 1,001–2,000 | Yes, thinning |
| B1 | ~3,000 | 2,001–3,000 | Partly: spoken ranks thin; news-skew words here, recognition first |
| B2 | ~4,500 | 3,001–4,500 | Web-weighted only |
| C1 | ~6,000 | 4,501–6,000 | **No**: tail is noise; captions needed |
| C2 | ~7,500+ | 6,001+ | **No** |

The French-in-Kinshasa layer (~150 / 300 / 500 / 800 / 1,200 / open) is counted separately
(map §9).

**Who owns the rest of each band (resolver pass, Reviewer B6).** The vocabulary concepts'
"Size and band" lines add up to about 700 lemmas at A1, about 1,000 by A2, about 1,350 by B1
and about 1,900 by B2 [V computed from the Size lines; `numbers-time` counted as about 30,
*(judgement)*], against the targets of ~1,000 / 2,000 / 3,000 / 4,500. The concepts are the
themed core. The remainder of each band is owned by the **core-words track**
(`lingala-frequency.md` §6 [V-doc]): those lemmas are met in the feed and lessons, proved per
lemma (recognition and recall on two days) through the vocabulary model, and counted toward
the level's lemma target in the level-up rule's "proven high-frequency words" part, which
uses bands up to B2 only (map §9). They are not tied to a concept id and do not gate concept
mastery. The V2 row of §1 is covered on that basis, not by the concepts alone. Survival items (greetings, prices, kin terms, market words) are taught at their
concept's level whatever their rank, because no corpus contains conversation. The level-up
rule's "proven high-frequency words" uses bands up to B2 only (map §9).

### 4.7 The share-alike consequence

- **Server-side use** (ranks in Supabase `word_frequency`, clients get "teach next" lists):
  nothing is shared, so share-alike is not triggered (High confidence for copyright; only
  **Medium** for the database right if clients come to receive ranks for thousands of lemmas
  through per-clip payloads, "insubstantial portions add up", `vocabulary-frequency-plan.md`
  §1.2 case A [V-doc]; keep per-clip payloads to band shares, not ranks); attribute WAXAL (Digital Umuganda /
  AfriVoice, Google), FLEURS and FineWeb-2 in About → Credits as good practice
  (`vocabulary-frequency-plan.md` §1.2, case A [V-doc]). This is the current design: "the
  word-rank list stays off the app" [V-doc `lingala-frequency.md` header].
- **A bundled rank table** is Adapted Material of WAXAL (CC BY-SA §3(b), §4 [V]): that file
  must be released under CC BY-SA 4.0 with attribution, kept separate from Okiri's glosses,
  and published DRM-free at a public URL (case B pattern). ODC-By (FineWeb-2) adds its own
  notice requirement (§4.2, §4.3 of ODC-By [V]) but does not conflict.
- **Okiri's lessons, glosses and code** are not derived from WAXAL text and stay proprietary.
  **Never show WAXAL or FineWeb-2 sentences in the app** (also the no-invented-text rule's
  mirror: attested text is used to check, not shipped, unless its licence allows it).
- **The radio column** is treated as carrying a NonCommercial restriction through MMS until
  re-transcribed (§4.2; a conservative judgement, since whether the model licence binds its
  outputs is uncertain). Its counts must not reach the shipped curriculum.

---

## §5 Open questions and owner decisions

1. **Standard migration.** `docs/curriculum/notes/README.md` was marked superseded by
   `docs/languages/STANDARD.md` during this session. This file follows the interim format the
   task named; moving it to the standard's five-file layout is a separate step.
2. **`docs/curriculum/README.md`** still says `ln.md` fails `validate.py` because of Swift
   blocks; it passes (218 concepts). Not edited here (outside this session's files).
3. **The 11 additions** need reviewer confirmation, especially: the yes words, tag té? and the
   answer-polarity rule (`yes-no-answers-and-tags`, all [I]); distributive repetition of
   numerals (`quantifiers-and-distributives`); the superlative pattern; the "that is why"
   use of yango.
4. **Radio column licence.** Either re-transcribe the CSRC sample with Omnilingual ASR
   (Apache-2.0) after measuring its Lingala WER, or keep balanced v2 pre-commercial and ship
   the radio-free ranking (§4.2). Owner decision.
5. **Recognition-only grammar exemption** (FE-21) for `past-distinctions` and
   `formal-morphology-recognition` (map §12) is still open.
6. **Meeuwis 2020** (about €150) would settle tone in connected speech, the finer pasts, the
   time words and much of §3; still the cheapest fix (map §0).
7. **TTS tone check:** does the ElevenLabs Lingala voice produce the subjunctive's high
   prefix? Until checked, tone items use caption audio only.
8. **Conversation data:** no corpus has greetings, market talk or family talk; Okiri captions
   are the only route. Market and kin vocabulary ranks are placeholders.
9. **Attested-only content** for idioms, proverbs, slang, collocations and false friends: the
   attestation gate (map §12, item 2) must exist before any item in these concepts ships.
10. **(Resolver pass) Tone chain.** `two-level-tones` gates 40 concepts (A1–C2) through
    `subjunctive-hortative` and `question-intonation`. Either tone-audio items are a release
    gate for ln A2 (the position taken in §2), or the owner relaxes those edges (a prerequisite
    removal, outside the add-only rule of this session). Owner decision.
11. **(Resolver pass) Recognition-only list.** Map §12 now lists 15 ids; the bundle's
    `recognitionOnlyIds` must carry them, and FE-21 must exempt the three grammar ids
    (`past-distinctions`, `formal-morphology-recognition`, `unmarked-verb-form`).
12. **(Resolver pass) True radio-free ranking.** Rebuild from the full per-source counts with
    the radio input left out (§4.2 caveat); then re-check the vocabulary bands.
13. **(Resolver pass) Extension harmony.** Check the ɛ/ɔ harmony variants of -el-, -is-, -ol-
    in formal and dictionary spelling against Meeuwis 2020 ch. 6 (`applicative-el`).
14. **(Resolver pass) Engine dependencies for the feed:** audio-choice quick checks and the
    mediation format (g); until they exist, the concepts listed in the §2 preamble are proved
    on the lesson path only.
15. **(Resolver pass) yango "that is why" links, lobí/lelo and the te/ete split** rest on [I]
    and APiCS; no reference grammar was opened. Meeuwis 2020 would settle them.

---

## §6 Sources

**Opened today, 9 December 2026 [V]:**
- WAXAL dataset card: https://huggingface.co/datasets/google/WaxalNLP (raw `README.md`):
  licence metadata, ASR provider table, source table, version line.
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs (raw `README.md`):
  `license: cc-by-4.0`.
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (raw
  `README.md`): licence line and the `lin_Latn` config.
- ODC-By 1.0: https://opendatacommons.org/licenses/by/1-0/ (§3, §4.2, §4.3).
- CC BY-SA 4.0 legal code: https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
  (§3(b), §4, definition of Adapter's License).
- CSRC repackaging card: https://huggingface.co/datasets/BantuLanguagesInitiative/CSRC (raw
  `README.md`): licence section.
- MMS model card: https://huggingface.co/facebook/mms-1b-all (raw `README.md`): CC-BY-NC 4.0.
- Omnilingual ASR model card: https://huggingface.co/facebook/omniASR-CTC-1B (raw
  `README.md`): Apache-2.0; and the corpus card
  https://huggingface.co/datasets/facebook/omnilingual-asr-corpus: CC-BY-4.0.
- FrequencyWords: `https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/ln/ln_50k.txt`
  → 404. GitHub LICENSE and README requests for FrequencyWords and omnilingual-asr → 429
  (not read).

- APiCS Online examples 60-173 and 60-135 (resolver pass):
  https://apics-online.info/sentences/60-173, https://apics-online.info/sentences/60-135.

**Computed today [V computed]:**
- `python3 docs/curriculum/validate.py docs/curriculum/ln.md` → 218 concepts, OK.
- Form ranks and the radio-free re-weighting from
  `ios/tools/frequency/ln/data/balanced_v2_top1000_forms.tsv`.
- Block count check: 218 notes blocks, same ids, levels, categories and order as the map's
  implementation list.

**Okiri documents [V-doc]:**
- `docs/curriculum/ln.md` (the map, its APiCS and WAXAL evidence, §8–§12).
- `docs/lingala-frequency.md` (§1–§8: build, coverage, radio, licences).
- `docs/lingala-pilot.md` (§3.2, §5.3, §8.1, §8.2 as cited through the map).
- `docs/vocabulary-frequency-plan.md` §1 (CC BY-SA reasoning, cases A–D).
- `docs/content-sources/by-language/african-creole.md` §2 (Lingala sources and gaps).
- `docs/curriculum/can-do.md` §2–§4; `docs/curriculum/notes/README.md`;
  `docs/curriculum/notes/sw.md` §4.2 (Leipzig access).

**Named, not read today:** Meeuwis 2013 (APiCS Lingala, read for the map on 7 December);
Meeuwis 2020; Brisard & Meeuwis 2009; Meeuwis 1995, 1997, 2001; Bokamba 1988; Meeuwis &
Blommaert 1994, 1998; Guthrie & Carrington 1988; FSI *Lingala Basic Course* (1963); the
youth-language studies listed in map §14.
