# Hausa (ha): teaching notes, completeness check and frequency plan

**Status:** author draft for session 8 (languages B), 9 December 2026. Written by Claude to the
standard in `docs/curriculum/notes/README.md`. **AI only:** no native speaker or Hausa linguist
has reviewed the map or these notes, and none is assumed. Two independent AI reviewer passes
follow in `docs/curriculum/reviews/ha.md` (resolver's file, not yet written).

**Variety taught (from the map):** Standard Hausa, the Kano-based standard of BBC News Hausa,
northern Nigerian broadcasting and Kannywood, written in Boko (Latin) with the hooked letters
ɓ ɗ ƙ and 'y; tone and vowel length are taught by ear and on a card-level "sound line", never in
running text. Western (Sokoto), Katsina, Zaria and Niger forms are accepted and labelled
[V-doc: `docs/curriculum/ha.md`, "Dialect, orthography, tone"].

**What was verified today (9 December 2026):**
- FineWeb-2 dataset card and licence section (ODC-By 1.0 plus Common Crawl terms), the ODC-By
  1.0 licence text, and the Common Crawl terms of use, all read at the source [V];
- the FineWeb-2 `hau_Latn` test split, downloaded and counted (5,579 documents, 2,420,415
  tokens, 76,605 word-form types; coverage, hook and word-division counts) [V computed];
- the FLEURS dataset card licence (`cc-by-4.0`) [V]; the MasakhaPOS README (POS data CC BY-NC
  4.0, code MIT) [V]; the Common Voice Hugging Face card (datasets moved to Mozilla Data
  Collective from October 2025) [V];
- Leipzig Corpora Collection: **not verified**; the download and usage pages returned an
  anti-bot challenge, which was not circumvented.

Everything else about Hausa grammar and sound is [I] (Newman 2000, Jaggar 2001 and Cowan and
Schuh 1976 from memory) or [V-doc] from the map and `docs/languages/ha.md`. Hausa forms below
are morphemes, function words and single citation forms used as labels; there are no example
sentences (`can-do.md` §3).

**Map revision made in this pass:** 13 concepts added, 3 re-described, none re-levelled or
renamed; the map now has **210 concepts** (was 197) and passes `validate.py`
[V computed: `python3 docs/curriculum/validate.py docs/curriculum/ha.md`, 9 Dec 2026].

**Resolver revision (9 Dec 2026, session 8):** after two independent AI reviews
(`docs/curriculum/reviews/ha.md`), `statives-ha` was re-levelled B1 → A2 (counts now
53/47/38/31/24/17, 210 concepts, 190 for level-up), about 30 concepts were re-described, five
were added to the recognition-only list, eight prerequisites were added, and the mastery
evidence in §2 was restated in `MasteryRule` terms. No id renamed or deleted. `validate.py`
reports OK [V computed, 9 Dec 2026]. AI only: no native speaker checked any of this.

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" marks a concept added to the map in this pass.

### Grammar

| # | Area | Covered by | Notes |
|---|---|---|---|
| G1 | Identity, description, existence, location | `stabiliser-ne-ce`, `existential-akwai-babu`, `have-da`, added: `location-with-continuous-ha` | Hausa has no copula verb: *ne*/*ce* identify, *akwai*/*babu* assert existence, the continuous pronoun with a place word locates. Location was missing as its own item. |
| G2 | Nominal marking | `noun-gender-ha`, `noun-plurals-ha`, `genitive-linker`, `definite-reference-n-r`, `adjectives-and-agreement-ha` | Two genders in the singular, none in the plural; no case; no articles; the definite -n/-r is the nearest thing to an article. No classifiers (`numbers-with-nouns-ha` covers *guda*). |
| G3 | Pronouns | `independent-pronouns-ha`, `possessive-pronouns-ha` (re-described: independent possessives), `object-pronouns-ha`, `indirect-object-ma`, `demonstratives-ha`, `reflexive-kai`, `person-aspect-complex` | "Pro-drop" in Hausa terms: the person-aspect pronoun is obligatory and the independent pronoun optional; taught in `person-aspect-complex`. |
| G4 | Verb agreement | `person-aspect-complex` | Agreement lives on the pronoun before the verb, not on the verb. |
| G5 | Present / non-past | `continuous-aspect`, `habitual-kan`, `aspect-not-tense-ha` | |
| G6 | Past / perfective | `completive-aspect`, `relative-completive` | |
| G7 | Future | `future-za`, added: `potential-aspect-ha`, `allative-za-ha` | The potential was the one general TAM set missing from the map. |
| G8 | Aspect | `continuous-aspect`, `habitual-kan`, `statives-ha` (re-levelled to A2), `pluractional-verbs`, added: `aspectual-auxiliaries-ha` | Perfect-like "already", "ever", "keep on" come from auxiliary verbs; added. |
| G9 | Negation | `negation-ba-ba`, `negation-full-ha`, `negative-subjunctive-kada`, added: `indefinite-pronouns-ha` | Negative pronouns (nobody, nothing) were missing; now in `indefinite-pronouns-ha`. |
| G10 | Questions | `yes-no-questions-ha`, `question-words-ha`, `question-intonation`, `focus-fronting-ne-ce` | Tag *ko* inside `yes-no-questions-ha`. |
| G11 | Imperatives, hortatives | `imperative-ha`, `subjunctive-ha`, `negative-subjunctive-kada`, `polite-requests` | |
| G12 | Modality | `can-must-modals-ha`, `want-so`, `subjunctive-ha`, `sai-multifunction-ha` (added), `hedging-and-nuance` | |
| G13 | Comparison | `comparison-fi` | |
| G14 | Quantity | `numbers-with-nouns-ha` (re-described: ordinals), `numbers-time`, `indefinite-pronouns-ha` (added) | Quantifiers *duk*, *kowane*, *wasu* now have a home. |
| G15 | Space, motion | `basic-prepositions-ha`, `directions-vocab`, `verb-grades-full` (ventive), added: `allative-za-ha` | |
| G16 | Time | `numbers-time`, `days-months-seasons`, `time-clauses-ha`, added: `time-frequency-duration-ha` | Frequency and duration had no concept. |
| G17 | Coordination | `da-and-kuma`, `everyday-connectors` | |
| G18 | Adverbial subordination | `time-clauses-ha`, `purpose-don-domin`, `concessive-ko-da-yake`, `cause-and-consequence`, `conditional-idan-in` | |
| G19 | Relative clauses | `relative-clauses-wanda`, `relative-place-time-manner`, `relatives-with-resumptives` | |
| G20 | Complements, reported speech, indirect questions | `complement-cewa`, `reported-speech-ce`, added: `indirect-questions-ha` | |
| G21 | Conditionals | `conditional-idan-in`, `counterfactual-da` | |
| G22 | Voice and valency | `impersonal-an-ake`, `formal-impersonal-ha`, `verb-grades-full` (causative, grade 7), `reflexive-kai` (*juna*) | No true passive; the impersonal and grade 7 do the work. |
| G23 | Mood, evidentials | `subjunctive-ha`, `negative-subjunctive-kada`, `discourse-particles-ha` (added; *wai* hearsay) | No grammatical evidential system; *wai* is a reportative particle. |
| G24 | Non-finite forms | `verbal-nouns-ha`, `statives-ha`, added: `adjectival-participles-ha` | No infinitive; verbal nouns fill that role (learnt as words from A1, as a system at B1). Serial verbs: N/A as a system [I]; the motion verb + subjunctive frame (go and buy) is now in the `subjunctive-ha` row and block. |
| G25 | Information structure | `focus-fronting-ne-ce`, `information-structure-ha`, `topic-and-word-order-ha`, `literary-word-order-ha` | Central to Hausa: focus changes the aspect set. |
| G26 | Word formation | `word-building`, `reduplication-ha`, `pluractional-verbs`, `verb-grades-full`, added: `person-nouns-dan-ba-ha` | *ɗan*/*'yar*/*'yan* compounds and ethnonyms were missing. |
| G27 | Discourse particles | added: `discourse-particles-ha`; `spoken-fillers` | |
| G28 | Ellipsis, cohesion | `reference-tracking-long-text-ha` (re-described: ellipsis), `written-cohesion`, `definite-reference-n-r` | Ellipsis of repeated nouns, verbs and independent pronouns is taught in `reference-tracking-long-text-ha`. |
| G29 | Honorific morphology | N/A as morphology; respect is lexical and pragmatic: `kin-and-address-terms-ha`, `respect-and-court-register-ha`, `kunya-and-indirectness` | Plural *ku* to elders is (verify) in the map. |
| G30 | Literary, archaic grammar | `praise-epithet-and-verse-recognition`, `ajami-and-older-texts-recognition`, `literary-word-order-ha`, `fine-aspect-mood-choice-ha` (re-described: rhetorical aspect) | |

### Pronunciation, vocabulary, register, script

| # | Area | Covered by | Notes |
|---|---|---|---|
| P1 | Segments, hard contrasts | `five-vowels-and-length-ha`, `implosives-b-d`, `ejectives-k-ts`, `glottalised-y`, `two-r-sounds-ha`, `diphthongs-ai-au`, `alphabet-and-spelling-aloud` (glottal stop), added: `palatalised-labialised-consonants-ha` | Rounded and palatal consonants and gemination had no concept. The glottal stop is now named in `alphabet-and-spelling-aloud`. |
| P2 | Tone, length | `tone-awareness-ha`, `five-vowels-and-length-ha`, `tone-and-length-in-grammar`, `downdrift-and-tone-in-speech` | |
| P3 | Connected speech | `connected-speech-ha`, `fast-colloquial-speech-ha` | |
| P4 | Intonation | `question-intonation`, `focus-prosody-ha`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | `alphabet-and-spelling-aloud` (now includes reading short text aloud), `tone-and-length-in-grammar` | Spelling hides tone and length; the sound line is the bridge. Reading aloud is transcript-scored. |
| P6 | Regional accents | `dialect-accent-recognition-ha`, `regional-accents`, `f-and-p-variation` | |
| V1 | Shared vocabulary ids | All 103 shared ids of `can-do.md` §2 at default levels [V-doc: map] | |
| V2 | Lemma targets | Map "Vocabulary targets per level": ~1,000 / 2,000 / 3,000 / 5,000 / 7,000+ / 10,000+ | Planning numbers; §4 below gives rank bands. |
| V3 | Word formation, collocation | `word-building`, `verb-noun-collocations`, `person-nouns-dan-ba-ha`, `reduplication-ha` | |
| V4 | Culture-bound vocabulary | `family-vocab`, `kin-and-address-terms-ha`, `titles-and-emirate-vocab`, `islamic-everyday-formulas-ha`, `occasion-and-condolence-formulas-ha`, `days-months-seasons`, `food-drink-vocab`, `song-and-praise-genres-vocab` | |
| R1 | Address and politeness | `greetings-politeness`, `kin-and-address-terms-ha`, `polite-requests`, `kunya-and-indirectness`, `respect-and-court-register-ha` | |
| R2 | Spoken vs written, online | `informal-messages`, `online-tone-and-register`, `formal-register`, `headline-news-style-ha`, `literary-and-journalistic-register` | |
| R3 | Varieties, code-switching | `standard-hausa-awareness`, `english-mixing-ha`, `code-switching-awareness-ha`, `dialect-lexical-differences-ha`, `social-meaning-of-variation` | |
| R4 | Strong language | `strong-language-awareness` | Recognition only. |
| S1 | Orthography | `alphabet-and-spelling-aloud`, `informal-messages` (plain spellings), map policy on hooks and word division | Latin script; no `script-` track needed. |
| S2 | Typing and input | added: `typing-hooked-letters-ha` | Filed as grammar, as `el.md` files `script-typing-greek` *(judgement)*. |
| S3 | Reading aids and fading | N/A as a separate concept: the only reading aid is the card-level sound line, which is not a skill to master but a display setting (from A1, switchable off from B1 [V-doc: map]); its use is taught inside `tone-awareness-ha` and `tone-and-length-in-grammar` | Fading rule is a policy reference (map "How tone and vowel length are taught"); the default schedule is an open question (§5). |

### Hausa-specific concepts beyond the checklist

- **Person-aspect complex and its sets:** `person-aspect-complex`, `completive-aspect`,
  `continuous-aspect`, `future-za`, `potential-aspect-ha`, `habitual-kan`, `subjunctive-ha`,
  `relative-completive`, `relative-continuous-ke`, `impersonal-an-ake`, `aspect-not-tense-ha`,
  `allative-za-ha`.
- **Focus and the relative aspect:** `focus-fronting-ne-ce`, `information-structure-ha`.
- **Verb morphology:** `verb-grades-intro`, `verb-grades-full`, `verbal-nouns-ha`, `statives-ha`,
  `pluractional-verbs`, `adjectival-participles-ha`, `aspectual-auxiliaries-ha`.
- **Nominal:** `genitive-linker`, `definite-reference-n-r`, `stabiliser-ne-ce`,
  `person-nouns-dan-ba-ha`, `reduplication-ha`, `ideophones-and-intensifiers`.
- **Sound:** tone polarity (inside `stabiliser-ne-ce`), `implosives-b-d`, `ejectives-k-ts`,
  `glottalised-y`, `tone-and-length-in-grammar`, `downdrift-and-tone-in-speech`.
- **Culture and register:** `islamic-everyday-formulas-ha`, `kunya-and-indirectness`,
  `titles-and-emirate-vocab`, `respect-and-court-register-ha`, `song-and-praise-genres-vocab`,
  `religious-register-recognition-ha`, `ajami-and-older-texts-recognition`.
- **Not in the map, judged not needed:** noun classes, classifiers, case, evidential morphology,
  grammatical honorifics, serial-verb constructions as a system [I]. Joking relationships
  (*abokin wasa*) are left to `kunya-and-indirectness` notes, not a concept (open question 6).

---

## §2 Grammar and usage notes, per concept

Order: level, then category (grammar, vocabulary, pronunciation, phrasing, register), then map
order.

**Mastery evidence** (resolver revision, 9 Dec 2026, in the terms of
`ios/Okiri/Services/MasteryRule.swift` [V-doc]). Unless a block says otherwise, a concept is
mastered when its estimate reaches the earn line (`Tuning.masteryEarnThreshold`) with correct
recognition and correct recall on at least two different days; a grammar concept also needs one
productive use, either a typed answer or a SceneJudge-passed Talk/Text use (spoken practice
proves nothing). Recognition-only concepts (map grading note 1, `Concept.productive == false`)
are mastered on recognition alone, on two days. Lessons and the For you feed both book evidence
through `AppStore.recordConceptAnswer`. Default evidence where a block names none:
- **Grammar.** Lesson: cloze or transformation items (recognition, recall) and one typed
  completion or SceneJudge-passed Text use. Feed: tap-card recall and clip multiple-choice on
  the form.
- **Vocabulary.** Lesson: picture or gloss recognition, then typed recall. Feed: tap-card recall
  on clip words.
- **Phrasing and register.** Lesson: choose the frame for a situation (recognition), then type
  it in a guided reply (recall), with a SceneJudge rubric scoring frame and register. Feed: clip
  comprehension multiple-choice on what the frame does.
- **Pronunciation** (not counted for level-up, D8): listening discrimination; production scored
  only where §3 says so.

Conversation, fluency or discussion "ratings" are practice and prove nothing. **Vocabulary
default:** every "Each entry carries" list includes the sound line, filled only from a verified
marked source; a topic block with no size target aims at 40–80 lemmas at A1–A2 and 60–120 from
B1, inside its level's rank band *(judgement)*. **Pronunciation default:** a block with no
"Minimal-pair families" line has none and is taught by word and phrase.

### A1

#### `noun-gender-ha` · A1 · grammar
- **Form:** masculine and feminine in the singular; nearly all feminine singular nouns end in -a,
  but many masculine nouns do too (*ruwa*, *nama*, *wata*); nouns for males are masculine and
  for females feminine whatever the ending (*mace*); plurals genderless; feminine derivation
  with -iya, -uwa, -a [I] (verify).
- **Meaning and use:** gender drives every agreement the learner produces: *ya*/*ta*, *ne*/*ce*,
  *na*/*ta*, *wannan* forms.
- **Typical errors:** en, zh-Hans: ignore agreement; es, pt-BR, fr, hi: transfer their own
  noun's gender; all: treating final -a as proof of feminine.
- **Teach and test:** teach through agreement, not a noun-ending rule; every noun card carries
  gender; test by choosing *ya*/*ta* or *ne*/*ce* for a pictured noun, then a typed answer.

#### `independent-pronouns-ha` · A1 · grammar
- **Form:** *ni, kai, ke, shi, ita, mu, ku, su* [V-doc: map].
- **Meaning and use:** alone (who? me), after prepositions, before *ne*/*ce*, and for emphasis;
  second and third singular split by gender.
- **Typical errors:** using *kai* to a woman (all six); en, fr: dropping the separate
  person-aspect pronoun because the independent one "is the subject".
- **Teach and test:** chunked with *ne* in introductions; listening item picks addressee gender;
  productive use in a one-word answer.

#### `person-aspect-complex` · A1 · grammar
- **Form:** a pronoun slot before every verb fusing person, gender and aspect; with a noun
  subject the slot stays [V-doc: `docs/curriculum/ha.md`, Wikipedia V secondary 8 Dec].
- **Meaning and use:** the core of every clause; aspect, not tense, is chosen here.
- **Typical errors:** en, es, pt-BR, fr: omitting the slot after a noun subject or marking the
  verb instead; zh-Hans: treating the pronoun as optional.
- **Teach and test:** a colour-coded slot on every grammar card; drills swap subject and set
  separately; matcher scores person and set independently (map grading note 3).

#### `completive-aspect` · A1 · grammar
- **Form:** *na, ka, kin, ya, ta, mun, kun, sun, an* [V-doc: map]; 3sg forms attested
  [V-doc: map, V-att FLEURS and BBC Hausa].
- **Meaning and use:** completed events and reached states (understanding, knowing, tiredness);
  news and posts about what happened.
- **Typical errors:** en: using it for "I know" type states is correct but feels odd, so
  learners pick the continuous; all: later confusing it with the subjunctive, which is spelled
  the same for several persons (taught at A2).
- **Teach and test:** contrast with the continuous on timeline visuals; typed completion of a
  "what did you do" post. The completive/subjunctive listening contrast belongs to
  `tone-and-length-in-grammar` (A2), not to A1 mastery.

#### `continuous-aspect` · A1 · grammar
- **Form:** *ina, kana, kina, yana, tana, muna, kuna, suna, ana* plus a verbal noun, noun or
  stative [V-doc: map].
- **Meaning and use:** ongoing and habitual action; also location (`location-with-continuous-ha`)
  and possession with *da* (`have-da`).
- **Typical errors:** all: putting the plain verb after it instead of the verbal noun;
  confusing 1sg *ina* with the question word *ina* (where).
- **Teach and test:** at A1 the verbal noun is learnt **as a word** with each verb on
  `common-verbs` cards (now a prerequisite); the formation patterns are `verbal-nouns-ha` (B1).
  Cloze on the verbal noun of a known verb; describe a picture.

#### `future-za` · A1 · grammar
- **Form:** *zan, za ka, za ki, zai, za ta, za mu, za ku, za su, za a*; written joined or split
  (*za su*/*zasu*) [V computed: FineWeb-2 test split, 2,385 split against 993 joined].
- **Meaning and use:** plans and predictions; the default for "will".
- **Typical errors:** fr, es: reading *za* as a free tense particle and dropping person;
  spelling split/joined either way is accepted.
- **Teach and test:** plans chunk with day names; accept both spellings; productive use in a
  plan message.

#### `negation-ba-ba` · A1 · grammar
- **Form:** discontinuous *ba … ba*; fused completive negatives *ban*, *bai*; the negative
  continuous set *ba na, ba ka, ba kya, ba ya, ba ta, ba ma, ba kwa, ba sa, ba a* (2f, 1pl, 2pl
  spelled differently from the positive set) [I] (verify); *a'a* for no.
- **Meaning and use:** the second *ba* closes the negated stretch, usually at clause end, **except
  after the negative continuous and in negative "have", which take no final *ba*** [I].
- **Typical errors:** en, zh-Hans, hi: omitting the final *ba* where it is needed; all: adding a
  final *ba* after the negative continuous; using the plain continuous pronoun in negation.
- **Teach and test:** fr contrast as a hook; recognition of where the second *ba* falls; typed
  negative answers. Grader rule: a final *ba* after the negative continuous is an error; its
  absence there is not.

#### `stabiliser-ne-ce` · A1 · grammar
- **Form:** *ne* (masculine, plural), *ce* (feminine), clause-final or after a focused phrase;
  tone polar to the preceding syllable (verify) [V-doc: map].
- **Meaning and use:** identification, description, focus; in introductions and answers.
- **Typical errors:** all: agreeing with the speaker's gender instead of the noun's; es, pt-BR,
  fr: putting it before the predicate like a verb.
- **Teach and test:** chunk in introductions, then picture items choosing *ne*/*ce*; tone polarity
  heard only, never scored.

#### `existential-akwai-babu` · A1 · grammar
- **Form:** *akwai* (there is/are), *babu* (there is not; none) [V-doc: map].
- **Meaning and use:** availability in shops, presence, existence; *babu* alone as a short answer.
- **Typical errors:** en, fr: using *akwai* for location of a known thing (use the continuous);
  forgetting *babu* replaces negation entirely.
- **Teach and test:** market role-play with stock pictures; recognition then free answer.

#### `have-da` · A1 · grammar
- **Form:** continuous pronoun + *da* ("be with"); negative *ba* + short pronoun + *da* (*ba ni
  da*, *ba shi da*) with no final *ba*; a negative-continuous variant also occurs (verify) [I].
- **Meaning and use:** possession, family, age-like expressions; no verb "have".
- **Typical errors:** all six have a "have" verb or a dative construction (hi): learners look
  for a verb; all: adding a final *ba* to the negative.
- **Teach and test:** chunk first, then substitution; typed family description; both negative
  variants accepted.

#### `yes-no-questions-ha` · A1 · grammar
- **Form:** statement order, question intonation, *ko* as a tag or at the start; answers *i*,
  *a'a* [V-doc: map; I].
- **Meaning and use:** everyday checks and offers.
- **Typical errors:** fr, es, pt-BR: inversion; en: adding a do-like word; zh-Hans: looking for a
  final particle (only *ko* fits, and not always).
- **Teach and test:** listening item: statement or question; typed question with *ko*; speaking
  is practice only.

#### `question-words-ha` · A1 · grammar
- **Form:** *me, wa, ina, yaushe, yaya, nawa, wane/wace/waɗanne*; usually fronted, with *ne*/*ce*
  [V-doc: map]. Questions about the past use the relative aspect, but at A1 they are learnt as
  whole chunks.
- **Meaning and use:** information questions; the set-switch rule after question words is A2
  (`relative-completive`).
- **Typical errors:** zh-Hans, hi: leaving the word in place (in-situ); all: *ina* where versus
  1sg *ina*.
- **Teach and test:** chunked questions; typed question-word choice; no A1 item tests the
  relative set.

#### `genitive-linker` · A1 · grammar
- **Form:** possessed + *na*/*ta* + possessor, usually shortened to -n (masculine, plural) or -r
  (feminine) on the possessed noun [V-doc: map].
- **Meaning and use:** "X of Y" everywhere: names of places, programmes, institutions.
- **Typical errors:** hi: possessor-first order; en: 's order; all: choosing -n/-r by the
  possessor's gender instead of the possessed noun's.
- **Teach and test:** reading signs and programme titles; build-a-phrase items.

#### `possessive-pronouns-ha` · A1 · grammar
- **Form:** two series by the gender of the thing owned [I] (verify): after masculine and plural
  nouns -na, -nka, -nki, -nsa, -nta, -nmu, -nku, -nsu; after feminine nouns -ta, -rka, -rki,
  -rsa, -rta, -rmu, -rku, -rsu. Independent possessives *nawa, naka, tawa* (re-described today).
- **Meaning and use:** my name, my family; "mine" answers. 1sg -ta (after a feminine noun) and
  3sg feminine -ta look alike: a listening and reading contrast. *nawa* is also "how much",
  separated by context and tone [I] (verify).
- **Typical errors:** the linker agrees with the thing owned (fr, hi transfer helps), the suffix
  with the owner (en his/her helps); the error is mixing the two, or building 1sg on the -r-
  series.
- **Teach and test:** introduction chunk, then family-tree items; typed possessive completions;
  the independent forms in "whose is it" games.

#### `demonstratives-ha` · A1 · grammar
- **Form:** *wannan, waɗannan, wancan, waccan*; short *nan*, *can* after a linked noun
  [V-doc: map].
- **Meaning and use:** pointing in shops; *nan*/*can* also mean here/there.
- **Typical errors:** fr, es: three-way distance expectations; all: forgetting the linked noun
  before short *nan*.
- **Teach and test:** market pointing items; recognition of both positions.

#### `adjectives-and-agreement-ha` · A1 · grammar
- **Form:** gender/number-agreeing adjectives, before the noun with the linker or after it;
  *mai*/*masu* + noun for qualities [V-doc: map].
- **Meaning and use:** description; *mai* constructions are as common as adjectives [I].
- **Typical errors:** zh-Hans, en: no agreement; es, fr: assume after-noun only.
- **Teach and test:** both orders in recognition, the after-noun order in production first.

#### `numbers-with-nouns-ha` · A1 · grammar
- **Form:** noun + number; noun often singular; *guda*; ordinals with linker + number, and
  "first" with *farko* (*na farko*, *ta farko*) (re-described today) [I].
- **Meaning and use:** counting, prices, dates; English numbers common in prices
  [V-doc: map].
- **Typical errors:** all: number-first order; plural noun after the number; building "first"
  from the numeral for one.
- **Teach and test:** market quantities; dictation of prices in both Hausa and English numbers.

#### `basic-prepositions-ha` · A1 · grammar
- **Form:** *a, cikin, daga, zuwa, kan, wajen, da*; *daga* and *cikin* among the top 20 forms
  [V computed: FineWeb-2].
- **Meaning and use:** place, source, goal, accompaniment; many compound prepositions take the
  linker (verify).
- **Typical errors:** es, fr, pt-BR: one-to-one mapping to *a*/*à*/*em*.
- **Teach and test:** picture-placement items; directions role-play.

#### `imperative-ha` · A1 · grammar
- **Form:** bare verb with the command tone pattern; *kada*/*kar* for don't; the softer
  subjunctive form with *ka*/*ki* recognised as a chunk [V-doc: map].
- **Meaning and use:** instructions; bare commands sound abrupt to elders (`polite-requests`).
- **Typical errors:** all: using bare commands to elders; ignoring addressee gender.
- **Teach and test:** A1 mastery evidence is the bare imperative and *kada* in typed items; the
  polite subjunctive request is recognised at A1 and produced from A2 (`subjunctive-ha`,
  `polite-requests`); tone of the bare form heard only.

#### `da-and-kuma` · A1 · grammar
- **Form:** *da* (and, with: nouns), *kuma* (and, also: clauses), *amma*, *ko* [V-doc: map];
  *da*, *kuma*, *amma*, *ko* all in the top 60 forms [V computed].
- **Meaning and use:** basic linking.
- **Typical errors:** en, es, fr: using *da* to join clauses; using *kuma* between nouns.
- **Teach and test:** sort items (noun list vs clause pair); short writing task.

#### `location-with-continuous-ha` · A1 · grammar (added)
- **Form:** continuous pronoun + place word or *a* + place; relative *ke* after *ina* (where)
  [I] (verify).
- **Meaning and use:** where people and things are; Hausa's "be at" without a copula.
- **Typical errors:** es, pt-BR, fr: looking for *estar*/*être*; using *akwai* or *ne* instead.
- **Teach and test:** contrast with `existential-akwai-babu`; picture "where is it" items.

#### `typing-hooked-letters-ha` · A1 · grammar (added)
- **Form:** ɓ ɗ ƙ 'y (ƴ in Niger); b' d' k' fallback; iOS Hausa keyboard and the answer-field
  strip [V-doc: `docs/languages/ha.md` §2.3]. The same apostrophe serves 'y and the glottal stop
  inside words (*a'a*, *jami'a*) [I].
- **Meaning and use:** writing names and messages; plain letters are what most web text uses
  (§3) but Okiri models hooks.
- **Typical errors:** all: typing plain letters by default; using a curly apostrophe that a
  tokeniser splits; dropping the glottal-stop apostrophe.
- **Teach and test:** one keyboard tutorial; typed items accept plain letters in chat style
  except for the pinned hook pairs, and flag them in formal items from B1 (map grading note 2).
  Not a phonology test.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core people, objects and actions; about 300 of the A1 ~1,000-lemma band
  *(judgement)*.
- **Band:** lemma ranks 1–1,000 of the §4 list, plus pinned function words.
- **Each entry carries:** gender, plural (irregulars listed), the sound line when a verified
  source has it, origin tag (Arabic, English, French loans).
- **Teach and test:** picture recognition, then recall; mastery is recall in a sentence frame.

#### `numbers-time` · A1 · vocabulary
- **Scope:** *ɗaya* to *goma*, tens, *ɗari*, *dubu*; naira prices; clock times; English numbers
  as used in prices [V-doc: map].
- **Band:** pinned (numbers are frequent but irregular across corpora).
- **Each entry carries:** sound line where verified; English-number equivalent tagged.
- **Teach and test:** dictation and price listening; both number systems accepted.

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, children, older/younger siblings (separate words), grandparents, maternal
  and paternal relatives [I].
- **Band:** A1 band, pinned kin terms.
- **Each entry carries:** gender, plural, address use (`kin-and-address-terms-ha`).
- **Teach and test:** family tree; older/younger sibling contrast is the key item for en, es,
  fr, pt-BR.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** staples of northern Nigeria and Niger, drinks, meals [V-doc: map].
- **Band:** A1–A2; culture-bound items pinned.
- **Each entry carries:** gender, plural, loan tag.
- **Teach and test:** market and meal pictures; ordering role-play.

#### `home-vocab` · A1 · vocabulary
- **Scope:** house, compound, rooms, furniture, objects.
- **Size target:** ~60 lemmas *(judgement)*.
- **Band:** A1.
- **Each entry carries:** gender, plural, sound line (verified source only).
- **Teach and test:** room pictures; compound layout as cultural note.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colours with feminine and plural forms [V-doc: map].
- **Band:** A1, pinned.
- **Each entry carries:** masculine, feminine, plural forms; ideophone partners noted for B1.
- **Teach and test:** agreement items with gendered nouns.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts; many are also prepositions and idioms (e.g. *kai* head, *baki* mouth)
  [I].
- **Band:** A1.
- **Each entry carries:** gender, plural, the related preposition where one exists.
- **Teach and test:** picture labelling; feeds `health-vocab`.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** everyday and regional garments [V-doc: map].
- **Size target:** ~50 lemmas *(judgement)*.
- **Band:** A1–A2.
- **Each entry carries:** gender, plural; who wears it (cultural note), sound line (verified source only).
- **Teach and test:** picture items; describing an outfit.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** heat, rain, dust, harmattan cold.
- **Size target:** ~40 lemmas *(judgement)*.
- **Band:** A1.
- **Each entry carries:** gender; the season it belongs to, sound line (verified source only).
- **Teach and test:** weather-forecast listening clip.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** market, mosque, church, school, hospital, bus park, shop; sign reading.
- **Band:** A1.
- **Each entry carries:** gender, plural; *ma-…-a* place pattern noted for B2.
- **Teach and test:** sign reading; map items.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** left, right, straight on, near, far, in front, behind, beside [V-doc: map].
- **Band:** A1.
- **Each entry carries:** whether it takes the linker.
- **Teach and test:** route listening; giving directions to a driver.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** jobs with masculine/feminine forms; agent *ma-* pattern [V-doc: map].
- **Band:** A1–A2.
- **Each entry carries:** masculine, feminine, plural; loan tag.
- **Teach and test:** introductions; pattern recognition for *ma-*.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** *Lahadi* to *Asabar*; Gregorian and Islamic months; *damina*, *rani*, cold season
  [I].
- **Band:** pinned.
- **Each entry carries:** origin tag (Arabic); spelling variants (*Jumma'a* apostrophe).
- **Teach and test:** calendar items; arranging a meeting.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** big, small, good, new, old, many; with *mai* alternatives; *kyau* is an abstract
  noun (goodness) used with *mai* or *da*, not an adjective [I].
- **Band:** A1; size target ~25 lemmas *(judgement)*.
- **Each entry carries:** masculine, feminine, plural forms (or "noun" for *kyau*-type words),
  sound line (verified source only).
- **Teach and test:** description items with agreement.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the top ~80 verbs; *yi*, *je*, *zo*, *ce* among the most frequent [I; *yi*, *ce* in
  the top 60 forms, V computed].
- **Band:** A1.
- **Each entry carries:** verbal noun, grade, pre-object form where it differs.
- **Teach and test:** every verb taught with its verbal noun; continuous cloze.

#### `five-vowels-and-length-ha` · A1 · pronunciation
- **Contrast:** five vowel qualities, short and long; length unwritten [V-doc: map].
- **Scoring:** transcript-only today; soft length scoring on authored pairs from alignment
  duration later (map).
- **Minimal-pair families:** short/long final vowels in grammatical pairs; lexical length pairs
  from the verified lexicon only.
- **Teach and test:** listening discrimination; sound line on cards.

#### `tone-awareness-ha` · A1 · pronunciation
- **Contrast:** high, low, falling; lexical and grammatical; unwritten [V-doc: `docs/curriculum/ha.md`, Wikipedia V secondary 8 Dec].
- **Scoring:** never scored at launch; pitch contour shown beside the learner's.
- **Minimal-pair families:** tone-only homographs (the map's *daga* pair); tone of *ne*/*ce*.
- **Teach and test:** odd-one-out listening; zh-Hans learners warned tone is also grammatical.

#### `implosives-b-d` · A1 · pronunciation
- **Contrast:** ɓ, ɗ against b, d.
- **Scoring:** scored (the alignment model writes ɓ ɗ as separate letters; map).
- **Minimal-pair families:** pinned plain/hooked pairs *da*/*ɗa* (and, with / son) and
  *dan*/*ɗan* [I] (verify at a dictionary page); further word-initial pairs from the verified
  lexicon.
- **Teach and test:** hi learners: ɗ is not retroflex; mirror and audio; listening first.

#### `ejectives-k-ts` · A1 · pronunciation
- **Contrast:** ƙ against k; ts against s.
- **Scoring:** scored as for implosives.
- **Minimal-pair families:** pinned plain/hooked pairs *kasa*/*ƙasa* (fail / land) and
  *kafa*/*ƙafa* (establish / foot) [I: AI reviewer A, confirmed by the resolver from memory;
  verify at a dictionary page]; these drive the grading rule in map note 2.
- **Teach and test:** all six lack ejectives; listening, then production with feedback.

#### `glottalised-y` · A1 · pronunciation
- **Contrast:** 'y against y in a small set of frequent words (*'yan*, *'ya*).
- **Scoring:** transcript-only; low priority.
- **Minimal-pair families:** few; taught by word.
- **Teach and test:** spelling items accept 'y, ’y, ƴ (map).

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** Boko letters and digraphs (sh, ts, fy, gw, kw, ky); letter names; the apostrophe
  for the glottal stop inside words (*a'a*), unwritten at word start [I].
- **Scoring:** transcript-only.
- **Minimal-pair families:** none as pairs; letter-sound items (hooked against plain letters).
- **Teach and test:** spell a name aloud; read short written text aloud letter by letter
  (P5 reading aloud; transcript-scored); zh-Hans: pinyin letter values mislead (c, ts).

#### `question-intonation` · A1 · pronunciation
- **Contrast:** statement against yes-no question: downdrift suspended, a final high tone
  raised, and a final low-tone syllable said with a falling contour, so the end sounds
  high-falling rather than rising [I: Newman 2000 from memory] (verify) [V-doc: map].
- **Scoring:** transcript-only; question mark in the transcript is not evidence.
- **Minimal-pair families:** statement/question pairs of the same words, by final tone (high or
  low).
- **Teach and test:** listening: question or statement; imitation with a contour display that
  models the raised high or the falling low, never a generic rise.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting after greetings.
- **Frame by label:** name with *ne*/*ce* or *suna* (name) plus a possessive suffix (verify),
  origin with *daga*, job, languages.
- **Register boundary:** greet first; titles for elders.
- **Teach and test:** guided introduction. Lesson evidence: typed introduction scored by a
  SceneJudge rubric (name, origin, job; frame and register). Feed evidence: clip multiple-choice
  on who someone is and where they are from.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, music, sport preferences.
- **Frame by label:** continuous + *so* as **fixed chunks** at A1 (positive and negative); the
  *so*/*son* grammar is `want-so` (A2).
- **Register boundary:** neutral.
- **Teach and test:** preference survey items with the chunks; short typed post.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** market, shop, keke napep, taxi.
- **Frame by label:** *nawa* questions, demonstratives, bargaining moves, greetings first.
- **Register boundary:** bargaining is expected and polite; greet before asking price.
- **Teach and test:** role-play with Kiri; mastery is completing a purchase task.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** family group chat, short posts.
- **Frame by label:** completive for what you did; *so* for likes.
- **Register boundary:** plain spellings accepted (`informal-messages`).
- **Teach and test:** write a three-line post.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a price, time, place.
- **Frame by label:** numbers, place words; reporting with *ce* (say) deferred to B1.
- **Register boundary:** neutral.
- **Teach and test:** listen and relay in the learner's language or Hausa.

#### `greetings-politeness` · A1 · register
- **Situation:** every encounter opens with a long greeting exchange by time of day, asking
  after health, family, work [V-doc: map].
- **Frame by label:** *sannu* and the morning, afternoon and evening exchanges (chunks
  taken from attested captions only), positive formulaic replies, thanks, leave-taking.
- **Register boundary:** skipping greetings before a request is rude; replies are positive
  regardless of truth.
- **Teach and test:** greeting exchange drills with Kiri; mastery is a full exchange in order.

#### `islamic-everyday-formulas-ha` · A1 · register
- **Situation:** the salaam greeting, God-willing and praise-be formulas in everyday speech.
- **Frame by label:** Arabic-origin formulas as fixed chunks.
- **Register boundary:** understood by all, used by many; never required; respectful handling;
  Christian Hausa speakers use other formulas [I].
- **Recognition only** (added to the map's list by the resolver): mastered on recognition on two
  days; learners may use the formulas, but no item asks for them. Feed evidence: clip
  multiple-choice on what a formula means.

#### `kin-and-address-terms-ha` · A1 · register
- **Situation:** addressing people by title or kin term.
- **Frame by label:** *Malam, Malama, Alhaji, Hajiya, Baba, Inna*; plural *ku* to elders
  (verify).
- **Register boundary:** first names alone to elders are rude [I].
- **Teach and test:** choose the address term for a pictured person.

#### `standard-hausa-awareness` · A1 · register
- **Situation:** meeting variation from the first feed clip.
- **Frame by label:** Kano standard taught; Niger and western forms labelled; plain spellings.
- **Register boundary:** no variety is wrong; the standard is the production model.
- **Recognition only** (added to the map's list by the resolver): awareness card, then
  multiple-choice on labelled clips and plain/hooked spellings.

### A2

#### `relative-completive` · A2 · grammar
- **Form:** *na, ka, kika, ya, ta, muka, kuka, suka, aka* [V-doc: map]; *suka*, *aka* attested
  [V-doc: map, V-att FLEURS]; *suka* in the top 60 forms [V computed]. 1sg, 2sg m and 3sg are
  spelled like the general completive and differ by vowel length (short here) [I] (verify).
- **Meaning and use:** replaces the general completive after question words, focus, relatives
  and in time clauses ("when he came").
- **Typical errors:** all six: keeping *sun*/*an* after a question word or focus; the error
  sounds foreign even when understood.
- **Teach and test:** contrast pairs general/relative in the same story; trigger-spotting items;
  mastery is correct set choice in a fresh question-and-answer.

#### `relative-continuous-ke` · A2 · grammar
- **Form:** *ke* after noun subjects; *nake, kake, kike, yake, take, muke, kuke, suke, ake*
  [V-doc: map; I for the full set]; *ke* in the top 20 forms [V computed].
- **Meaning and use:** continuous in the same triggering contexts; *da ke* "which is" is very
  frequent.
- **Typical errors:** all: *yana* after a question word; reading *ke* as the pronoun *ke* (you,
  feminine), a real homograph.
- **Teach and test:** parallel to `relative-completive`; homograph flagged on tap cards.

#### `subjunctive-ha` · A2 · grammar
- **Form:** *in, ka, ki, ya, ta, mu, ku, su, a*; spelled like several completive forms, separated
  by tone and length (verify) [I].
- **Meaning and use:** after want, ask, permit; hortative let's; after *ya kamata*; polite
  commands; purpose; the second verb after a motion verb in the future or a command (go and
  buy) [I].
- **Typical errors:** es, fr, pt-BR: expect subjunctive only after "that"; en: uses an infinitive
  frame; all: completive on the second verb after a future motion verb.
- **Teach and test:** trigger lists; listening completive/subjunctive pairs
  (`tone-and-length-in-grammar`, now a prerequisite); written items accept the shared spelling.

#### `habitual-kan` · A2 · grammar
- **Form:** *nakan, kakan, kikan, yakan, takan, mukan, kukan, sukan, akan* [I].
- **Meaning and use:** what usually happens; frequency in speech against the continuous is
  unverified (map: verify).
- **Typical errors:** confusion with the preposition *kan* (on), a homograph (*kan* is in the top
  40 forms, mostly as the preposition, [V computed] count only, analysis [I]).
- **Teach and test:** recognition first. Productive evidence at A2: one typed habitual form in a
  routine-description completion (the item names the habitual; elsewhere the continuous is also
  accepted for meaning).

#### `impersonal-an-ake` · A2 · grammar
- **Form:** *an, ana, aka, ake, za a, a* [V-doc: map]; *an*, *aka*, *za* in the top 40 forms
  [V computed].
- **Meaning and use:** "one / someone" subject; Hausa's passive-like voice on signs and in news.
- **Typical errors:** en, fr, es: looking for a passive verb form; translating as "they".
- **Teach and test:** news headline reading; transform a known-agent clause into impersonal.

#### `object-pronouns-ha` · A2 · grammar
- **Form:** *ni, ka, ki, shi, ta, mu, ku, su* after the verb; verb final vowel and tone change by
  grade (verify) [V-doc: map].
- **Meaning and use:** direct objects.
- **Typical errors:** es, fr, pt-BR: placing objects before the verb; all: ignoring the verb's
  pre-object form.
- **Teach and test:** substitution drills on 10 frequent verbs; grade detail deferred to B1.

#### `indirect-object-ma` · A2 · grammar
- **Form:** *mini, maka, miki, masa, mata, mana, muku, musu*; *ma*/*wa* + noun [V-doc: map].
- **Meaning and use:** to/for someone: giving, telling, doing favours.
- **Typical errors:** en, fr: using *zuwa* (to) for recipients.
- **Teach and test:** request frames (`polite-requests`); recognition of the full set.

#### `noun-plurals-ha` · A2 · grammar
- **Form:** about 20 plural classes [V-doc: `docs/curriculum/ha.md`, Wikipedia V secondary 8 Dec]: suffixes, reduplication, internal
  change.
- **Meaning and use:** each noun's plural is learnt; high-frequency irregulars first.
- **Typical errors:** all: adding one suffix to every noun; using the plural after numbers.
- **Teach and test:** plural on every noun card; recognition of plural in reading; recall for
  the top 200 nouns.

#### `definite-reference-n-r` · A2 · grammar
- **Form:** -n/-r marking a noun already mentioned; tone differs from the linker (verify)
  [V-doc: map].
- **Meaning and use:** stories and news; "the X (we mentioned)".
- **Typical errors:** es, fr, pt-BR: over-using it like an article on every noun; en: never
  using it.
- **Teach and test:** recognition in short texts. Productive evidence at A2: a typed cloze adding
  -n/-r to a noun that the text has already mentioned (spelling only; tone not tested). Use over
  long texts is `reference-tracking-long-text-ha` (C1).

#### `focus-fronting-ne-ce` · A2 · grammar
- **Form:** focused phrase first, optional *ne*/*ce*, relative aspect in the rest [V-doc: map].
- **Meaning and use:** answers to wh-questions, contrast, correction.
- **Typical errors:** en: stress only; fr: helped by *c'est … qui*; all: keeping the general
  aspect after the fronted phrase.
- **Teach and test:** question-answer pairs; mastery is correct fronting plus aspect in a fresh
  answer.

#### `relative-clauses-wanda` · A2 · grammar
- **Form:** *wanda, wadda, waɗanda* or *da*; relative aspect inside [V-doc: map]; *wanda* in the
  top 40 forms [V computed].
- **Meaning and use:** describing people and things; frequent in news.
- **Typical errors:** zh-Hans, hi: prenominal relative order; all: general aspect inside.
- **Teach and test:** combine-two-sentences items with labels; reading.

#### `aspect-not-tense-ha` · A2 · grammar
- **Form:** no tense morphology; time words and context set the time [V-doc: map].
- **Meaning and use:** "was doing", "used to", "had done" come from context.
- **Typical errors:** es, fr, pt-BR, hi: looking for past continuous or pluperfect forms.
- **Teach and test:** timeline items; translation-recognition from English.

#### `comparison-fi` · A2 · grammar
- **Form:** verb *fi* (exceed); *mafi* superlative; *kamar* equality [V-doc: map].
- **Meaning and use:** comparing prices, people, places.
- **Typical errors:** all: looking for a comparative adjective form.
- **Teach and test:** market comparisons; mastery is a free comparison.

#### `can-must-modals-ha` · A2 · grammar
- **Form:** *iya* (be able), *dole* (must), *ya kamata* (should) with subjunctive or verbal noun
  [V-doc: map]; *iya* in the top 40 forms [V computed].
- **Meaning and use:** ability, obligation, advice.
- **Typical errors:** en, fr: infinitive frame; forgetting the subjunctive after *dole*.
- **Teach and test:** advice tasks; rule cards.

#### `want-so` · A2 · grammar
- **Form:** continuous + *so*; *son* (linked) before a noun or verbal noun [V-doc: map].
- **Meaning and use:** want, like, love.
- **Typical errors:** all: dropping the linker before the verbal noun.
- **Teach and test:** wishes and preferences.

#### `negative-subjunctive-kada` · A2 · grammar
- **Form:** *kada*/*kar* + subjunctive [V-doc: map].
- **Meaning and use:** don't, warnings, negative wishes.
- **Typical errors:** using *ba … ba* for prohibitions.
- **Teach and test:** sign reading; advice items.

#### `reflexive-kai` · A2 · grammar
- **Form:** *kai* (head) + possessive (*kansa, kanta*); *juna* (each other) [V-doc: map].
- **Meaning and use:** reflexive and emphatic "himself".
- **Typical errors:** confusing *kai* (head, reflexive base) with *kai* (you, masculine).
- **Teach and test:** recognition; short production.

#### `verb-grades-intro` · A2 · grammar
- **Form:** verb families by final vowel and tone; pre-object shapes [V-doc: map].
- **Meaning and use:** learners need the pre-object shape to produce objects correctly.
- **Typical errors:** all: one shape for every context.
- **Teach and test:** meet grades as families on verb cards; full grades at B1.

#### `indefinite-pronouns-ha` · A2 · grammar (added)
- **Form:** *wani, wata, waɗansu/wasu, kowa, komai, ko'ina, kowane, kowace, duk*; negatives with
  *ba … ba* or *babu* [I]; *wani*, *wasu*, *duk* in the top 60 forms [V computed].
- **Meaning and use:** someone, something, everyone, nobody; *wani* also introduces a new referent
  ("a certain").
- **Typical errors:** en, fr: double-negative avoidance leads learners to drop *ba*; es, pt-BR:
  *nadie* transfer is helpful.
- **Teach and test:** "who came? nobody" answer items; recognition of *wani* as a new-referent
  marker in stories.

#### `allative-za-ha` · A2 · grammar (added)
- **Form:** *za* + short object-type pronoun (*ni, ka, ki, shi, ta, mu, ku, su*) + place; spelled
  like the future set (*za ka*) and told apart from it by tone [I: Newman 2000, Jaggar 2001 from
  memory, AI reviewer A and resolver] (verify).
- **Meaning and use:** where someone is heading; the everyday where-are-you-going exchange.
- **Typical errors:** all: using the independent pronoun (*kai*) after *za*; using the future set
  plus *je*/*tafi*, which is understood but not idiomatic in the greeting exchange (verify).
- **Teach and test:** greeting chunk first; recognition beside `future-za`; typed answer naming a
  destination; the future/allative pair is listening-only (`tone-and-length-in-grammar`).

#### `time-frequency-duration-ha` · A2 · grammar (added)
- **Form:** *sau* + number, *kullum*, *tun*, *har*, duration nouns *shekara*, *wata*, *kwana*,
  and *ke nan* [I]; *har* in the top 60 forms [V computed].
- **Meaning and use:** how often, since when, until when, how long.
- **Typical errors:** en: "for" duration frame translated with *don*; fr: *depuis* tense transfer.
- **Teach and test:** routine descriptions; calendar items.

#### `person-nouns-dan-ba-ha` · A2 · grammar (added)
- **Form:** *ɗan* (m), *'yar* (f), *'yan* (pl) + noun; *Ba-…-e*, *Ba-…-iya*, *…-awa* for people
  of a place [I]; *'yan* very frequent, written *'yan* 3,375, *yan* 5,619 and *ƴan* 385 times
  [V computed: FineWeb-2].
- **Meaning and use:** members, natives, small things; many fixed words for occupations and
  groups.
- **Typical errors:** reading *ɗan* literally as "son" every time; plural *'yan* written without
  apostrophe (accepted in chat).
- **Teach and test:** pattern recognition across 20 frequent compounds; ethnonym items.

#### `sai-multifunction-ha` · A2 · grammar (added)
- **Form:** *sai* [V computed: top 40 forms].
- **Meaning and use:** then (stories), only/except, until (leave-taking), must (+ subjunctive).
- **Typical errors:** all: one gloss for every use.
- **Teach and test:** taught by frame; multiple-choice meaning-in-context; mastery is correct
  interpretation in four frames plus one productive "then" in a story.

#### `statives-ha` · A2 · grammar (re-levelled from B1)
- **Form:** -e stative forms with continuous pronoun (seated, standing, lying) [V-doc: map];
  *zaune*, *tsaye*, *kwance* met as words in A1 location talk.
- **Meaning and use:** positions and resulting states.
- **Typical errors:** es, pt-BR: *estar* + participle transfer helpful; en: progressive "sitting"
  translated with the verbal noun.
- **Teach and test:** picture description of postures; typed completion with the stative.
  Re-levelled from B1 to A2 by the resolver (review finding A5).

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** quantities, change, bargaining, transfers, POS agents.
- **Band:** A2 ranks 1,001–2,000 plus pinned money words.
- **Each entry carries:** gender, plural, loan tag (English banking terms).
- **Teach and test:** shop and transfer role-plays.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** buses, motorbikes, keke napep, motor parks, fares.
- **Band:** A2.
- **Each entry carries:** loan tag; gender.
- **Teach and test:** booking and directions tasks.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, pain, pharmacy, clinic.
- **Band:** A2.
- **Each entry carries:** gender; the "feel" verb frame.
- **Teach and test:** pharmacy role-play.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** daily activities, prayer times as time anchors.
- **Band:** A2.
- **Each entry carries:** verbal noun for verbs.
- **Teach and test:** describe a day with the continuous and habitual.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** football, music, films, visits.
- **Band:** A2.
- **Each entry carries:** loan tag.
- **Teach and test:** BBC Hausa sport clip listening.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character, often *mai* + noun.
- **Band:** A2.
- **Each entry carries:** masculine, feminine, plural forms.
- **Teach and test:** describe a picture; avoid sensitive body descriptions.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** emotions; *ji* (feel) and statives [V-doc: map].
- **Band:** A2.
- **Each entry carries:** frame (*ji* + noun, stative, completive state).
- **Teach and test:** reaction items in chat.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** savanna animals, crops, trees, farming.
- **Band:** A2.
- **Each entry carries:** gender, plural.
- **Teach and test:** picture items; folk-tale characters (Gizo the spider) as a hook
  [V-doc: content sources §9].

#### `loanword-layers-ha` · A2 · vocabulary
- **Scope:** Arabic (religion, law, learning), English (Nigeria), French (Niger) loans, and their
  gender assignment.
- **Band:** cross-cutting tag.
- **Each entry carries:** origin tag, gender.
- **Teach and test:** sort-by-origin items; recognition only for French loans.

#### `tone-and-length-in-grammar` · A2 · pronunciation
- **Contrast:** general/relative completive (1sg, 2sg m, 3sg: long against short),
  completive/subjunctive, completive/potential (tone, not length), future/allative, linker
  versus definite -n, and the imperative tone pattern [I] (verify each pair).
- **Scoring:** not scored; listening discrimination only.
- **Minimal-pair families:** one family per contrast above, by person (3sg masculine, 3sg
  feminine, 1sg …), always from the same speaker.
- **Teach and test:** paired audio; mastery per MasteryRule (earn line, recognition on two
  days); the grader's "tests the distinction by listening" (map note 3) uses these families.

#### `two-r-sounds-ha` · A2 · pronunciation
- **Contrast:** retroflex flap (the common r of native words) against apical tap or trill [I:
  Newman 2000 from memory].
- **Scoring:** recognition only; either accepted.
- **Minimal-pair families:** few; taught by word.
- **Teach and test:** es, pt-BR speakers produce the apical r easily, the flap is new; listening
  sort.

#### `diphthongs-ai-au` · A2 · pronunciation
- **Contrast:** *ai*, *au* and their monophthong-like Standard realisations (verify).
- **Scoring:** transcript-only.
- **Minimal-pair families:** none as pairs; taught by word.
- **Teach and test:** listening; fr, es speakers over-articulate the diphthong.

#### `f-and-p-variation` · A2 · pronunciation
- **Contrast:** Standard f often [ɸ], sometimes [p] (free or social variation); western dialects
  keep f where Standard has h in some words (the word for four); loans vary between f and p
  [I] (verify).
- **Scoring:** recognition only; all accepted.
- **Minimal-pair families:** none; dialect pairs by word.
- **Teach and test:** dialect-labelled clips.

#### `palatalised-labialised-consonants-ha` · A2 · pronunciation (added)
- **Contrast:** fy, gy, ky, ƙy, gw, kw, ƙw against plain consonants; s/sh, t/c, z/j, d/j
  alternations before front vowels; geminates against singletons [I] (verify).
- **Scoring:** transcript-only; the digraphs are spelled, so transcript evidence is meaningful.
- **Minimal-pair families:** k/kw and g/gw initial pairs; singleton/geminate medial pairs from
  the verified lexicon.
- **Teach and test:** listening first; alternations recognised when meeting plurals and grade
  forms.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in speech and messages.
- **Frame by label:** *kuma*, *amma*, *sai*, *bayan haka* type sequence chunks, *saboda*, *don
  haka* (verify chunks against captions).
- **Register boundary:** neutral.
- **Teach and test:** short narrative writing.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining, fixing time and place.
- **Frame by label:** subjunctive hortative, *zo* (come), time words, indirect declines.
- **Register boundary:** refusals are softened (`kunya-and-indirectness`).
- **Teach and test:** chat role-play.

#### `online-transactions` · A2 · phrasing
- **Situation:** transfers, airtime and data, deliveries.
- **Frame by label:** impersonal completive for confirmations; English banking loans.
- **Register boundary:** mixing normal here (`english-mixing-ha`).
- **Teach and test:** read a transfer notice; confirm a delivery.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** voice notes, announcements.
- **Frame by label:** the reporting verb *ce* as a **fixed chunk** after the speaker; connectors.
  The reported-speech system is `reported-speech-ce` (B1).
- **Register boundary:** neutral.
- **Teach and test:** listen and summarise in one line; typed summary scored by a SceneJudge
  rubric (main point present).

#### `group-task-language` · A2 · phrasing
- **Situation:** dividing a simple task in a group chat.
- **Frame by label:** hortative subjunctive; asking opinions.
- **Register boundary:** deference to elders in mixed-age groups.
- **Teach and test:** collaborative chat task.

#### `polite-requests` · A2 · register
- **Situation:** asking favours, ordering, asking directions.
- **Frame by label:** *don Allah* (please), subjunctive request (`subjunctive-ha`, now a
  prerequisite), titles, greeting first.
- **Register boundary:** bare imperatives to elders or strangers are rude.
- **Teach and test:** rewrite a bare command politely; typed polite request scored by SceneJudge
  for frame and register.

#### `informal-messages` · A2 · register
- **Situation:** chat, voice notes.
- **Frame by label:** plain letters for hooks, joined/split word division, English words.
- **Register boundary:** accepted in chat-style answers; not in formal items from B1.
- **Teach and test:** read real-style messages; write one.

#### `occasion-and-condolence-formulas-ha` · A2 · register
- **Situation:** condolences, Sallah, Ramadan, weddings, births.
- **Frame by label:** fixed formulas and their expected replies (attested sources only; the map
  flags the condolence formula for verification).
- **Register boundary:** formulas carry religious content; never parodied.
- **Teach and test:** match the formula to the occasion; recognition first.

#### `english-mixing-ha` · A2 · register
- **Situation:** urban Nigerian speech.
- **Frame by label:** English words inside the Hausa frame (pronoun slot, linker, *ne*/*ce*).
- **Register boundary:** accepted, never required; formal items expect Hausa.
- **Teach and test:** spot the English span; grading per map note 4.

### B1

#### `relative-place-time-manner` · B1 · grammar
- **Form:** *inda*, *lokacin da*, *yadda* + relative aspect [V-doc: map]; *yadda* and *lokacin*
  in the top 60 forms [V computed].
- **Meaning and use:** where, when, how clauses; *yadda* opens many news headlines.
- **Typical errors:** general aspect inside; *yadda* read only as "how?".
- **Teach and test:** headline reading; combine-clause items.

#### `complement-cewa` · B1 · grammar
- **Form:** *cewa* (that) after say, think, know [V-doc: map]; *cewa* in the top 20 forms
  [V computed].
- **Meaning and use:** reported content, opinions.
- **Typical errors:** es, fr: expecting a subjunctive after *cewa*; omission is also natural in
  speech (verify).
- **Teach and test:** opinion frames; reading news quotes.

#### `reported-speech-ce` · B1 · grammar
- **Form:** *ce* (say) + quotation; *cewa* for indirect; no backshift [V-doc: map]; *ce* in the
  top 30 forms [V computed].
- **Meaning and use:** direct quotation is the norm in speech and news.
- **Typical errors:** es, fr, en: backshifting aspect; changing pronouns unnecessarily.
- **Teach and test:** relay tasks; mastery is a correct relayed message.

#### `conditional-idan-in` · B1 · grammar
- **Form:** *idan*/*in* + completive (or other sets), consequence in future or subjunctive
  [V-doc: map].
- **Meaning and use:** real conditions, also "when(ever)".
- **Typical errors:** using the future in the if-clause (en "will" transfer is rare, es/fr
  present transfer common).
- **Teach and test:** plan and advice items.

#### `time-clauses-ha` · B1 · grammar
- **Form:** *bayan, kafin, lokacin da, yayin da, tun* + relative aspect where required
  [V-doc: map]; *bayan* in the top 60 forms [V computed].
- **Meaning and use:** sequencing events.
- **Typical errors:** general aspect after *lokacin da*; *kafin* + subjunctive missed (verify).
- **Teach and test:** story ordering; `sequencing-a-story`.

#### `purpose-don-domin` · B1 · grammar
- **Form:** *don*/*domin* + subjunctive or verbal noun; *saboda* because [V-doc: map]; *don* and
  *domin* in the top 60 forms [V computed].
- **Meaning and use:** purpose versus cause; *don* is ambiguous between them by frame.
- **Typical errors:** all: subjunctive missed after purpose *don*.
- **Teach and test:** disambiguate *don* by what follows.

#### `verb-grades-full` · B1 · grammar
- **Form:** grades with meanings: causative -ar/-da, ventive -o, totality -e, undergoing -u, plus
  base grades [V-doc: map; Parsons' numbering, I].
- **Meaning and use:** derive direction, completeness, causation from one root.
- **Typical errors:** all: grade endings treated as tense; wrong pre-object form.
- **Teach and test:** one root, many grades family cards; recognition before production; numbers
  of grades never taught as labels to learners *(judgement)*.

#### `verbal-nouns-ha` · B1 · grammar
- **Form:** the formation system: -wa, -arwa, irregular verbal nouns; linked forms before objects
  [V-doc: map].
- **Meaning and use:** after the continuous, after prepositions, as subjects.
- **Typical errors:** all: plain verb after the continuous; wrong verbal noun guessed by rule.
- **Teach and test:** the frequent verbal nouns are learnt word by word from A1 on
  `common-verbs` cards; B1 teaches the patterns and the linked forms; predict-the-pattern items
  for new verbs.

#### `pluractional-verbs` · B1 · grammar
- **Form:** verbs: partial reduplication, the first consonant-vowel-consonant copied, often with a
  doubled consonant [I]; reduplicated nouns for widespread events (the map's *kashe-kashe* shows
  the noun pattern) [V-doc: map].
- **Meaning and use:** repeated actions, many objects or participants.
- **Typical errors:** reading them as unknown verbs.
- **Teach and test:** recognition first; produce for 10 frequent verbs.

#### `negation-full-ha` · B1 · grammar
- **Form:** negative future, negative focus (*ba … ba ne*, verify), relative-clause negatives,
  impersonal negative, *babu* + verbal noun [V-doc: map].
- **Meaning and use:** negating focus and subordinate clauses correctly.
- **Typical errors:** all: generic *ba … ba* in every context.
- **Teach and test:** contrast table; transformation items.

#### `information-structure-ha` · B1 · grammar
- **Form:** neutral order + general aspect versus fronting + relative aspect [V-doc: map].
- **Meaning and use:** choose by what is new.
- **Typical errors:** focus used everywhere after learners master it at A2.
- **Teach and test:** choose the natural answer to a context question.

#### `potential-aspect-ha` · B1 · grammar (added)
- **Form:** *na, ka, kya, ya, ta, ma, kwa, sa, a*, all long with falling tone [I: Newman 2000
  from memory] (verify). The singular forms are spelled like the completive and differ by tone,
  not length; *kya*, *ma*, *kwa* and *sa* are distinct in writing (*sa* is also the
  negative-continuous *sa*).
- **Meaning and use:** likely or indefinite future, assurances, proverbs [I].
- **Typical errors:** all: hearing it as the completive; reading *sa* as the negative continuous.
- **Recognition only** (map list, resolver): mastered on recognition on two days, by listening
  pairs and reading the distinct plural forms. Production belongs to
  `fine-aspect-mood-choice-ha` (C2, which now has this as a prerequisite).

#### `aspectual-auxiliaries-ha` · B1 · grammar (added)
- **Form:** *riga, taɓa, fara, gama, ci gaba da, dinga/ringa, kusa* + verbal noun or verb [I].
- **Meaning and use:** already, ever, begin, finish, continue, keep on, nearly; the "perfect"
  meanings that the aspect sets do not carry alone.
- **Typical errors:** en, es, fr, pt-BR: trying to express "have ever" with the completive alone.
- **Teach and test:** experience questions; frames per auxiliary.

#### `indirect-questions-ha` · B1 · grammar (added)
- **Form:** *ko* (whether); question word + relative aspect embedded [I]; *ko* in the top 30
  forms [V computed].
- **Meaning and use:** I don't know whether, ask who.
- **Typical errors:** keeping question intonation; general aspect after the embedded word.
- **Teach and test:** mediation items (`checking-understanding`); transform direct into indirect.

#### `discourse-particles-ha` · B1 · grammar (added)
- **Form:** *dai, fa, kuwa, ma, kam, ai, ashe, wai, to* [I]; *dai* in the top 60 forms
  [V computed].
- **Meaning and use:** stance, insistence, contrast, surprise; *wai* marks hearsay.
- **Typical errors:** over-use once learnt; ignoring *wai* and reporting hearsay as fact.
- **Teach and test:** recognition of all with clip context (feed: clip multiple-choice on the
  particle's force). Productive evidence at B1: *dai*, *fa* or *to* in a typed chat reply passed
  by SceneJudge. The others are produced in `hedging-and-nuance` (B2, *wai*) and
  `irony-and-understatement` (C1, *fa*, *dai*), which now list this concept as a prerequisite.
  Attested-caption examples only.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** workplace, school, Islamic school, university, exams.
- **Band:** B1 ranks 2,001–3,000.
- **Each entry carries:** loan tag, gender, plural.
- **Teach and test:** CV and timetable tasks.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phones, apps, internet; Hausa coinages and English words.
- **Band:** B1; English spans counted separately (§4).
- **Each entry carries:** coinage and loan side by side.
- **Teach and test:** both accepted; recognition of BBC-style coinages.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, compounds, utilities, neighbours.
- **Band:** B1.
- **Each entry carries:** gender, plural.
- **Teach and test:** complaint and enquiry tasks.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** forms, ID, voter cards, offices, fees.
- **Band:** B1.
- **Each entry carries:** loan tag.
- **Teach and test:** form reading.

#### `false-friends` · B1 · vocabulary
- **Scope:** loans whose meaning shifted, keyed by en, fr, Arabic (hi/Urdu speakers).
- **Band:** by item.
- **Each entry carries:** source word, Hausa meaning, warning.
- **Teach and test:** contrast cards; only verified items.

#### `ideophones-and-intensifiers` · B1 · vocabulary
- **Scope:** adjective-specific ideophones and general intensifiers (*sosai*) [V-doc: map];
  size target ~10 intensifiers and ~30 ideophones *(judgement)*.
- **Band:** pinned; many ideophones are rare individually.
- **Each entry carries:** the word it collocates with; sound line essential (tone and length are
  part of their effect), from a verified source only.
- **Teach and test:** recall (typed) required for *sosai* and the commonest intensifiers;
  ideophones are recognised (match ideophone to adjective). Attested items only.

#### `titles-and-emirate-vocab` · B1 · vocabulary
- **Scope:** *Sarki, Waziri, Galadima, Hakimi, Mai Gari*, Islamic titles [V-doc: map].
- **Band:** pinned; frequent in news and drama.
- **Each entry carries:** role description, neutral gloss.
- **Teach and test:** news reading; neutral, non-political framing.

#### `connected-speech-ha` · B1 · pronunciation
- **Contrast:** pronoun + aspect fusion, word run-together, final vowel shortening in fast
  speech [I].
- **Scoring:** transcript-only.
- **Minimal-pair families:** none as word pairs; taught by phrase and clip.
- **Teach and test:** slow/normal speed pairs; dictation with tolerance for joined spellings.

#### `dialect-accent-recognition-ha` · B1 · pronunciation
- **Contrast:** Kano, Katsina, Sokoto, Zaria, Niger, L2 Hausa.
- **Scoring:** recognition only.
- **Minimal-pair families:** none as word pairs; taught by phrase and clip.
- **Teach and test:** labelled clips; "which region?" is not tested, understanding is.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** holding the floor, softening, stalling.
- **Frame by label:** *to, wato, ai, dai* and similar (attested captions only); builds on
  `discourse-particles-ha` (now a prerequisite).
- **Register boundary:** informal speech; sparse in news.
- **Teach and test:** recognition in clips; recall by choosing and typing the filler in a guided
  chat turn.

#### `idioms` · B1 · phrasing
- **Situation:** everyday fixed expressions.
- **Frame by label:** attested captions only (map grading note 6).
- **Register boundary:** mostly informal.
- **Teach and test:** meaning-in-context items.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling an event or plot.
- **Frame by label:** completive, *sai* (then), time clauses, relative aspect.
- **Register boundary:** neutral.
- **Teach and test:** picture-story retell. Lesson evidence: a typed six-event story scored by a
  SceneJudge rubric (order markers, completive and relative aspect). Feed evidence: clip
  multiple-choice on event order.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and supporting a view.
- **Frame by label:** think-verbs + *cewa*, "in my view" chunks.
- **Register boundary:** direct disagreement with elders avoided.
- **Teach and test:** comment on a clip.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why.
- **Frame by label:** *saboda, don, domin*, result chunks.
- **Register boundary:** neutral.
- **Teach and test:** cause-effect writing.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** reporting a problem, asking for a fix.
- **Frame by label:** greeting first, polite subjunctive, indirect framing.
- **Register boundary:** blunt complaints lose face.
- **Teach and test:** role-play with a landlord or shop.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** plans, hopes.
- **Frame by label:** future, *so*, the God-willing formula (optional).
- **Register boundary:** formula optional for all learners.
- **Teach and test:** talk about next year.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comments on posts and videos.
- **Frame by label:** reactions, questions, clarifications.
- **Register boundary:** plain spellings accepted.
- **Teach and test:** reply to a real-style comment.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a news item.
- **Frame by label:** reported speech, impersonal.
- **Register boundary:** neutral.
- **Teach and test:** summary in Hausa or the learner's language.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming details.
- **Frame by label:** yes-no questions, *ko* tag, indirect questions.
- **Register boundary:** neutral.
- **Teach and test:** clarification role-play.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a Hausa-speaking elder and a visitor.
- **Frame by label:** reported speech, titles.
- **Register boundary:** respect markers kept when relaying.
- **Teach and test:** three-turn mediation task.

#### `formal-register` · B1 · register
- **Situation:** news, offices, public speech.
- **Frame by label:** titles, Arabic-origin formal words, full forms.
- **Register boundary:** less English mixing.
- **Teach and test:** register-sort items.

#### `kunya-and-indirectness` · B1 · register
- **Situation:** modesty and restraint in family and public life.
- **Frame by label:** name avoidance for some relatives, indirect refusals (verify details).
- **Register boundary:** learners recognise indirect "no"; not asked to perform avoidance.
- **Recognition only** (added to the map's list by the resolver): mastered by interpreting
  indirect answers in clips (multiple-choice), on two days.

#### `formal-letter-conventions-ha` · B1 · register
- **Situation:** applications, requests, complaints.
- **Frame by label:** opening and closing formulas (attested models only).
- **Register boundary:** formal; hooks expected.
- **Teach and test:** complete a letter template.

### B2

#### `headline-news-style-ha` · B2 · grammar
- **Form:** subject + completive headlines, *Yadda* + clause, question headlines, quoted speaker
  after a dash; impersonal and verbal-noun style [V-doc: map].
- **Meaning and use:** reading BBC, VOA, DW, Aminiya headlines; FineWeb-2 Hausa is dominated by
  such sites [V computed: top domains legit, leadership, bbc, voahausa, dw].
- **Typical errors:** reading a headline completive as past only; missing the impersonal subject.
- **Teach and test:** headline-to-gist items; headline writing from a summary.

#### `counterfactual-da` · B2 · grammar
- **Form:** *da* (had) in both clauses [V-doc: map] (verify).
- **Meaning and use:** unreal past, regrets.
- **Typical errors:** confusing counterfactual *da* with *da* (and, with), the commonest word
  [V computed: rank 1].
- **Teach and test:** regret frames; recognition in drama clips.

#### `concessive-ko-da-yake` · B2 · grammar
- **Form:** *ko da yake*, *duk da cewa*, *ko da* [V-doc: map]; spelled *ko da yake* 95 and
  *koda yake* 27 times [V computed: FineWeb-2].
- **Meaning and use:** although, even if.
- **Typical errors:** stacking with *amma* as in some L1s (acceptable in speech, verify).
- **Teach and test:** argumentative writing; both spellings accepted.

#### `relatives-with-resumptives` · B2 · grammar
- **Form:** resumptive pronouns for object, possessor and preposition gaps [V-doc: map].
- **Meaning and use:** complex relatives in news and formal speech.
- **Typical errors:** en, fr, es: leaving the gap empty after prepositions.
- **Teach and test:** sentence-combining with labels; reading.

#### `formal-impersonal-ha` · B2 · grammar
- **Form:** impersonal and grade-7 forms [V-doc: map].
- **Meaning and use:** reports and announcements.
- **Typical errors:** translating grade 7 as active.
- **Teach and test:** report reading; transformation.

#### `topic-and-word-order-ha` · B2 · grammar
- **Form:** fronted topic, contrastive *kuwa*, topic + focus combinations [V-doc: map].
- **Meaning and use:** long sentences in talk radio and debate.
- **Typical errors:** treating topic like focus (changing the aspect set).
- **Teach and test:** contrast topic/focus pairs; listening.

#### `reduplication-ha` · B2 · grammar
- **Form:** full and partial reduplication in nouns, adjectives, adverbs [V-doc: map].
- **Meaning and use:** variety, distribution, intensity.
- **Typical errors:** reduplicating everything; misreading as stutter in transcripts.
- **Teach and test:** recognition; produce frequent patterns.

#### `adjectival-participles-ha` · B2 · grammar (added)
- **Form:** -aCCe (m), -aCCiya (f), -aCCu (pl) patterns on verb roots [I] (verify).
- **Meaning and use:** resulting states: cooked, written, broken; signs, recipes, descriptions.
- **Typical errors:** confusing with statives; wrong gender form.
- **Teach and test:** recognition of the pattern; produce for 10 frequent verbs.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** broadcast and online news vocabulary.
- **Band:** B2 ranks 3,001–5,000; the FineWeb-2 list over-ranks these, so they are capped in
  earlier bands (§4).
- **Each entry carries:** formal/everyday register tag.
- **Teach and test:** news listening.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** government, states, elections, security, humanitarian terms; neutral wording.
- **Band:** B2; *jihar*, *kasar*, *shugaban* are top-60 forms [V computed] but taught at B2 for
  meaning depth, recognised earlier *(judgement)*.
- **Each entry carries:** neutral gloss; sensitivity flag.
- **Teach and test:** news reading; no partisan items.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** trade, prices, fuel, farming, livestock, jobs.
- **Band:** B2.
- **Each entry carries:** loan tag.
- **Teach and test:** market report listening.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** drought, desertification, floods, health campaigns.
- **Band:** B2.
- **Each entry carries:** coinage versus loan.
- **Teach and test:** report summary.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** Kannywood, song, praise singing, fiction genres.
- **Band:** B2.
- **Each entry carries:** genre definition.
- **Teach and test:** film review reading.

#### `word-building` · B2 · vocabulary
- **Scope:** agent *ma-…-i*, place *ma-…-a*, instrument *ma-…-i*, abstract -ci, -anci, -ntaka
  [V-doc: map].
- **Band:** derivational families across bands.
- **Each entry carries:** root link.
- **Teach and test:** derive-the-word items from known roots.

#### `arabic-loan-layer-ha` · B2 · vocabulary
- **Scope:** Arabic-origin vocabulary of religion, law, learning, administration.
- **Band:** B2.
- **Each entry carries:** origin, native near-synonym, register.
- **Teach and test:** register choice items; hi/Urdu speakers' transfer checked.

#### `focus-prosody-ha` · B2 · pronunciation
- **Contrast:** pitch on focused phrase; list and continuation melodies [V-doc: map].
- **Scoring:** not scored; contour display.
- **Minimal-pair families:** none as word pairs; taught by phrase and clip.
- **Teach and test:** listening: which word is focused.

#### `downdrift-and-tone-in-speech` · B2 · pronunciation
- **Contrast:** downdrift across a phrase; grammatical tone/length at normal speed.
- **Scoring:** not scored.
- **Minimal-pair families:** none as word pairs; taught by phrase and clip.
- **Teach and test:** normal-speed discrimination of pronoun sets.

#### `argument-connectors` · B2 · phrasing
- **Situation:** building arguments.
- **Frame by label:** moreover, however, in addition, consequently connectors (attested chunks).
- **Register boundary:** formal speech and writing.
- **Teach and test:** structured paragraph.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and contrasting.
- **Frame by label:** `concessive-ko-da-yake` forms, *amma*.
- **Register boundary:** neutral to formal.
- **Teach and test:** argument writing.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** group discussions.
- **Frame by label:** inviting views, building on them.
- **Register boundary:** turn order by seniority in mixed-age groups [I].
- **Teach and test:** moderated chat task.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** perhaps, it seems; *wai* hearsay (from `discourse-particles-ha`, now a
  prerequisite); *kila*/*watakila* type adverbs (verify).
- **Register boundary:** hedging is expected with elders.
- **Teach and test:** rewrite a blunt claim; typed rewrite scored by SceneJudge for hedge and
  register.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group work online.
- **Frame by label:** linking contributions, repairing misunderstandings.
- **Register boundary:** mixed spelling accepted.
- **Teach and test:** shared-task chat.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing with elders and people of rank.
- **Frame by label:** titles, hedges, indirect framing.
- **Register boundary:** face protection central (`kunya-and-indirectness`).
- **Teach and test:** role-play; mastery is disagreement without a bare negative.

#### `reformulating` · B2 · phrasing
- **Situation:** not understood.
- **Frame by label:** *wato* (that is), paraphrase.
- **Register boundary:** neutral.
- **Teach and test:** explain a word another way.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on complex arguments.
- **Frame by label:** reported speech, connectors.
- **Register boundary:** neutral.
- **Teach and test:** summarise a talk-radio segment.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** extended argument.
- **Frame by label:** introduction, development, conclusion connectors.
- **Register boundary:** formal.
- **Teach and test:** short essay or voice note.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb + noun pairs, many with *yi* and *sa* [V-doc: map]; *yi* and *sa* in
  the top 60 forms [V computed].
- **Frame by label:** *yi* + noun, *sa* + noun.
- **Register boundary:** neutral.
- **Teach and test:** collocation matching; productive use.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, proposals, emails.
- **Frame by label:** formal openings, impersonal, hooks expected.
- **Register boundary:** little English mixing.
- **Teach and test:** formal email task.

#### `dialect-lexical-differences-ha` · B2 · register
- **Situation:** words differing by Kano, western, Niger usage.
- **Frame by label:** labelled pairs; Niger French loans.
- **Register boundary:** all accepted.
- **Teach and test:** recognition items.

#### `code-switching-awareness-ha` · B2 · register
- **Situation:** where mixing fits.
- **Frame by label:** urban talk and tech versus news and sermons.
- **Register boundary:** formal items expect Hausa.
- **Teach and test:** judge register appropriateness of clips.

#### `respect-and-court-register-ha` · B2 · register
- **Situation:** addressing emirs, elders, superiors.
- **Frame by label:** long-life wish formulas, praise epithets (attested only; the map flags its
  example for verification).
- **Register boundary:** recognised, not parodied; learners may use the formulas.
- **Recognition only** (added to the map's list by the resolver): recognition in drama and news
  clips on two days.

### C1

#### `reference-tracking-long-text-ha` · C1 · grammar
- **Form:** -n/-r, demonstratives, pronouns across sentences; ellipsis of repeated nouns, verbs
  and independent pronouns where context supplies them [V-doc: map; I].
- **Meaning and use:** clarity and cohesion in long texts (G28).
- **Typical errors:** repeating full nouns; ambiguous *shi*/*ta*; leaving out what the reader
  cannot recover.
- **Teach and test:** edit a paragraph for reference and ellipsis (typed); feed: clip
  multiple-choice on who or what a pronoun refers to.

#### `literary-word-order-ha` · C1 · grammar
- **Form:** fronting, inversion in prose, song, oratory [V-doc: map].
- **Meaning and use:** literary and oral art.
- **Typical errors:** misreading inverted subject and object.
- **Teach and test:** recognition with PD texts (Rattray 1913, verify spelling).

#### `formal-verbal-noun-style` · C1 · grammar
- **Form:** verbal nouns and impersonals in official prose [V-doc: map].
- **Meaning and use:** statements, reports, academic writing.
- **Typical errors:** over-nominalising informal speech.
- **Teach and test:** rewrite informal into formal.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** academic and specialised vocabulary.
- **Band:** C1 ranks 5,001–7,000 plus domain lists.
- **Each entry carries:** coinage versus loan; register.
- **Teach and test:** reading academic Hausa (Wikipedia, CC BY-SA, reading only).

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** *karin magana* and allusions; attested sources only (Rattray, Robinson, captions).
- **Band:** item-based.
- **Each entry carries:** source citation; literal and figurative gloss.
- **Teach and test:** meaning-in-context; no invented proverbs.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** native, Arabic-origin, English-origin near-synonyms.
- **Band:** C1.
- **Each entry carries:** register and connotation notes.
- **Teach and test:** choose-the-word items.

#### `song-and-praise-genres-vocab` · C1 · vocabulary
- **Scope:** *waƙa*, *kirari*, praise singers, religious song [V-doc: map].
- **Band:** item-based.
- **Each entry carries:** genre definition.
- **Teach and test:** genre identification from clips.

#### `youth-slang-ha` · C1 · vocabulary
- **Scope:** youth slang and Hausa-English mixes; recognition only.
- **Band:** attested only; refreshed from the pool.
- **Each entry carries:** date seen, region, offensiveness flag.
- **Teach and test:** recognition only.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, doubt, emphasis; expressive lengthening.
- **Scoring:** not scored.
- **Minimal-pair families:** none as word pairs; taught by phrase and clip.
- **Teach and test:** identify attitude in clips.

#### `fast-colloquial-speech-ha` · C1 · pronunciation
- **Contrast:** fast, overlapping speech in drama and talk radio.
- **Scoring:** comprehension only.
- **Minimal-pair families:** none as word pairs; taught by phrase and clip.
- **Teach and test:** gist and detail questions at full speed.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** persuading and countering.
- **Frame by label:** argument connectors, hedges, rhetorical questions.
- **Register boundary:** respect for seniority.
- **Teach and test:** typed argument turns in a Talk/Text scene scored by a SceneJudge rubric
  (claim, counter, connector, register); feed: clip multiple-choice on a speaker's position.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining proverbs, songs, customs to outsiders.
- **Frame by label:** paraphrase, background.
- **Register boundary:** respectful handling of religion.
- **Teach and test:** explain a proverb to a newcomer.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** fluent conversation with idioms.
- **Frame by label:** attested idioms.
- **Register boundary:** informal to neutral.
- **Teach and test:** SceneJudge criterion "an attested idiom used in a fitting slot" in a
  Text scene; feed: tap-card recall of idioms met in clips.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** indirect criticism.
- **Frame by label:** understatement, particles (*fa*, *dai*, from `discourse-particles-ha`, now
  a prerequisite).
- **Register boundary:** easily misread; recognition first.
- **Teach and test:** interpret clips (multiple-choice); recall by typing the softened version
  of a blunt line, scored by SceneJudge.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group.
- **Frame by label:** open questions, summaries.
- **Register boundary:** seniority norms.
- **Teach and test:** facilitation task.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** *tatsuniya* and anecdotes.
- **Frame by label:** opening and closing formulas (from PD collections, quoted not invented),
  completive narrative, *sai*.
- **Register boundary:** oral art; audience participation.
- **Teach and test:** retell a PD tale.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining sources.
- **Frame by label:** reported speech, connectors.
- **Register boundary:** formal.
- **Teach and test:** synthesis writing.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** Kannywood comedy, conversation.
- **Frame by label:** puns often depend on tone/length homographs (`tone-and-length-in-grammar`,
  now a prerequisite).
- **Register boundary:** some humour is ethnic or religious; recognition only for those.
- **Teach and test:** explain a joke (multiple-choice on the double meaning); recall by choosing
  the word that makes the pun.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long written texts.
- **Frame by label:** connectors, reference, paragraphing.
- **Register boundary:** formal.
- **Teach and test:** edit for cohesion.

#### `register-switching` · C1 · register
- **Situation:** formal, everyday and mixed Hausa.
- **Frame by label:** lexical and mixing choices.
- **Register boundary:** situation-led.
- **Teach and test:** same message in two registers.

#### `online-tone-and-register` · C1 · register
- **Situation:** platforms and audiences.
- **Frame by label:** spelling choices, formality.
- **Register boundary:** platform norms.
- **Teach and test:** adapt a post.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults, curses, taboo.
- **Frame by label:** recognition only; strength scale.
- **Register boundary:** learners told not to use.
- **Teach and test:** recognition only; no list shown out of context.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** novels, market literature (*littattafan soyayya*, verify term), editorials,
  broadcast news.
- **Frame by label:** genre markers.
- **Register boundary:** formal written.
- **Teach and test:** genre identification.

#### `religious-register-recognition-ha` · C1 · register
- **Situation:** sermons, tafsir, religious programmes.
- **Frame by label:** quoted Arabic, formal Hausa.
- **Register boundary:** recognition only; respectful.
- **Teach and test:** gist of a religious programme segment.

### C2

#### `praise-epithet-and-verse-recognition` · C2 · grammar
- **Form:** praise epithets, verse word order and forms [V-doc: map].
- **Meaning and use:** recognition and analysis only.
- **Typical errors:** literal reading of epithets.
- **Teach and test:** recognition only (FE-21 exemption requested in the map).

#### `ajami-and-older-texts-recognition` · C2 · grammar
- **Form:** Ajami as history; older Boko spellings, archaic forms [V-doc: map].
- **Meaning and use:** recognition only; Ajami script not taught.
- **Typical errors:** reading old spellings with modern values.
- **Teach and test:** recognition only; Rattray 1913 has Ajami and romanised text
  [V-doc: content sources §9].

#### `fine-aspect-mood-choice-ha` · C2 · grammar
- **Form:** all TAM sets, focus, the potential (produced here; recognised from B1) and the
  rhetorical aspect (recognition) [I].
- **Meaning and use:** exact stance and emphasis.
- **Typical errors:** near-native slips under pressure.
- **Teach and test:** contrast sets in nuanced contexts; typed production of the potential in an
  assurance or proverb slot; production under time pressure in Text scenes.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** social meaning of near-synonyms and loans.
- **Band:** C2.
- **Each entry carries:** connotation notes.
- **Teach and test:** connotation judgements.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literary, archaic, courtly, poetic vocabulary.
- **Band:** ranks 7,001–10,000+ and PD texts.
- **Each entry carries:** source, register.
- **Teach and test:** reading PD texts.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** pitch, length, timing for fine meaning.
- **Scoring:** not scored.
- **Minimal-pair families:** none as word pairs; taught by phrase and clip.
- **Teach and test:** contrastive readings.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** Kano, Sokoto, Katsina, Zaria, Bauchi, Niger, Ghana zongo, L2.
- **Scoring:** recognition only.
- **Minimal-pair families:** none as word pairs; taught by phrase and clip.
- **Teach and test:** comprehension across accents.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to proverbs and songs.
- **Frame by label:** attested sources only.
- **Register boundary:** cultural depth.
- **Teach and test:** explain an allusion.

#### `building-consensus` · C2 · phrasing
- **Situation:** complex group decisions.
- **Frame by label:** summarising, proposing, conceding.
- **Register boundary:** seniority norms.
- **Teach and test:** multi-party Text scene; SceneJudge rubric scores summary, proposal and
  concession turns; feed: clip multiple-choice on what was agreed.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, irony of a text.
- **Frame by label:** analytical vocabulary.
- **Register boundary:** formal.
- **Teach and test:** analyse a news piece.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise degree and qualification.
- **Frame by label:** intensifiers, ideophones, hedges.
- **Register boundary:** all.
- **Teach and test:** precision rewrites.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reviews, reports, speeches, sermons, lyrics.
- **Frame by label:** genre markers.
- **Register boundary:** genre-specific.
- **Teach and test:** typed short text in a named genre scored by a SceneJudge rubric (genre
  markers present); feed: clip multiple-choice on the genre.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** calming conflict online.
- **Frame by label:** hedges, apologies, religious formulas where natural.
- **Register boundary:** face-saving.
- **Teach and test:** de-escalation task.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring around a difficulty.
- **Frame by label:** *wato*, paraphrase.
- **Register boundary:** all.
- **Teach and test:** SceneJudge criterion "a repair or paraphrase that keeps the meaning" in a
  Text scene; feed: clip multiple-choice on what a speaker's repair changed.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what accents, mixing, Arabic-heavy speech and slang signal.
- **Frame by label:** variation awareness.
- **Register boundary:** no stereotyping in content.
- **Teach and test:** clip multiple-choice on what a variety or mix signals in context; typed
  register choice for a stated audience, scored by SceneJudge.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** legislative, legal, diplomatic Hausa.
- **Frame by label:** formal impersonal, Arabic and English legal terms.
- **Register boundary:** formal.
- **Teach and test:** read official texts.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** Hausa and non-Hausa Nigerians, Nigeria and Niger, Muslim and Christian speakers.
- **Frame by label:** explanation, reframing.
- **Register boundary:** respect and neutrality.
- **Teach and test:** mediation task.

---

## §3 Pronunciation, tone and phoneme notes

All claims [I] unless tagged; the map's "Pronunciation inventory notes" are the base [V-doc].

**Consonants.** Plain stops b d g k (and kw, ky, gw, gy), c and j (palato-alveolar), f (often
bilabial [ɸ], sometimes [p]; western dialects keep f where Standard has h in some words), s z
sh, t, h, m n, l, r (two: a retroflex flap and an apical tap or trill), w y, and a phonemic
glottal stop, written with an apostrophe inside words (*a'a*) and unwritten at word start. Glottalic set: implosives ɓ ɗ, ejective ƙ (with ƙw, ƙy), ts (ejective,
described as [sʼ] or [tsʼ]), glottalised 'y. Palatalisation alternations (s/sh, t/c, z/j, d/j)
appear before front vowels in plurals, feminines and grade forms. Geminates are contrastive
and written double (verify).

**Vowels.** a e i o u, each short or long; long vowels mostly in open syllables; final vowel
length carries grammar (pronoun sets, verb grades). Diphthongs ai, au.

**Tone.** High, low, falling (high-low on one syllable); no rising tone in the standard. Lexical
and grammatical. Downdrift lowers successive highs after a low; a yes-no question suspends it,
raises a final high tone and gives a final low-tone syllable a falling contour, so the end
sounds high-falling, not rising (verify) [I: Newman 2000 from memory]. The stabiliser *ne*/*ce* has polar tone (opposite to the previous
syllable). **None of this is written in Boko.**

**Hard contrasts per native language.**

| Native | Hardest | Advantage |
|---|---|---|
| en | ejectives, implosives, length, tone, flap r | — |
| es | ejectives, implosives, length, tone, the retroflex flap | five vowels; the apical tap/trill r |
| zh-Hans | glottalic consonants, length, grammatical tone; voiced stops | tone awareness |
| hi | ejectives; ɗ is not retroflex ड; length is familiar but distribution differs | vowel length; breathy/voiced series |
| pt-BR | vowel reduction and nasal vowels to suppress; glottalics; tone | — |
| fr | length, tone, ejectives, implosives, h | — |

**Connected speech.** Pronoun + aspect fusion (*za su*/*zasu*), shortening of long vowels in
fast speech, run-together function words; Okiri's dictation tolerates joined spellings.

**Intonation.** Question raising, focus pitch, list and continuation melodies, expressive
lengthening (B2–C2 concepts).

**Script–sound mapping.** Boko is close to phonemic for consonants once the hooked letters and
digraphs are known; it hides tone, length and the two r sounds. Real text drops hooks heavily:
in FineWeb-2 `hau_Latn` (test split), word families seen with a hook somewhere also appear plain
in **83.5%** of their tokens when families whose plain form is three letters or fewer are
excluded (221,637 plain against 43,650 hooked), and 90.6% if those short families are
included; the latter is inflated by homographs such as *da*/*ɗa* [V computed]. Examples:
*kasar* 6,542 against *ƙasar* 659; *dan* 4,844 against *ɗan* 1,170 [V computed]. Web text is
therefore worse than FLEURS (56.5% plain [V-doc: map, counted 8 Dec]) and needs the hook restorer before counting.

**ASR and TTS.**
- ASR: Omnilingual `hau_Latn` writes ɓ ɗ ƙ as separate letters [V-doc: map, counted 8 Dec]; it is the planned
  alignment model; transcripts of plain-spelled captions need restoration.
- TTS: send standard spelling with hooks; never sound-line marks unless the vendor documents
  them (`docs/languages/ha.md` §2.3 [V-doc]).
- Neither recognises tone reliably; tone is never scored at launch; length is scored softly on
  authored pairs only (map).

**Segmenter note.** The apostrophe serves both 'y and the glottal stop (*a'a*, *jami'a*); the
segmenter keeps it as a letter in both cases (§4.3).

**The pronunciation card must show:** standard spelling with hooks; the sound line (grave for
low, circumflex for falling, macron for long) only for forms from a verified marked source; the
target pitch contour beside the learner's (for questions, a raised final high or a falling final
low, never a generic rise); a hooked-consonant feedback line (ɓ ɗ ƙ ts 'y)
for all six native languages; a dialect label on any non-Kano reference audio.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: FineWeb-2 `hau_Latn` (licence checked at the source today)

- **What:** Hugging Face FineWeb-2, config `hau_Latn` (Hausa, Latin script), web text filtered
  from Common Crawl with GlotLID language ID. Train split one parquet file of 591,066,003 bytes;
  test split 6,027,145 bytes [V: Hugging Face file listing, 9 Dec 2026]. The map's brief gives
  273.4M words for the language [V-doc: `african-languages.md` via `docs/languages/ha.md`].
- **Licence (read today, 9 December 2026):** the dataset card states
  `license: odc-by` and "The dataset is released under the **Open Data Commons Attribution
  License (ODC-By) v1.0** … The use of this dataset is also subject to CommonCrawl's Terms of
  Use." [V: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2, README.md "Licensing
  Information"].
- **ODC-By 1.0 wording (read today at https://opendatacommons.org/licenses/by/1-0/):**
  - §3.1: "These rights explicitly include commercial use, and do not exclude any field of
    endeavour."
  - Definition of Convey: "Conveying does not include interaction with a user through a
    computer network, or creating and Using a Produced Work, where no transfer of a copy of the
    Database or a Derivative Database occurs."
  - §4.2: "If You Publicly Convey this Database, any Derivative Database, or the Database as
    part of a Collective Database, then You must: a. Do so only under the terms of this
    License; b. Include a copy of this License or its Uniform Resource Identifier (URI) …"
  - §4.3: "if you Publicly Use a Produced Work, You must include a notice … The following text
    will satisfy notice under Section 4.3: Contains information from DATABASE NAME which is made
    available under the ODC Attribution License."
- **Common Crawl terms (read today at https://commoncrawl.org/terms-of-use):** "BY USING THE
  CRAWLED CONTENT, YOU AGREE TO RESPECT THE COPYRIGHTS AND OTHER APPLICABLE RIGHTS OF THIRD
  PARTIES IN AND TO THE MATERIAL CONTAINED THEREIN", and CC "strongly recommends that you obtain
  the advice of legal counsel before making any use, including commercial use". Okiri uses
  counts, never the text: no sentence from FineWeb-2 is stored in content or shown to learners.
- **Why this one** *(judgement)*: it is the largest Hausa corpus whose licence is permissive,
  commercial and verified at the source today; FLEURS (CC BY 4.0) is too small for ranks past
  ~2,000 (48,365 tokens [V-doc: map, counted 8 Dec]); Leipzig could not be verified; Wiktionary is share-alike and
  not a frequency source.
- **Measured today on the test split** [V computed, `python3 -I` over the parquet, NFC,
  lower-cased, letter-run tokens keeping internal apostrophes]: 5,579 documents, 2,420,415
  tokens, 76,605 word-form types; the top 100 forms cover 44.4% of tokens, the top 500 64.8%,
  the top 1,000 73.6% (forms, not lemmas). The top domains are news sites (hausa.legit.ng 719
  documents, hausa.leadership.ng 517, bbc.com 437, voahausa.com 293, dw.com 260), so the list is
  **news-register heavy**: *kasar*, *jihar*, *shugaban* sit in the top 60.
- **Relation to `docs/languages/ha.md` §2.1:** the brief ranks Okiri's pool transcripts first
  and FineWeb-2 as a written comparison. This plan keeps that principle for the long term but
  makes FineWeb-2 the **launch primary** because it is the only large source cleared today; the
  pool and radio counts re-weight it once they reach ≥1.5M running words (open question 1).

### 4.2 Fallback and spoken correction

| Source | Licence status today | Role |
|---|---|---|
| FLEURS `ha_ng` transcripts | **CC BY 4.0**, verified: dataset card `license: - cc-by-4.0` and "All datasets are licensed under the Creative Commons license (CC-BY)" [V: https://huggingface.co/datasets/google/fleurs] | Spoken-style cross-check and the A1–A2 eligibility filter (§4.5). Too small (48k tokens) to rank 1,000 lemmas: if FineWeb-2 is refused by counsel it can rank only the top ~300, and the rest waits for the pool or Common Voice |
| Common Voice `ha` | Hugging Face card says datasets are "now exclusively available through Mozilla Data Collective" from October 2025 [V]; licence on the Data Collective **not re-checked today**; brief says CC0 [V-doc] | Sentence counts once the licence is re-checked at the Data Collective |
| Okiri pool and radio transcripts | Okiri's own counts; storing transcripts needs the terms review in `backend-clip-pool.md` [V-doc via vocabulary plan] | Long-term primary (spoken) |
| Leipzig Corpora Collection (Hausa) | **Not verified**: download and usage pages returned an anti-bot challenge; not circumvented | Optional cross-check after a manual licence check |
| Wiktionary via kaikki.org | CC BY-SA (and GFDL) [I; brief V-doc]; the kaikki Hausa page read today shows 2,010 distinct words and no licence line [V] | Sound-line seed and glosses only, not ranks |
| MasakhaPOS Hausa | POS data **CC BY-NC 4.0**, code MIT [V: README] | **Not usable** to train a commercial tagger or lemmatiser |

### 4.3 Lemmatiser and segmenter

- **No open, commercially usable Hausa lemmatiser** was found (brief [V-doc S18]); MasakhaPOS
  data is NonCommercial [V]. **Okiri builds its own rule-based lemmatiser** (brief §2.2, 5–7
  days): Okiri's own code, no third-party licence.
- **Segmenter:** whitespace plus a Hausa rule keeping word-internal apostrophes (*'yan*,
  *ma'aikata*) as letters; U+0027, U+2019 and U+02BC normalised to one code point; numerals
  and URLs dropped.
- **Lemma rules:** from the map's "What counts as a lemma" (strip linker and -n/-r, possessive
  suffixes, grade endings; map verbal nouns and pre-object forms to the verb; irregular plurals
  listed; pronoun-aspect forms and particles one lemma each, pinned). Checked on a hand-marked
  sample before use (owner decision on who marks it, §5).

### 4.4 Normalisation

1. NFC; lower-case with the hooked capitals (Ɓ Ɗ Ƙ Ƴ) mapped correctly.
2. Apostrophe variants folded; 'y, ’y, ʼy and ƴ folded to one form.
3. **Hook restoration before counting** (the restorer in the brief §2.2): plain *kasar* is counted
   under *ƙasar* only when the restorer and lexicon agree; otherwise the form keeps its own
   count and is reviewed (homographs such as *da*/*ɗa* are never blindly merged).
4. Word division folded (*za su*/*zasu*, *ko da yake*/*koda yake*, *shi ne*/*shine*): the split
   spelling is the canonical one, as Okiri writes it.
5. Tone and length marks stripped if present (they are not in web text); tone-only homographs
   stay one written lemma unless a marked lexicon separates them (map).
6. English spans tagged and counted separately (brief §2.2.4).
7. Boilerplate filter: drop lines repeated across ≥20 documents (site menus, bylines) before
   counting *(judgement)*.

### 4.5 Rank bands per level

Cumulative lemma targets from the map (planning numbers, not measured):

| Level | Cumulative lemmas | Rank band from the §4.1 list | Adjustments |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | Pinned: pronoun-aspect forms, particles, greetings, numbers, days, kin and address terms. **News filter** *(judgement)*: a FineWeb-2 lemma enters the A1 or A2 band only if it also occurs in FLEURS or Common Voice sentences, or in the first pool batch at ≥ 20 per million words; otherwise it is deferred to B2 news vocabulary (`news-and-media-vocab`) and its slot goes to the next eligible rank |
| A2 | ~2,000 | 1,001–2,000 | Same news filter; FLEURS and pool counts re-weight spoken items upward |
| B1 | ~3,000 | 2,001–3,000 | |
| B2 | ~5,000 | 3,001–5,000 | News and politics items placed here for depth |
| C1 | ~7,000+ | 5,001–7,000 | Proverbs, song and praise items are item-based, not rank-based |
| C2 | ~10,000+ | 7,001–10,000+ | Literary and PD-text vocabulary |

Each list row: lemma (hooked, canonical spelling), gender, plural(s), verbal noun for verbs,
origin tag, rank, band, raw and normalised counts, and a sound-line field filled only from a
verified marked source.

### 4.6 Share-alike and attribution consequences

- **ODC-By has no share-alike in the CC BY-SA sense**, but §4.2a requires that any Derivative
  Database Okiri *publicly conveys* go out "only under the terms of this License". So:
  - **Server-only ranks** (Supabase `word_frequency`, clients receive "teach next" lists or
    per-clip band shares): not conveying, by the licence's own definition ("interaction with a
    user through a computer network"), so no conveying obligation; **but** the §4.3 notice is
    still required once a Produced Work (frequency-ordered lessons, teach-next lists) is
    publicly used: add it to About → Credits (next bullet).
  - **A rank table bundled in the app**: a Derivative Database publicly conveyed; ship that file
    under ODC-By 1.0 with the licence URI and the FineWeb-2 credit, and keep Okiri's glosses in
    a separate file keyed by lemma, as `vocabulary-frequency-plan.md` §1.2 does for Lexique.
  - **Lessons ordered by frequency** are a Produced Work: if publicly used, include the §4.3
    notice ("Contains information from FineWeb-2 … ODC Attribution License") in About → Credits.
- **FLEURS (CC BY 4.0):** attribution only; no share-alike.
- **Wiktionary-derived sound lines (CC BY-SA):** if a bundled file contains them, that file is
  share-alike (CC BY-SA 4.0) and must stay separate from the rank and gloss files; server-only
  use triggers nothing (vocabulary plan §1.2 reasoning).
- **Common Crawl terms:** respect third-party copyright in the crawled text: Okiri keeps counts
  only, never sentences, and does not redistribute the corpus. ODC-By licenses the database
  (its §2.2/§2.4 distinction), not the copyright in the crawled pages, which is why Okiri keeps
  counts only.
- **The hook restorer** the counts depend on is a tool trained on Hausa Wikipedia (CC BY-SA,
  brief §2.1). Its outputs (restored spellings that are then counted) are not an adaptation of
  Wikipedia text, so the rank file carries no share-alike *(inferred; for counsel)*.
- For counsel: whether ODC-By §4.2a reaches per-clip rank payloads, and whether the Common Crawl
  terms add anything for a counts-only use (open question 2).

---

## §5 Open questions and owner decisions

1. **Primary frequency source.** This plan uses FineWeb-2 (ODC-By, verified) as the launch
   primary; the brief prefers Okiri pool transcripts. Owner to confirm, and to set the pool
   size at which spoken counts take over (proposed ≥1.5M words).
2. **Counsel:** ODC-By §4.2a for a bundled rank table and per-clip payloads; the Common Crawl
   terms for counts-only commercial use; the Common Voice licence at Mozilla Data Collective.
3. **Verified marked lexicon for the sound line.** Only ~236 of the top 1,000 FLEURS forms have
   Wiktionary tone/length marks [V-doc: map, counted 8 Dec]. No native speaker is available for this work; the
   map's paid-linguist option is an owner decision, not a promise. Until then, forms without a
   verified source get audio only.
4. **Unverified grammar claims flagged (verify) above:** polar tone of *ne*/*ce*; the allative
   frame (now *za* + short object-type pronoun, per AI reviewer A); the potential set's forms
   (now the full set with falling tone) and frequency; the habitual's frequency; the
   completive/subjunctive tone-length distinction; the general/relative completive length pairs;
   the negative continuous set and negative "have" (no final *ba*); the two possessive suffix
   series; geminates; participle patterns; question intonation (raised high, falling low); the
   f/h dialect direction; the hook minimal pairs (*kasa*/*ƙasa*, *kafa*/*ƙafa*). Each needs a second source (Newman 2000 or Jaggar 2001 read at the page, not from
   memory) before content is written on it.
5. **Sound-line fading (S3):** the map lets learners switch it off from B1; should Okiri fade it
   automatically (e.g. hidden by default from B2) *(judgement)*?
6. **Joking relationships** (*abokin wasa*) and the cross-ethnic joking partners: a register
   concept at B2, or a culture note only? Not added in this pass.
7. **`typing-hooked-letters-ha` category:** filed as grammar to match `el.md`; the reviewers may
   prefer pronunciation (outside level-up).
8. **The curriculum README round-4 table** (`docs/curriculum/README.md`) still shows ha at 197
   (51/40/35/30/24/17); this pass was limited to `ha.md` and `notes/ha.md`, so the index needs
   the new counts (53/47/38/31/24/17, 210, after the resolver's re-level of `statives-ha`) from
   whoever owns it.
9. **News-register skew** of FineWeb-2: confirm the news filter in §4.5 (eligibility through
   FLEURS, Common Voice or the first pool batch at ≥ 20 per million; threshold *(judgement)*).
10. **FE-21 recognition-only exemption** (resolver): three grammar concepts now need it
   (`praise-epithet-and-verse-recognition`, `ajami-and-older-texts-recognition`,
   `potential-aspect-ha`), and `ConceptTaxonomy.recognitionOnlyIds` must list all 14 ids of the
   map's grading note 1 when Hausa is wired.

---

## §6 Sources

**Read today, 9 December 2026 [V]:**
- FineWeb-2 dataset card and file listing:
  https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (README.md, "Licensing Information";
  `data/hau_Latn/test/000_00000.parquet`, `data/hau_Latn/train/000_00000.parquet`).
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/
  (§3.1, §4.2, §4.3, definition of Convey).
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use.
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs (README.md licence lines).
- MasakhaPOS README and LICENSE: https://github.com/masakhane-io/masakhane-pos (README.md,
  LICENSE).
- Common Voice 17.0 card: https://huggingface.co/datasets/mozilla-foundation/common_voice_17_0.
- kaikki.org Hausa index: https://kaikki.org/dictionary/Hausa/.
- Leipzig Corpora Collection, https://wortschatz.uni-leipzig.de/en/download/Hausa and
  https://wortschatz.uni-leipzig.de/en/usage: **blocked by an anti-bot page; content not read**.

**[V computed] today:** token, type, coverage, hook-family, apostrophe and word-division counts
over the FineWeb-2 `hau_Latn` test split, parsed with `python3 -I` from a scratch folder;
`python3 docs/curriculum/validate.py docs/curriculum/ha.md` (OK, 210 concepts).

**Okiri documents [V-doc]:** `docs/curriculum/ha.md` (the map); `docs/curriculum/can-do.md`;
`docs/curriculum/README.md` (round-4 notes); `docs/curriculum/notes/README.md` (this standard);
`docs/languages/ha.md` (readiness brief, §2 frequency plan, §2.3 engine notes);
`docs/content-sources/by-language/african-creole.md` §9; `docs/vocabulary-frequency-plan.md`
§1; `docs/curriculum/el.md` (`script-typing-greek` precedent).

**From knowledge, not checked today [I]:** Newman, P. (2000) *The Hausa Language: An
Encyclopedic Reference Grammar*, Yale UP; Jaggar, P. J. (2001) *Hausa*, John Benjamins; Cowan,
J. R. and Schuh, R. G. (1976) *Spoken Hausa*; Newman, P. (2007) *A Hausa-English Dictionary*,
Yale UP; Parsons' verb-grade numbering as summarised in those grammars.
