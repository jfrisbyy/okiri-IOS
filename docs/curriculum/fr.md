# French (fr): concept map, A1 to C2

**Status:** gate copy of the French map, 9 December 2026 (stage 1, map completeness, under
`docs/languages/STANDARD.md` §2.1). Documents only; nothing here changes code. Unlike every
other map in this folder, this one is **generated**, not written: the French map already exists
as `ios/Okiri/Models/ConceptTaxonomy.swift` (234 concepts) plus its narrative,
`docs/curriculum-map.md` (decisions D1–D13). Every id, name, category, level and prerequisite in
the implementation list below was copied from the Swift file by a script that parses it, and
the descriptions are the Swift strings (two of them with "recognition only" appended, per the
`ln.md` §12 convention, for the two ids in `ConceptTaxonomy.recognitionOnlyIds`). **The Swift
file owns those fields.** If this file and the Swift file ever disagree, the Swift file is
right and this file is regenerated (acceptance check C1-fr). What this file adds is the can-do
ids per concept, the completeness checklist and the sections of `can-do.md` §3.

**Variety.**
- **Taught (produced and graded):** standard European French, the variety of the feed at every
  level (owner decision D12, `curriculum-map.md` §4) [V-doc curriculum-map.md].
- **Accepted:** the grader's accepted forms are those of standard European French. Other
  varieties (Belgian, Swiss, Québécois, African French) are taught from text for their
  vocabulary (`french-varieties`, C1) and heard only through lesson audio for accent
  recognition (`regional-accents`, C2); D12 keeps their audio out of the feed until the owner
  changes it [V-doc curriculum-map.md §5, M19].

**Native languages served:** en, es, zh-Hans, hi, pt-BR (the six launch native languages minus
French itself). The Swift header describes the map as "what an English speaker has to master";
the contrast notes below extend it to the other four.

**Reference descriptions used.**
- **CEFR Companion Volume** (Council of Europe, 2020), through the shared can-do layer
  (`can-do.md` §1, paraphrases, not quotations) [V-doc can-do.md, curriculum-map.md §11]. The
  2020 text was not re-read today.
- **Beacco et al., *Niveau A1/A2/B1/B2 pour le français*** (Didier, 2004–2011): existence partly
  verified in an earlier session; **contents not consulted** (D13). No placement here rests on
  them [V-doc curriculum-map.md §11].
- **Placement evidence** is that of `curriculum-map.md` §5: counts from `FoundationContent.json`
  and the CEFR scales, plus general knowledge of French-as-a-foreign-language syllabi marked
  *(judgement)* there [V-doc curriculum-map.md].
- **Readiness brief:** none exists for French (`docs/languages/fr.md` is absent today); French
  is the shipped language and its wiring is in `TargetLanguageConfig.swift` [V-doc repository
  listing, 9 December 2026].

**Evidence tags** (STANDARD ground rules): **[V]** verified today against a named source with
its URL; **[V-doc]** taken from a named Okiri document; **[V-att]** attested in a named corpus;
**[I]** my knowledge, unverified. Nothing in this file is tagged [V]: no external source was
read for it today. Claims about French itself (sounds, contrasts) are [I] unless a document is
named. *(judgement)* marks a decision that is mine.

---

## Summary across levels

Concepts per level and category, as counted by `validate.py` from the implementation list
(identical to the Swift taxonomy). Pronunciation is excluded from level-up (D8).

| | A1 | A2 | B1 | B2 | C1 | C2 | Total |
|---|---|---|---|---|---|---|---|
| Grammar | 21 | 20 | 25 | 22 | 11 | 3 | 102 |
| Vocabulary | 15 | 9 | 7 | 7 | 6 | 2 | 46 |
| Pronunciation | 9 | 3 | 2 | 2 | 1 | 2 | 19 |
| Phrasing | 5 | 5 | 11 | 12 | 9 | 7 | 49 |
| Register | 2 | 3 | 2 | 2 | 6 | 3 | 18 |
| **All concepts** | 52 | 40 | 47 | 45 | 33 | 17 | 234 |
| **Counted for level-up** (excluding pronunciation, D8) | 43 | 37 | 45 | 43 | 32 | 15 | 215 |

| | A1 | A2 | B1 | B2 | C1 | C2 |
|---|---|---|---|---|---|---|
| **In one line** | Gets through simple, predictable exchanges when the other person slows down and helps | Handles routine daily tasks; talks about the past and about plans in simple sentences | Independent: travel, work, opinions and stories on familiar topics | Talks with fluent speakers on most topics without strain; follows and builds an argument | Practical fluency: implicit meaning, register, slang, and long complex texts | Understands virtually everything with ease; conveys fine shades of meaning; mediates between texts, people and cultures |
| **Receptive vocabulary target, cumulative lemmas** (D5) | ~1,000 | ~2,000 | ~3,000 | ~5,000 | ~8,000+ | ~12,000+ |
| **Feed media** (standard European French only, D12) | Learner-directed, very slow, with visuals, French and English subtitles | Slow and clear, images help, French subtitles | Standard speech at moderate speed on familiar topics | Normal speed: news, most films | Fast, overlapping, familiar speech and slang | Anything in the standard variety |

The two tables above are from `curriculum-map.md` §1 [V-doc]; the counts were recomputed from
the Swift file today and agree with it (234 concepts; grammar 102, vocabulary 46, pronunciation
19, phrasing 49, register 18).

---

## Level by level

Each level points to `can-do.md` §1 for its can-do statements. No setting adaptation is needed:
the CEFR examples already fit a French-speaking setting. The placement notes summarise
`curriculum-map.md` §5–§7 [V-doc]; flags M1–M19 are that document's.

### A1: Breakthrough

**Can do:** `cando.a1.*` in `can-do.md` §1.

- Grammar (21): `definite-articles`, `indefinite-articles`, `noun-gender`, `subject-pronouns`, `present-er-verbs`, `present-irregular`, `basic-prepositions`, `plurals`, `negation`, `questions`, `possessive-adjectives`, `c-est-il-y-a`, `avoir-expressions`, `adjective-agreement`, `partitive-articles`, `near-future`, `modal-verbs`, `on-pronoun`, `stressed-pronouns`, `contractions-au-du`, `countries-prepositions`.
- Vocabulary (15): `everyday-vocab`, `numbers-time`, `family-vocab`, `food-drink-vocab`, `home-vocab`, `colors-vocab`, `body-vocab`, `clothing-vocab`, `weather-vocab`, `places-town-vocab`, `directions-vocab`, `jobs-vocab`, `days-months-seasons`, `common-adjectives`, `common-verbs`.
- Pronunciation (9): `guttural-r`, `nasal-vowels`, `silent-final-consonants`, `accent-marks`, `elision`, `liaison`, `alphabet-and-spelling-aloud`, `sound-spelling-patterns`, `question-intonation`.
- Phrasing (5): `everyday-transactions`, `introducing-yourself`, `likes-and-dislikes`, `simple-online-posts`, `relaying-simple-information`.
- Register (2): `greetings-politeness`, `tu-vs-vous`.

**Placement.** 52 concepts, the largest band. Ten concepts moved here from A2 under D2
(M1–M7, M14–M16: `contractions-au-du`, `partitive-articles`, `countries-prepositions`,
`near-future`, `adjective-agreement`, `everyday-transactions`, `liaison`, `modal-verbs`,
`stressed-pronouns`, `on-pronoun`), because A1 content already used those forms in dozens of
strings; `question-intonation` was split off B1 `intonation` (M8) [V-doc curriculum-map.md §5].
Nine of the concepts are pronunciation, outside level-up (D8). `imperative`,
`reflexive-verbs` and `demonstrative-adjectives` were considered for A1 and kept at A2.

### A2: Waystage

**Can do:** `cando.a2.*` in `can-do.md` §1.

- Grammar (20): `adjective-placement`, `reflexive-verbs`, `passe-compose-avoir`, `passe-compose-etre`, `prepositions-place-time`, `present-ir-re-verbs`, `imperative`, `il-faut-necessity`, `futur-simple`, `venir-de-recent-past`, `etre-en-train-de`, `de-after-negation`, `quantity-expressions`, `demonstrative-adjectives`, `comparatives-superlatives`, `adverb-formation`, `depuis-pendant-il-y-a`, `imparfait`, `object-pronouns`, `relative-qui-que`.
- Vocabulary (9): `shopping-money-vocab`, `travel-transport-vocab`, `health-vocab`, `daily-routine-vocab`, `leisure-sports-vocab`, `describing-people`, `feelings-vocab`, `savoir-vs-connaitre`, `nature-and-animals-vocab`.
- Pronunciation (3): `e-muet`, `vowel-contrasts`, `rhythm-and-stress`.
- Phrasing (5): `everyday-connectors`, `invitations-and-arrangements`, `online-transactions`, `relaying-the-main-point`, `group-task-language`.
- Register (3): `polite-requests`, `informal-messages`, `dropped-ne-in-speech`.

**Placement.** `imparfait`, `object-pronouns`, `relative-qui-que` and `savoir-vs-connaitre`
moved here from B1 (M9–M11); `dropped-ne-in-speech` was split off B1
`spoken-vs-written-french` (M12) [V-doc curriculum-map.md §5]. The imparfait of description is
A2 *(judgement in curriculum-map.md)*; the narration contrast `imparfait-vs-pc` stays B1.

### B1: Threshold

**Can do:** `cando.b1.*` in `can-do.md` §1.

- Grammar (25): `imparfait-vs-pc`, `subjunctive-intro`, `en-y-pronouns`, `pronoun-order`, `imperative-with-pronouns`, `possessive-pronouns`, `demonstrative-pronouns`, `reversed-verbs-manquer-plaire`, `relative-dont-ou`, `interrogative-pronouns`, `plus-que-parfait`, `past-participle-agreement`, `conditionnel-present`, `si-clauses-present`, `si-clauses-imperfect`, `future-after-quand`, `subjunctive-after-emotion`, `gerund-en-participle`, `infinitive-complements`, `pronominal-verbs-uses`, `impersonal-expressions`, `negation-beyond-pas`, `irregular-comparatives`, `written-homophones`, `reported-speech-present`.
- Vocabulary (7): `work-and-study-vocab`, `technology-internet-vocab`, `false-friends`, `leaving-verbs`, `bringing-taking-verbs`, `housing-vocab`, `everyday-admin-vocab`.
- Pronunciation (2): `liaison-rules`, `intonation`.
- Phrasing (11): `spoken-fillers`, `idioms`, `sequencing-a-story`, `expressing-opinion`, `cause-and-consequence`, `complaints-and-problems`, `hopes-plans-ambitions`, `online-comments-and-replies`, `summarising-a-short-text`, `checking-understanding`, `informal-go-between`.
- Register (2): `formal-register`, `spoken-vs-written-french`.

