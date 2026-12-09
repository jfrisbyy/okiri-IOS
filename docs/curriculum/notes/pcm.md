# Nigerian Pidgin (pcm, Naijá): teaching notes, completeness check and frequency plan

**Status:** author draft, revised by the resolver after two AI reviews, session 8 (languages B), 9 December 2026. AI-written; **no native
speaker has reviewed it, and none is assumed or promised.** Two independent AI reviewer passes
follow in `docs/curriculum/reviews/pcm.md` (resolver's job). Format: `notes/README.md` §3.

**Variety taught** (from the map, `docs/curriculum/pcm.md`, decision 1): everyday urban Naija of
BBC News Pidgin, Wazobia FM, skits and Afrobeats interviews; BBC-style everyday spelling on
screen; the NLA Standard Naijá Orthography (SNO) as the sound layer; every regional, deep and
English-leaning form accepted in production.

**What was verified today (9 December 2026).**
- The map was re-read in full and re-validated with `validate.py` after this session's
  additions (187 concepts, OK) [V computed].
- UD_Naija-NSC: `LICENSE.txt` and `README.md` fetched from the GitHub repository; the train and
  dev `.conllu` files downloaded and counted (the test file was refused with HTTP 429 at first, so
  the counts below cover train + dev: 8,268 sentences, 91,083 words in the `text_orthographic`
  tier) [V computed]. Every count in this file tagged [V computed UD] comes from that run, or from
  the UPOS/deprel columns of the same two files where a part of speech is named.
- **Resolver pass (same day):** the test split was downloaded on a second try (HTTP 200) and
  `LICENSE.txt` and `README.md` re-fetched. The full treebank (9,240 sentences, 101,090
  orthographic words) reproduces the map's [M UD] figures, and the five rows added today were
  recounted on it in the map. This file keeps its train + dev counts, labelled as such.
- FineWeb-2 dataset card (`license: odc-by`) and the Nigerian Pidgin ASR 1.0 card
  (`license: cc-by-4.0`) fetched on Hugging Face [V].
- Common Voice language statistics API: `pcm` 16 h recorded, 13 h validated, 60 speakers,
  987 sentences [V]. The Common Voice licence page could not be read (JavaScript app; the Hugging
  Face card now points to the Mozilla Data Collective), so CC0 stays [I].
- Leipzig Corpora Collection: the download page returned an anti-bot challenge; whether a `pcm`
  corpus exists there is unknown [V that the page was blocked].
- Everything else is [V-doc] (taken from the map, `docs/languages/pcm.md`,
  `docs/content-sources/by-language/african-creole.md` or `docs/vocabulary-frequency-plan.md`)
  or [I].

**Rules kept.** No Naija sentences are written here. Morphemes, particles, function words,
fixed two-word labels already used as concept names in the map (*make we*, *na so*, *how far*)
and single citation forms appear as labels only. Frames are given as slots (SUBJ + *dey* + VERB).

---

## §1 Completeness check

One row per checklist item of `notes/README.md` §5. "Added" marks the five concepts added to the
map today (revision note in the map header).

### Grammar

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `copula-na-be`, `stative-verbs-as-adjectives`, `locative-dey`, `have-get` | Three ways to say "is" taught together at A1; *e get* for "there is" |
| G2 | Nominal marking | `determiners-di-one`, `plural-dem-pcm`, `no-inflection-pcm` | No gender, case or classifiers (N/A); optional definiteness and plural |
| G3 | Pronouns; pro-drop | `pronouns-pcm`, `object-clitic-am`, `possessive-before-noun-pcm`, `emphatic-possessive-own`, `demonstratives-dis-dat`, `reflexive-self-body` | Not a pro-drop language; expletive *e* is taught inside `pronouns-pcm` and `have-get` |
| G4 | Verb agreement | `no-inflection-pcm` | N/A as morphology: no agreement; the concept teaches its absence |
| G5 | Present / non-past | `bare-verb-reading-pcm`, `progressive-habitual-dey` | Stative bare verb = present |
| G6 | Past / perfective | `bare-verb-reading-pcm`, `anterior-bin`, `completive-don` | Action bare verb = past |
| G7 | Future / intention | `future-go`, `modals-wan-fit` | *wan* also "about to" |
| G8 | Aspect | `progressive-habitual-dey`, `completive-don`, `marker-combinations-pcm`, `full-marker-system-pcm`, `aspect-nuance-pcm`, `sequential-con` | Completive *finish* in `full-marker-system-pcm` |
| G9 | Negation | `negation-no-pcm`, `negation-with-markers-pcm`, `negative-completive-never`, `negative-concord-pcm` | Negative concord is the grammar |
| G10 | Questions | `questions-pcm`, `question-intonation`, `checking-understanding` | Tags *abi*, *shebi* inside `questions-pcm` |
| G11 | Imperatives, hortatives | `imperative-make-we`, `make-subjunctive`, `polite-requests` | |
| G12 | Modality | `modals-wan-fit`, `obligation-must-suppose`, `irrealis-for-conditional`, `hedging-and-nuance` | |
| G13 | Comparison | `comparative-pass` | **Re-described today** to name superlative and equality |
| G14 | Quantity | `numbers-time`, `plural-dem-pcm`, `reduplication-pcm`, **added: `quantifiers-pcm`** | No measure words (N/A) |
| G15 | Spatial relations, motion | `preposition-for-pcm`, `directions-vocab`, `serial-verbs-pcm`, **added: `place-words-on-top-pcm`** | *carry come / carry go* for direction |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `time-clauses-wen`, **added: `time-words-and-duration-pcm`** | |
| G17 | Coordination | `everyday-connectors` | |
| G18 | Adverbial subordination | `time-clauses-wen`, `make-subjunctive` (purpose), `cause-and-consequence`, `concession-and-opposition`, `if-clauses-pcm` | |
| G19 | Relative clauses | `relative-clauses-wey` | |
| G20 | Complements, reported speech | `complement-sey` (A2 since the resolver pass), `reported-speech-pcm` | Indirect questions with *if* inside `reported-speech-pcm` |
| G21 | Conditionals | `if-clauses-pcm`, `irrealis-for-conditional` | |
| G22 | Voice and valency | `passive-dem-impersonal`, `causative-make`, `serial-verbs-pcm` (*give* for the receiver), `reflexive-self-body` (reciprocal) | No passive or applicative morphology (N/A) |
| G23 | Mood, evidentials | `make-subjunctive`, `irrealis-for-conditional` | No grammatical evidential (N/A); hearsay *dem sey* is lexical, taught in `reported-speech-pcm` |
| G24 | Non-finite forms, serial verbs | `serial-verbs-pcm`, `take-instrument-chains`, `make-subjunctive`, `modals-wan-fit` | No infinitive or participle morphology; verb chains do the work |
| G25 | Information structure | `focus-na-cleft`, `predicate-cleft-pcm`, `topic-and-dislocation-pcm`, `naim-sequencing` | SVO |
| G26 | Word formation | `reduplication-pcm`, `word-building`, `ideophones-pcm` | |
| G27 | Discourse particles | `sentence-particles-o-sha`, `stance-particles-nuance`, `spoken-fillers`, `interjections-and-clicks-pcm` | |
| G28 | Ellipsis, cohesion, reference | `written-cohesion`, `topic-and-dislocation-pcm`, **added: `reference-and-ellipsis-pcm`** | |
| G29 | Honorifics | `respect-and-address-terms`, `greetings-politeness`, `polite-requests` | Not grammaticalised: pronouns carry no politeness [V-doc AP17 F18 in map] |
| G30 | Literary, archaic, formal written | `religious-register-pcm`, `literary-and-journalistic-register`, `rare-and-literary-lexicon`, `deep-naija-recognition` | No separate literary grammar [I]; the Pidgin Bible and SNO prose are the written registers, and each register concept carries one recognition item on their grammar |

### Pronunciation, vocabulary, register, script

| # | Covered by | Note |
|---|---|---|
| P1 | `vowel-system-pcm`, `th-stopping-pcm`, `final-consonants-pcm`, `labial-velars-kp-gb` | `labial-velars-kp-gb` re-described to cover the consonants English lacks (*ny*, prenasalised sounds) |
| P2 | `tone-and-pitch-pcm`, `stress-and-rhythm-pcm` | Two tones per APiCS; pitch-accent analysis noted |
| P3 | `connected-speech-pcm`, `fast-speech-reductions-pcm` | |
| P4 | `question-intonation`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | `everyday-spelling-pcm`, `sno-spelling-layer`, `alphabet-and-spelling-aloud` | |
| P6 | `continuum-pronunciation-pcm`, `regional-variety-recognition`, `regional-accents` | |
| V1 | All shared ids of `can-do.md` §2 at their default levels | None left out |
| V2 | Map summary table (~1,000 / 2,000 / 3,000 / 4,500 / 6,500+ / 9,000+) | Rank bands in §4. The topic concepts carry only part of each band; the rest is taught and counted through the vocabulary model and the feed, not as concepts (§4, "Words beyond the topic concepts") |
| V3 | `word-building`, `reduplication-pcm`, `verb-noun-collocations`, `serial-verbs-pcm` | |
| V4 | `family-vocab`, `respect-and-address-terms`, `food-drink-vocab`, `religious-register-pcm`, **added: `culture-and-ceremony-vocab-pcm`** | |
| R1 | `greetings-politeness`, `respect-and-address-terms`, `polite-requests` | |
| R2 | `informal-messages`, `online-comments-and-replies`, `everyday-spelling-pcm`, `formal-register` | |
| R3 | `naija-and-english`, `continuum-shifting-pcm`, `local-language-insertions`, `code-switching-for-effect`, `register-switching`, `regional-variety-recognition` | |
| R4 | `strong-language-awareness`, `interjections-and-clicks-pcm`, `yabis-and-banter` | Shared default C1 kept, now flagged "Recognition only."; B1 interjections carry early warnings and the A2 feed a content-strength label on skits *(judgement)* |
| S1 | `everyday-spelling-pcm`, `sno-spelling-layer` | Latin script; no script track |
| S2 | `everyday-spelling-pcm` | Everyday spelling needs no special characters; SNO's optional acute accent by long-press. No separate concept needed *(judgement)* |
| S3 | `sno-spelling-layer` | The SNO tone-accent caption toggle is the reading aid; fading rule in its block |

### Language-specific concepts beyond the checklist

Naija needs, and the map has: the preverbal marker system (`progressive-habitual-dey`,
`future-go`, `completive-don`, `anterior-bin`, `marker-combinations-pcm`,
`full-marker-system-pcm`, `aspect-nuance-pcm`, `irrealis-for-conditional`); the bare-verb
reading (`bare-verb-reading-pcm`); the object clitic (`object-clitic-am`); *never* as negative
completive (`negative-completive-never`); sequential *con* and *naim* (`sequential-con`,
`naim-sequencing`); *na* focus and verb-copy clefts (`focus-na-cleft`, `predicate-cleft-pcm`);
serial verbs and instrument chains (`serial-verbs-pcm`, `take-instrument-chains`);
reduplication and ideophones (`reduplication-pcm`, `ideophones-pcm`); lexical tone
(`tone-and-pitch-pcm`); labial-velars (`labial-velars-kp-gb`); the English continuum and
Nigerian-language insertions (`naija-and-english`, `continuum-shifting-pcm`,
`continuum-pronunciation-pcm`, `local-language-insertions`); deep Delta Naija
(`deep-naija-recognition`, `deep-naija-production`); the two spellings (`everyday-spelling-pcm`,
`sno-spelling-layer`); the religious register (`religious-register-pcm`); banter
(`yabis-and-banter`). Not applicable to Naija: noun classes, case, grammatical gender,
classifiers, honorific morphology, evidential morphology, script track.

---

## §2 Grammar and usage notes, per concept

187 blocks, one per concept id, by level then category, in map order. Counts tagged
[V computed UD] are from the train + dev run described in the header; counts tagged [V-doc map]
are the map's full-treebank [M] counts.

**Mastery evidence (applies to every block; `MasteryRule.swift`, `curriculum-map.md` §2).** A
concept is mastered when the estimate reaches the earn line (about 85%) and the learner has correct
graded answers on **two different days**, covering **recognition** (picking the right answer) and
**recall** (typing or arranging the form), plus, for a **grammar** concept, **one productive use**:
a typed answer or correct use in a Talk/Text scene judged by `SceneJudge`. A concept flagged
"Recognition only." in the map is mastered on recognition alone, on two days. No block sets its own
percentage; where a block names an item type, it says which of these three it supplies. By
category, unless a block says otherwise:
- **Grammar:** recognition = a clip-line choice; recall = a typed slot fill or card arrangement with
  the form; productive = a typed answer or a Text-scene target that needs the form.
- **Vocabulary:** recognition = picture or clip choice; recall = typing the word (everyday spelling,
  every variant accepted).
- **Phrasing and register:** recognition = choosing the fitting frame for a situation; recall and
  the proof turn = a Text-scene target judged by `SceneJudge`.
- **Pronunciation:** practice only, outside level-up (D8); never a proof route.

**Feed path.** The For you feed proves mastery only through concept-tagged graded items booked via
`AppStore.recordConceptAnswer`: grammar by a tagged recall quick check on a clip line plus a
Text-scene target for the productive use; vocabulary by tagged recognition and recall quick checks;
phrasing and register by a scene target; recognition-only concepts by tagged clip recognition checks
on two days. Watching never counts, and **Say it attempts are practice: they prove nothing**.

**Speech is not a proof route for pcm at launch.** No live pcm recogniser is built and ElevenLabs
Agents do not accept pcm ([V-doc `docs/languages/pcm.md` §4]). Every block whose task is spoken also
has a typed Text-scene route, which is the proof; speaking becomes a proof route only after the
chunked recogniser passes its 50-attempt check.

### A1

#### `no-inflection-pcm` · A1 · grammar
- **Form:** one invariant form per verb and noun; tense, aspect and mood as separate preverbal words (*dey, go, don, bin*); plural optional.
- **Meaning and use:** the frame for everything else: the learner stops looking for endings and starts listening for the word before the verb.
- **Typical errors:** es, pt-BR, fr, hi natives add person or tense endings or English *-ed/-s* by analogy; English *-s, -ing, -ed* in English-leaning speech is accepted, not an error [V-doc map decision 1].
- **Teach and test:** taught as an orientation card; recognition: spot the time word or marker that carries tense in a clip line; recall and productive use (its own items, not credited from other concepts): type a marker-only frame for an English prompt with no English ending (SUBJ + *go* + VERB, not VERB + *-ed*), on two days.

#### `pronouns-pcm` · A1 · grammar
- **Form:** *I/a, me* (object; *mi* in SNO and APiCS), *you/yu, im, e, we, una, dem*, and *de* "they" as a subject before a marker or verb; subject, object and emphatic forms differ mainly by tone [V-doc AP17 F13, F17]; *una* 233, *dem* 810, *me* 867 (*mi* 2), *de* 1,104 of which 1,076 are subjects (UPOS PRON, deprel nsubj) [V computed UD].
- **Meaning and use:** one third-person form for he, she and it; *una* is plural "you" and the everyday form, not polite or rude; *e* also serves as the dummy subject for weather and "there is".
- **Typical errors:** en learners use *im* for objects only or avoid *e*; es/pt-BR/hi/fr expect a gender split; zh-Hans transfers well (one spoken third person).
- **Teach and test:** chunk first (subject + *dey*); recognition of *a* for *I* and of *de* for "they" in fast speech; recall: choose the pronoun in a slot; productive: a typed answer with *una* or *dem/de* as subject.

#### `object-clitic-am` · A1 · grammar
- **Form:** *am* after the verb for a third-person object (him, her, it) [V-doc AP17 F59]; 1,235 [V computed UD], rank 12.
- **Meaning and use:** the everyday third-person object; the coda of the verb resurfaces before it (§3).
- **Typical errors:** en hear "I am" and misparse; learners drop it and leave the verb bare; es/pt-BR/fr try to place it before the verb like their clitics.
- **Teach and test:** contrast with *me, you, dem* objects; recognition: who/what is *am* in a clip; recall and productive: type VERB + *am* in a slot.

#### `bare-verb-reading-pcm` · A1 · grammar
- **Form:** no marker: action verb = completed past, state verb (*like, know, want, sabi*) = present [V-doc AP17 F51].
- **Meaning and use:** the factative default; context and time words settle the reading.
- **Typical errors:** en read an unmarked action verb as present (central error, map contrast notes); zh-Hans transfers well.
- **Teach and test:** recognition: sort clip lines by "already happened" vs "true now"; then contrast with *dey* + VERB; recall: type the bare verb (no marker, no *-ed*) for an English past prompt; productive: a Text-scene turn telling what happened yesterday with bare verbs.

#### `possessive-before-noun-pcm` · A1 · grammar
- **Form:** possessor + noun: *my, your, im* (or *his/her*), *our* (*awa* in SNO), *una, dem* or a name before the possessed noun; NAME + *im* + NOUN also occurs [V-doc AP17 F37, F38]; *my* 757, *your* 504, *our* 207 as possessors [V computed UD]; English-leaning *his, her, their* accepted.
- **Meaning and use:** all possession, kin and body parts; *my* 757 [V computed UD].
- **Typical errors:** fr/es/pt-BR put the possessor after (*de*-constructions); hi transfers order; en use *'s*, which is accepted from English-leaning speakers.
- **Teach and test:** with `family-vocab`; recognition of the NAME + *im* + NOUN pattern; productive: build possessive phrase from two cards.

#### `determiners-di-one` · A1 · grammar
- **Form:** *di* "the", *one* "a, one", both before the noun and both optional [V-doc AP17 F28–F30]; *di* 2,504, *one* 801 [V computed UD].
- **Meaning and use:** a bare noun can be definite, indefinite, singular, plural or generic; *di* marks known referents.
- **Typical errors:** hi and zh-Hans learners omit them (fine); en, es, fr over-use *di* where a bare noun is natural; nobody is marked wrong for either.
- **Teach and test:** recognition first (spelling *di* vs English *the*); accept bare or marked nouns in production; recall: type *di* or *one* in a slot where English needs an article; productive: one typed noun phrase in a Text-scene turn.

#### `plural-dem-pcm` · A1 · grammar
- **Form:** NOUN + *dem* for plural when it matters; English *-s* accepted [V-doc AP17 F22, F23].
- **Meaning and use:** plural is usually unmarked with numbers or context; *dem* after a noun is the same word as "they".
- **Typical errors:** es/fr/pt-BR/en mark plural everywhere; learners misread NOUN + *dem* as "them".
- **Teach and test:** listening contrast: *dem* as pronoun vs plural; productive item accepts unmarked, *dem* or *-s*.

#### `stative-verbs-as-adjectives` · A1 · grammar
- **Form:** SUBJ + quality word with no copula; quality words take markers like verbs (*don*, *go*, *dey*) [V-doc AP17 F3, F74].
- **Meaning and use:** describing people, food and things; *dey* + quality reads "becoming".
- **Typical errors:** en/es/fr/pt-BR and hi (Hindi predicate adjectives need *hai*) insert *be* or *na*; zh-Hans transfers well (bare predicate adjectives).
- **Teach and test:** taught with `copula-na-be` and `locative-dey` as the three "is" (map placement note); recognition: which slot takes nothing; recall: type SUBJ + QUALITY with no copula; productive: describe a pictured dish or person in a Text-scene turn.

#### `copula-na-be` · A1 · grammar
- **Form:** *na* and *be* between subject and noun; *no be* negative; sentence-initial *na* as "it's" [V-doc AP17 F73]; *na* 1,839, *be* 985 [V computed UD].
- **Meaning and use:** identity, names, jobs, what something is; *na* is also the focus marker later (`focus-na-cleft`).
- **Typical errors:** learners use *be* or *na* before quality words; en natives translate every "is" as *be*.
- **Teach and test:** three-way "is" sort (noun / quality / place) as recognition; recall and productive: type name + job with *na*.

#### `locative-dey` · A1 · grammar
- **Form:** SUBJ + *dey* + place; *dey* alone for "being well, existing" [V-doc AP17 F75]; same spelling as progressive, tone differs (low-tone progressive in AP17 notation).
- **Meaning and use:** where someone is, "I'm fine", existence.
- **Typical errors:** learners use *na* before places; es/pt-BR natives expect a separate locative verb (*estar*) and do well once mapped.
- **Teach and test:** after `copula-na-be`; recognition: place vs action reading of *dey* in clips; recall: type SUBJ + *dey* + PLACE for a "where is" prompt; productive: say where you are in a Text-scene turn; no tone production is scored.

#### `negation-no-pcm` · A1 · grammar
- **Form:** *no* before the verb or marker in nearly every negative; the irrealis *for* comes before *no* (`irrealis-for-conditional`) [V-doc AP17 F44 comment]; *no be* negates *na* [V-doc AP17 F100]; 1,644 [V computed UD].
- **Meaning and use:** the single negator; no auxiliary support.
- **Typical errors:** en insert *don't* (English-leaning, accepted in recognition, flagged as avoidance in production per decision 3); fr/es/pt-BR transfer *no/não/ne* well.
- **Teach and test:** negate a slot frame; recognition of *no* + marker order (A2 builds on it).

#### `progressive-habitual-dey` · A1 · grammar
- **Form:** *dey* + VERB for ongoing and habitual action; *dey* + state for becoming [V-doc AP17 F46–F48].
- **Meaning and use:** the most frequent form in speech (3,608 for *dey* overall [V computed UD]); covers "is doing" and "usually does".
- **Typical errors:** en over-use it as a plain present for states; learners confuse it with locative *dey*.
- **Teach and test:** contrast with bare verb (past) in pairs; recognition: now/usually/already in clips; recall: type *dey* + VERB for an "is doing" prompt; productive: a Text-scene turn about what you are doing.

#### `future-go` · A1 · grammar
- **Form:** *go* + VERB; *go dey* "will be doing"; *no go* "won't" [V-doc AP17 F43, F44].
- **Meaning and use:** future and intention; *go* is also the motion verb, so *go go* sequences occur.
- **Typical errors:** learners read marker *go* as motion; fr/es/pt-BR map to their *aller/ir* futures well.
- **Teach and test:** distinguish marker from motion verb in clips; productive: plan with *go*.

#### `questions-pcm` · A1 · grammar
- **Form:** rising intonation; *abi*, *shebi* before the statement, or *abi* as a tag after it (UD *abi*: 10 sentence-initial, 30 medial, 8 final [V computed UD]); question words first: *wetin* (393 [V computed UD]), *who, where, when, how, why, how much*, *which*.
- **Meaning and use:** everyday questions; *abi/shebi* seek agreement; *wetin* is the identity word of Naija questions.
- **Typical errors:** en invert or add *do*; hi and zh-Hans keep question words in place (in-situ), so the fronting rule needs practice.
- **Teach and test:** chunked questions first (*wetin* + noun); listening for the rise (with `question-intonation`); productive: ask price, place, name.

#### `have-get` · A1 · grammar
- **Form:** *get* for possession; *e get* for "there is"; *no get* for "have not / there is no" [V-doc AP17 F64, F77, F78]; *get* 648 [V computed UD].
- **Meaning and use:** possession and existence share one verb.
- **Typical errors:** en learners use *have* (English-leaning, accepted) or read *get* as "obtain"; es/fr/pt-BR existentials (*hay, il y a, tem*) map well to *e get*.
- **Teach and test:** pair with `locative-dey` (existence vs location); productive: what you have / what there is.

#### `modals-wan-fit` · A1 · grammar
- **Form:** *wan* + VERB "want to, about to"; *fit* + VERB "can, may"; *no fit* "cannot" [V-doc AP17 F55, F97]; *wan* 347, *fit* 369 [V computed UD].
- **Meaning and use:** wishes, ability, permission and possibility.
- **Typical errors:** *wan* as "about to" is missed by all groups; en confuse *fit* with "suitable".
- **Teach and test:** listening: wish vs imminent; productive: request and ability frames.

#### `imperative-make-we` · A1 · grammar
- **Form:** bare VERB for commands; *no* + VERB for "don't"; *make we* for "let's"; *abeg* softens [V-doc AP17 F56].
- **Meaning and use:** instructions, suggestions, passing on simple instructions (mediation can-do).
- **Typical errors:** fr/es/pt-BR natives look for imperative forms; en misread *make* as "cause".
- **Teach and test:** follow a three-step instruction clip; productive: suggest with *make we*.

#### `preposition-for-pcm` · A1 · grammar
- **Form:** *for* as general locative and goal (in, at, on, to); *from, with/wit, inside*; often no preposition after motion verbs [V-doc AP17 F79–F81]; *for* 1,595, *inside* 292 [V computed UD].
- **Meaning and use:** location, time and purpose; English-like prepositions are accepted.
- **Typical errors:** en read *for* as purpose only; fr/es/pt-BR over-specify (*in/on/at*).
- **Teach and test:** map one *for* to several English prepositions on picture cards; productive: where people are.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core nouns, verbs and function words of daily life; the Naija-only layer front-loaded (*pikin* 108, *sabi* 53, *wahala* 45, *oga* 70 [V computed UD]).
- **Size and band:** ~400 lemmas of the A1 ~1,000 band (§4), ranks 1–1,000 of the spoken list.
- **Each entry carries:** display spelling, SNO spelling, variants, origin tag (en / pt / yo / ig / ha / other), tone pattern only where contrastive, English gloss.
- **Teach and test:** English-cognate words get recognition drills; Naija-only words get recall and production; the concept is proven on its Naija-only layer (recognition and recall on two days); receptive and productive word counts tracked apart (map vocabulary section).

#### `numbers-time` · A1 · vocabulary
- **Scope:** English-derived numerals, naira and kobo, clock times, dates; ordinals with *number* + numeral and English ordinals [V-doc AP17 F35].
- **Size and band:** ~60 items; all within ranks 1–2,000.
- **Each entry carries:** display and SNO spelling, how prices are said aloud in markets (thousands shorthand to verify [I]).
- **Teach and test:** listening to prices and times in clips (recognition); recall: type a heard price; productive: say or type a price and a time.

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, children, siblings, extended kin; *mama, papa, pikin, brother, sister*, also used for non-relatives.
- **Size and band:** ~30 items, A1 band.
- **Each entry carries:** literal kin meaning and address use (with `respect-and-address-terms`); *sister* also "nurse" flagged for `false-friends`.
- **Teach and test:** family-tree recall; recognition of kin words used for strangers in clips.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** Nigerian everyday food and drink, the buka and the market; *chop* (verb and noun), *tea* for hot drinks [V-doc map, AP17 lexicon].
- **Size and band:** ~60 items, A1–A2 band; Yoruba/Igbo/Hausa-origin food names tagged.
- **Each entry carries:** origin tag, tone pattern for African-origin words (fully tone-specified per AP17 F120), regional variant names (verify [I]).
- **Teach and test:** picture match, then ordering at a buka in `everyday-transactions`.

#### `home-vocab` · A1 · vocabulary
- **Scope:** house, compound, rooms, objects; electricity words (*light*, *NEPA*) flagged (verify current use [I]).
- **Size and band:** ~50 items, A1 band.
- **Each entry carries:** display and SNO spelling; English-cognate flag.
- **Teach and test:** mostly recognition for en natives; recall for others.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colour words used as state verbs [V-doc AP17 F116]; green/blue overlap for some speakers.
- **Size and band:** ~12 items.
- **Each entry carries:** stative use (no copula) linked to `stative-verbs-as-adjectives`.
- **Teach and test:** colour + no-copula slot; recognition only for the green/blue note.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts; *hand* covers hand and arm [V-doc AP17 F112]; finger and toe are separate words (*to* "toe" in acrolectal speech) [V AP17 F113 comment]; *leg* for leg and foot [I] (verify); body part as subject of pain.
- **Size and band:** ~30 items.
- **Each entry carries:** the wider range where it differs from English; `false-friends` link.
- **Teach and test:** point-to-picture items with the wide ranges; productive with `health-vocab` at A2.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** clothes, shoes, native wear, wrappers.
- **Size and band:** ~30 items.
- **Each entry carries:** origin tag for local garment names; English-cognate flag.
- **Teach and test:** picture match; market-buying role-play.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** sun, heat, rain, harmattan; rain "falls" [V-doc AP17 F65]; dummy *e* for weather.
- **Size and band:** ~20 items.
- **Each entry carries:** the verb that collocates (fall, shine, hot).
- **Teach and test:** weather clip listening; productive with the dry/rainy seasons.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** market, junction, bus stop, park, church, mosque, school, hospital, office.
- **Size and band:** ~40 items.
- **Each entry carries:** Nigerian sense where it differs (*park* as motor park, verify [I]).
- **Teach and test:** map labelling; directions role-play.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *go, come, reach, enter, turn*, junctions and landmarks; *reach* 119 [V computed UD].
- **Size and band:** ~25 items.
- **Each entry carries:** whether the verb takes *for* or nothing before the place.
- **Teach and test:** follow a directions clip on a map; give two-step directions.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs and trades with *na/be*; *oga* for boss.
- **Size and band:** ~30 items.
- **Each entry carries:** English cognate flag; local trade names tagged by origin.
- **Teach and test:** introduce a person's job; recognition of *oga* as boss and as address term.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** English day and month names in Naija pronunciation; rainy and dry (harmattan) seasons.
- **Size and band:** ~25 items.
- **Each entry carries:** SNO spelling where it reflects the Naija vowels.
- **Teach and test:** dates in listening; season contrast with four-season natives (zh-Hans, fr, es, en).

#### `common-adjectives` · A1 · vocabulary
- **Scope:** big, small, fine, sweet, bad, plenty; degree after the word (*well well* 111 [V computed UD]) or doubling.
- **Size and band:** ~40 items.
- **Each entry carries:** stative use; common intensifier collocate.
- **Teach and test:** describe food and people; recognition of doubling for intensity (B1 `reduplication-pcm` formalises).

#### `common-verbs` · A1 · vocabulary
- **Scope:** *go, come, get, make, know/sabi, see, talk/yarn, take, put, carry, give, chop, comot, waka*.
- **Size and band:** ~80 verbs, A1 band; all in UD top 1,000 [V computed UD].
- **Each entry carries:** Naija-only vs cognate flag; serial-verb partners (*carry come*).
- **Teach and test:** recall for the Naija-only verbs; productive use in marker frames.

#### `vowel-system-pcm` · A1 · pronunciation
- **Contrast:** seven oral vowels written with five letters; open vs closed *e* and *o*; full vowels, no schwa [V-doc W, SNO, AP17 F121, F123]. The consonant notes (palatal nasal *ny*, prenasalised sounds, *h*) now sit in `labial-velars-kp-gb`.
- **Scoring:** transcript-only today (no phonetic score); later alignment-based gross vowel identity (§3).
- **Minimal-pair families:** open/closed *e*; open/closed *o*; English schwa words said with full vowels.
- **Teach and test:** listen-and-repeat; recognition: pick the vowel heard; outside level-up (D8).

#### `th-stopping-pcm` · A1 · pronunciation
- **Contrast:** English *th* corresponds to *t* and *d* (*ting, dis, dat*) [V-doc AP17 F127]; *dat* 902, *dis* 844 [V computed UD].
- **Scoring:** English *th* is shown, never scored wrong (map decision).
- **Minimal-pair families:** *t/th*, *d/th* in cognates.
- **Teach and test:** reading BBC-style spelling aloud; framing as Naija phonology, never "lazy English".

#### `final-consonants-pcm` · A1 · pronunciation
- **Contrast:** codas partly or fully deleted; they resurface before vowels, *am* and *o* [V-doc AP17 F119].
- **Scoring:** both realisations accepted.
- **Minimal-pair families:** verb + *am* vs verb alone (coda present vs absent).
- **Teach and test:** listening: hear the verb before *am*; teaches recognition of the same word in two shapes.

#### `labial-velars-kp-gb` · A1 · pronunciation
- **Contrast:** double-closure *kp* and *gb* vs plain *k, p, g, b* [V-doc SNO digraphs]; also the other consonants English lacks: palatal nasal *ny* [V-doc AP17 F128] and prenasalised sounds in African-origin words [V-doc AP17 F129]; *h* is present [V-doc AP17 F130] (map re-described 9 Dec 2026).
- **Scoring:** later alignment check of *kp/gb* vs *k/b* (§3); none today.
- **Minimal-pair families:** *kp* vs *k*; *gb* vs *b*, in loans and ideophones.
- **Teach and test:** articulation video; recognition in frequent words (*kpai*); hi and zh-Hans have no labial-velars, en neither.

#### `everyday-spelling-pcm` · A1 · pronunciation
- **Contrast:** BBC-style everyday spelling (*dey, wey, wetin*) as display; variants *sey/say/se* (complementiser), *make/meh*, *wan/wanna* all accepted [V-doc BBC]; *de* is NOT a variant of *dey* in a subject slot: in UD it is the subject pronoun "they" (1,076 of 1,104 nsubj [V computed UD]), so the normaliser folds *de* into *dey* only in a marker or verb slot.
- **Scoring:** grader normalisation table (map decision 2); never a spelling penalty for a common variant.
- **Families:** English-spelled vs Naija-spelled cognates (*people/pipo*).
- **Teach and test:** reading captions; matching variants; typing needs no special characters (S2).

#### `sno-spelling-layer` · A1 · pronunciation
- **Contrast:** SNO letters and digraphs (*ch, gb, kp, sh, zh*), acute accent on contrastive high tone only [V-doc SNO].
- **Scoring:** accepted, never required.
- **Reading aid and fading (S3):** SNO line shown under every taught word and as a caption toggle; default on for A1–A2 taught items, off by default from B1, learner can turn it back on *(judgement)*.
- **Teach and test:** match SNO to everyday spelling; recognition only.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** English letter names in Nigerian pronunciation.
- **Scoring:** transcript-only (letters recognised).
- **Families:** letters that differ in vowel quality from British/American names (verify [I]).
- **Teach and test:** spell a name or phone number aloud; dictation item.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise turns a statement into a yes/no question (70% of yes/no questions per AP17 F103 [V-doc map]).
- **Scoring:** coarse F0 final-rise check only (§3).
- **Families:** statement vs question pairs from clips.
- **Teach and test:** classify clip lines as question or statement; imitate the rise.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** name, age, origin, where you stay, work, family links to Nigeria.
- **Frame by label:** *name* + *na* + NAME; SUBJ + *dey stay* + *for* + PLACE, taught as a fixed chunk before `progressive-habitual-dey` and `preposition-for-pcm` are analysed; SUBJ + *be* + JOB.
- **Register boundary:** peer-level; to elders add greeting and title first (`greetings-politeness`).
- **Teach and test:** guided self-introduction; proof route: a typed Text-scene turn with four facts, judged by SceneJudge; speaking it is practice until the chunked pcm recogniser passes its 50-attempt check (`docs/languages/pcm.md` §4).

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, music, people, places.
- **Frame by label:** SUBJ + *like* + THING; THING + *dey sweet* + PERSON (experiencer as object) [V-doc AP17 F67].
- **Register boundary:** neutral; strong dislike words wait for B1.
- **Teach and test:** recognise the reversed experiencer frame (THING + *dey sweet* + PERSON, a chunk at A1; prerequisite `progressive-habitual-dey` added); recall: pick and type the frame; productive: two likes and one dislike in a Text scene.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** market stall, shop, bus, keke, okada; asking price, mild bargaining.
- **Frame by label:** *how much* + NOUN; *abeg* + request; *make* + price as a fixed counter-offer chunk (A2 `make-subjunctive` analyses it; bargaining routines [I], verify).
- **Register boundary:** buyer–seller banter is normal; keep *abeg* polite.
- **Teach and test:** role-play with Kiri as seller as a typed Text scene (SceneJudge target: a price agreed and confirmed); voice is optional practice until the pcm recogniser is built.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** a greeting, reaction or short post in a group chat or comment thread.
- **Frame by label:** greeting + particle *o*, used as a fixed chunk at A1 (`sentence-particles-o-sha` analyses *o* at A2); reaction interjections (B1 formalises).
- **Register boundary:** forms and official fields stay in English.
- **Teach and test:** write a two-line post in everyday spelling; grader accepts variants.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** pass on a name, price, time or place from an English sign or another person.
- **Frame by label:** *e sey* + information; *dem sey* + information, both taught as fixed lexical chunks at A1 (recall accepts the chunk); *sey* itself is analysed in `complement-sey` (A2).
- **Register boundary:** informal relay between peers.
- **Teach and test:** read an English sign, type the relay in Naija (Text-scene target: all key facts kept).

#### `greetings-politeness` · A1 · register
- **Situation:** time-of-day greetings, greeting elders, *how far*, *how body*, thanks, sorry, leave-taking; *o* warms [V-doc AP17 F107].
- **Frame by label:** greeting + *o* (a fixed chunk at A1; *o* is analysed at A2); greeting + title (*sir, ma*: *ma* 40 [V computed UD]).
- **Register boundary:** *how far* is peer-level and not for elders *(judgement)*, to check against Deuber 2005 and BBC News Pidgin usage, otherwise stays [I]; greeting elders first is expected [I].
- **Teach and test:** pick the right greeting for a pictured person; produce greeting + title.

#### `naija-and-english` · A1 · register
- **Situation:** where Naija and English are used; status as a full language.
- **Frame by label:** none; orientation concept.
- **Register boundary:** school, government and forms in English; daily life in Naija; switching is normal.
- **Teach and test:** short explainer card; recognition quiz on where each is used; heritage learners get the stigma note in Kiri's voice.

### A2

#### `completive-don` · A2 · grammar
- **Form:** *don* + VERB/state; *don dey* "has started doing" [V-doc AP17 F43, F52]; *don* 743 [V computed UD].
- **Meaning and use:** completed action or newly reached state ("already", "has become").
- **Typical errors:** en read *don* as "done" only and miss the new-state reading; zh-Hans map it well to 了.
- **Teach and test:** contrast bare verb vs *don* + VERB; recognition: finished vs ongoing in clips; recall: type *don* + VERB for an "already" prompt; productive: rewrite a clip line with *don* in a typed answer.

#### `anterior-bin` · A2 · grammar
- **Form:** *bin* (also *been*) before verb or state [V-doc AP17 F45, F49]; rare: 85 [V computed UD].
- **Meaning and use:** past before past; a past state that no longer holds.
- **Typical errors:** learners over-use *bin* as a general past (bare verb already reads past).
- **Teach and test:** contrast "was true then, not now" pairs; production limited to state verbs first.

#### `marker-combinations-pcm` · A2 · grammar
- **Form:** fixed order: *bin* > *go* > *don* > *dey*; *bin dey, go dey, don dey, bin don* [V-doc AP17 F44].
- **Meaning and use:** layered time and aspect in narratives.
- **Typical errors:** wrong order; fr and es learners who know Haitian Creole transfer the idea (map contrast note).
- **Teach and test:** order-the-tiles item; listening: decode two-marker chains.

#### `negative-completive-never` · A2 · grammar
- **Form:** *never/neva* replacing *no* + *don*; *never* 63 [V computed UD].
- **Meaning and use:** "haven't yet, didn't", not only "never ever".
- **Typical errors:** the central en misreading; every group misreads it through English.
- **Teach and test:** explicit contrast card; recognition: "not yet" vs "never" items; recall: type *never* + VERB for "haven't yet"; productive: rewrite a clip line with *no* + *don* as *never* in a typed answer.

#### `negation-with-markers-pcm` · A2 · grammar
- **Form:** *no dey, no go, no bin*; *no* before these markers, but after the irrealis *for* (*for* + *no* + *bin* + *dey*) [V-doc AP17 F50; V AP17 F44 comment, ex 17-73].
- **Meaning and use:** negating ongoing, habitual, future and past.
- **Typical errors:** marker before *no*; en insert *don't/won't*.
- **Teach and test:** negate given marker frames; listening for *no* + marker.

#### `negative-concord-pcm` · A2 · grammar
- **Form:** *nobody, nothing, anybody* + *no* on the verb [V-doc AP17 F102]; *nobody* 22 [V computed UD].
- **Meaning and use:** the grammar of negative indefinites.
- **Typical errors:** en (taught at school to avoid it) and hi learners drop *no*; es/fr/pt-BR transfer concord well.
- **Teach and test:** recognise concord as correct; production accepts concord, never marks it as an error.

#### `sequential-con` · A2 · grammar
- **Form:** *con* (also *kon, come*) + VERB; 1,038 [V computed UD], rank 16.
- **Meaning and use:** "then, and so, ended up" in narrative.
- **Typical errors:** read as motion verb "come"; skipped in listening.
- **Teach and test:** story retell with *con* slots; listening: count the events; with `sequencing-a-story`.

#### `emphatic-possessive-own` · A2 · grammar
- **Form:** POSS + *own* for "mine, yours"; contrastive *own* [V-doc AP17 F39].
- **Meaning and use:** standalone possession and contrast.
- **Typical errors:** en say *mine* (English-leaning, accepted).
- **Teach and test:** whose-is-it items; productive contrast.

#### `demonstratives-dis-dat` · A2 · grammar
- **Form:** *dis, dat* before the noun; *dis one, dat one* as pronouns [V-doc AP17 F31–F33].
- **Meaning and use:** no singular/plural split.
- **Typical errors:** en add *these/those* (accepted); fr/es/pt-BR look for gender forms.
- **Teach and test:** point-and-name; *dat one* also anaphoric (B2 `reference-and-ellipsis-pcm`).

#### `reflexive-self-body` · A2 · grammar
- **Form:** POSS + *self* or POSS + *body*; *sef* "even"; reciprocal with *each other* [V-doc AP17 F87–F89].
- **Meaning and use:** reflexives, emphasis, reciprocity; *sef* 156 [V computed UD].
- **Typical errors:** *body* reflexive misread literally.
- **Teach and test:** recognition of *body* as reflexive; productive *self*.

#### `comparative-pass` · A2 · grammar
- **Form:** QUALITY + *pass* + STANDARD; *pass all* for superlative; *like*, *reach*, *the same* for equality; *no reach* "not as much as" (verify [I]); *too*, *too much* for excess [V-doc AP17 F41, F42]; *pass* 96 [V computed UD]. "*pass* alone for too much" was removed (no source).
- **Meaning and use:** comparing people, prices, places.
- **Typical errors:** en and es insert *more* (accepted as English-leaning); zh-Hans: the standard follows the adjective after *pass*, the reverse of Mandarin A 比 B ADJ (Cantonese 過 has the Naija order) [I].
- **Teach and test:** compare two pictured items (recognition); recall: type QUALITY + *pass* + STANDARD; productive: a comparative and a superlative in a Text-scene turn.

#### `serial-verbs-pcm` · A2 · grammar
- **Form:** VERB + (OBJ) + VERB with one subject: *carry come, carry go*; *give* second for the receiver [V-doc AP17 F84, F86]; *follow* + PERSON + VERB for "with, along with" (comitative) [V AP17 F70 comment].
- **Meaning and use:** direction, purpose, benefactive.
- **Typical errors:** es/fr/pt-BR/en insert *and* or *to*; zh-Hans transfer well.
- **Teach and test:** picture: bring vs take away; productive chain with *carry*.

#### `obligation-must-suppose` · A2 · grammar
- **Form:** *must* + VERB; *suppose* + VERB; *no suppose* (readings [I], verify).
- **Meaning and use:** obligation and expectation; *suppose* 68 [V computed UD].
- **Typical errors:** en read *suppose* as "assume".
- **Teach and test:** rule cards (should / must) for recognition; recall: type *must* or *suppose* in a slot; productive: a typed advice turn. Readings to check against Faraclas 1996 and UD deprel counts; [I] until then.

#### `make-subjunctive` · A2 · grammar
- **Form:** *make* + CLAUSE after *wan, tell, beg*; purpose *make* [V-doc AP17 F97, F98]; *make* 701, and UD's *meh* 185 (AUX 136, SCONJ 37) is the same word [V computed UD].
- **Meaning and use:** wishes about others, indirect commands, purpose.
- **Typical errors:** en and fr map *make* to "cause"; es/pt-BR/fr subjunctive natives transfer the idea.
- **Teach and test:** transform a command into "tell X *make*..."; listening: purpose vs causative.

#### `time-clauses-wen` · A2 · grammar
- **Form:** *when/wen, afta/after, before, till, since* + CLAUSE; *when* 290, *wen* 62, *before* 137, *after* 91 [V computed UD].
- **Meaning and use:** linking events in time; *before* also means "formerly" (see `time-words-and-duration-pcm`).
- **Typical errors:** BBC spelling *afta* vs transcript *after*: both accepted.
- **Teach and test:** order two events; with `sequencing-a-story`.

#### `quantifiers-pcm` · A2 · grammar
- **Form:** *all, some, plenty, many, every, each, everybody, nobody, half, small*, *how many, how much*; *all* 341, *some* 219, *everybody* 102, *plenty* 69, *many* 64 [V computed UD].
- **Meaning and use:** amounts in shopping, families and stories; *plenty* is also a state verb after the subject ("be plenty") [V AP17 F23 comment], which UD supports (*plenty* as clause head, deprel root, 15 of 69 [V computed UD]); *small* "a little" (position [I], verify).
- **Typical errors:** en and fr add *of* constructions; zh-Hans add classifiers (none exist).
- **Teach and test:** quantity pictures (recognition); *how many* vs *how much*; recall: type the quantifier in a slot; productive: a Text-scene shopping turn with *how many* or *plenty*; added 9 Dec 2026 (G14).

#### `place-words-on-top-pcm` · A2 · grammar
- **Form:** *on top, under, front, back, side, inside, middle, near*, after *for* or alone; *on top* 74, *inside* 292, *back* 136, *side* 50 [V computed UD].
- **Meaning and use:** exact location with *dey*; word order of place word and noun varies (verify [I]).
- **Typical errors:** learners stack English prepositions; hi natives expect postpositions.
- **Teach and test:** where-is-it picture items (recognition); recall: type *for* + place word for a pictured object; productive: give a location in a Text-scene directions task; added 9 Dec 2026 (G15).

#### `time-words-and-duration-pcm` · A2 · grammar
- **Form:** *now, now now, today, tomorrow, yesterday, before, since, till, sometimes, always*, *don tay*; *now now* 26, *since* 44, *till* 35, *don tay* 5 [V computed UD].
- **Meaning and use:** *now now* = right away (reduplication), *don tay* = it has been long; readings [I] (verify).
- **Typical errors:** *now now* read as "just now"; *before* read only as a conjunction.
- **Teach and test:** timeline cards (recognition); listening for duration; recall: type the time word for a timeline gap; productive: a Text-scene turn on how long something took (*don tay* or *since*); added 9 Dec 2026 (G16).

#### `complement-sey` · A2 · grammar
- **Form:** VERB + *sey* + CLAUSE after *say, tell, know, think, hear, want*; optional after *know, think* [V-doc AP17 F95, F96]; *sey* 1,595 tokens, all SCONJ (mark 982, discourse or quotative 250) [V computed UD]. The verb *say* (630, all VERB) is a different word and is not evidence for the complementiser; *say* and *se* are still accepted for *sey* in learner writing.
- **Meaning and use:** reporting, believing, hearing; the quotative *dem sey* "they say, it is said". Re-levelled from B1 on 9 December 2026 (frequency; the A1–A2 relay frames use it).
- **Typical errors:** read as the verb "say"; en insert *that*; all spelling variants accepted.
- **Teach and test:** chunk first (*dem sey*, *e sey*, met at A1), then analysed after *tell* and *think*; recognition: *sey* as "that" in clips; recall: type *sey* in a slot after *tell* or *think*; productive: report a thought in a typed Text-scene turn.

#### `sentence-particles-o-sha` · A2 · grammar
- **Form:** *o* (657), *sha* (62), *sef* (156), *abi* (48), *shebi* (8), *ehen* (98) [V computed UD].
- **Meaning and use:** warmth, insistence, concession, agreement-seeking, go-ahead.
- **Typical errors:** learners over-use *o* or read it as "oh"; zh-Hans natives map them to 啊/吧 well (sentence-final particles) [I].
- **Teach and test:** match particle to the speaker's attitude in clips; production limited to *o* and *abi* at A2.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** markets, prices, change, transfers, POS, phone credit and data.
- **Size and band:** ~50 items, A2 band (ranks to 2,000).
- **Each entry carries:** English-loan flag; current naira usage notes (verify [I]).
- **Teach and test:** transaction role-plays; listening to prices.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** danfo, keke, okada, park, go-slow, inter-city and village travel.
- **Size and band:** ~40 items.
- **Each entry carries:** city where the term is used (verify per city [I]).
- **Teach and test:** route planning role-play.

#### `health-vocab` · A2 · vocabulary
- **Scope:** symptoms, clinic, chemist, hospital; body part + *dey pain* + PERSON [V-doc AP17 F66].
- **Size and band:** ~40 items.
- **Each entry carries:** experiencer frame flag.
- **Teach and test:** describe a symptom; recognise the experiencer-object frame.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** daily activities, chores, work, order of the day.
- **Size and band:** ~40 items.
- **Each entry carries:** serial-verb partner where relevant.
- **Teach and test:** narrate a day with *dey* (habitual) and *con*.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** football, Super Eagles, music, owambe parties, church and community events.
- **Size and band:** ~40 items.
- **Each entry carries:** origin tag; cultural note link to `culture-and-ceremony-vocab-pcm`.
- **Teach and test:** match clips to activity; say what you do at weekends.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character; attitude, cleverness and cunning words (*yabas, jibiti, koni* as labels [V-doc AP17 lexicon]).
- **Size and band:** ~50 items.
- **Each entry carries:** connotation flag (praise / tease / insult).
- **Teach and test:** describe a pictured person; recognise teasing words.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** emotions; fear as subject or experiencer as subject [V-doc AP17 F68].
- **Size and band:** ~35 items.
- **Each entry carries:** both frames where they exist.
- **Teach and test:** match feeling to clip; say how you feel.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** farm, river, bush, animals; *man* / *woman* before an animal for sex [V-doc AP17 F117].
- **Size and band:** ~40 items.
- **Each entry carries:** origin tag; folk-tale use (tortoise tales).
- **Teach and test:** picture match; Rhymes & tales items.

#### `tone-and-pitch-pcm` · A2 · pronunciation
- **Contrast:** high vs low on contrastive pairs (*sista* "sister" vs "nurse"; locative vs progressive *dey*) [V-doc AP17 F120, ex 17-213, 17-214]; pronoun emphasis by tone.
- **Scoring:** coarse F0 check on taught minimal pairs only (§3).
- **Minimal-pair families:** kin vs job word; locative vs progressive marker; plain vs emphatic pronoun.
- **Teach and test:** listening discrimination first; imitation with pitch trace; never blocks level-up.

#### `stress-and-rhythm-pcm` · A2 · pronunciation
- **Contrast:** full unstressed vowels give an even rhythm; most English-origin items carry one underlying tone that phrasal stress turns into a contour (stressed H becomes HL, stressed L becomes LH), while African-origin items are tone-specified on every syllable and do not shift; a rare downstepped high also occurs [V AP17 F120 comment]. This is why tone is scored only on taught minimal pairs.
- **Scoring:** none automatic today; shadowing feedback is qualitative.
- **Families:** English-stress cognates vs Naija rhythm.
- **Teach and test:** shadowing short clip lines.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences.
- **Frame by label:** *and, but, or, because, so, den, also*; *abi* also as "or" (UD tags 24 of 48 *abi* as CCONJ cc [V computed UD]; reading [I], verify); *so* 1,087, *because* 332 [V computed UD].
- **Register boundary:** neutral.
- **Teach and test:** join two clauses; listening for *so* as filler vs result.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** invite, accept, decline, fix time and place.
- **Frame by label:** *go* + VERB with a final rise; *make we* + VERB; refusals with *no fit* + VERB + reason.
- **Register boundary:** declining elders needs a softer route (verify [I]).
- **Teach and test:** chat role-play as a typed Text scene (SceneJudge target: arrangement fixed with time and place).

#### `online-transactions` · A2 · phrasing
- **Situation:** ordering and paying online, transfers.
- **Frame by label:** *don* + *send* + amount; checking status with *don* + VERB.
- **Register boundary:** forms and receipts stay English.
- **Teach and test:** chat with a seller; read an English receipt and relay it.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** pass on the gist of an English notice, a voice note or an announcement.
- **Frame by label:** *dem sey* + gist (prerequisite `complement-sey`, now A2); *wetin* + reporting verb as the lead-in.
- **Register boundary:** informal.
- **Teach and test:** mediation item: type the gist (Text-scene target: key points kept).

#### `group-task-language` · A2 · phrasing
- **Situation:** a simple shared task.
- **Frame by label:** *make we* + VERB; *wetin* + *you* + *tink*.
- **Register boundary:** peers; with elders, ask rather than propose *(judgement)*.
- **Teach and test:** group-planning scenario with Kiri.

#### `polite-requests` · A2 · register
- **Situation:** asking politely and for permission.
- **Frame by label:** *abeg* + request; *you fit* + VERB; *please*.
- **Register boundary:** *abeg* is polite among equals but not deference to elders (verify [I]).
- **Teach and test:** choose the request form by pictured listener.

#### `informal-messages` · A2 · register
- **Situation:** chat and social media.
- **Frame by label:** free spelling, abbreviations, English mixing, emoji.
- **Register boundary:** chat spelling is never marked wrong; formal messages go to English or `formal-register`.
- **Teach and test:** read and answer chat threads; grader normalises spelling.

#### `respect-and-address-terms` · A2 · register
- **Situation:** addressing bosses, elders, strangers and peers.
- **Frame by label:** *oga, madam, sir, aunty, uncle, mama, baba, bros, sisi*; *madam* 19 [V computed UD].
- **Register boundary:** respect from titles, kin terms and greeting form, not pronouns [V-doc AP17 F18]; hi natives drop the *aap* reflex.
- **Teach and test:** pick the address term per picture (recognition); recall: type the term for a pictured person; productive: address an elder in a Text scene (SceneJudge target: no bare name to an elder).

### B1

#### `relative-clauses-wey` · B1 · grammar
- **Form:** NOUN + *wey* + CLAUSE, followed either directly by the verb or marker or by a resumptive pronoun; both are accepted and neither is marked [V AP17 F92: resumptive 90% in the Port Harcourt lect, ex 17-157 and 17-158]; *wey* 1,359; next token PRON 645 vs AUX/VERB 541 [V computed UD] (not every PRON is resumptive).
- **Meaning and use:** who, which, that for all nouns.
- **Typical errors:** en and fr insert *who/qui*; learners think the gap is wrong or that the resumptive pronoun is an error (both are accepted).
- **Teach and test:** combine two clauses; listening: what *wey* refers to.

#### `focus-na-cleft` · B1 · grammar
- **Form:** *na* + FOCUS (+ *wey* + CLAUSE); *na im/naim*, *na so* [V-doc AP17 F104]; *na so* 183, *naim* 139 [V computed UD].
- **Meaning and use:** contrast and emphasis; "that's the one / that's how".
- **Typical errors:** learners confuse focus *na* with copula *na*; fr natives map to *c'est … qui* well.
- **Teach and test:** answer "who did it" with focus; listening for the focused element.

#### `reported-speech-pcm` · B1 · grammar
- **Form:** *sey* for statements, *if* for yes/no questions, *make* for commands; hearsay *dem sey*.
- **Meaning and use:** relaying talk; markers from the speaker's viewpoint (backshift rules [I], verify).
- **Typical errors:** es/fr/pt-BR backshift tense by habit.
- **Teach and test:** relay a voice note's three sentence types.

#### `irrealis-for-conditional` · B1 · grammar
- **Form:** *for* + VERB, often *for* + *bin*/*don* [V-doc AP17 F44 comment, ex 17-65, 17-73].
- **Meaning and use:** "would have, should have" (everyday readings to verify [I]).
- **Typical errors:** read as preposition *for*.
- **Teach and test:** regret and missed-chance clips (recognition first); recall: type *for* + VERB for a "should have" prompt; productive: one typed regret turn in a Text scene.

#### `if-clauses-pcm` · B1 · grammar
- **Form:** *if* / *if to say* + CLAUSE, result with *go* or *for*; *if* 630 [V computed UD].
- **Meaning and use:** real and unreal conditions (rule [I], verify).
- **Typical errors:** learners add English *would*.
- **Teach and test:** complete conditional frames; listening real vs unreal.

#### `causative-make` · B1 · grammar
- **Form:** *make* + PERSON + VERB; *wetin make* "why" (readings [I], verify).
- **Meaning and use:** causing, letting.
- **Typical errors:** confused with `make-subjunctive`.
- **Teach and test:** contrast pair cards (cause vs wish) for recognition; recall: type *make* + PERSON + VERB; productive: one typed "it made me ..." turn. Readings to check against Faraclas 1996; [I] until then.

#### `passive-dem-impersonal` · B1 · grammar
- **Form:** impersonal *dem* + VERB + *am*; patient as subject with a plain verb [V-doc AP17 F90].
- **Meaning and use:** news headlines and reports.
- **Typical errors:** en/es/fr look for a passive form and misread *dem* as specific people.
- **Teach and test:** headline reading (BBC-style); rewrite English passive into impersonal *dem*.

#### `reduplication-pcm` · B1 · grammar
- **Form:** doubled word for intensity, plurality, distribution, new word class [V-doc AP17 F26, F34]; *small small* 31 [V computed UD].
- **Meaning and use:** "gradually", "each", "very".
- **Typical errors:** zh-Hans/hi natives transfer well; en read it as baby talk.
- **Teach and test:** match doubled form to meaning (recognition); recall: type the doubled form for a "little by little" prompt; productive: one distributive or intensive use in a typed answer.

#### `take-instrument-chains` · B1 · grammar
- **Form:** *take* + OBJ + VERB for instrument or moved object; *with* alternative; *follow* + PERSON + VERB is the comitative counterpart [V-doc AP17 F69, F85; V AP17 F70 comment]; *take* 316 [V computed UD].
- **Meaning and use:** "with" and "bring/put X" chains.
- **Typical errors:** zh-Hans 把/用 transfer well; en insert *with* (accepted).
- **Teach and test:** describe a cooking sequence with *take* chains.

#### `naim-sequencing` · B1 · grammar
- **Form:** *naim*, *den* in narrative; *naim* 139 [V computed UD].
- **Meaning and use:** turning point, "and that's when" (function [I]; check against published descriptions and UD deprels).
- **Typical errors:** read as "name".
- **Teach and test:** story clips: mark the turning point (recognition); recall: type *naim* at the turning point of a gapped story; productive: a typed three-event retelling with *naim*. Function [I], to check against Faraclas 1996 and UD.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** work, school, WAEC, JAMB, hustle, business.
- **Size and band:** ~60 items, B1 band (2,001–3,000).
- **Each entry carries:** acronym expansions; Nigerian sense.
- **Teach and test:** talk about your work or study.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phones, data, network, apps, posting, going viral.
- **Size and band:** ~40 items.
- **Each entry carries:** English-loan flag (mostly recognition for en).
- **Teach and test:** troubleshoot-a-phone role-play.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** rent, landlord, compound, land, building.
- **Size and band:** ~40 items.
- **Each entry carries:** Nigerian sense (rent paid yearly etc. verify [I]).
- **Teach and test:** complain to a landlord (with `complaints-and-problems`).

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** offices, IDs, forms, banks (English terms, Naija talk).
- **Size and band:** ~40 items.
- **Each entry carries:** English term + Naija framing verbs.
- **Teach and test:** explain an English form in Naija.

#### `false-friends` · B1 · vocabulary
- **Scope:** *hear* for any sense, *hand/leg*, *carry*, *tea*, *sister* "nurse" [V-doc AP17 F112, F115].
- **Size and band:** ~40 items, keyed by native language.
- **Each entry carries:** English meaning vs Naija range; per-native notes.
- **Teach and test:** trap items in reading and listening; counterweight to cognate inflation.

#### `word-origins-pcm` · B1 · vocabulary
- **Scope:** English, Portuguese (*pikin, sabi*), Yoruba, Igbo, Hausa, Edo, Efik sources [V-doc AP17 F109, F110].
- **Size and band:** ~50 showcase items.
- **Each entry carries:** origin tag and etymon where verified.
- **Teach and test:** origin quiz; pt-BR/es bridge (*saber*).

#### `culture-and-ceremony-vocab-pcm` · B1 · vocabulary
- **Scope:** naming ceremonies, weddings (traditional and church), burials, parties and party cloth, church and mosque, village and hometown, titles; *church* 48, *village* 30 [V computed UD].
- **Size and band:** ~60 items; terms such as owambe and aso-ebi to verify [I].
- **Each entry carries:** origin tag, region, religious context; sensitivity note.
- **Teach and test:** describe a ceremony from a clip; added 9 Dec 2026 (V4).

#### `connected-speech-pcm` · B1 · pronunciation
- **Contrast:** reduction and fusion of pronouns, markers, particles (*a* for *I*, *e* for *im*, *naim*).
- **Scoring:** transcript-only; normaliser maps fused spellings.
- **Families:** full vs reduced pronoun; *na im* vs *naim*.
- **Teach and test:** dictation of fast lines; shadowing.

#### `continuum-pronunciation-pcm` · B1 · pronunciation
- **Contrast:** Naija vs English-leaning realisations of vowels, *th*, codas.
- **Scoring:** both accepted; the card shows which was produced.
- **Families:** cognate pairs said both ways.
- **Teach and test:** identify which way a speaker said it.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** holding the floor.
- **Frame by label:** *ehn* (289), *as in* (42), *you know* (147), *abi*, *so* [V computed UD].
- **Register boundary:** informal speech; fewer in news.
- **Teach and test:** spot fillers (recognition); recall: pick the filler that fits a pause; productive: one filler in a typed Text-scene turn (a recorded turn is practice only until the pcm recogniser is built).

#### `idioms` · B1 · phrasing
- **Situation:** everyday idioms from real clips only.
- **Frame by label:** none invented; each idiom shown with its source clip.
- **Register boundary:** flagged by register.
- **Teach and test:** meaning from clip context; no invented idioms anywhere.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling events in order.
- **Frame by label:** *con*, *den*, *afta*, *naim*.
- **Register boundary:** neutral.
- **Teach and test:** retell a skit's plot as a typed Text scene (SceneJudge target: the events in order with sequencers).

#### `expressing-opinion` · B1 · phrasing
- **Situation:** give and ask opinions.
- **Frame by label:** *tink* + *sey* + CLAUSE; *wetin* + *you* + *tink* as the question frame.
- **Register boundary:** blunt opinions are common among peers [I].
- **Teach and test:** opinion on a clip topic.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining reasons and results.
- **Frame by label:** *because, so, na why, dat na why*.
- **Register boundary:** neutral.
- **Teach and test:** explain why something happened in a clip.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** explaining a *wahala*, complaining firmly but politely.
- **Frame by label:** *abeg* + problem; NOUN + *no dey* + VERB (negated habitual) for what is failing.
- **Register boundary:** escalation to English with officials *(judgement)*.
- **Teach and test:** complaint role-play with Kiri.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** plans and wishes, hustle and japa talk (japa usage verify [I]).
- **Frame by label:** *wan* + VERB; *go* + VERB (*for* + VERB means "would/should have" and is not a plans frame). Prerequisites now `future-go`, `modals-wan-fit`.
- **Register boundary:** neutral; emigration talk can be sensitive.
- **Teach and test:** talk about next year's plans.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment threads.
- **Frame by label:** reaction interjections, agreeing with *na so*, disagreeing softly.
- **Register boundary:** play vs insult (C1 `yabis-and-banter`).
- **Teach and test:** reply to three real comments (attested, content-filtered).

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** retelling an English news item in Naija, as BBC Pidgin does.
- **Frame by label:** impersonal *dem*, *sey* reporting.
- **Register boundary:** semi-formal news register.
- **Teach and test:** mediation item graded on content and Naija grammar.

#### `checking-understanding` · B1 · phrasing
- **Situation:** checking, confirming, asking for repetition.
- **Frame by label:** *abi*; *get* with a final rise; *wetin* + *talk* for 'say again'.
- **Register boundary:** the *wetin* + *talk* repair can sound abrupt to elders (verify [I]).
- **Teach and test:** repair scenarios.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a Naija speaker and an English or other-language speaker.
- **Frame by label:** *e sey*; *dey ask* + *if*.
- **Register boundary:** informal.
- **Teach and test:** three-way scenario with Kiri.

#### `interjections-and-clicks-pcm` · B1 · phrasing
- **Situation:** reactions: *na wa, chai, haba, kai, ehen, A'a*, an alveolar click meaning "no" [V AP17 F108, ex 17-189], the teeth-suck for disapproval [V-doc AP17 F108].
- **Frame by label:** interjection alone or + *o*.
- **Register boundary:** the teeth-suck and some interjections are rude to elders [I]; early R4 warning here, and the A2 feed carries a content-strength label on skits.
- **Teach and test:** match interjection to emotion; recognition of rudeness.

#### `formal-register` · B1 · register
- **Situation:** formal settings mostly switch to Nigerian English; formal Naija in BBC Pidgin, radio news, campaigns, the Pidgin Bible.
- **Frame by label:** fewer particles, fuller forms, English loans.
- **Register boundary:** official writing stays English.
- **Teach and test:** classify clips as formal or informal Naija.

#### `continuum-shifting-pcm` · B1 · register
- **Situation:** natural switching to English and back.
- **Frame by label:** none; recognition of switch points.
- **Register boundary:** English is never a mistake (map decision 3).
- **Teach and test:** mark switches in a clip and say what they signal.

#### `regional-variety-recognition` · B1 · register
- **Situation:** Warri/Sapele, Port Harcourt, Lagos, Eastern, Northern Naija.
- **Frame by label:** distinctive markers per region as labels (verify each [I]).
- **Register boundary:** all accepted in production.
- **Teach and test:** guess-the-region listening on two days. Recognition only (flag now in the map).

#### `local-language-insertions` · B1 · register
- **Situation:** Yoruba, Igbo, Hausa words inside Naija (*oya* 25, *wahala* 45, *jare* 2 [V computed UD]).
- **Frame by label:** insertion + Naija frame.
- **Register boundary:** produce where a native would; regional colour.
- **Teach and test:** identify origin; accept insertions in production.

### B2

#### `predicate-cleft-pcm` · B2 · grammar
- **Form:** *na* + VERB (+ *wey*) + SUBJ + VERB copy [V-doc AP17 F105].
- **Meaning and use:** emphasis on the action itself.
- **Typical errors:** learners drop the copy; en have no model.
- **Teach and test:** recognise in skits; productive with a given verb.

#### `full-marker-system-pcm` · B2 · grammar
- **Form:** all combinations incl. *for* + *bin* + *don* + *dey*; post-verbal *finish* (92 [V computed UD]) [V-doc AP17 F44, F49].
- **Meaning and use:** complete time and aspect control.
- **Typical errors:** order errors in long chains.
- **Teach and test:** decode three-marker chains; produce two-marker chains.

#### `topic-and-dislocation-pcm` · B2 · grammar
- **Form:** TOPIC + resumptive pronoun + CLAUSE (left), CLAUSE + TOPIC (right) [V-doc AP17 F17; UD macrosyntax marks dislocation].
- **Meaning and use:** spoken argument and contrast.
- **Typical errors:** fr natives transfer well; others treat it as a repetition error.
- **Teach and test:** identify the topic in argument clips (recognition); recall: reorder cards into TOPIC + PRONOUN + CLAUSE; productive: one typed argument turn with a fronted topic.

#### `deep-naija-recognition` · B2 · grammar
- **Form:** deep Delta forms: the completives *kpakpa* and *taya* (with *finish*) [V AP17 F100 comment], ideophone-rich speech, deeper sound forms. Not *kom*: AP17's *ko̱m* is the mainstream *con* of `sequential-con` [V AP17 F44, F52, ex 17-87]; its inchoative reading belongs to `aspect-nuance-pcm`. Recognition only.
- **Meaning and use:** Delta comedy and storytelling.
- **Typical errors:** learners treat deep forms as errors or slang.
- **Teach and test:** recognition items only; needs FE-21 exemption from "one productive use" [V-doc README].

#### `reference-and-ellipsis-pcm` · B2 · grammar
- **Form:** resumptive *e*/*am*, *dat one*, *di one* + *wey*, *na so*, *so*, short answers, *too* vs *also*; *dat one* 134, *too* 137, *also* 32 [V computed UD].
- **Meaning and use:** tracking referents across turns (functions [I], verify).
- **Typical errors:** over-explicit noun repetition; misreading *dat one* as a demonstrative only.
- **Teach and test:** "who/what is meant" items over three-turn clips (recognition); recall: choose *dat one* / *di one* + *wey* / *na so* for a gap; productive: a typed reply that refers back without repeating the noun; added 9 Dec 2026 (G28).

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** news words as BBC Pidgin and Wazobia FM use them.
- **Size and band:** ~80 items, B2 band (3,001–4,500).
- **Each entry carries:** BBC spelling; English equivalent.
- **Teach and test:** headline comprehension.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** elections, states and zones, parties, security, community.
- **Size and band:** ~80 items.
- **Each entry carries:** neutrality note (no partisan framing).
- **Teach and test:** news summary items.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** prices, fuel, exchange rate, salaries, small business.
- **Size and band:** ~70 items.
- **Each entry carries:** loan flag.
- **Teach and test:** discuss a price-rise clip (UD has a fuel-price recording [V README file list]).

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** health campaigns, flooding, oil and the Delta, farming.
- **Size and band:** ~60 items.
- **Each entry carries:** loan flag; sensitivity note for Delta oil topics.
- **Teach and test:** campaign clip comprehension.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** Afrobeats, Afrobeat, highlife, fuji, Nollywood, skits, festivals.
- **Size and band:** ~60 items.
- **Each entry carries:** genre and era.
- **Teach and test:** describe a song or film.

#### `word-building` · B2 · vocabulary
- **Scope:** compounds, reduplication, suffixes (*wok/woka*), high-tone indefinite compounds [V-doc SNO; AP17 F21, F26].
- **Size and band:** ~40 patterns.
- **Each entry carries:** pattern label and tone note.
- **Teach and test:** derive agent nouns; recognise compounds.

#### `ideophones-pcm` · B2 · vocabulary
- **Scope:** manner and intensity words (*kpatakpata, zawai* labels) [V-doc AP17]; *kpatakpata* 0 in UD [V computed UD].
- **Size and band:** ~40 items; frequency from comedy clips, not UD.
- **Each entry carries:** tone on every syllable; origin tag.
- **Teach and test:** match ideophone to meaning; recognition first.

#### `afrobeats-and-street-lexicon` · B2 · vocabulary
- **Scope:** Afrobeats, street-pop and skit words, attested only, content-filtered. Recognition only.
- **Size and band:** ~100 items, from feed lyrics counts (count only).
- **Each entry carries:** source clip, date, age rating.
- **Teach and test:** recognition items only.

#### `fast-speech-reductions-pcm` · B2 · pronunciation
- **Contrast:** what drops in fast overlapping talk and what never does (markers stay).
- **Scoring:** transcript-only.
- **Families:** reduced vs full marker chains.
- **Teach and test:** dictation of skit lines; gist under speed.

#### `argument-connectors` · B2 · phrasing
- **Situation:** linking points.
- **Frame by label:** *first*, *again*, *because*, *so*, *na why*.
- **Register boundary:** semi-formal speech.
- **Teach and test:** structure a two-point case.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and opposing.
- **Frame by label:** *even sef*, *still*, *sha*, *but*.
- **Register boundary:** neutral.
- **Teach and test:** concede then counter.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting others in.
- **Frame by label:** *wetin* + *you* + *tink*; NAME + *o*; *abi*.
- **Register boundary:** turn-giving to elders first [I].
- **Teach and test:** group-discussion scenario.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** *e be like*, *fit*, *maybe*, *small* [V-doc AP17 F63].
- **Register boundary:** neutral.
- **Teach and test:** rephrase a blunt claim.

#### `online-collaboration` · B2 · phrasing
- **Situation:** working online with several people.
- **Frame by label:** task frames with *make we*, disagreement softeners.
- **Register boundary:** chat register.
- **Teach and test:** shared-task chat.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without offence.
- **Frame by label:** *no be* + CLAUSE as a softened denial; *abeg* + objection.
- **Register boundary:** elders not contradicted directly [I].
- **Teach and test:** disagree in a role-play.

#### `reformulating` · B2 · phrasing
- **Situation:** saying it another way.
- **Frame by label:** *as in* (42 [V computed UD]), *I mean*.
- **Register boundary:** neutral.
- **Teach and test:** repair when Kiri does not understand.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** detailed English argument retold in Naija.
- **Frame by label:** *sey*, *dem sey*, *add* + *sey*.
- **Register boundary:** semi-formal.
- **Teach and test:** mediation graded on argument structure.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** opening, developing, closing.
- **Frame by label:** sequence words + focus *na*.
- **Register boundary:** speech and comment register.
- **Teach and test:** a typed argument (opening, two points, close) as a Text-scene target judged by SceneJudge; a spoken version is practice until the recogniser is built.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** frequent pairings with *take, make, carry, give, put*.
- **Frame by label:** VERB + NOUN by slot, attested pairs only.
- **Register boundary:** neutral.
- **Teach and test:** collocation matching from corpus pairs.

#### `professional-writing-register` · B2 · register
- **Situation:** professional writing (mostly English) and Naija in BBC Pidgin, advertising, campaigns.
- **Frame by label:** written Naija conventions.
- **Register boundary:** contracts and official writing stay English.
- **Teach and test:** classify texts; write a short notice in Naija.

#### `naija-in-media-and-politics` · B2 · register
- **Situation:** BBC Pidgin (since 2017), Wazobia FM, adverts, campaign speech.
- **Frame by label:** none.
- **Register boundary:** neutrality in political content.
- **Teach and test:** compare a news item in Naija and English.

#### `code-switching-for-effect` · B2 · register
- **Situation:** switching for emphasis, humour, authority, closeness.
- **Frame by label:** switch points.
- **Register boundary:** never graded as error.
- **Teach and test:** explain why a speaker switched in a clip.

### C1

#### `aspect-nuance-pcm` · C1 · grammar
- **Form:** inchoative *dey*/*don*, aspect inside verb chains, factative default [V-doc AP17 F51–F53].
- **Meaning and use:** fine aspect control in narration.
- **Typical errors:** over-marking where the bare verb is natural.
- **Teach and test:** choose bare vs marked in narrative gaps (recognition); recall: type the right marker (or none) in a gap; productive: a typed narrative paragraph with inchoative *don* and *dey* (serves `cando.c1.grammar`).

#### `stance-particles-nuance` · C1 · grammar
- **Form:** *o, sha, ba, kwa, naw, sef, abi*; vocative *o* [V-doc AP17 F104, F107].
- **Meaning and use:** fine attitude distinctions.
- **Typical errors:** mismatched stance (insistence where warmth was meant).
- **Teach and test:** stance-matching with clip audio (recognition); recall: type the particle that gives the stated stance; productive: a Text-scene turn whose target is a stated stance (warmth vs insistence) (serves `cando.c1.grammar`).

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** academic and technical Naija (Naija Wikipedia, NLA writing).
- **Size and band:** ~150 items, C1 band (4,501–6,500).
- **Each entry carries:** SNO spelling (Wikipedia uses SNO-like spelling).
- **Teach and test:** read a Naija Wikipedia paragraph (licence CC BY-SA; quote with attribution).

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** attested proverbs and references, many from Nigerian languages.
- **Size and band:** ~60 items.
- **Each entry carries:** source, literal and intended meaning.
- **Teach and test:** meaning from context; never invented.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** *talk/yarn/tok*, *know/sabi*; *talk* 333, *yarn* 66, *know* 414, *sabi* 53 [V computed UD].
- **Size and band:** ~50 sets.
- **Each entry carries:** register and connotation.
- **Teach and test:** choose the word for a context.

#### `lagos-street-slang` · C1 · vocabulary
- **Scope:** fast-changing Lagos slang, attested only. Recognition only.
- **Size and band:** rolling list, dated.
- **Each entry carries:** first-seen date, source, age rating.
- **Teach and test:** recognition only.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** pitch and stress for emphasis, irony, emotion over lexical pitch.
- **Scoring:** qualitative; no automatic score.
- **Families:** same words, different attitudes.
- **Teach and test:** identify attitude from audio.

#### `sung-and-chanted-naija` · C1 · pronunciation
- **Contrast:** melody overriding word pitch and length.
- **Scoring:** none; listening only.
- **Families:** spoken vs sung lines (lyrics count-only, copyright).
- **Teach and test:** song-card comprehension on two days. Recognition only (flag now in the map).

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** persuading at length.
- **Frame by label:** focus, concession, rhetorical *abi*.
- **Register boundary:** heated debate norms (verify [I]).
- **Teach and test:** a typed debate turn with Kiri in a Text scene (SceneJudge target: a claim, a concession, a rebuttal); live voice is practice until the recogniser is built.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining Nigerian references to outsiders without caricature.
- **Frame by label:** *na* + definition frames.
- **Register boundary:** respectful.
- **Teach and test:** mediation item.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** idioms in real time.
- **Frame by label:** attested idioms only.
- **Register boundary:** by idiom.
- **Teach and test:** idioms in spontaneous replies.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** irony in skits and talk.
- **Frame by label:** none.
- **Register boundary:** irony with elders risky [I].
- **Teach and test:** spot irony in clips.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group.
- **Frame by label:** topic-shifters, *make we*.
- **Register boundary:** seniority norms [I].
- **Teach and test:** chair a scenario.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** telling a story the Naija way.
- **Frame by label:** *con*, *naim*, ideophones, audience particles.
- **Register boundary:** informal performance.
- **Teach and test:** a typed anecdote in a Text scene, judged on sequencers (*con*, *naim*) and particles; a recorded version is practice only.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining sources.
- **Frame by label:** reporting frames.
- **Register boundary:** semi-formal.
- **Teach and test:** two English sources into one Naija account.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** jokes, puns, skit humour.
- **Frame by label:** none.
- **Register boundary:** content filter.
- **Teach and test:** explain a skit joke.

#### `written-cohesion` · C1 · phrasing
- **Situation:** linking longer written Naija.
- **Frame by label:** connectors and reference (B2 `reference-and-ellipsis-pcm`).
- **Register boundary:** BBC-style written register.
- **Teach and test:** write a short feature paragraph.

#### `yabis-and-banter` · C1 · phrasing
- **Situation:** teasing and roasting (term and norms verify [I]).
- **Frame by label:** none invented.
- **Register boundary:** play vs real insult.
- **Teach and test:** classify exchanges as play or insult.

#### `register-switching` · C1 · register
- **Situation:** moving between Naija, Nigerian English and insertions.
- **Frame by label:** none.
- **Register boundary:** listener-driven.
- **Teach and test:** say the same thing to three listeners.

#### `online-tone-and-register` · C1 · register
- **Situation:** tone in comments and chats.
- **Frame by label:** particles and spelling as tone signals.
- **Register boundary:** warmth vs anger cues.
- **Teach and test:** rate the tone of comments.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults and swearing in skits and lyrics; recognised, never taught for use.
- **Frame by label:** none shown beyond content-filter policy.
- **Register boundary:** age-rated.
- **Teach and test:** strength-rating items on two days; nothing is ever produced. Recognition only (flag now in the map).

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** BBC Pidgin features, poetry, fiction (Sozaboy [I]), Nollywood scripts.
- **Frame by label:** none.
- **Register boundary:** written registers.
- **Teach and test:** read short licensed extracts; one recognition item on written-register grammar (SNO prose spellings and English-leaning sentence structure) [I] (G30).

#### `religious-register-pcm` · C1 · register
- **Situation:** sermons, prayers, the Pidgin Bible; *God* 289 [V computed UD].
- **Frame by label:** religious formulae by label (verify [I]).
- **Register boundary:** respectful; never parodied.
- **Teach and test:** sermon clip comprehension; one recognition item on the grammar of the Pidgin Bible register (formulaic openings, English-leaning connectors) [I] (G30); Bible text excluded from ranking (§4).

### C2

#### `deep-naija-production` · C2 · grammar
- **Form:** deliberate deep Delta forms.
- **Meaning and use:** storytelling, closeness, effect, with control.
- **Typical errors:** mixing deep forms inconsistently.
- **Teach and test:** controlled retelling in a deep style as a typed Text scene. An AI rubric rating of deep forms is NOT mastery evidence yet: no rated reference data exist (open item). `cando.c2.grammar` is now also served by `self-repair-and-restructuring`, so C2 grammar does not depend on this concept.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** social and emotional weight of words.
- **Size and band:** C2 band (6,501–9,000).
- **Each entry carries:** connotation notes.
- **Teach and test:** choose the word by effect.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** older and literary words, Fela lyrics, Sozaboy, Delta storytelling.
- **Size and band:** C2 band.
- **Each entry carries:** source and date.
- **Teach and test:** recognition in texts.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** fine pitch and rhythm control.
- **Scoring:** none automatic.
- **Families:** focus shifts by prosody.
- **Teach and test:** shadowing with rubric.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** all regional and diaspora accents; Cameroonian and Ghanaian Pidgin for recognition.
- **Scoring:** recognition only.
- **Families:** region-identification sets.
- **Teach and test:** listening only, on two days. Recognition only (flag now in the map).

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to lyrics, skits, catch-phrases.
- **Frame by label:** none.
- **Register boundary:** dated references flagged.
- **Teach and test:** explain an allusion.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding to agreement.
- **Frame by label:** *make we*, summarising frames.
- **Register boundary:** seniority norms.
- **Teach and test:** consensus scenario.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, irony in text, skit or lyric.
- **Frame by label:** analysis in Naija.
- **Register boundary:** semi-formal.
- **Teach and test:** analyse a clip.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise shades of meaning.
- **Frame by label:** hedges, particles.
- **Register boundary:** neutral.
- **Teach and test:** rewrite to shift nuance.

#### `genre-conventions` · C2 · phrasing
- **Situation:** song, skit, sermon, news, column.
- **Frame by label:** genre markers.
- **Register boundary:** per genre.
- **Teach and test:** identify genre from a fragment.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** hostility and misunderstanding online.
- **Frame by label:** de-escalating frames.
- **Register boundary:** chat.
- **Teach and test:** respond to hostile comment scenario.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring around a difficulty.
- **Frame by label:** *as in*, restarts.
- **Register boundary:** neutral.
- **Teach and test:** spontaneous turn with forced repair.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what deep, middle and English-like speech say about the speaker.
- **Frame by label:** none.
- **Register boundary:** avoid stereotyping.
- **Teach and test:** discuss clip speakers' choices.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutional language (mostly English) and Naija equivalents.
- **Frame by label:** public-communication frames.
- **Register boundary:** formal.
- **Teach and test:** render a public notice in Naija.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between regions, diaspora and outsiders.
- **Frame by label:** explanation frames.
- **Register boundary:** respectful.
- **Teach and test:** mediation scenario.

#### `language-status-and-standardisation` · C2 · register
- **Situation:** status debate, NLA orthography, Naija in education.
- **Frame by label:** none.
- **Register boundary:** argued from several sides.
- **Teach and test:** balanced spoken or written argument.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** (from the map's pronunciation section, itself [V] against AP17 and SNO on
8 December 2026; restated here as [V-doc map]):
- **Vowels:** seven oral vowels (*i, e, ɛ, a, ɔ, o, u*), written with five letters in both everyday
  spelling and SNO; no schwa; nasal vowels are minor allophones only [V-doc AP17 F121–F123].
  Length is not contrastive [I].
- **Consonants** (taught in `labial-velars-kp-gb`, `th-stopping-pcm`): English-like stops, fricatives and nasals minus the interdentals [V-doc AP17
  F127]; labial-velars *kp*, *gb* [V-doc SNO]; palatal nasal *ny* as a major allophone [V-doc AP17
  F128]; prenasalised segments in African-origin words [V-doc AP17 F129]; *h* present [V-doc AP17
  F130]; *ch*, *sh*, *zh* digraphs in SNO.
- **Syllables and codas:** codas partly or fully deleted in most environments, resurfacing before
  vowels, *am* and *o* [V-doc AP17 F119].
- **Tone:** two lexical tones, used lexically and grammatically, plus a rare, mostly
  post-lexical downstepped high [V AP17 F120 comment]. Most lexical items (in practice the
  English-origin ones) have a single underlying tone that interacts with phrasal stress: a
  stressed H becomes HL and a stressed L becomes LH. African-origin items are tone-specified on
  every syllable and do not shift [V AP17 F120 comment]. This is why tone is scored only on taught
  minimal pairs. A pitch-accent analysis also exists [V-doc W]. Most writing marks no tone; SNO marks contrastive
  high tone only.

**Hard contrasts by native language** *(judgement, from the map's contrast notes)*:
- **en:** full vowels in unstressed syllables (no schwa reduction); *th* → *t/d*; coda deletion
  heard as "dropped letters"; tone pairs; *kp/gb*. Heritage learners usually have all of these
  receptively.
- **es:** open/closed *e* and *o*; *h*; *kp/gb*; Spanish vowels otherwise transfer well.
- **zh-Hans:** must not over-tone every syllable (Naija tone is sparse); voicing contrasts
  *p/b, t/d, k/g* need attention; codas *-t, -k* are easier because Naija deletes them.
- **hi:** dental *t/d* make *th*-stopping easy; *kp/gb* new; *v/w* merger risk [I].
- **pt-BR:** open/closed *e* and *o* transfer; final vowel reduction must be avoided.
- **fr:** *h* present; open/closed vowels transfer; English-cognate pronunciations need the
  Naija vowel mapping.

**Connected speech:** pronoun reduction (*a* for *I*, *e* for *im*), *na im* → *naim*, coda
resurfacing before *am*, marker fusion in fast chains (`connected-speech-pcm`,
`fast-speech-reductions-pcm`).

**Intonation:** a final rise alone marks most yes/no questions (`question-intonation`); particles
*o*, *abi*, *sha* carry their own pitch shapes [I]; expressive contours layer on lexical tone.

**Script–sound mapping:** everyday spelling is English-based and loses the *e/ɛ* and *o/ɔ*
contrast and all tone; SNO is near-phonemic except for the same two vowel pairs and unmarked low
tone. The pronunciation card shows the SNO line and, on taught minimal pairs only, the acute high
tone.

**ASR and TTS** [V-doc `docs/languages/pcm.md` §4; I]: MMS and Omnilingual have `pcm`; output
spelling varies (Bible-domain text, no tone marks) and must pass the normaliser. No rated
pronunciation data exist, so: transcript-level feedback only today; with forced alignment later,
gross vowel identity, *kp/gb* vs *k/b*, and coda presence (never an error); F0 checks only on
taught tone pairs and the question rise. TTS voices for Naija are limited; no tone control can be
assumed [I].

**What the pronunciation card must show:** everyday spelling, SNO spelling, the accepted
realisations (Naija, regional, English-leaning) with which one the learner produced, a pitch trace
only on tone-pair items, and the "*th* and dropped codas are Naija phonology" note.

---

## §4 Frequency vocabulary plan

**Primary source: UD_Naija-NSC** (NaijaSynCor spoken treebank, dir. Bernard Caron),
https://github.com/UniversalDependencies/UD_Naija-NSC.
- **Licence checked at the source today (9 December 2026):** `LICENSE.txt`, fetched from
  https://raw.githubusercontent.com/UniversalDependencies/UD_Naija-NSC/master/LICENSE.txt, reads in
  full: "The treebank is licensed under the Creative Commons License Attribution-ShareAlike 4.0
  International. The complete license text is available at:
  http://creativecommons.org/licenses/by-sa/4.0/legalcode" [V]. The README's machine-readable
  metadata says "License: CC BY-SA 4.0", "Genre: spoken", "Lemmas: automatic", "UPOS: manual
  native" [V].
- **Why it clears for a commercial app:** CC BY-SA 4.0 has no NonCommercial term; commercial use
  is allowed with attribution, and share-alike binds only adapted material that is shared
  (`vocabulary-frequency-plan.md` §1.2 [V-doc]).
- **What it gives** [V computed, train + dev]: 8,268 sentences, 91,083 orthographic words, 4,391
  form types, 3,816 lemma types. Coverage by form: top 100 = 66.8%, 500 = 87.0%, 1,000 = 92.7%,
  2,000 = 96.8%. Coverage by lemma: 68.9%, 88.7%, 93.9%, 97.7%. These match the map's full-treebank
  figures (66.8%, 86.8%, 92.5%, 96.6%) [V-doc map].
- **Limits:** small, single project, mostly monologues (life stories, radio), so the content
  words skew (*God* 289, *school*, *money*); it cannot rank beyond about 3,800 lemmas.

**Fallback and upper-band source: FineWeb-2 `pcm_Latn`**,
https://huggingface.co/datasets/HuggingFaceFW/fineweb-2. Dataset card fetched today: front matter
`license: odc-by`; body: "The dataset is released under the **Open Data Commons Attribution
License (ODC-By) v1.0** … The use of this dataset is also subject to CommonCrawl's Terms of Use"
[V]. Attribution only, no share-alike. Use it, with pidginbible.com and the spam documents
removed (map measurement [V-doc]), for ranks above ~3,000 where UD runs out, and as a written
column. The underlying web pages stay their owners' copyright, so Okiri keeps **counts only**,
never text.

**Other inputs, weighted low:** Okiri's own corrected clip-pool captions (primary once ~20 h exist,
Okiri's own data, no third-party licence) [V-doc `docs/languages/pcm.md` §2]; Common Voice `pcm`
(13 validated hours, 987 sentences [V today]; licence CC0 [I], not re-checked: the page did not
render); Nigerian Pidgin ASR 1.0 (`license: cc-by-4.0` [V today]; read speech, ASR only); BBC News
Pidgin (counts only, BBC terms [V-doc]); Naija Wikipedia (CC BY-SA [V-doc], SNO lexicon for the
normaliser). **Not available:** FrequencyWords and wordfreq have no `pcm` list [I]; FLEURS has no
Naija [V-doc]; Leipzig could not be checked (anti-bot page today).

**Lemmatiser / segmenter.** Naija has no inflection, so lemmatisation is spelling normalisation
plus a few English-leaning folds. Segmenter: Okiri's own regex word tokeniser on the
`text_orthographic` tier (lowercase, letters and apostrophes; the same rule used for the counts
above; a multi-word count such as *now now* or *on top* is the number of adjacent token pairs
in that stream, so prosodic marks of the `text` tier never split or join a pair), Okiri code, no
third-party licence. Lemma reference: the UD `LEMMA` column (automatic,
per the README [V]), used to seed the fold table, which is a derived work and therefore inside the
CC BY-SA boundary if shipped. A Stanza `pcm` model trained on this treebank may exist (code
Apache 2.0) [I]; not needed and not recommended, because its model weights would raise their own
licence question.

**Normalisation rules** *(judgement, extends `docs/languages/pcm.md` §2)*:
1. Lowercase; strip SNO acute accents for the count key (keep them in the display table).
2. One key per spelling variant, decided by part of speech where a form has two jobs: *sey/se*
   for the complementiser (SCONJ), with *say* counted as the verb lemma (UD *say* 630, all VERB;
   *sey* 1,595, all SCONJ [V computed]); *dey* for the marker and verb, with *de* in a marker or
   verb slot folded in, but *de* in a subject slot counted as the pronoun "they" (UD *de* 1,104:
   PRON 1,104, nsubj 1,076 [V computed]); *wey/we* (only where the relative is meant),
   *wetin/wetyn*, *pipo/people/pipul*, *afta/after*, *wen/when*, *con/kon/come* (only for the
   sequential marker, AUX), *make/mek/meh* for the AUX and SCONJ uses (*meh* 185: AUX 136, SCONJ 37
   [V computed]).
3. English-leaning inflections fold to the base (*-s*, *-ing*, *-ed*) but are counted as variants.
4. Tag tokens `en` (English-only), `yo`/`ig`/`ha` (insertions) but keep them.
5. Interjections and fillers (*ehn*, *eh*) ranked separately, not in the lemma bands.

**Rank bands per level** (cumulative lemma targets from the map's summary table):

| Level | Cumulative target | Rank band | Source of the band |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | UD (covers 93.9% of lemma tokens) |
| A2 | ~2,000 | 1,001–2,000 | UD, checked against clip pool |
| B1 | ~3,000 | 2,001–3,000 | FineWeb-2 (de-Bibled, de-spammed) + clip pool; UD as a spoken cross-check only |
| B2 | ~4,500 | 3,001–4,500 | FineWeb-2 + clip pool; low confidence |
| C1 | ~6,500+ | 4,501–6,500 | FineWeb-2 + clip pool + Naija Wikipedia; low confidence |
| C2 | ~9,000+ | 6,501–9,000 | same; low confidence |

Ranks above about 2,000 cannot come from UD: in 91k words with 3,816 lemma types, ranks
2,001–3,000 are counts of one or two. **Splice rule:** every source is first mapped to the same
normalised key (rules below), counts become per-million rates per source, and the merged rate is a
weighted mean with spoken sources (UD, clip pool) weighted at least as high as written ones
(FineWeb-2, Wikipedia) *(judgement)*; FineWeb-2's SNO-like spellings (*pipul*, *chenj*) fold through
the same table.

**Words beyond the topic concepts.** The vocabulary concepts carry roughly 930 lemmas at A1 and
about 330, 330 and 530 more at A2, B1 and B2 (their size lines). The rest of each band (roughly 700
at A2, 700 at B1 and 1,000 at B2 and more above) is not a concept: it is taught and counted through
the vocabulary model and the feed's word cards and quick checks, ordered by rank band. Those words
count toward the receptive targets, never toward concept mastery *(judgement)*.

English-cognate lemmas count toward receptive targets but are tracked separately from the
Naija-only layer, which is front-loaded regardless of rank (map vocabulary section).

**Share-alike consequence** (`vocabulary-frequency-plan.md` §1.2 [V-doc]): a rank used only on the
server to order teaching triggers nothing. A rank/lemma table derived from UD **bundled in the
app** is Adapted Material and must be released as a separate file under CC BY-SA 4.0, with credit
to the NaijaSynCor project naming the README's contributors (Caron, Bernard; Strickland, Emmett;
Courtin, Marine; Gerdes, Kim; Guillaume, Bruno; Kahane, Sylvain; Ajede, Chika Kennedy; Onwuegbuzia,
Emeka; Tella, Samson [V README]), a licence link and a "modified" notice. CC BY-SA 4.0 forbids
effective technological measures on the shared material (§2(a)(5)(C), §3(b)) [V-doc
`vocabulary-frequency-plan.md` §1.2], so a DRM-free public copy of the table (a TSV) is required,
not optional, and is the agreed mitigation for the bundled-in-app case. **Database-right caveat:**
NaijaSynCor is a French ANR project, so the EU sui generis database right may apply; per-clip rank
payloads sent to the app can add up to a substantial part of the database even if the table stays
on the server (§1.2 gives this "medium" confidence). Okiri's glosses, lessons, code and the clip-pool counts stay outside the
boundary if kept in separate files. FineWeb-2-derived ranks carry ODC-By attribution only.

**If UD were withdrawn or the licence questioned:** FineWeb-2 (ODC-By) plus Okiri's clip-pool
counts would clear on their own; a commissioned, Okiri-owned transcription of 20 h of licensed
audio would remove all third-party terms.

---

## §5 Open questions and owner decisions

1. **README index row.** `docs/curriculum/README.md` still lists pcm as 48 | 34 | 35 | 26 | 23 | 16 |
   182; after the resolver pass it is 48 | 38 | 35 | 27 | 23 | 16 | 187. Session 8 may not edit that file;
   the resolver or session 7 should update it.
2. **New concepts' readings** (`quantifiers-pcm`, `place-words-on-top-pcm`,
   `time-words-and-duration-pcm`, `reference-and-ellipsis-pcm`, the equality forms in
   `comparative-pass`): counts are [V computed], readings and word orders are [I].
3. **`dey` vs `de`**: closed by the resolver. *de* is the subject pronoun "they" (PRON, 1,076 of
   1,104 nsubj [V computed UD]); two keys, decided by slot (§4 rule 2; map `pronouns-pcm`).
4. **`meh`**: closed. It is UD's spelling of *make* (AUX 136, SCONJ 37 [V computed UD]); folded.
5. **Habitual *kin*** reported for some varieties [I]: 0 tokens in UD train + dev [V computed];
   leave out unless a source confirms it.
6. **`strong-language-awareness` at C1** while skits expose learners from A2: keep, with warnings
   in `interjections-and-clicks-pcm` (B1), or add an earlier awareness concept.
7. **Common Voice licence** to re-check at the Mozilla Data Collective.
8. **UD test split**: closed. Downloaded on the second try; the map's new rows now carry
   full-treebank counts.
9. **Map judgement calls 1–13** (map §"Judgement calls to verify") remain open; no native speaker
   is available, so each needs a published source (Faraclas 1996, Deuber 2005, the BBC News Pidgin
   style guide) or a corpus test, or stays [I].
11. **Feed and Text-scene items** named in the blocks (typed slot fills, scene targets) must be
    built for every grammar concept before its level can be certified (§2 preamble).
12. **AI rubric for deep forms:** no rated reference data exist, so `deep-naija-production` has no
    proof route beyond a typed scene; whether it should count for level-up is an owner decision.
13. **Readings still [I]:** *abi* as "or", *leg* for leg and foot, the equality forms and *no
    reach* in `comparative-pass`, the position of *small*, place-word order, *don tay*, *now now*.
10. **FE-21 exemption** for the recognition-only grammar concept `deep-naija-recognition`.

---

## §6 Sources

- UD_Naija-NSC: https://github.com/UniversalDependencies/UD_Naija-NSC; `LICENSE.txt` and
  `README.md` fetched via raw.githubusercontent.com on 9 December 2026 [V] (re-fetched by the
  resolver, HTTP 200, same wording); `pcm_nsc-ud-train.conllu` and `pcm_nsc-ud-dev.conllu`
  downloaded and counted the same day [V computed]; `pcm_nsc-ud-test.conllu` downloaded by the
  resolver (HTTP 200) [V computed].
- APiCS CLDF export (`values.csv`, `parameters.csv`, `codes.csv`, `examples.csv`):
  https://raw.githubusercontent.com/cldf-datasets/apics/master/cldf/, fetched by Reviewer A on
  9 December 2026; the resolver re-read the same files from the session copy that day [V]: F23, F41, F42, F44, F52, F70, F92, F100, F103, F108, F112, F113,
  F120; examples 17-8, 17-9, 17-73, 17-75, 17-78, 17-87, 17-99, 17-101, 17-103 to 17-106, 17-157,
  17-158, 17-184, 17-189, 17-260.
- `ios/Okiri/Services/MasteryRule.swift` (header comment, the mastery rule) [V-doc].
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (README fetched
  9 December 2026) [V].
- Nigerian Pidgin ASR 1.0 dataset card:
  https://huggingface.co/datasets/asr-nigerian-pidgin/nigerian-pidgin-1.0 (README fetched
  9 December 2026) [V].
- Common Voice language statistics: https://commonvoice.mozilla.org/api/v1/stats/languages
  (fetched 9 December 2026) [V].
- Leipzig Corpora Collection download page: https://wortschatz.uni-leipzig.de/en/download/ (anti-bot
  page only, 9 December 2026).
- Creative Commons BY-SA 4.0 legal code: http://creativecommons.org/licenses/by-sa/4.0/legalcode
  (clauses as read for `vocabulary-frequency-plan.md` §1.2) [V-doc].
- Okiri documents [V-doc]: `docs/curriculum/pcm.md` (map, incl. its APiCS 17, BBC, SNO, Wikipedia
  and FineWeb-2 sources), `docs/curriculum/can-do.md`, `docs/curriculum/README.md`,
  `docs/languages/pcm.md`, `docs/content-sources/by-language/african-creole.md` §5,
  `docs/vocabulary-frequency-plan.md` §1.
- Faraclas, N. 2013. Nigerian Pidgin structure dataset. APiCS Online, language 17,
  https://apics-online.info/contributions/17 [V-doc, read for the map on 8 December 2026].
