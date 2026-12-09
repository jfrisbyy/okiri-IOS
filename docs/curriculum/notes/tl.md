# Tagalog / Filipino (tl): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026. AI only: no native speaker
or Filipino linguist has reviewed these notes, and none is assumed or promised. Two
independent AI reviewer passes are the next step (`docs/curriculum/reviews/tl.md`, the
resolver's job). **Resolved (9 Dec 2026):** both AI reviews are done and resolved; the
resolver's changes to this file and the map are listed in `docs/curriculum/reviews/tl.md` §3.
No native speaker checked any of it.

**Variety taught** (from the map, `docs/curriculum/tl.md` header): Manila Tagalog-based
Filipino as spoken, spelled to the KWF rules (*Ortograpiyang Pambansa*, *Manwal sa Masinop na
Pagsulat*) without accent marks, with Taglish (Tagalog–English mixing) taught as a real
register. Southern Tagalog (Batangas, Quezon), Bulacan and Marinduque forms, Tagalog spoken
by first-language speakers of other Philippine languages, deep or purist Tagalog, conyo and
youth slang are recognition only.

**What was verified today (9 December 2026):**
- the map validates after this session's additions (`python3 docs/curriculum/validate.py
  docs/curriculum/tl.md`: 215 concepts after the author's pass, 217 after the resolver's, OK)
  [V computed];
- every shared id of `can-do.md` §2 is present in the map's implementation list
  [V computed];
- the licences of the frequency candidates, at the source: FineWeb-2 dataset card and the
  ODC-By 1.0 text; Common Crawl terms of use; FLEURS card; FrequencyWords README and LICENSE;
  wordfreq README; calamanCy `tl_calamancy_md` model card and repository LICENSE; UD
  Tagalog-TRG README; UD Tagalog-NewsCrawl dataset card; TLUnified-NER card; kaikki.org
  Tagalog index [V], §4;
- word counts on the FineWeb-2 `fil_Latn` test split, including how much of it is SEO spam,
  site-translation subdomains, Wikipedia and religious text [V computed], §4;
- the size of the FrequencyWords Tagalog list [V computed], §4.

**Evidence tags.** [V] read today at a source listed in §6; [V computed] computed today from a
named file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **In §2, every linguistic statement not tagged
otherwise is [I]**: the forms come from the map, whose forms are [I] unless the map tags them
[V, secondary: KWF via Wikipedia]. No Tagalog example sentences appear in this file: only
markers, particles, affixes, function words, citation forms and stress labels (`can-do.md`
§3).

**Counts.** The map has **217** concepts (A1 55, A2 53, B1 43, B2 28, C1 22, C2 16) and §2
has **217** notes blocks, one per id, in map order (level, then grammar, vocabulary,
pronunciation, phrasing, register, as the implementation list orders them).

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks a concept added to the map
on 9 December 2026 (see the map's Revision note).

### Grammar

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `predicate-first-order`, `existential-may-wala`, `sa-marker` (*nasa*), `demonstratives-tl` (*nandito* series), `ma-adjectives`, `ang-clefts`, added by the resolver: `stative-naka` | No copula; *nasa* locates; *may/mayroon/wala* for existence and having |
| G2 | Nominal marking | `ang-topic-marker`, `ng-marker`, `sa-marker`, `personal-name-markers`, added: `quantifiers-tl` | No gender, noun class, case inflection or classifiers [I]; plural *mga*; definiteness shown by *ang* vs *ng* and by focus |
| G3 | Pronouns, possessives, demonstratives, reflexives, pro-drop | `ang-pronouns`, `ng-pronouns`, `sa-pronouns`, `inclusive-exclusive-we`, `demonstratives-tl`, `clitic-pronoun-position`, added: `reflexive-sarili`, `manner-demonstratives-tl` (resolver); *kita* portmanteau in `ng-pronouns`; zero pronouns in added `ellipsis-and-reference-tl` | |
| G4 | Verb agreement and person marking | N/A as agreement: Tagalog verbs do not agree in person or number [I]. Person is carried by the pronoun sets and their position (`ang-pronouns`, `ng-pronouns`, `clitic-pronoun-position`) | |
| G5 | Present / non-past | `um-verbs-aspect`, `mag-verbs-aspect` (ongoing/habitual form) | Aspect, not tense |
| G6 | Past / perfective | `um-verbs-aspect`, `mag-verbs-aspect`, `in-object-focus`, `past-time-reference`, `recent-perfective-ka` | |
| G7 | Future / intention | `um-verbs-aspect` (contemplated form), `future-plans` | |
| G8 | Aspect | `um-verbs-aspect`, `mag-verbs-aspect`, `recent-perfective-ka`, `past-narrative-aspect`, `aspect-nuance`, `repetitive-actions`, `pa-na-nuances` | Completed, ongoing/habitual, contemplated, recent-perfective |
| G9 | Negation, negative pronouns, scope | `negation-hindi-huwag`, `existential-may-wala`, `pa-na-nuances`, added: `negative-indefinites-tl` | |
| G10 | Questions | `yes-no-questions-ba`, `question-words-tl` (incl. *kanino*, *gaano* + *ka-*), `tag-questions-diba`, `question-intonation` | |
| G11 | Imperatives, requests, prohibitions, hortatives | `imperatives-tl`, `paki-requests`, `negation-hindi-huwag` (*huwag*), `polite-requests`, `inclusive-exclusive-we` (*tayo* for let's) | |
| G12 | Modality | `pseudo-verbs-gusto`, `abilitative-maka`, `sana-optative`, added: `epistemic-baka-siguro` | |
| G13 | Comparison | `comparatives-mas` | |
| G14 | Quantity | `numbers-time`, `three-number-systems`, `ordinal-distributive-numbers`, added: `quantifiers-tl` | Numeral + linker, no measure words [I] |
| G15 | Spatial relations, motion | `sa-marker`, `demonstratives-tl` (*dito*, *nandito* series), `directions-vocab`, added: `spatial-nouns-motion-tl`, `manner-demonstratives-tl` (resolver) | |
| G16 | Time expressions | `numbers-time`, `days-months-seasons`, `past-time-reference`, `future-plans`, `kapag-when`, added: `time-frequency-tl`, `time-clauses-tl` | |
| G17 | Coordination | `everyday-connectors` | |
| G18 | Adverbial subordination | `kapag-when`, `para-purpose`, `kung-conditionals`, `cause-and-consequence`, `concession-and-opposition`, `formal-connectors`, `pag-gerund`, added: `time-clauses-tl` | |
| G19 | Relative clauses | `relative-linker-clauses` | Focus restriction on the relativised noun |
| G20 | Complements, reported speech, indirect questions | `reported-speech-daw`, `kung-conditionals` (*kung* = whether), added: `complement-clauses-tl` | |
| G21 | Conditionals | `kapag-when`, `kung-conditionals`, `counterfactuals` | |
| G22 | Voice and valency | `in-object-focus`, `i-object-focus`, `an-locative-focus`, `focus-choice-basic`, `focus-selection`, `benefactive-ipag`, `instrumental-ipang`, `agentless-object-focus`, `causative-pa`, `reciprocal-mag-an`, `social-maki`, `involuntary-na`, `ma-perception-verbs` | The focus (voice) system is the centre of the map |
| G23 | Mood, evidentials | `sana-optative`, `reported-speech-daw` (hearsay *daw/raw*), `counterfactuals`, `abilitative-maka`, `involuntary-na` | |
| G24 | Non-finite forms | `pseudo-verbs-gusto` (infinitive after *gusto* etc.), `pag-gerund`, `para-purpose`, `time-clauses-tl` (*bago* + infinitive) | No serial verb constructions in the West African sense [I] |
| G25 | Information structure | `predicate-first-order`, `ay-inversion`, `ang-clefts`, `nominalised-predicates`, `focus-selection` | |
| G26 | Word formation | `word-building`, `pag-gerund`, `stacked-affixes`, `creative-affixation`, `english-words-tagalog-grammar`, `nakaka-adjectives` (spoken and formal reduplication), added: `reduplication-tl`, `stative-naka` (resolver) | |
| G27 | Discourse and final particles | `basic-particles`, `discourse-particles`, `tag-questions-diba`, `pa-na-nuances`, `enclitic-order`, `spoken-fillers`, added: `interjections-tl` | |
| G28 | Ellipsis, cohesion, reference | added: `ellipsis-and-reference-tl`; `written-cohesion` (C1 phrasing) | |
| G29 | Honorific and politeness morphology | `po-opo-respect` (the clitics *po/ho*, plural *kayo/ninyo/sila* to one person), `kinship-address-terms`, `polite-requests`, `social-maki` (*makiki-*) | Grammaticalised as clitics and pronoun choice, not verb morphology |
| G30 | Literary, archaic, formal-written grammar | `archaic-literary-forms`, `deep-affixation-recognition`, `formal-syntax-control`, `ay-inversion`, `formal-connectors` | Recognition only where marked |

### Pronunciation, vocabulary, register, script

| # | Area | Covered by |
|---|---|---|
| P1 | Segments and hard contrasts | `five-vowels-tl`, `glottal-stop`, `ng-velar-nasal`, `tapped-r-and-plain-stops`, `d-r-alternation` |
| P2 | Stress, length | `stress-and-accent-marks` (stress and final glottal stop are lexical; no tone) |
| P3 | Connected speech | `colloquial-contractions`, `affix-sound-changes`, `nasal-assimilation`, `connected-speech-reductions` |
| P4 | Intonation | `question-intonation`, `intonation-and-particles`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound mapping, reading aloud | `spelling-ng-mga`, `alphabet-and-spelling-aloud`, `nang-vs-ng`, added: `hyphen-and-loan-spelling` |
| P6 | Regional accents | `regional-accents`, `regional-tagalog-recognition` |
| V1 | Shared vocabulary ids | All shared ids of `can-do.md` §2 are present [V computed against the implementation list]; `weather-vocab` and `clothing-vocab` moved A1 → A2 with the map's note |
| V2 | Lemma target per level | Map "Vocabulary targets per level"; rank bands in §4 here |
| V3 | Word formation and collocation | `word-building`, `verb-noun-collocations`, `english-words-tagalog-grammar`, `reduplication-tl` (added), `creative-affixation` |
| V4 | Culture-bound vocabulary | `family-vocab`, `kinship-address-terms`, `food-drink-vocab`, `cultural-values-vocab`, `spanish-loan-layer`, `three-number-systems`, added: `religion-and-fiesta-vocab-tl`, `interjections-tl` |
| R1 | Address and politeness | `greetings-politeness`, `po-opo-respect`, `kinship-address-terms`, `polite-requests`, `indirect-refusals-hiya` |
| R2 | Spoken vs written, online | `informal-messages`, `online-comments-and-replies`, `formal-register`, `professional-writing-register`, `online-tone-and-register`, `colloquial-contractions` |
| R3 | Varieties, code-switching | `taglish-everyday-register`, `taglish-register-choice`, `taglish-social-varieties`, `register-switching`, `social-meaning-of-variation`, `english-words-tagalog-grammar` |
| R4 | Strong language | `strong-language-awareness` (recognition only) |
| S1 | Orthography | `spelling-ng-mga`, `stress-and-accent-marks`, `nang-vs-ng`, `d-r-alternation`, added: `hyphen-and-loan-spelling` |
| S2 | Typing and input | No separate concept; covered by grader normalisation (§4.4): straight and curly apostrophes both accepted in contractions (*'di*, *'yan*, *'yung*, *'wag*; the iOS keyboard turns ' into ’), hyphen forms (*mag-aral*, *nag-text*) accepted with or without the hyphen in chat items and taught in `hyphen-and-loan-spelling`, *n* for *ñ*, accent marks never required [V-doc: map, KWF via Wikipedia] *(judgement)* |
| S3 | Reading aids and fading | `stress-and-accent-marks`: stress and glottal marks appear only on the pronunciation card, never in running text, so there is nothing to fade *(judgement)* |

### Tagalog-specific concepts beyond the checklist

- **Marker system *ang / ng / sa* and personal markers *si / ni / kay*:** `ang-topic-marker`,
  `ng-marker`, `sa-marker`, `personal-name-markers`.
- **Focus (voice) with aspect by infix, prefix and reduplication:** `um-verbs-aspect`,
  `mag-verbs-aspect`, `in-object-focus`, `i-object-focus`, `an-locative-focus`,
  `focus-choice-basic`, `focus-selection`, `benefactive-ipag`, `instrumental-ipang`,
  `um-mag-contrast`.
- **Abilitative, involuntary and perception *ma-* forms:** `abilitative-maka`,
  `involuntary-na`, `ma-perception-verbs`, `ma-intransitive-verbs`.
- **Second-position clitics and their order:** `clitic-pronoun-position`, `enclitic-order`.
- **The linker *na/-ng*:** `linker-na-ng`, `relative-linker-clauses`, `nang-vs-ng`.
- **Inclusive/exclusive *we*:** `inclusive-exclusive-we` (dual *kita* recognition only);
  **portmanteau *kita*** (*ko* + *ka*): `ng-pronouns`.
- **Stative *naka-* and the manner demonstratives:** `stative-naka`, `manner-demonstratives-tl`
  (added by the resolver).
- **Pseudo-verbs:** `pseudo-verbs-gusto`.
- **Exclamatives and affective adjectives:** `ang-exclamatives`, `nakaka-adjectives`,
  `intensifiers-tl`.
- **Recent perfective *ka-* + reduplication:** `recent-perfective-ka`.
- **Three number systems:** `three-number-systems`.
- **Reduplication:** `reduplication-tl` (added), `repetitive-actions`, and the aspect forms.
- **Hearsay evidential *daw/raw*:** `reported-speech-daw`.
- **Respect clitic *po/opo* and kin titles:** `po-opo-respect`, `kinship-address-terms`.
- **Taglish:** `taglish-everyday-register`, `english-words-tagalog-grammar`,
  `taglish-register-choice`, `taglish-social-varieties`, `creative-affixation`.
- **Values vocabulary and face:** `cultural-values-vocab`, `indirect-refusals-hiya`.
- **Not applicable:** tones, noun classes, grammatical gender, classifiers, case inflection,
  serial verb constructions, ideophones as a grammatical class (Tagalog has expressive and
  onomatopoeic roots, treated under `interjections-tl` and `word-building`) [I].

---

## §2 Grammar and usage notes, per concept

**Default mastery and evidence rule** (resolver, 9 Dec 2026, review B4; applies to every block
unless the block says otherwise) *(judgement)*:
- **Threshold.** A block's mastery line must be met on two separate days. Where a block names
  no number, the default is 8 of 10 items correct across the item types it names.
- **Item types.** Only the types the app has: multiple choice, typed fill-blank, transform, tile
  ordering, listening choice, and LLM-rubric writing items. "Rated X" (precise, natural,
  appropriate, effective, cohesive) means a score at the block's level on that criterion of
  the shared CEFR-band rubric (range, accuracy, coherence, register, task, mediation), scored
  by the AI judge, with no error that changes meaning. No human rater is assumed.
- **Speaking.** Tagalog has no live learner recogniser routed yet (§3). Until one is, a spoken
  task is done as typed turns, and a timed task becomes a typed text of similar length (about
  100 words per spoken minute). Say-it items count only once a recogniser is routed.
- **Feed path.** A correct comprehension check on a feed clip that contains the concept's
  listed forms, or a tap-to-learn on one of them followed by a correct recall at the next
  review, counts as one recognition item. Feed evidence alone can complete a recognition-only
  concept; a productive concept also needs at least one productive item. Feed-captured gaps
  are never prerequisite-blocked, so this is the main path for heritage learners.
- **Recognition-only concepts:** 8 of 10 comprehension items; no production is asked.

### A1

#### `predicate-first-order` · A1 · grammar
- **Form:** predicate (noun, adjective, verb or pronoun) + topic phrase (*ang*/*si* phrase or a topic pronoun); no copula word.
- **Meaning and use:** the neutral clause shape of speech in every register; the topic is what the clause is about, usually definite. *Ay* order is the marked alternative (`ay-inversion`).
- **Typical errors:** en, es, pt-BR, fr: subject first and an inserted "be" word; hi: predicate at the end; zh-Hans: topic-first habit carried over without *ay*.
- **Teach and test:** a two-slot frame (predicate | topic) with nouns and adjectives before verbs. Recognition (reorder tiles), recall (fill the predicate slot), productive (describe a photo). Mastery: three predicate types placed first with no copula.

#### `ang-topic-marker` · A1 · grammar
- **Form:** *ang* before common nouns; *mga* (said *manga*) for plural; *ang mga* together.
- **Meaning and use:** marks the topic, which is definite or specific; with a non-actor-focus verb the *ang* phrase is the object (A2). Plural is optional when context shows it.
- **Typical errors:** en, fr, es: reading *ang* as "the" and putting it on every noun, including predicate nouns; leaving *mga* off, or putting it on numbers.
- **Teach and test:** contrast an *ang* phrase with a bare predicate noun; tap the topic in heard clauses. Recognition first, then production in identity and description frames. Mastery: correct *ang* vs no marker in ten mixed items.

#### `ng-marker` · A1 · grammar
- **Form:** *ng*, pronounced *nang*; written as a separate two-letter word.
- **Meaning and use:** possessor after the noun; non-topic actor and non-topic (often indefinite) object; the object after *gusto*, *may* chunks and actor-focus verbs.
- **Typical errors:** everyone: *sa* or *ang* for an indefinite object; reading *ng* as /ng/ (`spelling-ng-mga`); hi speakers map it to a single case postposition and over-use it.
- **Teach and test:** possession first (highest transparency), then object after actor-focus verbs. Role-sorting (owner / thing) on heard phrases. Mastery: chooses *ng* vs *sa* vs *ang* for possessor and indefinite object.

#### `sa-marker` · A1 · grammar
- **Form:** *sa* before common nouns; *nasa* (be at); *nasaan* (where is).
- **Meaning and use:** place, direction, goal, recipient and definite non-topic objects; *nasa* + place is the locative predicate.
- **Typical errors:** en, es, fr: only "in/at" meaning learnt, missing recipient and definite-object uses; confusion of *nasa* (location) with *may* (existence).
- **Teach and test:** place first, then recipient, then definite object at A2. Item types: pick the marker for a scene; answer a *nasaan* question with *nasa*. Mastery: *sa* across three roles.

#### `personal-name-markers` · A1 · grammar
- **Form:** *si* (topic), *ni* (possessor/actor), *kay* (*sa*-type); plural *sina*, *nina*, *kina*.
- **Meaning and use:** personal names, and kin titles used as names, take these instead of *ang/ng/sa*. The plural forms mean "X and company".
- **Typical errors:** *ang* before a name; *sa* before a name instead of *kay*; *ni* vs *ng* confusion in spelling.
- **Teach and test:** introductions and family photos; marker choice for a name in three roles. Recognition of *sina* groups in listening. Mastery: six of six marker choices with names.

#### `ang-pronouns` · A1 · grammar
- **Form:** *ako, ikaw/ka, siya, kami, tayo, kayo, sila*; *ka* is the short (clitic) form, *ikaw* the full form.
- **Meaning and use:** topic pronouns. *Siya* is he and she. *Ikaw* starts a clause or stands alone; *ka* follows the first word.
- **Typical errors:** en, es, fr, pt-BR, hi: looking for a gendered third person; *ka* clause-initially; *ikaw* after the verb.
- **Teach and test:** full forms in short answers, *ka* in frames after the predicate. Test position choice (*ka* vs *ikaw*) and pronoun recognition in fast speech. Mastery: correct form in both positions.

#### `inclusive-exclusive-we` · A1 · grammar
- **Form:** *tayo* / *natin* / *atin* (with the listener) vs *kami* / *namin* / *amin* (without). *kita* as the dual "you and I" is rare and recognition only; the frequent *kita* is the *ko* + *ka* portmanteau (`ng-pronouns`).
- **Meaning and use:** every "we" chooses; *kami* to a listener excludes them socially; *tayo* is also the hortative "let's".
- **Typical errors:** all six native languages lack the split; learners default to *kami*. zh-Hans speakers may know the 咱们/我们 split, a positive transfer [I].
- **Teach and test:** picture scenes with the listener inside or outside the group. Choose the form; produce it in *let's* invitations. Mastery: 8 of 10 scene choices.

#### `ng-pronouns` · A1 · grammar
- **Form:** *ko, mo, niya, namin, natin, ninyo/niyo, nila*. Portmanteau *kita* = *ko* (I, actor) + *ka* (you, topic): *ko ka* never occurs; *ko* + *kayo* stays two words [I; S&O72].
- **Meaning and use:** possessor after the noun; non-topic actor after an object-focus verb (A2) and after *gusto*-type pseudo-verbs. *kita* is among the most frequent clitics in speech (loving, helping, seeing, waiting for "you" with an "I" actor) and is met first as a chunk.
- **Typical errors:** using *ako* where *ko* is needed after *gusto*; placing *ko* before the noun; *ko ka* for *kita*; *niyo* vs *ninyo* register (both accepted, *niyo* spoken).
- **Teach and test:** possession first; *gusto* + *ko/mo* as a chunk; *kita* as a chunk at A1, productive once `in-object-focus` (A2) is known; actor role later. Item types: replace a name with a pronoun; choose *ako* vs *ko*; choose *kita* vs *ko kayo*. Mastery: 8 of 10 possession, *gusto* and *kita* frames without error.

#### `sa-pronouns` · A1 · grammar
- **Form:** *akin, iyo, kaniya/kanya, amin, atin, inyo, kanila*; before a noun with the linker (*aking*, *iyong*).
- **Meaning and use:** possession before the noun, "mine/yours" as a predicate, and after *sa*/*para sa*.
- **Typical errors:** confusing pre-posed *iyong* (your) with the demonstrative-derived *iyong*/*yung*; forgetting the linker before the noun.
- **Teach and test:** contrast post-posed *ko* with pre-posed *aking*; predicate "mine" in a who-owns-it game. Mastery: three uses (pre-posed, predicate, after *para sa*).

#### `linker-na-ng` · A1 · grammar
- **Form:** *-ng* after a vowel, *-g* after *n*, separate *na* after other consonants.
- **Meaning and use:** joins any modifier and its head in either order (adjective + noun, numeral + noun, later relative clauses and complement clauses).
- **Typical errors:** en, zh-Hans: omitting it; everyone: *na* after a vowel; confusing linker *na* with the particle *na* (already).
- **Teach and test:** adjective + noun in both orders; numeral + noun. Item types: attach the right allomorph; spot the missing linker. Mastery: correct allomorph in ten phrases.

#### `ma-adjectives` · A1 · grammar
- **Form:** *ma-* + root and bare-root adjectives; plural adjective with reduplicated syllable (recognition); linker on either side of the noun.
- **Meaning and use:** describing people, food and places; as predicates (first slot) or modifiers.
- **Typical errors:** adding *ma-* to bare-root adjectives; omitting the linker; English adjective order assumed fixed.
- **Teach and test:** opposites in pairs; predicate use before attributive use. Mastery: describe a picture with three adjectives as predicate and modifier.

#### `ang-exclamatives` · A1 · grammar
- **Form:** *ang* + adjective root (the *ma-* dropped), optionally + *ng* + noun.
- **Meaning and use:** "how hot / how pretty" reactions; among the most frequent evaluative frames in vlogs and talk [I, to be confirmed by the frequency list].
- **Typical errors:** keeping *ma-* (reads as a topic noun phrase, not an exclamation); flat intonation.
- **Teach and test:** chunk first from feed clips; contrast *ang* + root (exclamation) with *ang* + *ma-* adjective + noun. Item types: react to a picture; recognise in audio. Mastery: five spontaneous exclamations in reaction tasks.

#### `demonstratives-tl` · A1 · grammar
- **Form:** *ito / iyan / iyon* (topic), *nito / niyan / niyon* (*ng*), *dito / diyan / doon* (*sa*, place); spoken *'to, 'yan, 'yun*; locative-existential *nandito / nandiyan / nandoon* (formal *narito / nariyan / naroon*) for "is here / there"; *heto, ayan, ayun* (here it is) for recognition. Manner series *ganito* etc. in `manner-demonstratives-tl` (A2).
- **Meaning and use:** three-way distance: near speaker, near listener, far from both. The *nandito* series answers *nasaan* for people and things where *nasa* + noun does not fit pronouns and deixis.
- **Typical errors:** en, es, fr: two-way system assumed, *iyan* vs *iyon* misused; *dito* for "is here" (needs *nandito*); chat forms not recognised.
- **Teach and test:** pointing games with speaker and listener positions; where-is answers. Item types: choose the form for a scene; recognise contractions in audio. Mastery: correct distance choice in 8 of 10, and 8 of 10 *nandito*-series answers.

#### `existential-may-wala` · A1 · grammar
- **Form:** *may* directly before a noun or verb; *mayroon*/*meron* with the linker or before a clitic; *wala* + linker for absence.
- **Meaning and use:** there is / have; there isn't / don't have. *Meron* and *wala* are full answers.
- **Typical errors:** a linker after *may*; *may* before a pronoun clitic (needs *mayroon/meron*); *hindi* instead of *wala* for absence.
- **Teach and test:** shop and fridge scenarios; short answers *meron / wala*. Item types: fill *may* vs *meron*; choose *wala* vs *hindi*. Mastery: correct in the shop role-play.

#### `negation-hindi-huwag` · A1 · grammar
- **Form:** *hindi* (spoken *'di*) before the predicate; *wala* for existence and having; *huwag* (spoken *'wag*) + linker for commands.
- **Meaning and use:** three negators by clause type; *hindi* pulls short pronouns forward (`clitic-pronoun-position`).
- **Typical errors:** *hindi* for absence; *hindi* in commands; missing linker after *huwag*.
- **Teach and test:** one negator per clause type, then a mixed sort. Item types: choose the negator; negate a heard statement. Mastery: 9 of 10 negator choices.

#### `clitic-pronoun-position` · A1 · grammar
- **Form:** short pronouns (*ko, mo, ka, ako, siya, ...*) follow the first word of the clause: after *hindi*, a question word, *gusto* and similar words, before the verb.
- **Meaning and use:** obligatory in speech and writing; the source of the most frequent learner word-order errors.
- **Typical errors:** en, es, fr, pt-BR, hi: pronoun left after the verb in negative or question clauses; es speakers sometimes transfer clitic-before-verb correctly by accident.
- **Teach and test:** chunk the commonest negative and question frames first, then generalise. Item types: tile ordering; error spotting; spoken production after *hindi*. Mastery: correct position in five frame types.

#### `um-verbs-aspect` · A1 · grammar
- **Form:** infix *-um-* after the first consonant; prefix *um-* on vowel-initial roots [I; S&O72]; four forms: infinitive/command (*-um-*), completed (*-um-*), ongoing (*-um-* + CV reduplication), contemplated (CV reduplication, no *-um-*).
- **Meaning and use:** actor focus with intransitive and many transitive verbs; aspect (begun or not, finished or not), not tense.
- **Typical errors:** everyone: reading contemplated as "future" and ongoing as "present" only; zh-Hans and en: infix placement; reduplicating the wrong syllable.
- **Teach and test:** a timeline grid (begun? finished?) before tense words; form drills on five roots. Item types: choose the form for a time phrase; build forms from a root. Mastery: four forms of new roots, and the right form for a context.

#### `mag-verbs-aspect` · A1 · grammar
- **Form:** *mag-* (infinitive/contemplated base), *nag-* (completed), *nag-* + CV reduplication (ongoing), *mag-* + CV reduplication (contemplated).
- **Meaning and use:** actor focus for many everyday activities and for English roots (`english-words-tagalog-grammar`).
- **Typical errors:** reduplicating *mag* instead of the root's first syllable; mixing *-um-* and *mag-* on one root (`um-mag-contrast`, B1).
- **Teach and test:** same aspect grid as `um-verbs-aspect`, then mixed sets. Mastery: correct four forms and the right affix for the core roots.

#### `pseudo-verbs-gusto` · A1 · grammar
- **Form:** two sets [I; S&O72]. *gusto, ayaw, kailangan* (formal *ibig*, *nais*) + *ng*-actor + infinitive or noun (linker on the actor pronoun before an infinitive). *puwede/pwede* (formal *maaari*) and *dapat*: the actor takes the form the next verb's focus requires, the *ang*-form + linker before an actor-focus infinitive and the *ng*-form before an object-focus one (from A2). Linker on the pseudo-verb when no actor is expressed.
- **Meaning and use:** want, not want, need, can/may, should. They do not inflect for aspect.
- **Typical errors:** the wrong actor set for the pseudo-verb, both ways: *ako* after *gusto* (en, es, fr, pt-BR) and *ko* after *puwede*/*dapat* with an actor-focus verb (over-generalising the *gusto* rule); inflecting the following verb for aspect; English-order *I want* calques.
- **Teach and test:** chunk *gusto ko* / *ayaw ko* + noun first (needs only `ng-pronouns`); then *puwede* / *dapat* + *ang*-pronoun; infinitives after `um-verbs-aspect`, at first as chunks of the commonest roots. Item types: complete want/need/can frames; choose *ako* vs *ko* by pseudo-verb; respond to offers. Mastery: 8 of 10 frames with the right actor set, both sets tested.

#### `yes-no-questions-ba` · A1 · grammar
- **Form:** rising intonation; optional clitic *ba* in second position; answers *oo*, *opo* (respect), *hindi*.
- **Meaning and use:** *ba* is frequent but droppable in speech; with respect the answer is *opo*/*hindi po*.
- **Typical errors:** *ba* sentence-final after a long clause (it is a clitic); answering *oo* to elders.
- **Teach and test:** pair with `question-intonation` and `po-opo-respect`. Item types: insert *ba*; choose the answer word by addressee. Mastery: forms questions with and without *ba* correctly.

#### `question-words-tl` · A1 · grammar
- **Form:** *ano, sino, kanino, saan, kailan, bakit, paano, ilan, magkano, alin, nasaan*; *gaano* + *ka-* + adjective root (how big, long, far; the same *ka-* degree base as *kasing-* in `comparatives-mas`); often followed by *ang* (cleft) and attracting clitics.
- **Meaning and use:** *saan* (where, events and directions) vs *nasaan* (where is X); *ilan* (how many) vs *magkano* (how much money); *kanino* (whose, to/for whom) is the *sa*-form of *sino* (`sa-pronouns`, `personal-name-markers`); *gaano* frames degree and duration questions (`time-frequency-tl`): recognised at A1, produced at A2.
- **Typical errors:** *saan* for *nasaan*; *ilan* for prices; *sino* for *kanino*; *gaano* + *ma-* adjective instead of *ka-* + root; English-final placement.
- **Teach and test:** question-word sorting by answer type; information-gap tasks. Mastery: right word for 10 of 10 answer types (8 of 10 at first attempt), *gaano* frames from A2.

#### `basic-particles` · A1 · grammar
- **Form:** clitics *na* (already, now), *pa* (still, yet, more), *lang* (only, just), *din*/*rin* (also).
- **Meaning and use:** very frequent; they change the meaning of short answers and requests.
- **Typical errors:** sentence-final placement in long clauses; *din* after a vowel instead of *rin* (accepted in speech, see `d-r-alternation`); confusing particle *na* with linker *na*.
- **Teach and test:** chunks from clips first, then contrast pairs. Item types: choose the particle for a context; place it. Mastery: correct choice and position in short answers.

#### `paki-requests` · A1 · grammar
- **Form:** *paki-* + verb root (object-focus logic: the thing requested is the topic) for "please do (for me)"; *pa-* + root for "let me have / may I get" (the *pabili*, *pahingi*, *pahiram* types); both often with *po* [I].
- **Meaning and use:** *paki-*: the addressee does it; *pa-*: the speaker receives or gets to do it (buying, asking for, borrowing). The two highest-frequency service frames at A1.
- **Typical errors:** adding *paki-* to an inflected verb; *paki-* where *pa-* is meant (asking someone to buy instead of to sell to you); using *please* alone with elders.
- **Teach and test:** chunk the commonest roots for each (repeat, pass, open; buy, ask for, borrow), then contrast pairs; needs only `predicate-first-order`. Mastery: 8 of 10 *paki-*/*pa-* choices and three requests in a service role-play (typed until a recogniser is routed).

#### `imperatives-tl` · A1 · grammar
- **Form:** actor-focus infinitive (*-um-*, *mag-*, *ma-*) + *ka/kayo*; *tayo* for let's; *tara* (come on). From A2 (`in-object-focus`): object- or locative-focus infinitive (*-in*, *i-*, *-an*) + *mo/ninyo*, the addressee being the actor in the *ng*-form [I; S&O72].
- **Meaning and use:** direct commands are softened with *na*, *naman*, *po* and *paki-*.
- **Typical errors:** completed form used as command; bare commands to elders; from A2, *ka* with an *-in* imperative (which then reads as "you will be V-ed").
- **Teach and test:** pair with `polite-requests` (A2). Item types: turn an infinitive into a command; choose softeners by addressee; from A2, choose *ka* vs *mo* by the verb's focus. Mastery: 8 of 10 commands and let's-suggestions in a game task; at A2, 8 of 10 *ka*/*mo* choices.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core people, objects and daily-life words not covered by a themed id, plus the English nouns natives actually use (counted as English spans, not Tagalog lemmas).
- **Size and band:** ~300 Tagalog lemmas from rank band 1–1,000 (§4).
- **Entry data:** root, affix pattern if any, stress and final glottal stop, Spanish/English loan flag, register.
- **Teach and test:** tap-to-learn and spaced recall; picture naming; listening to identify. Mastery: recall in two directions after a week.

#### `numbers-time` · A1 · vocabulary
- **Scope:** native numbers 1–100 with the linker before nouns, prices, dates and clock time (Spanish-derived *alas-* forms; see `three-number-systems`).
- **Size and band:** ~60 items; native numerals are function-word frequency.
- **Entry data:** linker form (*isang*, *dalawang*), stress, which system natives use for the context.
- **Teach and test:** listening first (prices and times in clips), then production. Mastery: understands prices and times in all three systems at speed.

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, siblings with older/younger distinctions (*ate*, *kuya*), grandparents, in-laws, godparents (*ninong*, *ninang*), *kapatid*, *pinsan*.
- **Size and band:** ~40 items, mostly band 1–2,000.
- **Entry data:** kin term, address-term use (`kinship-address-terms`), loan origin (Chinese-derived *ate/kuya* [I], Spanish-derived *tito/tita*).
- **Teach and test:** family-tree tasks; heritage learners describe their own family. Mastery: names relations and uses the right title.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** meals (*almusal, tanghalian, merienda, hapunan*), rice words (*bigas*, *kanin*), dishes, street food, drinks.
- **Size and band:** ~80 items, band 1–3,000; dish names are proper or culture-bound.
- **Entry data:** root, the rice distinctions, loan flag, region for dish names.
- **Teach and test:** ordering role-play, menu reading. Mastery: orders a meal and names five dishes.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, household objects; many Spanish (*kutsara*, *mesa*) and English loans.
- **Size and band:** ~60 items, band 1–3,000.
- **Entry data:** loan flag and source spelling, stress.
- **Teach and test:** picture labelling; *nasaan* / *nasa* tasks. Mastery: locates ten objects with *nasa*.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** colour words, mostly Spanish loans, with native *pula*, *puti*, *itim*; linker attachment; reduplicated "-ish" forms at B1 (`reduplication-tl`).
- **Size and band:** ~15 items.
- **Entry data:** loan flag, linker form.
- **Teach and test:** describe objects with colour + linker. Mastery: ten colours with correct linker.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts; *masakit* and *sumasakit* for pain.
- **Size and band:** ~40 items, band 1–3,000.
- **Entry data:** stress, glottal stop (several body words are glottal-final [I]).
- **Teach and test:** point-and-name; pain-reporting frames with `health-vocab`. Mastery: reports where it hurts.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** *sari-sari* store, market (*palengke*), church, mall, terminal, school, hospital; signs.
- **Size and band:** ~50 items.
- **Entry data:** loan flag; the English form natives use on signs.
- **Teach and test:** map tasks with `sa-marker`; reading signs. Mastery: names and locates places on a map.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *kaliwa, kanan, diretso, malapit, malayo*, turns, and *sa* phrases of position (fuller relational nouns in `spatial-nouns-motion-tl`).
- **Size and band:** ~25 items.
- **Entry data:** stress, Spanish-loan forms (*diretso*).
- **Teach and test:** route-following in listening; giving one-step directions. Mastery: follows a three-step route.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs, many English or Spanish loans; native agent forms with *mang-* and *taga-* for recognition.
- **Size and band:** ~40 items.
- **Entry data:** loan flag, gender pairs where Spanish loans keep them (*doktor/doktora*, recognition).
- **Teach and test:** introductions (`introducing-yourself`). Mastery: states own and family jobs.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days and months (Spanish-derived, often said in English), *tag-init* and *tag-ulan*, main holidays (religious ones in `religion-and-fiesta-vocab-tl`).
- **Size and band:** ~35 items.
- **Entry data:** Spanish-derived spelling, the English form natives use, stress.
- **Teach and test:** calendar tasks; dates in all number systems. Mastery: says and understands a date.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** frequent describing words in opposite pairs; *ma-* and bare-root forms.
- **Size and band:** ~80 lemmas, band 1–1,000.
- **Entry data:** *ma-* or bare root, stress, intensified forms.
- **Teach and test:** opposites matching; describe-a-picture. Mastery: 40 adjectives in recall.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the most frequent verb roots, each learnt with its usual affix(es) and focus.
- **Size and band:** ~100 roots, band 1–1,000.
- **Entry data:** root, actor-focus affix (*-um-* / *mag-* / *ma-*), object-focus affix, stress shifts under suffixation.
- **Teach and test:** root + affix flashcards with aspect grids. Mastery: produces the actor-focus completed form of 50 roots.

#### `three-number-systems` · A1 · vocabulary
- **Scope:** native numbers for counting small amounts; Spanish-derived for clock time and many prices; English for big amounts, years, phone numbers.
- **Size and band:** the three sets as function words; frequency claims [I], to be checked on captions (§4).
- **Entry data:** system, contexts of use, linker forms.
- **Teach and test:** listening first: identify a price, time or year in each system. Production: the system natives use for the context. Mastery: 90% comprehension of mixed-system numbers.

#### `five-vowels-tl` · A1 · pronunciation
- **Contrast:** five vowel letters over a historical three-vowel system (/i~e/, /u~o/ variants in native words); no schwa reduction.
- **Typical errors:** en and pt-BR: reducing unstressed vowels; pt-BR palatalising *t/d* before *i*.
- **Scoring:** transcript-only today (vowel quality is not scorable); phoneme scoring later (§3).
- **Teach and test:** listen-and-repeat with reference audio; minimal sets by label (full vowel vs reduced). Outside level-up (D8). Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `glottal-stop` · A1 · pronunciation
- **Contrast:** /ʔ/ vs none, word-finally, before written initial vowels and between vowels; unwritten in ordinary spelling.
- **Typical errors:** everyone drops it, esp. es, fr, pt-BR.
- **Scoring:** inferable from a transcript only where a minimal pair yields another word; otherwise forced alignment later.
- **Phrase position:** a word-final glottal stop is normally lost phrase-medially, including before the linker *-ng* (the glottal-final noun + *-ng* type), so final-glottal pairs are audible mainly phrase-finally or in isolation [I].
- **Teach and test:** minimal-pair families (glottal-final vs open-final) by label on the pronunciation card, presented in isolation or phrase-finally only. Recognition before production. Mastery (outside level-up, D8): 8 of 10 listening discriminations.

#### `ng-velar-nasal` · A1 · pronunciation
- **Contrast:** /ŋ/ in all positions, including word-initial, vs /n/ and /ng/ (n + g).
- **Typical errors:** en, es, fr, pt-BR, hi: inserting a vowel or a /g/, or replacing with /n/ initially.
- **Scoring:** transcript-level only when the recogniser returns a different word.
- **Teach and test:** start from word-final /ŋ/ (known to en speakers), move it to initial position. Minimal pairs /ŋ/ vs /n/ by label. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `stress-and-accent-marks` · A1 · pronunciation
- **Contrast:** penultimate vs final stress and presence of a final glottal stop: the four dictionary classes (*malumay*, *mabilis*, *malumi*, *maragsa*).
- **Typical errors:** fr: phrase-final stress; zh-Hans: pitch on each syllable; all: ignoring stress in pairs.
- **Scoring:** wrong stress inferable only via a different lexicon word; otherwise later.
- **Teach and test:** the card shows stress and glottal marks from the lexicon; running text never does. Recognition of stress pairs by label; the marks themselves are recognition only. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `tapped-r-and-plain-stops` · A1 · pronunciation
- **Contrast:** tap /ɾ/ vs English approximant; unaspirated /p t k/ vs aspirated.
- **Typical errors:** en: aspiration and approximant r; zh-Hans: aspirated stops and r; es and hi transfer well.
- **Scoring:** not scorable from a transcript.
- **Teach and test:** reference audio comparison; listening discrimination. Outside level-up. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `spelling-ng-mga` · A1 · pronunciation
- **Contrast:** written *ng* read *nang*; *mga* read *manga*; the 28-letter alphabet with *ñ* and *ng* [V-doc: map, KWF via Wikipedia].
- **Typical errors:** reading *ng* as /ŋ/ alone and *mga* letter by letter.
- **Scoring:** reading-aloud items; transcript can show it.
- **Teach and test:** read-aloud of short marker phrases; dictation of *ng* and *mga*. Mastery: correct reading in a passage.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** spelling a name or email with English letter names (everyday) vs *abakada* syllable names (school, recognition).
- **Typical errors:** expecting Spanish letter names.
- **Scoring:** transcript of spelled letters.
- **Teach and test:** spell-your-name tasks; dictation. Mastery: spells name and email understandably.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise for yes/no questions without *ba* vs falling statement.
- **Typical errors:** fr and en mostly fine; zh-Hans: tone-like pitch; heritage learners usually fine.
- **Scoring:** not from a transcript; later from pitch tracking.
- **Teach and test:** listening (question or statement?), then imitation. Recognition is the mastery evidence at A1. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `introducing-yourself` · A1 · phrasing
- **Situation:** name, age, origin, residence, job, and whether one is Filipino-American or learning for family.
- **Frame by label:** predicate-first identity frames with *ako*; *taga-* + place for origin; *nakatira sa* for residence.
- **Register boundary:** *po* with elders and in formal settings.
- **Teach and test:** role-play with three addressees (peer, elder, official). Mastery: a 30-second introduction with the right respect forms.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** saying what you like, love, dislike; agreeing.
- **Frame by label:** *gusto*, *ayaw*, *mahilig sa*; *din/rin* for "me too"; *hindi rin* for "me neither".
- **Register boundary:** neutral; English *love* / *favorite* acceptable as Taglish.
- **Teach and test:** survey tasks; react to posts. Mastery: states and asks about five preferences.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** store, market, ordering food, jeepney and tricycle fares.
- **Frame by label:** *magkano*, *pabili* (*pa-* request), *paki-*, *bayad po*, *para po* (stop here).
- **Register boundary:** *po* with vendors and drivers is normal; *Kuya/Ate* as address.
- **Teach and test:** scenario role-plays with audio prompts. Mastery: completes a purchase and a fare payment.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short post or comment about what you did or liked; reactions.
- **Frame by label:** `ang-exclamatives`, *sobrang* + adjective (A2), Taglish reactions.
- **Register boundary:** informal; chat spellings accepted.
- **Teach and test:** write a reaction to a feed post. Mastery: three appropriate reactions.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, time, price or place from a sign or another person.
- **Frame by label:** *sabi* + *ng*/*ni* (chunk), numbers in the right system, *nasa*.
- **Register boundary:** neutral.
- **Teach and test:** read a sign, tell a friend. Mastery: accurate relay of four details.

#### `greetings-politeness` · A1 · register
- **Situation:** greetings by time of day, *kumusta*, thanks, apologies (*pasensya*, *sorry*), leave-taking (*ingat*), and *mano po* to elders (a gesture plus phrase).
- **Frame by label:** *magandang* + time-of-day noun; *salamat*; *po* attached.
- **Register boundary:** English *hi/hello/thank you* are normal with peers; with elders, *po* forms.
- **Teach and test:** greeting cycle scenarios with three addressees. Mastery: appropriate greeting and thanks by addressee.

#### `po-opo-respect` · A1 · register
- **Situation:** speaking to anyone older, in authority, or a stranger in service contexts.
- **Frame by label:** clitic *po* (and *ho*, less formal) in second position; *opo* (yes, respectful); *kayo/ninyo* and *sila/nila* for one person as extra respect.
- **Register boundary:** omitting *po* with elders is rude; overusing it with peers sounds distant or ironic.
- **Teach and test:** addressee-switch drills; role-play (typed until a tl recogniser is routed, §3) scored on *po* presence and position. Mastery: *po* in 90% of eligible turns over at least 10 turns. Heritage learners: production focus.

#### `kinship-address-terms` · A1 · register
- **Situation:** addressing family and strangers by kin titles.
- **Frame by label:** *Ate, Kuya, Tita, Tito, Lola, Lolo, Manong, Manang*; title + name.
- **Register boundary:** *Kuya/Ate* to service workers and slightly older strangers; *Tita/Tito* to parents' friends; first name alone to elders is rude.
- **Teach and test:** picture-of-person → choose title. Mastery: correct title in five scenarios.

#### `taglish-everyday-register` · A1 · register
- **Situation:** everyday Manila speech mixes English words into Tagalog clauses.
- **Frame by label:** Tagalog frame (markers, clitics, particles) + English nouns natives use.
- **Register boundary:** pure Tagalog is never wrong; English never required (map, Taglish rules).
- **Teach and test:** recognition of English spans in clips; grader accepts native-like insertions. No production mastery required at A1. Mastery: 8 of 10 English spans identified in clips; any native-like insertion or pure-Tagalog answer accepted in other items.

### A2

#### `in-object-focus` · A2 · grammar
- **Form:** suffix *-in* (*-hin* after vowel-final roots without a final glottal stop; glottal-final roots take *-in*) for infinitive; infix *-in-* for completed (prefix *in-* on vowel-initial roots, often *ni-* on *l*/*y*/*w*-initial roots) [I; S&O72]; *-in-* + CV reduplication for ongoing; CV reduplication + *-in* for contemplated; actor in the *ng* form, object as *ang* topic.
- **Meaning and use:** the object (usually definite) is the topic. Natives use object focus very often for definite objects.
- **Typical errors:** en, es, fr, pt-BR: avoiding it and over-using actor focus; building a passive; *ako* instead of *ko* for the actor; *-in-* + *-in* stacked on completed forms.
- **Teach and test:** aspect grid again with the *-in* paradigm; then role mapping (doer *ng*, thing *ang*). Item types: transform actor-focus with a definite object; pick the topic. Mastery: four forms of new roots and correct role marking.

#### `i-object-focus` · A2 · grammar
- **Form:** prefix *i-* with the *-in-* infix for completed/ongoing forms (*ibinigay*-type), reduplication for contemplated.
- **Meaning and use:** topic is the thing moved, given, put, thrown or cooked (conveyance).
- **Typical errors:** using *-in* with roots that take *i-*; dropping the infix in completed forms.
- **Teach and test:** learn the affix with the root (lexical); sort roots by object-focus affix. Mastery: right affix and form for ten common roots.

#### `an-locative-focus` · A2 · grammar
- **Form:** suffix *-an* (*-han* after vowel-final roots without a final glottal stop; glottal-final roots take *-an*) with the *-in-* infix in completed/ongoing forms (*in-*/*ni-* before vowel-initial and *l*/*y*/*w* roots, as in `in-object-focus`) [I].
- **Meaning and use:** topic is the place, the person affected or the surface (go to, help, pay, wash).
- **Typical errors:** *sa* phrase kept after making it the topic; *-in* for *-an* roots.
- **Teach and test:** contrast *-in* / *i-* / *-an* on one root where all three exist [I]; sort tasks. Mastery: picks the affix for 8 of 10 roots.

#### `focus-choice-basic` · A2 · grammar
- **Form:** rule of thumb, no new morphology: definite object → object-focus verb with *ang* object; indefinite object → actor-focus verb with *ng* object.
- **Meaning and use:** the A2 decision procedure; full discourse-based choice is `focus-selection` (B1).
- **Typical errors:** actor focus with a definite (named, *ito*) object; *ang* on an indefinite object.
- **Teach and test:** definite/indefinite flags on the object, then choose the verb. Error-spotting items. Mastery: 80% correct choices in mixed sets.

#### `ma-perception-verbs` · A2 · grammar
- **Form:** *ma-* / *na-* object-focus forms of seeing, hearing, understanding, forgetting, knowing (*nakita*, *narinig*-type).
- **Meaning and use:** these forms out-number other forms of the same roots in speech [I, to be confirmed by the frequency list].
- **Typical errors:** using *-in* forms with the wrong meaning (deliberate looking vs seeing).
- **Teach and test:** chunk-first from clips; contrast with *-in* (look at) by label. Mastery: correct choice in perception contexts.

#### `ma-intransitive-verbs` · A2 · grammar
- **Form:** *ma-* (contemplated base), *na-* (completed), *na-* + CV (ongoing), *ma-* + CV (contemplated).
- **Meaning and use:** body actions and states (sleep, bathe, be scared, fall).
- **Typical errors:** confusing with *ma-* adjectives and with abilitative *ma-*; reduplicating *ma*.
- **Teach and test:** aspect grid for a small set; distinguish from adjectives by the aspect forms. Mastery: four forms of five roots.

#### `nakaka-adjectives` · A2 · grammar
- **Form:** two reduplication patterns, both accepted [I; S&O72]. Everyday speech: *naka-* + *ka-* + root (the prefix's last syllable repeated: the *nakakatawa* type). Standard written Filipino (news, school, KWF): *naka-* + first CV of the root + root (the *nakatatawa* type).
- **Meaning and use:** "making one laugh, annoyed, embarrassed, tired"; constant in vlogs and comments [I]. Learners meet the formal type in news text from B1 (`formal-register`).
- **Typical errors:** reading it as abilitative (*can*) only; confusing it with stative *naka-* (`stative-naka`); marking the formal type wrong or "correcting" the spoken one.
- **Teach and test:** reaction tasks to clips; contrast *nakaka-* vs *ma-* adjective of the same root; recognise both reduplication types. Grader and analyser keep both types in their variant tables (§4.3, §4.4). Mastery: five reactions with *nakaka-* (8 of 10 items).

#### `recent-perfective-ka` · A2 · grammar
- **Form:** *ka-* + CV reduplication + root, usually with *lang* and a *ng*-actor; no topic.
- **Meaning and use:** "just did"; an aspect, not a time adverb.
- **Typical errors:** adding *ang*-pronoun as actor; using *lang* alone with a completed form (acceptable but different).
- **Teach and test:** chunk first; then build from roots. Mastery: produces it for five roots in context.

#### `past-time-reference` · A2 · grammar
- **Form:** completed forms + *kahapon, kanina, noong* + time noun; ongoing forms + *dati*/*noon* for past habits.
- **Meaning and use:** narrating past events and habits. The have-you-ever experience question (completed abilitative *naka-*/*nakapag-* + *na*) is taught here as an A2 chunk; the pattern is `abilitative-maka` (B1) (review A15).
- **Typical errors:** completed form for past habits; *noon* vs *noong* (with following noun).
- **Teach and test:** weekend-story prompts; timeline matching. Mastery: short past narrative with correct aspect.

#### `future-plans` · A2 · grammar
- **Form:** contemplated forms + *bukas, mamaya, sa susunod na* + time noun; *balak*, *plano* + linker.
- **Meaning and use:** plans and intentions.
- **Typical errors:** infinitive for future; English *will* calques.
- **Teach and test:** planner tasks; invitations (`invitations-and-arrangements`). Mastery: three plans with contemplated forms.

#### `ang-clefts` · A2 · grammar
- **Form:** noun or pronoun predicate + *ang* + verb (the verb nominalised by *ang*).
- **Meaning and use:** answers who/which questions; contrastive focus. The verb must be in the focus of the questioned role [I; K93].
- **Typical errors:** actor-focus verb when the questioned noun is the object.
- **Teach and test:** who-did-it games; question-answer pairs. Mastery: correct focus on the clefted verb.

#### `relative-linker-clauses` · A2 · grammar
- **Form:** head noun + linker + verb clause (or reverse); the head must be the verb's topic (focus restriction).
- **Meaning and use:** "the person who …", "the food that …".
- **Typical errors:** relativising a non-topic (wrong focus); inserting a relative word (es *que*, fr *qui*).
- **Teach and test:** describe-the-person tasks; choose the verb focus for the head. Mastery: 8 of 10 correct focus choices.

#### `comparatives-mas` · A2 · grammar
- **Form:** *mas* + adjective + *kaysa* (spoken *kesa*) + *sa*/*kay*; *pinaka-* superlative; *kasing-* and *pareho* for equality.
- **Meaning and use:** comparing prices, people, places.
- **Typical errors:** *mas* + *ma-* dropped wrongly; *kaysa* without *sa*/*kay*.
- **Teach and test:** compare two products; superlative quizzes. Mastery: comparatives, superlatives and equality in one task.

#### `intensifiers-tl` · A2 · grammar
- **Form:** *napaka-* + root; *sobra* + linker; *super*, *very*; reduplicated adjectives; *ang* … *ng* … exclamations.
- **Meaning and use:** degree; register differs (*napaka-* neutral, *sobra*/*super* casual).
- **Typical errors:** *napaka-* + *ma-* adjective; missing linker after *sobra*.
- **Teach and test:** rate-it tasks with register cues. Mastery: three intensifiers used in the right register.

#### `enclitic-order` · A2 · grammar
- **Form:** after the first word [I; S&O72 ch. 6, to be checked against the text]: one-syllable pronouns (*ko*, *mo*, *ka*, and *kita*) first; then *na*/*pa*; then *po*/*ho*; then the other particles (*din/rin*, *lang*, *ba*, *daw*, *naman* …); two-syllable pronouns (*siya*, *kami*, *tayo*, *kayo*, *sila*, *namin*, *nila* …) normally after the particles. The inner order of the rarer particles is **unverified** and not tested as fixed.
- **Meaning and use:** governs every clause with two or more clitics.
- **Typical errors:** putting all pronouns before particles; *po* last instead of early (before *ba*); *ba* before *din* or *lang*.
- **Teach and test:** tile ordering with the most frequent pairs first (*na po*, *na ba*, *po ba*, *rin ba*, *lang ba*). Tile items must test the one-syllable vs two-syllable pronoun split. Mastery: 8 of 10 pairs and triples ordered correctly, drawn only from the verified slots.

#### `pa-na-nuances` · A2 · grammar
- **Form:** *hindi na* (not anymore), *hindi pa* (not yet), *wala na*, *meron pa*, *pa* (more), *na* (now).
- **Meaning and use:** time-phase meanings frequent in short answers.
- **Typical errors:** swapping *na*/*pa* in negatives.
- **Teach and test:** timeline pictures; quick-answer drills. Mastery: 9 of 10 choices.

#### `kapag-when` · A2 · grammar
- **Form:** *kapag* / *pag* + contemplated or ongoing form.
- **Meaning and use:** whenever; when (future). Past "when" uses *noong*/*nang* (`time-clauses-tl`).
- **Typical errors:** *kapag* for past events; *kung* for whenever (sometimes accepted).
- **Teach and test:** routines and conditions. Mastery: habitual and future *when* clauses.

#### `para-purpose` · A2 · grammar
- **Form:** *para sa* + noun (for someone); *para* + infinitive or clause (in order to); formal *upang* at B2.
- **Meaning and use:** purpose and beneficiary.
- **Typical errors:** aspect on the verb after *para*; *para* without *sa* before a noun.
- **Teach and test:** gift and errand tasks. Mastery: both uses correctly.

#### `tag-questions-diba` · A2 · grammar
- **Form:** *di ba*, *ha*, *'no*, *eh* (sentence-final or second position).
- **Meaning and use:** seeking agreement, softening, giving reasons; tone carries attitude.
- **Typical errors:** overuse of *di ba*; *eh* misread as hesitation only.
- **Teach and test:** recognition in clips first; then production in chat tasks. Mastery: appropriate tag in three contexts.

#### `english-words-tagalog-grammar` · A2 · grammar
- **Form:** affix + English root with a hyphen (*nag-* + root, *i-* + root, *-in* on root), aspect by reduplicating the first syllable of the English root [I]; English adjective + linker.
- **Meaning and use:** how natives verbalise English; normal in vlogs, offices and chat.
- **Typical errors:** forcing Tagalog roots where natives use English (not wrong, but unnatural); wrong focus affix on English roots.
- **Teach and test:** recognition first; production optional (never required). Mastery: correct affix-aspect on three English roots when chosen.

#### `ay-inversion` · A2 · grammar
- **Form:** topic + *ay* (spoken *'y* after a vowel) + predicate.
- **Meaning and use:** writing, news, speeches, prayer, school; rare in casual talk. Recognised at A2, produced in formal register from B1 (`formal-register`).
- **Typical errors:** en, es, fr: overusing *ay* because it looks like a copula.
- **Teach and test:** reading signs and headlines; convert between orders. Mastery (A2): recognition; production is checked at B1.

#### `reflexive-sarili` · A2 · grammar
- **Form:** *sarili* + *ng*-pronoun or possessive (*sarili ko*-type); *sarili* + linker as "own"; *mag-isa* (alone). (Added 9 Dec 2026.)
- **Meaning and use:** reflexive objects, emphatic self, own; *mag-isa* for by oneself.
- **Typical errors:** en: plain pronoun for reflexive; es/fr: reflexive clitic logic transferred to verbs.
- **Teach and test:** self-care and "by myself" tasks. Mastery: reflexive and "own" uses in context.

#### `negative-indefinites-tl` · A2 · grammar
- **Form:** *wala* + linker + noun or indefinite; *wala … kahit isa*; *hindi … kailanman*; formal *sinuman*, *anuman* (recognition). (Added 9 Dec 2026.)
- **Meaning and use:** nobody, nothing, never, nowhere; Tagalog builds these with *wala* and *kahit* rather than single negative pronouns [I].
- **Typical errors:** *hindi* + question word as negative pronoun; es/fr double-negation transferred wrongly.
- **Teach and test:** after `existential-may-wala`; answer-negatively tasks. Mastery: four negative-indefinite meanings.

#### `quantifiers-tl` · A2 · grammar
- **Form:** *lahat, marami, kaunti, ilan, iba, bawat, kalahati* + linker; numeral + linker + noun; *mga* + number for "about". (Added 9 Dec 2026.)
- **Meaning and use:** quantity without classifiers or measure words; *bawat* + noun for each.
- **Typical errors:** zh-Hans: inserting a measure word; missing linker; *mga* misread as plural before numbers.
- **Teach and test:** shopping and counting tasks. Mastery: six quantifiers with linker.

#### `spatial-nouns-motion-tl` · A2 · grammar
- **Form:** *sa* + relational noun (*loob, labas, ilalim, ibabaw, tabi, harap, likod*) + *ng*/*ni*; *galing (sa)*, *mula sa* (source); *papunta (sa)*, *hanggang* (goal); motion verbs with *-um-*. (Added 9 Dec 2026.)
- **Meaning and use:** precise position, source and goal.
- **Typical errors:** en, es, fr: preposition-only thinking, dropping the *ng* after the relational noun; *galing* vs *mula* register.
- **Teach and test:** picture positions; route narratives. Mastery: position and source/goal in a description task.

#### `time-frequency-tl` · A2 · grammar
- **Form:** *tuwing* + time noun; *araw-araw*; *lagi/palagi*, *madalas*, *minsan*, *bihira*; *hindi … kailanman*; *mula … hanggang*; duration phrases. (Added 9 Dec 2026.)
- **Meaning and use:** routines, frequency, durations and spans.
- **Typical errors:** *minsan* (sometimes / once) ambiguity; placing frequency adverbs English-style after the verb with clitics in the wrong slot.
- **Teach and test:** routine descriptions; schedule reading. Mastery: frequency and span in a routine task.

#### `stative-naka` · A2 · grammar
- **Form:** *naka-* + root, no aspect inflection (the *nakaupo*, *nakahiga*, *nakatira* types); with clothing roots, "wearing" (added by the resolver, 9 Dec 2026, review A5) [I; S&O72].
- **Meaning and use:** a resulting state or bodily position: seated, lying down, standing, wearing, living at. Very frequent in descriptions and where-is answers; *nakatira sa* is already an A1 chunk in `introducing-yourself`.
- **Typical errors:** inflecting it for aspect; reading it as the completed abilitative *naka-* (managed to, `abilitative-maka`, B1) or as *nakaka-* (`nakaka-adjectives`); en, es, fr, pt-BR: a "be" word or a participle calque.
- **Teach and test:** picture descriptions of positions and clothing; then a three-way sort: stative *naka-* vs *nakaka-* vs (from B1) abilitative *naka-*. Mastery: 8 of 10 descriptions with the right form, and 8 of 10 in the sort.

#### `manner-demonstratives-tl` · A2 · grammar
- **Form:** *ganito* / *ganyan* / *ganoon* (spoken *ganun*), the manner and likeness series matching the three-way distance of `demonstratives-tl`; with the linker before a noun (*ganitong* + noun) for "this kind of" (added by the resolver, 9 Dec 2026, review A6) [I; S&O72].
- **Meaning and use:** "like this / like that" as manner adverbs (showing how something is done) and "such" before a noun. *ganun* is also a filler (`spoken-fillers`, B1); this concept teaches the content use.
- **Typical errors:** *ito*/*iyan* where the manner series is needed; dropping the linker before a noun; the wrong distance member.
- **Teach and test:** show-how tasks with gestures in clips; choose the series member by distance; recognise *ganun* as filler vs manner. Mastery: 8 of 10 choices, and the linker before a noun in 4 of 5 items.

#### `ordinal-distributive-numbers` · A2 · grammar
- **Form:** *ika-* + native numeral (ordinal), *una* (first); distributive *tig-*; *isa-isa*.
- **Meaning and use:** dates and floors, order, "each one gets".
- **Typical errors:** *ika-* with Spanish numbers; *tig-* misread.
- **Teach and test:** ranking and sharing tasks. Mastery: ordinal and distributive in context.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** prices, change (*sukli*), discounts, sizes, *piso*, *sentimo*, haggling, e-wallet terms (English).
- **Size and band:** ~60 items, band 1,001–2,000.
- **Entry data:** number system used, English span flag.
- **Teach and test:** market role-play with audio. Mastery: completes a haggled purchase.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** jeepney, tricycle, bus, MRT/LRT, ride-hailing, traffic, fare, getting off (*para po* as chunk).
- **Size and band:** ~60 items.
- **Entry data:** loan flag, the English term natives use.
- **Teach and test:** commute scenarios. Mastery: plans and narrates a commute.

#### `health-vocab` · A2 · vocabulary
- **Scope:** symptoms, doctor, pharmacy, *health center*, *masakit*, *may sakit*.
- **Size and band:** ~60 items.
- **Entry data:** English vs Tagalog choice in clinics (much English).
- **Teach and test:** clinic role-play. Mastery: describes symptoms and understands advice.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** verbs and time words of a day, with their affixes.
- **Size and band:** ~50 items.
- **Entry data:** affix per verb, aspect forms.
- **Teach and test:** describe a day with `time-frequency-tl`. Mastery: a routine narrative.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** basketball, videoke, malling, games, music, series; many English spans.
- **Size and band:** ~50 Tagalog items plus English spans (not counted).
- **Entry data:** English span flag.
- **Teach and test:** hobbies interview. Mastery: a typed hobbies exchange of six or more turns using 10 items correctly (spoken once a tl recogniser is routed).

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character, including colloquial descriptors.
- **Size and band:** ~60 items.
- **Entry data:** politeness flag (some appearance words are blunt by en norms but normal in Tagalog talk [I]).
- **Teach and test:** describe-a-person games. Mastery: describes two people.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** emotions including those English splits differently (*hiya*, *tampo*, *kilig*, *inis*, *lungkot*).
- **Size and band:** ~50 items.
- **Entry data:** gloss with usage note for untranslatables.
- **Teach and test:** match feelings to scenes. Mastery: 8 of 10 scene-matching items on the untranslatable feelings, and five of them used correctly in typed reactions.

#### `weather-vocab` · A2 · vocabulary
- **Scope:** heat, rain, humidity, typhoon signals (*signal no.*), floods (*baha*).
- **Size and band:** ~30 items; moved from A1 (map).
- **Entry data:** English terms in forecasts.
- **Teach and test:** weather report listening. Mastery: understands a forecast.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** animals, sea and islands, mountains, rice fields, typhoons.
- **Size and band:** ~60 items.
- **Entry data:** native vs Spanish/English term.
- **Teach and test:** picture tasks; travel vlogs. Mastery: names 30 items.

#### `clothing-vocab` · A2 · vocabulary
- **Scope:** clothes and accessories (mostly loans), *barong*, Filipiniana.
- **Size and band:** ~40 items; moved from A1 (map).
- **Entry data:** loan flag.
- **Teach and test:** shopping for clothes. Mastery: buys and describes clothes.

#### `spanish-loan-layer` · A2 · vocabulary
- **Scope:** Spanish-derived everyday words (household, food, time, religion), their respelling (*k* for *c/qu*) and shifted meanings.
- **Size and band:** several hundred across bands; this concept teaches the pattern, not a list.
- **Entry data:** Spanish etymon, meaning shift flag.
- **Teach and test:** es and pt-BR learners: recognise-and-respell tasks; others: pattern awareness. Mastery: reads and spells 20 loans.

#### `religion-and-fiesta-vocab-tl` · A2 · vocabulary
- **Scope:** church and Mass, patron saints, town fiesta, Simbang Gabi, Noche Buena, Undas, Holy Week; Islam and other faiths named respectfully. (Added 9 Dec 2026.)
- **Size and band:** ~40 items; Spanish loans dominate.
- **Entry data:** loan origin, faith context, sensitivity flag (`docs/languages/tl.md` §6 [V-doc]).
- **Teach and test:** calendar and festival clips; neutral, non-devotional framing *(judgement)*. Mastery: recognises the main festivals and terms.

#### `interjections-tl` · A2 · vocabulary
- **Scope:** reaction words *naku, aray, hay, ay, uy, grabe, sayang, sige*. (Added 9 Dec 2026.)
- **Size and band:** ~20 items; high spoken frequency [I, check on captions].
- **Entry data:** what it signals (surprise, pain, regret, agreement), strength, register.
- **Teach and test:** match interjection to clip moment; use in chat replies. Mastery: picks the fitting reaction in 8 of 10.

#### `d-r-alternation` · A2 · pronunciation
- **Contrast:** *d* → *r* between vowels in some words and particles (*din/rin*, *daw/raw*, *dito/rito*).
- **Typical errors:** applying it everywhere; not recognising *r* forms.
- **Scoring:** transcript shows the form; grader accepts both in speech *(judgement)*.
- **Teach and test:** after-vowel/after-consonant sorting. Mastery: correct written choice in particles from B1.

#### `colloquial-contractions` · A2 · pronunciation
- **Contrast:** full vs short forms (*hindi/'di*, *iyan/'yan*, *iyon/'yun*, *ito/'to*, *huwag/'wag*, *mayroon/meron*).
- **Typical errors:** not recognising short forms in audio; using them in formal writing.
- **Scoring:** transcript shows the form.
- **Teach and test:** listening first; register sort. Mastery: recognition at speed; production only in informal tasks.

#### `affix-sound-changes` · A2 · pronunciation
- **Contrast:** *o* → *u* before a suffix, stress shift, inserted *h* or *n* (*-hin*/*-han* only after vowel-final roots with no final glottal stop), vowel deletion (syncope) under suffixation; *-um-* and *-in-* become prefixes *um-*/*in-* on vowel-initial roots and *-in-* is often *ni-* before *l*/*y*/*w* [I]. The affix analyser (§4.3) uses the same conditions.
- **Typical errors:** keeping the root unchanged; wrong stress.
- **Scoring:** spelling in writing; stress later.
- **Teach and test:** build suffixed forms from roots with the card showing stress. Mastery: ten correct suffixed spellings.

#### `hyphen-and-loan-spelling` · A2 · pronunciation
- **Contrast:** hyphen after a consonant-final prefix before a vowel-initial root (marks the glottal stop), before English or proper-noun roots, and in full reduplication; respelled vs kept loans [V-doc: map, KWF loan rules, secondary]; hyphen rules [I]. (Added 9 Dec 2026.)
- **Typical errors:** writing prefix + vowel root as one word; hyphenating CV reduplication of native roots (CV reduplication of English roots is hyphenated, as in `english-words-tagalog-grammar`).
- **Scoring:** spelling items in writing tasks; tolerated in chat.
- **Teach and test:** sort-and-spell tasks. Mastery: correct hyphenation in ten forms.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** linking simple sentences.
- **Frame by label:** *at*, *saka*, *pero*, *kasi*, *kaya*, *tapos*, *pagkatapos*.
- **Register boundary:** *tapos* and *kasi* are spoken; formal equivalents at B2.
- **Teach and test:** combine-two-sentences tasks. Mastery: four connectors in a short text.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining kindly, fixing time and place.
- **Frame by label:** *tara*, *gusto mo ba*, *sige*, contemplated forms, indirect declines (preview of `indirect-refusals-hiya`).
- **Register boundary:** direct refusals are face-threatening.
- **Teach and test:** chat role-play. Mastery: arranges a meeting and declines politely.

#### `online-transactions` · A2 · phrasing
- **Situation:** ordering online, delivery and courier chats, seller messages in Taglish.
- **Frame by label:** *paki-*, *po*, Taglish verbs, order-status vocabulary.
- **Register boundary:** sellers use *po*; buyers too.
- **Teach and test:** simulated seller chat. Mastery: completes an order and a follow-up.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** telling someone the gist of a message or announcement.
- **Frame by label:** *sabi*, *daw* (preview), connectors.
- **Register boundary:** neutral.
- **Teach and test:** listen to a notice, relay it. Mastery: main point and two details relayed.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple shared tasks.
- **Frame by label:** a what-do-you-think question with *tingin*, *tayo*, *sige*, *game*.
- **Register boundary:** *tayo* inclusiveness matters.
- **Teach and test:** collaborative planning tasks. Mastery: suggests, asks and agrees.

#### `polite-requests` · A2 · register
- **Situation:** requests to elders, staff and strangers.
- **Frame by label:** *paki-*, *puwede po ba*, *sana*, *naman*, *makiki-* service requests (pass through, use, borrow) as A2 chunks, the pattern at B1 (`social-maki`, review A15).
- **Register boundary:** imperatives without softeners are rude to elders.
- **Teach and test:** addressee-switch request tasks. Mastery: softened requests in three settings.

#### `informal-messages` · A2 · register
- **Situation:** chats, texting, Taglish abbreviations.
- **Frame by label:** greetings and closings, short forms, chat spellings (*'yung*, *kase*, *pano*).
- **Register boundary:** chat spellings accepted, not shown as Okiri's own spelling.
- **Teach and test:** reply to chat threads. Mastery: natural short messages.

### B1

#### `focus-selection` · B1 · grammar
- **Form:** choice among actor (*-um-*, *mag-*, *ma-*, *mang-*), object (*-in*, *i-*) and locative (*-an*) focus; no new affixes.
- **Meaning and use:** chosen by definiteness of the object, which participant the discourse tracks, and relativisation/cleft constraints [I; K93, H05].
- **Typical errors:** actor-focus default; switching focus mid-story without reason; relativising a non-topic.
- **Teach and test:** retell a clip keeping one participant as topic; error correction in connected text. Mastery: appropriate focus in a 150-word narrative.

#### `abilitative-maka` · B1 · grammar
- **Form:** *maka-* / *naka-* (actor), *makapag-* / *nakapag-* (for *mag-* roots); *ma-* / *na-* object-focus abilitative. Ongoing and contemplated forms reduplicate in two ways, both accepted: spoken, the prefix syllable (*nakakapunta*, *makakapagluto* types); formal written, the root's first syllable (*nakapupunta*, *makapagluluto* types) [I; S&O72]. The completed *naka-*/*nakapag-* + *na* experience question (have you ever …) is taught as an A2 chunk (map, A2 placement).
- **Meaning and use:** being able to, managing to, getting to do.
- **Typical errors:** *puwede* everywhere; confusing *naka-* abilitative with stative *naka-* (`stative-naka`, A2).
- **Teach and test:** "did you manage to" dialogues. Mastery: five abilitative forms in context.

#### `involuntary-na` · B1 · grammar
- **Form:** *na-* completed forms (*ma-* contemplated) of action roots.
- **Meaning and use:** things happening by accident (dropped, broken, forgot).
- **Typical errors:** using deliberate *-in* forms for accidents, which sounds like confession of intent.
- **Teach and test:** accident stories and complaints (`complaints-and-problems`). Mastery: accident reports with *na-*.

#### `causative-pa` · B1 · grammar
- **Form:** *magpa-* (actor causer), *pa-* … *-in* (causee as topic), *ipa-* (thing as topic).
- **Meaning and use:** having, getting or letting someone do something (services: haircut, repair).
- **Typical errors:** wrong participant marked as topic; *magpa-* vs *pa-…-in* confusion.
- **Teach and test:** service errands. Mastery: three causative frames.

#### `social-maki` · B1 · grammar
- **Form:** *maki-* (join in), *makiki-* (polite request: pass through, use, borrow).
- **Meaning and use:** social participation and polite asking.
- **Typical errors:** *paki-* vs *maki-* swap.
- **Teach and test:** contrast *paki-* (you do it) with *makiki-* (let me). Mastery: right choice in five requests.

#### `reciprocal-mag-an` · B1 · grammar
- **Form:** *mag-* … *-an* (with reduplication for ongoing) for reciprocity (the help-each-other and write-to-each-other types); *magka-* for mutual relations (*magkapatid*-type). Some verbs are lexically reciprocal with plain *mag-* and no *-an* (the *usap* type) [I].
- **Meaning and use:** doing something to each other; being in a relation with each other.
- **Typical errors:** using *sila* + plain verb for reciprocity; adding *-an* to lexical reciprocals.
- **Teach and test:** relationship descriptions. Mastery: 8 of 10 reciprocal and relational forms.

#### `pag-gerund` · B1 · grammar
- **Form:** *pag-* + root (for *-um-* roots), *pag-* + CV + root (for *mag-* roots), *pagka-* forms.
- **Meaning and use:** action nouns as topics and objects; *pag-* + root for "upon" (`time-clauses-tl`).
- **Typical errors:** wrong reduplication; English gerund order.
- **Teach and test:** hobby and rule statements. Mastery: action nouns in three roles.

#### `nang-vs-ng` · B1 · grammar
- **Form:** *nang* (past "when", = *noong*; "so that", = *upang*/*para*; manner adverbs; between repeated verbs, as in `repetitive-actions`; *na* + linker) vs marker *ng*; same sound [V-doc: map, KWF via Wikipedia, for the spelling distinction; the function list is I].
- **Meaning and use:** spelling rule; natives often confuse them [I].
- **Typical errors:** everyone, including heritage learners.
- **Teach and test:** sort-by-function tasks; accepted as *ng* at A1–A2, flagged from B1 (map grading). Mastery: 90% correct spelling in writing.

#### `manner-adverbs` · B1 · grammar
- **Form:** adjective + linker before the verb, or verb + *nang* + adjective.
- **Meaning and use:** how something is done.
- **Typical errors:** *ng* for *nang*; missing linker.
- **Teach and test:** describe actions. Mastery: both orders correctly.

#### `kung-conditionals` · B1 · grammar
- **Form:** *kung* + contemplated form; *kung hindi* (otherwise); *kung* = whether.
- **Meaning and use:** open conditions; indirect yes/no questions (`complement-clauses-tl`).
- **Typical errors:** *kapag* vs *kung* nuance; completed form in open conditions.
- **Teach and test:** if-then plans. Mastery: open conditions and *kung hindi*.

#### `sana-optative` · B1 · grammar
- **Form:** clitic *sana* with contemplated (wish/hope) or completed forms (regret, should have).
- **Meaning and use:** wishes, hopes, polite requests, regrets.
- **Typical errors:** *sana* clause-initially only; tense reading.
- **Teach and test:** wishes and regrets tasks. Mastery: both uses.

#### `reported-speech-daw` · B1 · grammar
- **Form:** clitic *daw/raw* (hearsay); *sabi* + *ng*-actor + *na* + clause; *tanong* … *kung*.
- **Meaning and use:** hearsay evidential and reporting; *daw* also marks rumours and second-hand facts.
- **Typical errors:** omitting *daw* when relaying; English backshift.
- **Teach and test:** relay tasks (`informal-go-between`). Mastery: correct *daw/raw* and reporting frames.

#### `indefinites-kahit` · B1 · grammar
- **Form:** *kahit* + question word (*ano, sino, saan, kailan*); *kahit na* (even if).
- **Meaning and use:** free-choice "any"; concessive "even".
- **Typical errors:** *kahit* without question word for "any".
- **Teach and test:** choice dialogues. Mastery: four free-choice forms.

#### `repetitive-actions` · B1 · grammar
- **Form:** root + *nang* + root; reduplicated roots; *paulit-ulit*.
- **Meaning and use:** doing again and again, continuously.
- **Typical errors:** *ng* for *nang*.
- **Teach and test:** describe habits and annoyances. Mastery: two repetition patterns.

#### `past-narrative-aspect` · B1 · grammar
- **Form:** combination of completed, ongoing, recent-perfective forms with *noon*, *tapos*, *habang*, *bigla*.
- **Meaning and use:** background vs foreground in stories.
- **Typical errors:** completed form for background; *habang* + completed.
- **Teach and test:** retell a clip. Mastery: background/foreground marked correctly.

#### `um-mag-contrast` · B1 · grammar
- **Form:** roots taking both *-um-* and *mag-* with meaning differences (e.g. directional or intensive readings) and roots taking only one [I; S&O72].
- **Meaning and use:** lexical; learnt per root.
- **Typical errors:** wrong affix producing a different or non-existent word.
- **Teach and test:** affix-per-root drills on the commonest 50 roots. Mastery: 85% correct affix choice.

#### `discourse-particles` · B1 · grammar
- **Form:** *naman, nga, kaya, pala, yata, talaga, muna, man, kasi* (as particle).
- **Meaning and use:** softening, insisting, wondering, realising, hedging.
- **Typical errors:** omission (sounds blunt); misplacement; overuse of *talaga*.
- **Teach and test:** particle-insertion tasks with context cues; listening for attitude. Mastery: appropriate particle in five contexts.

#### `epistemic-baka-siguro` · B1 · grammar
- **Form:** *baka*, *siguro*, *malamang*, *sigurado*, *tiyak*, formal *maaari*; *baka* + contemplated for warnings. (Added 9 Dec 2026.)
- **Meaning and use:** degrees of likelihood; *baka* also "lest". Strength ordering is [I] and needs the reviewers' check.
- **Typical errors:** *baka* as certain; *siguro* as "sure" (false friend with Spanish *seguro*, es/pt-BR).
- **Teach and test:** likelihood scales; prediction tasks. Mastery: four levels of certainty.

#### `time-clauses-tl` · B1 · grammar
- **Form:** *bago* + infinitive; *habang*; *pagkatapos* (+ *ng* + noun or clause); *hanggang*; *noong* / *nang* (past when); *pag-* + root (upon). (Added 9 Dec 2026.)
- **Meaning and use:** sequencing events inside one sentence.
- **Typical errors:** aspect on the verb after *bago*; *kapag* for past "when".
- **Teach and test:** sequence tasks with picture strips. Mastery: five time clause types.

#### `complement-clauses-tl` · B1 · grammar
- **Form:** verb of knowing/saying/thinking + *na* (complementiser) + clause; *kung* + clause (whether); question word + clause (indirect wh-). (Added 9 Dec 2026.)
- **Meaning and use:** reporting thoughts, knowledge and questions.
- **Typical errors:** omitting *na*; direct-question order in indirect questions.
- **Teach and test:** "I think / I don't know if" tasks. Mastery: three complement types.

#### `reduplication-tl` · B1 · grammar
- **Form:** full root reduplication (every, one by one), root reduplication + *-an* (pretend, toy), reduplicated colours and adjectives (somewhat), intensity reduplication. (Added 9 Dec 2026.)
- **Meaning and use:** productive word formation distinct from aspect CV reduplication.
- **Typical errors:** confusing CV (aspect) with full reduplication; hyphen omission.
- **Teach and test:** meaning-matching for reduplicated forms; build one per pattern. Mastery: four patterns recognised, two produced.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** office and BPO work, school levels, exams, enrolment; largely Taglish.
- **Size and band:** ~80 Tagalog items plus English spans.
- **Entry data:** English span flag; formal Filipino equivalent for school forms.
- **Teach and test:** job interview and school admin tasks. Mastery: describes work or study.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phones, load, data, apps, social media; Taglish verbs on English roots.
- **Size and band:** mostly English spans; ~30 Tagalog items.
- **Entry data:** affix patterns used with English roots.
- **Teach and test:** tech-support chats. Mastery: handles a phone-load problem.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, boarding house, condo, utilities, barangay, neighbours.
- **Size and band:** ~50 items.
- **Entry data:** loan flag.
- **Teach and test:** renting role-play. Mastery: negotiates a rental.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** IDs, barangay clearance, banks, remittances, government offices.
- **Size and band:** ~50 items; many English/acronym forms.
- **Entry data:** English vs Filipino form on official documents.
- **Teach and test:** form-filling and office dialogue. Mastery: completes an admin errand.

#### `false-friends` · B1 · vocabulary
- **Scope:** Spanish- and English-derived words whose meanings shifted, keyed by native language.
- **Size and band:** ~40 items per native language list.
- **Entry data:** source word, Tagalog meaning, native-language trap.
- **Teach and test:** es/pt-BR/fr: trap-identification; en: English-loan shifts. Mastery: 80% on trap items.

#### `cultural-values-vocab` · B1 · vocabulary
- **Scope:** *hiya, utang na loob, pakikisama, bayanihan, malasakit, bahala na*.
- **Size and band:** ~15 core terms.
- **Entry data:** explanation of use, not just gloss; stereotype caution.
- **Teach and test:** scenario interpretation. Mastery: explains three values in context.

#### `nasal-assimilation` · B1 · pronunciation
- **Contrast:** *mang-*, *pang-*, *sing-* nasal assimilates to the root's first consonant (*m* before labials, *n* before dentals), sometimes replacing it.
- **Typical errors:** keeping *ng* + full root.
- **Scoring:** spelling in writing; the analyser must undo it (§4).
- **Teach and test:** form-building tasks. Mastery: ten correct forms.

#### `intonation-and-particles` · B1 · pronunciation
- **Contrast:** melodies of statements, lists, questions, and final *eh*, *ha*, *'no*.
- **Typical errors:** flat delivery; English list intonation.
- **Scoring:** not scorable from transcripts.
- **Teach and test:** imitation with reference audio; attitude-identification in listening. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `spoken-fillers` · B1 · phrasing
- **Situation:** real Taglish speech.
- **Frame by label:** *ano*, *ganun*, *parang*, *ay*, *so*, *like*, *basically*.
- **Register boundary:** avoided in formal speech.
- **Teach and test:** recognition in clips; light use in speaking tasks. Mastery: recognition.

#### `idioms` · B1 · phrasing
- **Situation:** frequent idioms and body-part expressions.
- **Frame by label:** attested expressions only (map grading §5).
- **Register boundary:** some idioms are crude; flagged.
- **Teach and test:** meaning matching from clips. Mastery: 15 idioms recognised.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling events in order.
- **Frame by label:** *una*, *tapos*, *pagkatapos*, *bigla*, *sa wakas*.
- **Register boundary:** *tapos* spoken; formal sequencing at B2.
- **Teach and test:** picture-strip narration. Mastery: a 6-event story.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and justifying opinions.
- **Frame by label:** *sa tingin ko*, *para sa akin*, *feeling ko*.
- **Register boundary:** hedging expected (`hedging-and-nuance`).
- **Teach and test:** opinion prompts. Mastery: opinion + reason.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining reasons and results.
- **Frame by label:** *kasi*, *dahil*, *kaya*, *kaya nga*, *dahil dito*.
- **Register boundary:** *kasi* spoken; *dahil* neutral-formal.
- **Teach and test:** why-questions. Mastery: three cause-result links.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** polite complaints to sellers, landlords, customer service.
- **Frame by label:** *po*, involuntary *na-*, *sana*, *paki-*.
- **Register boundary:** confrontation avoided; indirectness valued.
- **Teach and test:** complaint role-plays. Mastery: resolves a problem politely.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** talking about hopes and goals.
- **Frame by label:** *sana*, *balak*, *pangarap*, *gusto* + linker + *maging*.
- **Register boundary:** neutral.
- **Teach and test:** goals interview. Mastery: hopes and plans with reasons.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment sections under videos and posts.
- **Frame by label:** Taglish reactions, particles, *po* in replies to creators.
- **Register boundary:** bashing and slang are recognition only.
- **Teach and test:** reply to comments. Mastery: three appropriate replies.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on the gist of an article or post.
- **Frame by label:** *ang sabi*, *daw*, connectors.
- **Register boundary:** neutral.
- **Teach and test:** summary tasks. Mastery: accurate gist.

#### `checking-understanding` · B1 · phrasing
- **Situation:** asking for repetition and clarification.
- **Frame by label:** a what-again request with *ulit*; an in-other-words check with *ibig sabihin*; a right? check with *tama* + *ba*.
- **Register boundary:** *po* with elders.
- **Teach and test:** clarification in noisy-audio tasks. Mastery: uses three strategies.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a Tagalog speaker and a non-speaker.
- **Frame by label:** *daw*, *sabi niya*, *tanong niya kung*.
- **Register boundary:** respect forms kept when relaying elders' words.
- **Teach and test:** mediation role-play. Mastery: accurate two-way relay.

#### `formal-register` · B1 · register
- **Situation:** news, school, church, government.
- **Frame by label:** *ay* order, fewer English words, formal connectors, full forms (no contractions), and the formal reduplication after multi-syllable prefixes (root's first syllable repeated: the *nakatatawa*, *makapagluluto* types, against spoken *nakakatawa*, *makakapagluto*).
- **Register boundary:** formal Filipino vs everyday Taglish; the grader accepts both reduplication types everywhere and expects the formal type only in formal-writing items.
- **Teach and test:** rewrite casual text formally. Mastery: a formal paragraph (~120 words) rated B1 on the register criterion of the rubric (§2 default rule), with formal reduplication in at least two forms.

#### `indirect-refusals-hiya` · B1 · register
- **Situation:** declining without saying no; reading such answers.
- **Frame by label:** non-committal answers by label (a we-will-see reply, *sige*, a Taglish try reply).
- **Register boundary:** a direct *hindi* to a request can embarrass both sides.
- **Teach and test:** interpret responses; decline politely. Mastery: reads and produces indirect refusals.

#### `taglish-register-choice` · B1 · register
- **Situation:** choosing how much English to mix.
- **Frame by label:** heavy Taglish (friends, vlogs, offices) vs Filipino (news, ceremonies, rural elders, formal writing).
- **Register boundary:** grader flags heavy English in formal items.
- **Teach and test:** register-matching tasks. Mastery: appropriate mix in three settings.

### B2

#### `benefactive-ipag` · B2 · grammar
- **Form:** *ipag-* (for *mag-* roots) and *i-* (for *-um-* roots) with the beneficiary as topic.
- **Meaning and use:** doing something for someone; less frequent than *para sa* + noun in speech [I].
- **Typical errors:** confusing benefactive *i-* with conveyance *i-*.
- **Teach and test:** contrast with *para sa*; recognition then production. Mastery: three benefactive forms.

#### `instrumental-ipang` · B2 · grammar
- **Form:** *ipang-* (instrument as topic), *ika-* (cause as topic).
- **Meaning and use:** written and formal; rarely produced in speech. **Recognition only.**
- **Typical errors:** misreading the topic as the object.
- **Teach and test:** reading comprehension; multiple choice on who/what did what. Needs the FE-21 recognition-only exemption (map). Mastery: 8 of 10 comprehension items (recognition only; feed clips count, §2 default rule).

#### `stacked-affixes` · B2 · grammar
- **Form:** combined affixes read from the outside in (*makapagpa-*, *ipinapa-*, *pinaki-*).
- **Meaning and use:** layered meanings (ability + causation, etc.).
- **Typical errors:** reading inner affix first.
- **Teach and test:** decomposition tasks; build two-layer forms. Mastery: decomposes ten forms.

#### `counterfactuals` · B2 · grammar
- **Form:** *kung* … *sana* + completed forms; formal *sana'y*.
- **Meaning and use:** unreal past conditions and regrets.
- **Typical errors:** contemplated forms in unreal past.
- **Teach and test:** "if only" tasks. Mastery: three counterfactuals.

#### `formal-connectors` · B2 · grammar
- **Form:** *upang*, *sapagkat*, *subalit*, *ngunit*, *samantalang*, *bagaman*, *gayunman*.
- **Meaning and use:** news and essays; in FineWeb-2 web text *upang* is about half as frequent as *para* [V computed, §4], a sign of written register.
- **Typical errors:** using them in casual speech (sounds stilted).
- **Teach and test:** convert spoken connectors to formal ones. Mastery: formal paragraph with four connectors.

#### `nominalised-predicates` · B2 · grammar
- **Form:** *ang* + verb as subject of a nominal predicate; clefts for contrast.
- **Meaning and use:** "what he did was …" in argument.
- **Typical errors:** focus mismatch in the nominalised verb.
- **Teach and test:** contrastive statements. Mastery: two contrastive structures.

#### `agentless-object-focus` · B2 · grammar
- **Form:** object-focus verb with no *ng*-actor.
- **Meaning and use:** Tagalog's passive equivalent in news and notices.
- **Typical errors:** adding a by-phrase calque; actor focus with indefinite actor.
- **Teach and test:** news-headline rewriting. Mastery: agentless reports.

#### `aspect-nuance` · B2 · grammar
- **Form:** contemplated for imminent and hypothetical; ongoing for repeated past; aspect in requests.
- **Meaning and use:** fine aspect distinctions.
- **Typical errors:** tense mapping.
- **Teach and test:** contrastive pairs by label. Mastery: correct nuance in 8 of 10.

#### `ellipsis-and-reference-tl` · B2 · grammar
- **Form:** zero topic or actor when known; demonstratives and their *ng*/*sa* forms (*nito*, *doon*) for back-reference. (Added 9 Dec 2026.)
- **Meaning and use:** cohesion across clauses when focus changes.
- **Typical errors:** repeating full nouns (en); losing track of who acted after a focus change.
- **Teach and test:** reference-tracking questions on texts; write a linked paragraph. Mastery: unambiguous reference in a 200-word text.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** broadcast and tabloid news words (*balita*, *ulat*, *nasawi*, *sugatan*).
- **Size and band:** ~100 items, band 3,001–5,000.
- **Entry data:** register (broadsheet, tabloid, broadcast).
- **Teach and test:** news listening. Mastery: follows a news item.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** government, elections, barangay, Senate, courts, social issues.
- **Size and band:** ~100 items.
- **Entry data:** formal vs Taglish term; sensitivity flag.
- **Teach and test:** news summaries. Mastery: discusses an issue neutrally.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** inflation, jobs, OFW work, remittances.
- **Size and band:** ~80 items; much Taglish.
- **Entry data:** English span flag.
- **Teach and test:** economic news. Mastery: explains a price change.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** typhoons, floods, earthquakes, volcanoes, climate, health science.
- **Size and band:** ~80 items.
- **Entry data:** formal Filipino vs English term.
- **Teach and test:** disaster bulletins. Mastery: understands a bulletin.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** OPM, teleserye, film, literature, festivals.
- **Size and band:** ~80 items.
- **Entry data:** proper names separate from lemmas.
- **Teach and test:** reviews and discussions. Mastery: discusses a show.

#### `word-building` · B2 · vocabulary
- **Scope:** *ka-* … *-an*, *pang-*, *pala-*, *taga-*, *ma-* … *-in*, *mapag-*; compounds.
- **Size and band:** patterns, not counts.
- **Entry data:** affix meaning, productivity.
- **Teach and test:** derive and interpret new forms. Mastery: 80% on unseen derivations.

#### `connected-speech-reductions` · B2 · pronunciation
- **Contrast:** dropped vowels, merged particles, clipped pronouns in fast speech; stress and intonation that still mark contrast and focus at speed (`cando.b2.phonology`).
- **Typical errors:** failure to parse fast speech.
- **Scoring:** listening comprehension only.
- **Teach and test:** slow-to-fast listening ladders. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `argument-connectors` · B2 · phrasing
- **Situation:** structured argument.
- **Frame by label:** *una sa lahat*, *bukod dito*, *sa kabilang banda*, *kaya naman*.
- **Register boundary:** formal-neutral.
- **Teach and test:** argument outlines. Mastery: four connectors used.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and contrasting.
- **Frame by label:** *kahit na*, *bagaman*, *pero*, *subalit*, *gayunpaman*.
- **Register boundary:** *pero* spoken, others formal.
- **Teach and test:** pros-and-cons tasks. Mastery: concession in speech and writing.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting views and moving talk on.
- **Frame by label:** question frames with *po*, *tayo*, turn-giving.
- **Register boundary:** seniority shapes who speaks first.
- **Teach and test:** group discussion tasks. Mastery: chairs a short discussion.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** *yata*, *siguro*, *parang*, *medyo*, *baka*.
- **Register boundary:** unhedged claims sound arrogant.
- **Teach and test:** soften strong statements. Mastery: appropriate hedging.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group chats and shared tasks.
- **Frame by label:** linking replies, *tayo*, polite reminders.
- **Register boundary:** tone management.
- **Teach and test:** simulated group chat. Mastery: keeps a task on track.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without loss of face.
- **Frame by label:** hedges + *pero*; *sa tingin* + *ng*-pronoun + *lang* (label).
- **Register boundary:** never direct contradiction of elders.
- **Teach and test:** disagreement role-plays. Mastery: disagrees without offence.

#### `reformulating` · B2 · phrasing
- **Situation:** saying it another way.
- **Frame by label:** *ibig kong sabihin*, *ang punto ko*, *in other words*.
- **Register boundary:** neutral.
- **Teach and test:** paraphrase tasks. Mastery: three reformulations.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on arguments and stance from news or discussions.
- **Frame by label:** *daw*, *ayon sa*, reporting verbs.
- **Register boundary:** formal when relaying news.
- **Teach and test:** mediation tasks. Mastery: stance and two arguments relayed.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** claim, reasons, example, conclusion.
- **Frame by label:** argument connectors.
- **Register boundary:** spoken Taglish vs written Filipino.
- **Teach and test:** short essay and talk. Mastery: structured argument.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb-noun pairs.
- **Frame by label:** collocations by label (make a decision, give an opinion) and Taglish equivalents.
- **Register boundary:** formal vs Taglish variants.
- **Teach and test:** collocation matching. Mastery: 20 collocations.

#### `professional-writing-register` · B2 · register
- **Situation:** work emails, reports, notices.
- **Frame by label:** mostly English or formal Filipino.
- **Register boundary:** when each is expected.
- **Teach and test:** write a notice in formal Filipino. Mastery: appropriate register choice.

#### `taglish-social-varieties` · B2 · register
- **Situation:** conyo, upper-class English-heavy speech, provincial-accented Tagalog, youth styles.
- **Frame by label:** recognition of markers by label.
- **Register boundary:** **recognition only**; learners should not imitate.
- **Teach and test:** identify the variety in clips. Mastery: recognition.

### C1

#### `deep-affixation-recognition` · C1 · grammar
- **Form:** literary and formal affixes, for example *magsi-* / *magsipag-* (plural actors), *ipinang-*, and rare stacked combinations [I]. (*pakiki-* and *mapag-* are not here: they are everyday and taught earlier in `social-maki`, `cultural-values-vocab` and `word-building`.)
- **Meaning and use:** literature and formal prose. **Recognition only.**
- **Typical errors:** misparse.
- **Teach and test:** reading comprehension; decomposition MCQ. FE-21 exemption needed. Mastery: 8 of 10 decomposition or comprehension items (recognition only).

#### `creative-affixation` · C1 · grammar
- **Form:** *pa-* (pretending), *nag-* + English, *ma-* + English adjectives.
- **Meaning and use:** comedy and social media play; productive.
- **Typical errors:** forms natives do not use; register misjudgement.
- **Teach and test:** interpret and produce attested patterns only. Mastery: two playful forms used appropriately.

#### `formal-syntax-control` · C1 · grammar
- **Form:** long *ay* sentences, stacked relative clauses, nominalisations.
- **Meaning and use:** essays and speeches.
- **Typical errors:** losing focus agreement in long clauses.
- **Teach and test:** essay writing with feedback. Mastery: 400-word essay with controlled syntax.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** university Filipino and English replacements.
- **Size and band:** ~200 items, band 5,001–7,000.
- **Entry data:** Filipino term, English term usually used.
- **Teach and test:** academic reading. Mastery: reads an academic text.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** *salawikain*, sayings, film/song/history references.
- **Size and band:** ~60 items, attested only.
- **Entry data:** source citation.
- **Teach and test:** meaning and use matching. Mastery: explains ten.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms of native, Spanish and English origin.
- **Size and band:** pattern concept.
- **Entry data:** connotation and register.
- **Teach and test:** choose-the-word tasks. Mastery: 80%.

#### `youth-slang-recognition` · C1 · vocabulary
- **Scope:** syllable-reversal slang, swardspeak, online slang.
- **Size and band:** attested only; dates fast.
- **Entry data:** date attested, source.
- **Teach and test:** **recognition only**, never graded as production. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, §2 default rule).

#### `deep-tagalog-lexicon` · C1 · vocabulary
- **Scope:** purist coinages natives recognise but rarely say.
- **Size and band:** ~100 items.
- **Entry data:** everyday equivalent.
- **Teach and test:** **recognition only**; reading tasks. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, §2 default rule).

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** sarcasm, teasing, surprise, emphasis melodies.
- **Typical errors:** missed sarcasm.
- **Scoring:** listening-based only.
- **Teach and test:** attitude identification; imitation. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** arguing a case formally and in Taglish.
- **Frame by label:** argument connectors, hedges, rhetorical questions.
- **Register boundary:** face-saving still expected.
- **Teach and test:** debate tasks. Mastery: a typed argued case of ~300 words (spoken once a recogniser is routed) rated C1 on the rubric's coherence, range and register criteria (§2 default rule).

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining Filipino references to outsiders and vice versa.
- **Frame by label:** explanatory frames.
- **Register boundary:** avoid stereotypes.
- **Teach and test:** explain a reference from a clip. Mastery: clear explanation.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** fast conversation.
- **Frame by label:** idioms and particles in combination.
- **Register boundary:** natural, not forced.
- **Teach and test:** conversation tasks scored for naturalness. Mastery: rated natural.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** comedy, teasing (*asaran*), comments.
- **Frame by label:** intonation plus particles.
- **Register boundary:** teasing elders is risky.
- **Teach and test:** interpret sarcasm in clips. Mastery: 80% interpretation.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding groups.
- **Frame by label:** open questions, summaries.
- **Register boundary:** seniority.
- **Teach and test:** facilitation. Mastery: steers to a decision.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** *kuwento*: long, digressive, funny stories.
- **Frame by label:** narrative aspect, particles, fillers.
- **Register boundary:** informal.
- **Teach and test:** tell an anecdote. Mastery: a typed anecdote of ~350 words rated C1 for coherence and range, and 8 of 10 comprehension items on *kuwento* clips from the feed.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining Filipino and English sources.
- **Frame by label:** *ayon sa*, reporting frames.
- **Register boundary:** formal.
- **Teach and test:** synthesis writing. Mastery: two-source synthesis.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns, *hugot* lines, *banat*.
- **Frame by label:** attested examples only.
- **Register boundary:** some humour is crude.
- **Teach and test:** explain jokes from clips. Mastery: explains three.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long Filipino texts.
- **Frame by label:** formal connectors, reference (`ellipsis-and-reference-tl`).
- **Register boundary:** formal.
- **Teach and test:** essay cohesion scoring. Mastery: cohesive essay.

#### `register-switching` · C1 · register
- **Situation:** moving among formal Filipino, Taglish, English-heavy speech.
- **Frame by label:** register markers.
- **Register boundary:** setting and addressee.
- **Teach and test:** same content in three registers. Mastery: appropriate switching.

#### `online-tone-and-register` · C1 · register
- **Situation:** comments, group chats, posts.
- **Frame by label:** respect, teasing, avoiding *mayabang* impressions.
- **Register boundary:** public vs private.
- **Teach and test:** rewrite posts for tone. Mastery: tone-appropriate posts.

#### `strong-language-awareness` · C1 · register
- **Situation:** swearing and insults.
- **Frame by label:** strength scale by label; no examples in content beyond attested clips.
- **Register boundary:** **recognition only**; learners should not use.
- **Teach and test:** strength rating in listening. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, §2 default rule).

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** broadsheet, tabloid, broadcast, literary prose and poetry.
- **Frame by label:** register features.
- **Register boundary:** genre.
- **Teach and test:** register identification; short imitation. Mastery: identifies four registers.

### C2

#### `regional-tagalog-recognition` · C2 · grammar
- **Form:** Batangas, Bulacan, Quezon, Marinduque forms and particles.
- **Meaning and use:** **recognition only.**
- **Typical errors:** mistaking regional particles for errors.
- **Teach and test:** regional clip comprehension. FE-21 exemption needed. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, §2 default rule).

#### `archaic-literary-forms` · C2 · grammar
- **Form:** older literature, songs, prayers; pre-1987 spelling (*c*, *qu*, *manga*).
- **Meaning and use:** **recognition only**; Gutenberg read shelf (`asian.md` §9 [V-doc]).
- **Typical errors:** misreading old spelling.
- **Teach and test:** read-along with modern-spelling versions. FE-21 exemption needed. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, §2 default rule).

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** what native, Spanish or English word choice signals.
- **Size and band:** pattern concept.
- **Entry data:** connotation labels.
- **Teach and test:** explain word-choice effects. Mastery: 80%.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literature, poetry, oratory.
- **Size and band:** band 7,001–10,000+.
- **Entry data:** literary flag.
- **Teach and test:** literary reading. Mastery: reads a poem with support.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** full control of stress, glottal stops and melody.
- **Typical errors:** residual stress and glottal errors.
- **Scoring:** later phoneme scoring.
- **Teach and test:** reference-audio comparison. Mastery (outside level-up, D8): 8 of 10 listening discriminations by label; production is scored only once the forced-alignment route exists (§3).

#### `regional-accents` · C2 · pronunciation
- **Contrast:** provincial Tagalog and Tagalog of Cebuano, Ilocano and other first-language speakers.
- **Typical errors:** comprehension loss.
- **Scoring:** listening only. **Recognition only.**
- **Teach and test:** accent-identification and comprehension. Mastery: 8 of 10 comprehension items (recognition only; feed clips count, §2 default rule).

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** layered allusions to songs, films, politics, religion.
- **Frame by label:** attested examples.
- **Register boundary:** political and religious sensitivity.
- **Teach and test:** explain allusions. Mastery: explains five.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding a group to agreement.
- **Frame by label:** face-saving frames.
- **Register boundary:** seniority.
- **Teach and test:** consensus tasks. Mastery: reaches agreement.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, irony in texts.
- **Frame by label:** analytical frames.
- **Register boundary:** formal.
- **Teach and test:** text analysis. Mastery: clear analysis.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise qualification.
- **Frame by label:** particles, adverbs, aspect.
- **Register boundary:** all registers.
- **Teach and test:** nuance rewriting. Mastery: 8 of 10 nuance-rewrite items judged correct by the rubric, with particles, aspect, focus and clitic order intact (also proves `cando.c2.grammar`).

#### `genre-conventions` · C2 · phrasing
- **Situation:** columns, speeches, reviews, letters.
- **Frame by label:** genre features.
- **Register boundary:** formal.
- **Teach and test:** genre writing. Mastery: two genres.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** bashers and misunderstandings.
- **Frame by label:** de-escalation frames.
- **Register boundary:** public tone.
- **Teach and test:** reply scenarios. Mastery: calm, effective replies.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** smooth mid-sentence repair.
- **Frame by label:** fillers and restarts.
- **Register boundary:** natural.
- **Teach and test:** spontaneous speech rating. Mastery: in 5 typed or spoken turns with an injected mid-turn change of plan, the learner restructures with a repair marker and keeps focus, markers and clitic order correct (C2 grammatical control, `cando.c2.grammar`).

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what Taglish, conyo, provincial and deep Tagalog signal.
- **Frame by label:** sociolinguistic labels.
- **Register boundary:** avoid stereotyping.
- **Teach and test:** discussion and analysis. Mastery: explains social meaning.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** government, church, diplomatic Filipino.
- **Frame by label:** formal frames.
- **Register boundary:** highest formality.
- **Teach and test:** read and draft institutional texts. Mastery: a formal letter.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between the Philippines, the diaspora and outsiders.
- **Frame by label:** explanatory and bridging frames.
- **Register boundary:** sensitivity to heritage identity.
- **Teach and test:** mediation scenarios. Mastery: two mediation scenarios rated C2 on the rubric's mediation criterion (content accurate, register suited to both sides).

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** (map "Pronunciation inventory notes" [V-doc]; all linguistic content [I]):
- **Vowels:** five letters (*a e i o u*) over a historical three-vowel system /a i u/ in native
  words; *e* and *o* are largely variants of /i/ and /u/ there, so native-word spelling varies
  (`five-vowels-tl`). Loans keep five distinct vowels. No reduction to schwa, though casual
  speech raises and drops some unstressed vowels.
- **Consonants:** /p t k b d g ʔ m n ŋ s h l ɾ w j/; /tʃ dʒ/ in loans and from /t d/ + /j/
  in fast speech; /f v z/ and others in loans. *p t k* unaspirated. The glottal stop is a
  full phoneme (word-final, before written initial vowels, between vowels) and is unwritten
  except as the hyphen after a consonant-final prefix (`glottal-stop`,
  `hyphen-and-loan-spelling`). *d* ~ *r* alternation between vowels (`d-r-alternation`).
- **Length:** stress is realised largely as vowel length on the stressed syllable [I]; not a
  separate phonemic contrast for teaching.
- **Final glottal stop in phrases:** normally lost phrase-medially, including before the
  linker *-ng*, so final-glottal pairs are tested in isolation or phrase-finally only [I].
- **Stress and final glottal stop:** lexical and contrastive; dictionary classes *malumay*,
  *mabilis*, *malumi*, *maragsa* combine penultimate/final stress with presence/absence of a
  final glottal stop; the accent marks that show them are optional and Okiri does not write
  them in running text [V-doc: map, KWF via Wikipedia].
- **Tone:** none. Pitch accent: none [I].

**Hard contrasts by native language** (keyed to concept ids):
| Native | Hardest points |
|---|---|
| en | aspiration of *p t k* and approximant *r* (`tapped-r-and-plain-stops`), initial *ng* (`ng-velar-nasal`), dropped glottal stops (`glottal-stop`), vowel reduction (`five-vowels-tl`); heritage learners usually have the sounds but not the stress pairs |
| es | glottal stop, initial *ng*; tap and unaspirated stops transfer well; stress awareness transfers |
| zh-Hans | final consonants and glottal stop; tap; must not put pitch on every syllable (`stress-and-accent-marks`) |
| hi | initial *ng*, glottal stop; unaspirated stops and tap transfer well |
| pt-BR | unstressed vowel reduction, palatalised *t/d* before *i*, glottal stop, initial *ng* |
| fr | lexical stress (phrase-final habit), glottal stop, initial *ng*, *h* |

**Connected speech:** contractions (*'di, 'yan, 'yun, 'to, 'wag, meron*)
(`colloquial-contractions`); the clitic form *'y* of *ay* after vowels (`ay-inversion`);
suffixation changes (*o* → *u*, syncope, stress shift, inserted *h*/*n*)
(`affix-sound-changes`); nasal assimilation of *mang-/pang-/sing-* (`nasal-assimilation`);
merged particles and clipped pronouns in fast speech (`connected-speech-reductions`).

**Intonation:** final rise for yes/no questions without *ba* (`question-intonation`);
sentence-final particles (*eh, ha, 'no, di ba*) carry attitude with their melody
(`intonation-and-particles`); sarcasm and teasing contours at C1 (`expressive-intonation`).
All [I]; no instrumental study was consulted today.

**Script–sound mapping:** near-phonemic Latin orthography. Irregular points: *ng* read *nang*
and *mga* read *manga* (`spelling-ng-mga`); *ng* is one letter; *nang* vs *ng* is a spelling
contrast with no sound difference (`nang-vs-ng`); glottal stop and stress unwritten; *o/u* and
*e/i* vary in native words; English words inside Taglish keep English spelling and English
pronunciation, which the reading-aloud item must allow. Reading aloud is easy for segments and
hard for stress and glottal stops, which the lexicon must supply.

**What ASR and TTS can do** [V-doc: `docs/languages/tl.md` §4]: caption ASR via YouTube
captions, ElevenLabs Scribe, Google Chirp and Azure `fil-PH`; live learner ASR not yet routed
(no `tl` entry in `speak.routing.recognisers`); TTS via ElevenLabs (Filipino, Taglish-capable
voices) and Azure `fil-PH` neural voices. **No vendor pronunciation scorer:** Azure's
pronunciation assessment does not list fil-PH. The plan is transcript-level checks, forced
alignment with an open CTC model (Omnilingual, Apache-2.0) against a stress- and
glottal-marked lexicon, and reference-audio comparison; the card stays outside level-up (D8).
From a transcript only: wrong stress or glottal stop that yields another lexicon word, dropped
markers or particles, wrong affix or aspect. Not from a transcript: vowel quality, the tap,
aspiration, glottal stops without a minimal pair, intonation. Taglish complicates ASR: English
spans must be tagged before scoring (`launch-languages.md` §2.5 [V-doc via the brief]).

**The pronunciation card must show:** the word in KWF spelling without marks; stress position
and a final-glottal symbol from the lexicon (optional dictionary accent-mark notation as a
toggle); an IPA-style respelling for /ŋ/ and /ʔ/; for *ng* and *mga*, the read-aloud form;
for affixed forms, the root and where stress moved; reference audio from a native recording or
a licensed TTS voice; for English roots inside Tagalog affixes, a note that the English part
keeps English (Philippine English) pronunciation.

---

## §4 Frequency vocabulary plan

**The situation.** No published, lemmatised Tagalog frequency list with a commercial-clear,
non-share-alike licence was found today. FrequencyWords has only a 2016 Tagalog list, and it
is tiny: `content/2016/tl/tl_50k.txt` has 6,033 lines totalling 47,566 tokens
[V computed today]; `content/2018/tl/tl_50k.txt` returned HTTP 404 [V]. Its content is CC BY-SA
4.0 ("MIT License for code. CC-by-sa-4.0 for content." [V, README]). wordfreq lists Tagalog
(`fil`) with three sources (Wikipedia, subtitles, web) [V, README table], but its data are
CC BY-SA 4.0, forms only, and "the data is unlikely to be updated again" [V, README]. The
Leipzig Corpora Collection Tagalog download page served an anti-bot challenge ("not a bot")
today [V], so its holdings and terms were **not verified**. So, as for Cebuano, Okiri builds
its own list from licence-clear text, re-ranked by its own caption counts.

### 4.1 Primary source (licence checked today)

**FineWeb-2, configuration `fil_Latn`** (`HuggingFaceFW/fineweb-2`, Hugging Face), filtered.
- **URL:** https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (card read today from
  `raw/main/README.md`; dataset commit `af9c13333eb981300149d5ca60a8e9d659b276b9`, last
  modified 2025-10-27 per the API [V]). The card's table lists `fil_Latn` with 1,636,238,017
  words in 2,349,050 documents [V].
- **Licence, quoted from the card [V, 9 Dec 2026]:** "The dataset is released under the
  **Open Data Commons Attribution License (ODC-By) v1.0** license. The use of this dataset is
  also subject to CommonCrawl's Terms of Use." The YAML header reads `license: odc-by`.
- **ODC-By 1.0, quoted from https://opendatacommons.org/licenses/by/1-0/ [V, 9 Dec 2026]:**
  "These rights explicitly include commercial use, and do not exclude any field of endeavour."
  §4.3: "Creating and Using a Produced Work does not require the notice in Section 4.2.
  However, if you Publicly Use a Produced Work, You must include a notice associated with the
  Produced Work reasonably calculated to make any Person that uses, views, accesses, interacts
  with, or is otherwise exposed to the Produced Work aware that Content was obtained from the
  Database". Example notice: "Contains information from DATABASE NAME which is made available
  under the ODC Attribution License."
- **Common Crawl Terms of Use, https://commoncrawl.org/terms-of-use [V, 9 Dec 2026]:** "a
  limited, non-assignable, non-transferable, non-sublicensable, non-exclusive, limited license
  to access and use the Service"; "CC strongly recommends that you obtain the advice of legal
  counsel before making any use, including commercial use"; "BY USING THE CRAWLED CONTENT, YOU
  AGREE TO RESPECT THE COPYRIGHTS AND OTHER APPLICABLE RIGHTS OF THIRD PARTIES IN AND TO THE
  MATERIAL CONTAINED THEREIN." Okiri stores counts (facts), not the crawled text, so
  third-party copyright in the pages is not reproduced *(judgement; lawyer question in §5)*.
- **Files:** one test parquet of 31,963,848 bytes and one train parquet of 3,586,228,404
  bytes [V, Hugging Face API tree listing today].

**What the data look like** [V computed today from `data/fil_Latn/test/000_00000.parquet`,
regex tokeniser `[a-zñ]+(-[a-zñ]+)*` on lowercased text, forms not lemmas]:
| Subset | Documents | Word tokens | Word types | Top 1,000 forms cover | Top 3,000 | Top 5,000 | Top 10,000 |
|---|---|---|---|---|---|---|---|
| Whole test split | 20,096 | 12,058,158 | 245,378 | 68.3% | 78.8% | 83.6% | 89.2% |
| After the filters below | 14,710 | 8,152,866 | 209,537 | 66.4% | 77.2% | 82.2% | 88.2% |

Filters [V computed]: (1) **SEO spam**: 164 hosts where six marker words of machine-written
product pages (hair, mask, chest, weight, worm, review, in Tagalog and English) exceed 1% of
tokens, 3,160 documents (16% of the split), mostly `.ru` and `.tk` domains such as `200v.tk`;
before filtering these words reached the top 20 forms; (2) **site-translation subdomains**
(hosts beginning `tl.` or `fil.` other than Wikipedia, e.g. `tl.urbandictionary.com`,
`tl.airbnb.com`), 2,028 documents, likely machine translation [I]; (3) **religious
publishers** (`jw.org`, `biblica.com`, Bible sites), 112 documents, formal/archaic register;
(4) **Tagalog Wikipedia**, 86 documents (CC BY-SA, formal and often deep Tagalog, excluded by
`docs/languages/tl.md` §2.1 [V-doc]). The largest remaining hosts are news and tabloid sites
(`dwiz882am.com`, `rmn.ph`, `remate.ph`, `abante.com.ph`, `news.abs-cbn.com`, `bomboradyo.com`)
[V computed], i.e. written news register.

After filtering, the top forms are *sa, ng, ang, na, mga, at, ay, isang, ito, hindi, para,
kung* [V computed]. Register signals confirm the brief's caution: *ay* has 142,311 tokens
(heavy written inversion, rare in speech per the map [I]); *upang* 25,925 against *para*
49,074; *dahil* 21,867 against *kasi* 6,880; *iyong* 23,456 against chat *yung* 9,060;
*po* 15,067; English *the* 43,509, which the span tagger must remove [V computed]. *ng*
429,939 vs *nang* 18,830 gives the base rate the `nang-vs-ng` grader can use.

**Why this is the primary source even though it is written web text** *(judgement)*: it is
the only large Tagalog corpus whose licence was verified today as allowing commercial use with
attribution only and no share-alike. `docs/languages/tl.md` §2.1 [V-doc] makes Okiri's pool
captions the primary *ranking* source and says FineWeb-2 is "never the ranking source". This
plan reconciles the two: filtered FineWeb-2 gives the **licence-clear base ranks** (lemmas via
§4.3) and the spelling-variant lexicon from day one; Okiri's own caption counts (and radio
transcripts) **re-rank** the list once the pool passes the brief's ~2M running words, with a
blend weight moving towards speech as the pool grows. Spoken-only items the web undercounts
(particles, *po*, contractions, interjections, the three number systems) are hand-pinned
(§4.5). Caption storage needs the transcript terms review already open
(`backend-clip-pool.md`, as cited in `vocabulary-frequency-plan.md` §1.1 [V-doc]). Owner
decision in §5.

**Conflicts recorded by the resolver (9 Dec 2026, review B5)** [V-doc]: (1)
`docs/languages/STANDARD.md` (line 176) allows only CC0-1.0, CC-BY-4.0, CC-BY-SA-4.0,
ODbL-1.0, PDDL-1.0, MIT, Apache-2.0, public-domain and okiri-own as `primary_licence`;
ODC-By-1.0 is not on the list, so this plan fails that gate on migration unless the standard
adds ODC-By-1.0 (attribution only, commercial use allowed, no share-alike, so the addition is
defensible) or the primary is named as `okiri-own` (the caption counts) with filtered
FineWeb-2 as the interim base. (2) The brief `docs/languages/tl.md` §2.1 row 5 says FineWeb-2
is "Never the ranking source". (3) The map's "Vocabulary targets per level" still describes a
speech-built list checked against FineWeb-2; it now carries a pointer to this section and the
open decision. **Until the owner decides, the map and brief stand**, and filtered FineWeb-2 is
used only as a proposed interim base.

### 4.2 Fallback and companions

- **FLEURS `fil_ph`** (`google/fleurs`): card YAML `license: cc-by-4.0` and "All datasets are
  licensed under the [Creative Commons license (CC-BY)]" [V, card read today,
  https://huggingface.co/datasets/google/fleurs]. About 1,700 unique sentence ids, 3,266
  utterances, ~14.5 h [V-doc: `docs/languages/tl.md` §2.1]. Read speech of translated
  sentences: a comparison set and ASR test set, too small to rank beyond the top ~1,000.
  FLEURS transcripts are read translations of FLoRes sentences, and FLoRes-101/200 is CC BY-SA
  4.0 to the resolver's knowledge [I, not checked today]. Until the FLoRes licence is read at
  the source, FLEURS counts stay server-side and never enter a shipped file (review B6).
- **Okiri pool captions and radio transcripts:** the re-ranking sources (brief §2.1 rows 1
  and 3).
- **If FineWeb-2 became unusable:** FLEURS + pool captions only, with the top 1,000 frozen from
  them and the rest ordered by the hand lists (markers, pronouns, particles, kin titles, the
  three number systems) *(judgement)*.
- **Checks only, never ranks or shipped:** FrequencyWords 2016 `tl` (CC BY-SA 4.0 [V];
  47,566 tokens [V computed]); wordfreq `fil` (CC BY-SA 4.0 [V]); OpenSubtitles en–tl via
  OPUS (rights unclear, much of it translated [V-doc: brief]); Tagalog Wikipedia (CC BY-SA).
- **Not verified, possible second base:** Leipzig Corpora Collection Tagalog (news/web). The
  UD Tagalog-NewsCrawl treebank says its text was "extracted from the Leipzig Tagalog Corpus"
  [V, dataset card], so the corpus exists; its licence must be read from a normal browser (§5).

### 4.3 Lemmatiser and segmenter

- **calamanCy `tl_calamancy_md` 0.2.0** (Lester James V. Miranda): spaCy pipeline with a
  `trainable_lemmatizer`, tagger, morphologizer, parser and NER; model card `license: mit`
  and "| **License** | `MIT` |"; the repository LICENSE is "The MIT License (MIT)" [V, read
  today: https://huggingface.co/ljvmiranda921/tl_calamancy_md and
  https://github.com/ljvmiranda921/calamanCy]. Trained on UD Tagalog-NewsCrawl (12,495 train
  sentences, 286,891 tokens [V, dataset card]) and TLUnified-NER, whose Hugging Face card says
  `license: gpl-3.0` [V]. The UD-NewsCrawl card shows no licence field [V computed: no
  `license` key in the card]. **Use:** server-side only, to propose lemmas and POS for
  ranking; nothing of the model or its training data ships, so GPL and unknown terms do not
  reach the app *(judgement; lawyer question in §5)*.
- **Okiri's own affix analyser** (brief §2.2 [V-doc]): rule-based stripping of *mag-, nag-,
  ma-, na-, maka-, naka-, makapag-, pag-, pang-/pam-/pan-, ipa-, ipag-, ika-*, infixes *-um-,
  -in-*, suffixes *-in, -an, -hin, -han*, CV reduplication; undoes nasal assimilation; variant
  table (o/u, e/i, d/r, apostrophe forms). It arbitrates calamanCy's lemmas on affixed verbs
  (the root + affix-pattern unit the map counts). **Licence:** Okiri's own code; its rules are
  not derived from a licensed database.
- **Lexicon for validation:** kaikki.org's machine-readable Tagalog extract of English
  Wiktionary, "All word forms (34331 distinct words)", extracted 2026-10-30 from the
  enwiktionary dump of 2026-10-01 [V, https://kaikki.org/dictionary/Tagalog/index.html]. The
  page states no licence; Wiktionary text is CC BY-SA (and GFDL) [I]. Server-side validation
  only; never ship a lemma map copied from it unless as its own CC BY-SA file (§4.6).
- **Test set:** UD Tagalog-TRG, "License: CC BY-SA 4.0", 55 sentences from Schachter & Otanes
  (1972) and De Vos (2010) [V, README at
  https://github.com/UniversalDependencies/UD_Tagalog-TRG]. Used only to test the analyser,
  never shipped, never quoted in content. (UD Tagalog-Ugnayan's README returned HTTP 429
  today, not read.)
- **Segmenter:** lowercase; keep hyphen-internal words as one token (*mag-aral*-type
  glottal hyphens, full reduplications); split clitic *'y* and contractions (*'yung* →
  *iyong*/*yung* class, *'di* → *hindi*); split Taglish affix + English root at the hyphen
  and route the English root to English span counts, the affix pattern to grammar counts;
  English-span tagger before counting (brief §2.2 [V-doc]).

### 4.4 Normalisation

- **Chat and contraction spellings:** *'yung/yung* → *iyong* (demonstrative-linker sense;
  keep the possessive *iyong* separate by context), *'di* → *hindi*, *'to* → *ito*, *'yan* →
  *iyan*, *'yun* → *iyon*, *'wag* → *huwag*, *meron* → *mayroon*, *kase* → *kasi*, *kesa* →
  *kaysa*, *pano* → *paano*; variant counts kept for the grader's acceptance list.
- **d/r:** *rin* → *din*, *raw* → *daw*, *rito* → *dito*, *roon* → *doon* (one lemma each).
- **o/u and e/i** in native roots: map to the dictionary spelling via the lexicon; keep
  loans as spelled.
- **ng/nang:** count the surface forms separately (they are different words); report the
  misspelling rate (*ng* used for *nang*) for the grader.
- **Accent marks:** strip; stress and glottal stop come from the lexicon.
- **Older spelling** (*manga*, *c/qu*): map to modern forms only for the reading shelf; such
  text is excluded from ranking.
- **Counting unit:** root + affix pattern (map "Vocabulary targets"), not surface form.
- **Excluded from Tagalog ranks:** English spans (counted separately for the Taglish
  acceptance list), proper names, digits, URLs, Spanish-only spans.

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

Hand-pinned at A1 whatever the corpus says: markers (*ang, ng, sa, si, ni, kay, mga*), the
three pronoun sets, the linker, demonstratives, *may/mayroon/wala*, *hindi/huwag*, *po/opo*,
the particles of `basic-particles`, kin titles, the three number systems; pinned at A2: the
interjections of `interjections-tl` and the tags of `tag-questions-diba` (all under-counted in
written web text [V computed: *opo* has 333 tokens in 10,387,387 after removing Wikipedia,
subdomain and religious documents, before the spam filter]). Form coverage on
filtered web text is ~66% at 1,000 forms and ~82% at 5,000 [V computed]; root-level coverage
will be higher; the speech-side curve must be measured on captions.

**Held at their map level whatever their web rank** (resolver, review B7) *(judgement)*:
written-register items that filtered FineWeb-2 over-ranks are kept out of the A1–A2 bands
until caption re-ranking starts (~2M caption words): the `formal-connectors` set (*upang*,
*sapagkat*, *subalit*, *ngunit*, *bagaman* …), *ay* as a production target (`ay-inversion` is
recognition at A2), formal reduplication types (`nakaka-adjectives`, `formal-register`) as
production targets, and `deep-tagalog-lexicon` items. Alternatively the FineWeb weight is
capped for ranks 1–2,000 until the caption threshold is met.

### 4.6 Share-alike consequence (`vocabulary-frequency-plan.md` §1.2 reasoning [V-doc])

- **FineWeb-2 (ODC-By 1.0) and FLEURS (CC BY 4.0): no share-alike.** A server-only rank table
  is a Produced Work used internally; nothing must be released. But frequency-ordered word
  lists and per-clip bands shown to learners arguably Publicly Use a Produced Work (ODC-By
  §4.3), so **About → Credits carries the notice in every case**, whether or not a table
  ships: "Contains information from FineWeb-2, which is made available under the ODC
  Attribution License", linked to the dataset card and to
  https://opendatacommons.org/licenses/by/1-0/ (review B6). If a derived rank table ships
  in the app, it is a Derivative Database being conveyed: ship it under ODC-By with the licence
  URI, keep the FineWeb-2 notice, and add an About → Credits notice of the §4.3 kind,
  "Contains information from FineWeb-2 which is made available under the ODC Attribution
  License", plus CC BY attribution to FLEURS (Conneau et al.) if FLEURS counts are blended in.
- **calamanCy (MIT):** keep the MIT notice if any calamanCy code or model ships; it does not
  (server-side only).
- **Wiktionary/kaikki (CC BY-SA [I]), UD Tagalog-TRG (CC BY-SA 4.0 [V]), FrequencyWords and
  wordfreq (CC BY-SA 4.0 [V]):** share-alike attaches only to a shipped file derived from
  them. Rule: keep them server-side for checks and testing; if a Wiktionary-derived lemma map
  must ship, ship it as its own CC BY-SA 4.0 file, published DRM-free at a public URL, separate
  from the ODC-By rank table and from Okiri's glosses (same pattern as the French plan).
- **TLUnified-NER (GPL-3.0 [V]):** never ships; it reaches Okiri only through calamanCy's
  training, which stays server-side.
- **Okiri's glosses, lessons and code** are not derived from any of these and need no release.

---

## §5 Open questions and owner decisions

1. **Owner decision: primary frequency source.** This plan makes filtered FineWeb-2 `fil_Latn`
   the licence-clear base and pool captions plus radio the re-rankers, against the brief's
   "never the ranking source" for FineWeb-2 and against `docs/languages/STANDARD.md`'s list of
   allowed primary licences, which lacks ODC-By-1.0 (§4.1, conflicts). Either add ODC-By-1.0
   to STANDARD.md (session 7 or the owner) or name `okiri-own` captions as primary with
   FineWeb-2 as interim base. Accept, or keep FineWeb-2 out of ranks and wait
   for ≥2M words of captions (which also waits on the transcript-storage terms review).
2. **Lawyer:** does Common Crawl's "respect the copyrights … of third parties" clause bear on
   word counts derived from crawled pages (expected: no, counts are facts)? Is a shipped
   10,000-row ODC-By rank table plus an in-app notice enough? Does a server-side MIT model
   trained partly on GPL-3.0 data (calamanCy / TLUnified-NER) raise any obligation when
   nothing is distributed (expected: no)?
3. **Leipzig Corpora Collection:** re-try the Tagalog download page from a normal browser; if
   its Tagalog news corpus is CC BY 4.0 it is a second licence-clear base, and the source of
   UD-NewsCrawl's text.
4. **Spam and machine translation:** today's filter is a word-list heuristic; confirm that the
   `tl.*` / `fil.*` subdomain sites are machine translations (only inferred [I]) and replace
   both rules with a classifier before ranking the 3.6 GB train file.
5. **New concepts' forms are [I]:** `negative-indefinites-tl` (the formal *sinuman/anuman*
   forms and *kailanman* placement), `epistemic-baka-siguro` (the strength order),
   `reduplication-tl` (which patterns are productive), `spatial-nouns-motion-tl` (*galing* vs
   *mula* register), `hyphen-and-loan-spelling` (the hyphen rules, not read at KWF today) need
   the AI reviewers' checks against Schachter & Otanes 1972 and the KWF manual; no native
   check exists.
6. **Map example column (resolved 9 Dec 2026):** the resolver ruled that a fixed formula or
   frame of up to three words with no clause built by the writer (*sa loob ng*, *para sa*,
   *puwede po ba*, *para po*, *bayad po*, *mano po*, *utang na loob*, *bahala na*, *sa tingin
   ko*) is a label, a citation form of a fixed expression; anything with a verb and its own
   arguments, or with sentence punctuation, is invented text and was replaced by a label
   (`docs/curriculum/reviews/tl.md`, disagreement log).
7. **`docs/curriculum/README.md`** still shows tl at 202 concepts (55/43/39/27/22/16); it is
   not in this session's file set, so the index owner should update it to 217
   (55/53/43/28/22/16).
8. **`interjections-tl` category:** filed as vocabulary (it counts for level-up); if the
   owner prefers phrasing, it is a category change only, no rename.
9. **Carried from the map:** judgement calls 1–11 (placements, the Taglish acceptance list,
   recognition-only list and the FE-21 exemption for `instrumental-ipang`,
   `deep-affixation-recognition`, `regional-tagalog-recognition`, `archaic-literary-forms`,
   heritage placement, naming, KWF date, pronunciation scoring route).
10. **Recognition-only flag in data (review B3):** the tl bundle needs a per-row
    recognition-only flag that FE-21 can act on; the words "recognition only" in a
    description are not read by `ConceptTaxonomy` (whose `recognitionOnlyIds` holds two French
    ids). Four grammar ids need it: `instrumental-ipang`, `deep-affixation-recognition`,
    `regional-tagalog-recognition`, `archaic-literary-forms`.
11. **FLoRes licence:** read it at the source before FLEURS counts enter any shipped file
    (§4.2).
12. **Unverified forms after review:** the inner order of the rarer clitic particles
    (`enclitic-order`), the *ni-* allomorph of *-in-*, the *nang* function list, the
    *magsi-* literary set and the stative *naka-* range are [I]; reading S&O72 ch. 5–6 would
    settle most of them.

---

## §6 Sources

**Read or fetched today (9 December 2026) [V]:**
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (README at
  `raw/main/README.md`), API metadata at https://huggingface.co/api/datasets/HuggingFaceFW/fineweb-2
  and the `fil_Latn` tree listings; test parquet downloaded and counted.
- Open Data Commons Attribution License v1.0: https://opendatacommons.org/licenses/by/1-0/
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs (README).
- FrequencyWords README and LICENSE: https://github.com/hermitdave/FrequencyWords (raw files);
  `content/2016/tl/tl_50k.txt` downloaded and counted; `content/2018/tl/tl_50k.txt` → 404.
- wordfreq README: https://github.com/rspeer/wordfreq (raw README).
- calamanCy: model card https://huggingface.co/ljvmiranda921/tl_calamancy_md and repository
  LICENSE https://github.com/ljvmiranda921/calamanCy.
- UD Tagalog-NewsCrawl dataset card: https://huggingface.co/datasets/UD-Filipino/UD_Tagalog-NewsCrawl
  (redirected to `filbench/UD_Tagalog-NewsCrawl`).
- TLUnified-NER dataset card: https://huggingface.co/datasets/ljvmiranda921/tlunified-ner
- UD Tagalog-TRG README: https://github.com/UniversalDependencies/UD_Tagalog-TRG
  (UD Tagalog-Ugnayan README → HTTP 429, not read).
- kaikki.org Tagalog index: https://kaikki.org/dictionary/Tagalog/index.html
- Leipzig Corpora Collection, https://wortschatz.uni-leipzig.de/en/download/Tagalog → anti-bot
  page only (not verified).

**Okiri documents [V-doc]:** `docs/curriculum/tl.md` (the map, including its KWF readings of
8 December 2026 via Wikipedia); `docs/curriculum/can-do.md`; `docs/curriculum/README.md`;
`docs/curriculum/notes/README.md`; `docs/languages/tl.md` (§1 orthography, §2 frequency plan,
§4 speech routing, §6 sensitivity); `docs/content-sources/by-language/asian.md` §9;
`docs/vocabulary-frequency-plan.md` §1; `docs/curriculum/notes/ceb.md` (format and the shared
Philippine-language frequency approach).

**Reference works, not opened today [I]:** Schachter & Otanes, *Tagalog Reference Grammar*
(1972); Kroeger, *Phrase Structure and Grammatical Relations in Tagalog* (1993); Himmelmann,
"Tagalog" (2005); Ramos, *Tagalog Structures* (1971); Rubino, *Tagalog-English
Dictionary*; Bautista (2004) on Taglish; Thompson (2003); De Vos, *Essential Tagalog Grammar*
(2010); KWF, *Ortograpiyang Pambansa* and *Manwal sa Masinop na Pagsulat* (2013/2014).
