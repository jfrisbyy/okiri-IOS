# Cebuano / Bisaya (ceb): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026. AI only: no native speaker
or Cebuano linguist has reviewed these notes, and none is assumed or promised. Two independent
AI reviewer passes are the next step (`docs/curriculum/reviews/ceb.md`, resolver's job).

**Variety taught** (from the map, `docs/curriculum/ceb.md` header): urban Metro Cebu Cebuano as
spoken, spelled to the KWF 2022 guide (*Giya sa Ortograpiyang Sinugbuánong Binisayâ*), with
Bislish (Cebuano–English mixing) taught as a real register. Davao/Mindanao Bisaya, Boholano,
Leyte and Negros speech are recognition only.

**What was verified today (9 December 2026):**
- the map validates after this session's additions (`python3 docs/curriculum/validate.py
  docs/curriculum/ceb.md`: 208 concepts, OK) [V computed];
- the licences of the frequency candidates, at the source (FineWeb-2 dataset card and the
  ODC-By 1.0 text; Common Crawl terms of use; FLEURS card; FrequencyWords README and LICENSE;
  UD Cebuano-GJA README; kaikki.org Cebuano index; Omnilingual ASR corpus card) [V], §4;
- word counts on the FineWeb-2 `ceb_Latn` test split, including how much of it is Wikipedia
  bot text and site-translation subdomains [V computed], §4.

**Evidence tags.** [V] read today at a source listed in §6; [V computed] computed today from a
named file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **In §2, every linguistic statement not tagged
otherwise is [I]**: the forms come from the map, whose own forms are [I] unless the map tags
them [V: KWF 2022]. No Cebuano example sentences appear in this file: only markers, particles,
affixes, function words, citation forms and stress labels (`can-do.md` §3).

**Counts.** The map has **208** concepts (A1 54, A2 47, B1 41, B2 28, C1 22, C2 16) and §2 has
**208** notes blocks, one per id, in map order (level, then grammar, vocabulary,
pronunciation, phrasing, register).

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks a concept added to the map
on 9 December 2026 (see the map's Revision note).

### Grammar

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `predicate-initial-ceb`, `existential-naa-wala`, `adjectives-ceb`, `mao-identification-ceb` (added) | No copula; *naa* also locates |
| G2 | Nominal marking | `ang-nominative-ceb`, `sa-marker-ceb`, `og-indefinite-marker`, `personal-markers-si-ni-kang`, `numeral-ka-counting` | No gender or noun class; plural *mga*; definiteness through *ang/sa* vs *og*; counting linker *ka* (no classifiers) |
| G3 | Pronouns, possessives, demonstratives, reflexives, pro-drop | `nominative-pronouns-ceb`, `genitive-pronouns-ceb`, `oblique-pronouns-kanako`, `preposed-possessives-ceb`, `inclusive-exclusive-we-ceb`, `demonstratives-ceb`, added: `reflexive-kaugalingon-ceb`; pro-drop in `ellipsis-and-reference-ceb` (added) | |
| G4 | Verb agreement and person marking | N/A as agreement: Cebuano verbs do not agree in person or number [I]. Person is carried by the short pronouns: `nominative-pronouns-ceb`, `enclitic-position-ceb` | |
| G5 | Present / non-past | `ongoing-habitual-ga`, `actor-voice-mo-ni-nag` | The real/unreal split, not tense |
| G6 | Past / perfective | `actor-voice-mo-ni-nag`, `object-voice-on-gi`, `past-time-reference-ceb` | |
| G7 | Future / intention | `actor-voice-mo-ni-nag`, `future-plans-ceb` | |
| G8 | Aspect | `ongoing-habitual-ga`, `na-pa-nuances-ceb`, `mo-mag-contrast`, `tense-mood-nuance-ceb` | |
| G9 | Negation, negative pronouns, scope | `negation-dili-wala-ayaw`, `na-pa-nuances-ceb`, added: `negative-indefinites-ceb` | |
| G10 | Questions | `yes-no-questions-ceb`, `question-words-ceb`, `tag-questions-ceb` | |
| G11 | Imperatives, requests, prohibitions, hortatives | `imperatives-ceb`, `non-actor-imperatives`, `negation-dili-wala-ayaw` (*ayaw*), `inclusive-exclusive-we-ceb` (*ta*) | |
| G12 | Modality | `pseudo-verbs-ganahan`, `potentive-maka-ma`, `unta-optative`, added: `epistemic-basin-tingali-ceb` | |
| G13 | Comparison | `comparatives-mas-ceb` | |
| G14 | Quantity | `numeral-ka-counting`, `three-number-systems-ceb`, `ordinal-distributive-ceb`, added: `quantifiers-ceb` | |
| G15 | Spatial relations, motion | `sa-marker-ceb`, `demonstratives-ceb`, `directions-vocab`, added: `spatial-nouns-motion-ceb` | |
| G16 | Time expressions | `numbers-time`, `days-months-seasons`, `past-time-reference-ceb`, `future-plans-ceb`, `time-clauses-pag-inig` | |
| G17 | Coordination | `everyday-connectors` | |
| G18 | Adverbial subordination | `kon-if-when`, `para-aron-purpose`, `time-clauses-pag-inig`, `cause-and-consequence`, `concession-and-opposition`, `formal-connectors-ceb` | |
| G19 | Relative clauses | `relative-clauses-nga` | |
| G20 | Complements, reported speech, indirect questions | `reported-speech-kuno`, `conditionals-kon` (*kon* = whether) | |
| G21 | Conditionals | `kon-if-when`, `conditionals-kon`, `counterfactuals-ceb` | |
| G22 | Voice and valency | `object-voice-on-gi`, `locative-voice-an`, `conveyance-voice-i`, `voice-choice-basic`, `voice-selection-ceb`, `benefactive-voice-ceb`, `instrumental-ipang-ceb`, `causative-pa-ceb`, `reciprocal-mag-ceb`, `agentless-object-voice-ceb`, `accidental-na` | Cebuano's focus/voice system is the centre of the map |
| G23 | Mood, evidentials | `unta-optative`, `reported-speech-kuno` (hearsay *kuno*), `tense-mood-nuance-ceb` | |
| G24 | Non-finite forms | `pag-nominalisation-ceb`, `pseudo-verbs-ganahan` (verb after *gusto*), `time-clauses-pag-inig` | No serial verbs in the West African sense [I] |
| G25 | Information structure | `predicate-initial-ceb`, `ang-clefts-ceb`, `nominalised-predicates-ceb`, added: `mao-identification-ceb` | |
| G26 | Word formation | `reduplication-ceb`, `word-building`, `pag-nominalisation-ceb`, `stacked-affixes-ceb`, `creative-affixation-ceb`, `bislish-verbs` | |
| G27 | Discourse and final particles | `basic-particles-ceb`, `discourse-particles-ceb`, `tag-questions-ceb`, `na-pa-nuances-ceb`, `enclitic-order-ceb` | |
| G28 | Ellipsis, cohesion, reference | added: `ellipsis-and-reference-ceb`; `written-cohesion` (C1 phrasing) | |
| G29 | Honorific and politeness morphology | Not grammaticalised in Cebuano (no *po*) [I]; covered lexically by `respect-without-po`, `kinship-address-terms-ceb`, `polite-requests` | |
| G30 | Literary, archaic, formal-written grammar | `archaic-literary-forms-ceb`, `deep-affixation-recognition-ceb`, `formal-syntax-control-ceb` | Recognition only where marked |

### Pronunciation, vocabulary, register, script

| # | Area | Covered by |
|---|---|---|
| P1 | Segments and hard contrasts | `vowels-ceb`, `glottal-stop-ceb`, `ng-velar-nasal-ceb`, `tapped-r-plain-stops-ceb` |
| P2 | Stress, length | `stress-ceb` (stress and final glottal stop are lexical; no tone) |
| P3 | Connected speech | `colloquial-contractions-ceb`, `affix-sound-changes-ceb`, `nasal-assimilation-ceb`, `connected-speech-reductions` |
| P4 | Intonation | `question-intonation`, `intonation-and-particles-ceb`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound mapping, reading aloud | `alphabet-and-spelling-aloud`, `o-u-spelling-rule`, `ug-og-kon-kun-spelling` |
| P6 | Regional accents | `regional-accents`, `regional-cebuano-recognition` |
| V1 | Shared vocabulary ids | All 39 shared vocabulary ids of `can-do.md` §2 are present [V computed: checked against the implementation list]; `weather-vocab` and `clothing-vocab` moved A1 → A2 with the map's note |
| V2 | Lemma target per level | Map "Vocabulary targets per level"; rank bands in §4 here |
| V3 | Word formation and collocation | `word-building`, `verb-noun-collocations`, `bislish-verbs`, `reduplication-ceb` |
| V4 | Culture-bound vocabulary | `family-vocab`, `kinship-address-terms-ceb`, `food-drink-vocab`, `cultural-values-vocab-ceb`, `spanish-loan-layer-ceb`, added: `religion-and-fiesta-vocab-ceb` |
| R1 | Address and politeness | `greetings-politeness`, `respect-without-po`, `kinship-address-terms-ceb`, `polite-requests` |
| R2 | Spoken vs written, online | `informal-messages`, `online-comments-and-replies`, `formal-register`, `professional-writing-register`, `online-tone-and-register` |
| R3 | Varieties, code-switching | `bislish-everyday-register`, `bislish-register-choice`, `bisaya-social-varieties`, `register-switching`, `social-meaning-of-variation`, `tagalog-cebuano-false-friends` |
| R4 | Strong language | `strong-language-awareness` (recognition only) |
| S1 | Orthography | `alphabet-and-spelling-aloud`, `o-u-spelling-rule`, `ug-og-kon-kun-spelling`, `stress-ceb` (accent marks) |
| S2 | Typing and input | N/A as a concept: Latin script on a standard keyboard; KWF 2022 says accent marks are not used in writing [V-doc: map, KWF 2022 §1.2], *ñ* appears only in names and loans, and the hyphen for an internal glottal stop is on every keyboard. The grader's spelling tolerance (map, "Proving content" §4) handles chat spellings |
| S3 | Reading aids and fading | `stress-ceb`: stress and glottal marks appear only on the pronunciation card, never in running text, so there is nothing to fade *(judgement)* |

### Cebuano-specific concepts beyond the checklist

- **Voice (focus) system with the real/unreal split:** `actor-voice-mo-ni-nag`,
  `object-voice-on-gi`, `locative-voice-an`, `conveyance-voice-i`, `voice-choice-basic`,
  `voice-selection-ceb`, `benefactive-voice-ceb`, `instrumental-ipang-ceb`.
- **Potentive and accidental forms:** `potentive-maka-ma`, `accidental-na`.
- **Second-position short pronouns and particles:** `enclitic-position-ceb`,
  `enclitic-order-ceb`.
- **Linker *nga*:** `linker-nga`, `relative-clauses-nga`.
- **Inclusive/exclusive *we*:** `inclusive-exclusive-we-ceb`.
- **Exclamatives with *ka-*:** `ka-exclamatives`.
- **Three number systems:** `three-number-systems-ceb`, `numeral-ka-counting`.
- **Reduplication:** `reduplication-ceb`.
- **Hearsay evidential *kuno*:** `reported-speech-kuno`.
- **Respect without *po*, and kin titles:** `respect-without-po`, `kinship-address-terms-ceb`.
- **Bislish and Tagalog contact:** `bislish-everyday-register`, `bislish-verbs`,
  `bislish-register-choice`, `bisaya-social-varieties`, `tagalog-cebuano-false-friends`.
- **KWF spelling rules:** `o-u-spelling-rule`, `ug-og-kon-kun-spelling`.
- **Not applicable:** tones, noun classes, classifiers, case inflection, honorific
  morphology, ideophones as a grammatical class, serial verb constructions [I].

---

## §2 Grammar and usage notes, per concept

### A1

#### `predicate-initial-ceb` · A1 · grammar
- **Form:** predicate (noun, adjective, verb, or a pronoun-led phrase) + topic phrase with *ang*/*si* or a short pronoun; no copula word.
- **Meaning and use:** the neutral clause shape of all registers; the topic is what the clause is about, usually definite.
- **Typical errors:** en, es, pt-BR, fr: subject-first order and an inserted "be" word; hi: predicate at the end; zh-Hans: topic-first habit carried over.
- **Teach and test:** teach as a frame with slots (predicate | topic) using nouns and adjectives before verbs; recognition (reorder tiles), recall (fill the predicate slot), productive (describe a photo). Mastery: three predicate types placed first without a copula.

#### `ang-nominative-ceb` · A1 · grammar
- **Form:** *ang* before common nouns, *mga* (said *manga*) for plural, *'y* as the spoken clitic of *ang* after a vowel.
- **Meaning and use:** marks the topic; the topic is definite or specific. Plural is optional when context shows it.
- **Typical errors:** en, fr: reading *ang* as "the" and using it everywhere; Tagalog knowers: *ang* is shared but *ng* is not Cebuano.
- **Teach and test:** contrast *ang* phrase vs bare predicate noun; recognition of *'y* in audio is needed early because speech uses it constantly. Test: pick the topic in a heard clause; mark plural with *mga*.

#### `sa-marker-ceb` · A1 · grammar
- **Form:** *sa* before common nouns in non-topic roles; with names *kang* (see `personal-markers-si-ni-kang`).
- **Meaning and use:** one marker for definite possessor, definite non-topic actor, place, goal and recipient; Tagalog splits these between *ng* and *sa*.
- **Typical errors:** Tagalog knowers insert *ng*; en/es/fr learners map *sa* only to "in/at" and miss the possessor and actor uses.
- **Teach and test:** introduce place first (highest frequency), then possessor, then actor with object voice at A2. Test with role-sorting (place / owner / doer) on heard phrases. FineWeb-2 web text ranks *sa* first of all forms [V computed, §4].

#### `og-indefinite-marker` · A1 · grammar
- **Form:** *og* (KWF spelling; chat *ug*, spoken *'g*); attaches to short pronouns in speech (*kog*, *mog*).
- **Meaning and use:** non-specific object of an actor-voice verb or of *ganahan*, *gusto*, *naa*/*wala*; the KWF guide prints a *ganahan … og* frame [V-doc: map, KWF 2022 §14.1].
- **Typical errors:** everyone: *sa* or *ang* on an indefinite object; Tagalog knowers: *ng* here.
- **Teach and test:** pair with `existential-naa-wala` and `pseudo-verbs-ganahan` (want/have + og-noun). Spelling *ug* accepted at A1–A2 (map grading §4). Test: choose *og* vs *sa* vs *ang* for "some X" vs "the X".

#### `personal-markers-si-ni-kang` · A1 · grammar
- **Form:** *si* (topic), *ni* (possessor/actor), *kang* (oblique); plurals *silang* / *sila si* for "X and company".
- **Meaning and use:** personal names and kin titles used as names take these instead of *ang/sa*.
- **Typical errors:** *ang* before a name; *sa* instead of *kang*; Tagalog *kay* for *kang*.
- **Teach and test:** taught with introductions and family photos. Test: marker choice for names in three roles; recognition of *sila si* for groups.

#### `nominative-pronouns-ceb` · A1 · grammar
- **Form:** full *ako, ikaw, siya, kami, kita, kamo, sila*; short *ko, ka, mi, ta, mo*; *siya* has no short form.
- **Meaning and use:** topic pronouns; full forms start a clause or stand alone, short forms follow the first word. *Siya* is he and she.
- **Typical errors:** short form clause-initially; gendered pronoun searches by en/es/fr/pt-BR/hi speakers; confusing short *mo* (you plural) with genitive *mo*.
- **Teach and test:** full forms first in answers, short forms with `enclitic-position-ceb`. Test: choose full vs short by position.

#### `inclusive-exclusive-we-ceb` · A1 · grammar
- **Form:** *kita/ta* (with listener), *kami/mi* (without); genitives *nato*, *namo*; *ta* also makes let's.
- **Meaning and use:** every "we" must choose; choosing *kami* to a listener excludes them socially.
- **Typical errors:** all six native languages lack the split except via context; learners default to *kami*.
- **Teach and test:** picture scenarios with the listener inside or outside the group; test by choosing the form for a described scene; production with hortative *ta*.

#### `genitive-pronouns-ceb` · A1 · grammar
- **Form:** *nako (ko), nimo (mo), niya, namo, nato, ninyo, nila*.
- **Meaning and use:** possessor after the noun; actor after a non-actor-voice verb (A2).
- **Typical errors:** using nominative *ko* where genitive *ko* is meant is invisible (same form), so learners mis-analyse; *nako* vs preposed *akong* choice.
- **Teach and test:** possession first, actor role at A2. Test: possessor after noun; recognise *ko* as genitive vs nominative by the verb form later.

#### `linker-nga` · A1 · grammar
- **Form:** *nga* between modifier and noun in either order; *-ng* after a vowel in speech and in fixed forms; also introduces relative clauses [V-doc: map, KWF 2022 §13.2].
- **Meaning and use:** joins adjectives, numbers-with-nouns phrases and clauses to nouns.
- **Typical errors:** omitting the linker (en, zh-Hans); Tagalog *na* carried over.
- **Teach and test:** start with adjective + noun in both orders; test by inserting the linker and recognising *-ng*.

#### `preposed-possessives-ceb` · A1 · grammar
- **Form:** *akong, imong, iyang, among, atong, inyong, ilang* + noun.
- **Meaning and use:** the everyday way to say my/your/his/her/our; post-nominal *nako* is more contrastive or formal *(frequency claim to be checked, map judgement call 7)*.
- **Typical errors:** *ako* without *-ng*; doubling (preposed and post-nominal together).
- **Teach and test:** taught with family vocabulary. Test: build "my X" both ways; choose the preposed form in casual items.

#### `adjectives-ceb` · A1 · grammar
- **Form:** bare roots and *ma-* adjectives; predicate use or with *nga*; *mga* for plural.
- **Meaning and use:** description; adjectives work as predicates directly.
- **Typical errors:** inserting "is"; inflecting adjectives for number like es/fr/pt-BR.
- **Teach and test:** pair with `common-adjectives`. Test: adjective predicates and adjective-noun phrases with the linker.

#### `ka-exclamatives` · A1 · grammar
- **Form:** *ka-* + adjective root (also *pagka-*); e.g. the map's *kanindot*, *kalami* as citation forms.
- **Meaning and use:** "how nice / how tasty"; very frequent in vlogs and comments.
- **Typical errors:** adding *ma-* (stacking *ka-ma-*); using it as a plain statement.
- **Teach and test:** recognition first from clips, then production as one-word reactions. Test: react to a picture with the right root.

#### `demonstratives-ceb` · A1 · grammar
- **Form:** *kini* (near me), *kana* (near you), *kadto* (far / past); place words *dinhi, dinha, didto*; spoken short *ni, na, to*.
- **Meaning and use:** three-way distance; *kadto* also refers back in time.
- **Typical errors:** two-way thinking (en, es *este/ese* only partly maps); short *na* confused with particle *na*.
- **Teach and test:** spatial pictures with speaker and listener; test choice by position and by listening to short forms.

#### `existential-naa-wala` · A1 · grammar
- **Form:** *naa*/*aduna* (+ *-y* before a noun), *wala*/*walay*; *naa* + place for location.
- **Meaning and use:** there is / have / is at; *wala* is also the A1 "no, there isn't".
- **Typical errors:** using a verb "have"; *dili* instead of *wala* for absence.
- **Teach and test:** shopping and house scenes. Test: answer availability questions with the right word; locate objects with *naa*.

#### `negation-dili-wala-ayaw` · A1 · grammar
- **Form:** *dili* (predicates, future, unreal), *wala* (existence, completed actions: the verb loses its completed prefix), *ayaw* (prohibition).
- **Meaning and use:** three negators by meaning; the *wala* rule is central (map judgement call 2 asks which verb form follows *wala*).
- **Typical errors:** one negator for all (en "not"); keeping *ni-/nag-* after *wala*; Tagalog *hindi*, *huwag*.
- **Teach and test:** contrast pairs by label (dili + adjective; wala + past action; ayaw + command). Test: choose negator; transform an affirmative completed action into its negative form.

#### `enclitic-position-ceb` · A1 · grammar
- **Form:** short pronouns sit after the first word of the clause, so after *dili, wala, ayaw*, question words and some adverbs they move before the verb.
- **Meaning and use:** obligatory word order rule.
- **Typical errors:** pronoun left after the verb in negated clauses (all six natives).
- **Teach and test:** drag-the-pronoun drills; test transforms from affirmative to negated or questioned clauses.

#### `actor-voice-mo-ni-nag` · A1 · grammar
- **Form:** *mo-* (unreal: future, intended, habitual in some uses), *ni-/mi-* (completed), *nag-* (completed or under way), *mag-* (unreal of *nag-* roots).
- **Meaning and use:** the actor is the topic; real vs unreal, not tense. Metro Cebu *ni-* vs *mi-* frequency is open (map judgement call 2).
- **Typical errors:** reading *mo-* as pure future; tense markers stacked on time words; Tagalog *-um-*/*mag-* forms.
- **Teach and test:** teach with time words (yesterday / tomorrow) as anchors; test conjugation of the 30 most frequent roots, then free answers about yesterday and tomorrow.

#### `pseudo-verbs-ganahan` · A1 · grammar
- **Form:** *ganahan, gusto, kinahanglan, pwede/mahimo, kabalo*; followed by an og-object or an unreal verb form.
- **Meaning and use:** like, want, need, may/can, know how; actor in the genitive or nominative depending on the word (detail for native check).
- **Typical errors:** conjugating these as verbs; real-form verb after *gusto*.
- **Teach and test:** chunk first, then swap the object/verb slot. Test: say what you want/need with og-objects.

#### `yes-no-questions-ceb` · A1 · grammar
- **Form:** rising intonation, optional *ba* in second position; answers *oo*, *dili*, *wala*.
- **Meaning and use:** the answer negator matches the question's predicate type.
- **Typical errors:** answering *dili* to an existence question; Tagalog *oo* is the same but *hindi* is not.
- **Teach and test:** listening first (intonation alone); test choosing the right "no".

#### `question-words-ceb` · A1 · grammar
- **Form:** *unsa, kinsa, kanus-a, ngano, pila, tagpila, giunsa, kumusta*; *asa* (to where), *diin* (from where / where done), *hain* (where now) [V-doc: map, KWF 2022 §12].
- **Meaning and use:** question word first; speech uses *asa* loosely, and the grader accepts *asa* for all three until B1.
- **Typical errors:** Tagalog *saan*, *ano*; *pila* vs *tagpila* (how many vs how much each).
- **Teach and test:** pair each with its answer type; test matching question to answer and producing *tagpila* in shopping.

#### `basic-particles-ceb` · A1 · grammar
- **Form:** *na* (already/now), *pa* (still/yet/more), *lang*/*ra* (only, just), *pud*/*sad*/*usab* (also).
- **Meaning and use:** second-position words that change meaning a lot; *usab* is the formal "also".
- **Typical errors:** placing them at the end like English; dropping them, which sounds abrupt.
- **Teach and test:** contrast with and without the particle on the same label frame; test recognition of meaning change and placement.

#### `imperatives-ceb` · A1 · grammar
- **Form:** bare root (+ *ka*/*mo*), *mo-* forms, hortative *ta*, *dali*, *palihug*.
- **Meaning and use:** actor-voice commands; object-voice *-a/-i* commands come at A2 and are more frequent with definite objects.
- **Typical errors:** using completed forms; omitting *palihug* with strangers.
- **Teach and test:** classroom and jeepney commands as chunks; test by giving a command for a pictured action.

#### `numeral-ka-counting` · A1 · grammar
- **Form:** native numeral + *ka* + noun (no classifiers).
- **Meaning and use:** counting people, days, things; prices and clock times use other systems (`three-number-systems-ceb`).
- **Typical errors:** omitting *ka*; using Spanish numbers here; zh-Hans learners looking for a classifier.
- **Teach and test:** native 1–10 first; test counting pictured items with *ka*.

#### `spatial-nouns-motion-ceb` · A1 · grammar *(added 9 Dec 2026)*
- **Form:** relational nouns *ibabaw, ilalom, sulod, gawas, atubangan, luyo, tupad* used after *sa* and joined to the ground noun with *sa* (or *nga* in some combinations, to be confirmed); motion words *adto, anhi, gikan, ngadto, padulong*.
- **Meaning and use:** position and direction; *gikan* (from) and *padulong* (heading to) are frequent in transport talk.
- **Typical errors:** prepositions searched for (en, es, fr, pt-BR); dropping the second *sa*; hi speakers placing the relational word after the noun.
- **Teach and test:** picture scenes (on, under, behind); test with "where is it" items and route descriptions with *gikan … padulong*.

#### `everyday-vocab` · A1 · vocabulary
- **Form (scope):** the top of the spoken frequency list not covered by themed sets; English loans natives use are counted in the acceptance lists, not as Cebuano lemmas (map Bislish rule 5).
- **Meaning and use:** size target ~300 roots within the A1 ~1,000 lemma band (rank band 1–1,000, §4).
- **Typical errors:** learning Tagalog-looking forms from the web; stress errors on minimal pairs.
- **Teach and test:** each entry carries root, affix pattern if verbal, stress and final-glottal data, and Spanish/English/Tagalog origin tag. Test by recognition in clips, then recall.

#### `numbers-time` · A1 · vocabulary
- **Form (scope):** native numerals (*usa, duha, tulo* …), price and date frames, clock time.
- **Meaning and use:** native numbers for counting; Spanish-derived for clock time and many prices; English for big numbers (see `three-number-systems-ceb`).
- **Typical errors:** using one system everywhere.
- **Teach and test:** entries carry the system tag; test listening to prices and times in all three systems.

#### `family-vocab` · A1 · vocabulary
- **Form (scope):** parents, siblings (older/younger distinction), children, grandparents, in-laws; ~40 lemmas.
- **Meaning and use:** many kin words double as address titles (`kinship-address-terms-ceb`).
- **Typical errors:** assuming gendered sibling words (en, es, fr); missing the in-law terms partners need.
- **Teach and test:** family-tree tasks; entries tagged with whether they are also used as address.

#### `food-drink-vocab` · A1 · vocabulary
- **Form (scope):** meals (*pamahaw, paniudto, panihapon, meryenda*), rice words, *puso*, *lechon*, street food; ~60 lemmas.
- **Meaning and use:** rice vocabulary is finer than English (raw vs cooked etc., native check needed).
- **Typical errors:** one word for all rice; Tagalog food words.
- **Teach and test:** market and carinderia scenes; entries carry stress and origin tags.

#### `home-vocab` · A1 · vocabulary
- **Form (scope):** rooms, furniture, objects; ~50 lemmas, many Spanish or English loans.
- **Meaning and use:** loans respelled per KWF (map `spanish-loan-layer-ceb`).
- **Typical errors:** Spanish spelling kept (es, pt-BR).
- **Teach and test:** house-tour pictures; origin tag on each entry.

#### `colors-vocab` · A1 · vocabulary
- **Form (scope):** ~12 colour words, mostly Spanish loans, plus native words for basic colours where used.
- **Meaning and use:** used with *nga* before or after the noun.
- **Typical errors:** Spanish gender agreement (es, pt-BR, fr).
- **Teach and test:** describe objects; test with linker placement.

#### `body-vocab` · A1 · vocabulary
- **Form (scope):** ~40 body parts and *sakit* for pain.
- **Meaning and use:** saying what hurts with *sakit* + body part frames (as labels).
- **Typical errors:** stress pairs; Tagalog forms.
- **Teach and test:** point-and-name, then pain frames; prepares `health-vocab`.

#### `places-town-vocab` · A1 · vocabulary
- **Form (scope):** *sari-sari* store, market, church, mall, terminal, plaza, barangay hall; ~40 lemmas, sign forms included.
- **Meaning and use:** many signs are in English; the Cebuano word is taught for speech.
- **Typical errors:** expecting Cebuano on signs.
- **Teach and test:** map tasks; test recognition from photos of real signs only (no invented signage).

#### `directions-vocab` · A1 · vocabulary
- **Form (scope):** *wala* (left, also "none"), *tuo* (right), straight, near, far, *sa* phrases; ~20 lemmas.
- **Meaning and use:** homonym *wala* is resolved by context.
- **Typical errors:** reading *wala* as negation in direction talk.
- **Teach and test:** route-following with `spatial-nouns-motion-ceb`; listening tasks.

#### `jobs-vocab` · A1 · vocabulary
- **Form (scope):** ~30 jobs, largely English/Spanish loans; native agent forms with *tig-* noted for later (`word-building`).
- **Meaning and use:** used as predicates in introductions.
- **Typical errors:** adding a copula.
- **Teach and test:** introductions; origin tags.

#### `days-months-seasons` · A1 · vocabulary
- **Form (scope):** Spanish-derived days and months (often said in English), wet and dry seasons, fiestas, Sinulog.
- **Meaning and use:** dates are commonly said in English or Spanish forms.
- **Typical errors:** expecting four seasons.
- **Teach and test:** calendar tasks; system tag per entry as with numbers.

#### `common-adjectives` · A1 · vocabulary
- **Form (scope):** ~60 adjectives with opposites; bare roots and *ma-* forms marked.
- **Meaning and use:** feed `ka-exclamatives` and `adjectives-ceb`.
- **Typical errors:** adding *ma-* to bare-root adjectives or dropping it.
- **Teach and test:** opposite pairs; entries carry the *ma-* flag and stress.

#### `common-verbs` · A1 · vocabulary
- **Form (scope):** ~80 most frequent verb roots, each with the affixes it takes (actor *mo-/ni-/nag-*, object *-on/gi-*).
- **Meaning and use:** roots are learnt as root + affix pattern, the counting unit of §4.
- **Typical errors:** using a root with the wrong affix class.
- **Teach and test:** entries carry the affix pattern and syncope behaviour (`affix-sound-changes-ceb`); test conjugation in frames.

#### `three-number-systems-ceb` · A1 · vocabulary
- **Form (scope):** native numerals (counting with *ka*), Spanish-derived (clock time with *alas*, many prices), English (big amounts, years, phone numbers).
- **Meaning and use:** choice follows domain, not formality alone.
- **Typical errors:** native numbers for clock time; Spanish numbers for counting people.
- **Teach and test:** listening first in all three; test by domain-matching and price/time dictation. Hand-pinned in the frequency list (§4).

#### `vowels-ceb` · A1 · pronunciation
- **Contrast:** five letters over three historical vowels; *i/e* and *u/o* vary in native words; no schwa reduction.
- **Scoring:** transcript-only today: vowel quality cannot be scored; spelling variants accepted.
- **Minimal-pair families:** none required for *i/e*, *u/o* in native words *(judgement)*; teach full vowels in unstressed syllables.
- **Teach and test:** never present the "Bisaya accent" in English as an error or a joke (map, Pronunciation notes). Test: listening only.

#### `glottal-stop-ceb` · A1 · pronunciation
- **Contrast:** /ʔ/ word-finally, before initial vowels, between vowels; written only as an internal hyphen (KWF example *gún-ob* [V-doc: map, KWF 2022 §7.1]).
- **Scoring:** inferable from transcript only where a minimal pair exists; otherwise later phoneme scoring.
- **Minimal-pair families:** final vowel vs final glottal stop pairs (labelled in the lexicon from the KWF accent classes).
- **Teach and test:** audio contrast first; test by same/different listening.

#### `ng-velar-nasal-ceb` · A1 · pronunciation
- **Contrast:** /ŋ/ in all positions, including word-initial (e.g. *ngalan* as citation form).
- **Scoring:** transcript can catch *n*/*ng* substitutions that change the word.
- **Minimal-pair families:** initial *ng-* vs *n-* / *g-*.
- **Teach and test:** articulation tip (start from the end of "sing"); listening and imitation.

#### `stress-ceb` · A1 · pronunciation
- **Contrast:** stress placement and final glottal stop are lexical; KWF pair *dápit* 'invite' vs *dapìt* 'place' [V-doc: map, KWF 2022 §9].
- **Scoring:** transcript can infer only where the wrong stress yields another lexicon word.
- **Minimal-pair families:** penultimate vs final stress; final glottal vs open vowel.
- **Teach and test:** card shows stress (and accent-mark notation) from the lexicon; running text never carries marks (S3 note in §1).

#### `tapped-r-plain-stops-ceb` · A1 · pronunciation
- **Contrast:** tapped /ɾ/; unaspirated /p t k/.
- **Scoring:** not scoreable from a transcript; later phoneme scoring.
- **Minimal-pair families:** none lexical; quality targets only.
- **Teach and test:** imitation with model audio; en and zh-Hans speakers get explicit aspiration notes.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** 20 native letters with *ng* as one letter, plus c, f, j, ñ, q, v, x, z for loans and names [V-doc: map, KWF 2022 §1.1]; *mga* read *manga*.
- **Scoring:** spelling dictation can be scored from text.
- **Minimal-pair families:** n/a.
- **Teach and test:** spell names aloud with English-style letter names; test dictation of names and plates.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** rising final melody vs falling statement when *ba* is absent.
- **Scoring:** not scoreable from transcript; listening tasks only.
- **Minimal-pair families:** statement/question pairs of the same label frame (audio from real clips).
- **Teach and test:** listening discrimination first, imitation second.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings with in-laws, neighbours, drivers; name, age, origin, residence, job, why learning.
- **Frame (labels):** predicate-first identity frames; *gikan* for origin; *nagpuyo* for residence.
- **Register boundary:** titles for elders (`kinship-address-terms-ceb`); English job words accepted.
- **Teach and test:** guided speaking with slot-fill; mastery: a five-fact self-introduction without prompts.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, places, activities.
- **Frame (labels):** *ganahan* / *dili ganahan* / *gusto* + og-object; agreement with *pud*.
- **Register boundary:** neutral; English nouns accepted.
- **Teach and test:** preference polls; mastery: three likes and dislikes with a reason word.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** sari-sari store, market, food order, jeepney and tricycle fares, asking to stop.
- **Frame (labels):** *tagpila*, *palihug*, the stopping request built from *lugar* + *lang* [I].
- **Register boundary:** *Nong/Nang* titles; softeners.
- **Teach and test:** role-play with price listening; mastery: complete a purchase and a ride.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short comment or reaction, simple form.
- **Frame (labels):** *ka-* exclamatives, likes frames, emoji conventions.
- **Register boundary:** Bislish normal online; chat spellings accepted.
- **Teach and test:** write a one-line reaction to a real post; mastery: three appropriate reactions.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, time, price or place from a sign or person.
- **Frame (labels):** time and price systems; *sa* place phrases.
- **Register boundary:** neutral.
- **Teach and test:** listen and relay to a third person (in the learner's language or Cebuano); mastery: four facts relayed accurately.

#### `greetings-politeness` · A1 · register
- **Situation:** time-of-day greetings (*maayong buntag/udto/hapon/gabii*), *kumusta*, *salamat*, *walay sapayan*, apology, *amping*, the *mano* gesture to elders.
- **Frame:** fixed chunks; gesture taught with video.
- **Register boundary:** *mano* only to older relatives and elders; not to strangers of the same age.
- **Teach and test:** chunk recall and situation matching.

#### `respect-without-po` · A1 · register
- **Situation:** speaking to elders, staff, strangers.
- **Frame:** titles (*Ma'am, Sir, Nong, Nang*), *palihug*, softer requests; no *po*/*opo*.
- **Register boundary:** *po* is flagged (not failed) and explained; it sounds Tagalog.
- **Teach and test:** situational choice items; mastery: polite request to an elder without *po*.

#### `kinship-address-terms-ceb` · A1 · register
- **Situation:** addressing family and strangers by kin titles.
- **Frame:** *Nong/Nang* (older), *Day/Dong* (younger), *Te*, *Kuya*, *Tiya/Tiyo*, *Lola/Lolo*.
- **Register boundary:** age and gender of addressee decide; *Day/Dong* to elders is rude [I].
- **Teach and test:** picture-of-person → title choice; mastery: correct title in role-plays.

#### `bislish-everyday-register` · A1 · register
- **Situation:** everyday mixed speech in Cebu and Mindanao.
- **Frame:** Cebuano markers and verbs carry English nouns and adjectives.
- **Register boundary:** never required; pure Cebuano never wrong; Tagalog function words flagged.
- **Teach and test:** recognition of English spans in captions; acceptance tests in the grader.

### A2

#### `object-voice-on-gi` · A2 · grammar
- **Form:** *-on* (unreal), *gi-* (completed), *gina-* (under way); actor in the genitive (*nako*, *sa*, *ni*).
- **Meaning and use:** the definite object is the topic; the default way to talk about a specific thing done or to be done.
- **Typical errors:** actor voice with a definite object (all); *-in-* from Tagalog; actor left in the nominative.
- **Teach and test:** contrast pairs by label: actor-voice + og-object vs object-voice + ang-object. Test: voice choice for definite/indefinite objects; morpheme-level grading (map grading §3).

#### `locative-voice-an` · A2 · grammar
- **Form:** *-an* (unreal), *gi- … -an* (completed).
- **Meaning and use:** topic is the place, the person affected or the surface (help someone, wash something's surface, visit).
- **Typical errors:** using *-on* for every non-actor verb.
- **Teach and test:** learn roots by their usual voice ("help" takes *-an*); test root + voice matching.

#### `conveyance-voice-i` · A2 · grammar
- **Form:** *i-* (unreal), *gi-* (completed, same as object voice).
- **Meaning and use:** topic is the thing given, moved, put, cooked or said.
- **Typical errors:** *-on* with give/put verbs; confusing completed *gi-* across voices.
- **Teach and test:** give/put/send verbs as a set; test with picture transfers.

#### `voice-choice-basic` · A2 · grammar
- **Form:** decision rule: definite object → object/locative/conveyance voice; indefinite object → actor voice + *og*.
- **Meaning and use:** the A2 rule of thumb; refined at B1 by discourse topic.
- **Typical errors:** choosing by English subject; over-using actor voice.
- **Teach and test:** "the X" vs "some X" choices; mastery: 80% correct voice in a mixed set *(judgement)*.

#### `non-actor-imperatives` · A2 · grammar
- **Form:** *-a* (object/conveyance commands), *-i* (locative commands) on the root.
- **Meaning and use:** everyday requests about specific things; very frequent (map judgement call 7).
- **Typical errors:** actor-voice command with a definite object; Tagalog *-in/-an* imperatives.
- **Teach and test:** request scenarios with definite objects; test choose *-a* vs *-i* by root class.

#### `potentive-maka-ma` · A2 · grammar
- **Form:** actor *maka-* (unreal) / *naka-* (completed); object *ma-* / *na-*.
- **Meaning and use:** ability, managing to, and involuntary perception (see, hear, understand).
- **Typical errors:** plain voice forms with perception verbs; *naka-* read as "was".
- **Teach and test:** perception verbs as chunks first; test "could / managed to" contrasts.

#### `oblique-pronouns-kanako` · A2 · grammar
- **Form:** *kanako, kanimo, kaniya, kanamo, kanato, kaninyo, kanila*.
- **Meaning and use:** after *para*, in sa-type roles, emphatic possession.
- **Typical errors:** genitive *nako* after *para* (both occur; native check on frequency).
- **Teach and test:** with `para-aron-purpose`; test pronoun set choice by role.

#### `past-time-reference-ceb` · A2 · grammar
- **Form:** completed forms + *gahapon, ganiha, niadtong*, English "last week"; *ga-* + *kaniadto* for past habit.
- **Meaning and use:** narrating yesterday and earlier; *ganiha* (earlier today) vs *gahapon* (yesterday).
- **Typical errors:** unreal forms with past time words; *kaniadto* for recent past.
- **Teach and test:** diary tasks; test time word + verb form matching.

#### `future-plans-ceb` · A2 · grammar
- **Form:** unreal forms + *ugma, unya, sunod semana*; *plano*, *buot*.
- **Meaning and use:** plans and intentions; *unya* also "later / then".
- **Typical errors:** completed forms; *unya* misread.
- **Teach and test:** planning a weekend; test production of three plans.

#### `ongoing-habitual-ga` · A2 · grammar
- **Form:** *ga-*, *naga-*, *gina-*; frequency words *permi*, *kanunay*.
- **Meaning and use:** ongoing and habitual actions; *ga-* is the common spoken form [I, map judgement call 2].
- **Typical errors:** *mo-* for ongoing actions.
- **Teach and test:** routine descriptions; test progressive vs completed in picture pairs.

#### `ang-clefts-ceb` · A2 · grammar
- **Form:** fronted noun/pronoun/question word + *ang* (*'y*) + verb.
- **Meaning and use:** answers who/which; contrastive focus.
- **Typical errors:** missing *ang*/*'y*; wrong voice on the verb.
- **Teach and test:** who-did-it tasks; test building the cleft from a plain clause.

#### `relative-clauses-nga` · A2 · grammar
- **Form:** noun + *nga* + clause; the verb's voice must make the head noun its topic.
- **Meaning and use:** "the person who…", "the thing that I bought" (object voice inside).
- **Typical errors:** actor voice where the head is the object (all); omitting *nga*.
- **Teach and test:** combine two clauses into one; test voice inside the relative.

#### `comparatives-mas-ceb` · A2 · grammar
- **Form:** *mas* … *kaysa* / *sa*; superlatives *labing*, *pinaka-*; equality *parehas*, *ingon ka*.
- **Meaning and use:** comparisons in shopping and description.
- **Typical errors:** Tagalog *kaysa* spelt *kaysa sa* doubled; missing linker after *labing*.
- **Teach and test:** compare prices/people; test all three degrees.

#### `intensifiers-ceb` · A2 · grammar
- **Form:** *kaayo* after the adjective, *grabe*/*sobra* before, English *super/very*, reduplication.
- **Meaning and use:** degree; *kaayo* (chat *kaau*) is the most frequent.
- **Typical errors:** *kaayo* before the adjective.
- **Teach and test:** position drills; recognition of chat spellings.

#### `enclitic-order-ceb` · A2 · grammar
- **Form:** one-syllable pronouns first, then *na*/*pa*, then other particles (exact order to be confirmed by native review).
- **Meaning and use:** stacking after the first word.
- **Typical errors:** particle before pronoun.
- **Teach and test:** tile-ordering; recognition in fast speech.

#### `na-pa-nuances-ceb` · A2 · grammar
- **Form:** *dili na, wala pa, wala na, naa pa*, *pa* = more.
- **Meaning and use:** not anymore / not yet / none left / still some.
- **Typical errors:** *wala pa* vs *wala na* confusion.
- **Teach and test:** timeline pictures; test four-way choice.

#### `kon-if-when` · A2 · grammar
- **Form:** *kon* + unreal form; Tagalog *kung* heard among the young, accepted A1–A2, flagged later [V-doc: map, KWF 2022 §15].
- **Meaning and use:** if and whenever.
- **Typical errors:** completed form after *kon* for open conditions.
- **Teach and test:** condition + consequence frames; test clause combination.

#### `para-aron-purpose` · A2 · grammar
- **Form:** *para sa*/*para kang* + noun; *para*/*aron* + clause.
- **Meaning and use:** beneficiary and purpose; *aron* more formal [I].
- **Typical errors:** *para* + nominative pronoun.
- **Teach and test:** gift and purpose scenarios.

#### `tag-questions-ceb` · A2 · grammar
- **Form:** *di ba*, *no*, *ha*, *sa* (first, for now).
- **Meaning and use:** confirmation and softening.
- **Typical errors:** overuse of English "right"; *sa* misread as the marker.
- **Teach and test:** listening to tone; test function matching.

#### `bislish-verbs` · A2 · grammar
- **Form:** Cebuano affixes on English roots (hyphen in writing before vowels, as in the map's *nag-text*, *i-send*); English adjectives with *nga*.
- **Meaning and use:** how natives build everyday verbs for technology and work.
- **Typical errors:** English verb morphology inside Cebuano; avoiding affixation.
- **Teach and test:** affix an English root in each voice; never required, never penalised.

#### `ordinal-distributive-ceb` · A2 · grammar
- **Form:** *ika-* ordinals, *una*; *tag-* each (*tagpila*, *tag-usa*); *tinagsa*.
- **Meaning and use:** order and per-item pricing.
- **Typical errors:** Spanish ordinals; *tag-* omitted in prices.
- **Teach and test:** queues and price-per-item listening.

#### `reflexive-kaugalingon-ceb` · A2 · grammar *(added 9 Dec 2026)*
- **Form:** *kaugalingon* with a genitive or preposed possessive (*akong kaugalingon*); also "own" before nouns.
- **Meaning and use:** reflexive object, emphatic self, one's own; reciprocity uses verb forms (`reciprocal-mag-ceb`).
- **Typical errors:** expecting a reflexive verb affix (es, fr, pt-BR *se*); using it for "each other".
- **Teach and test:** self vs other pictures; test possessive choice before *kaugalingon*.

#### `quantifiers-ceb` · A2 · grammar *(added 9 Dec 2026)*
- **Form:** *tanan, daghan, pipila, gamay, matag, kada, uban*; joined with *nga*/*-ng*.
- **Meaning and use:** all, many/much, a few, a little, each/every, others; *kada* is the everyday Spanish-derived "each".
- **Typical errors:** missing linker; *daghan* placed after the noun without linker.
- **Teach and test:** quantity pictures; test quantifier + linker + noun.

#### `epistemic-basin-tingali-ceb` · A2 · grammar *(added 9 Dec 2026)*
- **Form:** *basin* (might, in case), *tingali* (perhaps), *siguro* (probably), *morag* (seems), *sigurado* (sure).
- **Meaning and use:** everyday likelihood and hedging; *basin* also "lest / in case".
- **Typical errors:** placing them after the verb; reading *basin* as certainty.
- **Teach and test:** weather and plan talk; test scale ordering (sure > probably > maybe).

#### `mao-identification-ceb` · A2 · grammar *(added 9 Dec 2026)*
- **Form:** *mao* + demonstrative short forms, *dili mao*, *mao ba*, *mao nga*.
- **Meaning and use:** "that's it / that's the one / so that's why"; very frequent in speech and in web text (*mao* in the top 20 forms [V computed, §4]).
- **Typical errors:** treating *mao* as a verb "is"; missing it in agreement responses.
- **Teach and test:** recognition first in dialogue clips; test choosing *mao* responses to confirm or deny identity.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** prices, change, discounts, sizes, peso, haggling, e-wallets; ~60 lemmas, rank band 1,001–2,000.
- **Entry data:** number-system tag, stress, origin tag.
- **Typical errors:** using native numerals for prices where Spanish/English are normal.
- **Teach and test:** market listening; prerequisite for `online-transactions`.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** jeepney, multicab, habal-habal, tricycle, bus, V-hire, ferries, traffic, fare, getting off; ~50 lemmas.
- **Entry data:** origin tag; many English forms.
- **Typical errors:** Manila-specific words.
- **Teach and test:** route tasks with `spatial-nouns-motion-ceb`.

#### `health-vocab` · A2 · vocabulary
- **Scope:** symptoms, doctor, pharmacy, health centre; ~50 lemmas.
- **Entry data:** English medical terms marked as accepted.
- **Typical errors:** Tagalog symptom words.
- **Teach and test:** pharmacy role-play.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** routine verbs and time words; ~50 lemmas.
- **Entry data:** affix pattern per verb.
- **Typical errors:** voice mismatches with definite objects.
- **Teach and test:** describe a day with `ongoing-habitual-ga`.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** basketball, videoke, malling, beach, fiestas, games and series; ~50 lemmas.
- **Entry data:** Bislish forms tagged.
- **Typical errors:** none specific.
- **Teach and test:** preference talk.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character; ~50 lemmas.
- **Entry data:** politeness flag on body-related words (weight, skin colour comments are common but sensitive) *(judgement)*.
- **Typical errors:** blunt descriptions transferred from en.
- **Teach and test:** photo descriptions with the sensitivity note.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** *kapoy, lipay, guol, kalagot, kulba, ulaw, mingaw*; ~40 lemmas.
- **Entry data:** prepares `cultural-values-vocab-ceb` (*ulaw*).
- **Typical errors:** *mingaw* (missing someone) mistaken for boredom.
- **Teach and test:** emoji-to-word matching, then sentences by frame.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** animals (*langgam* = bird), sea, islands, mountains, typhoons; ~60 lemmas.
- **Entry data:** Tagalog false-friend flag where relevant.
- **Typical errors:** *langgam* as ant (Tagalog knowers).
- **Teach and test:** picture sets; false-friend alerts.

#### `weather-vocab` · A2 · vocabulary
- **Scope:** heat, rain, typhoons, floods, typhoon signals; ~30 lemmas (moved from A1 by the map).
- **Entry data:** PAGASA signal terms in English tagged.
- **Typical errors:** none specific.
- **Teach and test:** forecast listening from real clips.

#### `clothing-vocab` · A2 · vocabulary
- **Scope:** clothes and accessories, mostly loans; ~30 lemmas (moved from A1 by the map).
- **Entry data:** origin tag.
- **Typical errors:** Spanish spelling kept.
- **Teach and test:** shopping for clothes.

#### `spanish-loan-layer-ceb` · A2 · vocabulary
- **Scope:** Spanish-derived household, food, time, religion words; respelling; shifted meanings.
- **Entry data:** Spanish etymon, KWF spelling, meaning-shift flag.
- **Typical errors:** es, pt-BR, fr learners trust the cognate.
- **Teach and test:** cognate-or-not tasks; feeds `false-friends`.

#### `religion-and-fiesta-vocab-ceb` · A2 · vocabulary *(added 9 Dec 2026)*
- **Scope:** mass, prayers, novena, Santo Niño, patron saints, barrio fiesta, Sinulog, baptism and wedding words, godparent ties (*ninong, ninang, kumpare, kumare*); ~40 lemmas.
- **Entry data:** origin tag (mostly Spanish), sensitivity flag for religious content (`docs/languages/ceb.md` §6 [V-doc]).
- **Typical errors:** treating godparent terms as optional; tourist framing of religious events.
- **Teach and test:** fiesta-calendar tasks and family-event scenarios; descriptive, never devotional or mocking *(judgement)*.

#### `colloquial-contractions-ceb` · A2 · pronunciation
- **Contrast:** full vs short forms: *wa*, *di*, *unsay*, *kinsay*, *kog*, *mog*.
- **Scoring:** transcript sees whichever the ASR outputs; both accepted.
- **Minimal-pair families:** n/a; recognition sets of full/short.
- **Teach and test:** listening first; production optional.

#### `affix-sound-changes-ceb` · A2 · pronunciation
- **Contrast:** syncope of an unstressed vowel when a suffix is added (map example *kaon* → *kan-on* [I]), stress shift, glottal/h insertion.
- **Scoring:** spelling of the suffixed form scoreable in text.
- **Minimal-pair families:** root vs suffixed form pairs.
- **Teach and test:** pattern drills on frequent roots; needed by the analyser (§4).

#### `o-u-spelling-rule` · A2 · pronunciation
- **Contrast:** *u* in first and middle syllables, *o* in the last, in native words; loans keep their vowels [V-doc: map, KWF 2022 §7.1].
- **Scoring:** text-scoreable, but chat swaps are always accepted.
- **Minimal-pair families:** n/a.
- **Teach and test:** spelling-choice items; Okiri's own text follows the rule.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** linking simple sentences.
- **Frame (labels):** *ug, pero, kay, unya, mao nga, dayon*.
- **Register boundary:** *pero* and *kay* informal; formal equivalents at B2.
- **Teach and test:** combine pairs of clauses; mastery: a five-clause linked account.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** invite, accept, decline kindly, fix time and place.
- **Frame (labels):** hortative *ta*, *unsaon*, time systems, soft refusals.
- **Register boundary:** indirect declining preferred (`indirect-refusals-ceb` at B1).
- **Teach and test:** chat-based arrangement tasks.

#### `online-transactions` · A2 · phrasing
- **Situation:** online orders, delivery and courier messages, seller chats.
- **Frame (labels):** Bislish commerce vocabulary, *tagpila*, *pila ka*.
- **Register boundary:** Bislish normal.
- **Teach and test:** simulated seller chat; mastery: complete an order with address and payment.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** gist of a short message, notice, announcement.
- **Frame (labels):** *kuno* previewed, connectors.
- **Register boundary:** neutral.
- **Teach and test:** listen/read and relay the main point.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple shared task.
- **Frame (labels):** asking opinions, suggesting with *ta*, agreeing with *sige*, *mao*.
- **Register boundary:** peers.
- **Teach and test:** collaborative mini-tasks.

#### `polite-requests` · A2 · register
- **Situation:** requests to elders, staff, strangers.
- **Frame:** *palihug*, *pwede ba*, *unta*, *sa*; non-actor imperatives softened.
- **Register boundary:** bare imperatives to elders sound rude.
- **Teach and test:** request ladders from blunt to polite; choose by addressee.

#### `informal-messages` · A2 · register
- **Situation:** chats and texts.
- **Frame:** openings, closings, Bislish texting, *jud, kaau, sad* chat spellings.
- **Register boundary:** chat spellings accepted from learners but never shown as Okiri's own spelling.
- **Teach and test:** read real-style chats (from captioned or cited sources); write short replies.

### B1

#### `voice-selection-ceb` · B1 · grammar
- **Form:** actor, object, locative and conveyance voices in connected speech.
- **Meaning and use:** voice follows what the talk is about (discourse topic) as well as definiteness.
- **Typical errors:** switching topic every clause; English subject logic.
- **Teach and test:** retell a story keeping one participant as topic; mastery: consistent voice in a ten-clause retelling.

#### `accidental-na` · B1 · grammar
- **Form:** *na-* and *ka-* forms for unintended events (map: *nahulog*, *naguba* as citation forms).
- **Meaning and use:** things that happen by accident; avoids blame.
- **Typical errors:** intentional forms for accidents, sounding like confession of intent.
- **Teach and test:** mishap stories; test intentional vs accidental choice.

#### `causative-pa-ceb` · B1 · grammar
- **Form:** *magpa-*/*nagpa-*, *pa- … -on*, *ipa-*.
- **Meaning and use:** have something done, let someone do; very common for services (haircut, repairs).
- **Typical errors:** using the plain verb for services.
- **Teach and test:** service scenarios; test who-does-what.

#### `distributive-mang` · B1 · grammar
- **Form:** *mang-*/*nang-* with nasal assimilation (map: *mang-* + *kaon* → *mangaon*).
- **Meaning and use:** actions by several people or repeated; includes the everyday "let's eat".
- **Typical errors:** not assimilating the nasal.
- **Teach and test:** with `nasal-assimilation-ceb`; recognition then production.

#### `reciprocal-mag-ceb` · B1 · grammar
- **Form:** *mag-/nag-* for mutual actions; *magka-* for mutual relations.
- **Meaning and use:** each other: fight, talk, meet.
- **Typical errors:** *kaugalingon* for each other.
- **Teach and test:** pair pictures; test reciprocal vs reflexive.

#### `pag-nominalisation-ceb` · B1 · grammar
- **Form:** *pag-* + root as a noun.
- **Meaning and use:** the act of doing X as topic or object; also temporal (`time-clauses-pag-inig`).
- **Typical errors:** English gerund calques.
- **Teach and test:** noun-from-verb transforms.

#### `time-clauses-pag-inig` · B1 · grammar
- **Form:** *pag-* (when, past), *inig-* (when, future), *human* (after), *samtang* (while), *sukad* (since).
- **Meaning and use:** time clauses keyed to real/unreal.
- **Typical errors:** *pag-* for future events.
- **Teach and test:** timeline tasks; test past vs future "when".

#### `conditionals-kon` · B1 · grammar
- **Form:** *kon* + unreal form; *kon dili* (otherwise); *kon* = whether.
- **Meaning and use:** open conditions and indirect yes/no questions.
- **Typical errors:** *kung* (flagged from B1); completed forms.
- **Teach and test:** condition chains; indirect questions.

#### `unta-optative` · B1 · grammar
- **Form:** *unta* with unreal form (wish), with completed form (regret).
- **Meaning and use:** wishes, hopes, polite softening.
- **Typical errors:** missing the regret reading.
- **Teach and test:** wish vs regret pairs by label.

#### `reported-speech-kuno` · B1 · grammar
- **Form:** hearsay *kuno*; *ingon* + *nga*; *nangutana* + *kon*.
- **Meaning and use:** reporting and marking information as second-hand.
- **Typical errors:** omitting *kuno* in relayed gossip; tense backshift habits from en/es/fr.
- **Teach and test:** relay tasks; feeds `informal-go-between`.

#### `indefinites-bisan` · B1 · grammar
- **Form:** *bisan* + question word; *bisan pa* (even if).
- **Meaning and use:** anything, anyone, anywhere, whenever.
- **Typical errors:** Tagalog *kahit*.
- **Teach and test:** choice and indifference scenarios.

#### `reduplication-ceb` · B1 · grammar
- **Form:** root reduplication (map: *lakaw-lakaw*, *hinay-hinay* as citation forms).
- **Meaning and use:** casual or diminutive action, repetition, manner.
- **Typical errors:** reduplicating the wrong unit; overuse.
- **Teach and test:** meaning-of-reduplication recognition.

#### `narrative-forms-ceb` · B1 · grammar
- **Form:** *ni-*, *nag-*, *naka-*, *gi-* with *unya, dayon, kalit, pagkahuman*.
- **Meaning and use:** telling stories.
- **Typical errors:** mixing unreal forms into past narration.
- **Teach and test:** picture-story narration; mastery: a coherent six-event story.

#### `mo-mag-contrast` · B1 · grammar
- **Form:** roots taking *mo-* and *mag-* with meaning or duration change.
- **Meaning and use:** fine aspectual nuance.
- **Typical errors:** treating them as free variants.
- **Teach and test:** root-by-root lists from the frequency data; recognition before production.

#### `discourse-particles-ceb` · B1 · grammar
- **Form:** *man, diay, gyud (jud), kaha, baya, bitaw, lagi, gani*.
- **Meaning and use:** soften, insist, wonder, surprise, agree.
- **Typical errors:** overuse of *gyud*; *diay* surprise missed.
- **Teach and test:** clip-based meaning matching; productive use of three.

#### `manner-adverbs-ceb` · B1 · grammar
- **Form:** adjective + *nga* before the verb; reduplicated forms.
- **Meaning and use:** how something is done.
- **Typical errors:** adverb after the verb without linker.
- **Teach and test:** describe actions.

#### `ug-og-kon-kun-spelling` · B1 · grammar
- **Form:** *og* (marker) vs *ug* (and); *kon* (if) vs *kun* (or) [V-doc: map, KWF 2022 §14–15].
- **Meaning and use:** standard spelling; real writing mixes them.
- **Typical errors:** *ug* for both (accepted A1–A2, flagged from B1).
- **Teach and test:** spelling-choice items in written tasks.

#### `negative-indefinites-ceb` · B1 · grammar *(added 9 Dec 2026)*
- **Form:** *walay (bisan) kinsa*, *walay (bisan) unsa*, *dili gyud*, *wala gyud*, with *na* / *pa*.
- **Meaning and use:** nobody, nothing, never; scope of negation with particles.
- **Typical errors:** double negation calques from es/fr/pt-BR; *dili* with existence.
- **Teach and test:** contrast with `indefinites-bisan`; test nobody/anybody choice.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** offices, BPO and IT Park work, school levels, exams, enrolment; ~80 lemmas, rank band 2,001–3,000; much in Bislish.
- **Entry data:** English-span acceptance flags.
- **Typical errors:** none specific.
- **Teach and test:** job-talk tasks.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phones, load, data, apps, social media, Bislish verbs; ~60 lemmas.
- **Entry data:** affixed English root patterns.
- **Typical errors:** avoiding affixation.
- **Teach and test:** with `bislish-verbs`.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, boarding house, condo, utilities, barangay, neighbours; ~50 lemmas.
- **Entry data:** origin tags.
- **Typical errors:** none specific.
- **Teach and test:** landlord scenarios.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** IDs, barangay clearance, banks, remittances, visas for foreign partners, offices; ~50 lemmas.
- **Entry data:** English forms (forms are in English).
- **Typical errors:** none specific.
- **Teach and test:** office scenarios.

#### `false-friends` · B1 · vocabulary
- **Scope:** Spanish- and English-derived words with shifted meanings, keyed by native language.
- **Entry data:** etymon, shifted meaning, affected native languages.
- **Typical errors:** es, pt-BR, fr cognate trust.
- **Teach and test:** alert cards; recognition items.

#### `cultural-values-vocab-ceb` · B1 · vocabulary
- **Scope:** *ulaw, utang kabubut-on, tinabangay, malasakit, bahala na*, Bisdak pride.
- **Entry data:** explanation notes; avoid stereotyping *(judgement)*.
- **Typical errors:** one-word translations.
- **Teach and test:** scenario interpretation.

#### `tagalog-cebuano-false-friends` · B1 · vocabulary
- **Scope:** look-alikes (map examples *langgam*, *libog* [I]).
- **Entry data:** Tagalog meaning, Cebuano meaning, embarrassment flag; sexual meanings taught only as "avoid this confusion" (map judgement call 13).
- **Typical errors:** Tagalog knowers.
- **Teach and test:** alerts; list needs bilingual review.

#### `nasal-assimilation-ceb` · B1 · pronunciation
- **Contrast:** final nasal of *mang-*/*pang-* merges with root-initial consonant.
- **Scoring:** visible in spelling and transcript.
- **Minimal-pair families:** prefix + root classes (p/b → m, t/d/s → n, k → ng, with deletion of the root consonant) [I].
- **Teach and test:** pattern drills.

#### `intonation-and-particles-ceb` · B1 · pronunciation
- **Contrast:** statement, question and list melodies; attitude on final particles.
- **Scoring:** not from transcript.
- **Minimal-pair families:** same label frame with different particle melody (real audio only).
- **Teach and test:** listening discrimination.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** real conversation.
- **Frame (labels):** *kanang, kuan, unsa to, bitaw, ambot*, English *so, like*.
- **Register boundary:** informal; avoid in formal tasks.
- **Teach and test:** recognition; natural use in speaking tasks.

#### `idioms` · B1 · phrasing
- **Situation:** frequent idioms, body-part expressions.
- **Frame (labels):** attested idioms only (map grading §5).
- **Register boundary:** idiom by register tag.
- **Teach and test:** meaning matching from clips.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling events in order.
- **Frame (labels):** *una, unya, dayon, pagkahuman, sa katapusan*.
- **Register boundary:** neutral.
- **Teach and test:** picture sequences.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and justifying views.
- **Frame (labels):** *para nako*, *sa akong tan-aw*, *feeling nako*.
- **Register boundary:** Bislish fine informally.
- **Teach and test:** opinion prompts with reasons.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why.
- **Frame (labels):** *kay, tungod kay, mao nga, busa*.
- **Register boundary:** *busa* more formal.
- **Teach and test:** cause-effect pairs.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** sellers, landlords, customer service.
- **Frame (labels):** `accidental-na` for unintended damage, polite softeners.
- **Register boundary:** avoid confrontation; face-saving.
- **Teach and test:** complaint role-plays.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future goals.
- **Frame (labels):** *unta, plano, damgo*.
- **Register boundary:** neutral.
- **Teach and test:** goal talk.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment sections.
- **Frame (labels):** Bislish reactions, particles.
- **Register boundary:** avoid sounding arrogant (`online-tone-and-register` later).
- **Teach and test:** reply to real comments (captured, attested).

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** gist of article, post, message.
- **Frame (labels):** *kuno*, connectors.
- **Register boundary:** neutral.
- **Teach and test:** summary tasks scored by key-point coverage.

#### `checking-understanding` · B1 · phrasing
- **Situation:** clarifying.
- **Frame (labels):** tag questions; the words *buot*, *ipasabot* and *sabot* (mean, understand) [I].
- **Register boundary:** polite with elders.
- **Teach and test:** clarification role-plays.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a Cebuano speaker and a non-speaker (partner families).
- **Frame (labels):** *kuno*, *ingon siya*.
- **Register boundary:** keep politeness of the original.
- **Teach and test:** mediation tasks.

#### `formal-register` · B1 · register
- **Situation:** news, church, school, government.
- **Frame:** fuller forms, fewer English words, formal connectors.
- **Register boundary:** formal vs Bislish.
- **Teach and test:** register identification; formal rewrites.

#### `indirect-refusals-ceb` · B1 · register
- **Situation:** declining without "no"; reading others' soft refusals.
- **Frame:** *sige lang*, "later", "I'll see" chunks; *ulaw*.
- **Register boundary:** direct refusal to elders is face-threatening.
- **Teach and test:** interpret responses; choose a soft refusal.

#### `bislish-register-choice` · B1 · register
- **Situation:** where heavy Bislish fits and where fuller Cebuano is expected.
- **Frame:** setting-to-register mapping.
- **Register boundary:** radio, church, provincial elders, formal writing → fuller Cebuano.
- **Teach and test:** setting-choice items; flag heavy English in formal tasks.

### B2

#### `benefactive-voice-ceb` · B2 · grammar
- **Form:** *i-*/*gi-* with the beneficiary as topic.
- **Meaning and use:** do something for someone (cook for, buy for).
- **Typical errors:** confusing with conveyance *i-* (same affix, different topic role).
- **Teach and test:** role-identification items; production in gift scenarios.

#### `instrumental-ipang-ceb` · B2 · grammar · recognition only
- **Form:** *ipang-* (instrument as topic), *ika-* (cause as topic).
- **Meaning and use:** mainly written and formal; rare in speech.
- **Typical errors:** n/a for production.
- **Teach and test:** recognition only (listening and multiple choice); needs the FE-21 recognition-only exemption (map grading §1; `docs/curriculum/README.md` [V-doc]).

#### `stacked-affixes-ceb` · B2 · grammar
- **Form:** combined affixes read outside-in (*makapa-*, *gipa-*, *nagpaka-*).
- **Meaning and use:** causative + potentive + voice combinations in real speech.
- **Typical errors:** reading inside-out.
- **Teach and test:** decomposition tasks; analyser output as answer key.

#### `counterfactuals-ceb` · B2 · grammar
- **Form:** *kon … pa unta* with completed forms.
- **Meaning and use:** unreal past (if I had…).
- **Typical errors:** unreal forms (open condition) instead.
- **Teach and test:** regret scenarios.

#### `formal-connectors-ceb` · B2 · grammar
- **Form:** *busa, apan, sanglit, aron, tungod kay, samtang, bisan pa man*.
- **Meaning and use:** news and essays; web text ranks *apan* in the top 40 forms [V computed, §4].
- **Typical errors:** spoken *pero*/*kay* in formal writing.
- **Teach and test:** register rewriting.

#### `nominalised-predicates-ceb` · B2 · grammar
- **Form:** clefts with nominalised verbs.
- **Meaning and use:** focus and contrast in argument.
- **Typical errors:** voice mismatch inside the nominalisation.
- **Teach and test:** reformulate for emphasis.

#### `agentless-object-voice-ceb` · B2 · grammar
- **Form:** *gi-* verbs without an actor phrase.
- **Meaning and use:** news reports and notices (map: Superbalita *gipadakop* headline form [V-doc]).
- **Typical errors:** building an English-style passive.
- **Teach and test:** headline reading; rewrite with/without agent.

#### `tense-mood-nuance-ceb` · B2 · grammar
- **Form:** unreal *mo-* for hypothetical and habitual, *hapit* (nearly), unreal forms in polite requests.
- **Meaning and use:** fine shades of reality and politeness.
- **Typical errors:** reading *mo-* as future only.
- **Teach and test:** interpretation tasks.

#### `ellipsis-and-reference-ceb` · B2 · grammar *(added 9 Dec 2026)*
- **Form:** zero topic/actor when known; *kini, kana, kadto* as anaphors; *siya* for he/she; resumptive *mao*.
- **Meaning and use:** following who is who in stories, radio and news; avoiding over-explicit pronouns.
- **Typical errors:** repeating full nouns (en, fr); losing track of *siya* referents (no gender cue).
- **Teach and test:** who-does-what tracking in real audio; rewrite a repetitive text with ellipsis.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** *balita*, arrests, injuries, deaths, investigations; ~100 lemmas, rank band 3,001–5,000.
- **Entry data:** register tag (tabloid vs broadcast).
- **Typical errors:** none specific.
- **Teach and test:** headline and clip comprehension.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** government, elections, barangay, province, Capitol, courts, social issues; ~100 lemmas.
- **Entry data:** English-span flags.
- **Typical errors:** none specific.
- **Teach and test:** news segments; neutral framing *(judgement)*.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** prices, inflation, jobs, tourism, OFW work, remittances; ~80 lemmas, mostly Bislish.
- **Entry data:** English-span flags.
- **Typical errors:** none specific.
- **Teach and test:** economy news.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** typhoons, floods, earthquakes, sea and reefs, climate, health science; ~80 lemmas.
- **Entry data:** technical English tagged.
- **Typical errors:** none specific.
- **Teach and test:** disaster bulletins.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** Bisrock, Bisaya pop, film, *balak*, *sugilanon*, festivals; ~60 lemmas.
- **Entry data:** genre tags.
- **Typical errors:** none specific.
- **Teach and test:** song and review comprehension.

#### `word-building` · B2 · vocabulary
- **Scope:** *ka- … -an*, *tig-*, *pang-*, *ma- … -on*, *ka-* derivations.
- **Entry data:** derivation family links in the lexicon.
- **Typical errors:** wrong affix for abstract nouns.
- **Teach and test:** derive and decode families.

#### `connected-speech-reductions` · B2 · pronunciation
- **Contrast:** dropped vowels, merged particles, clipped pronouns in fast speech.
- **Scoring:** recognition only in practice; transcript tolerance.
- **Minimal-pair families:** full vs reduced recordings (real audio).
- **Teach and test:** fast-speech dictation.

#### `argument-connectors` · B2 · phrasing
- **Situation:** ordering an argument.
- **Frame (labels):** *una*, *dugang pa*, *sa laing bahin*, *busa* [I].
- **Register boundary:** formal vs spoken.
- **Teach and test:** structured talks.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and opposing.
- **Frame (labels):** *bisan pa, apan, pero, bisan pa man*.
- **Register boundary:** *apan* formal.
- **Teach and test:** pro/con tasks.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting views and moving on.
- **Frame (labels):** question softeners, turn-giving with titles.
- **Register boundary:** deference to elders and seniors.
- **Teach and test:** group discussion tasks.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame (labels):** *tingali, basin, morag, medyo* (builds on `epistemic-basin-tingali-ceb`).
- **Register boundary:** over-certainty sounds arrogant.
- **Teach and test:** hedge a blunt claim.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group chats and shared tasks.
- **Frame (labels):** reply linking, disagreement softeners.
- **Register boundary:** Bislish normal.
- **Teach and test:** simulated group chat.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without shaming.
- **Frame (labels):** hedges, *unta*, indirectness.
- **Register boundary:** public shaming is a strong taboo (*ulaw*).
- **Teach and test:** reply choice ranking.

#### `reformulating` · B2 · phrasing
- **Situation:** saying it another way.
- **Frame (labels):** the fixed chunk *buot ipasabot* and the noun *pasabot* (meaning) [I].
- **Register boundary:** neutral.
- **Teach and test:** paraphrase tasks.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on arguments from news or radio.
- **Frame (labels):** *kuno*, reporting verbs, stance words.
- **Register boundary:** keep the source's stance separate.
- **Teach and test:** mediation from real segments.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** claim, reasons, example, conclusion.
- **Frame (labels):** formal connectors.
- **Register boundary:** formal Cebuano or English in writing.
- **Teach and test:** short argued text.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb–noun pairs.
- **Frame (labels):** collocations with voice affixes; Bislish equivalents.
- **Register boundary:** formal vs Bislish pairs tagged.
- **Teach and test:** collocation completion from attested pairs (frequency data).

#### `professional-writing-register` · B2 · register
- **Situation:** work emails, reports, notices.
- **Frame:** mostly English or formal Cebuano.
- **Register boundary:** when each is expected.
- **Teach and test:** choose language/register for a workplace text.

#### `bisaya-social-varieties` · B2 · register · recognition only
- **Situation:** Davao Bisaya with Tagalog words, conyo, English-heavy Cebu City speech, provincial speech, youth styles.
- **Frame:** recognition of markers of each variety.
- **Register boundary:** not graded as production.
- **Teach and test:** variety identification from real clips.

### C1

#### `deep-affixation-recognition-ceb` · C1 · grammar · recognition only
- **Form:** affixes met mainly in literature, radio drama and formal prose.
- **Meaning and use:** decoding, not producing.
- **Typical errors:** n/a for production.
- **Teach and test:** recognition only; FE-21 exemption needed (map grading §1).

#### `creative-affixation-ceb` · C1 · grammar
- **Form:** *pa-* for pretending, affixed English roots, slang affixation.
- **Meaning and use:** comedy, comments and vines.
- **Typical errors:** producing unattested coinages as if standard.
- **Teach and test:** decode attested examples from captions; light production in play tasks only.

#### `formal-syntax-control-ceb` · C1 · grammar
- **Form:** long sentences, stacked relatives, nominalisations.
- **Meaning and use:** essays, speeches, formal writing.
- **Typical errors:** voice drift across clauses.
- **Teach and test:** extended writing with rubric on voice consistency.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** school and university Cebuano with English terms that usually replace it; rank band 5,001–7,000.
- **Entry data:** English-equivalent flag; Mother Tongue-Based education terms [I].
- **Typical errors:** none specific.
- **Teach and test:** lecture and textbook comprehension.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** *panultihon* and references to songs, comedy, film, local history.
- **Entry data:** attested only, with source.
- **Typical errors:** literal reading.
- **Teach and test:** explain-the-reference tasks.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms of native, Spanish, English and Tagalog origin.
- **Entry data:** origin and register tags.
- **Typical errors:** register clash.
- **Teach and test:** best-word choice.

#### `youth-slang-recognition-ceb` · C1 · vocabulary · recognition only
- **Scope:** Bisaya gay lingo and fast-changing online slang.
- **Entry data:** date-stamped attestation; expiry review *(judgement)*.
- **Typical errors:** n/a for production.
- **Teach and test:** recognition only; never graded as production.

#### `deep-binisaya-lexicon` · C1 · vocabulary · recognition only
- **Scope:** literary and purist words natives recognise but rarely say.
- **Entry data:** register and attestation.
- **Typical errors:** n/a for production.
- **Teach and test:** recognition only (map judgement call 4 questions the list).

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** sarcasm, teasing, surprise, emphasis melodies.
- **Scoring:** not from transcript.
- **Minimal-pair families:** same words, different attitude (real audio).
- **Teach and test:** attitude identification.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** arguing a case.
- **Frame (labels):** formal connectors and Bislish argument styles.
- **Register boundary:** face-saving in public.
- **Teach and test:** debate tasks with rubric.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining Bisaya references to outsiders and vice versa.
- **Frame (labels):** definitional and comparative frames.
- **Register boundary:** avoid stereotyping.
- **Teach and test:** explanation tasks.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** fast conversation.
- **Frame (labels):** idioms and particles in real time.
- **Register boundary:** attested idioms only.
- **Teach and test:** conversation simulations.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** teasing and sarcasm in comedy, radio, comments.
- **Frame (labels):** intonation plus particles.
- **Register boundary:** teasing elders is risky.
- **Teach and test:** interpret irony in clips.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group.
- **Frame (labels):** open questions, summaries.
- **Register boundary:** seniority norms.
- **Teach and test:** facilitation tasks.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** *istorya* and *sugilanon*: long, funny or scary stories.
- **Frame (labels):** narrative forms, suspense particles.
- **Register boundary:** horror and ghost-story conventions.
- **Teach and test:** extended narration.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining Cebuano, Tagalog and English sources.
- **Frame (labels):** reporting and comparing.
- **Register boundary:** neutral.
- **Teach and test:** synthesis tasks.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** jokes, parody songs, puns, vines, comedy duos.
- **Frame (labels):** attested jokes only.
- **Register boundary:** no ethnic or accent mockery (`docs/languages/ceb.md` §6 [V-doc]).
- **Teach and test:** explain-the-joke tasks.

#### `written-cohesion` · C1 · phrasing
- **Situation:** linking paragraphs.
- **Frame (labels):** formal connectors, reference (builds on `ellipsis-and-reference-ceb`).
- **Register boundary:** formal writing.
- **Teach and test:** cohesion rubric.

#### `register-switching` · C1 · register
- **Situation:** moving between formal Cebuano, Bislish, Tagalog and English.
- **Frame:** setting and audience cues.
- **Register boundary:** appropriateness by setting.
- **Teach and test:** switch tasks.

#### `online-tone-and-register` · C1 · register
- **Situation:** comments, group chats, posts.
- **Frame:** respect, teasing, arrogance risk.
- **Register boundary:** public vs private.
- **Teach and test:** tone judgements.

#### `strong-language-awareness` · C1 · register · recognition only
- **Situation:** swearing and insults.
- **Frame:** strength scale, labels only.
- **Register boundary:** learners should not use them; never produced in tasks.
- **Teach and test:** recognition only, with content warnings.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** tabloid, broadsheet and radio news; *balak* and *sugilanon*.
- **Frame:** register markers.
- **Register boundary:** genre norms.
- **Teach and test:** register identification.

### C2

#### `regional-cebuano-recognition` · C2 · grammar · recognition only
- **Form:** Boholano, Leyte, Davao, Negros and southern Cebu forms.
- **Meaning and use:** understand regional speech; Boholano *y* as [dʒ] [V-doc: map].
- **Typical errors:** n/a for production.
- **Teach and test:** recognition only; FE-21 exemption.

#### `archaic-literary-forms-ceb` · C2 · grammar · recognition only
- **Form:** older literature, songs, prayers, Spanish-style spellings.
- **Meaning and use:** reading older texts.
- **Typical errors:** n/a for production.
- **Teach and test:** recognition only; Gutenberg PD texts as sources [V-doc: asian.md §10].

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** what a native, Spanish, English or Tagalog choice says about speaker and moment.
- **Entry data:** connotation notes.
- **Typical errors:** register clash.
- **Teach and test:** connotation ranking.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literature, poetry and oratory vocabulary; rank band 7,001–10,000+.
- **Entry data:** attestation source.
- **Typical errors:** none specific.
- **Teach and test:** literary reading.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** stress, glottal stops and melody under full control.
- **Scoring:** later phoneme scorer only.
- **Minimal-pair families:** all stress/glottal families.
- **Teach and test:** outside level-up (D8).

#### `regional-accents` · C2 · pronunciation · recognition only
- **Contrast:** Bohol, Leyte, Mindanao, Negros accents; Cebuano of other-language speakers.
- **Scoring:** recognition only.
- **Minimal-pair families:** n/a.
- **Teach and test:** accent identification from real clips.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** layered allusions to songs, films, politics, religion.
- **Frame (labels):** attested only.
- **Register boundary:** religion and politics sensitivity.
- **Teach and test:** decoding tasks.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding to agreement with face saved.
- **Frame (labels):** hedges, inclusive *ta*.
- **Register boundary:** *ulaw*.
- **Teach and test:** consensus simulations.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, irony in news, radio, columns.
- **Frame (labels):** analytic vocabulary.
- **Register boundary:** formal.
- **Teach and test:** text analysis.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise qualification.
- **Frame (labels):** particles, adverbs, verb forms.
- **Register boundary:** all.
- **Teach and test:** precision rewriting.

#### `genre-conventions` · C2 · phrasing
- **Situation:** column, speech, review, formal letter.
- **Frame (labels):** genre templates described by label.
- **Register boundary:** genre norms.
- **Teach and test:** genre writing.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** bashers and misunderstandings.
- **Frame (labels):** de-escalation moves.
- **Register boundary:** public face.
- **Teach and test:** response choice and writing.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** smooth mid-sentence rephrasing.
- **Frame (labels):** repair markers (*kuan*, *ay*, *I mean*).
- **Register boundary:** all.
- **Teach and test:** spontaneous speech rubric.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what Bislish, Tagalog-mixing, provincial and deep Binisaya signal.
- **Frame:** identity and class; relation with Manila.
- **Register boundary:** never mock accents.
- **Teach and test:** discussion and analysis.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** government, church, diplomatic Cebuano.
- **Frame:** formal register markers.
- **Register boundary:** institutional norms.
- **Teach and test:** formal text production.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** Visayas–Mindanao, Manila, diaspora, foreign partners.
- **Frame:** mediation strategies.
- **Register boundary:** both sides' face.
- **Teach and test:** mediation tasks.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** (map "Pronunciation inventory notes" [V-doc], with KWF 2022 [V-doc] where the map
read it; the rest [I]):
- **Vowels:** five letters (*a e i o u*) over a historical three-vowel system /a i u/; *e*
  and *o* are mostly variants of /i/ and /u/ in native words. No reduction to schwa; unstressed
  vowels stay full. Loans keep five distinct vowels.
- **Consonants:** /p t k b d g ʔ m n ŋ s h l ɾ w j/; /f v z/ and others in loans. *p t k* are
  unaspirated. The glottal stop is a full phoneme (word-final, before written initial vowels,
  between vowels), written only as an internal hyphen in some words.
- **Length:** not phonemic [I].
- **Stress and final glottal stop:** lexical and contrastive; KWF's four accent marks (acute,
  grave, circumflex, macron) encode the combinations of stress and final glottal stop, and
  everyday writing omits them [V-doc: map, KWF 2022 §1.2, §9].
- **Tone:** none. Pitch accent: none [I].

**Hard contrasts by native language** (keyed to concept ids):
| Native | Hardest points |
|---|---|
| en | aspiration of *p t k* (`tapped-r-plain-stops-ceb`), initial *ng* (`ng-velar-nasal-ceb`), dropped glottal stops (`glottal-stop-ceb`), vowel reduction (`vowels-ceb`) |
| es | glottal stop, initial *ng*; tap and unaspirated stops transfer well |
| zh-Hans | final consonants and glottal stop; tap; must not put pitch on every syllable (`stress-ceb`) |
| hi | initial *ng*, glottal stop; stops and tap transfer well |
| pt-BR | unstressed vowel reduction, palatalised *t/d* before *i*, glottal stop, initial *ng* |
| fr | lexical stress (phrase-final habit), glottal stop, initial *ng*, *h* |

**Connected speech:** clitic *'y* for *ang* after vowels; contractions (*wa*, *di*, *unsay*,
*kog*) (`colloquial-contractions-ceb`); vowel syncope under suffixation
(`affix-sound-changes-ceb`); nasal assimilation of *mang-/pang-* (`nasal-assimilation-ceb`);
fast-speech merging of particles and pronouns (`connected-speech-reductions`).

**Intonation:** rising final contour marks yes/no questions when *ba* is absent
(`question-intonation`); final particles carry attitude (`intonation-and-particles-ceb`);
sarcasm and teasing melodies at C1 (`expressive-intonation`). All [I]; no instrumental study
was consulted today.

**Script–sound mapping:** near-phonemic Latin orthography (KWF 2022). Irregular points: *mga*
read *manga*; *ng* is one letter; the glottal stop is unwritten except the internal hyphen;
stress unwritten; *o/u* and *e/i* written by rule in native words (`o-u-spelling-rule`) and
freely in chat. Reading aloud is therefore easy for segments and hard for stress and glottal
stops, which the lexicon must supply.

**What ASR and TTS can do** [V-doc: `docs/languages/ceb.md` §4 and the map]: no vendor streams
Cebuano ASR with a published accuracy; no vendor pronunciation scorer exists (Azure's
assessment does not list `ceb-PH`). The plan is forced alignment with an open model
(Omnilingual `ceb_Latn`) plus reference-audio comparison, outside level-up (D8). From a
transcript only: wrong stress or glottal stop that yields another lexicon word, dropped
markers or particles, wrong voice affixes. Not from a transcript: vowel quality, the tap,
aspiration, glottal stops without a minimal pair, intonation.

**The pronunciation card must show:** the word in KWF spelling without marks; a stress mark
and a final-glottal symbol from the lexicon (accent-mark notation optional, as in the KWF
guide); IPA-style respelling for /ŋ/ and /ʔ/; reference audio from a native recording or a
licensed TTS voice; for affixed forms, the root and where stress moved.

---

## §4 Frequency vocabulary plan

**The situation.** No published, lemmatised Cebuano frequency list with a commercial-clear
licence was found today. The usual candidates fail for Cebuano: FrequencyWords has no
Cebuano file (`content/2018/ceb/ceb_50k.txt` returned HTTP 404 today [V]); the Leipzig
Corpora Collection download page served an anti-bot challenge ("Making sure you're not a
bot!") instead of content, so its Cebuano holdings and terms were **not verified** today;
the Omnilingual ASR corpus card (CC BY 4.0 [V]) does not list `ceb` [V computed: no match in
the card]; Common Voice has no Cebuano locale [V-doc: `docs/languages/ceb.md` §2.1]; wordfreq
has no Cebuano [I, not checked today]. So Okiri builds its own list from licence-clear text.

### 4.1 Primary source (licence checked today)

**FineWeb-2, configuration `ceb_Latn`** (`HuggingFaceFW/fineweb-2`, Hugging Face), filtered.
- **URL:** https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (card read today from
  `raw/main/README.md`; dataset commit `af9c13333eb981300149d5ca60a8e9d659b276b9`, last
  modified 2025-10-27 per the API [V]).
- **Licence, quoted from the card [V, 9 Dec 2026]:** "The dataset is released under the
  **Open Data Commons Attribution License (ODC-By) v1.0** license. The use of this dataset is
  also subject to CommonCrawl's Terms of Use." The card's YAML header reads `license: odc-by`.
- **ODC-By 1.0, quoted from https://opendatacommons.org/licenses/by/1-0/ [V, 9 Dec 2026]:**
  §3.1 "These rights explicitly include commercial use, and do not exclude any field of
  endeavour." §4.3 "Creating and Using a Produced Work does not require the notice in Section
  4.2. However, if you Publicly Use a Produced Work, You must include a notice … that Content
  was obtained from the Database". Example notice: "Contains information from DATABASE NAME
  which is made available under the ODC Attribution License." "Convey" excludes "interaction
  with a user through a computer network, or creating and Using a Produced Work, where no
  transfer of a copy of the Database or a Derivative Database occurs."
- **Common Crawl Terms of Use, https://commoncrawl.org/terms-of-use [V, 9 Dec 2026]:** a
  "limited, non-assignable, non-transferable, non-sublicensable, non-exclusive, limited
  license to access and use the Service", and "you agree to respect the copyrights and other
  applicable rights of third parties in and to the material contained therein." Okiri stores
  counts (facts), not the crawled text, so third-party copyright in the pages is not
  reproduced *(judgement; lawyer question 1 in §5)*.
- **Size:** one train parquet of 278,729,603 bytes and one test parquet of 2,891,938 bytes
  [V, Hugging Face API tree listing today].

**What the data look like** [V computed today from `data/ceb_Latn/test/000_00000.parquet`,
regex tokeniser `[a-zñ]+(-[a-zñ]+)*` on lowercased text]:
| Subset | Documents | Word tokens | Word types | Top 1,000 forms cover | Top 3,000 | Top 5,000 | Top 10,000 |
|---|---|---|---|---|---|---|---|
| Whole test split | 2,017 | 1,135,183 | 60,134 | 72.2% | 82.3% | 86.6% | 91.6% |
| After removing the three groups below | 1,082 | 600,095 | 41,957 | 71.5% | 82.1% | 86.7% | 92.0% |

Removed groups: `ceb.wikipedia.org` (180 documents; Lsjbot-style stubs), hosts beginning
`ceb.` other than Wikipedia (691 documents, 34% of the split: e.g. `ceb.martech.zone`,
`ceb.eturbonews.com`, `ceb.rayhaber.com`; the pattern of a language subdomain on non-Filipino
sites suggests machine translation [I]), and religious publishers (`www.jw.org`,
`www.biblica.com`, 64 documents; formal/archaic register, excluded by `docs/languages/ceb.md`
§2.1 [V-doc]). Top forms after filtering include *sa, nga, ang, mga, ug, ka, usa, kini, dili,
imong, na, alang, og, adunay* and *mao* [V computed]. Note the written-web register: *alang*
(formal "for"), *apan*, *adunay* rank high, and *kung* (Tagalog spelling) out-ranks *kon* in
this sample [V computed: 4,064 vs 1,933 in the whole split], which supports the map's
tolerant grading of *kung*. English function words are present (*the* 1,528 tokens after
filtering) and must be removed by the span tagger.

**Why this is the primary source even though it is written web text** *(judgement)*: it is
the only large Cebuano corpus whose licence was verified today as allowing commercial use with
attribution only and no share-alike. `docs/languages/ceb.md` §2.1 [V-doc] makes Okiri's pool
captions the primary *ranking* signal and says FineWeb-2 is "never the ranking source". This
plan reconciles the two: FineWeb-2 (filtered) gives the **licence-clear base ranks** and the
spelling-variant lexicon from day one; Okiri's own caption counts **re-rank** the list once
the pool passes ~2M running words (blend weight moving towards speech as the pool grows).
Caption counts are Okiri's own measurements, not a third-party database, but storing
transcripts needs the terms review already open in `backend-clip-pool.md` [V-doc: as cited in
`vocabulary-frequency-plan.md` §1.1]. Owner decision in §5.

### 4.2 Fallback and companions

- **FLEURS `ceb_ph`** (`google/fleurs`): card YAML `license: cc-by-4.0` and "All datasets are
  licensed under the Creative Commons license (CC-BY)" [V, card read today,
  https://huggingface.co/datasets/google/fleurs]. 1,932 unique sentences, 48,769 words
  [V-doc: `docs/languages/ceb.md` §2.1]. Read speech of translated sentences: a comparison
  set and the speech-side sanity check, too small to rank beyond the top ~1,000.
- **Okiri pool captions:** see above; the re-ranking source.
- **If FineWeb-2 became unusable:** FLEURS + pool captions only, with the top 1,000 frozen
  from them and the rest ordered by the hand lists (map: kin titles, particles, number
  systems, markers, pronouns, the three wheres) *(judgement)*.
- **Not used for ranks:** Cebuano Wikipedia (bot stubs; CC BY-SA); Bible text; the KWF 2022
  guide (all rights reserved [V-doc]; rules only).

### 4.3 Lemmatiser and segmenter

- **No published Cebuano lemmatiser with a clear licence is known to me** [I]. Okiri builds
  its own **affix analyser** on the Tagalog analyser engine with the Cebuano affix table
  (`docs/languages/ceb.md` §2.2 [V-doc]): actor *mo-, mi-, ni-, nag-, naga-, ga-, mag-,
  maka-, naka-, mang-, nang-, magpa-*; object *gi-, gina-, -on*; locative *-an, gi- … -an*;
  conveyance *i-, gi-*; potentive *ma-, na-*; commands *-a, -i*; nouns *pag-, ka- … -an,
  tig-, inig-*; plus vowel syncope, nasal assimilation and reduplication. **Licence:**
  Okiri's own code (proprietary); its rules are not derived from a licensed database.
- **Lexicon for the analyser:** kaikki.org's machine-readable Cebuano extract of English
  Wiktionary (16,218 distinct words [V, https://kaikki.org/dictionary/Cebuano/index.html,
  read today]). The page does not state a licence; Wiktionary text is CC BY-SA (and GFDL)
  [I]. Use it **server-side to validate** analyser output; do not ship a lemma map copied
  from it, or ship that map as a separate CC BY-SA file (below).
- **Test set:** UD Cebuano-GJA, "License: CC BY-SA 4.0" [V, README at
  https://github.com/UniversalDependencies/UD_Cebuano-GJA, read today]; sentences from
  Tatoeba, Bunye & Yap (1971) and Tanangkingsing's grammar. Used only to test the analyser,
  never shipped, never quoted in content.
- **Segmenter:** lowercase; keep hyphen-internal words as one token (*bag-o*, *gún-ob*
  spellings with a glottal hyphen); split *'y* and contracted forms (*unsay* → *unsa* +
  *'y*); split Bislish affix + English root at the hyphen and route the English root to the
  English span counts; three-way span tagger (Cebuano / English / Tagalog) before counting
  (`docs/languages/ceb.md` §2.2 [V-doc]).

### 4.4 Normalisation

- **o/u and e/i:** map native words to the KWF spelling (u in first and middle syllables, o
  in the last) before counting; keep loans as spelled.
- **Chat spellings:** *jud* → *gyud*, *sad* → *sab*, *kaau* → *kaayo*, *kung* → *kon*
  (counted under *kon*, with the variant count kept for the grader's acceptance list).
- **og/ug:** cannot be normalised by form alone (marker vs conjunction); count the surface
  form and let the analyser assign by context; report the ambiguity rate.
- **Accent marks:** strip (KWF says they are not used in writing [V-doc]); stress comes from
  the lexicon.
- **Counting unit:** root + affix pattern (map "Vocabulary targets"), not surface form.
- **Excluded from Cebuano ranks:** English and Tagalog spans, proper names, numbers in
  digits, URLs.

### 4.5 Rank bands per level

Cumulative lemma targets from the map (planning numbers, not measurements):
| Level | Rank band (root + affix pattern) | Cumulative target |
|---|---|---|
| A1 | 1–1,000 | ~1,000 |
| A2 | 1,001–2,000 | ~2,000 |
| B1 | 2,001–3,000 | ~3,000 |
| B2 | 3,001–5,000 | ~5,000 |
| C1 | 5,001–7,000 | ~7,000+ |
| C2 | 7,001–10,000+ | ~10,000+ |

Hand-pinned at A1 whatever the corpus says: markers, pronouns, kin titles, the particles of
`basic-particles-ceb`, the three number systems, the three wheres (map and brief). Form
coverage on filtered web text (above) is ~72% at 1,000 forms and ~87% at 5,000; root-level
coverage will be higher; the speech-side curve must be measured on captions.

### 4.6 Share-alike consequence (`vocabulary-frequency-plan.md` §1.2 reasoning [V-doc])

- **FineWeb-2 (ODC-By 1.0) and FLEURS (CC BY 4.0): no share-alike.** A server-only rank
  table is a Produced Work used internally; nothing must be released. If a derived rank table
  ships in the app, it is a Derivative Database being conveyed: ship it under ODC-By with the
  licence URI and keep Common Crawl/FineWeb-2 notices intact (§4.2 of the licence); add an
  About → Credits notice of the §4.3 kind, e.g. "Contains information from FineWeb-2 which is
  made available under the ODC Attribution License", plus CC BY attribution to FLEURS
  (Conneau et al.) if FLEURS counts are blended in.
- **Wiktionary/kaikki (CC BY-SA, [I]) and UD Cebuano-GJA (CC BY-SA 4.0 [V]):** share-alike
  would attach only to a shipped file derived from them. Rule: keep them server-side for
  validation and testing; if a lemma map derived from Wiktionary must ship, ship it as its own
  CC BY-SA 4.0 file, published DRM-free at a public URL, separate from the ODC-By rank table
  and from Okiri's glosses (same pattern as the French plan).
- **Okiri's glosses, lessons and code** are not derived from any of these and need no release.

---

## §5 Open questions and owner decisions

1. **Owner decision: primary frequency source.** This plan makes filtered FineWeb-2 the
   licence-clear base and pool captions the re-ranker, against the brief's "never the ranking
   source" for FineWeb-2. Accept, or keep FineWeb-2 out of ranks and wait for ≥2M words of
   captions (which also waits on the transcript-storage terms review).
2. **Lawyer:** does Common Crawl's "respect the copyrights … of third parties" clause bear on
   word counts derived from crawled pages (expected: no, counts are facts)? Is a shipped
   10,000-row ODC-By rank table plus in-app notice enough?
3. **Leipzig Corpora Collection:** re-try the Cebuano download page from a normal browser;
   if it has Cebuano news or web corpora under CC BY 4.0 it is a second licence-clear base.
4. **Machine-translated web text:** confirm that the `ceb.*` subdomain sites are machine
   translations (here only inferred [I]) and extend the filter with a classifier.
5. **Map example column:** fourteen [I] example sentences were replaced with labels today;
   two- and three-word [I] chunks remain (e.g. noun phrases with *nga*, *ka* counting). The
   resolver should decide whether these count as invented text under `can-do.md` §3.
6. **New concepts' forms are [I]:** `spatial-nouns-motion-ceb` (whether the ground noun joins
   with *sa* or *nga*), `quantifiers-ceb` (linker after *daghan*, *pipila*),
   `epistemic-basin-tingali-ceb` (the strength order), `mao-identification-ceb` and
   `negative-indefinites-ceb` need the AI reviewers' checks against Wolff 1972 and Bunye &
   Yap 1971; no native check exists.
7. **`docs/curriculum/README.md`** still shows ceb at 200 concepts (53/42/40/27/22/16); it
   is not in this session's file set, so the index owner should update it to 208
   (54/47/41/28/22/16).
8. **Carried from the map:** judgement calls 1–13 (placements, *ni-* vs *mi-*, the *wala*
   form, recognition-only list and the FE-21 exemption for four grammar concepts, Bislish
   acceptance lists, naming, Tagalog as a native language).

---

## §6 Sources

**Read or fetched today (9 December 2026) [V]:**
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (README
  at `raw/main/README.md`), API metadata at
  https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2 and the `ceb_Latn` tree
  listings; test parquet downloaded and counted.
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs (README).
- FrequencyWords README and LICENSE: https://github.com/hermitdave/FrequencyWords (raw
  files); `content/2018/ceb/ceb_50k.txt` → HTTP 404.
- Leipzig Corpora Collection, https://wortschatz.uni-leipzig.de/en/download/Cebuano → anti-bot
  page only (not verified).
- UD Cebuano-GJA README: https://github.com/UniversalDependencies/UD_Cebuano-GJA
- kaikki.org Cebuano index: https://kaikki.org/dictionary/Cebuano/index.html
- Omnilingual ASR corpus card: https://huggingface.co/datasets/facebook/omnilingual-asr-corpus

**Okiri documents [V-doc]:** `docs/curriculum/ceb.md` (the map, including its KWF 2022
readings of 8 December 2026); `docs/curriculum/can-do.md`; `docs/curriculum/README.md`;
`docs/curriculum/notes/README.md`; `docs/languages/ceb.md` (§2 frequency plan, §4 speech,
§6 sensitivity); `docs/content-sources/by-language/asian.md` §10;
`docs/vocabulary-frequency-plan.md` §1.

**Reference works, not opened today [I]:** Wolff, *A Dictionary of Cebuano Visayan* (1972);
Wolff, *Beginning Cebuano* (1966–67); Bunye & Yap, *Cebuano Grammar Notes* and *Cebuano for
Beginners* (1971); Tanangkingsing, *A Functional Reference Grammar of Cebuano* (2009); KWF,
*Giya sa Ortograpiyang Sinugbuánong Binisayâ (Sebwáno)* (2022, read on 8 December for the map).