**Placement.** Four concepts left for A2 (M9–M11). `everyday-admin-vocab` takes the everyday
slice of C1 `administrative-french` (M13). B1 is where the subjunctive starts (necessity, then
emotion) and where the clitic pronoun system is completed (`en-y-pronouns`, `pronoun-order`)
[V-doc curriculum-map.md §7].

### B2: Vantage

**Can do:** `cando.b2.*` in `can-do.md` §1.

- Grammar (22): `subjunctive-after-conjunctions`, `subjunctive-past`, `subjunctive-vs-indicative`, `conditionnel-passe`, `si-clauses-past`, `reported-speech`, `reported-questions`, `passive-voice`, `passive-alternatives`, `causative-faire`, `relative-lequel`, `futur-anterieur`, `participle-agreement-pronominal`, `infinitive-clauses`, `adjective-position-meaning`, `indefinite-pronouns`, `prepositions-nuance`, `stylistic-inversion`, `passe-simple`, `conditional-of-report`, `hypothesis-beyond-si`, `present-participle`.
- Vocabulary (7): `news-and-media-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `word-building`, `nominalisation`.
- Pronunciation (2): `spoken-reductions`, `linking-and-enchainement`.
- Phrasing (12): `verb-noun-collocations`, `argument-connectors`, `structuring-an-argument`, `hedging-and-nuance`, `polite-disagreement`, `cleft-and-dislocation`, `reformulating`, `fixed-prepositional-phrases`, `concession-and-opposition`, `online-collaboration`, `relaying-detailed-arguments`, `facilitating-a-discussion`.
- Register (2): `soutenu-courant-familier`, `professional-writing-register`.

**Placement.** `passe-simple` (recognition only) and `conditional-of-report` moved here from C1
(M17, M18), because B2 reading includes contemporary literary prose and B2 listening most TV
news [V-doc curriculum-map.md §5]. `cleft-and-dislocation` is a grammar topic filed as
phrasing in the taxonomy; it realises the information-structure domain.

### C1: Effective operational proficiency (Okiri's "fluent")

**Can do:** `cando.c1.*` in `can-do.md` §1.

- Grammar (11): `literary-tenses`, `subjunctive-in-relative-clauses`, `subjunctive-after-superlative`, `sequence-of-tenses`, `ne-expletif`, `soutenu-negation`, `participle-agreement-edge-cases`, `perception-and-causative-verbs`, `aspectual-periphrases`, `impersonal-soutenu`, `absolute-participial-clauses`.
- Vocabulary (6): `academic-lexicon`, `administrative-french`, `proverbs-and-references`, `anglicisms-and-neologisms`, `french-varieties`, `synonym-precision`.
- Pronunciation (1): `expressive-intonation`.
- Phrasing (9): `idiomatic-fluency`, `irony-and-understatement`, `written-cohesion`, `debate-and-persuasion`, `storytelling-and-anecdote`, `wordplay-and-humour`, `synthesis-of-sources`, `steering-a-discussion`, `explaining-cultural-references`.
- Register (6): `register-switching`, `argot-and-familiar-speech`, `verlan-and-youth-language`, `strong-language-awareness`, `literary-and-journalistic-register`, `online-tone-and-register`.

**Placement.** `passe-simple` and `conditional-of-report` left for B2, `regional-accents` for
C2 (M19). `administrative-french` keeps its C1 core; its everyday slice is B1
`everyday-admin-vocab` (M13) [V-doc curriculum-map.md §5]. `literary-tenses` is recognition
only (`ConceptTaxonomy.recognitionOnlyIds`).

### C2: Mastery

**Can do:** `cando.c2.*` in `can-do.md` §1.

- Grammar (3): `written-narrative-tenses`, `literary-concession-and-hypothesis`, `nominal-style`.
- Vocabulary (2): `connotation-and-nuance`, `rare-and-literary-lexicon`.
- Pronunciation (2): `regional-accents`, `prosody-for-precision`.
- Phrasing (7): `fine-modification`, `genre-conventions`, `self-repair-and-restructuring`, `allusion-and-wordplay`, `explaining-how-a-text-works`, `building-consensus`, `managing-online-friction`.
- Register (3): `social-meaning-of-variation`, `institutional-and-diplomatic-register`, `cross-cultural-mediation`.

**Placement.** 16 of the 17 are new under D1; `regional-accents` moved here from C1 (M19). The
C2 descriptors describe range, precision, ease and control more than new grammar, so most C2
concepts are phrasing and register; the choice is a judgement from the descriptors, to check
against a C2 référentiel or the DALF C2 specification (D13) [V-doc curriculum-map.md §7].

---

## Vocabulary targets per level

| Level | Cumulative receptive lemmas (D5) | Measured X-Lex, of the top 5,000 (Milton & Alexiou 2009) | Main domains |
|---|---|---|---|
| A1 | ~1,000 | ~1,160 | Personal identification, family, home, food, numbers, time, weather, clothes, body, town, directions, jobs, colours |
| A2 | ~2,000 | ~1,650 | Routine, shopping and money, travel and transport, health, free time, describing people, feelings, nature and animals |
| B1 | ~3,000 | ~2,420 | Work and study, technology, housing, everyday admin, opinions on films and books, current events basics |
| B2 | ~5,000 | ~2,630 | News and media, society and politics, economy, science and environment, arts and culture, own field |
| C1 | ~8,000+ | ~3,210 | Academic and formal, administrative, proverbs and references, argot, other varieties' vocabulary |
| C2 | ~12,000+ | ~3,525 | Rare and literary vocabulary, connotation, institutional and diplomatic language, allusion |

All figures from `curriculum-map.md` §1, §7 and §9 [V-doc]. The targets are planning numbers
accepted by the owner (D5; the C2 figure is a proposal), not research findings; the X-Lex
figures are floors because the test stops at 5,000 lemmas. Vocabulary growth beyond the
thematic concepts comes from the frequency list, most frequent first (D4,
`docs/vocabulary-frequency-plan.md`; the gate file is `docs/curriculum/frequency/fr.md`).

---

## Pronunciation inventory notes (for the pronunciation card)

A short summary; the full notes are `docs/curriculum/phonology/fr.md`. All claims [I] unless a
document is named.

- **Vowels.** A large oral vowel system with front rounded vowels (the vowel of *tu* against
  that of *tout*), mid-vowel pairs whose contrast is weak in many speakers, nasal vowels (three
  or four depending on the speaker; the fourth is merging in Parisian-based speech), and a
  deletable schwa. Concepts: `nasal-vowels` (A1), `vowel-contrasts` (A2), `e-muet` (A2) [I].
- **Consonants.** The uvular r (`guttural-r`, A1); voiceless stops without aspiration; many
  final consonants written but silent (`silent-final-consonants`) [I].
- **Spelling.** Accents and the cedilla (`accent-marks`), letter groups and the silent
  third-person plural ending (`sound-spelling-patterns`), spelling aloud
  (`alphabet-and-spelling-aloud`), homophones that differ only in writing
  (`written-homophones`, filed as grammar) [V-doc ConceptTaxonomy.swift descriptions].
- **Prosody.** No lexical word stress; prominence falls on the last full syllable of a
  rhythmic group (`rhythm-and-stress`, A2); rising yes/no intonation (`question-intonation`,
  A1), attitudinal intonation (`intonation`, B1), expressive and precise prosody at C1–C2 [I].
- **Connected speech.** Elision (A1), liaison (compulsory at A1, the full rules at B1),
  enchaînement and reductions (B2) [V-doc curriculum-map.md §5, §7].
- **Scoring.** Pronunciation is outside level-up until phoneme scoring exists (D8); transcript
  matching cannot judge the uvular r or nasal vowel quality, but can catch a wrong word
  produced by a missed vowel contrast [I].

---

## Contrast notes per native language

Notes on existing concepts, not new concepts. All [I] (my knowledge of the languages, not
checked against a contrastive grammar today).

### English (en)

- `noun-gender`, `adjective-agreement`, `past-participle-agreement`: English has no grammatical
  gender and no agreement, so gender must be learnt with every noun.
- `partitive-articles`, `definite-articles`: English uses no article for mass and generic nouns
  where French needs one.
- `nasal-vowels`, `vowel-contrasts`, `guttural-r`, `rhythm-and-stress`: English has none of the
  nasal vowels or front rounded vowels, uses an alveolar or retroflex r, and stresses words, so
  learners stress French words inside the phrase.
- `tu-vs-vous`: English has one "you"; the social choice is new.
- `passe-compose-etre`, `imparfait-vs-pc`: English has no auxiliary choice and marks
  past habitual differently.
- `false-friends`: many shared Latin-root words with different meanings.
- `object-pronouns`, `pronoun-order`: object pronouns go before the verb in French.
- `sound-spelling-patterns` (consonants; proposed `consonant-contrasts`, judgement call 4):
  English aspirates /p t k/; French voiceless stops are unaspirated.

### Spanish (es)

- `subject-pronouns`: Spanish drops subject pronouns; French requires them.
- `negation`, `dropped-ne-in-speech`: Spanish negation is one word before the verb; the
  two-part written negation is new.
- `partitive-articles`, `en-y-pronouns`: Spanish has neither a partitive article nor
  equivalents of en and y.
- `nasal-vowels`, `vowel-contrasts`, `e-muet`: Spanish has five oral vowels and no front rounded
  vowels or schwa.
- `passe-compose-avoir`, `passe-compose-etre`: Spanish uses haber for all compound tenses; the
  être auxiliary is new.
- `silent-final-consonants`, `liaison`: Spanish spelling is close to phonemic.
- `false-friends`, `noun-gender`: cognates with different gender or meaning.
- `sound-spelling-patterns` (consonants; proposed `consonant-contrasts`, judgement call 4):
  Spanish has no /v/ (*vous* and *boue* merge as [b]), no /z/ and no /ʒ/ (*je*, *jour*).

### Chinese, Simplified (zh-Hans)

- `noun-gender`, `plurals`, `definite-articles`, `partitive-articles`: Mandarin has no gender,
  no articles and no obligatory plural marking.
- `present-er-verbs`, `passe-compose-avoir`, `imparfait`: Mandarin verbs do not inflect for
  person or tense; aspect is marked by particles, so conjugation and tense are wholly new.
- `adjective-agreement`, `adjective-placement`: modifiers precede the noun in Mandarin.
- `guttural-r`, `nasal-vowels`, `silent-final-consonants`: Mandarin syllables allow few final
  consonants; consonant clusters and the uvular r are new.
- `question-intonation`, `intonation`: Mandarin pitch is lexical tone; French intonation over
  the phrase is new.
- `sound-spelling-patterns`, `alphabet-and-spelling-aloud`: a Latin-script learner via Pinyin
  may carry Pinyin letter values over.
- `sound-spelling-patterns` (consonants; proposed `consonant-contrasts`, judgement call 4):
  Mandarin contrasts aspiration, not voicing, so French unaspirated /p t k/ and voiced /b d g/
  are confused; /v/ often becomes [w].
- `subject-pronouns`, `en-y-pronouns`, `object-pronouns`: Mandarin omits subjects and objects
  recoverable from context; French requires the pronoun.
- `passe-compose-avoir`: Mandarin 了 marks completion, not past tense, so the passé composé is
  over- or under-used by analogy.

### Hindi (hi)

- `noun-gender`, `adjective-agreement`: Hindi has two genders, so the idea is familiar, but
  genders of individual nouns do not carry over.
- `basic-prepositions`: Hindi uses postpositions; French prepositions come before the noun.
- `questions`, `pronoun-order`: Hindi is verb-final (SOV); French SVO order and pre-verbal
  object pronouns differ.
- `tu-vs-vous`: Hindi has a three-way address system, so the T/V idea is familiar but does not
  map one to one.
- `nasal-vowels`: Hindi has nasal vowels, a helpful overlap, but different in quality.
- `guttural-r`, `vowel-contrasts`: the Hindi r is a tap; front rounded vowels are new.
- `definite-articles`, `partitive-articles`: Hindi has no articles.
- `sound-spelling-patterns` (consonants; proposed `consonant-contrasts`, judgement call 4):
  Hindi does not keep /v/ and /w/ apart, so French /v/–/w/ (*vous* against *oui*) is new.
- `likes-and-dislikes`, `reversed-verbs-manquer-plaire`: Hindi expresses liking and missing with
  a dative experiencer (*mujhe … pasand hai*), which helps with *plaire* and *manquer* but leads
  to experiencer-as-object errors with *aimer*.
- `past-participle-agreement`: Hindi perfective participles agree with the object under
  ergative marking, so learners over-apply agreement after *avoir*.

### Portuguese, Brazil (pt-BR)

- `nasal-vowels`: Portuguese has nasal vowels too, but with different qualities and nasal
  diphthongs; learners may substitute their own.
- `subject-pronouns`, `on-pronoun`: Brazilian Portuguese a gente parallels on for we, a helpful
  overlap.
- `partitive-articles`, `en-y-pronouns`: no partitive article and no en/y in Portuguese.
- `vowel-contrasts`: front rounded vowels are new.
- `passe-compose-avoir`, `imparfait-vs-pc`: the Portuguese simple past covers what French says
  with the passé composé; the compound past in Portuguese means something else.
- `tu-vs-vous`: Brazilian você vs o senhor does not map to tu vs vous one to one.
- `false-friends`: many close cognates with shifted meanings.
- `sound-spelling-patterns`, `liaison` (consonants; proposed `consonant-contrasts`, judgement
  call 4): Brazilian Portuguese palatalises /t d/ before /i/ (*petit*, *dire*, a liaison [t]
  before *il*) and vocalises final /l/ (*il*, *sel*).

---

## Judgement calls to verify

1. **The can-do ids per concept are mine** *(judgement)*. The Swift file has no can-do field;
   each concept cites its level's linguistic competence (grammar, vocabulary, phonology) and,
   where the concept serves a skill, that skill. Reviewer B should check the skill mapping.
2. **Swift descriptions contain short French phrases** (for example in
   `reversed-verbs-manquer-plaire`, `conditional-of-report`, `subjunctive-in-relative-clauses`).
   They are copied from the Swift file, not invented here; whether the Swift strings should be
   trimmed to labels under the STANDARD ground rules is an owner question (the Swift file is
   not edited by this task).
3. **No universal domain is missing or late.** Every §3.3 domain has a French concept at or
   below its latest level; only `g-case-system` is `n/a` (no case on nouns). All 103 shared ids
   are present.
4. **Proposed new Swift concepts and one re-level, for the owner** (not added: ids, levels and
   prerequisites are owned by the Swift file; after any change this file is regenerated, C1-fr)
   [`reviews/fr.md` B1–B3]:
   - `h-aspire` (pronunciation, **A1**, prerequisites `elision`, `liaison`): the h that blocks
     elision and liaison. It must come with the A1 concepts it blocks, not at A2/B1 as first
     proposed. Until then an explicit h aspiré item sits in the Teach and prove of `elision`
     and `liaison` (notes), with the word list in phonology §Sound and spelling [I].
   - `consonant-contrasts` (pronunciation, A1–A2): /b/–/v/, /s/–/z/, /ʃ/–/ʒ/, unaspirated
     /p t k/ against /b d g/, /v/–/w/, the well-known difficulties of es, zh-Hans, hi, en and
     pt-BR speakers (contrast notes above). Until then the errors are in the contrast notes and
     in phonology `sound-spelling-patterns` (Common errors, Minimal pairs from JIPA key words)
     [I].
   - Re-level `vowel-contrasts` to **A1**, id unchanged (D2 move): /y/–/u/ is needed from the
     first lesson (*tu*, *rue*, the letter *u*) and is the one vowel contrast transcript matching
     can catch. Until then a Say-it practice slice for *tu*/*tout* sits in `subject-pronouns`
     (notes) *(judgement)*.
5. **Information structure filed as phrasing.** `cleft-and-dislocation` realises a grammar
   domain while filed as phrasing; dislocation is frequent in ordinary speech, so an A2 or B1
   recognition slice may be warranted *(judgement)*.
6. **Word order (closed).** `g-word-order-clauses` is realised by `pronoun-order`, `questions`
   and `stylistic-inversion`: French is SVO in main and subordinate clauses alike, so the order
   questions a learner meets are the clitic cluster and inversion [I]. Both ids were added to the
   coverage row on 9 December 2026 (`reviews/fr.md` B25).
7. **Beacco référentiels (D13).** None of the placements has been checked against them.
8. **Recognition-only.** `passe-simple` and `literary-tenses` carry "recognition only"
   (`recognitionOnlyIds`); they count for level-up only after the owner's FE-21 exemption
   (STANDARD §2.1).
9. **Missing prerequisites, for the owner** (`reviews/fr.md` B6): the notes' Form fields depend
   on concepts that are not prerequisites. Proposed additions in `ConceptTaxonomy.swift`:
   `subjunctive-intro` += `present-ir-re-verbs`, `il-faut-necessity`; `conditionnel-present` +=
   `imparfait`; `plus-que-parfait` += `passe-compose-etre`. Then regenerate this file
   *(judgement)*.
10. **Prerequisites with no teaching dependency, for the owner** (`reviews/fr.md` B7). Proposed
    replacements: `liaison` → `definite-articles`, `subject-pronouns` (instead of
    `nasal-vowels`); `passe-simple` → `imparfait-vs-pc`, `present-ir-re-verbs` (instead of
    `stylistic-inversion`); `adjective-position-meaning` → `adjective-placement` only (drop
    `false-friends`); `everyday-connectors` → `present-er-verbs` (instead of
    `greetings-politeness`) *(judgement)*.
11. **`rare-and-literary-lexicon` recognition only?** (`reviews/fr.md` B8). The description says
    it is recognised rather than produced, but it is not in `recognitionOnlyIds`, so it counts
    for level-up with a recognition proof. Owner choice: add it to `recognitionOnlyIds` (FE-21)
    and append "recognition only" here, or keep the interim productive slice the notes now
    define (choosing the literary word for a register in a writing item). `french-varieties`
    now has a productive proof (rewriting a variety word as its standard equivalent) and needs
    no change *(judgement)*.
12. **One model for *un*** (`reviews/fr.md` B17): lessons model /ɛ̃/ (D12), the Accent page
    (`ResourcesData.swift`) shows /œ̃/. Owner picks one model; both stay accepted by the grader
    meanwhile [V-doc ResourcesData.swift; I for the policy].
13. **Coverage script into the repository** (`reviews/fr.md` B16): the [V computed] coverage
    figures of `frequency/fr.md` came from a session scratch script; committing it (or the same
    logic) under `ios/tools/frequency/` is outside the curriculum files and is the owner's call.

---

## Sources

**Repository documents [V-doc], read on 9 December 2026:**
- `ios/Okiri/Models/ConceptTaxonomy.swift`: ids, names, categories, levels, prerequisites,
  descriptions and `recognitionOnlyIds` (parsed by script).
- `docs/curriculum-map.md`: decisions D1–D13 (§4), placement flags M1–M19 (§5), new concepts
  (§6), level sections (§7), vocabulary (§9), feed media (§10), sources (§11).
- `docs/curriculum/can-do.md` §1–§4; `docs/languages/STANDARD.md` §2–§3.
- `docs/content-sources/by-language/romance.md` §1 (French content gaps; no curriculum claims
  taken from it).
- `docs/vocabulary-frequency-plan.md` (the French frequency plan, D4).

**External references, through `curriculum-map.md` §11 (not re-read today):**
- Council of Europe (2020). *Common European Framework of Reference for Languages: Companion
  volume.* https://rm.coe.int/16809ea0d4.
- Milton, J. & Alexiou, T. (2009), French X-Lex figures, as reproduced in Milton & Alexiou's
  GALA paper, Table 2.
- Nation, I.S.P. (2006). "How large a vocabulary is needed for reading and listening?"
  *Canadian Modern Language Review* 63(1), 59–82.
- Pellegrino, F., Coupé, C. & Marsico, E. (2011). "A cross-language perspective on speech
  information rate." *Language* 87(3), 539–558.
- Beacco, J.-C. et al. *Niveau A1 / A2 / B1 / B2 pour le français.* Didier, 2004–2011
  (existence partly verified; contents not consulted).

**From knowledge [I]:** the phonological and contrastive statements in the pronunciation and
contrast sections.

---

## Completeness checklist

STANDARD §3. Every universal domain is mapped; the reference ids of §3.3 are kept and the other
French concepts that realise a domain are added to its row. All 103 shared ids are in the map,
so no `shared:` rows are needed. The `specific` rows hold the French concepts that no domain
or shared id covers.

```coverage
g-nominal-classification | noun-gender | Two genders, masculine and feminine, no neuter; gender is lexical and learnt with the article [I]
g-determiners-definiteness | definite-articles, indefinite-articles, partitive-articles | Definite, indefinite and partitive articles; an article is near-obligatory before a common noun [I]
g-number | plurals | Plural mostly silent in speech; number is heard on the determiner and in liaison [I]
g-personal-reference | subject-pronouns, stressed-pronouns, on-pronoun | Obligatory subject pronouns (no pro-drop), stressed forms, on for we in speech [I]
g-present-nonpast | present-er-verbs, present-ir-re-verbs | Regular -er first (A1), -ir and -re groups at A2
g-core-irregular-verbs | present-irregular | être, avoir, aller, faire in the present [V-doc ConceptTaxonomy.swift]
g-copula-existential | c-est-il-y-a | c'est and il y a; être for description and location [I]
g-possession | possessive-adjectives, avoir-expressions | Possessive determiners agree with the thing owned; avoir for have and for age, hunger and so on [I]
g-negation-basic | negation | Two-part negation ne ... pas; dropped ne in speech is r-spoken-vs-written [V-doc ConceptTaxonomy.swift]
g-questions-basic | questions | Intonation, est-ce que and inversion questions [V-doc ConceptTaxonomy.swift]
g-modification-basic | adjective-agreement, adjective-placement, adjective-position-meaning | Agreement A1, placement A2, meaning change with position B2
g-space-basic | basic-prepositions, contractions-au-du, countries-prepositions, prepositions-place-time, prepositions-nuance | Prepositions with article contractions; country prepositions by gender
g-modality-basic | modal-verbs | pouvoir, vouloir, devoir + infinitive [V-doc ConceptTaxonomy.swift]
g-future-near | near-future | aller + infinitive [V-doc ConceptTaxonomy.swift]
g-past-core | passe-compose-avoir, passe-compose-etre, past-participle-agreement | Passé composé with avoir and être; participle agreement at B1
g-past-aspect | imparfait, imparfait-vs-pc | Imparfait of description at A2 (D2 move M9), narration contrast at B1
g-future-simple | futur-simple | Synthetic future distinct from aller + infinitive
g-object-reference | object-pronouns | Clitic direct and indirect object pronouns before the verb; order is g-word-order-clauses
g-reflexive-middle | reflexive-verbs, pronominal-verbs-uses | Reflexive se at A2; reciprocal and passive se at B1
g-imperative | imperative, imperative-with-pronouns | Imperative at A2; pronoun placement after the affirmative imperative at B1
g-comparison | comparatives-superlatives, irregular-comparatives | plus/moins/aussi ... que at A2; meilleur vs mieux at B1
g-adverbs | adverb-formation | Adverbs in -ment and their placement
g-time-relations | depuis-pendant-il-y-a, venir-de-recent-past, etre-en-train-de | depuis, pendant, il y a; venir de; être en train de
g-deixis | demonstrative-adjectives | Demonstrative determiners; demonstrative pronouns are g-pronoun-system-extended
g-quantity | quantity-expressions, de-after-negation | Quantity expressions with de, and de after negation
g-relative-basic | relative-qui-que | qui and que
g-necessity-obligation | il-faut-necessity, impersonal-expressions | il faut; other impersonal il constructions at B1
g-word-order-clauses | pronoun-order, questions, stylistic-inversion | SVO in main and subordinate clauses alike; the French-specific order questions are the clitic pronoun cluster and inversion [I]
g-case-system | n/a | French nouns carry no case; pronoun case (je/me/moi, le/lui, qui/que) is in g-personal-reference, g-object-reference and g-relative-basic [I]
g-conditional-hypothesis | conditionnel-present, si-clauses-present, si-clauses-imperfect, hypothesis-beyond-si | Conditional present and si + present / si + imparfait; other hypothesis markers at B2
g-mood-intro | subjunctive-intro, subjunctive-after-emotion | Subjunctive after necessity and emotion
g-anteriority-past | plus-que-parfait | Plus-que-parfait
g-pronoun-system-extended | possessive-pronouns, demonstrative-pronouns, interrogative-pronouns, en-y-pronouns | Possessive, demonstrative, interrogative pronouns and the adverbial pronouns en and y
g-relative-extended | relative-dont-ou, relative-lequel | dont and où at B1; lequel and its contracted forms at B2 [V-doc ConceptTaxonomy.swift]
g-nonfinite-basic | infinitive-complements, gerund-en-participle | Verb + infinitive patterns with and without à or de; the gerund en + -ant
g-reported-speech-basic | reported-speech-present | Reporting with a present reporting verb, no tense shift
g-negation-extended | negation-beyond-pas | jamais, rien, personne, plus, que and their positions
g-passive | passive-voice, passive-alternatives | être + participle and the on / se alternatives [I]
g-counterfactual-past | conditionnel-passe, si-clauses-past | Conditionnel passé and si + plus-que-parfait
g-mood-full | subjunctive-after-conjunctions, subjunctive-past, subjunctive-vs-indicative, subjunctive-in-relative-clauses, subjunctive-after-superlative | Conjunction triggers, past subjunctive and mood choice at B2; relative-clause and superlative triggers at C1
g-reported-speech-full | reported-speech, reported-questions | Tense shift, reported questions and reporting verbs
g-future-anteriority | futur-anterieur, future-after-quand | Futur antérieur at B2; future after quand already at B1
g-causative | causative-faire, perception-and-causative-verbs | faire + infinitive at B2; perception verbs + infinitive and word order at C1
g-information-structure | cleft-and-dislocation | Clefts and dislocation (filed as phrasing in the taxonomy)
g-nonfinite-advanced | present-participle, infinitive-clauses | Infinitive clauses and the present participle as distinct from the gerund
g-indefinites | indefinite-pronouns | Indefinite pronouns and determiners
g-literary-forms | passe-simple, literary-tenses, written-narrative-tenses | Passé simple for recognition at B2 (D2 move M17), other literary tenses at C1, active written use at C2
g-sequence-of-tenses | sequence-of-tenses | Tense and mood agreement across clauses
g-formal-syntax | stylistic-inversion, absolute-participial-clauses, soutenu-negation, ne-expletif, impersonal-soutenu, literary-concession-and-hypothesis | Stylistic inversion at B2; formal negation, expletive ne and absolute participles at C1; literary concession at C2
g-aspectual-periphrases | aspectual-periphrases | se mettre à, être sur le point de and similar [V-doc ConceptTaxonomy.swift]
g-nominal-style | nominal-style, nominalisation | Nominalisation at B2, nominal and verbless style at C2
p-segmental-inventory | guttural-r, nasal-vowels, vowel-contrasts, e-muet | Uvular r, nasal vowels, front rounded vowels; schwa deletion at A2; consonant contrasts (b/v, s/z, ʃ/ʒ, unaspirated stops, v/w) have no concept yet, proposed `consonant-contrasts` (judgement call 4) [I]
p-sound-spelling | sound-spelling-patterns, accent-marks, silent-final-consonants, written-homophones | Silent final letters, accents, letter groups; homophone spelling (a/à, ou/où) at B1
p-alphabet-script | alphabet-and-spelling-aloud | Latin alphabet with accents and cedilla
p-prosody-word | rhythm-and-stress | No lexical stress; prominence falls at the end of the rhythmic group [I]
p-intonation | question-intonation, intonation | Question rise at A1, attitudinal intonation at B1
p-connected-speech | elision, liaison, liaison-rules, spoken-reductions, linking-and-enchainement | Elision and compulsory liaison at A1; liaison rules B1; reductions and enchainement B2, with enchaînement recognition starting at A1 inside `liaison` (notes) [V-doc ConceptTaxonomy.swift; I]
p-varieties | regional-accents | Regional accents at C2 (D2 move M19; D12 keeps them out of the feed)
r-address-system | tu-vs-vous | tu vs vous
r-spoken-vs-written | dropped-ne-in-speech, spoken-vs-written-french | Dropped ne at A2, full contrast at B1
r-register-levels | soutenu-courant-familier | soutenu, courant, familier
r-informal-and-youth | argot-and-familiar-speech, verlan-and-youth-language | Argot and verlan
v-variety-and-borrowing | french-varieties, anglicisms-and-neologisms | Other varieties' vocabulary and anglicisms, taught from text under D12
v-confusable-verbs | savoir-vs-connaitre, leaving-verbs, bringing-taking-verbs | savoir vs connaître (A2), partir/quitter/sortir/laisser, amener/apporter/emmener/emporter
v-institutional-lexicon | administrative-french | administrative-french at C1; its everyday slice is shared everyday-admin-vocab at B1
specific | reversed-verbs-manquer-plaire | manquer and plaire: experiencer as indirect object, thing as subject
specific | participle-agreement-pronominal, participle-agreement-edge-cases | Written participle agreement with pronominal verbs and its edge cases; mostly a spelling matter
specific | conditional-of-report | Journalistic conditional of unverified report (D2 move M18)
specific | fixed-prepositional-phrases | Complex prepositions learnt as wholes
```

---

## Implementation list

One fenced `concepts` block per level, in the seven-field format of `can-do.md` §4:
`id | Display name | category | level | prerequisites | can-do ids | description`. Id, name,
category, level, prerequisites and description are copied from `ConceptTaxonomy.swift` in its
order by `ios/tools/languages/fr_map.py`; only the can-do ids are added here.

### A1 (52 concepts)

```concepts
definite-articles | Definite articles (le, la, les) | grammar | A1 | - | cando.a1.grammar | Choosing le / la / les to match a noun's gender and number.
indefinite-articles | Indefinite articles (un, une, des) | grammar | A1 | - | cando.a1.grammar | Using un / une / des for unspecified nouns.
noun-gender | Noun gender | grammar | A1 | - | cando.a1.grammar | Knowing whether a noun is masculine or feminine.
subject-pronouns | Subject pronouns | grammar | A1 | - | cando.a1.grammar | Using je, tu, il/elle, nous, vous, ils/elles correctly.
present-er-verbs | Present tense: -er verbs | grammar | A1 | - | cando.a1.grammar | Conjugating regular -er verbs in the present.
present-irregular | Present tense: être, avoir, aller, faire | grammar | A1 | - | cando.a1.grammar, cando.a1.speaking | The high-frequency irregular present-tense verbs.
basic-prepositions | Basic prepositions | grammar | A1 | - | cando.a1.grammar | Using à, de, dans, sur, sous, avec, pour, chez.
plurals | Noun plurals | grammar | A1 | noun-gender | cando.a1.grammar | Forming plurals: -s, -eaux, -aux and the irregulars.
negation | Negation (ne… pas) | grammar | A1 | present-er-verbs | cando.a1.grammar | Making sentences negative with ne… pas and friends.
questions | Questions (yes/no & information) | grammar | A1 | subject-pronouns | cando.a1.grammar, cando.a1.interaction | Asking with est-ce que, intonation, inversion and question words.
possessive-adjectives | Possessive adjectives | grammar | A1 | noun-gender | cando.a1.grammar, cando.a1.speaking | Using mon/ma/mes, ton/ta/tes, son/sa/ses and so on.
c-est-il-y-a | C'est / il y a | grammar | A1 | indefinite-articles | cando.a1.grammar, cando.a1.speaking | Pointing things out and saying what exists.
everyday-vocab | Everyday vocabulary | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Core words for food, family, home and daily life.
numbers-time | Numbers, time & dates | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.listening | Counting, telling time and giving dates.
family-vocab | Family | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.speaking | Words for parents, siblings and relatives.
food-drink-vocab | Food & drink | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Common foods, drinks and meals.
home-vocab | The home | vocabulary | A1 | - | cando.a1.vocabulary | Rooms and everyday objects around the house.
colors-vocab | Colours | vocabulary | A1 | - | cando.a1.vocabulary | The basic colours and how they agree.
body-vocab | The body | vocabulary | A1 | - | cando.a1.vocabulary | Parts of the body for health and description.
clothing-vocab | Clothing | vocabulary | A1 | - | cando.a1.vocabulary | Everyday clothes and what people wear.
weather-vocab | Weather | vocabulary | A1 | - | cando.a1.vocabulary | Talking about the weather with il fait / il y a.
places-town-vocab | Places around town | vocabulary | A1 | - | cando.a1.vocabulary, cando.a1.reading | Shops, stations and everyday locations.
directions-vocab | Directions | vocabulary | A1 | places-town-vocab | cando.a1.vocabulary, cando.a1.listening | Asking for and giving simple directions.
jobs-vocab | Jobs | vocabulary | A1 | - | cando.a1.vocabulary | Common professions and how to say what you do.
days-months-seasons | Days, months & seasons | vocabulary | A1 | numbers-time | cando.a1.vocabulary | The days, months and seasons of the year.
common-adjectives | Common adjectives | vocabulary | A1 | - | cando.a1.vocabulary | High-frequency describing words.
common-verbs | Common verbs | vocabulary | A1 | - | cando.a1.vocabulary | The most useful everyday verbs.
guttural-r | The French guttural R | pronunciation | A1 | - | cando.a1.phonology | Producing the R at the back of the throat, not rolled.
nasal-vowels | Nasal vowels (on, an, in) | pronunciation | A1 | - | cando.a1.phonology | Pronouncing the French nasal vowel sounds.
greetings-politeness | Greetings & politeness | register | A1 | - | cando.a1.interaction | Everyday greetings and polite formulas.
silent-final-consonants | Silent final consonants | pronunciation | A1 | - | cando.a1.phonology | Knowing that most final consonants aren't said: petit, vous, beaucoup.
accent-marks | Accent marks | pronunciation | A1 | - | cando.a1.phonology | What é, è, ê and ç do to the sound of a word.
elision | Elision (j', l', d') | pronunciation | A1 | definite-articles | cando.a1.phonology, cando.a1.listening | Dropping a vowel before another vowel: je + ai becomes j'ai.
avoir-expressions | Expressions with avoir | grammar | A1 | present-irregular | cando.a1.grammar | Using avoir where English uses 'to be': j'ai faim, j'ai vingt ans.
tu-vs-vous | Tu vs vous | register | A1 | subject-pronouns | cando.a1.interaction | Choosing informal tu or formal vous for the listener.
adjective-agreement | Adjective agreement | grammar | A1 | noun-gender, definite-articles | cando.a1.grammar | Matching adjectives to a noun's gender and number.
partitive-articles | Partitive articles (du, de la) | grammar | A1 | indefinite-articles | cando.a1.grammar | Expressing 'some' of an uncountable noun.
near-future | Near future (aller + infinitive) | grammar | A1 | present-irregular | cando.a1.grammar | Talking about what's about to happen with aller.
liaison | Liaison in connected speech | pronunciation | A1 | nasal-vowels | cando.a1.phonology, cando.a1.listening | Linking final consonants to following vowels.
modal-verbs | Pouvoir, vouloir, devoir | grammar | A1 | present-irregular | cando.a1.grammar | The three verbs of ability, wanting and obligation, each followed by an infinitive.
on-pronoun | On (we, people, someone) | grammar | A1 | subject-pronouns | cando.a1.grammar | On stands in for nous in speech and for 'people' or 'someone' in general statements.
stressed-pronouns | Stressed pronouns (moi, toi, eux) | grammar | A1 | subject-pronouns | cando.a1.grammar | The forms used after a preposition, for emphasis, or standing on their own.
contractions-au-du | Contractions (au, aux, du, des) | grammar | A1 | definite-articles, basic-prepositions | cando.a1.grammar | à + le becomes au and de + le becomes du — the merged form is compulsory.
countries-prepositions | Prepositions with countries & cities | grammar | A1 | basic-prepositions, places-town-vocab | cando.a1.grammar, cando.a1.speaking | en France, au Japon, aux États-Unis, à Paris — the choice follows the place's gender.
everyday-transactions | Getting served | phrasing | A1 | greetings-politeness, numbers-time | cando.a1.interaction, cando.a1.listening | The fixed lines of a café, a shop or a ticket window.
introducing-yourself | Introducing yourself | phrasing | A1 | present-irregular, avoir-expressions, countries-prepositions, greetings-politeness | cando.a1.speaking, cando.a1.interaction, cando.a1.writing | Name, age, nationality, where you live and the languages you speak: the central A1 exchange.
likes-and-dislikes | Likes & dislikes | phrasing | A1 | present-er-verbs, definite-articles | cando.a1.speaking, cando.a1.writing | Saying what you like, love or hate, with the definite article these verbs take.
alphabet-and-spelling-aloud | Spelling aloud | pronunciation | A1 | accent-marks | cando.a1.phonology, cando.a1.writing | The letters, accents and symbols needed to spell a name or an email address aloud.
sound-spelling-patterns | Reading letter groups aloud | pronunciation | A1 | silent-final-consonants, nasal-vowels | cando.a1.phonology | How common letter groups are pronounced, and the silent third-person plural verb ending.
question-intonation | Question intonation | pronunciation | A1 | questions | cando.a1.phonology, cando.a1.listening | The rising melody that turns a statement into a yes/no question.
simple-online-posts | Simple posts & online forms | phrasing | A1 | introducing-yourself, likes-and-dislikes | cando.a1.online, cando.a1.writing | Posting a short message about what you did or liked, reacting to a post, and filling in an online form with personal details.
relaying-simple-information | Passing on simple information | phrasing | A1 | numbers-time, c-est-il-y-a | cando.a1.mediation | Passing on a name, time, price or place taken from a sign, a notice or another person.
```

### A2 (40 concepts)

```concepts
adjective-placement | Adjective placement | grammar | A2 | adjective-agreement | cando.a2.grammar | Knowing which adjectives go before or after the noun.
reflexive-verbs | Reflexive verbs | grammar | A2 | present-er-verbs | cando.a2.grammar | Using se laver, se lever and other reflexive verbs.
passe-compose-avoir | Passé composé with avoir | grammar | A2 | present-irregular | cando.a2.grammar, cando.a2.speaking | Forming the compound past with the auxiliary avoir.
passe-compose-etre | Passé composé with être | grammar | A2 | passe-compose-avoir | cando.a2.grammar, cando.a2.speaking | The movement/state verbs that take être and agree.
prepositions-place-time | Prepositions of place & time | grammar | A2 | everyday-vocab | cando.a2.grammar | Using à, de, en, dans, chez and time prepositions.
everyday-connectors | Everyday connectors | phrasing | A2 | greetings-politeness | cando.a2.writing, cando.a2.speaking | Joining ideas with mais, donc, parce que, alors.
present-ir-re-verbs | Present tense: -ir and -re verbs | grammar | A2 | present-er-verbs | cando.a2.grammar | Conjugating finir, choisir, vendre and attendre in the present.
imperative | The imperative | grammar | A2 | present-er-verbs, subject-pronouns | cando.a2.grammar | Telling someone what to do: Regarde ! Allons-y ! N'oublie pas.
il-faut-necessity | Il faut (what has to happen) | grammar | A2 | present-irregular | cando.a2.grammar | Saying something is necessary with il faut plus a noun or an infinitive.
futur-simple | Simple future | grammar | A2 | near-future | cando.a2.grammar | The -rai, -ras, -ra endings, and when they beat aller + infinitive.
venir-de-recent-past | Venir de (having just done) | grammar | A2 | present-irregular | cando.a2.grammar | Je viens de manger — the immediate past, with no past tense involved.
etre-en-train-de | Ongoing action (être en train de) | grammar | A2 | present-er-verbs | cando.a2.grammar | French has no -ing tense: the present covers it, or être en train de insists on it.
de-after-negation | De after a negative | grammar | A2 | negation, partitive-articles | cando.a2.grammar | Un, une, du and des all collapse to de after a negative: je n'ai pas de voiture.
quantity-expressions | Expressions of quantity | grammar | A2 | partitive-articles | cando.a2.grammar | beaucoup de, un peu de, trop de — quantity words take plain de, never du.
demonstrative-adjectives | Demonstratives (ce, cette, ces) | grammar | A2 | noun-gender | cando.a2.grammar | Pointing at one particular noun with ce, cet, cette and ces.
comparatives-superlatives | Comparatives & superlatives | grammar | A2 | adjective-agreement | cando.a2.grammar | plus grand que, moins cher que, and le plus / le moins for the top of the list.
adverb-formation | Adverbs in -ment | grammar | A2 | adjective-agreement | cando.a2.grammar | Building an adverb from an adjective, and knowing where the adverb then goes.
depuis-pendant-il-y-a | Depuis, pendant, il y a | grammar | A2 | numbers-time, present-er-verbs | cando.a2.grammar | How long something has gone on — depuis takes the present where English takes 'have been'.
shopping-money-vocab | Shopping & money | vocabulary | A2 | numbers-time | cando.a2.vocabulary, cando.a2.reading | Prices, paying, sizes and the words a shop actually uses.
travel-transport-vocab | Travel & transport | vocabulary | A2 | places-town-vocab | cando.a2.vocabulary, cando.a2.reading | Tickets, platforms, luggage and getting from one place to another.
health-vocab | Health & the doctor | vocabulary | A2 | body-vocab | cando.a2.vocabulary | Symptoms, appointments and asking for something at the pharmacy.
daily-routine-vocab | Daily routine | vocabulary | A2 | reflexive-verbs | cando.a2.vocabulary, cando.a2.speaking | Describing an ordinary day, mostly with reflexive verbs.
leisure-sports-vocab | Free time & sport | vocabulary | A2 | common-verbs | cando.a2.vocabulary | Hobbies, sport and what you did at the weekend.
describing-people | Describing people | vocabulary | A2 | common-adjectives, adjective-agreement | cando.a2.vocabulary | Appearance and character, with the adjectives agreeing as they go.
feelings-vocab | Feelings & moods | vocabulary | A2 | common-adjectives | cando.a2.vocabulary | Saying how you feel, from content to inquiet to énervé.
e-muet | The mute e | pronunciation | A2 | silent-final-consonants | cando.a2.phonology, cando.a2.listening | The e that vanishes in ordinary speech: p'tit, j'te vois.
vowel-contrasts | Vowel contrasts (u vs ou, é vs è) | pronunciation | A2 | nasal-vowels | cando.a2.phonology, cando.a2.listening | Hearing and making the pairs English doesn't have: tu / tout, les / lait.
rhythm-and-stress | Rhythm & stress | pronunciation | A2 | liaison | cando.a2.phonology | French leans on the end of a phrase, not on one syllable inside a word.
polite-requests | Polite requests | register | A2 | tu-vs-vous, greetings-politeness | cando.a2.interaction | Softening an ask with je voudrais, pourriez-vous and s'il vous plaît.
imparfait | Imparfait | grammar | A2 | passe-compose-avoir | cando.a2.grammar, cando.a2.speaking | Describing ongoing or habitual past situations.
object-pronouns | Object pronouns (le, la, lui, leur) | grammar | A2 | subject-pronouns, passe-compose-avoir | cando.a2.grammar | Replacing direct and indirect objects with pronouns.
savoir-vs-connaitre | Savoir vs connaître | vocabulary | A2 | present-irregular | cando.a2.vocabulary | Knowing a fact / how-to vs being familiar with something.
relative-qui-que | Relative pronouns qui & que | grammar | A2 | object-pronouns | cando.a2.grammar | Joining two clauses: qui when it's the subject, que when it's the object.
invitations-and-arrangements | Invitations & arrangements | phrasing | A2 | modal-verbs, near-future, days-months-seasons | cando.a2.interaction | Suggesting, accepting, declining, fixing a time and place, and apologising.
informal-messages | Text messages & informal emails | register | A2 | greetings-politeness, tu-vs-vous | cando.a2.writing, cando.a2.online | How informal messages open and close, and the common abbreviations of texting.
nature-and-animals-vocab | Nature & animals | vocabulary | A2 | weather-vocab | cando.a2.vocabulary | Animals, the countryside and the natural world.
dropped-ne-in-speech | Negatives without ne in speech | register | A2 | negation | cando.a2.listening | Recognising that everyday speech often drops the ne of a negative, and knowing not to copy it in writing.
online-transactions | Ordering & booking online | phrasing | A2 | everyday-transactions, shopping-money-vocab | cando.a2.online | Ordering goods, making a booking and following a website's simple instructions.
relaying-the-main-point | Passing on the main point | phrasing | A2 | relaying-simple-information, everyday-connectors | cando.a2.mediation, cando.a2.listening | Telling someone the main point of a short, simple text, message or announcement.
group-task-language | Working on a task together | phrasing | A2 | invitations-and-arrangements | cando.a2.mediation, cando.a2.online | Asking what others think, making suggestions and finding agreement in a simple shared task.
```

### B1 (47 concepts)

```concepts
imparfait-vs-pc | Imparfait vs passé composé | grammar | B1 | imparfait, passe-compose-etre | cando.b1.grammar, cando.b1.speaking | Choosing the right past tense for description vs events.
subjunctive-intro | Subjunctive after il faut que | grammar | B1 | present-irregular | cando.b1.grammar | Triggering the subjunctive with expressions of necessity.
spoken-fillers | Spoken fillers (du coup, quoi) | phrasing | B1 | everyday-connectors | cando.b1.interaction, cando.b1.listening | Natural spoken connectors and discourse markers.
idioms | Common idioms | phrasing | B1 | everyday-vocab | cando.b1.vocabulary, cando.b1.listening | Fixed expressions whose meaning isn't literal.
formal-register | Formal vs informal register | register | B1 | tu-vs-vous | cando.b1.writing, cando.b1.reading | Shifting tone and vocabulary for formal contexts.
en-y-pronouns | The pronouns en and y | grammar | B1 | object-pronouns | cando.b1.grammar | Replacing de + something with en, and à + something with y.
pronoun-order | Two pronouns at once | grammar | B1 | object-pronouns, en-y-pronouns | cando.b1.grammar | Je le lui donne — the fixed order object pronouns take in front of the verb.
imperative-with-pronouns | Imperative with pronouns | grammar | B1 | imperative, object-pronouns | cando.b1.grammar | Donne-le-moi — and how the order flips back again in the negative.
possessive-pronouns | Possessive pronouns (le mien) | grammar | B1 | possessive-adjectives, stressed-pronouns | cando.b1.grammar | Saying mine, yours and theirs without repeating the noun.
demonstrative-pronouns | Demonstrative pronouns (celui, ce que) | grammar | B1 | demonstrative-adjectives | cando.b1.grammar | celui, celle, ceux — and ce qui, ce que, ce dont for 'what'.
reversed-verbs-manquer-plaire | Manquer, plaire and reversed subjects | grammar | B1 | object-pronouns | cando.b1.grammar | Tu me manques means I miss you — French swaps the subject and the object round.
relative-dont-ou | Relative pronouns dont & où | grammar | B1 | relative-qui-que | cando.b1.grammar | dont for verbs and nouns built with de, où for place and for time.
interrogative-pronouns | Question pronouns (qui, que, lequel) | grammar | B1 | questions, relative-qui-que | cando.b1.grammar | qu'est-ce qui against qu'est-ce que, and lequel when there's a choice to make.
plus-que-parfait | Plus-que-parfait | grammar | B1 | imparfait | cando.b1.grammar | The past behind the past: j'avais déjà mangé quand il est arrivé.
past-participle-agreement | Past participle agreement | grammar | B1 | passe-compose-etre, object-pronouns | cando.b1.grammar | Agreeing the participle with être, and with a direct object that comes before the verb.
conditionnel-present | Conditional | grammar | B1 | futur-simple | cando.b1.grammar | Would: polite asks, wishes, and situations that aren't real.
si-clauses-present | Si clauses: real conditions | grammar | B1 | futur-simple | cando.b1.grammar | Si + present → future: what happens if it does happen.
si-clauses-imperfect | Si clauses: unreal conditions | grammar | B1 | si-clauses-present, conditionnel-present, imparfait | cando.b1.grammar | Si + imparfait → conditional: what would happen if it did.
future-after-quand | Future after quand and dès que | grammar | B1 | futur-simple | cando.b1.grammar | Quand j'aurai le temps — French uses the future where English keeps the present.
subjunctive-after-emotion | Subjunctive after wanting, emotion & doubt | grammar | B1 | subjunctive-intro | cando.b1.grammar | je veux que, je suis content que, je doute que — the triggers beyond il faut.
gerund-en-participle | Gérondif (en + -ant) | grammar | B1 | present-er-verbs, present-ir-re-verbs | cando.b1.grammar | en faisant — doing one thing while, by, or on doing another.
infinitive-complements | Verbs + à or de + infinitive | grammar | B1 | modal-verbs | cando.b1.grammar | commencer à, essayer de, and the verbs that take the infinitive bare.
pronominal-verbs-uses | Pronominal verbs beyond reflexive | grammar | B1 | reflexive-verbs | cando.b1.grammar | Reciprocal (ils se parlent) and passive (ça se dit) uses of se.
impersonal-expressions | Impersonal il | grammar | B1 | il-faut-necessity | cando.b1.grammar | il pleut, il vaut mieux, il s'agit de — an il that stands for nobody.
negation-beyond-pas | Negation beyond ne… pas | grammar | B1 | negation, de-after-negation | cando.b1.grammar | ne… jamais, rien, personne, plus, que — and where each half sits.
irregular-comparatives | Meilleur vs mieux | grammar | B1 | comparatives-superlatives | cando.b1.grammar | English says 'better' for both; French splits the adjective from the adverb.
written-homophones | Homophones in writing | grammar | B1 | accent-marks, present-irregular, possessive-adjectives | cando.b1.grammar, cando.b1.writing | a and à, ou and où, ce and se, son and sont — same sound, different sentence.
work-and-study-vocab | Talking about work | vocabulary | B1 | jobs-vocab, passe-compose-avoir | cando.b1.vocabulary, cando.b1.reading | Your job, your studies, colleagues, meetings and pay.
technology-internet-vocab | Technology & the internet | vocabulary | B1 | everyday-vocab, imperative | cando.b1.vocabulary, cando.b1.reading | Phones, accounts, files and everything that happens online.
false-friends | False friends | vocabulary | B1 | everyday-vocab, describing-people | cando.b1.vocabulary | Words that look English and aren't: actuellement, sensible, librairie.
leaving-verbs | Partir, sortir, quitter, laisser | vocabulary | B1 | common-verbs, passe-compose-etre | cando.b1.vocabulary | Four French verbs where English only offers 'to leave'.
bringing-taking-verbs | Apporter, amener, emporter, emmener | vocabulary | B1 | common-verbs, passe-compose-avoir | cando.b1.vocabulary | Bringing or taking, a thing or a person — French makes you choose both.
liaison-rules | Liaison: compulsory, forbidden, optional | pronunciation | B1 | liaison | cando.b1.phonology | Which links you must make, which you must never make, and which are a matter of style.
intonation | Intonation | pronunciation | B1 | rhythm-and-stress, question-intonation | cando.b1.phonology, cando.b1.listening | The melody that turns a statement into a question, or a request into an order.
sequencing-a-story | Telling something in order | phrasing | B1 | everyday-connectors, imparfait-vs-pc | cando.b1.speaking, cando.b1.writing | d'abord, ensuite, puis, enfin — holding a sequence of events together.
expressing-opinion | Giving an opinion | phrasing | B1 | everyday-connectors | cando.b1.speaking, cando.b1.interaction | je pense que, à mon avis, je trouve que — and what has to follow each one.
spoken-vs-written-french | Spoken vs written French | register | B1 | formal-register, dropped-ne-in-speech | cando.b1.listening, cando.b1.writing | The dropped ne, on for nous, and questions asked by intonation alone.
cause-and-consequence | Cause & consequence | phrasing | B1 | everyday-connectors | cando.b1.writing, cando.b1.speaking | Giving reasons and results beyond the basic connectors.
complaints-and-problems | Complaints & problems | phrasing | B1 | polite-requests, passe-compose-avoir | cando.b1.interaction | Explaining what is wrong, complaining and asking for it to be put right.
hopes-plans-ambitions | Hopes, plans & ambitions | phrasing | B1 | conditionnel-present, futur-simple | cando.b1.speaking | Talking about wishes, intentions and plans.
reported-speech-present | Reporting without a tense change | grammar | B1 | questions, possessive-adjectives | cando.b1.grammar, cando.b1.mediation | Reporting what someone says or asks with a present reporting verb, shifting pronouns but not tenses; relaying a message.
housing-vocab | Housing | vocabulary | B1 | home-vocab | cando.b1.vocabulary | Renting, moving and problems with a flat.
everyday-admin-vocab | Everyday admin | vocabulary | B1 | numbers-time, polite-requests | cando.b1.vocabulary | Bank, post office, appointments and simple forms.
online-comments-and-replies | Comments & replies online | phrasing | B1 | expressing-opinion, informal-messages | cando.b1.online | Commenting on posts about experiences and opinions, replying in some detail, and asking for clarification in a thread.
summarising-a-short-text | Summarising a short text | phrasing | B1 | relaying-the-main-point, reported-speech-present | cando.b1.mediation, cando.b1.reading | Passing on the information in a clear, well-structured text on a familiar subject.
checking-understanding | Checking understanding | phrasing | B1 | questions, group-task-language | cando.b1.mediation, cando.b1.interaction | Repeating back, asking for clarification and confirming that everyone has understood.
informal-go-between | Helping two people understand each other | phrasing | B1 | reported-speech-present | cando.b1.mediation | Passing on in French the main sense of what someone said, for a person who could not follow it.
```

### B2 (45 concepts)

```concepts
subjunctive-after-conjunctions | Subjunctive after conjunctions | grammar | B2 | subjunctive-after-emotion | cando.b2.grammar | bien que, pour que, avant que, à moins que — conjunctions that force the mood.
subjunctive-past | Past subjunctive | grammar | B2 | subjunctive-after-conjunctions | cando.b2.grammar | qu'il ait fini — the subjunctive for something that is already done.
subjunctive-vs-indicative | Subjunctive or indicative? | grammar | B2 | subjunctive-after-conjunctions | cando.b2.grammar | je pense que against je ne pense pas que — where doubt tips the mood over.
conditionnel-passe | Past conditional | grammar | B2 | conditionnel-present, plus-que-parfait | cando.b2.grammar | J'aurais dû — what would have happened, and regret about what didn't.
si-clauses-past | Si clauses: the past you can't change | grammar | B2 | si-clauses-imperfect, conditionnel-passe | cando.b2.grammar | Si + plus-que-parfait → past conditional: if I had known, I would have come.
reported-speech | Reported speech | grammar | B2 | plus-que-parfait, conditionnel-present, reported-speech-present | cando.b2.grammar, cando.b2.mediation | Il a dit qu'il viendrait — shifting the tense, the pronouns and the time words.
reported-questions | Reported questions & orders | grammar | B2 | reported-speech, interrogative-pronouns | cando.b2.grammar | Il m'a demandé ce que je faisais, il m'a dit de partir.
passive-voice | The passive | grammar | B2 | past-participle-agreement | cando.b2.grammar | être + past participle, with par or de in front of the agent.
passive-alternatives | What French uses instead of the passive | grammar | B2 | passive-voice, on-pronoun, pronominal-verbs-uses | cando.b2.grammar | on, se faire and pronominal verbs, where English would reach for the passive.
causative-faire | Faire + infinitive | grammar | B2 | object-pronouns | cando.b2.grammar | Having something done: je fais réparer la voiture, je me fais couper les cheveux.
relative-lequel | Relatives after a preposition (lequel) | grammar | B2 | relative-dont-ou | cando.b2.grammar | la personne à laquelle, le sujet sur lequel, ce à quoi je pense.
futur-anterieur | Future perfect | grammar | B2 | futur-simple, past-participle-agreement | cando.b2.grammar | Quand j'aurai fini — the future that is over before the other one starts.
participle-agreement-pronominal | Agreement with pronominal verbs | grammar | B2 | past-participle-agreement, reflexive-verbs | cando.b2.grammar | elle s'est lavée, but elle s'est lavé les mains.
infinitive-clauses | Avant de, après avoir + infinitive | grammar | B2 | infinitive-complements | cando.b2.grammar | Where English uses -ing after a time word, French uses an infinitive.
adjective-position-meaning | Adjectives that change meaning | grammar | B2 | adjective-placement, false-friends | cando.b2.grammar | un ancien élève against un bâtiment ancien — the position carries the meaning.
indefinite-pronouns | Tout, chacun, n'importe quel | grammar | B2 | demonstrative-pronouns | cando.b2.grammar | The indefinites: tout in all its forms, chacun, quelconque, n'importe quoi.
prepositions-nuance | Prepositions with a fine edge | grammar | B2 | prepositions-place-time, infinitive-complements | cando.b2.grammar | en against dans for time, par against pour, and the preposition each verb insists on.
stylistic-inversion | Inversion in writing | grammar | B2 | questions, spoken-vs-written-french | cando.b2.grammar | Peut-être a-t-il raison — the inversion that marks careful written French.
news-and-media-vocab | News & media | vocabulary | B2 | everyday-vocab, reported-speech | cando.b2.vocabulary, cando.b2.listening, cando.b2.reading | Following an article or a bulletin: what happened, to whom, and who says so.
society-politics-vocab | Society & politics | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Elections, institutions, rights and the arguments that fill French media.
business-and-economy-vocab | Work & the economy | vocabulary | B2 | work-and-study-vocab | cando.b2.vocabulary | Companies, contracts, markets and money at a professional level.
science-environment-vocab | Science & the environment | vocabulary | B2 | news-and-media-vocab | cando.b2.vocabulary | Climate, energy, health and research as the press writes about them.
arts-culture-vocab | Arts & culture | vocabulary | B2 | everyday-vocab, expressing-opinion | cando.b2.vocabulary, cando.b2.reading | Books, films, exhibitions — and how to say what you thought of them.
word-building | Word families & suffixes | vocabulary | B2 | false-friends | cando.b2.vocabulary | Reading -tion, -ment, -eur and -able to work out a word you've never met.
spoken-reductions | Fast speech reductions | pronunciation | B2 | e-muet, liaison-rules | cando.b2.phonology, cando.b2.listening | chuis, t'as, y a, i'faut — what the words become at full speed.
linking-and-enchainement | Enchaînement | pronunciation | B2 | liaison-rules | cando.b2.phonology, cando.b2.listening | Words running into each other so a whole phrase sounds like one long word.
verb-noun-collocations | Collocations (prendre une décision) | phrasing | B2 | idioms | cando.b2.vocabulary, cando.b2.writing | The verb French puts with a noun: prendre une décision, faire attention, poser une question.
argument-connectors | Connectors for an argument | phrasing | B2 | everyday-connectors, expressing-opinion | cando.b2.writing | cependant, en revanche, néanmoins, d'ailleurs — the joints of a written argument.
structuring-an-argument | Structuring an argument | phrasing | B2 | argument-connectors | cando.b2.speaking, cando.b2.writing | d'une part… d'autre part, en effet, ainsi — building a case that holds together.
hedging-and-nuance | Hedging | phrasing | B2 | conditionnel-present | cando.b2.speaking | il semblerait que, dans une certaine mesure, plutôt — saying it without committing to it.
polite-disagreement | Disagreeing politely | phrasing | B2 | expressing-opinion, hedging-and-nuance | cando.b2.interaction | je ne suis pas convaincu, c'est discutable — pushing back without giving offence.
cleft-and-dislocation | Emphasis (c'est… qui, moi, je…) | phrasing | B2 | stressed-pronouns, spoken-vs-written-french | cando.b2.speaking, cando.b2.listening | French emphasises by moving words around, not by leaning on them.
reformulating | Reformulating & summarising | phrasing | B2 | argument-connectors | cando.b2.interaction, cando.b2.mediation | autrement dit, bref, c'est-à-dire — saying it again, shorter and clearer.
fixed-prepositional-phrases | Set phrases built on prepositions | phrasing | B2 | prepositions-nuance | cando.b2.vocabulary, cando.b2.writing | en fonction de, à partir de, au fur et à mesure — learnt whole, never assembled.
soutenu-courant-familier | The three registers | register | B2 | formal-register | cando.b2.interaction, cando.b2.listening | The same idea in soutenu, courant and familier — and what mixing them costs you.
professional-writing-register | Professional email & letters | register | B2 | formal-register, polite-requests | cando.b2.writing | How a work email opens, closes and keeps its distance.
passe-simple | Passé simple | grammar | B2 | imparfait-vs-pc, stylistic-inversion | cando.b2.grammar, cando.b2.reading | The written narrative past — il alla, ils furent — which you read but never speak.; recognition only
conditional-of-report | Conditional for unverified news | grammar | B2 | conditionnel-present, news-and-media-vocab | cando.b2.grammar, cando.b2.reading, cando.b2.listening | Le ministre aurait démissionné — the conditional that means 'reportedly'.
concession-and-opposition | Conceding & contrasting | phrasing | B2 | argument-connectors, subjunctive-after-conjunctions | cando.b2.writing | Conceding a point and contrasting two ideas, beyond what argument-connectors covers.
hypothesis-beyond-si | Hypotheses without si | grammar | B2 | si-clauses-past, subjunctive-after-conjunctions | cando.b2.grammar | Conditions and hypotheses expressed with other conjunctions, the conditional or a gerund instead of si.
present-participle | Present participle & verbal adjective | grammar | B2 | gerund-en-participle | cando.b2.grammar | The present participle, as distinct from the gerund and from the verbal adjective that agrees.
nominalisation | Nominalisation | vocabulary | B2 | word-building | cando.b2.vocabulary | Turning verbs and adjectives into nouns, as written argument does.
online-collaboration | Collaborating online | phrasing | B2 | online-comments-and-replies, polite-disagreement | cando.b2.online | Coordinating a group task in a thread or shared document: linking to others' contributions and sorting out misunderstandings.
relaying-detailed-arguments | Relaying a text's arguments | phrasing | B2 | summarising-a-short-text, reformulating, reported-speech | cando.b2.mediation | Passing on the detailed information and arguments of a complex text in your own field.
facilitating-a-discussion | Facilitating a discussion | phrasing | B2 | checking-understanding, polite-disagreement | cando.b2.mediation, cando.b2.interaction | Inviting reactions, asking people to expand, building on their ideas and keeping a disagreement civil.
```

### C1 (33 concepts)

```concepts
literary-tenses | The other literary tenses | grammar | C1 | passe-simple, subjunctive-past | cando.c1.grammar, cando.c1.reading | Passé antérieur and the imperfect subjunctive, recognised in older or formal writing.; recognition only
subjunctive-in-relative-clauses | Subjunctive in relative clauses | grammar | C1 | subjunctive-vs-indicative | cando.c1.grammar | je cherche quelqu'un qui sache — the mood admits the person may not exist.
subjunctive-after-superlative | Subjunctive after a superlative | grammar | C1 | subjunctive-vs-indicative, comparatives-superlatives | cando.c1.grammar | le seul livre qui vaille — superlatives, le premier and le dernier take the subjunctive.
sequence-of-tenses | Concordance des temps | grammar | C1 | reported-speech, subjunctive-past | cando.c1.grammar | Keeping every tense in step across a long, layered sentence.
ne-expletif | The expletive ne | grammar | C1 | subjunctive-after-conjunctions | cando.c1.grammar | The ne in avant qu'il ne parte that negates nothing at all.
soutenu-negation | Ne on its own | grammar | C1 | negation-beyond-pas, soutenu-courant-familier | cando.c1.grammar | In careful French, pouvoir, savoir, oser and cesser are negated with ne alone.
participle-agreement-edge-cases | Agreement: the hard cases | grammar | C1 | participle-agreement-pronominal | cando.c1.grammar | With en, before an infinitive, and the fait / laissé rules natives argue about.
perception-and-causative-verbs | Voir faire, entendre dire | grammar | C1 | causative-faire | cando.c1.grammar | Perception verbs followed by an infinitive, and the word order they force.
aspectual-periphrases | Aspect carried by verbs | grammar | C1 | etre-en-train-de, infinitive-clauses | cando.c1.grammar | se mettre à, être sur le point de, ne cesser de — aspect French carries with verbs, not tenses.
impersonal-soutenu | Formal impersonal constructions | grammar | C1 | impersonal-expressions, soutenu-courant-familier | cando.c1.grammar | il convient de, il s'avère que, force est de constater.
academic-lexicon | Academic & formal vocabulary | vocabulary | C1 | word-building | cando.c1.vocabulary, cando.c1.reading | The words essays, reports and serious articles are actually built from.
administrative-french | Administrative French | vocabulary | C1 | professional-writing-register, everyday-admin-vocab | cando.c1.vocabulary | The vocabulary of forms, contracts, la préfecture and la sécu.
proverbs-and-references | Proverbs & cultural references | vocabulary | C1 | idioms, verb-noun-collocations | cando.c1.vocabulary | The sayings, films and history a French adult expects you to catch.
anglicisms-and-neologisms | Anglicisms & new words | vocabulary | C1 | false-friends, word-building | cando.c1.vocabulary | Which English words French has taken, how it says them, and which it refuses.
french-varieties | Varieties of French | vocabulary | C1 | spoken-vs-written-french, spoken-reductions | cando.c1.vocabulary | Québec, Belgium, Switzerland, West Africa — what changes and what doesn't.
synonym-precision | Choosing between near-synonyms | vocabulary | C1 | academic-lexicon | cando.c1.vocabulary | Where two French words translate one English word and only one of them fits.
expressive-intonation | Intonation for attitude | pronunciation | C1 | intonation, spoken-reductions | cando.c1.phonology, cando.c1.speaking | The melody that carries irony, doubt, irritation or delight.
idiomatic-fluency | Idiomatic phrasing | phrasing | C1 | idioms, verb-noun-collocations | cando.c1.interaction, cando.c1.vocabulary | Saying it the way it is said, rather than the way it translates.
irony-and-understatement | Irony & understatement | phrasing | C1 | expressive-intonation | cando.c1.listening, cando.c1.reading | Second degré and litote — ce n'est pas mauvais means it's very good.
written-cohesion | Cohesion in writing | phrasing | C1 | structuring-an-argument | cando.c1.writing | Avoiding repetition with pronouns, synonyms and noun phrases that point back.
debate-and-persuasion | Debating | phrasing | C1 | structuring-an-argument, polite-disagreement | cando.c1.speaking, cando.c1.interaction | Conceding a point, refuting one, and holding the floor while you do it.
storytelling-and-anecdote | Telling an anecdote | phrasing | C1 | sequencing-a-story, spoken-fillers, cleft-and-dislocation | cando.c1.speaking | Pacing, tenses and the small phrases that keep a listener with you.
register-switching | Switching register mid-conversation | register | C1 | soutenu-courant-familier, spoken-vs-written-french | cando.c1.interaction, cando.c1.writing | Moving between registers as the room moves, without a false note.
argot-and-familiar-speech | Familiar speech & argot | register | C1 | soutenu-courant-familier | cando.c1.listening | The everyday familiar lexicon, and what using it says about you.
verlan-and-youth-language | Verlan & youth language | register | C1 | argot-and-familiar-speech | cando.c1.listening | How verlan is built — meuf, relou, chelou — and who actually says it.
strong-language-awareness | Strong language | register | C1 | argot-and-familiar-speech | cando.c1.listening | What the taboo words really mean, and why recognising beats using them.
literary-and-journalistic-register | Literary & journalistic style | register | C1 | literary-tenses | cando.c1.reading, cando.c1.writing | The conventions of a novel, an editorial and a news report.
absolute-participial-clauses | Absolute participle clauses | grammar | C1 | present-participle, past-participle-agreement | cando.c1.grammar | Participle clauses with their own subject, as in formal written narrative.
wordplay-and-humour | Wordplay & humour | phrasing | C1 | idiomatic-fluency, written-homophones | cando.c1.listening, cando.c1.vocabulary | Recognising and making puns and plays on words.
synthesis-of-sources | Synthesising sources | phrasing | C1 | relaying-detailed-arguments, written-cohesion | cando.c1.mediation, cando.c1.writing | Summarising and combining several documents into one coherent account.
online-tone-and-register | Tone & register online | register | C1 | online-collaboration, register-switching | cando.c1.online | Reading the intent and implication behind online messages, and matching register to the platform and the reader.
steering-a-discussion | Steering a discussion | phrasing | C1 | facilitating-a-discussion, debate-and-persuasion | cando.c1.mediation | Weighing up viewpoints, summarising what has been said and tactfully steering a group towards a conclusion.
explaining-cultural-references | Explaining cultural references | phrasing | C1 | proverbs-and-references, facilitating-a-discussion | cando.c1.mediation, cando.c1.online | Explaining a cultural reference or an implicit meaning, and heading off a misunderstanding before it happens.
```

### C2 (17 concepts)

```concepts
regional-accents | Understanding accents | pronunciation | C2 | intonation, linking-and-enchainement | cando.c2.phonology, cando.c2.listening | Marseille, Québec, Brussels — following French that doesn't come from the news.
written-narrative-tenses | Writing in the literary tenses | grammar | C2 | literary-tenses | cando.c2.grammar, cando.c2.writing | Using the passé simple and passé antérieur actively and consistently in a written narrative.
literary-concession-and-hypothesis | Formal concession & hypothesis | grammar | C2 | concession-and-opposition, hypothesis-beyond-si, stylistic-inversion, literary-tenses | cando.c2.grammar, cando.c2.reading | The rarer concessive patterns (quelque… que, quoi que and their kin) and the inverted hypotheticals of formal writing.
nominal-style | Nominal & verbless sentences | grammar | C2 | nominalisation, literary-and-journalistic-register | cando.c2.grammar, cando.c2.reading, cando.c2.writing | The noun-heavy style of headlines, notes and formal reports, and the verbless sentence used for effect.
connotation-and-nuance | Connotation | vocabulary | C2 | synonym-precision | cando.c2.vocabulary | The social and emotional charge of near-synonyms: pejorative, appreciative, dated or ironic.
rare-and-literary-lexicon | Rare & literary words | vocabulary | C2 | academic-lexicon | cando.c2.vocabulary, cando.c2.reading | Low-frequency and literary vocabulary met in demanding reading, recognised rather than produced.
prosody-for-precision | Prosody for precision | pronunciation | C2 | expressive-intonation | cando.c2.phonology, cando.c2.speaking | Using stress, rhythm and intonation to make finer points of meaning clear.
fine-modification | Finer shades of meaning | phrasing | C2 | hedging-and-nuance, synonym-precision | cando.c2.speaking, cando.c2.interaction | Degree adverbs, limiting clauses and modal nuance that pin a claim down exactly.
genre-conventions | Genres & their structure | phrasing | C2 | written-cohesion, literary-and-journalistic-register | cando.c2.writing | How a review, critique, report, formal letter and essay are organised, and writing each to its conventions.
self-repair-and-restructuring | Restructuring mid-sentence | phrasing | C2 | reformulating, spoken-fillers | cando.c2.interaction | Backtracking and rebuilding a sentence around a difficulty so smoothly that the listener hardly notices.
allusion-and-wordplay | Allusion & play with language | phrasing | C2 | wordplay-and-humour, proverbs-and-references | cando.c2.reading, cando.c2.listening | Catching and making allusions, twisted set phrases and jokes that rely on shared references.
social-meaning-of-variation | What speech says about the speaker | register | C2 | register-switching, argot-and-familiar-speech | cando.c2.listening | What word choice, grammar and pronunciation signal about a speaker's age, background and attitude.
institutional-and-diplomatic-register | Institutional & diplomatic language | register | C2 | administrative-french, impersonal-soutenu | cando.c2.reading, cando.c2.writing | The language of official speeches, institutional statements and diplomatic letters, euphemism included.
explaining-how-a-text-works | Explaining how a text works | phrasing | C2 | synthesis-of-sources, irony-and-understatement | cando.c2.mediation | Explaining how a text presents its facts and arguments: its evaluative slant, register, understatement and irony.
building-consensus | Building consensus | phrasing | C2 | steering-a-discussion | cando.c2.mediation | Guiding a discussion of complex, abstract topics: drawing out reasoning, then summarising, evaluating and linking contributions towards agreement.
cross-cultural-mediation | Mediating between cultures | register | C2 | explaining-cultural-references, social-meaning-of-variation | cando.c2.mediation | Mediating between French speakers and people from another community, allowing for sociocultural and sociolinguistic differences.
managing-online-friction | Handling friction online | phrasing | C2 | online-tone-and-register | cando.c2.online | Anticipating and defusing misunderstandings, friction and emotional reactions online, and guiding a group's redrafting.
```
