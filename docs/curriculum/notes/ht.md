# Haitian Creole (ht, Kreyòl ayisyen): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026. Written by Claude (AI). No
native speaker or Haitian linguist has reviewed it, and none is promised: two independent AI
reviewer passes (`docs/curriculum/reviews/ht.md`, written by the resolver on 9 Dec 2026) stand in, and
what they cannot settle stays an open item (§5). Standard followed:
`docs/curriculum/notes/README.md`.

**Variety taught** (from the map, `docs/curriculum/ht.md`): Port-au-Prince (central) Kreyòl,
written in the official 1979 IPN orthography. Northern (Cap-Haïtien) and southern features are
recognised in listening from A1, named at B1 (`regional-variety-recognition`) and accepted by
the grader; diaspora speech with English or French insertions is recognised at B1
(`code-switching-awareness`). Kreyòl has **no tone, no noun classes, no classifiers, no case, no
grammatical gender, no verb inflection and no evidentials**. Its grammar lives in preverbal
tense-mood-aspect (TMA) markers (*te*, *ap*, *pral*, *va*, *ta*, *konn*, *fin*, *sot*, *fèk*),
the postposed determiner and its shapes (*la*, *a*, *an*, *lan*, *nan*) with plural *yo*,
pronoun short forms, serial verbs, the copula split (zero, *se*, clause-final *ye*), and focus
by *se* clefts and predicate doubling.

**What was verified today (9 December 2026).**
- The map was re-read in full, 14 concepts were added and one re-levelled, and it was
  re-validated (`python3 docs/curriculum/validate.py docs/curriculum/ht.md`: 197 concepts, OK)
  [V computed].
- Licences read at the source: the FineWeb-2 dataset card, the ODC-By 1.0 licence text, the
  Common Crawl Terms of Use, and the CMU Haitian Creole `COPYING` file (§4, §6) [V].
- Files downloaded and counted today (§4) [V computed]: FineWeb-2 `data/hat_Latn/train/000_00000.parquet`
  (296,986,097 bytes, 224,472 documents) and `test/000_00000.parquet` (2,900,727 bytes, 2,282
  documents); CMU `newswire-all.ht` and `1600_medical_domain_sentences.ht`; the Leipzig
  `hat_community_2017` archive.
- Searched: the Leipzig Corpora Collection API lists 104 corpora and no Haitian one, but the
  download server serves `hat_community_2017` and `hat_wikipedia_2021_10K` (HTTP 206, gzip)
  [V]; the Leipzig licence page sits behind an anti-bot challenge that I did not get around, so
  Leipzig's licence is **not** verified today.
- **Not re-read today:** Valdman 2015 (V15), the Valdman dictionary (VD07), Lefebvre 1998
  (L98), DeGraff, APiCS 49. Grammar claims below rest on my knowledge of those works, tagged
  [I], or on the map, tagged [V-doc `ht.md`].

**Resolver pass (9 December 2026, after two independent AI reviews;
`docs/curriculum/reviews/ht.md`).** Corrected: the determiner rule (checked today against
https://en.wikipedia.org/wiki/Haitian_Creole, a secondary source [V]), the *va*/*pral* gloss,
the elapsed-time frames, particles vs clause-initial markers, the orthography inventory, the
*ka*/*kapab* and *konn* folding rules, the ODC-By reading of a bundled table (re-read today at
https://opendatacommons.org/licenses/by/1-0/ [V]). Added: the mastery and feed-path rule (§2
intro), answerable items for the sound concepts, rubric criteria, recognition-only flags,
fallback item sources. No native speaker checked any of it.

**Rules kept here.** No Kreyòl sentences: forms are morphemes, markers, particles, single
citation forms and frame labels such as "*pi* + adjective + *pase*". Tags: [V] read today at a
named source; [V computed] computed today from a named file; [V-doc] from another Okiri
document (named); [I] my own knowledge, unchecked; *(judgement)* a placement or policy choice.
FineWeb-2 ranks quoted below ("FW2 rank n") are form ranks in my filtered count of 77,791
documents (§4) [V computed]; they rank spelling forms, not lemmas.

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" concepts were put into the map on 9 December 2026
(see its "Revision (9 Dec 2026, session 8)" note). One concept was re-levelled
(`sentence-final-particles`, C1 → B1); none was renamed or removed.

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `zero-copula`, `se-identity`, `ye-clause-final`, `gen-have-and-there-is` | Zero copula before adjectives and places; *se* before nouns; *ye* clause-finally; subjectless *gen* for "there is" |
| G2 | Nominal marking | `postposed-determiner-la`, `determiner-allomorphs`, `plural-yo`, `indefinite-yon`, `adjective-placement`, `demonstrative-sa`, added: `agglutinated-article-nouns` | No gender, case, classes or classifiers; definiteness and plural are postposed words |
| G3 | Pronouns; pro-drop | `pronouns-and-short-forms`, `possession-postposed-pronoun`, `object-pronoun-position`, `reflexive-tet-ko`, `demonstrative-sa`, `impersonal-yo`, added: `independent-possessive-pa`, `indefinite-pronouns-ht` | Kreyòl is not pro-drop: subjects are expressed [I]; "mine" and "someone" were missing |
| G4 | Verb agreement | `invariant-verbs` | N/A as morphology; the concept teaches the absence |
| G5 | Present / non-past | `bare-verb-reading`, `progressive-ap`, `habitual-konn` | Bare state verbs are present |
| G6 | Past / perfective | `bare-verb-reading`, `anterior-te`, `completive-fin-sot` | Bare action verbs read as completed |
| G7 | Future | `near-future-pral`, `future-va`, `progressive-ap` | *ap* + time word for plans |
| G8 | Aspect | `progressive-ap`, `habitual-konn`, `completive-fin-sot`, `tma-combinations`, `tma-full-system`, `aspectual-verbs` | The core of the grammar |
| G9 | Negation | `negation-pa`, `negation-with-tma`, `negative-words-ht` | Negative concord with *pa* |
| G10 | Questions, tags | `questions-eske-and-question-words`, `question-intonation`, `ye-clause-final`, added: `yes-no-answers-and-tags-ht` | Answers and tags were missing |
| G11 | Imperatives, requests, hortatives | `imperative-and-ann`, `polite-requests`, added: `kite-let-and-se-pou-wishes` | *ann* "let's" was present; "let him", "may…" were missing |
| G12 | Modality | `modals-vle-ka-dwe`, `pou-purpose-obligation`, `modal-nuance`, added: `necessity-fok-bezwen` | *fòk*/*fò* (FW2 522/399) and *bezwen* (FW2 101) were not named |
| G13 | Comparison | `comparatives-pase`, `comparison-advanced`, `degree-and-intensifiers` | Equality and superlative are inside `comparatives-pase` |
| G14 | Quantity | `numbers-time`, `indefinite-yon`, `quantifiers-ht`, added: `indefinite-pronouns-ht` | No measure words or classifiers |
| G15 | Space, motion, direction | `prepositions-nan-sou-ak`, `directions-vocab`, `serial-verbs-motion`, added: `locatives-and-zero-preposition` | Compound place words and preposition-less goal phrases were missing |
| G16 | Time, sequence, duration, frequency | `numbers-time`, `days-months-seasons`, `time-clauses-le`, added: `duration-and-frequency-ht` | Duration, "ago" and frequency adverbs were missing |
| G17 | Coordination | `everyday-connectors`, `prepositions-nan-sou-ak` (*ak* "and/with") | |
| G18 | Adverbial subordination | `time-clauses-le`, `pou-purpose-obligation`, `cause-and-consequence`, `concessive-clauses`, `si-clauses`, `degree-and-intensifiers` (result) | |
| G19 | Relative clauses | `relative-clauses-ki-zero`, `advanced-relatives`, `complex-noun-phrases` | Determiner closes the relative clause |
| G20 | Complement clauses, reported speech, indirect questions | `complement-clauses`, `reported-speech-ht` | Indirect yes/no questions with *si* |
| G21 | Conditionals | `si-clauses`, `conditional-ta`, `counterfactual-and-irrealis` | |
| G22 | Voice and valency | `patient-subjects`, `impersonal-yo`, `causative-fe`, `serial-verbs-arguments`, `reflexive-tet-ko`, added: `kite-let-and-se-pou-wishes`, `reciprocal-youn-lot` | No passive morphology; benefactive *bay* does an applicative's work; reciprocal and permissive were missing |
| G23 | Mood | `conditional-ta`, `modal-nuance`, `counterfactual-and-irrealis`, added: `kite-let-and-se-pou-wishes` (optative *se pou*) | No subjunctive or evidential morphology: N/A beyond these |
| G24 | Non-finite forms, serial verbs | `serial-verbs-motion`, `serial-verbs-arguments`, `aspectual-verbs`, `pou-purpose-obligation`, `causative-fe` | No infinitive or participle morphology; verbs used as nouns are in `word-building` |
| G25 | Information structure | `se-ki-cleft`, `predicate-cleft`, `topic-and-dislocation`, `focus-and-emphasis-prosody`, `stylistic-syntax` | |
| G26 | Word formation | `word-building`, `reduplication-ht`, `ideophones-and-expressives`, added: `agglutinated-article-nouns` | |
| G27 | Discourse particles | `spoken-fillers` (clause-initial markers *atò*, *enben*, *alò*, *bon*; recognition only), `sentence-final-particles` (final particles and tags; re-levelled C1 → B1; recognition only), added: `yes-no-answers-and-tags-ht` | Particles are frequent from the first clips; C1 was too late *(judgement)*. Initial and final items split after review (A6) |
| G28 | Ellipsis, cohesion, reference | `written-cohesion`, added: `reference-and-ellipsis-ht` | The grammar side was missing |
| G29 | Honorific and politeness morphology | N/A as morphology: no T/V pronoun split, no honorific verbs [I]. Covered by `address-and-respect-terms`, `polite-requests`, `greetings-politeness` | Politeness lives in titles, kin terms and formulas |
| G30 | Literary, archaic, formal-written grammar | `stylistic-syntax`, added: `literary-and-older-forms-recognition-ht` (recognition only) | Needed to read Sylvain 1901 and Durand 1883 in print |

### Pronunciation (P)

| # | Covered by | Note |
|---|---|---|
| P1 Segments and hard contrasts | `oral-vowels-ht`, `nasal-vowels-ht`, `no-front-rounded-vowels`, `r-w-y-glides` | §3 below |
| P2 Stress, length, tone | `final-stress-and-rhythm` | No tone and no contrastive length [I] |
| P3 Connected speech | `short-forms-in-speech`, `connected-speech-reductions`, `nasal-assimilation` | |
| P4 Intonation | `question-intonation`, `focus-and-emphasis-prosody`, `expressive-intonation`, `prosody-for-precision` | |
| P5 Script–sound mapping, reading aloud | `official-1979-spelling`, `alphabet-and-spelling-aloud` | Near-phonemic spelling |
| P6 Regional accents | `regional-variety-recognition`, `regional-accents`, `social-meaning-of-variation` | |

### Vocabulary (V)

| # | Covered by | Note |
|---|---|---|
| V1 Shared ids of `can-do.md` §2 | All present (checked against §2 today [V computed]); `weather-vocab` and `clothing-vocab` moved A1 → A2 with a note in the map | None left out |
| V2 Cumulative lemma target per level | Map summary: ~1,000 / 2,000 / 3,000 / 5,000 / 7,000+ / 10,000+ | Planning numbers; §4 gives rank bands |
| V3 Word formation and collocation | `word-building`, `verb-noun-collocations`, `reduplication-ht`, added: `agglutinated-article-nouns` | |
| V4 Culture-bound vocabulary | `family-vocab`, `food-drink-vocab`, `address-and-respect-terms`, `community-and-belief-vocab`, `proverbs-and-references`, `indirectness-and-pwen`, added: `diaspora-and-remittances-vocab` | The diaspora is a large part of the audience and of daily life in Haiti |

### Register (R)

| # | Covered by | Note |
|---|---|---|
| R1 Address and politeness | `greetings-politeness`, `address-and-respect-terms`, `polite-requests` | |
| R2 Spoken vs written, online | `informal-messages`, `formal-register`, `professional-writing-register`, `standard-orthography-in-writing`, `online-tone-and-register`, `media-kreyol-register`, `academic-kreyol-register` | |
| R3 Varieties and code-switching | `kreyol-french-diglossia`, `regional-variety-recognition`, `code-switching-awareness`, `register-switching`, `diglossia-in-practice`, `social-meaning-of-variation` | |
| R4 Strong language, taboo | `strong-language-awareness`, `false-friends`, `community-and-belief-vocab` | Colour and class terms and Vodou stigma are flagged in those blocks |

### Script and orthography (S)

| # | Covered by | Note |
|---|---|---|
| S1 Orthography | `official-1979-spelling`, `standard-orthography-in-writing`, `informal-messages`, added: `literary-and-older-forms-recognition-ht` | Latin script, 1979 IPN norm |
| S2 Typing and input | added: `typing-kreyol-accents` | Was missing |
| S3 Reading aids and fading | `official-1979-spelling` (policy), `short-forms-in-speech` (the fading policy is now in its map description) | Accents are spelling, not aids, so they never fade. The one aid is **expanding short forms** (*m*, *w*, *l*, *n*, *y*, *t*, *k*) to full forms on tap: shown inline A1, on tap A2–B1, off from B2 *(judgement)* |

### Language-specific concepts Kreyòl needs beyond the checklist

- **The TMA system:** `bare-verb-reading`, `anterior-te`, `progressive-ap`, `near-future-pral`,
  `future-va`, `conditional-ta`, `habitual-konn`, `completive-fin-sot`, `tma-combinations`,
  `tma-full-system`, `counterfactual-and-irrealis`.
- **The postposed determiner and its shapes:** `postposed-determiner-la`,
  `determiner-allomorphs`, `plural-yo`, `nasal-assimilation`, `agglutinated-article-nouns`.
- **The copula split:** `zero-copula`, `se-identity`, `ye-clause-final`.
- **Short forms of pronouns, markers and verbs:** `pronouns-and-short-forms`,
  `short-forms-in-speech`, `verb-short-and-long-forms`.
- **Serial verbs:** `serial-verbs-motion`, `serial-verbs-arguments`, `aspectual-verbs`.
- **Focus by clefting and doubling:** `se-ki-cleft`, `predicate-cleft`, `stylistic-syntax`.
- **Reduplication and ideophones:** `reduplication-ht`, `ideophones-and-expressives`.
- **Diglossia with French and the diaspora:** `kreyol-french-diglossia`,
  `code-switching-awareness`, `diglossia-in-practice`, `diaspora-and-remittances-vocab`.
- **Proverbs and *pwen*:** `proverbs-and-references`, `indirectness-and-pwen`.
- **Not applicable:** tone, noun classes, classifiers, case, gender, evidentials, honorific
  morphology, subjunctive [I].

**Recognition-only ids** (map descriptions end "recognition only"; after review, 9 Dec 2026):
`kreyol-french-diglossia`, `informal-messages`, `spoken-fillers`, `community-and-belief-vocab`,
`regional-variety-recognition`, `code-switching-awareness`, `ideophones-and-expressives`,
`strong-language-awareness`, `rare-and-literary-lexicon`, `regional-accents`, and the two
**grammar** ids that need the FE-21 exemption: `sentence-final-particles` and
`literary-and-older-forms-recognition-ht`. `docs/curriculum/README.md` should list them (§5).

---

## §2 Grammar and usage notes, per concept

197 blocks, one per concept id, by level then category, in map order. Forms are labels only.
Native-language keys: en, es, zh-Hans (zh), hi, pt-BR (pt), fr. "Heritage" means
English-dominant diaspora learners (map header).

**How mastery is proven (applies to every block; added by the resolver after review, 9 Dec
2026).** The engine decides mastery, not these notes [V-doc `ios/Okiri/Services/MasteryRule.swift`,
`Tuning.masteryEarnThreshold` ≈ 0.85]: correct answers on at least two different days, both
**recognition** (picking the answer) and **recall** (producing it), and for a grammar concept
one **productive use** (a typed answer, or correct use in a Talk/Text scene marked by the
SceneJudge). A concept whose map description ends "recognition only" is mastered on
recognition alone, on two days. In the blocks below, "Mastery" names the items that carry that
proof and the bar on them; the bar is the engine's earn line (85%), and figures written lower
before the review were raised to it. Where a block names only one item type, the other comes
from the same forms: recognition = pick among options on the block's listed forms; recall =
type or arrange the form. **Feed path:** after a clip, a proving card can book recognition (tap
the form the clip used, or a comprehension card) and recall (fill the form, for example *te*
against the bare verb); watching never counts. Productive use comes only from the lesson path
or a Talk/Text scene, so productive concepts finish there, and recognition-only concepts can be
finished on the feed alone. A block says "lesson-only" or names another feed item only where
this default does not fit. **Rubric tasks** list 2–4 criteria the SceneJudge scores 0–4; pass =
every criterion ≥3 on two tasks on different days.

### A1

#### `invariant-verbs` · A1 · grammar
- **Form:** one form per word; no person, tense, gender or number endings [I, V15].
- **Meaning and use:** frames the course: time and aspect are separate preverbal words, number and definiteness are postposed words.
- **Typical errors:** fr, es, pt: conjugating or adding gender agreement by analogy; en: a past *-ed* reflex on French-derived verbs; hi: expecting gender on verbs.
- **Teach and test:** opening contrast card "French changes the verb / Kreyòl adds a word"; recognition first (spot the unchanged word). Mastery: no invented endings or agreement in 20 productive turns.

#### `pronouns-and-short-forms` · A1 · grammar
- **Form:** *mwen/m*, *ou/w*, *li/l*, *nou/n*, *yo/y*; one set for subject, object and possessor (FW2 ranks: *yo* 2, *li* 9, *ou* 15, *nou* 16, *mwen* 26, *m* 37) [I; ranks V computed].
- **Meaning and use:** *nou* is both "we" and plural "you"; no gender; short forms in fast speech and in most writing.
- **Typical errors:** en, fr: looking for "he/she" and "tu/vous"; all: reading *nou* only as "we"; fr: using French *je/moi*.
- **Teach and test:** chunk full forms first, short forms as listening variants; item types: identify referent of *nou* from context, choose full vs short form. Mastery: 85% correct referents in listening.

#### `bare-verb-reading` · A1 · grammar
- **Form:** verb with no marker [I, V15; map judgement call 3].
- **Meaning and use:** state verbs (know, want, love, have) read as present; action verbs read as completed past unless context says otherwise.
- **Typical errors:** en, fr, es, pt: reading a bare action verb as present; zh: positive transfer from Mandarin.
- **Teach and test:** contrast pairs (bare state verb vs bare action verb) from captioned clips, tagged by time; never invented pairs. If no captioned clip exists yet, items come from recorded, licence-clear audio and text: CMU Haitian Creole speech and its transcripts (permissive, acknowledgement required) and VOA Kreyòl audio and transcripts (public domain) [V-doc `african-creole.md` §3.2; CMU licence §4]; never invented (resolver, 9 Dec 2026). Mastery: correct time readings on listening items at the earn line.

#### `zero-copula` · A1 · grammar
- **Form:** subject + adjective, subject + place phrase, no linking word [I, V15].
- **Meaning and use:** adjectives work like state verbs and take TMA markers (*te* for past states).
- **Typical errors:** en, fr: inserting *se* or *ye* before adjectives; hi: adding a final copula.
- **Teach and test:** taught with `se-identity` as a sorting task (noun after → *se*; adjective or place → nothing). Mastery: no inserted copula in 85% of productive descriptions.

#### `se-identity` · A1 · grammar
- **Form:** *se* (FW2 rank 12) before a noun predicate; presentative "it is / this is" [I, V15; DeGraff].
- **Meaning and use:** names, jobs, nationalities, what something is; dropped before adjectives and places.
- **Typical errors:** fr: treating *se* as *c'est* everywhere, including before adjectives; en: *se* before adjectives.
- **Teach and test:** paired with `zero-copula`; items: choose *se* or nothing; production in `introducing-yourself`. Mastery: 85% correct choice.

#### `postposed-determiner-la` · A1 · grammar
- **Form:** noun (+ modifiers) + determiner; bare noun for generic and non-specific [I, V15, L98].
- **Meaning and use:** the determiner closes the whole noun phrase, after adjectives, possessors and (B1) relative clauses.
- **Typical errors:** fr, es, pt: article before the noun; en, hi, zh: leaving it out on specific nouns; heritage: generally strong.
- **Teach and test:** visual "the article goes last" bracket; items: place the determiner, choose bare vs marked for generic vs specific. Mastery: 85% correct placement in productive noun phrases.

#### `determiner-allomorphs` · A1 · grammar
- **Form:** *la* after an oral consonant or glide that follows an oral vowel; *lan* after an oral consonant that follows a nasal vowel (the "lamp", "bank" type); *a* after an oral vowel (also after a nasal consonant + oral vowel other than *i*/*ou*, the "pineapple" type); *an* after a nasal vowel and after final *mi*, *mou*, *ni*, *nou* (the "family" type); *nan* after a nasal consonant, with *lan* as a free variant [V, secondary: https://en.wikipedia.org/wiki/Haitian_Creole, Articles section, read 9 Dec 2026; V15 and VD07 check still open, §5]. FW2: *la* 8, *a* 4, *an* 13, *lan* 49 (all ambiguous with other words) [V computed].
- **Meaning and use:** one determiner, five shapes; written as a separate word.
- **Typical errors:** all: *la* everywhere; *a* on the "family" type (the *mi/mou/ni/nou* rule); fr: writing it joined or before the noun; en: not hearing the nasal trigger.
- **Teach and test:** taught on sound (after `nasal-vowels-ht`): listen to the noun's last sound, pick the shape. **A1 mastery proof:** recognition of all five shapes as "the" (pick the meaning), recall and productive use of *la*/*a* by oral consonant vs vowel; other shapes produced at A1 are corrected, not failed. **From A2:** full five-way choice on known nouns at the earn line. Vocabulary entries carry a determiner-shape field so "family"-type nouns are flagged. No content on the nasal cases until V15 confirms the table (resolver, 9 Dec 2026).

#### `plural-yo` · A1 · grammar
- **Form:** noun phrase + *yo* replacing the singular determiner [I, V15].
- **Meaning and use:** definite plural; bare nouns stay number-neutral; the noun never changes.
- **Typical errors:** fr, es, pt, en: adding *-s* or using *yo* plus *la*; all: confusing plural *yo* with the pronoun *yo*.
- **Teach and test:** contrast "one known / several known / any" with pictures; items: choose *la*-shape vs *yo* vs bare. Mastery: 85% correct.

#### `indefinite-yon` · A1 · grammar
- **Form:** *yon* (also *on* in fast speech [I]) and numerals before the noun [I, V15]; FW2 *yon* rank 6.
- **Meaning and use:** "a, one"; no plural indefinite article (bare noun or *kèk*).
- **Typical errors:** fr: *des*-style plural article; all: *yon* plus a postposed determiner on the same noun.
- **Teach and test:** contrast card "before = a/one, after = the"; items: place *yon* and numbers. Mastery: 85% correct placement.

#### `possession-postposed-pronoun` · A1 · grammar
- **Form:** possessed + possessor (pronoun or noun), optional determiner at the end; northern variant with *a* between them [I, V15; northern form (verify)].
- **Meaning and use:** "my X", "X's Y" with no "of" word.
- **Typical errors:** fr, es, pt: possessor first (*mon*-style); en: *'s* order; all: misreading a noun + noun sequence.
- **Teach and test:** chunk with family words; items: order possessor and possessed, add the determiner. Mastery: 85% correct order in production.

#### `negation-pa` · A1 · grammar
- **Form:** *pa* (FW2 rank 14) before the predicate and every marker; *p* before *ap* in speech [I, V15].
- **Meaning and use:** one negator for verbs, adjectives, places and (with *se*) nouns.
- **Typical errors:** fr: two-part *ne… pas*; es, pt: correct position but adding *no/não*; all: *pa* after a marker.
- **Teach and test:** position drills with the A1 markers; error spotting. Mastery: correct position in 90% of productive negatives.

#### `progressive-ap` · A1 · grammar
- **Form:** *ap* (FW2 19), variants *ape* (4796), *pe* (1930) [I, V15; ranks V computed].
- **Meaning and use:** action in progress; with a time word, a planned future; rarely with state verbs.
- **Typical errors:** en: *ap* with state verbs; fr: missing the future reading.
- **Teach and test:** timeline cards (now vs later with a time word); items: choose reading. Mastery: 85% correct readings and productive use for "now".

#### `near-future-pral` · A1 · grammar
- **Form:** *pral* (FW2 48), *prale*, *apral*, *pra* [I, V15].
- **Meaning and use:** imminent or planned future, "going to".
- **Typical errors:** fr: *aller* + infinitive calque with *ale*; all: confusing *pral* with *pa* in fast speech.
- **Teach and test:** contrast with `progressive-ap` + time word; recognition of variants. Mastery: productive *pral* for plans in 85% of slots.

#### `questions-eske-and-question-words` · A1 · grammar
- **Form:** initial *èske* (FW2 293; unaccented *eske* 562, accepted in reading) or intonation; *ki sa*, *ki moun*, *ki kote*, *ki lè*, *kijan*/*kouman*, *konbyen*, *poukisa* [I; ranks V computed].
- **Meaning and use:** question word first, no inversion, no auxiliary.
- **Typical errors:** fr, es, en: inversion or *do*-support calques; fr: *qu'est-ce que* calque.
- **Teach and test:** chunk the question words with picture prompts; the where/who/how frames that end in clause-final *ye* are taught here as whole chunks (analysed in `ye-clause-final`, A2); items: choose word, build question frame. Mastery: correct question words in role-play at the earn line, with the *ye* frames scored as chunks (resolver, 9 Dec 2026).

#### `gen-have-and-there-is` · A1 · grammar
- **Form:** *gen* (FW2 18), long form *genyen* (FW2 65) [I, V15].
- **Meaning and use:** possession; without a subject, existence; long form at clause end.
- **Typical errors:** fr: *il y a* calque; en: inserting a dummy subject; all: short form clause-finally.
- **Teach and test:** contrast "who has" vs "there is"; items: choose *gen*/*genyen* by position. Mastery: 85% correct.

#### `modals-vle-ka-dwe` · A1 · grammar
- **Form:** *vle* (FW2 62), *ka* (24) / *kab* (1355) / *kapab* (69), *dwe* (51) + bare verb [I; ranks V computed].
- **Meaning and use:** want, can, must; no "to" or infinitive marker.
- **Typical errors:** fr, es, pt: inserting a preposition (*de*, *a*); en: "to" calque with *pou*.
- **Teach and test:** chunks in transactions; items: fill the modal, choose short or long "can". Mastery: 85% correct.

#### `imperative-and-ann` · A1 · grammar
- **Form:** bare verb; *ann* "let's"; *pa* + verb "don't"; softeners *tanpri*, *souple* [I].
- **Meaning and use:** commands, instructions, suggestions; politeness via softeners and tone of voice.
- **Typical errors:** fr: *vous*-style plural imperative; en: bare commands without softener (sound rude).
- **Teach and test:** follow-the-instruction listening tasks; items: choose command vs "let's". Mastery: 85% in listening; softener present in 85% of productive requests.

#### `prepositions-nan-sou-ak` · A1 · grammar
- **Form:** *nan* (FW2 rank 1), *sou*, *ak*/*avèk*, *pou* (FW2 3) [I; ranks V computed].
- **Meaning and use:** location, accompaniment, "and", "for"; *nan* is also a determiner shape.
- **Typical errors:** fr: *à*/*dans* split imported; all: confusing preposition *nan* with determiner *nan*.
- **Teach and test:** picture-location items; disambiguation items for *nan*. Mastery: 85% correct.

#### `everyday-vocab` · A1 · vocabulary
- **Scope and size:** ~300 core lemmas from FW2 ranks 1–1,000 plus clip-pool counts (§4) *(judgement)*.
- **Entry data:** official spelling, short/long variant, French etymon flagged for fr/es/pt learners, false-friend flag.
- **Notes:** *moun* (FW2 22), *bagay*, *nèg* (FW2 430: everyday "man/guy"; flagged for en learners as a false friend, see `false-friends`) [I].
- **Teach and test:** picture and listening recognition, then recall; mastery = 85% recall on the set.

#### `numbers-time` · A1 · vocabulary
- **Scope and size:** 0–1,000, prices, clock times, dates; ~60 lemmas.
- **Entry data:** fused forms before "year" and "hour" (the *-z-*/*-n-* forms) taught as units [I, V15]; the gourde (FW2 *goud* 917) and the informal "Haitian dollar" of five gourdes (verify current use, map call 11).
- **Typical errors:** fr: French number liaison; all: the dollar convention misread as US dollars.
- **Teach and test:** listening for prices and times from clips; mastery = 90% on dictated numbers.

#### `family-vocab` · A1 · vocabulary
- **Scope:** ~40 lemmas: parents, siblings, children, extended kin, godparents.
- **Entry data:** kin terms used as address for elders (*tonton*, *matant*) flagged for `address-and-respect-terms` [I].
- **Teach and test:** family-tree tasks with `possession-postposed-pronoun`; mastery = 85% recall.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** ~60 lemmas: staples (rice and beans, plantain, maize, fish), drinks, meals, market words [I].
- **Entry data:** Haitian dish names kept as cultural items with a short note; no recipes invented.
- **Teach and test:** market-scene recognition; mastery = 85% recall.

#### `home-vocab` · A1 · vocabulary
- **Scope:** ~40 lemmas: house, yard, rooms, everyday objects.
- **Entry data:** agglutinated nouns flagged (`agglutinated-article-nouns`).
- **Teach and test:** picture recognition then recall; mastery 85%.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** ~12 basic colour terms, invariable.
- **Entry data:** colour words used for skin tone are flagged as socially loaded (see `strong-language-awareness`) [I].
- **Teach and test:** picture tasks; mastery 90%.

#### `body-vocab` · A1 · vocabulary
- **Scope:** ~35 lemmas; *tèt* (FW2 76) and *kò* (223) also serve the reflexive (`reflexive-tet-ko`) [V computed ranks].
- **Teach and test:** point-and-name; "where it hurts" frame with *fè mal* (label) [I]; mastery 85%.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** ~35 lemmas: market, church, school, clinic, bus station, town, countryside.
- **Entry data:** many are agglutinated (*lekòl*, *lavil*, *lari*); taught with `locatives-and-zero-preposition`.
- **Teach and test:** map tasks; mastery 85%.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** ~20 lemmas: left, right, straight, up, down, near, far.
- **Teach and test:** follow directions on a map from recorded speech; the where-is frame with clause-final *ye* is a chunk here. Mastery: listening items at the earn line (resolver, 9 Dec 2026).

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** ~30 lemmas, with *se*.
- **Typical errors:** fr: gendered job nouns (Kreyòl has none in most cases [I]).
- **Teach and test:** "what does X do" items; mastery 85%.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days, months, dates; rainy and dry seasons instead of four seasons [I].
- **Teach and test:** calendar items; mastery 90%.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** ~60 most frequent adjectives (FW2: *bon* 50, *ti* 53, *gwo*, *bèl* 220, *gran* 353, *piti* 431) [V computed].
- **Entry data:** prenominal or postnominal position flag (`adjective-placement`).
- **Teach and test:** describe-the-picture with zero copula; mastery 85%.

#### `common-verbs` · A1 · vocabulary
- **Scope:** ~100 most frequent verbs (FW2: *fè*, *di*, *bay*, *pran*, *konnen*, *vle*, *wè* 92).
- **Entry data:** short/long pair where one exists (`verb-short-and-long-forms`).
- **Teach and test:** picture-action recognition, then recall in TMA frames; mastery 85%.

#### `oral-vowels-ht` · A1 · pronunciation
- **Contrast:** seven oral vowels *i e è a ò o ou*; *e/è* and *o/ò* are phonemic [I, V15].
- **Scoring:** transcript-only today (did the word come out right); later phoneme scoring of the mid-vowel pairs.
- **Minimal-pair families:** closed vs open mid vowel, front and back; drawn from recorded clips, never invented.
- **Native notes:** es, en: no open/closed distinction (es) or diphthongs (en); pt, fr: positive transfer.
- **Teach and test:** recognition = listen to a recorded word (CMU or VOA audio, or a clip slice) and pick the vowel letter (*e*/*è*, *o*/*ò*); recall = spell the heard word. Both are answerable today without phoneme scoring. Mastery evidence: those items on two days at the earn line; production scoring waits for forced alignment (resolver, 9 Dec 2026).

#### `nasal-vowels-ht` · A1 · pronunciation
- **Contrast:** three nasal vowels *an*, *en*, *on*; the rare *oun* in a few words, mostly of African origin [V, secondary: Wikipedia "Haitian Creole", 9 Dec 2026]; other marginal high nasal vowels (verify); nasal colouring next to nasal consonants [V-doc `ht.md`: APiCS "present in a limited way"].
- **Scoring:** transcript-only today; later oral vs nasal vowel identity.
- **Families:** oral vowel + *n* (written *èn*, *àn*) vs nasal vowel (*en*, *an*).
- **Native notes:** en, es, zh: pronounce a following [n]; hi, pt, fr: positive transfer.
- **Teach and test:** recognition = listen to a recorded word and pick oral vowel + *n* or nasal vowel (*àn*/*an*, *èn*/*en*); recall = spell the heard word. Answerable today. Mastery evidence: those items on two days at the earn line. This concept gates `determiner-allomorphs`, `official-1979-spelling` and `nasal-assimilation`, so it must always have answerable items (resolver, 9 Dec 2026).

#### `no-front-rounded-vowels` · A1 · pronunciation
- **Contrast:** French [y ø œ] correspond to Kreyòl *i*, *e*, *è* [I, V15].
- **Scoring:** transcript-only today; later, flag rounded realisations as "Frenchified", not wrong (the social reading is taught at C2 in `social-meaning-of-variation`).
- **Native notes:** fr: the main transfer; others: no issue.
- **Teach and test:** recognition = hear a Kreyòl word and pick its 1979 spelling against a French-shaped one (*i* vs *u*, *e* vs *eu*); recall = spell the heard word. Answerable today. Mastery evidence: those items on two days at the earn line (resolver, 9 Dec 2026).

#### `r-w-y-glides` · A1 · pronunciation
- **Contrast:** *r* a light velar/uvular approximant, never trilled; written *w* before rounded vowels; *w* and *y* glides [I, V15].
- **Scoring:** transcript-only; a trilled or heavy uvular *r* is not an error for ASR.
- **Native notes:** es: tap/trill; fr: heavy uvular; en: retroflex *r*.
- **Teach and test:** recognition = pick the *w* or *r* spelling of a heard word before a rounded vowel; recall = spell it. Mastery evidence: those items on two days (resolver, 9 Dec 2026).

#### `official-1979-spelling` · A1 · pronunciation
- **Contrast:** 32 symbols, one letter or digraph per sound: *ch*, *j*, *ou*, *ng*, *è*, *ò*, *an/en/on*, *àn/èn*, the rare *ui* ([ɥi], perhaps only in "eight") and *oun* (nasal, a few words), *h* in a few words [V, secondary: Wikipedia "Haitian Creole", Orthography, 9 Dec 2026; I for the rest].
- **Scoring:** spelling items graded against the 1979 norm from A2. At A1 a missing grave accent is corrected and **does not count against** the spelling score; a wrong letter does (map call 6) (resolver, 9 Dec 2026).
- **Native notes:** fr: silent letters, *u*, *qu*, *é*; en: double letters; heritage: writes by English or French intuition.
- **Teach and test:** sound-to-letter dictation from recorded words. Mastery: correct spelling of known words at the earn line (accents excluded at A1, included from A2). Older printed spellings (Rhymes & tales: Sylvain, Durand) appear below C1 only as a labelled image beside the 1979 text, never as text to learn (resolver, 9 Dec 2026).

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names, accents and digraphs for spelling names aloud [I].
- **Scoring:** transcript match of spelled sequences.
- **Teach and test:** spell a name or street from a recording; mastery 85%.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise turns a statement into a yes/no question when *èske* is dropped [I, V15].
- **Scoring:** coarse rise detection only; items use recorded pairs, never invented pairs. If no captioned clip exists yet, items come from recorded, licence-clear audio and text: CMU Haitian Creole speech and its transcripts (permissive, acknowledgement required) and VOA Kreyòl audio and transcripts (public domain) [V-doc `african-creole.md` §3.2; CMU licence §4]; never invented (resolver, 9 Dec 2026).
- **Teach and test:** listen and classify statement vs question; mastery 85%.

#### `typing-kreyol-accents` · A1 · pronunciation
- **Contrast:** typing *è*, *ò*, *à* (long-press on phones, French or international layouts) and short forms without apostrophes [I; *(judgement)*].
- **Scoring:** grader corrects missing accents at A1, requires them from A2 (map call 6); French-style spellings flagged, not silently accepted.
- **Teach and test:** one setup card per platform; typed answers. Mastery: accents present in A1 typed answers that need them, on two days at the earn line (the A1 grader corrects them for spelling but this concept counts whether the learner typed them) (resolver, 9 Dec 2026).

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting, class, community event.
- **Frame by label:** greeting + *se*-name + origin with place phrase + job with *se*; age with the fused "year" form [I].
- **Register boundary:** neutral; with elders add titles (`address-and-respect-terms`, A2).
- **Teach and test:** guided role-play; mastery = all five facts given intelligibly.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** chatting about food, music, sport.
- **Frame by label:** *renmen* / *pa renmen* + bare or determined noun (generic vs specific) [I].
- **Teach and test:** preference surveys; mastery = 85% correct bare vs determined noun.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** market, shop, tap-tap, moto-taxi.
- **Frame by label:** *konbyen* + price; *vle* + item; pointing at goods with a *sa* chunk (analysed at A2 in `demonstrative-sa`); polite bargaining softeners [I].
- **Register boundary:** bargaining is normal and friendly; no rudeness formulas taught.
- **Teach and test:** scripted market scenes from clips; mastery = complete transaction with correct numbers.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** group chats (WhatsApp is dominant [I]), short posts, forms.
- **Frame by label:** greeting + reaction words; personal details on a form (forms often in French: `kreyol-french-diglossia`).
- **Teach and test:** write a three-line post; mastery = official spelling of known words.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price or place from a notice or a person.
- **Frame by label:** reporting verb *di* + fact; an imperative passed on [I].
- **Teach and test:** listen and relay one fact; mastery = fact correct.

#### `greetings-politeness` · A1 · register
- **Situation:** arriving, meeting, leaving; greeting everyone present.
- **Frame by label:** *bonjou* (morning) / *bonswa* (from about midday; the switch time is (verify), map call 11), asking after health and family, *mèsi*; the door-call *onè* answered by *respè* [I].
- **Register boundary:** skipping a greeting is rude; elders and strangers get titles.
- **Teach and test:** situational choice items; the how-are-you frame with clause-final *ye* is a whole chunk at A1 (analysed at A2 in `ye-clause-final`). Mastery = correct greeting for time and person (resolver, 9 Dec 2026).

#### `kreyol-french-diglossia` · A1 · register
- **Situation:** signs, forms, schools and official life in French; daily life in Kreyòl.
- **Content:** both official (1987 Constitution art. 5) [V-doc map]; virtually all Haitians speak Kreyòl, a minority French [I].
- **Register boundary:** never present Kreyòl as "broken French"; learners must not switch to French to sound polite.
- **Teach and test:** culture card plus "which language would you see here" sorting. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

### A2

#### `anterior-te` · A2 · grammar
- **Form:** *te* (FW2 11), short *t* (81) [I, V15, L98].
- **Meaning and use:** past for state verbs and adjectives; past-before-past for action verbs; background in narratives.
- **Typical errors:** en, fr: *te* on every past action verb (overmarking); heritage: under-use in writing.
- **Teach and test:** contrast bare action verb vs *te* + action verb in captioned clips; items: choose reading. Mastery: 85% correct readings, 85% correct productive choice.

#### `tma-combinations` · A2 · grammar
- **Form:** order anterior > future/mood > progressive: *te ap* / *t ap* (past progressive), *te pral* ("was going to"), *te va* / *t a* → *ta* ("would", "was going to"; `conditional-ta`) [I, V15].
- **Meaning and use:** past progressive and "was going to" readings; *te konn* (past habitual) is taught in `habitual-konn`.
- **Typical errors:** all: wrong order; fr: tense in the verb instead.
- **Teach and test:** order-the-markers items, then listening for the combination. Mastery: correct order in 90%.

#### `future-va` · A2 · grammar
- **Form:** *va*, *a*, *ava*, *av* (FW2: *va* 521, *av* 3333) [I; ranks V computed].
- **Meaning and use:** the plain or indefinite future, intentions and promises, less tied to a plan than *pral*; *pral* is the near or definite planned future; *ap* + time word for scheduled plans [V, secondary: Wikipedia "Haitian Creole" gives *pral* as near or definite future and *a* as the plain future; fine contrast (verify) against V15]. In written news *pral* and *ap* outnumber it [V computed ranks] (resolver, 9 Dec 2026).
- **Typical errors:** all: confusing *a* (future) with *a* (determiner) and *a* (preposition).
- **Teach and test:** contrast with *pral* (planned/near vs plain/promise); disambiguation items for *a*. Mastery: correct choice at the earn line; content on the fine contrast waits for the V15 check.

#### `negation-with-tma` · A2 · grammar
- **Form:** *pa* + marker(s) + verb; contractions *p ap*, *pa t* in speech [I].
- **Meaning and use:** negating every combination.
- **Typical errors:** all: *pa* after the marker.
- **Teach and test:** transform items (marker given, add negation); mastery 90% correct position.

#### `negative-words-ht` · A2 · grammar
- **Form:** *pa* with *anyen* (FW2 314), *pèsonn* (1537), *janm*, *poko* (582), *ankò*, *okenn* (180), *pyès* (796) [I; ranks V computed].
- **Meaning and use:** negative concord: the negative word keeps *pa*.
- **Typical errors:** en: dropping *pa*; fr: *ne… rien* calque with French word.
- **Teach and test:** listening first, then fill items; mastery 85% with *pa* kept.

#### `ye-clause-final` · A2 · grammar
- **Form:** *ye* (FW2 177) at clause end only [I, V15, DeGraff].
- **Meaning and use:** where the predicate has been fronted: question words for where, who, how; some focus structures.
- **Typical errors:** all: *ye* mid-clause or before an adjective; fr: *est* calque.
- **Teach and test:** the how-are-you, where-is and who-is frames are already known as A1 chunks (`greetings-politeness`, `directions-vocab`, `questions-eske-and-question-words`); here they are analysed: pattern recognition, then new frames. Mastery: correct *ye* placement in new frames at the earn line (resolver, 9 Dec 2026).

#### `demonstrative-sa` · A2 · grammar
- **Form:** noun + *sa* (+ determiner, often *sa a*); *sa* alone as pronoun; *sila* (*sila a*) as the emphatic or distal form, for recognition [I, V15; *sila* (verify)].
- **Meaning and use:** "this/that"; no near–far contrast in the basic form; *sa* is also "what/which" in *ki sa*.
- **Typical errors:** fr, es, pt: demonstrative before the noun; all: forgetting the determiner shape after *sa*.
- **Teach and test:** the pointing chunk is already used at A1 in `everyday-transactions`; here it is analysed. Pointing tasks; *sila* recognised only. Mastery at the earn line (resolver, 9 Dec 2026).

#### `object-pronoun-position` · A2 · grammar
- **Form:** verb + pronoun, same forms as subjects; short forms attach in speech [I, V15].
- **Meaning and use:** direct and indirect objects; recipient first with two objects (verify).
- **Typical errors:** fr, es, pt: object pronoun before the verb; all: missing short object forms in listening.
- **Teach and test:** segmentation of verb + short pronoun in captions; then production. If no captioned clip exists yet, items come from recorded, licence-clear audio and text: CMU Haitian Creole speech and its transcripts (permissive, acknowledgement required) and VOA Kreyòl audio and transcripts (public domain) [V-doc `african-creole.md` §3.2; CMU licence §4]; never invented (resolver, 9 Dec 2026). Mastery: correct position at the earn line.

#### `reflexive-tet-ko` · A2 · grammar
- **Form:** *tèt* (FW2 76) or *kò* (223) + possessive pronoun; plain pronouns with some verbs [I; distribution (verify), map call 5].
- **Meaning and use:** "myself" etc.; which verbs prefer *tèt* vs *kò* is lexical.
- **Typical errors:** fr: *se*-style clitic; all: literal "head" reading.
- **Teach and test:** taught verb by verb as chunks; recognition before production. Mastery: correct chunk for the taught verbs.

#### `comparatives-pase` · A2 · grammar
- **Form:** *pi* (FW2 30) + adjective + *pase* (47); *mwens* (661); *menm jan* / *osi … ke* for equality; superlative *pi* + determiner [I].
- **Meaning and use:** comparing people, prices, places.
- **Typical errors:** fr: *que* for *pase*; all: superlative without the determiner.
- **Teach and test:** compare-two-pictures items; mastery 85%.

#### `adjective-placement` · A2 · grammar
- **Form:** most adjectives after the noun; a closed set before it (*gwo*, *ti*, *bon*, *bèl*, *vye*, *gran*) [I, V15].
- **Meaning and use:** determiner still closes the phrase.
- **Typical errors:** en, zh, hi: all adjectives before; fr: French positions imported for other adjectives.
- **Teach and test:** sort adjectives by slot; mastery 85%.

#### `serial-verbs-motion` · A2 · grammar
- **Form:** verb + verb with one subject: motion verbs *ale/al*, *vin/vini*, *soti*, *pote* in sequence [I, L98].
- **Meaning and use:** direction and path; no linking word.
- **Typical errors:** fr, es, en: inserting *pou* or *e*; zh: positive transfer.
- **Teach and test:** listening with movement pictures; then build sequences. Mastery: 85% in listening.

#### `completive-fin-sot` · A2 · grammar
- **Form:** *fin* (FW2 213), *sot* (517), *fèk* (1745); *gen tan* (with *deja*) "already, managed to" [I; ranks V computed; *gen tan* (verify)].
- **Meaning and use:** finished vs just done; *te fin* for "had finished".
- **Typical errors:** fr: *venir de* calque with *vin*; all: confusing *sot* "just" with *soti* "leave".
- **Teach and test:** timeline items; mastery 85%.

#### `habitual-konn` · A2 · grammar
- **Form:** *konn* (FW2 152), *te konn* [I].
- **Meaning and use:** habit and experience ("tends to", "has ever"); *te konn* "used to"; the bare verb also gives routine.
- **Typical errors:** all: reading *konn* only as "know".
- **Teach and test:** disambiguation items (know vs habit); mastery 85%.

#### `time-clauses-le` · A2 · grammar
- **Form:** *lè* (FW2 36), *avan*, *apre*, *depi*, *pandan*, *jiskaske* [I].
- **Meaning and use:** each clause carries its own markers; no sequence-of-tense rule.
- **Typical errors:** fr: subjunctive or *quand* + future calques; all: dropping *te* in the second clause.
- **Teach and test:** match clause pairs from clips; mastery 85%.

#### `quantifiers-ht` · A2 · grammar
- **Form:** *chak*, *tout*, *kèk* (FW2 89), *plizyè* (117), *anpil*, *okenn* [I].
- **Meaning and use:** pre- vs post-nominal positions; *tout* in both.
- **Typical errors:** fr: *beaucoup de* calque; all: *anpil* before vs after.
- **Teach and test:** picture quantity items; mastery 85%.

#### `yes-no-answers-and-tags-ht` · A2 · grammar
- **Form:** *wi* (FW2 372), *non* (104); short answers repeating the marker or verb; tags and checks such as *pa vre*, *tande* (244) [I; forms (verify)].
- **Meaning and use:** answering politely (a bare *wi*/*non* can be curt to elders: verify); checking agreement.
- **Typical errors:** en: "yes/no" only; fr: *si* to contradict a negative question (Kreyòl usage (verify)).
- **Teach and test:** listening to recorded exchanges; answer-choice items. Mastery: appropriate answer type in 85% of role-play turns.

#### `independent-possessive-pa` · A2 · grammar
- **Form:** *pa* + pronoun ("mine", "yours"), alone or after a noun with the determiner [I, V15].
- **Meaning and use:** standalone possession, contrast.
- **Typical errors:** all: confusing possessive *pa* with negative *pa*; fr: *le mien* calque.
- **Teach and test:** whose-is-it items; disambiguation of the two *pa*. Mastery 85%.

#### `indefinite-pronouns-ht` · A2 · grammar
- **Form:** *yon moun*, *yon bagay* (*bagay* FW2 79), *yon kote*, *nenpòt* (167), *lòt* (40), *menm* (38), *kichòy* (6430, rare in writing) [I; ranks V computed].
- **Meaning and use:** someone, something, somewhere, any, other, same; negative versions are in `negative-words-ht`.
- **Typical errors:** fr: *quelqu'un* calque; all: *menm* "same" vs emphatic *menm*.
- **Teach and test:** fill items in context; mastery 85%.

#### `necessity-fok-bezwen` · A2 · grammar
- **Form:** *fò* (FW2 399), *fòk* (522), *bezwen* (101), *oblije*, *gen pou* [I; ranks V computed].
- **Meaning and use:** impersonal necessity with *fòk*; personal need with *bezwen*; obligation with *oblije*; *dwe* for duty and (B1) probability.
- **Typical errors:** fr: *il faut que* calque with *ke*; en: "need to" with *pou*.
- **Teach and test:** situation-choice items (rule, need, duty); mastery 85%.

#### `locatives-and-zero-preposition` · A2 · grammar
- **Form:** *anba* (FW2 128), *anwo*, *devan* (178), *dèyè* (503), *anndan* (563), *deyò* (474), *bò kote*, *ant*; zero preposition after motion verbs with *lakay* (234), *lekòl* (134), *lavil* [I; ranks V computed].
- **Meaning and use:** where things are; going home, to school, to town with no preposition.
- **Typical errors:** fr: *à*/*chez* calques; all: adding *nan* before *lakay*.
- **Teach and test:** picture-location and route items; mastery 85%.

#### `duration-and-frequency-ht` · A2 · grammar
- **Form:** *depi* (FW2 98), *pandan* (71); elapsed time and "ago" with **both** native frames, *gen* + time (*sa gen* …) and *fè* + time (*sa fè* …); frequency *chak* (83), *toujou* (94), *souvan* (346), *detanzantan*, *kèk fwa*. *janm* ("ever"; *pa janm* "never") belongs to `negative-words-ht` [I; distribution of the two frames (verify) against V15; ranks V computed] (resolver, 9 Dec 2026).
- **Meaning and use:** how long, since, ago, how often.
- **Typical errors:** en: "for" calque with *pou*; fr: French word order or a French *il y a* token (the *gen* frame itself is native Kreyòl and is never marked wrong).
- **Teach and test:** timeline and calendar items; mastery 85%.

#### `verb-short-and-long-forms` · A2 · grammar
- **Form:** pairs such as *al/ale* (FW2 153/119), *vin/vini* (86/189), *konn/konnen* (152/64), *gen/genyen*, *ka/kapab* [I; list (verify); ranks V computed].
- **Meaning and use:** short form before a complement or a following verb; long form clause-finally or stressed.
- **Typical errors:** all: treating them as different verbs; short form at clause end.
- **Teach and test:** listening first (same word, two shapes); then slot choice. Mastery 85%.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** ~50 lemmas: shops, change, gourdes and US dollars, mobile money (*lajan* FW2 122) [I].
- **Entry data:** the "Haitian dollar" convention noted (verify).
- **Teach and test:** shopping role-play; mastery 85%.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** ~45 lemmas: tap-tap, bus, moto-taxi, road, ticket (*machin* FW2 224) [I].
- **Teach and test:** route and ticket tasks; mastery 85%.

#### `health-vocab` · A2 · vocabulary
- **Scope:** ~50 lemmas: symptoms, clinic, pharmacy, traditional remedies; CMU medical sentences give a check list (§4) [V computed count].
- **Teach and test:** symptom description; mastery 85%.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** ~40 lemmas of daily actions and chores.
- **Teach and test:** sequence-the-day items with `habitual-konn`; mastery 85%.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** ~40 lemmas: football, music, dance, games, church and community events.
- **Teach and test:** preference tasks; mastery 85%.

#### `describing-people` · A2 · vocabulary
- **Scope:** ~45 lemmas for appearance and character.
- **Entry data:** skin-colour and hair terms flagged as socially loaded (`strong-language-awareness`) [I].
- **Teach and test:** describe-the-picture; mastery 85%.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** ~35 lemmas; *grangou* (FW2 1334) and similar body-state words take the zero copula [I].
- **Teach and test:** emoji-to-word items; mastery 85%.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** ~50 lemmas: mountains, sea, crops, farm animals (*zwazo* FW2 3491).
- **Teach and test:** picture recognition; mastery 85%.

#### `weather-vocab` · A2 · vocabulary
- **Scope:** ~25 lemmas: rain, heat, wind, storm, hurricane season. Moved from A1 (map note).
- **Teach and test:** weather report listening; mastery 85%.

#### `clothing-vocab` · A2 · vocabulary
- **Scope:** ~30 lemmas. Moved from A1 (map note).
- **Teach and test:** picture recall; mastery 85%.

#### `agglutinated-article-nouns` · A2 · vocabulary
- **Scope:** ~60 frequent nouns with a fused French article or liaison consonant (*lekòl*, *lari*, *dlo*, *zwazo*, *lavil*, *lakay*) [I, V15, VD07].
- **Entry data:** flag "fused article"; the Kreyòl determiner follows as for any noun.
- **Typical errors:** fr: splitting off the *la*/*le*/*z* and putting the article before; es, pt: same.
- **Teach and test:** spot-the-fused-noun items; production with the postposed determiner. Mastery: 90% correct with the taught set.

#### `final-stress-and-rhythm` · A2 · pronunciation
- **Contrast:** stress on the final syllable of the word or phrase; no lexical tone, no vowel reduction [I, V15].
- **Scoring:** transcript-only; later coarse stress placement.
- **Native notes:** en, es, pt: penultimate habits and reduced vowels; zh: must not add tones.
- **Teach and test:** recognition = tap the stressed syllable of a heard word or phrase. Mastery evidence: recognition items on two days; no production scoring yet (pronunciation stays outside level-up) (resolver, 9 Dec 2026).

#### `short-forms-in-speech` · A2 · pronunciation
- **Contrast:** pronoun, marker and negator short forms fusing at normal speed (*m*, *w*, *l*, *n*, *y*, *t*, *p*) [I].
- **Scoring:** listening comprehension items (segment the fused chunk).
- **Native notes:** all: under-segmenting; heritage: strong.
- **Teach and test:** clip slices slowed then normal. If no captioned clip exists yet, items come from recorded, licence-clear audio and text: CMU Haitian Creole speech and its transcripts (permissive, acknowledgement required) and VOA Kreyòl audio and transcripts (public domain) [V-doc `african-creole.md` §3.2; CMU licence §4]; never invented (resolver, 9 Dec 2026). Reading aid: short forms expanded inline at A1, on tap at A2–B1, off from B2 (map). Mastery: segmentation at the earn line.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences.
- **Frame by label:** *epi* (FW2 28), *men* (32), *oswa* (45), *paske* (80), *kidonk*, *apre*, *tou* [V computed ranks].
- **Teach and test:** connect-two-ideas items; mastery 85%.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining, fixing a time.
- **Frame by label:** *pral* / *ap* + time word; *vle* + verb; polite declining with a reason [I].
- **Teach and test:** message exchange tasks; mastery = complete arrangement.

#### `online-transactions` · A2 · phrasing
- **Situation:** mobile money, ordering, booking; forms often in French.
- **Frame by label:** confirmation and problem words; French form-field labels recognised.
- **Teach and test:** simulated order flow; mastery = task completed.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice or announcement (church, community, radio).
- **Frame by label:** reporting verb *di* + gist; connectors.
- **Teach and test:** listen and relay; mastery = main point correct.

#### `group-task-language` · A2 · phrasing
- **Situation:** planning something together.
- **Frame by label:** *ann* + verb; asking opinions with *kisa* … *panse* (labels) [I].
- **Teach and test:** shared-task simulation; mastery = suggestion and question each used.

#### `polite-requests` · A2 · register
- **Situation:** asking a favour, permission, service.
- **Frame by label:** *tanpri* (FW2 605), *souple* (3610), *silvouplè* (7361, more French-like), *ka* + verb, conditional softener *ta* (B1) [V computed ranks; register I].
- **Register boundary:** *silvouplè* sounds French-leaning; bare imperatives to strangers are rude.
- **Teach and test:** situation-choice items; mastery 85%.

#### `informal-messages` · A2 · register
- **Situation:** WhatsApp and social media.
- **Content:** abbreviations, unaccented and French-influenced spellings (*eske* vs *èske*: FW2 562 vs 293) recognised, never produced [V computed].
- **Register boundary:** official spelling expected in school, work and Okiri production.
- **Teach and test:** read real (licensed) chat screenshots. **Recognition only** (map flag): non-standard spellings are recognised, never produced. Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

#### `address-and-respect-terms` · A2 · register
- **Situation:** addressing elders, strangers, officials.
- **Frame by label:** *madan* (FW2 1725), *mesye* (449), *msye* (1607; "the guy", often third person), *tonton*, *matant* as respectful address [I; ranks V computed].
- **Register boundary:** no T/V pronouns; respect is carried by titles, greetings and indirectness.
- **Teach and test:** pick-the-address items by age and status; mastery 85%.

### B1

#### `conditional-ta` · B1 · grammar
- **Form:** *ta* (FW2 46), from *te* + *a*; *te ta* "would have" [I, V15, L98].
- **Meaning and use:** "would", polite wishes and requests, hypothetical results.
- **Typical errors:** fr, es: conditional ending reflex; all: *ta* vs *te* in fast speech.
- **Teach and test:** polite-wish chunks first; then hypothetical outcomes. Mastery 85%.

#### `si-clauses` · B1 · grammar
- **Form:** *si* + clause; *te* in the *si* clause for unreal conditions; *ta* in the result [I, V15].
- **Meaning and use:** real and unreal conditions.
- **Typical errors:** fr: *si* + future rule imported in reverse; en: "would" in both clauses.
- **Teach and test:** match condition to result from clips; mastery 85%.

#### `relative-clauses-ki-zero` · B1 · grammar
- **Form:** *ki* (FW2 5) for subject relatives; no relativiser for object relatives; determiner after the whole clause [I, V15, L98].
- **Meaning and use:** identifying people and things; the clause-final determiner is the key learner signal.
- **Typical errors:** all: determiner on the head noun before the clause; fr: *que* calque with *ke* for objects.
- **Teach and test:** bracket the relative clause and place the determiner; mastery 85%.

#### `se-ki-cleft` · B1 · grammar
- **Form:** *se* + focused phrase (+ *ki* after a focused subject) [I, V15, DeGraff].
- **Meaning and use:** contrastive focus and focused questions.
- **Typical errors:** fr: *c'est… qui/que* both imported; en: overuse.
- **Teach and test:** identify the focused element in clips; mastery 85%.

#### `causative-fe` · B1 · grammar
- **Form:** *fè* + causee + verb; *fè* in fixed phrases [I, V15, L98].
- **Meaning and use:** "make/have someone do"; frequent light-verb uses.
- **Typical errors:** fr: *faire faire* order transferred with extra prepositions.
- **Teach and test:** who-did-what items; mastery 85%.

#### `serial-verbs-arguments` · B1 · grammar
- **Form:** serial *bay* (beneficiary/recipient), *pran* (handled object), similar verbs [I, L98].
- **Meaning and use:** they do the work of prepositions ("for", "with").
- **Typical errors:** fr, en: *pou* everywhere instead of serial *bay*; zh: positive transfer.
- **Teach and test:** role identification in clips; mastery 85%.

#### `complement-clauses` · B1 · grammar
- **Form:** verbs of saying, thinking, knowing + optional *ke* (FW2 27) or zero [I, V15].
- **Meaning and use:** opinions, reports, beliefs; markers chosen freely in the complement.
- **Typical errors:** fr: obligatory *que* and subjunctive reflex.
- **Teach and test:** opinion frames; mastery 85%.

#### `pou-purpose-obligation` · B1 · grammar
- **Form:** *pou* + verb (purpose); subject + *pou* + verb (obligation, "supposed to") [I, V15].
- **Meaning and use:** one of the most frequent words (FW2 3); several roles.
- **Typical errors:** all: reading obligation *pou* as purpose; en: "for" calque.
- **Teach and test:** role-disambiguation items; mastery 85%.

#### `reported-speech-ht` · B1 · grammar
- **Form:** reporting verbs + complement; *si* for "whether"; question words for indirect questions [I; no forced backshift (verify)].
- **Meaning and use:** relaying messages between people (`informal-go-between`).
- **Typical errors:** fr, en: forced tense backshift.
- **Teach and test:** relay tasks from recorded messages; mastery 85%.

#### `impersonal-yo` · B1 · grammar
- **Form:** *yo* with no antecedent [I, V15, APiCS 49].
- **Meaning and use:** "people/they" in general; the everyday passive equivalent.
- **Typical errors:** all: searching for an antecedent; en: building a passive.
- **Teach and test:** "who did it?" items with unknown agent; mastery 85%.

#### `reduplication-ht` · B1 · grammar
- **Form:** repeated adjective, adverb or verb; *piti piti* type adverbs [I, V15, APiCS 49].
- **Meaning and use:** intensity, distribution, attenuation, depending on word and intonation.
- **Typical errors:** all: one meaning for all reduplications.
- **Teach and test:** listening with meaning choice (recognition); recall = complete a reduplicated form from a known adjective; productive = one intensifying reduplication of a known adjective in a typed description. Mastery: all three at the earn line (resolver, 9 Dec 2026).

#### `modal-nuance` · B1 · grammar
- **Form:** *dwe* (probability), *ka* (possibility, permission), *sanble* (FW2 371), *petèt* (1224) [I].
- **Meaning and use:** degrees of certainty.
- **Typical errors:** en: *dwe* read only as obligation.
- **Teach and test:** certainty-scale items; mastery 85%.

#### `kite-let-and-se-pou-wishes` · B1 · grammar
- **Form:** *kite* (FW2 130) + person + verb; *se pou* + subject + verb for third-person commands, wishes, blessings [I, V15].
- **Meaning and use:** permission, letting happen, optative formulas in prayers and speeches.
- **Typical errors:** fr: *laisser* vs *que* + subjunctive split; all: *se pou* read as purpose.
- **Teach and test:** situation-choice (allow vs wish); mastery 85%.

#### `reciprocal-youn-lot` · B1 · grammar
- **Form:** *youn* (FW2 106) … *lòt* (40) frames [I, V15].
- **Meaning and use:** "each other"; contrast with reflexive *tèt*.
- **Typical errors:** fr: *se* reciprocal; all: using *tèt* for reciprocal.
- **Teach and test:** picture pairs (self vs each other); mastery 85%.

#### `sentence-final-particles` · B1 · grammar
- **Form:** sentence-final particles and tags only: final *non* and *wi* as emphatics, *tande* (244), *pa vre*, *menm*, *kanmenm* (3417), address words such as *monchè* (9207) [I; ranks V computed; written text under-counts them]. Clause-initial *atò*, *enben*, *alò*, *bon* moved to `spoken-fillers` (resolver, 9 Dec 2026).
- **Meaning and use:** insistence, softening, surprise, shared knowledge. Re-levelled from C1 (map revision).
- **Typical errors:** all: ignoring them in listening; overusing them in writing.
- **Teach and test:** **recognition only** (map flag; grammar, so the FE-21 exemption is needed): function choice from recorded clips, position stated as "at the end". Production is welcome in Talk scenes and modelled at C1 in `idiomatic-fluency`, never required. Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** ~80 lemmas: work, school, exams, job search (*travay* FW2 ~60).
- **Teach and test:** CV and interview tasks; mastery 85%.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** ~60 lemmas, many English loans with Kreyòl spelling [I].
- **Entry data:** loan origin flag; accepted variant spellings.
- **Teach and test:** phone/app tasks; mastery 85%.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** ~50 lemmas: renting, rooms, water, electricity, repairs.
- **Teach and test:** problem-report tasks; mastery 85%.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** ~60 lemmas; French equivalents shown because forms are often in French.
- **Teach and test:** form-reading tasks; mastery 85%.

#### `false-friends` · B1 · vocabulary
- **Scope:** ~80 items keyed by native language; fr content starts in A1 contrast notes [V-doc map].
- **Entry data:** each item checked against VD07 before content (map note); *nèg* (everyday "man/person", neutral) is the key en item and must be explained, never avoided [I].
- **Teach and test:** meaning-choice items with the lookalike as distractor; mastery 85%.

#### `community-and-belief-vocab` · B1 · vocabulary
- **Scope:** ~60 lemmas: church, *lakou*, *konbit* (collective work), festivals, Vodou terms [I].
- **Register boundary:** Vodou treated factually and respectfully; no caricature; stigma noted.
- **Teach and test:** culture listening. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line; production of church and community words is practised in other concepts, never required here (resolver, 9 Dec 2026).

#### `diaspora-and-remittances-vocab` · B1 · vocabulary
- **Scope:** ~40 lemmas: *dyaspora* (FW2 1770), *transfè* (1633), *viza* (1718), papers, visits home, the words each side uses about the other [I; ranks V computed].
- **Register boundary:** "diaspora" can be affectionate or teasing; noted, not taught as insult.
- **Teach and test:** remittance and visit scenarios; mastery 85%.

#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** fast-speech reductions of markers, pronouns and frequent words; determiner fusion [I].
- **Scoring:** listening comprehension only.
- **Teach and test:** dictation of reduced chunks from clips; mastery 85%.

#### `nasal-assimilation` · B1 · pronunciation
- **Contrast:** nasality spreading from nasal consonants and vowels, including the progressive nasalisation of a final vowel after *m* or *n* (the *mi*, *mou*, *ni*, *nou* endings that take *an*); why the determiner becomes *an*/*nan*/*lan* [I; determiner conditions V, secondary, see `determiner-allomorphs`].
- **Scoring:** transcript; later nasal identity.
- **Teach and test:** predict the determiner from the heard noun; mastery 85%.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** hesitation, back-channelling on the phone and radio.
- **Frame by label:** fillers and agreement tokens, and clause-initial discourse markers *atò* (FW2 5539), *enben* (4443), *alò* (3757), *bon* that open a turn or clause [I; ranks V computed]; inventory to be completed from corrected captions, not invented.
- **Teach and test:** **recognition only** (map flag): listening identification of function and position (turn-opening vs back-channel). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

#### `idioms` · B1 · phrasing
- **Situation:** everyday fixed expressions, many with body parts and *fè*, *bay*, *pran*.
- **Content rule:** idioms taken from attested clips or VD07, never coined.
- **Teach and test:** meaning-choice; mastery 85%.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling what happened.
- **Frame by label:** bare verbs for events, *te* for background, *apre* / *lè* / *answit* connectors [I].
- **Teach and test:** retell a clip; mastery = events in order with correct marking.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** radio call-ins, family debates.
- **Frame by label:** opinion verbs + complement; reasons with *paske*.
- **Teach and test:** opinion tasks; mastery = opinion plus reason.

#### `cause-and-consequence` · B1 · phrasing
- **Frame by label:** *paske* (FW2 80), *kòm* (70), *kidonk* (512), *donk* (1119), *se pou sa* [I; ranks V computed].
- **Teach and test:** link cause and effect; mastery 85%.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shop, landlord, service, phone company.
- **Frame by label:** problem + request with *ka* / *ta* softeners.
- **Register boundary:** indirectness preferred (`polite-disagreement`).
- **Teach and test:** complaint role-play; mastery = problem stated and fix requested politely.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Frame by label:** *ta renmen* (label), *pral*, *va*, *espere* [I].
- **Teach and test:** future-plans task; mastery = two plans and one wish.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** Facebook and YouTube comments, group chats.
- **Content:** recognise non-standard spellings; produce official spelling.
- **Teach and test:** reply-to-a-post tasks; mastery = relevant, polite reply.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** summarising Kreyòl, French or English short texts in Kreyòl.
- **Teach and test:** summary tasks with key-point checklist; mastery = 3 of 4 key points.

#### `checking-understanding` · B1 · phrasing
- **Frame by label:** repeat-back frames, tags (`yes-no-answers-and-tags-ht`).
- **Teach and test:** clarification role-play; mastery = one successful check per exchange.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relative in Haiti and diaspora visitor; one side may be French- or English-dominant.
- **Teach and test:** three-way relay simulation; mastery = message relayed accurately.

#### `formal-register` · B1 · register
- **Situation:** meetings, sermons, offices.
- **Content:** French-leaning vocabulary and formulas; *silvouplè*-type politeness; recognition first, then polite use.
- **Register boundary:** over-Frenchified speech can sound distant (map fr notes, verify).
- **Teach and test:** plain vs formal sorting (recognition); recall = pick and type the formal formula for a slot; productive = a short formal turn in a meeting or office Talk scene, judged on (1) formal address, (2) a formal politeness formula, (3) no chat forms. Mastery at the earn line (resolver, 9 Dec 2026).

#### `regional-variety-recognition` · B1 · register
- **Content:** northern possessive with *a*, other pronoun and marker variants, southern lexical items [I; features (verify), map call 4].
- **Grader:** accepts listed regional forms in production.
- **Teach and test:** recorded northern and southern clips. **Recognition only** (map flag; the grader still accepts listed regional forms anywhere). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

#### `code-switching-awareness` · B1 · register
- **Content:** French insertions in formal and educated speech; English insertions in diaspora and online speech.
- **Register boundary:** both are real usage, not errors; Okiri production stays Kreyòl.
- **Teach and test:** spot-the-switch in clips. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

### B2

#### `predicate-cleft` · B2 · grammar
- **Form:** *se* + verb or adjective fronted, repeated in place [I, L98, DeGraff, V15].
- **Meaning and use:** emphasis, "really", cause or manner readings; very frequent in speech.
- **Typical errors:** all: reading the doubled verb as a typo or two events; en: no equivalent.
- **Teach and test:** recognition from B1 listening; at B2 production in emphatic replies. Mastery: 85% correct reading, attested productive use.

#### `patient-subjects` · B2 · grammar
- **Form:** patient as subject of an ordinary verb; impersonal *yo*; rare written agent phrase [I, V15, L98].
- **Meaning and use:** passive equivalents.
- **Typical errors:** fr, en, es: building a passive with *te* + "be".
- **Teach and test:** rewrite headlines' agentless meaning; mastery 85%.

#### `tma-full-system` · B2 · grammar
- **Form:** all combinations of *te*, *ap*, *pral*, *va*, *ta*, *konn*, *fin*, *sot* [I, V15].
- **Meaning and use:** narrative and hypothetical sequencing.
- **Typical errors:** all: over-marking every clause; heritage: gaps in *te ta* and *te konn*.
- **Teach and test:** cloze from real narratives; mastery 85%.

#### `topic-and-dislocation` · B2 · grammar
- **Form:** fronted or right-dislocated phrase with resumptive pronoun; emphatic *menm* [I, V15].
- **Meaning and use:** topic setting in conversation and radio.
- **Typical errors:** all: missing the resumptive pronoun.
- **Teach and test:** identify topic in clips; mastery 85%.

#### `concessive-clauses` · B2 · grammar
- **Form:** *malgre* (FW2 354), *menm si*, *kwak*, *sepandan* (369) [I; ranks V computed].
- **Meaning and use:** concession and contrast.
- **Typical errors:** fr: subjunctive reflex after *bien que*-type words.
- **Teach and test:** connect contrasting ideas; mastery 85%.

#### `advanced-relatives` · B2 · grammar
- **Form:** relatives on prepositions and possessors, resumptive pronoun or stranded preposition [I, V15, L98].
- **Meaning and use:** dense description in news and writing.
- **Typical errors:** fr: *dont*/*auquel* calques.
- **Teach and test:** parse relatives in news text; mastery 85%.

#### `degree-and-intensifiers` · B2 · grammar
- **Form:** *twò*, *ase*, *tèlman … ke*, *anpil*, *trè* (French-leaning) [I].
- **Meaning and use:** degree and result clauses.
- **Typical errors:** all: *trè* overuse (sounds formal).
- **Teach and test:** grading-scale items; mastery 85%.

#### `aspectual-verbs` · B2 · grammar
- **Form:** *kòmanse*, *sispann*, *kontinye* ("keep on"), *rive* ("manage"), inchoative *vin* ("become", "come to"), *toujou* + verb ("still") in serial position [I; (verify)].
- **Meaning and use:** begin, stop, continue, manage, become, still.
- **Typical errors:** fr: *à*/*de* inserted.
- **Teach and test:** cloze; mastery 85%.

#### `comparison-advanced` · B2 · grammar
- **Form:** *plis … plis*, *pi plis*, comparison of actions with *pase* [I].
- **Teach and test:** proportional comparisons in argument tasks; mastery 85%.

#### `reference-and-ellipsis-ht` · B2 · grammar
- **Form:** *li* and *sa* for things and propositions; anaphoric determiner for known referents; dropped objects and verbs recoverable from context [I, V15].
- **Meaning and use:** cohesion in conversation and news.
- **Typical errors:** fr, es: *il/elle* gender search; en: inserting "it" everywhere.
- **Teach and test:** reference-tracking items on real texts; mastery 85%.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** ~120 lemmas from VOA Kreyòl (the largest FW2 domain, 17,803 documents) [V computed].
- **Teach and test:** headline comprehension; mastery 85%.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** ~150 lemmas: government, elections, rights, migration, security.
- **Register boundary:** current politics and gang violence handled factually; no partisan content.
- **Teach and test:** news listening; mastery 85%.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** ~100 lemmas: trade, prices, remittances, small business, the informal market.
- **Teach and test:** market-report tasks; mastery 85%.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** ~100 lemmas: deforestation, disasters, health science; MIT-Haiti terms checked for licence before use (CC BY-NC-SA on video credits [V-doc `african-creole.md` §3.2, itself I/secondary]).
- **Teach and test:** reading short science texts; mastery 85%.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** ~100 lemmas: *konpa*, *rasin*, painting, literature; *kanaval* (carnival, before Lent) and *rara* (the separate Lenten street-procession music up to Easter) as two items [I] (resolver, 9 Dec 2026).
- **Teach and test:** music and art clips; mastery 85%.

#### `word-building` · B2 · vocabulary
- **Scope:** productive affixes (agent, abstract and action nouns), compounding, verbs used as nouns, agglutinated articles [I, V15, VD07].
- **Teach and test:** derive-and-guess items; mastery 85%.

#### `focus-and-emphasis-prosody` · B2 · pronunciation
- **Contrast:** pitch and stress on focused words with clefts and doubling [I].
- **Scoring:** recognition items only; no automatic scoring planned.
- **Teach and test:** find-the-focus in clips; mastery 85%.

#### `argument-connectors` · B2 · phrasing
- **Frame by label:** *anplis*, *sepandan*, *poutan*, *kidonk*, *alòs* (FW2 3356), *sinon* (2874) [I; ranks V computed].
- **Teach and test:** argument outlines; mastery 85%.

#### `concession-and-opposition` · B2 · phrasing
- **Frame by label:** concessive clauses + opposing connector.
- **Teach and test:** debate turns; mastery = concession then counter.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** community meeting, class, radio panel.
- **Teach and test:** chair a simulated meeting; mastery = invites and summarises.

#### `hedging-and-nuance` · B2 · phrasing
- **Frame by label:** *petèt*, *sanble*, *dwe* (probability), conditional *ta*.
- **Teach and test:** soften strong claims; mastery 85%.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group chats and shared documents.
- **Teach and test:** collaborative task; mastery = references others and resolves a misunderstanding.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing with elders, colleagues, online.
- **Register boundary:** indirectness and proverbs often preferred to bald contradiction [I].
- **Teach and test:** disagreement role-play rated for politeness; mastery = no face-threat flags.

#### `reformulating` · B2 · phrasing
- **Frame by label:** "in other words", "I mean" frames [I].
- **Teach and test:** paraphrase tasks; mastery 85%.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** French or English article relayed in Kreyòl.
- **Teach and test:** argument relay with checklist; mastery = main argument and two supports.

#### `structuring-an-argument` · B2 · phrasing
- **Frame by label:** introduce, develop, conclude with connectors.
- **Teach and test:** short argued text (≥150 words). Criteria: (1) a stated position in the opening, (2) at least two supporting points, each introduced by a connector from `argument-connectors`, (3) a conclusion that restates the position, (4) official spelling of known words. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `verb-noun-collocations` · B2 · phrasing
- **Scope:** fixed *fè*, *bay*, *pran*, *mete* + noun combinations, taken from FW2 bigram counts and VD07, never invented [I].
- **Teach and test:** collocation-choice items; mastery 85%.

#### `professional-writing-register` · B2 · register
- **Situation:** letters, reports, emails; when French is expected.
- **Register boundary:** choose Kreyòl or French by reader; Okiri teaches the Kreyòl side.
- **Teach and test:** short formal email. Criteria: (1) formal opening and closing formulas, (2) titles, not first names, for the addressee, (3) no chat abbreviations or French-style spellings, (4) the request carries a softener. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `standard-orthography-in-writing` · B2 · register
- **Content:** word division, hyphenation, the determiner written separately, the 1979 norm and the AKA 2017 proposals (adoption (verify), map call 7) [V-doc map].
- **Teach and test:** proofreading tasks; mastery 85%.

#### `media-kreyol-register` · B2 · register
- **Content:** radio news style, French-derived terms and calques; VOA Kreyòl as the main model (PD, [V-doc african-creole.md §3.2]).
- **Teach and test:** news listening and style spotting; mastery 85%.

### C1

#### `counterfactual-and-irrealis` · C1 · grammar
- **Form:** *te ta*, *ta*, *te* in wishes, regrets, unreal reasoning [I, V15, L98].
- **Meaning and use:** fine readings in argument and storytelling.
- **Typical errors:** all: one counterfactual form for everything.
- **Teach and test:** interpret regrets and wishes in clips; mastery 85%.

#### `complex-noun-phrases` · C1 · grammar
- **Form:** stacked modifiers and relatives; one final determiner or *yo* for the whole phrase [I, V15, L98].
- **Typical errors:** all: determiner inside the phrase.
- **Teach and test:** parse long noun phrases in news; mastery 85%.

#### `literary-and-older-forms-recognition-ht` · C1 · grammar
- **Form:** etymological spellings of Sylvain (1901) and Durand (1883), pre-1979 orthographies, archaic and rural forms, French-modelled literary syntax [I; sources V-doc african-creole.md §3.1].
- **Meaning and use:** reading the public-domain texts behind Okiri's Rhymes & tales; recognition only (FE-21 exemption needed).
- **Teach and test:** match an older spelling to its 1979 form. Mastery: recognition items on two days at the earn line. No production. Below C1, Rhymes & tales items show the 1979 respelling as the text to read and learn and the printed spelling only as a labelled image (map C1 note) (resolver, 9 Dec 2026).

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** ~500 lemmas of academic and technical Kreyòl; MIT-Haiti materials are NC-licensed, so terms are checked, not copied [V-doc `african-creole.md` §3.2, itself I/secondary].
- **Teach and test:** academic reading; mastery 85%.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** ~100 *pwovèb* from PD sources (Bigelow 1877 in the backlog) and attested speech, never coined [V-doc african-creole.md §3.2a].
- **Teach and test:** meaning and use-in-context items; mastery 85%.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near synonyms, French-derived vs older Kreyòl words.
- **Teach and test:** choose-the-best-word; mastery 85%.

#### `ideophones-and-expressives` · C1 · vocabulary
- **Scope:** sound-symbolic and expressive words in speech and storytelling, from attested clips only [I].
- **Teach and test:** recognition in tales. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** irony, surprise, emotion carried by pitch.
- **Scoring:** none automatic; listening items only.
- **Teach and test:** identify attitude in clips; mastery 85%.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** radio debate, community meeting.
- **Teach and test:** extended debate in a Talk scene (≥6 learner turns). Criteria: (1) position stated, (2) the opponent's last point rebutted directly, (3) at least one concession followed by a counter, (4) a reason, proverb or reference given for each claim. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining proverbs, history (1804), music to outsiders and back.
- **Teach and test:** explanation tasks on attested references. Criteria: (1) literal meaning stated, (2) intended meaning stated, (3) context or history given, (4) explanation adapted to the listener (outsider vs Haitian). **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `idiomatic-fluency` · C1 · phrasing
- **Content:** natural use of attested idioms.
- **Teach and test:** Talk scene of ≥8 learner turns. Criteria: (1) at least two attested idioms used in a fitting context, (2) no idiom used in a wrong context, (3) colloquial register held without switching to French. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `irony-and-understatement` · C1 · phrasing
- **Content:** recognising irony in comedy (Regis Skits-type channels) and talk radio [V-doc african-creole.md].
- **Teach and test:** literal vs intended meaning items; mastery 85%.

#### `steering-a-discussion` · C1 · phrasing
- **Teach and test:** chair a contested discussion (Talk scene with ≥2 AI participants). Criteria: (1) opens with an open question, (2) invites a quiet participant, (3) summarises two opposing views, (4) closes with a next step. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `storytelling-and-anecdote` · C1 · phrasing
- **Content:** the *krik? krak!* opening and call-and-response of the *kont* tradition [V-doc african-creole.md §3.1].
- **Teach and test:** tell a tale with audience cues. Criteria: (1) a genre opening such as *krik? krak!*, (2) events in order, bare verb for events and *te* for background, (3) at least one audience call-and-response, (4) a closing formula or moral. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `synthesis-of-sources` · C1 · phrasing
- **Content:** combine French, English and Kreyòl sources into one Kreyòl text.
- **Teach and test:** synthesis of two given sources, one in French or English. Criteria: (1) the main point of each source, (2) a point where they agree or differ, (3) written in Kreyòl with no copied French or English sentence, (4) official spelling. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `wordplay-and-humour` · C1 · phrasing
- **Content:** puns and teasing in comedy and songs, from attested sources only.
- **Teach and test:** explain-the-joke items; mastery 85%.

#### `written-cohesion` · C1 · phrasing
- **Content:** paragraph-level cohesion (builds on `reference-and-ellipsis-ht`).
- **Teach and test:** long text (≥250 words). Criteria: (1) each paragraph linked to the previous one by a connector or a reference, (2) referents tracked without ambiguity (`reference-and-ellipsis-ht`), (3) *li*/*sa* used where a repeated noun would be heavy, (4) clear paragraph structure. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `register-switching` · C1 · register
- **Content:** moving between plain, formal and Frenchified Kreyòl.
- **Teach and test:** rewrite one message for two audiences (a friend; an office). Criteria: (1) address terms switched, (2) vocabulary switched between plain and French-leaning, (3) chat spellings removed in the formal version, (4) content kept. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `online-tone-and-register` · C1 · register
- **Content:** tone online, including *pwen*-style indirect jabs.
- **Teach and test:** tone-identification items (recognition) and a rewrite of a hostile reply. Criteria: (1) tone identified correctly, (2) the rewrite drops *pwen*-style jabs, (3) the point is kept. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `strong-language-awareness` · C1 · register
- **Content:** insults and swearing and their force; colour and class terms; *nèg* neutral vs loaded uses [I].
- **Register boundary:** recognition only; never required in production.
- **Teach and test:** force-rating items from attested clips. **Recognition only** (map flag): the planner never asks for recall or production of insults. Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

#### `literary-and-journalistic-register` · C1 · register
- **Content:** columns, editorials, literature (Frankétienne, Morisseau-Leroy) [V-doc map].
- **Teach and test:** style identification; mastery 85%.

#### `indirectness-and-pwen` · C1 · register
- **Content:** *pwen*: veiled criticism in speech, song (*rara*, *konpa*) and online [I].
- **Teach and test:** identify target and intent in attested examples; mastery 85%.

#### `academic-kreyol-register` · C1 · register
- **Content:** Kreyòl-medium academic prose (MIT-Haiti model; NC licence noted).
- **Teach and test:** academic summary (≥150 words) of a short academic text. Criteria: (1) defined terms used consistently, (2) no chat or oral markers, (3) claims attributed to the source, (4) official spelling and word division. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `diglossia-in-practice` · C1 · register
- **Content:** when Kreyòl, French or English is expected or marked; what a switch signals.
- **Teach and test:** scenario judgement items; mastery 85%.

### C2

#### `stylistic-syntax` · C2 · grammar
- **Form:** extended clefts, doubling and fronting for rhetorical effect [I, V15, L98].
- **Meaning and use:** oratory, sermons, literature.
- **Teach and test:** name the device (cleft, doubling, fronting) in recorded speeches (recognition), then one emphatic paragraph (productive). Criteria: (1) at least one cleft or predicate doubling used for effect, (2) structure correct, (3) the effect fits the content. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotations of near synonyms; French-derived vs older words.
- **Teach and test:** connotation judgement items; mastery 85%.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** FW2 ranks beyond 10,000 plus literary and rural words; ~2,000 receptive lemmas.
- **Teach and test:** literary reading. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** full prosodic control.
- **Scoring:** none automatic.
- **Teach and test:** recognition now (pick the meaning a recorded contour signals); once forced alignment exists, shadowing against recordings. Criteria: (1) focus on the intended word, (2) final rise or fall matches the model, (3) pace within the model's range. Pronunciation stays outside level-up. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `regional-accents` · C2 · pronunciation
- **Contrast:** northern, southern, rural and diaspora accents at speed.
- **Scoring:** listening only.
- **Teach and test:** accent identification and comprehension. **Recognition only** (map flag). Mastery: recognition items on two days at the earn line (resolver, 9 Dec 2026).

#### `allusion-and-wordplay` · C2 · phrasing
- **Content:** allusion in literature, song, satire.
- **Teach and test:** explain allusions in attested texts. Criteria: (1) the source alluded to identified, (2) the double meaning explained, (3) why it is funny or pointed stated. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `building-consensus` · C2 · phrasing
- **Teach and test:** consensus Talk scene (≥2 AI participants). Criteria: (1) common ground named, (2) a compromise proposed, (3) agreement checked with each party, (4) the decision recorded. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `explaining-how-a-text-works` · C2 · phrasing
- **Content:** slant, register, irony in Kreyòl texts.
- **Teach and test:** text analysis. Criteria: (1) register identified, (2) slant named with evidence, (3) irony or understatement pointed out with the form quoted as a label, (4) intended reader stated. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `fine-modification` · C2 · phrasing
- **Content:** precise hedging and qualification.
- **Teach and test:** rewrite a claim at three given strengths. Criteria: (1) each rewrite matches its target strength, (2) hedges from `hedging-and-nuance` used precisely, (3) no change of meaning beyond strength. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `genre-conventions` · C2 · phrasing
- **Content:** reports, reviews, sermons, speeches in Kreyòl.
- **Teach and test:** genre writing task (report, review, sermon outline or speech). Criteria: (1) genre opening and closing, (2) genre structure, (3) register fits the genre, (4) official spelling. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `managing-online-friction` · C2 · phrasing
- **Content:** de-escalation in heated threads (politics, diaspora vs home).
- **Teach and test:** reply in a simulated heated thread. Criteria: (1) acknowledges the other view, (2) de-escalates (no insult, no *pwen*), (3) restates own point, (4) proposes moving on or offline. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `self-repair-and-restructuring` · C2 · phrasing
- **Content:** smooth restructuring mid-utterance.
- **Teach and test:** spontaneous speech in a Talk scene. Criteria: (1) at least one self-correction that restarts cleanly, (2) the restructured sentence is grammatical, (3) no switch to French or English to escape. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `social-meaning-of-variation` · C2 · register
- **Content:** front rounded vowels and French insertions signal education and class; regional forms and diaspora English carry identity [I].
- **Teach and test:** scenario judgement items; mastery 85%.

#### `institutional-and-diplomatic-register` · C2 · register
- **Content:** institutional Kreyòl, still being built; much official writing remains French [I].
- **Teach and test:** formal statement writing. Criteria: (1) institutional formulas, (2) neutral impersonal phrasing (`patient-subjects`, impersonal *yo*), (3) no partisan wording, (4) official spelling. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

#### `cross-cultural-mediation` · C2 · register
- **Content:** mediating between Haiti, the diaspora and outsiders.
- **Teach and test:** mediation Talk scene (diaspora visitor, Haitian relative, outsider). Criteria: (1) each side relayed accurately, (2) one cultural assumption explained, (3) register adapted to each party, (4) no side taken. **Mastery:** Each criterion is scored 0–4 by the SceneJudge; pass = every criterion ≥3 on two tasks on different days (lesson path or Talk/Text scene; the feed can add recognition only) (resolver, 9 Dec 2026).

---

## §3 Pronunciation, tone and phoneme notes

**Inventory (Port-au-Prince, the taught variety)** [I, V15, unless tagged; phonetic symbols are
my rendering].
- **Oral vowels:** seven, *i e è a ò o ou* = [i e ɛ a ɔ o u]; open and closed mid vowels are
  separate phonemes and separate letters (`oral-vowels-ht`).
- **Nasal vowels:** *an* [ã], *en* [ɛ̃], *on* [õ]; the rare *oun* [ũ] [V, secondary: Wikipedia
  "Haitian Creole"]; other marginal high nasal vowels and nasalised
  vowels next to nasal consonants (verify); APiCS codes nasal vowels "present in a limited
  way" [V-doc `ht.md`] (`nasal-vowels-ht`, `nasal-assimilation`).
- **Consonants:** *p b t d k g f v s z ch* [ʃ] *j* [ʒ] *m n ng* [ŋ] *l r* [ɣ~ʁ, approximant]
  *w y*, and *h* in a few words (regional and loans) (verify); the glide + vowel digraph *ui*
  [ɥi], extremely rare (perhaps only "eight"), elsewhere replaced by *wi* [V, secondary:
  Wikipedia "Haitian Creole", Orthography, 9 Dec 2026]. The official alphabet has 32 symbols
  [same source]. No front rounded vowels
  (`no-front-rounded-vowels`). *r* is written *w* before rounded vowels (`r-w-y-glides`).
- **Prosody:** **no tone**; no contrastive vowel length; stress on the final syllable of the
  word or phrase (`final-stress-and-rhythm`).
- **Regional:** the northern variety differs mostly in pronouns, possessives and lexicon; some
  vowel and *r* differences (verify). Shown and accepted, never scored as errors.

**Hard contrasts per native language** [I]:

| Native | Hard for them | Concept ids |
|---|---|---|
| en | *e/è* and *o/ò* as pure vowels (no diphthongs); nasal vowels without a following [n]; *r* not retroflex; final stress | `oral-vowels-ht`, `nasal-vowels-ht`, `r-w-y-glides`, `final-stress-and-rhythm` |
| es | the open/closed mid vowels; nasal vowels; *ch* [ʃ], *j* [ʒ], *z*; no tapped *r* | `oral-vowels-ht`, `nasal-vowels-ht`, `r-w-y-glides` |
| zh-Hans | voiced stops *b d g*; *è/e*; nasal vowels vs vowel + [n]; no tones on syllables | `oral-vowels-ht`, `nasal-vowels-ht`, `final-stress-and-rhythm` |
| hi | *z* and *j* [ʒ]; *e/è* and *o/ò*; positive transfer on nasal vowels | `oral-vowels-ht` |
| pt-BR | nasal vowels are monophthongs, not nasal diphthongs; no palatalised *t, d* before *i*; no strong guttural *r* | `nasal-vowels-ht`, `r-w-y-glides` |
| fr | front rounded vowels (Frenchified, socially marked); heavy uvular *r*; *en* is [ɛ̃] (French *in*), not French *en* [ɑ̃]; spelling habits | `no-front-rounded-vowels`, `official-1979-spelling`, `nasal-vowels-ht` |

**Connected speech** (`short-forms-in-speech`, `connected-speech-reductions`): pronoun short
forms attach to the preceding or following word; *te* + *ap* fuse to *t ap*; *pa* + *ap* to
*p ap*; the determiner fuses with the noun in fast speech; verb short forms (`verb-short-and-long-forms`)
appear before complements [I]. Items use recorded clip slices only.

**Intonation** (`question-intonation`, `focus-and-emphasis-prosody`, `expressive-intonation`,
`prosody-for-precision`): yes/no questions by a final rise when *èske* is absent [I, V15];
focus by pitch prominence alongside clefts and predicate doubling [I]. No question/statement
pair is invented: pairs are cut from recorded clips.

**Script–sound mapping (1979 IPN orthography)** [I; map, ORT79]:

| Letter(s) | Sound | French-style spelling learners meet |
|---|---|---|
| *ch* / *j* | [ʃ] / [ʒ] | *ch* / *j*, *g* |
| *k* | [k] | *c*, *qu* |
| *s* / *z* | [s] / [z] | *c*, *ç*, *ss* / *s* between vowels |
| *ou* | [u] | *ou* |
| *è* / *ò* | [ɛ] / [ɔ] | *ai*, *è* / *o* |
| *an*, *en*, *on* | [ã], [ɛ̃], [õ] | *en*, *in*, *on* |
| *àn*, *èn* | oral vowel + [n] | *anne*, *aine* |
| *w*, *y* | glides | *ou*, *oi*, *i*, *ill* |
| *ui* | [ɥi] (rare; *wi* elsewhere) | *ui* — fr natives must not extend French *u* from it |
| *oun* | nasal [ũ] (rare, mostly African-origin words) | *oun* |
| *ng* | [ŋ] | *ng* |
| *h* | [h] (a few words, regional) | silent French *h* (never written in Kreyòl for it) |

The spelling is near-phonemic, so reading aloud is reliable from A1 and spelling is taught by
sound. Unaccented input (*eske*, FW2 562, against *èske*, 293) is common online [V computed].

**ASR and TTS today** [V-doc `docs/launch-languages.md` §2.3, §4.2]: no commercial caption or
voice vendor covers Kreyòl in the usual set; AWS Transcribe `ht-HT` (batch and streaming) and
Azure LLM Speech (batch) are fallbacks; MMS `hat` ASR and MMS-TTS `hat` are pre-commercial
only (CC BY-NC); Whisper large-v3 scored 48.4% WER / 12.5% CER on 40 CMU utterances. The lasting
route is an own fine-tune on CMU's ~18 hours plus Okiri's corrected captions, and an own TTS
voice from CMU's 148-minute single-speaker set. Kreyòl is **not in FLEURS** and has **0 hours
in Common Voice** [V-doc `launch-languages.md` §2.3]. Consequences: pronunciation feedback is transcript-only until forced
alignment exists; then it can score the seven oral vowels, oral vs nasal vowels, *en* vs *èn*,
front rounded vowels produced by fr natives, and coarse final rise. There is no tone to score.

**What the pronunciation card must show:** the 1979 spelling; vowel quality for *è/e*, *ò/o*;
nasal vowel marking and the *en*/*èn* distinction; the short form where one exists; the
determiner shape the word takes; a native recording (never a French TTS voice); for fr learners,
the French habit to drop; and the northern realisation where it differs (recognition).

---

## §4 Frequency vocabulary plan

**Decision.** Primary v0 source: **FineWeb-2 `hat_Latn`** (Hugging Face, ODC-By 1.0),
filtered as below and spelling-folded. Companion columns: **CMU Haitian Creole text**
(newswire and medical sentences; CMU's permissive licence) and, once licensed and corrected,
**VOA Kreyòl transcripts** (US government work, public domain per `african-creole.md` §3.2
[V-doc]). Long-term primary: **Okiri's own corrected clip-pool captions** (spoken, as the
feed is) once about 20 hours exist (`launch-languages.md` §4.2). Both v0 sources are
licence-clear for a commercial app with attribution; **neither carries share-alike** by name,
but a bundled FineWeb-2 rank table must itself be conveyed under ODC-By (see "Attribution"
below; corrected after review) *(judgement on application; licence texts [V])*.

### Licences checked at the source today (9 December 2026)

| Source | URL read | Licence wording (quoted) |
|---|---|---|
| FineWeb-2 dataset card | https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md | YAML header `license: odc-by`; "The dataset is released under the **Open Data Commons Attribution License (ODC-By) v1.0** [license](https://opendatacommons.org/licenses/by/1-0/). The use of this dataset is also subject to [CommonCrawl's Terms of Use](https://commoncrawl.org/terms-of-use)." [V] |
| ODC-By 1.0 licence text | https://opendatacommons.org/licenses/by/1-0/ | §4.3 "Notice for using output (Contents). Creating and Using a Produced Work does not require the notice in Section 4.2. However, if you Publicly Use a Produced Work, You must include a notice associated with the Produced Work reasonably calculated to make any Person that uses, views, accesses, interacts with, or is otherwise exposed to the Produced Work aware that Content was obtained from the Data[base]…"; no share-alike term in the text [V] |
| Common Crawl Terms of Use | https://commoncrawl.org/terms-of-use | "CC strongly recommends that you obtain the advice of legal counsel before making any use, including commercial use, of the Service and/or the Crawled Content. BY USING THE CRAWLED CONTENT, YOU AGREE TO RESPECT THE COPYRIGHTS AND OTHER APPLICABLE RIGHTS OF THIRD PARTIES IN AND TO THE MATERIAL CONTAINED THEREIN." [V] |
| CMU Haitian Creole data `COPYING` | http://www.speech.cs.cmu.edu/haitian/COPYING (identical to `text/COPYING`) | "Permission is hereby granted, free of charge, to use and distribute this data and its documentation without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of this work … subject to the following conditions: 1. The data must retain the above copyright notice … 2. Any modifications must be clearly marked as such. 3. The author names and institution are retained. 4. Neither the authors nor the institution are used to endorse or promote products … 5. Any commercial, public or published work that uses this data must contain a clearly visible acknowledgment as to the provenance of the data." [V] |
| UD Haitian Creole treebanks (READMEs) | https://raw.githubusercontent.com/UniversalDependencies/UD_Haitian_Creole-Autogramm/master/README.md and `…/UD_Haitian_Creole-Adolphe/master/README.md` | Both "License: CC BY-SA 4.0". Autogramm: 144 sentences, Cap-Haïtien dialect, "Lemmas: manual native". Adolphe: 3,314 sentences, "300,000+ words selected from 1 bible-related source", lemmas "converted with corrections" [V] |

Files confirmed and downloaded today: FineWeb-2 `data/hat_Latn/train/000_00000.parquet`
(296,986,097 bytes) and `data/hat_Latn/test/000_00000.parquet` (2,900,727 bytes) [V, Hugging
Face API listing]; CMU `text/newswire-all.ht` (13,517 lines) and
`text/1600_medical_domain_sentences.ht` (1,619 lines) [V].

**Candidates checked and not chosen:**
- **Leipzig Corpora Collection:** the API's list of 104 corpora has no Haitian corpus, but the
  download server served `hat_community_2017` (3,444,466 bytes; 23,384 sentences, 14,585
  sources, 2,491 of them ht.wikipedia.org) and answers for `hat_wikipedia_2021_10K` [V]. The
  archive carries no licence file and the licence page is behind an anti-bot check, so its
  CC BY 4.0 status is **not verified** today. It is also small and Wikipedia-skewed (*moun*,
  *popilasyon*, *lane* in its top 20) [V computed]. Use only as a cross-check after the licence
  is read.
- **Wikipedia ht** (CC BY-SA; 72,149 articles, many bot stubs [V-doc `launch-languages.md` §4.2]): share-alike and skewed;
  not used for ranking.
- **UD treebanks** (CC BY-SA 4.0): too small (Autogramm) or Bible-derived (Adolphe) to rank
  from; useful as a **test set** for the folding rules below. Okiri's rules are written by hand,
  not trained on them, so no share-alike reaches the rank table *(judgement)*.
- **FrequencyWords / OpenSubtitles, wordfreq:** no Haitian Creole list (OPUS has no
  OpenSubtitles for `ht` [V-doc `launch-languages.md` §4.2]) [I for wordfreq].
- **FLEURS and Common Voice:** none for Kreyòl [V-doc `launch-languages.md` §2.3].
- **CC-100 `ht`** (Common Crawl terms, 9.1 MB [V-doc `launch-languages.md` §4.2]) and **NLLB-mined pairs** (mixed): not needed
  given FineWeb-2.
- **MIT-Haiti materials** (CC BY-NC-SA on video credits [V-doc `african-creole.md` §3.2, itself I/secondary]): NonCommercial; terms checked by hand
  only, never ranked from.
- **Valdman et al. 2007 dictionary:** all rights reserved; used to check lemma forms by hand,
  never to rank [I].

### Counts made today [V computed]

Tokeniser: a lower-casing letter regex keeping accented letters (*à è ò é ê ô*) and one
apostrophe segment (Okiri's own script, no third-party licence). Filter, in order: drop domains
matching Bible or Jehovah's Witnesses sites (5,899 docs); drop `.pdf` URLs; drop documents
where a 15-word French or 14-word English marker set outnumbers a 16-word Kreyòl marker set
(737 French, 2,001 English); **drop hosts beginning `ht.` or `ht-` (138,044 docs, 79.1M
tokens)**. Those subdomains belong to multilingual sites (marketing, travel, gaming, software
blogs) that publish every language at once; they are almost certainly machine-translated and
would teach MT Kreyòl *(judgement; host list V computed, MT status I)*.

| Corpus | Docs / lines | Tokens | Forms | Top 100 | Top 500 | Top 1,000 | Top 2,000 | Top 5,000 | Top 10,000 |
|---|---|---|---|---|---|---|---|---|---|
| FineWeb-2 `hat_Latn` train (filtered) | 77,791 of 224,472 docs | 34,597,942 | 383,426 | 47.0% | 63.9% | 72.0% | 79.5% | 87.4% | 91.6% |
| FineWeb-2 `hat_Latn` test (religious and French filter only) | 2,212 of 2,282 docs | 1,088,084 | 42,759 | 49.7% | 66.9% | 75.3% | 83.2% | 91.2% | 95.1% |
| CMU `newswire-all.ht` | 13,517 lines | 332,862 | 18,547 | 53.6% | 72.0% | 80.1% | 87.0% | 93.9% | — |
| CMU medical sentences | 1,619 lines | 9,960 | 924 | 72.1% | 95.4% | 100% | — | — | — |
| Leipzig `hat_community_2017` (licence unverified) | 23,384 sentences | 271,443 | 18,716 | 60.8% | 75.8% | 82.0% | 87.7% | 93.5% | — |

Largest kept domains: www.voanouvel.com (VOA Kreyòl, 17,803 docs), netalkolemedia.com (2,394),
www.forumhaiti.com (1,033), haitian.participate.nyc.gov (930), kreyolenfo.com (873) [V
computed]. The kept corpus is news-heavy (VOA is 23% of documents), so ranks lean to news
register.

Head of the filtered FineWeb-2 count (forms, unfolded): *nan, yo, pou, a, ki, yon, ak, la, li,
sa, te, se, an, pa, ou, nou, sou, gen, ap, fè, de, moun, l, ka, tout, mwen, ke, epi, di, pi, e,
men, peyi, w, si, lè, m, menm, tou, lòt*. English leakage remains (*the* in the top 60): a
second-pass language filter per paragraph is needed before shipping. Marker ranks used in §2:
*te* 11, *ap* 19, *ta* 46, *pral* 48, *konn* 152, *fin* 213, *va* 521, *sot* 517, *fèk* 1,745;
*èske* 293 vs *eske* 562 [V computed].

### Lemmatiser, segmenter and normalisation

- **No released Kreyòl lemmatiser that fits** [I]; the UD treebanks give manual lemmas for
  evaluation only (above). Kreyòl has no inflection, so lemmatisation is **spelling folding
  plus short-form folding**, written as Okiri's own code (no third-party licence):
  1. NFC-normalise and lower-case; keep *è ò à* (they are spelling, not aids);
  2. fold pronoun short forms to full forms (*m*→*mwen*, *w*→*ou*, *l*→*li*, *n*→*nou*,
     *y*→*yo*) and marker variants (*t*→*te*, *ape*/*pe*→*ap*, *prale*/*apral*/*pra*→*pral*,
     *av*/*a*/*ava* (future)→*va*) — ambiguous single letters (*a*, *n*, *l*) folded
     only by a context rule, otherwise counted separately;
  3. fold verb short/long pairs (`verb-short-and-long-forms`) to the long form, **including
     *ka*/*kab*/*kapab*→*kapab*** (one direction only; rule 2 no longer folds them). **Exception:**
     *konn* in marker position (directly before a verb) is the habitual marker of
     `habitual-konn` and is counted as its own lemma `konn(HAB)`, never folded into the verb
     *konnen*; the same context rule as for *a*, *n*, *l* decides (resolver, 9 Dec 2026);
  4. count determiner shapes (*la, a, an, lan, nan*) as one lemma `DET`, separately from
     preposition *nan* and future *a* where context decides (rule-based, reviewed);
  5. fold common non-standard spellings to the 1979 form (*eske*→*èske*, French-style *ou*/*w*
     and *qu*/*k* variants) from a variant table seeded from FW2 pairs and reviewed by the two AI
     reviewers (no native review);
  6. tag French and English tokens `fr`/`en` but keep them; tag northern forms `nord` and map
     them to the central lemma;
  7. drop numbers, URLs and capitalised mid-sentence names not in the lemma table.
- **Exclusions from ranking:** Bible and JW text; the `ht.` MT subdomains; NLLB-mined pairs;
  song lyrics (counted only for culture items, never stored as text).

### Rank bands per level (cumulative lemma targets from the map)

| Level | Cumulative target | Rank band (folded lemmas) | Notes |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | Function words and A1 markers first; then the shared A1 vocabulary ids. Top 1,000 forms already cover 72% of FW2 tokens before folding |
| A2 | ~2,000 | 1,001–2,000 | Includes `agglutinated-article-nouns` |
| B1 | ~3,000 | 2,001–3,000 | Includes `diaspora-and-remittances-vocab`; spoken items (particles) come from clip counts, not FW2 |
| B2 | ~5,000 | 3,001–5,000 | News-heavy FW2 suits this band |
| C1 | ~7,000+ | 5,001–7,000 | Proverb and lyric lexicon from the clip pool and PD sources |
| C2 | ~10,000+ | 7,001–10,000+ | Literary and rural words; FW2 thin and noisy here |

Ranking: FineWeb-2 folded counts weighted with CMU newswire as a second written column; spoken
items (particles, fillers, *bonswa*, *monchè*) are under-counted in web text (FW2 *bonswa*
5,801, *monchè* 9,207) and must be ranked from clip-pool captions once they exist [V computed].
Above B2 the targets are planning numbers.

### Attribution and the share-alike consequence (`vocabulary-frequency-plan.md` §1.2)

- **The principle (one rule for every source).** Counts are facts: the licence of the web
  *texts* does not follow a frequency count (the CC FAQ point on facts, `vocabulary-frequency-plan.md`
  §1.2). What binds a shipped table is the licence of the **database** it is extracted from:
  ODC-By for FineWeb-2, CMU's licence for CMU text, CC BY-SA for a CC BY-SA database such as
  Lexique or the UD treebanks. So Wikipedia ht *text* inside FineWeb-2 does not make the
  FineWeb-2 table CC BY-SA; ranking from a CC BY-SA *database* (the UD treebanks, a Wikipedia
  dump as distributed) would *(judgement on application; resolver, 9 Dec 2026)*.
- **A bundled rank table is probably a Derivative Database, not only a Produced Work.** ODC-By
  1.0 (re-read today) defines a Derivative Database as "a database based upon the Database …
  This includes … Extracting or Re-utilising the whole or a Substantial part of the Contents in
  a new Database", and a Produced Work as "a work (such as an image, audiovisual material,
  text, or sounds) resulting from using … the Contents (via a search or other query)" [V]. A
  form/lemma → count/rank table extracted from the corpus fits the first more closely.
  Publicly conveying it brings in §4.2 ("a. Do so only under the terms of this License; b.
  Include a copy of this License or its Uniform Resource Identifier (URI) …") and §4.4 ("You may
  not impose any further restrictions on the exercise of the rights granted") [V]. ODC-By has
  no share-alike clause by name, but the effect on that one file is the same as case B for
  Lexique.
- **What Okiri must do (case B, a table in the app).** Ship **that file, and only that file,
  under ODC-By 1.0**: the licence URI in the file header and in About → Credits, the notice
  "Contains information from FineWeb-2, made available under the ODC Attribution License", no
  DRM or EULA restriction on that file, and preferably the same file published openly. Lessons,
  glosses, code and user data stay outside it, as with Lexique. **What it needs:** no
  share-alike beyond the table file itself, which must be conveyed under ODC-By. Server-only
  use (case A) needs no notice, though credit is good practice.
- **CMU conditions if CMU counts contribute:** condition 1 (retain CMU's copyright notice, the
  list of conditions and the disclaimer, in the file and in Credits), condition 2 (mark the
  derived counts as modified), condition 3 (keep the author names and institution) and condition
  5 (a "clearly visible acknowledgment as to the provenance of the data": Carnegie Mellon
  University, Language Technologies Institute) [V, `COPYING` read by the author and by reviewer
  B on 9 Dec 2026].
- **Filter side effect.** The `ht.` host rule also drops **ht.wikipedia.org** (19 documents in
  the test split, per reviewer B's count [V computed by B]). That is acceptable (Wikipedia is
  low-weight and stub-heavy) but it is not covered by the machine-translation rationale; it is
  stated here so nobody reads the rule as a claim that Wikipedia is MT *(judgement)*.
- **Contents stay the authors'.** ODC-By does not license the web texts; Common Crawl asks
  users to respect third-party copyright and to take legal advice before commercial use. Okiri
  ships **counts only**, never FineWeb-2 sentences, and never uses them as lesson examples
  *(judgement)*.
- **For the lawyer** (to add to `vocabulary-frequency-plan.md` §1.5, a file outside this
  session's scope): is a bundled FineWeb-2 rank table a Produced Work or a Derivative Database
  under ODC-By 1.0; Common Crawl's advice on commercial use; whether the notices above suffice.
- **Keep glosses separate**, keyed by lemma, as for French.

**Verdict:** a licence-clear primary source exists (FineWeb-2, ODC-By, 34.6M tokens after
filtering), with CMU text as a permissive companion. It is written, news-heavy web text, and
62% of the raw `hat_Latn` documents had to be dropped as probable machine translation. What
would make the list strong rather than merely clear: the clip pool's corrected captions
(Okiri's own) and corrected VOA Kreyòl transcripts (public domain).

---

## §5 Open questions and owner decisions

1. **Forms in the fourteen added concepts are [I]**: *wi/non* answer conventions and tags,
   *pa* + pronoun, *nenpòt*/*kichòy*, *fò/fòk*/*bezwen*/*oblije*/*gen pou*, compound locatives
   and the zero-preposition goals, *depi*/*pandan* and the "it makes" frame, the verb
   short/long list, the agglutinated-noun set, *kite* and *se pou*, *youn … lòt*, the reference
   rules, and the older-spelling inventory. Their FineWeb-2 ranks are [V computed], their
   grammar is not. No content on them until a reviewer pass checks them against V15 and VD07.
2. **No Kreyòl speaker is available**, and none is promised. The map's (verify) items stay
   open: the determiner rule table (call 2; corrected after review from a secondary source,
   V15 check still open), the bare-verb rule (3), accepted regional forms
   (4), *tèt*/*kò* distribution (5), AKA adoption (7), the greeting time switch and the
   "Haitian dollar" (11). The AI reviewers can only check them against written sources.
3. **FE-21 exemption** for the two recognition-only grammar concepts,
   `literary-and-older-forms-recognition-ht` and (after review) `sentence-final-particles`; the
   other ten recognition-only ids are listed in §1. `docs/curriculum/README.md` does not list ht among the
   recognition-only concepts and still gives 183 in its totals table; that file is outside this
   task's scope and needs updating by its owner.
4. **Re-level of `sentence-final-particles` (C1 → B1)**: the owner should confirm; after review
   it is flagged recognition only at B1.
5. **Machine-translated web text**: the `ht.` host rule removes 62% of FineWeb-2 documents.
   Whether to also remove other suspected MT domains (and how to detect them) is a judgement the
   reviewers should test on a sample.
6. **Leipzig licence**: read the CC BY 4.0 terms at the source (the page is behind an anti-bot
   check) before using `hat_community_2017` even as a cross-check.
7. **Legal check**: Produced Work or Derivative Database (the resolver assumes the latter and
   plans to ship the table file under ODC-By); Common Crawl's advice on commercial use; whether
   the ODC-By and CMU notices suffice (add to `vocabulary-frequency-plan.md` §1.5).
8. **Spelling and short-form folding table** is the biggest frequency risk; AI-reviewed only.
9. **Heritage learner path** (map call 9) and accent leniency at A1 (call 6) remain owner
   decisions; `typing-kreyol-accents` assumes call 6 as proposed.
10. **Particles, fillers and idioms** need inventories from corrected captions; none is invented.
11. **Items before the clip pool exists (after review).** `bare-verb-reading`,
    `question-intonation`, `object-pronoun-position` and `short-forms-in-speech` asked for clip
    items; they now fall back to CMU speech and transcripts and VOA Kreyòl audio and
    transcripts. Until those are cut and aligned (and until pool captions reach about 20 hours),
    these four, and the listening items of the A1 sound concepts, cannot be tested from real
    audio. The owner should also say whether reviewed, pipeline-written lesson items are allowed
    (the can-do.md §3 no-invented-sentences rule governs the maps; its reach into lesson content
    is a policy question).
12. **New forms added in review, all to check against V15/VD07:** *ava*, *sila*, *gen tan*,
    inchoative *vin*, *toujou* "still", *detanzantan*, *kèk fwa*, the *gen* elapsed-time frame,
    *bon* as a clause-initial marker.
13. **A1 chunk decision** (clause-final *ye* and pointing *sa* taught as chunks at A1, analysed
    at A2) and the A1 scope of `determiner-allomorphs` (recognise five shapes, produce *la*/*a*)
    are resolver judgements for the owner to confirm.

---

## §6 Sources

Read today (9 December 2026):
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md [V]
- FineWeb-2 `hat_Latn` listings and parquet files: https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2/tree/main/data/hat_Latn/train and `/test` [V; downloaded and counted]
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/ [V]
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use [V]
- CMU LTI Haitian Creole data page and licence: http://www.speech.cs.cmu.edu/haitian/ and http://www.speech.cs.cmu.edu/haitian/COPYING [V]
- CMU text files: http://www.speech.cs.cmu.edu/haitian/text/newswire-all.ht, http://www.speech.cs.cmu.edu/haitian/text/1600_medical_domain_sentences.ht [V; counted]
- Leipzig Corpora Collection API corpus list: https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora [V; no Haitian corpus listed]
- Leipzig download: https://downloads.wortschatz-leipzig.de/corpora/hat_community_2017.tar.gz [V; counted; licence not verified]
- UD treebank READMEs: https://raw.githubusercontent.com/UniversalDependencies/UD_Haitian_Creole-Autogramm/master/README.md and https://raw.githubusercontent.com/UniversalDependencies/UD_Haitian_Creole-Adolphe/master/README.md [V]
- GitHub repository search, UniversalDependencies organisation, "UD_Haitian" [V; two repositories]

Okiri documents used [V-doc]:
- `docs/curriculum/ht.md` (the map, revised today)
- `docs/curriculum/can-do.md`; `docs/curriculum/README.md`; `docs/curriculum/notes/README.md`
- `docs/launch-languages.md` §2.3, §4.2
- `docs/content-sources/by-language/african-creole.md` §3
- `docs/vocabulary-frequency-plan.md` §1

Cited through the map, not read today [I]: Valdman 2015 (V15); Valdman et al. 2007 dictionary
(VD07); *Ann pale kreyòl* (APK); Lefebvre 1998 (L98); DeGraff (articles; MIT–Haiti Initiative);
Spears & Joseph 2010; Fattier, APiCS 49; FSI *Haitian Creole Basic Course*; the 1987
Constitution; the 1979 IPN orthography; the Akademi Kreyòl Ayisyen.
