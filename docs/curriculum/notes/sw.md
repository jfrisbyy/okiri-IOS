# Swahili (sw): teaching notes, completeness check and frequency plan

**Status:** author draft for session 8 (languages B) of the 24-hour push, 9 December 2026.
AI-written; no native-speaker review is assumed or promised. Two independent AI reviewer
passes and the resolution are in `docs/curriculum/reviews/sw.md` (written 9 December 2026).
**Resolved after review (9 Dec 2026):** the accepted fixes of reviewers A and B are applied
here and in the map; every §2 block now ends with an **Evidence** line written to the
two-day, two-path mastery rule (see the note at the top of §2).

**Variety taught** (from the map, `docs/curriculum/sw.md` header): standard Swahili
(*Kiswahili sanifu*, Tanzanian-based, TUKI and BAKITA norms); Kenyan usage accepted in grading
and labelled; Sheng, urban slang, code-switching and dialects for recognition.

**What was verified today (9 December 2026).**
- The map passes `validate.py` after this session's nine additions: 220 concepts, 202 counted
  for level-up [V computed, `docs/curriculum/validate.py docs/curriculum/sw.md`].
- FineWeb-2 dataset card and its licence line, the ODC-By 1.0 licence text, and Common
  Crawl's Terms of Use were opened and read (§4, §6) [V].
- One FineWeb-2 `swh_Latn` shard (the `test` split, 12,669 documents, 5.11M tokens) was
  downloaded and counted for word-form coverage, apostrophe variants and domains (§4.4)
  [V computed].
- The Leipzig Corpora Collection download page is behind an anti-bot challenge; one
  Swahili tarball (`swa_newscrawl_2011_10K`) downloads but carries no licence file (§4.2) [V].
- The FLEURS dataset card states CC BY 4.0 [V]. Common Voice has moved to Mozilla Data
  Collective (the Hugging Face card now says so) [V]; its CC0 status is [V-doc
  `launch-languages.md` §4.1].
- FrequencyWords has no Swahili list (`content/2018/sw/sw_50k.txt` returns 404) [V].

**Evidence tags.** [V] opened today at a source in §6; [V computed] computed today from a
named file; [V-doc] from an Okiri document (named); [I] my knowledge, unchecked; *(judgement)*
a placement or policy choice. **Every grammar, usage and error claim in §2 and §3 is [I]
unless tagged otherwise**: no reference grammar was read at inventory level for this file
(as for the map, `docs/curriculum/README.md`, "How far the sources were checked").

**No invented Swahili sentences.** Forms below are morphemes, affixes, particles, function
words and single citation forms, used as labels (`can-do.md` §3).

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks the nine concepts added
to the map today.

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | be, there is, location | `copula-ni-si`, `kuwa-na-to-have`, `locative-copula-po-ko-mo`, `kuwa-in-other-tenses`, `ndi-emphatic-copula` | Copula ni/si is tenseless; kuwa outside the present |
| G2 | Nominal marking | `noun-class-m-wa`, `noun-class-pairs`, `noun-class-u-abstract`, `noun-class-15-infinitive`, `locative-classes-16-18`, `animate-noun-concord`, `adjective-concord`, added: `nasal-concord-class-9-10`; also `concord-with-conjoined-nouns` (existing) | No articles, no case, no gender; definiteness via object marking and demonstratives (`object-markers`, `demonstrative-concord`) |
| G3 | Pronouns, pro-drop | `independent-pronouns`, `possessive-concord`, `demonstrative-concord`, `reflexive-ji`, `subject-prefixes-and-concord`, `possessive-contractions` | Pro-drop via the subject prefix |
| G4 | Verb agreement | `subject-prefixes-and-concord`, `verb-slot-template`, `object-markers` | Subject and object agreement by person and class |
| G5 | Present | `present-na`, `habitual-hu`, `a-tense-and-literary-tam` | |
| G6 | Past / perfective | `past-li`, `perfect-me`, `narrative-ka`, `negative-past-and-perfect` | |
| G7 | Future | `future-ta`, `infixed-relatives` (relative -taka-) | |
| G8 | Aspect | `perfect-me`, `habitual-hu`, `compound-tenses-kuwa`, `conditional-ki` (simultaneous), `negative-past-and-perfect` (-ja-, -sha-), `fine-tam-choice` | |
| G9 | Negation | `negative-present-and-future`, `negative-past-and-perfect`, `negative-subjunctive`, `copula-ni-si`, added: `negative-indefinites-and-wala` | Negative indefinites and wala were missing |
| G10 | Questions | `questions-and-question-words`, `question-intonation`, added: `yes-no-answers-and-tags` | Tags and the polarity of yes/no answers were missing |
| G11 | Imperatives, hortatives | `imperative-swahili`, `subjunctive`, `negative-subjunctive`, `itive-ka-subjunctive` | let's = subjunctive |
| G12 | Modality | added: `ability-permission-possibility`, `obligation-and-necessity`, `likes-and-dislikes` (wanting), `conditional-nge` (tentative) | Ability, permission and possibility were only implicit |
| G13 | Comparison | `comparatives-kuliko` | |
| G14 | Quantity | `numbers-time`, `adjective-concord` (agreeing numerals), `quantifier-concord`, `large-numbers-and-fractions`, `connective-a` (ordinals) | No classifiers; measure nouns are vocabulary (`shopping-money-vocab`) |
| G15 | Space, motion | `locative-ni-suffix`, `locative-copula-po-ko-mo`, `locative-classes-16-18`, `kwa-preposition`, `directions-vocab`, `applicative-extension` (directional uses) | |
| G16 | Time | `swahili-time`, `days-months-seasons`, `time-clauses`, `relatives-of-time-place-manner`, `adverbs-and-ki-vi-manner`, `quantifier-concord` (frequency), `kwa-preposition` (duration, since) | Frequency (mara + numeral, mara ngapi, kila + time noun) and duration and since (kwa, kwa muda wa, tangu) were claimed but missing; added to those two rows in review |
| G17 | Coordination | `na-and-with`, `everyday-connectors` | Disjunction au/ama added to `everyday-connectors` in review |
| G18 | Adverbial clauses | `ili-purpose`, `time-clauses`, `cause-and-consequence`, `concessive-japo`, `conditional-ki` | |
| G19 | Relatives | `relative-amba`, `infixed-relatives`, `relatives-of-time-place-manner`, `general-relative`, `stylistic-relative-choice` | |
| G20 | Complements, reported speech | `reported-speech-kwamba`, `subjunctive-complement-clauses` | Indirect questions with kama inside `reported-speech-kwamba` |
| G21 | Conditionals | `conditional-ki`, `conditional-nge`, `conditional-ngali`, `negative-conditional-sipo`, `mixed-hypotheticals` | |
| G22 | Voice, valency | `applicative-extension`, `passive-extension`, `causative-extension`, `stative-extension`, `reciprocal-extension`, `reversive-extension`, `positional-and-contactive-extensions`, `extension-stacking`, `impersonal-passive-formal` | The Bantu extension system is the centre of B1–B2 |
| G23 | Mood | `subjunctive`, `negative-subjunctive`, `subjunctive-complement-clauses` | No grammatical evidential; hearsay eti in `discourse-particles` |
| G24 | Non-finite forms | `infinitive-ku`, `noun-class-15-infinitive`, `conditional-ki` (participle-like -ki-) | No serial verbs; go-and-do in `itive-ka-subjunctive` |
| G25 | Information structure | `focus-and-topic-fronting`, `ndi-emphatic-copula`, `emphasis-and-contrast`, `focus-intonation` | |
| G26 | Word formation | `word-building`, `reduplication`, `nominalisation-academic`, `english-loan-adaptation`, added: `diminutive-augmentative-class-shift` | Class shift for size and attitude was missing |
| G27 | Discourse particles | added: `discourse-particles`, `spoken-fillers` | |
| G28 | Cohesion, reference | `concord-tracking-in-long-text`, `written-cohesion`, `demonstrative-concord` (anaphoric -o) | |
| G29 | Honorific morphology | N/A as morphology: Swahili has no honorific verb forms or polite pronoun. Respect is lexical and pragmatic: `kinship-titles-as-address`, `respect-greeting-for-elders`, `polite-requests` (respect plural noted there) | |
| G30 | Literary, archaic | `classical-and-poetic-morphology`, `a-tense-and-literary-tam`, `general-relative`, `dialect-morphology-recognition` | Arabic-script (Ajami) Swahili manuscripts: mentioned in `classical-and-poetic-morphology`, no concept *(judgement)* |

### Pronunciation (P)

| # | Area | Covered by |
|---|---|---|
| P1 | Segments, hard contrasts | `five-vowels`, `prenasalised-consonants`, `syllabic-m-n`, `loan-consonants-dh-th-gh-kh`, `r-l-distinction`, added: `palatal-and-velar-nasals` |
| P2 | Stress, length, tone | `penultimate-stress`, `enclitic-stress-shift`; no lexical tone, no vowel length contrast (§3) |
| P3 | Connected speech | `vowel-sequences-and-glides`, `connected-speech`, `fast-colloquial-speech` |
| P4 | Intonation | `question-intonation`, `focus-intonation`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound, reading aloud | `alphabet-and-spelling-aloud`, added: `word-division-and-spelling` |
| P6 | Regional accents | `kenyan-pronunciation-features`, `regional-accents` |

### Vocabulary (V)

| # | Area | Covered by |
|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All present; `clothing-vocab` moved to A2 with a note in the map |
| V2 | Cumulative lemma targets | Map §3: ~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+; rank bands in §4.6 below |
| V3 | Word formation, collocation | `word-building`, `english-loan-adaptation`, `standard-coinages-vs-loans`, `verb-noun-collocations`, `diminutive-augmentative-class-shift` |
| V4 | Culture-bound vocabulary | `swahili-time`, `family-vocab`, `kinship-titles-as-address`, `food-drink-vocab`, `religious-and-coastal-formulas`, `proverbs-and-references`, `sympathy-and-occasion-formulas` |

### Register (R)

| # | Area | Covered by |
|---|---|---|
| R1 | Address, politeness | `greetings-politeness`, `respect-greeting-for-elders`, `kinship-titles-as-address`, `polite-requests` |
| R2 | Spoken vs written, online | `informal-messages`, `formal-register`, `headline-and-nominal-style`, `professional-writing-register`, `online-tone-and-register` |
| R3 | Varieties, code-switching | `kenyan-tanzanian-variety-awareness`, `kenyan-tanzanian-lexical-differences`, `sheng-awareness`, `code-switching-awareness`, `social-meaning-of-variation`, `dialect-morphology-recognition` |
| R4 | Strong language, taboo | added: `everyday-euphemisms-and-taboo` (B1), `strong-language-awareness` (C1) |

### Script and orthography (S)

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | `alphabet-and-spelling-aloud`, added: `word-division-and-spelling`. Latin script, near-phonemic, no diacritics; no script track needed |
| S2 | Typing and input | `word-division-and-spelling` (the ng' apostrophe; any Latin keyboard works). The grader must normalise U+0027, U+2019 and U+02BC in ng' (all three occur, §4.4) |
| S3 | Reading aids and fading | N/A for script aids: no tone or stress marks exist to add or fade. The Swahili-specific aid is morpheme segmentation of the verb (slot colouring), introduced in `verb-slot-template` and faded by B1 *(judgement)* |

### Language-specific concepts beyond the checklist

Noun classes and concord (`noun-class-m-wa`, `noun-class-pairs`, `noun-class-u-abstract`,
`noun-class-15-infinitive`, `locative-classes-16-18`, `animate-noun-concord`,
`nasal-concord-class-9-10`, `concord-with-conjoined-nouns`, `concord-tracking-in-long-text`);
the verb template and its slots (`verb-slot-template`, `object-markers`, `reflexive-ji`);
the verb extensions (eight concepts: applicative, passive, causative, stative, reciprocal,
reversive, positional/contactive and stacking; G22 also lists `impersonal-passive-formal`); the connective (`connective-a`); the three
locative copulas (`locative-copula-po-ko-mo`); Swahili time (`swahili-time`); the respect
greeting (`respect-greeting-for-elders`); the Arabic and English loan layers
(`arabic-loanwords`, `english-loan-adaptation`, `loan-consonants-dh-th-gh-kh`,
`standard-coinages-vs-loans`); Sheng (`sheng-awareness`); ideophones (`ideophones`); verse
(`classical-and-poetic-morphology`, `genre-conventions`). **Not applicable to Swahili:**
lexical tone, classifiers, grammatical evidentials, honorific morphology, serial verbs,
case, grammatical gender.

**Recognition-only concepts** (map rows end "recognition only", which sets
`productive = false`; added in review, finding B1):
- grammar, needing the FE-21 exemption from the one-productive-use rule:
  `general-relative` (B2; produced at C1 in `stylistic-relative-choice`),
  `positional-and-contactive-extensions`, `classical-and-poetic-morphology`,
  `dialect-morphology-recognition`;
- register and vocabulary: `kenyan-tanzanian-variety-awareness`, `informal-messages`,
  `sheng-awareness`, `kenyan-tanzanian-lexical-differences`, `code-switching-awareness`,
  `urban-slang`, `strong-language-awareness`;
- pronunciation (outside level-up, D8): `question-intonation` (until its contour is
  verified), `kenyan-pronunciation-features`, `regional-accents`.
`discourse-particles` and `possessive-contractions` stay productive *(judgement)*: tu, hata,
basi and the common fused kin forms are produced by learners; only eti and kumbe are
recognition-first inside the block.

**Concept count:** 220 ids in the map; 220 blocks in §2 [V computed, checked by script after
writing and again after the review fixes].

---

## §2 Grammar and usage notes, per concept

**Mastery evidence (added in review, finding B3).** Okiri's rule: correct answers on two
different days, recognition and recall, and for grammar one productive use, with **both**
the lesson path and the feed path able to prove it (`docs/curriculum-map.md` §8, D6). Each
block ends with an **Evidence** line in one of these shapes; the "Teach and test" text before
it lists practice tasks, and long writing or speaking tasks there are lesson-only extra
practice, never the gate:
- **G** (grammar): day 1 recognition (lesson item or feed micro lesson); a later day, recall
  (typed gap or feed recall quick check); one productive use (typed answer, Say-it line, or
  Talk/Text scene whose correct-use check matches the named form).
- **V** (vocabulary): the words only: meaning recognition on day 1, recall of the word (with
  its class pair for nouns) on a later day, on either path; sentence building belongs to the
  phrasing concepts.
- **P** (pronunciation): listening discrimination on two days (lesson item or micro lesson);
  production through Say-it is practice feedback until phoneme or prosody scoring exists
  (`pronunciation-scoring-design.md` §5); pronunciation is outside level-up (D8).
- **F** (phrasing and productive register): situation-to-frame choice on day 1, recall of the
  frame on a later day, and one Say-it line or Talk/Text scene whose correct-use check
  matches the named frame or register choice.
- **R** (recognition only): identification on day 1 and meaning or label recall on a later
  day, on either path; never Say-it or scene production.

### A1

#### `noun-class-m-wa` · A1 · grammar
- **Form:** class 1 m- (mw- before a vowel), class 2 wa-; subject prefixes a- / wa-; object -m- / -wa-.
- **Meaning and use:** nouns for people; the first class because self, family and jobs need it. Some kin and loan nouns for people sit in 9/10 and still take class 1/2 verb agreement (A2 `animate-noun-concord`).
- **Typical errors:** all natives: writing the singular m- as mu- everywhere, or using wa- on adjectives for non-human plurals; fr, es, pt-BR: looking for gender.
- **Teach and test:** chunks with one noun and its verb first, then the pattern; sort-by-prefix, plural recall, gap fill on the verb prefix. Mastery: correct sg/pl and verb agreement on unseen class 1/2 nouns.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `noun-class-pairs` · A1 · grammar
- **Form:** 3/4 m-/mi-; 5/6 ji- or zero/ma-; 7/8 ki-/vi- (ch-/vy- before vowels); 9/10 N- or zero, plural identical; 11 u- with plural in 10.
- **Meaning and use:** every noun is stored with its class; semantic tendencies (trees and body parts in 3/4, things and languages in 7/8, animals and loans in 9/10) are aids only.
- **Typical errors:** guessing the class from meaning; zh-Hans: treating the prefix like a classifier word that can be dropped; en: pluralising with -s logic on loans.
- **Teach and test:** introduce two pairs at a time with high-frequency nouns; sort tasks, sg/pl recall, "which class" from an unseen noun with a regular prefix. Mastery: 80%+ correct class on taught nouns, plurals produced without hint.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `subject-prefixes-and-concord` · A1 · grammar
- **Form:** persons ni-, u-, a-, tu-, m-, wa-; one subject prefix per class (e.g. 3 u-, 4 i-, 5 li-, 6 ya-, 7 ki-, 8 vi-, 9 i-, 10 zi-).
- **Meaning and use:** the verb always carries its subject; free pronouns are optional.
- **Typical errors:** en, fr, pt-BR: adding a free pronoun every time; all: using a- for any third-person subject regardless of class.
- **Teach and test:** persons first with one tense, then classes with known nouns; transformation (change the subject), listening identification of who did it. Mastery: subject prefix right for persons and the five A1 classes in free writing.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `independent-pronouns` · A1 · grammar
- **Form:** mimi, wewe, yeye, sisi, ninyi (Kenyan nyinyi accepted), wao; short forms after na.
- **Meaning and use:** emphasis, contrast, one-word answers, after na; one third-person singular for he and she.
- **Typical errors:** es, pt-BR, fr, en: overuse as obligatory subjects; all: expecting gender in yeye.
- **Teach and test:** contrastive pairs (me versus you) in dialogue; recognition then short answers. Mastery: pronouns used only where emphatic or after na in a short exchange.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `verb-slot-template` · A1 · grammar
- **Form:** subject prefix + tense/aspect + (object) + root + (extensions) + final vowel; one written word.
- **Meaning and use:** the frame for reading and building every verb; each slot is its own concept.
- **Typical errors:** zh-Hans, en: writing slots as separate words; hi: expecting suffixes for tense; all: dropping the tense slot.
- **Teach and test:** colour-coded slot breakdowns as a reading aid, faded by B1 (S3); segmentation tasks (tap the tense marker). Mastery: segments unseen verbs of known roots correctly; slot colouring off by B1.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `infinitive-ku` · A1 · grammar
- **Form:** ku- + root + -a; kw- before some vowel-initial roots; monosyllabic roots (-la, -nywa, -ja, -pa, -fa) keep ku- after -na-, -li-, -ta-, -me-.
- **Meaning and use:** dictionary form; after wanting, liking and ability verbs.
- **Typical errors:** all: dropping ku- from monosyllabic verbs after a tense marker; reading the dictionary entry as the root.
- **Teach and test:** the five monosyllabic verbs as a set; recall of infinitive from a conjugated form. Mastery: correct ku-retention in all A1 tenses.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `present-na` · A1 · grammar
- **Form:** -na- in the tense slot; final -a.
- **Meaning and use:** progressive and ordinary present; habitual is A2 `habitual-hu`.
- **Typical errors:** confusing the tense marker -na- with na (and, with); zh-Hans: omitting it.
- **Teach and test:** first tense taught; production in self-description; listening for -na- versus -li- versus -ta-. Mastery: correct present forms in all persons.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `past-li` · A1 · grammar
- **Form:** -li- in the tense slot; negative with -ku- (A2).
- **Meaning and use:** completed past; what you did yesterday, posts.
- **Typical errors:** en, fr: using -me- for every past (A2 contrast); zh-Hans: leaving tense unmarked with a time word.
- **Teach and test:** contrast with -na- by time words; short past narratives with one verb per clause. Practice: a five-line post about yesterday (lesson only).
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `future-ta` · A1 · grammar
- **Form:** -ta- in the tense slot; negative keeps -ta- with negative prefixes.
- **Meaning and use:** plans, promises, predictions.
- **Typical errors:** confusing -ta- with -taka- (relative future, B1) or -taka (want).
- **Teach and test:** three-tense listening discrimination; plans for tomorrow. Mastery: correct future positive and negative forms.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `negative-present-and-future` · A1 · grammar
- **Form:** si-, hu-, ha-, hatu-, ham-, hawa-; class negatives ha- + class prefix; negative present: drop -na-, final -a → -i; negative future: neg prefix + -ta-; verbs not ending in -a (the -rudi, -jibu, -samehe types, mostly Arabic-origin) keep their final vowel: no -a → -i change.
- **Meaning and use:** basic negation in present and future.
- **Typical errors:** keeping -na- in the negative present; leaving final -a; pt-BR, en: final -i/-e reduction makes the change inaudible.
- **Teach and test:** positive/negative transformation drills; minimal listening pairs on the final vowel. Mastery: 90% correct negative present forms in transformation.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `copula-ni-si` · A1 · grammar
- **Form:** ni (is/are), si (is/are not), invariable for person and class.
- **Meaning and use:** identity, job, nationality, description; often dropped before adjectives in casual speech (extent to verify, map §6.5).
- **Typical errors:** en, fr, es: conjugating it; confusing copula ni with subject prefix ni-; es, pt-BR: using it for location (that is -ko, -po, -mo).
- **Teach and test:** contrast with locative copula (identity versus location, an ser/estar-like split for es, pt-BR). Mastery: ni/si versus -ko chosen correctly in introductions.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `kuwa-na-to-have` · A1 · grammar
- **Form:** subject prefix + -na; negatives with neg prefixes (e.g. sina, hana); existential ku-/pa-/m- + -na and their negatives.
- **Meaning and use:** have, there is/are; the existential classes chosen by general/definite/inside place.
- **Typical errors:** all: using a separate verb for have; confusing existential ku- with the infinitive prefix.
- **Teach and test:** family and possessions; there is/are in a room. Mastery: correct positive and negative have in all persons.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `na-and-with` · A1 · grammar
- **Form:** na; fused forms with pronouns (nami, nawe, naye, nasi, nanyi, nao).
- **Meaning and use:** and between nouns, with, by (agent of passive later); clause joining with na is weak in careful style.
- **Typical errors:** en, fr, es: joining every clause with na; not fusing with pronouns.
- **Teach and test:** noun-phrase joining first; fused forms as chunks. Mastery: na + pronoun fused forms recognised and produced in short answers.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `adjective-concord` · A1 · grammar
- **Form:** class prefix + stem after the noun; vowel-stem changes (e.g. before -ema, -ingi); agreeing numerals 1–5 and 8; invariable 6, 7, 9, 10 and most Arabic-origin adjectives.
- **Meaning and use:** every agreeing modifier.
- **Typical errors:** en, zh-Hans: adjective before the noun; all: agreeing invariable loan adjectives; using the subject prefix instead of the adjective prefix.
- **Teach and test:** concord chains (noun + adjective + verb); class 9/10 nasal changes wait for A2 `nasal-concord-class-9-10`. Mastery: correct concord on taught stems in classes 1/2, 3/4, 5/6, 7/8.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `possessive-concord` · A1 · grammar
- **Form:** stems -angu, -ako, -ake, -etu, -enu, -ao with possessive prefixes (w-, y-, l-, ch-, vy-, z-, etc.).
- **Meaning and use:** my, your, his/her, our, your (pl), their, agreeing with the possessed noun.
- **Typical errors:** agreeing with the possessor (fr, es, pt-BR transfer); kin nouns: class 9/10 possessive expected even though verbs take class 1.
- **Teach and test:** family vocabulary with possessives; agreement chain drills. Mastery: correct prefix on six stems with taught nouns.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `connective-a` · A1 · grammar
- **Form:** possessive-type prefix + -a (wa, ya, la, cha, vya, za, kwa, pa, mwa).
- **Meaning and use:** of: possession, material, purpose, ordinals, compound names on menus and signs.
- **Typical errors:** using one form (ya) for all classes, common also in casual speech; agreeing with the second noun.
- **Teach and test:** reading signs and menus; gap fill. Mastery: connective agreeing with the first noun in 80% of cases.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `demonstrative-concord` · A1 · grammar
- **Form:** near h- + vowel + class element (huyu, hiki), referential -o (huyo, hicho), distant -le (yule, kile).
- **Meaning and use:** this, that (near you or already mentioned), that over there; usually after the noun.
- **Typical errors:** fr, es, en: putting it before the noun everywhere (possible but marked); missing the -o anaphoric use.
- **Teach and test:** pointing tasks at the market; three-way contrast. Mastery: correct near/far form in classes taught.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `locative-ni-suffix` · A1 · grammar
- **Form:** noun + -ni; no -ni on place names, a few place nouns, or nouns for people and animates (to or at a person is kwa + noun, `kwa-preposition`).
- **Meaning and use:** in, at, to, from, with no preposition.
- **Typical errors:** adding -ni to city names; -ni on a person noun or a name; adding a preposition as well.
- **Teach and test:** places-in-town vocabulary with -ni; stress shift noted (B2). Mastery: -ni used correctly with common nouns, omitted with names.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `locative-copula-po-ko-mo` · A1 · grammar
- **Form:** subject prefix + -po / -ko / -mo; negatives (e.g. hayupo, hayuko).
- **Meaning and use:** is at: definite place, general, inside; -ko first, the form of where-is.
- **Typical errors:** using ni for location; choosing -mo for any place.
- **Teach and test:** where-is questions and answers; -po and -mo as recognition first. Mastery: -ko produced correctly in all persons.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `questions-and-question-words` · A1 · grammar
- **Form:** je (initial particle), nani, nini, wapi, lini; -pi and -ngapi agreeing; gani (which, what kind) invariable after the noun; -je suffixed; kwa nini, vipi.
- **Meaning and use:** question words stay in situ.
- **Typical errors:** en, fr, es, pt-BR: fronting question words; not agreeing -ngapi; agreeing gani; asking a name with nini (names are asked with nani).
- **Teach and test:** answer-in-place pattern; zh-Hans and hi advantage (in situ); contrast gani (invariable) with -pi (agreeing). Mastery: answers questions with each word in the right slot.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `imperative-swahili` · A1 · grammar
- **Form:** bare stem (singular), -eni (plural; -ni for verbs not ending in -a, which keep their final vowel); short irregular forms (njoo, nenda, lete); with an object marker the subjunctive -e form is needed (A2).
- **Meaning and use:** direct commands; polite requests use the subjunctive.
- **Typical errors:** overusing bare imperatives with strangers; adding ku-.
- **Teach and test:** classroom and direction commands as recognition; production with plural. The give-me form (object marker + root + -e) and naomba + noun are taught as fixed chunks at A1 for `everyday-transactions`, analysed at A2. Mastery: recognises and produces singular and plural forms of ten verbs.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `everyday-vocab` · A1 · vocabulary
- **Scope and size:** about 250 high-frequency nouns, adverbs and function words for daily life; ranks 1–1,000 of the lemma list (§4.6).
- **Entry data:** class (sg/pl prefixes), plural form, origin tag (Bantu, Arabic, English, other), animacy flag, Kenyan/Tanzanian variant flag; stress only if non-penultimate.
- **Errors:** storing nouns without class; en: assuming English-like plurals for loans.
- **Teach and test:** flashcards always show class pair; recall in concord frames. Practice target (not the gate): recognition 90%, recall 70% with class.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `numbers-time` · A1 · vocabulary
- **Scope and size:** numbers 1–10,000, prices, phone numbers, dates; Bantu 1–5 and 8 agree, Arabic-origin sita, saba, tisa and the tens, plus Bantu kumi, do not agree.
- **Entry data:** origin tag (kumi is Bantu), agreeing or not, class of the counted noun, numeral position after the noun.
- **Errors:** all: agreeing sita/saba; en: putting numbers before the noun.
- **Teach and test:** dictation of prices and phone numbers; listening for shillings. Practice target (not the gate): 90% on number dictation to 10,000.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `swahili-time` · A1 · vocabulary
- **Scope and size:** hours counted from dawn and dusk (about 6 a.m. and 6 p.m.), so saa moja is 7 o'clock and saa kumi na mbili is 6 o'clock, six hours apart from the international clock; the day parts (asubuhi, mchana, jioni, usiku); about 20 items.
- **Entry data:** each time expression with its international equivalent and day-part.
- **Errors:** all natives: the six-hour offset; trusting a digital clock reading when the speaker uses Swahili hours.
- **Teach and test:** conversion drills both ways; audio with mixed clocks where the learner must say which clock. Practice target (not the gate): converts and names the clock in 9 of 10 items.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `family-vocab` · A1 · vocabulary
- **Scope and size:** about 40 kin terms, close and extended; terms reused as titles (`kinship-titles-as-address`).
- **Entry data:** class (many 9/10 with class 1/2 agreement), possessive-contraction form if frequent (B1), Kenyan/Tanzanian variants.
- **Errors:** expecting English distinctions (cousin) or missing Swahili ones (elder versus younger sibling terms).
- **Teach and test:** family tree tasks; possessive chunks. Practice: describing own family with possessives belongs to `introducing-yourself` and `possessive-concord`.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope and size:** about 60 items: staples, East African dishes, drinks, eatery words.
- **Entry data:** class, countable/mass, origin tag, regional label (coastal, Kenyan, Tanzanian).
- **Errors:** English loans used where a Swahili word is normal and vice versa.
- **Teach and test:** menu reading, ordering role-play. Practice: ordering in a simulated kiosk (`everyday-transactions`).
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `home-vocab` · A1 · vocabulary
- **Scope and size:** about 40: house, rooms, compound, furniture, everyday objects.
- **Entry data:** class, locative use with -ni.
- **Errors:** wrong class concord on 7/8 objects.
- **Teach and test:** describe a room with there is and locatives. Practice: describing a room (lesson only; concord is graded in the grammar concepts).
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `colors-vocab` · A1 · vocabulary
- **Scope and size:** three agreeing stems (-eusi, -eupe, -ekundu) and about 10 colours via -a + noun or loans.
- **Entry data:** agreeing or connective-built; standard and colloquial loan forms.
- **Errors:** agreeing connective-built colours as adjectives.
- **Teach and test:** describe objects; contrast agreeing and invariable. Practice target (not the gate): correct form for 10 colours.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `body-vocab` · A1 · vocabulary
- **Scope and size:** about 35 body parts, many 5/6 and 7/8.
- **Entry data:** class, paired plural forms.
- **Errors:** wrong 5/6 plural (ma- plus stem changes).
- **Teach and test:** picture labelling; health at A2. Practice target (not the gate): recall with plurals.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `weather-vocab` · A1 · vocabulary
- **Scope and size:** about 25: weather, temperature, the long rains, short rains, dry seasons.
- **Entry data:** class, season names with month ranges (Kenya and Tanzania differ by region).
- **Errors:** four-season frames from temperate countries.
- **Teach and test:** weather report listening. Practice target (not the gate): understands a simple forecast.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `places-town-vocab` · A1 · vocabulary
- **Scope and size:** about 35 places as on signs; -ni forms.
- **Entry data:** class, whether -ni applies, sign spelling.
- **Errors:** -ni on names.
- **Teach and test:** sign reading, map tasks. Practice target (not the gate): reads 20 signs.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `directions-vocab` · A1 · vocabulary
- **Scope and size:** about 20: left, right, straight on, near, far; place words + ya (mbele ya, nyuma ya, juu ya, chini ya, karibu na).
- **Entry data:** whether the place word takes ya or na.
- **Errors:** using ya after karibu (na is standard).
- **Teach and test:** follow-the-route listening. Practice target (not the gate): gives and follows three-step directions.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `jobs-vocab` · A1 · vocabulary
- **Scope and size:** about 30 jobs, mostly class 1/2 agent nouns (m- + root + -aji (productive) or -i (lexical)) and loans.
- **Entry data:** class, derivation link (agent from verb) for B2 `word-building`.
- **Errors:** class 9/10 loan job nouns given class 9 verb agreement (they take class 1).
- **Teach and test:** introductions with jobs. Practice: naming own and family jobs in `introducing-yourself`.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `days-months-seasons` · A1 · vocabulary
- **Scope and size:** 7 days, 12 months, about 25 items; Saturday to Wednesday named Juma- + a number (Saturday = 1, so Monday carries 3); Thursday and Friday have Arabic-origin names.
- **Entry data:** number-based name and the number it contains, English-derived month names and numbered month names.
- **Errors:** off-by-one on numbered days (all natives).
- **Teach and test:** calendar tasks; conversion drill. Practice target (not the gate): 90% day identification.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `common-adjectives` · A1 · vocabulary
- **Scope and size:** about 25 agreeing stems and 20 invariable Arabic-origin adjectives.
- **Entry data:** agreeing yes/no, vowel-initial stem flag, origin.
- **Errors:** agreeing invariable ones.
- **Teach and test:** sort agreeing/invariable; describe objects. Practice target (not the gate): correct agreement behaviour on 40 items.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `common-verbs` · A1 · vocabulary
- **Scope and size:** the top 100 verb lemmas by the lemmatised list (§4), as infinitive + root.
- **Entry data:** root, monosyllabic flag, Arabic-final-vowel flag (roots ending -i, -u, -e behave differently in tense and extension), most frequent extended forms linked.
- **Errors:** learning conjugated forms as separate words.
- **Teach and test:** root extraction from conjugated forms. Practice: conjugating them belongs to `present-na`, `past-li` and `future-ta`; the Arabic-final-vowel flag feeds the non-a-final rules in `negative-present-and-future`, `subjunctive` and the extensions.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `five-vowels` · A1 · pronunciation
- **Contrast:** /a e i o u/ full quality in every position; no schwa, no reduction, no diphthong gliding.
- **Scoring:** transcript-only today (did ASR recover the right final vowel); phoneme scoring later on final -a/-e/-i.
- **Minimal-pair families:** final-vowel sets that change grammar (indicative -a, subjunctive -e, negative present -i).
- **Teach and test:** en, pt-BR: top priority (reduction erases grammar); es: praise and move on. Mastery: final vowels distinct in read-aloud.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `penultimate-stress` · A1 · pronunciation
- **Contrast:** stress on the second-to-last syllable; shifts with suffixes; syllabic m counts.
- **Scoring:** transcript-only; prosody scoring later.
- **Minimal-pair families:** base versus suffixed forms (stress moves), not lexical pairs.
- **Teach and test:** fr: phrase-final stress transfer; zh-Hans: stress as length and loudness, not tone. Practice feedback: stress in read words (scored when prosody scoring exists); measurable now: hearing which syllable is stressed.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `prenasalised-consonants` · A1 · pronunciation
- **Contrast:** mb, nd, ng, nj, nz as single onsets, word-initially too, **except before a monosyllabic stem**, where the nasal is its own syllable and takes the stress (the mbwa type; see `syllabic-m-n`).
- **Scoring:** transcript-only (ASR recovers the word or not).
- **Minimal-pair families:** prenasalised versus plain stop at word start.
- **Teach and test:** es, en: no epenthetic e or u before the nasal; pt-BR, fr: no nasal vowel. Mastery: initial clusters without vowel insertion.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `syllabic-m-n` · A1 · pronunciation
- **Contrast:** m (sometimes n) as a full syllable before a consonant: class 1, 3, 18 prefixes (the mtu type) and the class 9/10 nasal before a monosyllabic stem whatever its onset (the mbwa and nchi types); carries stress in two-syllable words.
- **Scoring:** transcript-only.
- **Minimal-pair families:** syllable counting tasks rather than pairs.
- **Teach and test:** zh-Hans, es: tendency to add a vowel; clap the syllables. Practice feedback: syllable count in read-aloud (not measurable from transcripts); measurable now: syllable counting by ear.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter names and values; digraphs ch, sh, ny, ng', dh, th, gh, kh; no q or x in native words, c only in ch.
- **Scoring:** spelling dictation.
- **Minimal-pair families:** ng' versus ng; th versus t-h (hi Roman-Hindi aspirate transfer).
- **Teach and test:** dictation of names and addresses; hi, zh-Hans: unlearn transliteration habits. Mastery: spells a name and address aloud.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `question-intonation` · A1 · pronunciation
- **Contrast:** yes/no without je: raised pitch on the penultimate (stressed) syllable of the last word, usually with a fall on the final syllable; a final rise is heard but is not the reference contour (verify: Ashton 1944, Maw & Kelly 1975); falling for question-word questions. Recognition only until checked.
- **Scoring:** recognition only today (statement or question?); production scoring needs pitch tracking later.
- **Minimal-pair families:** the same clause as statement versus question.
- **Teach and test:** listening discrimination. Mastery: 90% discrimination.
- **Evidence (R, P):** recognition only: identification on two days by listening; never scored for production; outside level-up (D8).

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting, after the greeting exchange.
- **Frame by label:** name with ni or the verb for be called; origin with -toka; residence with -ishi + a place name (no -ni; -ni only with a common-noun place); job with ni; languages with -sema.
- **Register boundary:** greeting must come first; with elders use the respect greeting.
- **Teach and test:** guided role-play, then free self-introduction. Mastery: five facts, correct concord.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, music, sport preferences.
- **Frame by label:** -penda (like, love), -taka (want), negatives, + noun or infinitive.
- **Register boundary:** neutral.
- **Teach and test:** preference surveys. Mastery: states three likes and dislikes with infinitives.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** market, kiosk, matatu or daladala fares, bajaji, boda boda.
- **Frame by label:** price question with -ngapi, demonstratives for pointing, the request chunks naomba + noun and the give-me form (fixed chunks at A1; analysed at A2 in `object-markers`, `subjunctive`, `polite-requests`), polite bargaining moves, fare and stop words.
- **Register boundary:** greet first; bargaining is expected in markets, not in supermarkets.
- **Teach and test:** role-play with price listening. Mastery: completes a purchase with price and change.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** group chat greetings, short post about what you did.
- **Frame by label:** -li- past, -penda, greeting chunks, simple reactions.
- **Register boundary:** chat spellings recognised, standard taught.
- **Teach and test:** write a three-line post. Mastery: past tense and concord correct.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, price, place or time.
- **Frame by label:** reported content with simple ni, -ko, numbers; explicit clock label for times.
- **Register boundary:** neutral.
- **Teach and test:** read a sign, tell a partner; must state which clock. Mastery: accurate relay including clock.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `greetings-politeness` · A1 · register
- **Situation:** every encounter; a greeting precedes any request.
- **Frame by label:** jambo and the hujambo/sijambo exchange, habari + noun with expected positive replies (nzuri, salama), shikamoo at elders (separate concept), asante, karibu, kwa heri; -me- statives as chunks (tired, full).
- **Register boundary:** jambo alone sounds touristy to many speakers; mambo (vipi) / poa is casual, young and urban speech in both Tanzania and Kenya.
- **Teach and test:** multi-turn exchanges; reply to an unexpected greeting. Mastery: completes a four-turn greeting before a request.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `respect-greeting-for-elders` · A1 · register
- **Situation:** younger to older person.
- **Frame by label:** shikamoo, reply marahaba; plural use to several elders.
- **Register boundary:** expected in Tanzania and on the coast; less used in much of Kenya (map: verify). Never to a younger person.
- **Teach and test:** decide-who-greets tasks. Mastery: correct choice in scenarios.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `kinship-titles-as-address` · A1 · register
- **Situation:** addressing strangers, shopkeepers, elders.
- **Frame by label:** mama, baba, mzee, dada, kaka, ndugu, mwalimu, bibi, babu; teknonymy (parent addressed as mother/father of a named child) for recognition; respect plural for some elders.
- **Register boundary:** no polite pronoun; respect is lexical.
- **Teach and test:** choose the title from a picture of age and gender. Mastery: 90% appropriate choice.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `kenyan-tanzanian-variety-awareness` · A1 · register
- **Situation:** hearing both varieties in the feed.
- **Frame by label:** variety labels on cards; grader accepts Kenyan forms.
- **Register boundary:** no penalty for Kenyan forms; content labels them.
- **Teach and test:** a small fixed set of everyday pairs from the A1 vocabulary (transport terms, greeting variants) shown with their country label; matching item on day 1, recall of the pair on a later day. Recognition only. Identifying a clip's country by accent waits for B1 `kenyan-pronunciation-features`.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

### A2

#### `perfect-me` · A2 · grammar
- **Form:** -me- in the tense slot; negative is -ja- (not yet) in `negative-past-and-perfect`.
- **Meaning and use:** completed with present relevance; present state with stative verbs (tired, full, arrived, married, understood).
- **Typical errors:** en: -me- for all pasts; fr, es: mapping to passé composé / pretérito perfecto in all contexts; zh-Hans: mapping to le without the state reading.
- **Teach and test:** contrast -li- (event then) and -me- (state now) with stative verbs; choose-the-tense items. Mastery: correct -li-/-me- choice in 80% of contrast items.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `negative-past-and-perfect` · A2 · grammar
- **Form:** neg prefix + -ku- (negative past); neg prefix + -ja- (not yet) with bado; -sha- (already, colloquial) recognition only.
- **Meaning and use:** didn't; hasn't yet.
- **Typical errors:** negating -li- with -li- kept; using -ku- where -ja- is meant.
- **Teach and test:** transformation drills from -li- and -me-. Mastery: both negatives correct in short exchanges.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `animate-noun-concord` · A2 · grammar
- **Form:** animals and kin in 5/6, 7/8, 9/10 take class 1/2 subject, object and adjective concord; possessive and connective often keep the noun's own class.
- **Meaning and use:** animacy overrides form in agreement.
- **Typical errors:** class 9 subject prefix for an animal; over-applying class 1 to possessives.
- **Teach and test:** animal and family descriptions; mixed concord chains. Mastery: correct verb agreement on 10 animate nouns outside 1/2.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `noun-class-u-abstract` · A2 · grammar
- **Form:** class 11 u- (plural in 10, with nasal changes), class 14 u- (no plural); subject prefix u-.
- **Meaning and use:** long and extended things (11); abstract qualities (14).
- **Typical errors:** making plurals of class 14 abstracts; wrong 11→10 plural (nasal changes and irregular plurals, see `nasal-concord-class-9-10`).
- **Teach and test:** abstract nouns from known adjectives (link to B2 `word-building`). Mastery: correct concord and plural behaviour.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `noun-class-15-infinitive` · A2 · grammar
- **Form:** ku- infinitive as a noun with ku- agreement (kw- possessive prefix).
- **Meaning and use:** the act of doing, as subject or object.
- **Typical errors:** using class 9 agreement for an infinitive subject.
- **Teach and test:** gerund-type contexts (reading is good). Mastery: correct ku- agreement.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `locative-classes-16-18` · A2 · grammar
- **Form:** pa- (definite), ku- (general), m(u)- (inside) on verbs, possessives (p-, kw-, mw-), demonstratives (hapa, huku, humu).
- **Meaning and use:** agreement with -ni nouns and the noun for place.
- **Typical errors:** agreeing with the noun's own class after -ni.
- **Teach and test:** room and town descriptions with inside/at/around contrast. Mastery: correct locative concord in descriptions.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `object-markers` · A2 · grammar
- **Form:** persons -ni-, -ku-, -m-(mw-), -tu-, -wa- (2pl: -wa- or -ku- with suffix -ni), -wa-; one per class; before the root; with an object marker, imperatives take subjunctive -e.
- **Meaning and use:** obligatory in practice for human and animate objects; for definite inanimate ones.
- **Typical errors:** en, fr, es: dropping it with humans or doubling with a pronoun without emphasis; hi: wrong position.
- **Teach and test:** request chunks (give me, tell me) first; then systematic. Mastery: object marker present with all human objects in a role-play.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `reflexive-ji` · A2 · grammar
- **Form:** -ji- in the object slot.
- **Meaning and use:** oneself; lexicalised reflexive verbs whose meaning shifts.
- **Typical errors:** using an independent pronoun for self.
- **Teach and test:** daily routine verbs. Mastery: produces six reflexive forms in routine description.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `applicative-extension` · A2 · grammar
- **Form:** -i-/-e- by vowel harmony (e after root e or o), -li-/-le- after vowel-final roots; verbs not ending in -a take -ia/-ea in place of their final vowel.
- **Meaning and use:** for, to, at, on behalf of, towards; with an object marker for the beneficiary.
- **Typical errors:** wrong harmony vowel; adding a preposition as well.
- **Teach and test:** request chunks then derivation. Mastery: derives applicatives of 10 known verbs with correct vowel.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `subjunctive` · A2 · grammar
- **Form:** subject prefix + root + -e; no tense marker; let's with tu- (+ -ni for plural addressees); verbs not ending in -a keep their final vowel (no -e).
- **Meaning and use:** polite requests, suggestions, shall I, wishes, after -taka with a new subject and after lazima.
- **Typical errors:** en, pt-BR: final -e reduced; fr, es: limiting it to after que-type verbs; all: keeping -na-.
- **Teach and test:** request and suggestion role-plays. Mastery: subjunctive used for polite requests unprompted.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `negative-subjunctive` · A2 · grammar
- **Form:** subject prefix + -si- + root + -e.
- **Meaning and use:** don't, so as not to, negative wishes.
- **Typical errors:** using negative prefix ha- instead.
- **Teach and test:** warnings and prohibitions on signs. Mastery: correct prohibition forms.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `habitual-hu` · A2 · grammar
- **Form:** hu- + root + -a, no subject prefix; spoken huwa + tensed verb.
- **Meaning and use:** habits and general truths; proverbs (C1).
- **Typical errors:** adding a subject prefix to hu-; confusing with the negative 2sg prefix hu-.
- **Teach and test:** routine descriptions; listening for huwa. Mastery: describes a routine with hu- or huwa.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `relative-amba` · A2 · grammar
- **Form:** amba- + relative particle agreeing with the antecedent (-ye, -o, -cho, -vyo, -lo, -yo, -zo, -po, -ko, -mo) + full tensed verb.
- **Meaning and use:** who, which, that, with any tense; the easiest relative to produce; preferred in Kenya.
- **Typical errors:** omitting the relative particle; agreeing with the wrong noun.
- **Teach and test:** combine-two-sentences tasks with labels (not authored text). The particles share the referential -o series of `demonstrative-concord`. Mastery: correct particle for 8 classes.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `comparatives-kuliko` · A2 · grammar
- **Form:** kuliko, zaidi ya, kushinda (spoken); superlative with kuliko + -ote; sawa na, kama.
- **Meaning and use:** comparison without comparative morphology.
- **Typical errors:** looking for -er forms; agreeing kuliko.
- **Teach and test:** compare prices and places. Mastery: comparative and superlative in descriptions.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `adverbs-and-ki-vi-manner` · A2 · grammar
- **Form:** vi- + adjective stem (well, badly), ki- + noun (in the manner or language of), frequent time and degree adverbs.
- **Meaning and use:** manner and language names.
- **Typical errors:** using the adjective with a class prefix as an adverb.
- **Teach and test:** describe how things are done. Mastery: correct vi- forms.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `quantifier-concord` · A2 · grammar
- **Form:** -ote with class prefix (all, whole), -o -ote (any), kila (invariable), -ingi, -chache; how often: mara + numeral, mara ngapi (how many times), kila + a time noun (every day type).
- **Meaning and use:** quantity and distribution.
- **Typical errors:** agreeing kila; wrong -o -ote prefix.
- **Teach and test:** shopping and group tasks. Mastery: correct concord on -ote in 5 classes.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `kwa-preposition` · A2 · grammar
- **Form:** kwa; kwa + person noun (to or at someone, never -ni); duration with kwa or kwa muda wa, since with tangu; complex prepositions with ya/za/la; kwa ajili ya.
- **Meaning and use:** instrument, means, reason, at someone's place, to a person, how long and since when.
- **Typical errors:** using na for instrument; fr, es: per-preposition mapping.
- **Teach and test:** transport and tools contexts. Mastery: kwa chosen correctly for means and place.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `ili-purpose` · A2 · grammar
- **Form:** ili + subjunctive; ku- infinitive with the same subject.
- **Meaning and use:** in order to.
- **Typical errors:** ili + indicative.
- **Teach and test:** reasons for actions. Mastery: purpose clauses with correct mood.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `kuwa-in-other-tenses` · A2 · grammar
- **Form:** kuwa with -li-, -ta-, -me- (with ku- retained), + na, + locatives; negatives.
- **Meaning and use:** was, will be, had, will have, was at.
- **Typical errors:** using ni with a tense; dropping ku-.
- **Teach and test:** past and future descriptions. Mastery: correct kuwa forms in three tenses.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `negative-indefinites-and-wala` · A2 · grammar
- **Form:** negative verb + -o -ote or + noun (no person, nothing); hakuna; sentence-initial si; wala (neither/nor, not even).
- **Meaning and use:** nobody, nothing, nowhere, never; Swahili has no dedicated negative pronouns.
- **Typical errors:** en, fr: looking for a nobody word; es, pt-BR: double negation transfers well; all: positive verb with a negative-looking word.
- **Teach and test:** answer questions negatively; recognition of wala in lists. Mastery: produces nothing/nobody answers with a negative verb.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `yes-no-answers-and-tags` · A2 · grammar
- **Form:** ndiyo, hapana, la (formal, Arabic-origin), tags sivyo, au siyo, rising eeh.
- **Meaning and use:** yes/no answer the truth of the question's proposition; ndiyo to a negative question confirms the negative (verify against Moh01; map §6.12).
- **Typical errors:** en, es, fr, pt-BR, hi: answering negative questions by the polarity of the fact; zh-Hans: shi/dui logic may transfer well.
- **Teach and test:** listening items with negative questions and the meaning of the answer. Mastery: 90% correct interpretation of answers to negative questions.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `ability-permission-possibility` · A2 · grammar
- **Form:** -weza + infinitive (ku- required in the standard; ku- dropped in casual speech: recognised, accepted in chat-register grading, not taught for production); negatives; inawezekana, haiwezekani; labda, huenda, pengine.
- **Meaning and use:** can, may, possible, maybe; obligation is B1.
- **Typical errors:** fr, es: a separate permission verb; en: may as future.
- **Teach and test:** asking permission, saying what you can do. Mastery: ability and permission questions in role-play.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `nasal-concord-class-9-10` · A2 · grammar
- **Form:** N- before agreeing adjective stems: m before b, v; n before d, g, j, z; ny before vowels; zero before voiceless consonants; -refu → ndefu type (r/l → nd). Exceptions: -ema → nj- (njema); monosyllabic stems keep m-/n- whatever the onset (the mpya type); w → mb (mbili); -ote and -o -ote take y- in class 9 and z- in class 10. Same changes in class 10 plurals of class 11 nouns, with irregular plurals (the uso → nyuso type).
- **Meaning and use:** concord with the largest noun class.
- **Typical errors:** using the bare stem or a generic n- prefix; zh-Hans, es: epenthetic vowel.
- **Teach and test:** sort adjective stems by onset; produce class 9/10 forms. Mastery: correct nasal form on 10 stems, including the -ema, monosyllabic and w exceptions.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `word-division-and-spelling` · A2 · grammar
- **Form:** verb complex = one word; na + pronoun fused; connective and copula ni separate; -ni, -je, -pi written attached; ng' apostrophe; capitals on names, days, months; standard punctuation.
- **Meaning and use:** standard spelling for A2 writing; chat spellings recognised only.
- **Typical errors:** splitting verb slots; writing ng without the apostrophe; zh-Hans, en: spaces between morphemes.
- **Teach and test:** proofreading tasks with segmentation errors; grader normalises apostrophe variants (S2). Mastery: error-free word division in a short message.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope and size:** about 50: shops, sizes, quantities, change, mobile-money words (agent, send, withdraw, fee).
- **Entry data:** class, origin tag (many English loans), Kenyan/Tanzanian product and service names.
- **Errors:** brand names used as generic verbs (recognise, not teach).
- **Teach and test:** shopping role-play. Practice target (not the gate): completes a purchase with quantity and change.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope and size:** about 50: bus, matatu, daladala, ferry, tickets, stage, timetable, fare.
- **Entry data:** country label (matatu Kenya, daladala Tanzania), class.
- **Errors:** wrong country term (accepted, labelled).
- **Teach and test:** timetable reading. Practice target (not the gate): buys a ticket and asks the stop.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `health-vocab` · A2 · vocabulary
- **Scope and size:** about 45: symptoms, pain, pharmacy, clinic.
- **Entry data:** class, -uma (hurt) frames, stative -me- forms.
- **Errors:** literal translation of I have a headache.
- **Teach and test:** pharmacy role-play. Practice target (not the gate): describes symptoms.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope and size:** about 40 verbs and nouns of daily activities, many -ji- or extended.
- **Entry data:** root, extension, reflexive flag.
- **Errors:** missing -ji-.
- **Teach and test:** routine description with hu-/huwa. Practice target (not the gate): describes a day.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope and size:** about 40: football, music, film, visiting.
- **Entry data:** origin tag (English loans frequent).
- **Errors:** none systematic.
- **Teach and test:** weekend plans. Practice target (not the gate): talks about hobbies.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `describing-people` · A2 · vocabulary
- **Scope and size:** about 40 adjectives and -enye chunks for appearance and character.
- **Entry data:** agreeing or not, class 1/2 forms.
- **Errors:** class 9 forms for people.
- **Teach and test:** describe a person from a photo. Practice: describing a person from a photo (lesson only).
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `feelings-vocab` · A2 · vocabulary
- **Scope and size:** about 30 emotions and states, many -me- statives.
- **Entry data:** verb root, stative -me- reading.
- **Errors:** -na- where -me- is the state.
- **Teach and test:** how-do-you-feel exchanges. Practice target (not the gate): states with -me-.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope and size:** about 50 animals, plants, landscape, coast.
- **Entry data:** class plus animacy flag.
- **Errors:** non-animate concord for animals.
- **Teach and test:** animal descriptions with animate concord. Practice target (not the gate): correct concord.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `clothing-vocab` · A2 · vocabulary
- **Scope and size:** about 35 clothes and East African garments (kanga, kitenge, kanzu as citation forms).
- **Entry data:** class, garment's region and gender use.
- **Errors:** wear verb choice.
- **Teach and test:** describe outfits. Practice target (not the gate): describes what someone wears.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `english-loan-adaptation` · A2 · vocabulary
- **Scope and size:** the pattern, not a list: final vowel added, clusters broken by vowels, class 9/10 default, some 5/6.
- **Entry data:** for each loan: source word, class, plural.
- **Errors:** en: pronouncing loans in English; plural with -s.
- **Teach and test:** recognise loans in speech; predict their class. Practice target (not the gate): 80% recognition in listening.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `loan-consonants-dh-th-gh-kh` · A2 · pronunciation
- **Contrast:** /ð θ ɣ x/ in Arabic loans; common replacements z, s, g, h.
- **Scoring:** transcript-only; both standard and simplified forms accepted.
- **Minimal-pair families:** standard versus simplified pronunciation of the same word (not contrastive for grading).
- **Teach and test:** en has dh, th; es (Latin America) and pt-BR, fr, zh-Hans need practice; hi: dh/th are fricatives, not aspirated stops. Mastery: recognition of both forms.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `r-l-distinction` · A2 · pronunciation
- **Contrast:** tap or trill r versus l.
- **Scoring:** transcript-only.
- **Minimal-pair families:** r/l pairs within verb roots and nouns (selected from the lemma list, not invented).
- **Teach and test:** zh-Hans, some Bantu-L1 speakers merge; en approximant r, pt-BR back r, fr uvular r all to be replaced by a tap. Practice feedback: r and l in read-aloud (ASR may normalise them, §3); measurable now: r/l discrimination by ear.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `vowel-sequences-and-glides` · A2 · pronunciation
- **Contrast:** adjacent vowels as separate syllables; w and y glides; prefix-stem coalescence.
- **Scoring:** transcript-only.
- **Minimal-pair families:** double-vowel words versus single (syllable count).
- **Teach and test:** syllable counting, read-aloud. Mastery: correct syllabification of double vowels.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `palatal-and-velar-nasals` · A2 · pronunciation
- **Contrast:** ny /ɲ/ and ng' /ŋ/ as single consonants, word-initial too; versus n and versus ng /ŋg/.
- **Scoring:** transcript-only; the spelling must match (ng' versus ng).
- **Minimal-pair families:** ng' versus ng; ny versus n + y across a syllable boundary.
- **Teach and test:** es, pt-BR, fr have ñ/nh/gn (advantage for ny); en, zh-Hans have /ŋ/ only finally. Mastery: word-initial ng' and ny produced and spelt.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in messages and speech.
- **Frame by label:** na (nouns), au and ama (or), lakini, halafu, kisha, baadaye, kwa sababu, kwa hiyo.
- **Register boundary:** halafu is colloquial-neutral; na for clauses is weak style.
- **Teach and test:** sequence pictures. Mastery: four connectors in a short text.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining, fixing time and place.
- **Frame by label:** subjunctive suggestions, -ta- plans, time with clock label.
- **Register boundary:** declining softly (B1 `indirectness-and-face`).
- **Teach and test:** chat arrangement task. Mastery: arrangement with time and clock agreed.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `online-transactions` · A2 · phrasing
- **Situation:** mobile money, ticket booking, confirmation messages.
- **Frame by label:** confirmation-message structure (amount, recipient, balance, code), passive forms recognised.
- **Register boundary:** formulaic system texts.
- **Teach and test:** read a confirmation and answer questions. Mastery: extracts amount, recipient, time.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** short notice or announcement.
- **Frame by label:** reporting with kwamba (B1) avoided; simple restatement.
- **Register boundary:** neutral.
- **Teach and test:** listen and relay one point. Mastery: main point correct.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `group-task-language` · A2 · phrasing
- **Situation:** dividing a simple task.
- **Frame by label:** tu- subjunctive suggestions, what-do-you-think questions.
- **Register boundary:** neutral.
- **Teach and test:** collaborative task simulation. Mastery: proposes and assigns two subtasks.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `polite-requests` · A2 · register
- **Situation:** asking strangers, shopkeepers, officials.
- **Frame by label:** subjunctive, naomba (request verb), applicative + object marker; tafadhali sparingly; respect plural to some elders.
- **Register boundary:** bare imperatives to strangers are rude.
- **Teach and test:** request role-play scored for form choice. Mastery: subjunctive or naomba frame in every request.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `informal-messages` · A2 · register
- **Situation:** texting friends.
- **Frame by label:** shortened greetings, abbreviations, English mixing.
- **Register boundary:** never in formal messages; recognised, not graded for production.
- **Teach and test:** decode informal messages. Mastery: recognition.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `sympathy-and-occasion-formulas` · A2 · register
- **Situation:** misfortune, illness, tiredness, hard work, congratulations, welcome.
- **Frame by label:** pole (and its reply), hongera, karibu, with expected replies.
- **Register boundary:** pole is used far more widely than English sorry.
- **Teach and test:** situation-to-formula matching. Mastery: right formula and reply in scenarios.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

### B1

#### `infixed-relatives` · B1 · grammar
- **Form:** relative particle after -na-, -li-, -taka- (relative future) and after -si- in negative relatives, inside the verb.
- **Meaning and use:** compact relatives in speech, news and formal writing; Tanzanian usage favours them.
- **Typical errors:** using -ta- instead of -taka- in the relative future; wrong particle; trying the infix with -me- (amba- is used instead).
- **Teach and test:** convert amba- relatives to infixed; reading news headlines. Mastery: forms correct for three tenses and the negative.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `relatives-of-time-place-manner` · B1 · grammar
- **Form:** -po- (when, definite where), -ko-, -mo- (where), -vyo- (how, as) in relative position.
- **Meaning and use:** the main device for time and manner clauses.
- **Typical errors:** using a separate when-word everywhere (wakati is possible, -po- is more idiomatic).
- **Teach and test:** time clause recognition in narratives. Mastery: -po- and -vyo- produced in storytelling.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `conditional-ki` · B1 · grammar
- **Form:** -ki- in the tense slot.
- **Meaning and use:** real condition (if, when) and simultaneous or background action (while, -ing); also in compound tenses.
- **Typical errors:** confusing -ki- with class 7 ki-; using kama + -ta- only.
- **Teach and test:** two readings in context. Mastery: interprets and produces both uses.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `conditional-nge` · B1 · grammar
- **Form:** -nge- in both clauses; negative with subject prefix + -singe- (standard; ha- + -nge- also heard); with or without kama.
- **Meaning and use:** present or future hypotheticals; polite tentativeness.
- **Typical errors:** -nge- in one clause only; fr, es: subjunctive transfer.
- **Teach and test:** if I were... frames in tasks. Mastery: correct -nge- in both clauses.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `narrative-ka` · B1 · grammar
- **Form:** -ka- after a first -li- (or other past) verb; negative not used in sequence.
- **Meaning and use:** each next event in a past sequence.
- **Typical errors:** repeating -li- on every verb (acceptable but unnatural); -ka- without a -li- anchor.
- **Teach and test:** retell picture stories. Mastery: -li- then -ka- in a five-event story.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `compound-tenses-kuwa` · B1 · grammar
- **Form:** kuwa (-li-kuwa, -ta-kuwa) + second verb with -ki-, -na-, -me-, -sha-.
- **Meaning and use:** past progressive, past perfect, future progressive, had already.
- **Typical errors:** agreement mismatch between the two verbs.
- **Teach and test:** recognition in narratives first. Mastery: past progressive and past perfect produced.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `passive-extension` · B1 · grammar
- **Form:** -w- after consonant-final roots; -liwa/-lewa after vowel-final roots (the -fungua, -zaa, -toa types; vowel harmony); -iwa/-ewa (or -wa with a stem change) with monosyllabic roots (the -la, -pa, -nywa types) and verbs not ending in -a (the -jibu, -samehe types); agent with na.
- **Meaning and use:** news, notices, formal style.
- **Typical errors:** wrong allomorph; agent with kwa (kwa is possible in some contexts, na is standard).
- **Teach and test:** headline reading; active-to-passive transformation. Mastery: passive forms of 20 verbs.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `causative-extension` · B1 · grammar
- **Form:** -ish-/-esh- by harmony; -sh-, -z- with some roots; lexicalised causatives.
- **Meaning and use:** make or cause someone to do.
- **Typical errors:** periphrastic make + verb transfer; wrong harmony.
- **Teach and test:** derivation and meaning tasks. Mastery: derives and uses 10 causatives.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `stative-extension` · B1 · grammar
- **Form:** -ik-/-ek-, -lik-/-lek- after vowels.
- **Meaning and use:** potential and state without agent (can be done, got done), often with -na- and -me-.
- **Typical errors:** confusing with passive; adding an agent.
- **Teach and test:** sign reading (able to be..., is broken). Mastery: stative versus passive choice correct.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `reciprocal-extension` · B1 · grammar
- **Form:** -an-.
- **Meaning and use:** each other, doing together; plural subject or na.
- **Typical errors:** using a pronoun for each other.
- **Teach and test:** relationship descriptions. Mastery: 6 reciprocal verbs used.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `reported-speech-kwamba` · B1 · grammar
- **Form:** kwamba or kuwa (that), kama (whether), subjunctive for commands; no tense backshift.
- **Meaning and use:** reporting statements, questions, commands.
- **Typical errors:** en, fr, es, pt-BR: backshifting tenses; using kwamba before subjunctive commands.
- **Teach and test:** report short dialogues. Mastery: correct complementiser and no backshift.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `possessive-contractions` · B1 · grammar
- **Form:** noun + reduced possessive fused (with kin and home nouns: child, companion, home).
- **Meaning and use:** frequent in speech and writing with a small set of nouns.
- **Typical errors:** over-generalising to any noun.
- **Teach and test:** recognition then use with the listed nouns. Mastery: recognition of the common set and production with the listed kin and home nouns.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `obligation-and-necessity` · B1 · grammar
- **Form:** lazima, sharti, inabidi, inafaa (+ subjunctive or infinitive); -hitaji; -pasa / -paswa.
- **Meaning and use:** must, have to, should, need.
- **Typical errors:** lazima + indicative.
- **Teach and test:** rules and advice. Mastery: four frames used with correct mood.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `ndi-emphatic-copula` · B1 · grammar
- **Form:** ndi- + referential suffix (ndiye, ndio, ndicho, ndiyo...).
- **Meaning and use:** it is X who/that; confirmation (that is right).
- **Typical errors:** using ni where focus is meant; wrong class suffix.
- **Teach and test:** focus answers. Mastery: correct suffix for 6 classes.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `enye-enyewe-ingine` · B1 · grammar
- **Form:** -enye, -enyewe, -ingine with concord.
- **Meaning and use:** having/with; itself, emphatic; other, some.
- **Typical errors:** wrong vowel coalescence with the prefix.
- **Teach and test:** descriptions with -enye. Mastery: correct concord on all three.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `time-clauses` · B1 · grammar
- **Form:** kabla ya + infinitive (same subject); kabla + negative -ja- verb (finite, any time reference); baada ya + infinitive or + kuwa/-me- clause; mpaka/hadi + infinitive or tensed clause; -po-.
- **Meaning and use:** before, after, until, when.
- **Typical errors:** kabla (ya) + positive tensed verb; reading the -ja- verb after kabla as a real negation.
- **Teach and test:** schedule descriptions. Mastery: four time clauses in a narrative.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `discourse-particles` · B1 · grammar
- **Form:** kumbe, eti / ati, basi, tu, hata, sasa, na (also), bwana (exclamatory).
- **Meaning and use:** stance: surprise realisation (kumbe), hearsay or scepticism (eti), closing or concluding (basi), restriction (tu), scalar even (hata).
- **Typical errors:** using eti as neutral reporting; overusing basi; missing the sceptical tone of eti.
- **Teach and test:** recognition from clips with intonation; then controlled use. Mastery: identifies the stance each particle adds in listening, and uses tu, hata and basi productively; eti and kumbe stay recognition-first.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope and size:** about 80: workplace, school, university, exams; agent nouns and Arabic loans.
- **Entry data:** class, origin, Kenyan/Tanzanian institutional terms.
- **Errors:** institution names differ by country.
- **Teach and test:** job and study descriptions. Practice target (not the gate): describes own work or studies.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope and size:** about 60: standard coinages and the English loans people use.
- **Entry data:** coinage and loan pair, register label.
- **Errors:** coinages in casual speech sound stiff; loans in formal writing.
- **Teach and test:** app and phone tasks. Practice target (not the gate): both forms recognised.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `housing-vocab` · B1 · vocabulary
- **Scope and size:** about 50: renting, rent, utilities, repairs, neighbours.
- **Entry data:** class, country label.
- **Errors:** none systematic.
- **Teach and test:** renting role-play. Practice target (not the gate): asks about a room and rent.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope and size:** about 50: forms, ID, offices, permits, fees.
- **Entry data:** formal Arabic-origin items flagged.
- **Errors:** register mismatch.
- **Teach and test:** form filling. Practice target (not the gate): completes a form.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `false-friends` · B1 · vocabulary
- **Scope and size:** about 30 per native language: English loans with shifted meaning, Arabic-origin words that mislead hi and Arabic-literate learners, Portuguese-origin words for pt-BR.
- **Entry data:** source language, source meaning, Swahili meaning.
- **Errors:** by definition native-language-specific.
- **Teach and test:** meaning-choice items. Practice target (not the gate): 80% correct.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `arabic-loanwords` · B1 · vocabulary
- **Scope and size:** the layer, not a list: time, religion, trade, law, abstracts; Bantu doublets with a register difference.
- **Entry data:** origin tag, register, Bantu doublet if any.
- **Errors:** hi: assuming Urdu meaning.
- **Teach and test:** register sorting. Practice target (not the gate): picks the formal doublet in formal contexts.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `large-numbers-and-fractions` · B1 · vocabulary
- **Scope and size:** about 25: laki (100,000), milioni, nusu, robo, asilimia.
- **Entry data:** usage label.
- **Errors:** en: million and billion scale; hi: lakh is familiar (advantage).
- **Teach and test:** news-figure listening. Practice target (not the gate): understands figures in news.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `kenyan-pronunciation-features` · B1 · pronunciation
- **Contrast:** simplified loan consonants, r/l variation, prenasalisation changes, first-language accents.
- **Scoring:** recognition only; never penalised.
- **Minimal-pair families:** same item in standard and Kenyan realisation.
- **Teach and test:** accent identification clips. Mastery: recognition.
- **Evidence (R, P):** recognition only: identification on two days by listening; never scored for production; outside level-up (D8).

#### `connected-speech` · B1 · pronunciation
- **Contrast:** vowel coalescence across morphemes, dropped ku-, reduced tense markers.
- **Scoring:** listening (dictation of reduced forms).
- **Minimal-pair families:** full versus reduced form.
- **Teach and test:** dictation of fast speech. Mastery: transcribes reduced forms.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `spoken-fillers` · B1 · phrasing
- **Situation:** holding the floor, softening, stalling.
- **Frame by label:** sasa, basi, yaani, eeh, ah, ni kwamba as fillers.
- **Register boundary:** informal speech; avoid in writing.
- **Teach and test:** clip recognition then use. Mastery: natural filler use in a monologue.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `idioms` · B1 · phrasing
- **Situation:** frequent fixed expressions (nahau).
- **Frame by label:** each idiom as a unit with literal and real meaning.
- **Register boundary:** most neutral; flag rude ones.
- **Teach and test:** meaning-match; content uses attested idioms only. Mastery: understands 30 idioms.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling a story or plot.
- **Frame by label:** -li- then -ka-, time clauses, sequence words.
- **Register boundary:** neutral.
- **Teach and test:** picture-story retell. Mastery: coherent five-event story.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and justifying views.
- **Frame by label:** -fikiri, -ona, kwa maoni yangu, -kubali + kwamba.
- **Register boundary:** soften in disagreement.
- **Teach and test:** opinion prompts. Mastery: opinion with reason.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why.
- **Frame by label:** kwa sababu, kwa kuwa, kwa hiyo, hivyo, ndiyo maana.
- **Register boundary:** neutral.
- **Teach and test:** cause-effect pairs. Mastery: three connectors used.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** service problems.
- **Frame by label:** greeting, problem statement, subjunctive request for a fix.
- **Register boundary:** indirectness expected; anger loses face.
- **Teach and test:** complaint role-play. Mastery: polite complaint with a requested remedy.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future plans and wishes.
- **Frame by label:** -ta-, -tarajia, natumaini + subjunctive or kwamba.
- **Register boundary:** religious hedges (God willing) common (C1 concept).
- **Teach and test:** plans monologue. Mastery: three plans with correct mood.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comments on posts.
- **Frame by label:** reactions, clarification questions.
- **Register boundary:** chat spelling recognised.
- **Teach and test:** reply to a thread. Mastery: relevant reply with clarification.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a clear text.
- **Frame by label:** reported speech, main-point connectors.
- **Register boundary:** neutral.
- **Teach and test:** summary in the target or native language. Mastery: key facts right.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming details.
- **Frame by label:** repeat-back, unamaanisha + kwamba type frames, ndiyo/sivyo tags (from `yes-no-answers-and-tags`).
- **Register boundary:** neutral.
- **Teach and test:** information-gap tasks. Mastery: confirms two details.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people.
- **Frame by label:** reported speech, -sema kwamba.
- **Register boundary:** keep titles of the relayed person.
- **Teach and test:** three-party simulation. Mastery: accurate relay.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `formal-register` · B1 · register
- **Situation:** news, offices, notices.
- **Frame by label:** Arabic-origin vocabulary, full forms, passives, titles (Bwana, Bi, Mheshimiwa), ceremonial greetings.
- **Register boundary:** sounds stiff in casual talk.
- **Teach and test:** register-sorting; reading notices. Mastery: identifies formal markers.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `indirectness-and-face` · B1 · register
- **Situation:** refusals, bad news.
- **Frame by label:** deferral, hedges, -nge- tentativeness, reading indirect no.
- **Register boundary:** blunt no is rude.
- **Teach and test:** interpret indirect answers. Mastery: 80% interpretation.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `formal-letter-conventions` · B1 · register
- **Situation:** applications, complaints, requests.
- **Frame by label:** addresses, date, KUH. (subject line), salutation and closing formulas.
- **Register boundary:** Kenyan and Tanzanian school formats differ slightly (verify).
- **Teach and test:** write a formal letter from a template. Mastery: correct layout and formulas.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `everyday-euphemisms-and-taboo` · B1 · register
- **Situation:** toilet, death, pregnancy, sex, bodily functions.
- **Frame by label:** -jisaidia (relieve oneself), -fariki (die, respectful) versus -fa, and similar pairs; words learners must avoid.
- **Register boundary:** taboo items listed for recognition only; strong language is C1.
- **Teach and test:** choose-the-polite-word items. Mastery: euphemism chosen in 9 of 10 scenarios.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

### B2

#### `general-relative` · B2 · grammar
- **Form:** subject prefix + root + relative suffix (no tense marker).
- **Meaning and use:** timeless, general statements; proverbs, sayings, formal writing. Recognition at B2, production at C1.
- **Typical errors:** reading it as a present relative with a specific time.
- **Teach and test:** recognition in proverbs and formal texts. Mastery: identifies and glosses general relatives.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `conditional-ngali` · B2 · grammar
- **Form:** -ngali- in both clauses; negative -singali-; Kenyan -ngeli-; spoken -nge- for both. Persistive -ngali- (still) on a stative or copular base is a different form of the same shape (recognised; everyday equivalent bado + -ki-/-na-).
- **Meaning and use:** past counterfactuals.
- **Typical errors:** mixing -ngali- and -nge- within one sentence where the standard expects one.
- **Teach and test:** regret and counterfactual tasks; accept -ngeli- and spoken -nge-. Mastery: produces past counterfactuals.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `negative-conditional-sipo` · B2 · grammar
- **Form:** subject prefix + -sipo- + root + -a.
- **Meaning and use:** unless, if not.
- **Typical errors:** kama + negative is acceptable; misreading -sipo- as negative subjunctive.
- **Teach and test:** conditions on notices and rules. Mastery: recognition and production.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `concessive-japo` · B2 · grammar
- **Form:** -japo- infix; ingawa, ijapokuwa, hata kama.
- **Meaning and use:** although, even if.
- **Typical errors:** mood choice after hata kama.
- **Teach and test:** argument essays. Mastery: two concessive forms in writing.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `reversive-extension` · B2 · grammar
- **Form:** -u-/-o- (and -ua/-oa) after the root.
- **Meaning and use:** undoing (open/close, tie/untie, fold/unfold pairs).
- **Typical errors:** assuming it is productive for any verb.
- **Teach and test:** pair matching from the lemma list. Mastery: 10 pairs.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `extension-stacking` · B2 · grammar
- **Form:** fixed order causative, applicative, reciprocal, passive (with lexical exceptions).
- **Meaning and use:** reading complex verb forms.
- **Typical errors:** wrong order; losing track of the argument added by each.
- **Teach and test:** segmentation and paraphrase of stacked forms. Mastery: correct analysis of two- and three-extension forms.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `positional-and-contactive-extensions` · B2 · grammar
- **Form:** static -am-, contactive -at-, doubled applicatives (intensive, completive).
- **Meaning and use:** recognition in verb families; not productive.
- **Typical errors:** creating new forms by analogy.
- **Teach and test:** verb-family charts. Mastery: recognition.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `concord-with-conjoined-nouns` · B2 · grammar
- **Form:** class 8 (things), class 2 (people), or the nearest noun.
- **Meaning and use:** agreement with coordinated subjects (grammars differ: map §6.10).
- **Typical errors:** class 10 default.
- **Teach and test:** grammaticality judgement with tolerance for the nearest-noun option. Mastery: class 8 or 2 chosen appropriately.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `focus-and-topic-fronting` · B2 · grammar
- **Form:** fronted object + resumptive object marker; ndi- focus; postverbal subject.
- **Meaning and use:** topic and contrast.
- **Typical errors:** fronting without the object marker.
- **Teach and test:** paraphrase tasks on information structure. Mastery: fronting with marker.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `headline-and-nominal-style` · B2 · grammar
- **Form:** dropped copula, passive and stative, -me-, nominalisations.
- **Meaning and use:** headlines, notices, official signs.
- **Typical errors:** reading headline -me- as present state only.
- **Teach and test:** headline-to-full-sentence paraphrase (in the learner's words). Mastery: correct interpretation of 10 headlines.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `reduplication` · B2 · grammar
- **Form:** full reduplication of verb stems, adjectives and adverbs.
- **Meaning and use:** intensity, repetition, attenuation (sort of), distributive.
- **Typical errors:** assuming one meaning for all reduplications.
- **Teach and test:** meaning-choice from context. Mastery: interprets the three readings.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `itive-ka-subjunctive` · B2 · grammar
- **Form:** -ka- in subjunctive and imperative forms.
- **Meaning and use:** go and do.
- **Typical errors:** reading it as narrative -ka-.
- **Teach and test:** contrast narrative and itive. Mastery: distinguishes in context.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `subjunctive-complement-clauses` · B2 · grammar
- **Form:** verbs of wanting, asking, ordering, allowing, preferring + new subject in the subjunctive; impersonal frames.
- **Meaning and use:** I want you to, they asked that.
- **Typical errors:** en: infinitive with a new subject; fr, es: indicative after want-type verbs in other languages.
- **Teach and test:** transformation from direct requests. Mastery: correct mood after 6 verbs.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `diminutive-augmentative-class-shift` · B2 · grammar
- **Form:** ki-/vi- for small or slight; ji-/ma- for big, coarse or derogatory; agreement follows the new class.
- **Meaning and use:** size and attitude, humour, insult, endearment.
- **Typical errors:** keeping the original class concord; using it with people carelessly (can insult).
- **Teach and test:** recognition in stories and comedy; controlled production with objects. Mastery: recognises the attitude conveyed.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope and size:** about 120 broadcast and press items.
- **Entry data:** origin, register, Kenyan/Tanzanian outlet usage.
- **Errors:** register mismatch.
- **Teach and test:** news clip comprehension. Practice target (not the gate): follows a news bulletin.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope and size:** about 120: government, parliament, elections, law, rights.
- **Entry data:** country label (institutions differ).
- **Errors:** wrong country's institution term.
- **Teach and test:** news reading. Practice target (not the gate): explains a political story.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope and size:** about 100: trade, budgets, banking, employment.
- **Entry data:** coinage and loan pairs.
- **Errors:** none systematic.
- **Teach and test:** business news. Practice target (not the gate): summarises an economy story.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope and size:** about 100: health science, agriculture, climate.
- **Entry data:** coinage and loan pairs.
- **Errors:** technical loan pronunciation.
- **Teach and test:** explanatory texts. Practice target (not the gate): explains a process.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope and size:** about 80: taarab, bongo flava, benga, film, theatre, literature.
- **Entry data:** genre labels and region.
- **Errors:** none systematic.
- **Teach and test:** review a song or film. Practice target (not the gate): short review.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `word-building` · B2 · vocabulary
- **Scope and size:** derivation patterns: agent (m- + root + -aji, productive, or -i, lexical; class 1/2), result and instrument (various classes and final vowels), abstract (u-), verb families via extensions.
- **Entry data:** derivation link to the base root in the lemma list.
- **Errors:** over-generalising one agent suffix.
- **Teach and test:** derive-and-guess tasks from known roots. Practice target (not the gate): predicts meaning of 70% of unseen derivations.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `standard-coinages-vs-loans` · B2 · vocabulary
- **Scope and size:** pairs of BAKITA-style coinages and English loans in technical and official texts.
- **Entry data:** coinage, loan, audience label.
- **Errors:** loan in formal writing; coinage in casual talk.
- **Teach and test:** register choice. Practice target (not the gate): appropriate choice in writing.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `focus-intonation` · B2 · pronunciation
- **Contrast:** raised pitch and stress on the focused word; list and continuation melodies.
- **Scoring:** recognition today; production scoring later.
- **Minimal-pair families:** same clause with different focus.
- **Teach and test:** which-word-is-stressed listening. Mastery: 80% identification.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `enclitic-stress-shift` · B2 · pronunciation
- **Contrast:** stress moves with -ni, -je, relative suffixes; phrase-like units hold stress.
- **Scoring:** transcript-only.
- **Minimal-pair families:** base versus suffixed form.
- **Teach and test:** read-aloud of suffixed forms. Practice feedback: stress shift in read-aloud (prosody scoring later); measurable now: hearing where stress falls in base and suffixed forms.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `argument-connectors` · B2 · phrasing
- **Situation:** essays and debate.
- **Frame by label:** zaidi ya hayo, hata hivyo, kwa upande mwingine, aidha, kwa hiyo.
- **Register boundary:** formal-neutral.
- **Teach and test:** essay paragraphs. Mastery: five connectors used correctly.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** contrasting ideas.
- **Frame by label:** ingawa, hata kama, licha ya, ilhali.
- **Register boundary:** ilhali formal.
- **Teach and test:** argument writing. Mastery: two concessions.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** group discussion.
- **Frame by label:** inviting views, building on others with subjunctive frames.
- **Register boundary:** titles with elders and officials.
- **Teach and test:** moderated discussion simulation. Mastery: invites and links contributions.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** uncertain claims.
- **Frame by label:** labda, huenda (from `ability-permission-possibility`), inaonekana, kwa ninavyojua, -nge- tentative.
- **Register boundary:** over-hedging is fine socially.
- **Teach and test:** rewrite claims with hedges. Mastery: three hedge types.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group threads.
- **Frame by label:** linking, clarifying misunderstandings.
- **Register boundary:** code-switching common.
- **Teach and test:** thread task. Mastery: resolves a misunderstanding.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing while keeping face.
- **Frame by label:** partial agreement then contrast; hedges.
- **Register boundary:** age and status matter.
- **Teach and test:** debate role-play. Mastery: disagreement without face loss.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `reformulating` · B2 · phrasing
- **Situation:** clearing misunderstandings.
- **Frame by label:** yaani, kwa maneno mengine, ninamaanisha.
- **Register boundary:** neutral.
- **Teach and test:** restate tasks. Mastery: two reformulations.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on detailed arguments.
- **Frame by label:** reported speech, argument connectors.
- **Register boundary:** neutral to formal.
- **Teach and test:** mediate a talk. Mastery: all main arguments relayed.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** KCSE- and NECTA-style essays, speeches.
- **Frame by label:** introduction, body, conclusion formulas.
- **Register boundary:** school essay conventions.
- **Teach and test:** essay. Mastery: clear three-part structure.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb-noun pairs.
- **Frame by label:** each collocation as a unit (e.g. take a decision type), from the lemma list's co-occurrence data.
- **Register boundary:** neutral.
- **Teach and test:** collocation choice items. Mastery: 80% correct.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, minutes (kumbukumbu), official email.
- **Frame by label:** minute headings, passive, formal formulas.
- **Register boundary:** formal; English mixing avoided.
- **Teach and test:** write minutes from a template. Mastery: correct format.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `sheng-awareness` · B2 · register
- **Situation:** Nairobi youth media.
- **Frame by label:** Swahili grammar with mixed lexicon; fast change.
- **Register boundary:** recognition only; never graded for production.
- **Teach and test:** clip recognition. Mastery: identifies Sheng and gets the gist.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `kenyan-tanzanian-lexical-differences` · B2 · register
- **Situation:** reading and hearing both varieties.
- **Frame by label:** paired items, amba- preference, -ngeli-.
- **Register boundary:** both accepted; content labels the country.
- **Teach and test:** match pairs. Mastery: recognition.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `code-switching-awareness` · B2 · register
- **Situation:** talk shows, chats, offices.
- **Frame by label:** English insertions, Swahili grammar on English stems.
- **Register boundary:** not in formal writing.
- **Teach and test:** decide appropriateness. Mastery: recognition and judgement.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

### C1

#### `stylistic-relative-choice` · C1 · grammar
- **Form:** amba-, infixed and general relatives side by side.
- **Meaning and use:** choosing by genre (proverb, news, speech), variety (Kenyan amba- preference) and tense (-me- needs amba-).
- **Typical errors:** amba- everywhere in formal Tanzanian prose (accepted, stylistically flat).
- **Teach and test:** rewrite tasks across genres; production of the general relative. Mastery: genre-appropriate choice in essays.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `nominalisation-academic` · C1 · grammar
- **Form:** deverbal and abstract nouns, ku- nouns, connective chains.
- **Meaning and use:** academic and official prose.
- **Typical errors:** long connective chains with wrong agreement.
- **Teach and test:** convert verbal to nominal style. Mastery: correct concord in nominal chains.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `impersonal-passive-formal` · C1 · grammar
- **Form:** passive and stative impersonal frames (it is said, reported, possible).
- **Meaning and use:** formal reporting and hedging.
- **Typical errors:** agreement class of the impersonal subject.
- **Teach and test:** news paraphrase. Mastery: three impersonal frames.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `mixed-hypotheticals` · C1 · grammar
- **Form:** -nge-, -ngali-, -ki-, -sipo- across clauses with different time reference.
- **Meaning and use:** wishes, regrets, layered conditions.
- **Typical errors:** time mismatch.
- **Teach and test:** complex scenario writing. Mastery: correct combinations.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `a-tense-and-literary-tam` · C1 · grammar
- **Form:** -a- general present (with prefix coalescence), extended -ka-, hu- in proverbs, historic present; persistive -ngali- (still) recognised in literary prose.
- **Meaning and use:** literary and broadcast narrative.
- **Typical errors:** misreading -a- forms as -na-.
- **Teach and test:** literary excerpt analysis (from licensed or PD texts). Mastery: identifies tense use and effect.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `concord-tracking-in-long-text` · C1 · grammar
- **Form:** concords, referential demonstratives (-o), relative particles as anaphors.
- **Meaning and use:** clear reference in long sentences.
- **Typical errors:** losing class agreement across clauses.
- **Teach and test:** long-sentence production and error spotting. Mastery: 8 of 10 correct in concord error-spotting and repair items over multi-clause sentences; 300-word essays are lesson-only practice.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `emphasis-and-contrast` · C1 · grammar
- **Form:** emphatic pronouns, -enyewe, -o -ote, ndi-, word order.
- **Meaning and use:** precise contrast.
- **Typical errors:** stacking devices redundantly.
- **Teach and test:** contrastive rewriting. Mastery: appropriate device choice.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `academic-lexicon` · C1 · vocabulary
- **Scope and size:** about 600 lemmas of academic and specialised writing, rank band 5,001–8,000 plus domain lists.
- **Entry data:** coinage or loan, register.
- **Errors:** loan where coinage is expected.
- **Teach and test:** academic reading. Practice target (not the gate): reads a university-level text with a glossary only.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope and size:** about 150 methali, misemo and vitendawili, taken from attested PD sources (Taylor 1891 and Velten 1907 for proverbs; Steere 1870 is tales [V-doc `african-creole.md` §1.1–1.2]) or licensed corpora, never authored; respell 1891 and 1907 texts to the standard, and check modern currency against the FineWeb-2 counts before teaching (a PD collection says nothing about which proverbs are current).
- **Entry data:** source, literal gloss, meaning, typical shortened allusion.
- **Errors:** literal interpretation.
- **Teach and test:** meaning-choice; completion of a known proverb's second half. Practice target (not the gate): understands 100 proverbs.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `synonym-precision` · C1 · vocabulary
- **Scope and size:** near-synonym sets across Bantu, Arabic and English origins.
- **Entry data:** set id, register, connotation.
- **Errors:** register mismatch.
- **Teach and test:** best-word choice. Practice target (not the gate): 80% correct.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `ideophones` · C1 · vocabulary
- **Scope and size:** about 50 frequent ideophones of storytelling and speech.
- **Entry data:** associated verb or adjective, expressive lengthening.
- **Errors:** using them in formal writing.
- **Teach and test:** recognition in stories. Practice target (not the gate): recognition of 40.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `urban-slang` · C1 · vocabulary
- **Scope and size:** current slang, refreshed yearly; recognition.
- **Entry data:** country, date attested, source clip.
- **Errors:** using dated slang.
- **Teach and test:** clip comprehension. Practice target (not the gate): recognition.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, doubt, emphasis; expressive vowel lengthening.
- **Scoring:** recognition today.
- **Minimal-pair families:** same utterance, different attitude.
- **Teach and test:** attitude identification. Mastery: 80% identification.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `fast-colloquial-speech` · C1 · pronunciation
- **Contrast:** overlap, heavy reduction.
- **Scoring:** dictation and comprehension.
- **Minimal-pair families:** n/a.
- **Teach and test:** talk-show clips. Mastery: follows fast speech.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** extended argument.
- **Frame by label:** argument structure, rebuttal moves, proverbs as support.
- **Register boundary:** respect titles maintained.
- **Teach and test:** debate. Mastery: scene rubric: a claim, a reason and one rebuttal move present.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining to outsiders.
- **Frame by label:** proverb explanation pattern (literal, meaning, use).
- **Register boundary:** neutral.
- **Teach and test:** explain three references. Mastery: clear explanations.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** conversation.
- **Frame by label:** idioms in flow.
- **Register boundary:** avoid in formal writing.
- **Teach and test:** conversation scoring. Mastery: a taught idiom used correctly in a scene, judged by the correct-use check (right idiom, right situation) on two items.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** indirect criticism.
- **Frame by label:** understatement, eti scepticism, praise-as-criticism.
- **Register boundary:** context dependent.
- **Teach and test:** detect irony in clips. Mastery: 80% detection.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding a group.
- **Frame by label:** open questions, summarising moves.
- **Register boundary:** formal meetings use titles.
- **Teach and test:** chairing simulation. Mastery: scene rubric: one summarising move and one open question present.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** oral tales and anecdotes.
- **Frame by label:** opening and closing formulas (paukwa / pakawa call and response, recognition), audience responses.
- **Register boundary:** traditional formulas for tales, not anecdotes.
- **Teach and test:** tell a PD tale retold in own words. Mastery: uses opening and closing conventions.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining long sources.
- **Frame by label:** reported speech, comparison connectors.
- **Register boundary:** formal.
- **Teach and test:** synthesis writing. Mastery: the main point of each of two sources stated correctly (checked against a key).
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** comedy, banter.
- **Frame by label:** puns, double meanings, class-shift humour.
- **Register boundary:** some humour is crude.
- **Teach and test:** explain the joke. Mastery: explains 3 of 5.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long writing.
- **Frame by label:** connectors, reference by concord, paragraphing.
- **Register boundary:** formal.
- **Teach and test:** essay scoring. Mastery: 8 of 10 correct in connector and reference choice items; 400-word texts are lesson-only practice.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `register-switching` · C1 · register
- **Situation:** moving between standard, colloquial and mixed speech.
- **Frame by label:** register markers by level.
- **Register boundary:** audience-led.
- **Teach and test:** rewrite for audiences. Mastery: 8 of 10 correct register choices for a stated audience, plus one scene where the correct-use check matches the target register.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `online-tone-and-register` · C1 · register
- **Situation:** platforms and audiences.
- **Frame by label:** tone markers, emoji conventions, code-switching.
- **Register boundary:** platform-led.
- **Teach and test:** adapt a post. Mastery: 8 of 10 correct tone choices for a stated platform and audience.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults and taboo words in media.
- **Frame by label:** strength scale, euphemism links to B1.
- **Register boundary:** recognition only; never produced in content.
- **Teach and test:** strength rating. Mastery: recognition.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** novel, short story, column, editorial.
- **Frame by label:** genre markers.
- **Register boundary:** written.
- **Teach and test:** genre identification. Mastery: identifies register features.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `religious-and-coastal-formulas` · C1 · register
- **Situation:** everyday speech with religious formulas.
- **Frame by label:** inshallah, alhamdulillahi and the other God-willing and thanks-be-to-God formulas (citation labels).
- **Register boundary:** used by Muslims and Christians alike in many contexts; coastal politeness style.
- **Teach and test:** formula-to-situation matching. Mastery: 9 of 10 correct formula-to-situation matches, and one formula used correctly in a scene.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

### C2

#### `classical-and-poetic-morphology` · C2 · grammar
- **Form:** older pronoun and tense forms, northern dialect features, poetic licence in utenzi, shairi and taarab; Ajami (Arabic-script) manuscripts as background.
- **Meaning and use:** recognition and analysis, not production.
- **Typical errors:** reading poetic forms as errors.
- **Teach and test:** analysis of PD verse. Mastery: glosses older forms.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `dialect-morphology-recognition` · C2 · grammar
- **Form:** Kiunguja, Kimvita, Kiamu, Congolese, Ugandan, up-country Kenyan forms.
- **Meaning and use:** recognition.
- **Typical errors:** treating dialect forms as mistakes.
- **Teach and test:** dialect identification. Mastery: recognition.
- **Evidence (R):** recognition only: identification day 1, meaning or label recall on a later day; both paths; no Say-it or scene production.

#### `fine-tam-choice` · C2 · grammar
- **Form:** -me-, -li-, -sha-, hu-, -a-, compound forms.
- **Meaning and use:** exact aspect and stance.
- **Typical errors:** default -li- under time pressure.
- **Teach and test:** tense-aspect choice items with stance glosses; timed writing as lesson-only practice. Mastery: 8 of 10 correct choices among -me-, -li-, -sha-, hu-, -a- and compound forms.
- **Evidence (G):** recognition day 1, recall on a later day, one productive use (typed, Say-it or scene correct-use check on the Form above); both paths.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope and size:** connotation sets.
- **Entry data:** connotation label.
- **Errors:** neutral word where loaded one is meant.
- **Teach and test:** nuance choice. Practice target (not the gate): 85% correct.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope and size:** rank band 8,001–12,000+ plus literary items.
- **Entry data:** source attestation.
- **Errors:** none systematic.
- **Teach and test:** literary reading. Practice target (not the gate): reads literary prose.
- **Evidence (V):** the words only: meaning recognition day 1, recall with class pair (nouns) on a later day; both paths.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** stress, pitch, timing for fine meaning.
- **Scoring:** later prosody scoring.
- **Minimal-pair families:** focus contrasts.
- **Teach and test:** presentations. Measurable now: identifying the meaning a prosodic contrast carries; production is practice until prosody scoring exists.
- **Evidence (P):** listening discrimination on two days; production is practice feedback until phoneme/prosody scoring; outside level-up (D8).

#### `regional-accents` · C2 · pronunciation
- **Contrast:** coastal, Zanzibari, up-country Kenyan, mainland Tanzanian, Ugandan, Congolese.
- **Scoring:** recognition.
- **Minimal-pair families:** n/a.
- **Teach and test:** accent clips. Mastery: gist questions right on clips of four of the six accents.
- **Evidence (R, P):** recognition only: identification on two days by listening; never scored for production; outside level-up (D8).

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to proverbs, songs, verse, politics.
- **Frame by label:** shortened proverb allusions.
- **Register boundary:** audience knowledge.
- **Teach and test:** explain allusions. Mastery: 7 of 10 allusions matched to their source proverb or reference.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `building-consensus` · C2 · phrasing
- **Situation:** complex discussions.
- **Frame by label:** consensus moves.
- **Register boundary:** formal.
- **Teach and test:** simulation. Mastery: scene rubric: two consensus moves (partial agreement, proposal of a common position) present.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysing texts.
- **Frame by label:** slant, register, irony analysis.
- **Register boundary:** academic.
- **Teach and test:** text analysis. Mastery: 8 of 10 correct on slant, register and irony identification items.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise qualification.
- **Frame by label:** degree adverbs, hedges.
- **Register boundary:** neutral.
- **Teach and test:** precision rewriting. Mastery: 8 of 10 correct degree-word choices.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reviews, reports, speeches, verse.
- **Frame by label:** shairi metre (16 syllables per line in the common form, split 8+8) and rhyme (vina, mizani as terms) (verify).
- **Register boundary:** genre.
- **Teach and test:** genre analysis. Mastery: 8 of 10 conventions identified.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** heated threads.
- **Frame by label:** de-escalation moves.
- **Register boundary:** platform-led.
- **Teach and test:** thread repair. Mastery: scene rubric: an acknowledging move and a de-escalating reformulation present, no face-threatening form.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** speaking under difficulty.
- **Frame by label:** reformulation, circumlocution.
- **Register boundary:** neutral.
- **Teach and test:** spontaneous talk. Mastery: scene rubric: two successful circumlocutions or reformulations for a withheld word.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what variation signals.
- **Frame by label:** Sheng, coastal, up-country, mixing.
- **Register boundary:** sensitive; avoid stereotyping.
- **Teach and test:** discussion. Mastery: 8 of 10 correct matches of a variety feature to what it signals.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** parliament, law, EAC.
- **Frame by label:** institutional formulas.
- **Register boundary:** formal.
- **Teach and test:** formal writing. Mastery: 8 of 10 correct institutional formula choices; formal writing is lesson-only practice.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating between communities.
- **Frame by label:** explaining differences.
- **Register boundary:** neutral.
- **Teach and test:** mediation simulation. Mastery: scene rubric: the difference stated for each side and one bridging explanation given.
- **Evidence (F):** situation-to-frame choice day 1, frame recall on a later day, one Say-it line or scene whose correct-use check matches the frame above; both paths.

---

## §3 Pronunciation, tone and phoneme notes

All [I] unless tagged; the map's §4 is the base [V-doc `docs/curriculum/sw.md` §4].

**Inventory.**
- **Vowels:** /a e i o u/; no length contrast (a double vowel is two syllables); no
  reduction in unstressed position (`five-vowels`, `vowel-sequences-and-glides`).
- **Consonants:** stops p t k, b d g (often implosive-like in coastal and standard speech;
  not taught, both accepted), affricates ch /tʃ/ and j /ɟ~dʒ/, fricatives f v s z sh h, and
  the Arabic-loan dh th gh kh /ð θ ɣ x/ (`loan-consonants-dh-th-gh-kh`); nasals m n ny
  ng' (`palatal-and-velar-nasals`); prenasalised mb nd ng nj nz (and mv) as single onsets
  except before a monosyllabic stem, where the nasal is syllabic and stressed (the mbwa and
  nchi types) (`prenasalised-consonants`); syllabic m, n in the class 1, 3, 18 prefixes and
  the class 9/10 nasal before monosyllabic stems (`syllabic-m-n`); l, tap or trill r
  (`r-l-distinction`); glides w y.
- **Prosody:** stress on the penultimate syllable, moving with suffixes and enclitics
  (`penultimate-stress`, `enclitic-stress-shift`). **No lexical tone** and no tone marks;
  nothing in this map is a tone concept. Intonation carries questions, focus and attitude.

**Hard contrasts per native language** (details per concept in §2 and map §5).
- **en:** final-vowel reduction (destroys -a/-e/-i grammar), approximant r, initial
  prenasalised clusters, gh/kh.
- **es:** near-ideal vowels; epenthetic e before initial mb/nd; Latin American s for th
  and z (z must stay voiced).
- **zh-Hans:** stress heard as tone; syllabic nasals and initial clusters; r/l and, for some
  speakers, n/l; pinyin letter values (x, q, c, z).
- **hi:** Roman-Hindi th/dh read as aspirates; retroflex t/d (intelligible); length habits.
- **pt-BR:** final e/o raising (merges subjunctive -e and negative -i), t/d palatalisation
  before i, back r, nasal vowels instead of prenasalised stops.
- **fr:** phrase-final stress; nasal vowels; u/ou spelling; uvular r.

**Connected speech:** vowel coalescence at prefix-stem boundaries, dropped ku- and
shortened tense markers in fast speech (`connected-speech`, `fast-colloquial-speech`).

**Intonation:** yes/no without je: raised pitch on the penultimate (stressed) syllable of
the last word, usually with a fall on the final syllable; a final rise is heard but is not
the reference contour (verify: Ashton 1944, Maw & Kelly 1975; recognition only until
checked; corrected in review, finding A5); falling for statements and question-word
questions; raised pitch on focus (`question-intonation`, `focus-intonation`,
`expressive-intonation`).

**Script–sound mapping:** near-phonemic Latin spelling, no diacritics; digraphs ch, sh,
ny, ng', dh, th, gh, kh; the apostrophe of ng' is meaningful and arrives as U+0027, U+2019
or U+02BC (§4.4) [V computed]; stress is not written.

**What ASR and TTS can do** [V-doc `launch-languages.md` §2.3, §4.1]:
- Whisper large-v3 on 40 FLEURS utterances: 33.4% WER, 7.0% CER (word errors are mostly
  segmentation of the long verb word; character accuracy is good). Azure `sw-KE`/`sw-TZ`,
  Google Chirp `sw`/`sw-KE`, AWS several locales, Deepgram Nova-3 `sw`.
- TTS: ElevenLabs, Azure, Google Chirp 3 HD `sw-KE`; MMS-TTS `swh` pre-commercial only.
- Consequence for scoring *(judgement)*: transcript-only scoring today should compare at
  the **character** level or after morpheme segmentation, not whole verb words, or a single
  wrong slot fails the whole word. ASR may silently normalise loan-consonant
  simplifications and r/l, so those cannot be scored from transcripts.
- Many vendor voices are `sw-KE`; reference audio for the standard should come from
  Tanzanian speakers where available, with Kenyan alternatives labelled.

**The pronunciation card must show:** the syllable split with the stressed syllable
marked, with a syllabic nasal before a monosyllabic stem as its own stressed syllable (the
mbwa, nchi and mtu types); the final vowel highlighted when it carries grammar; prenasalised clusters as one
onset; ng' and ny as single sounds; accepted variants (simplified loan consonants, Kenyan
forms) shown as accepted, never as errors.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: FineWeb-2 `swh_Latn` (licence checked today)

- **What:** the Swahili (individual language, `swh`) subset of Hugging Face's FineWeb-2,
  filtered and deduplicated Common Crawl text: **569,542,024 words in 1,206,300 documents**
  [V, dataset card table row `swh | Latn | Swahili (individual language)`].
- **Licence at the source (opened 9 December 2026):** the dataset card
  (https://huggingface.co/datasets/HuggingFaceFW/fineweb-2, raw `README.md`) has the
  metadata line `license: odc-by` and says: "The dataset is released under the **Open Data
  Commons Attribution License (ODC-By) v1.0** … The use of this dataset is also subject to
  CommonCrawl's Terms of Use." [V]
- **ODC-By 1.0** (https://opendatacommons.org/licenses/by/1-0/, opened today) [V]:
  - §3: "These rights explicitly include commercial use, and do not exclude any field of
    endeavour."
  - §2.4: the licence "does not cover any rights (other than Database Rights or in
    contract) in individual Contents contained in the Database".
  - §4.2: if You "Publicly Convey this Database, any Derivative Database …" You must "a. Do
    so only under the terms of this License; b. Include a copy of this License or its
    Uniform Resource Identifier (URI) …".
  - §4.3: "Creating and Using a Produced Work does not require the notice in Section 4.2.
    However, if you Publicly Use a Produced Work, You must include a notice …", with the
    example "Contains information from DATABASE NAME which is made available under the ODC
    Attribution License."
  - §4.4: "You may not impose any further restrictions on the exercise of the rights
    granted or affirmed under this License."
- **Common Crawl Terms of Use** (https://commoncrawl.org/terms-of-use, opened today) [V]:
  "BY USING THE CRAWLED CONTENT, YOU AGREE TO RESPECT THE COPYRIGHTS AND OTHER APPLICABLE
  RIGHTS OF THIRD PARTIES IN AND TO THE MATERIAL CONTAINED THEREIN", and "CC strongly
  recommends that you obtain the advice of legal counsel before making any use, including
  commercial use".
- **Reading** *(judgement, not legal advice)*: ODC-By clears commercial use of the
  database with attribution. The underlying web pages keep their own copyright (§2.4, CC
  ToU), so Okiri must **never ship or show FineWeb-2 text**; word and lemma counts are
  facts about the text, and a lemma rank table reproduces no page. This is the same
  position `vocabulary-frequency-plan.md` §1.2 takes for facts [V-doc]. Lawyer check as in
  that file's §1.5, plus: do ODC-By §4.2 notices suffice for a bundled table derived from
  crawled third-party text?
- **Verdict: cleared for commercial use with attribution**, subject to the lawyer check.
  Matches the choice already made in `launch-languages.md` §4.1 [V-doc].

### 4.2 Companions and fallback

| Resource | Licence (status) | Role |
|---|---|---|
| FLEURS `sw_ke` transcripts | CC BY 4.0 [V, dataset card `license: cc-by-4.0`] | Small read-speech cross-check; attribution only |
| Common Voice `sw` sentences | CC0 [V-doc `launch-languages.md` §4.1]; the dataset now ships via Mozilla Data Collective [V, HF card notice] | Cross-check; re-confirm the licence on Mozilla Data Collective before use |
| Okiri clip-pool transcripts (YouTube captions of feed clips) | Okiri's own counts; storage terms open (`vocabulary-frequency-plan.md` §1.3.4) [V-doc] | Long-term spoken re-weighting: FineWeb-2 is written web text |
| Swahili Wikipedia | CC BY-SA [V-doc] | Server-side only; if merged into a shipped table the table becomes CC BY-SA. Not used for the shipped table *(judgement)* |
| Leipzig Corpora Collection | **Not cleared.** Download page behind an anti-bot challenge; `swa_newscrawl_2011_10K` tarball downloads but contains no licence file [V] | None until the licence is read at the source |
| Helsinki Corpus of Swahili 2.0 | Annotated: CLARIN ACA+NC; commercial via ELRA-W0119 [V-doc `sw.md` §3, 7 Dec] | **The fallback that would clear a lemmatised reference:** buy the ELRA commercial licence. Without it, not even internal checking (NC restricts use, not only sharing) |
| FrequencyWords | No Swahili list (`content/2018/sw/sw_50k.txt` 404) [V] | None |
| wordfreq | Swahili absent from the README's language table [V] | None |

**Fallback if FineWeb-2 is withdrawn or its terms change:** FLEURS + Common Voice +
clip-pool counts (all clear, but small and read-speech heavy), then HCS 2.0 under an ELRA
commercial licence.

### 4.3 Lemmatiser and segmenter

- **Segmenter:** Unicode word tokenisation on letters with an internal apostrophe allowed
  (for ng'); numbers, URLs and e-mail removed. Okiri code; no third-party licence.
- **Lemmatiser:** Okiri's own rule-based stripper (LX-8, not written yet) [V-doc
  `launch-languages.md` §4.1]: strips subject prefix, negative prefix, tense/aspect marker,
  relative particle, object marker and the final vowel; reduces transparent passive,
  applicative and reciprocal extensions to the base verb; keeps lexicalised extended stems
  as their own lemmas (map §3 rules [V-doc]). Nouns: singular with class prefix as lemma,
  plurals mapped by class pair. Okiri-owned code, no licence constraint.
- **No open, commercially licensed Swahili lemmatiser is known to me** [I]; the only
  search made today was one guessed Universal Dependencies URL (404) [V], and I know of no
  UD Swahili treebank [I]. SWATWOL/SALAMA (Hurskainen) is the reference analyser behind HCS, not openly
  licensed [I].
- **Quality check:** the top 2,000 lemmas checked by two AI reviewers against TUKI
  headwords (consulted, not copied: all rights reserved [V-doc map §3]).

### 4.4 Measured today on one FineWeb-2 shard [V computed]

File: `data/swh_Latn/test/000_00000.parquet` (12,669 documents), lower-cased NFC tokens
of letters with internal apostrophes; script kept in the session scratchpad.
- 5,114,265 tokens; 224,008 word-form types; 55.7% of types occur once. Reviewer B
  recounted the same shard independently (5.12M tokens, top-1,000 coverage 64.8%, apostrophe
  counts 2,198 / 2,477 / 4): within 0.2 points, differences from tokenisation [V computed,
  `docs/curriculum/reviews/sw.md` B9].
- **Word-form coverage:** top 1,000 forms 65.0%, 2,000 73.6%, 5,000 82.4%, 10,000 87.4%;
  90% of tokens needs 15,505 forms, 95% needs 46,826. For comparison, French **lemmas**
  reach 88.5% at 1,000 (`vocabulary-frequency-plan.md` §3.7) [V-doc]. Agglutination
  scatters forms, so form counts cannot set level targets: **lemmatise first** (map §3).
- **Apostrophe in ng':** U+0027 2,190 tokens, U+2019 2,442, U+02BC 1: normalise all three.
- **Domains:** top hosts are forums, Kenyan and Tanzanian news, DW, BBC, UN News, Wikipedia,
  and `sw.airbnb.com` (435 documents: template text, likely machine-translated) — filter
  it. Religious-looking hosts were 1.1% of documents in this shard (filter anyway, as
  `launch-languages.md` §4.1 asks).

### 4.5 Normalisation

- NFC; lower-case for counting, proper nouns tagged and excluded from bands.
- ng' apostrophe variants → U+0027 for storage; grader accepts all three.
- Spelling variants merged under the standard headword with a variant tag: Kenyan forms
  (e.g. the nyinyi/ninyi pronoun pair), simplified loan-consonant spellings (z/dh, s/th,
  g/gh, h/kh) and chat spellings.
- Locative -ni and attached -je/-pi stripped to the base lemma; na-fused pronouns split
  into na + pronoun.
- Each lemma carries: class pair (nouns), origin tag (Bantu, Arabic, English, other),
  Kenyan/Tanzanian label, Sheng flag (excluded from A1–B1 bands).
- Filter hosts: machine-translated templates (`sw.airbnb.com` and similar), scripture
  sites; deduplicate boilerplate lines.

### 4.6 Rank bands per level

Cumulative receptive targets from the map (§3, planning numbers) mapped to lemma rank
bands as in `vocabulary-frequency-plan.md` §3.7:

| Level | Cumulative lemmas | Rank band owned |
|---|---|---|
| A1 | ~1,000 | 1–1,000 |
| A2 | ~2,000 | 1,001–2,000 |
| B1 | ~3,000 | 2,001–3,000 |
| B2 | ~5,000 | 3,001–5,000 |
| C1 | ~8,000+ | 5,001–8,000 |
| C2 | ~12,000+ | 8,001–12,000 |

Coverage at each band is unknown until the lemmatiser exists; re-set the targets once it
is measured. Survival vocabulary (Swahili time, greetings, mobile money, transport terms)
is taught at its concept's level whatever its rank.

### 4.7 The share-alike consequence

- **ODC-By is not share-alike** for Okiri's own content: lessons ordered by frequency,
  glosses, examples and code are Produced Works or unrelated, and stay proprietary. If
  frequency information is publicly used (a rank shown in the app), §4.3 asks for a notice
  ("Contains information from FineWeb-2 … ODC Attribution License") in About → Credits.
- **A bundled rank table is treated as a Derivative Database** *(judgement)*. Under
  ODC-By's definitions a table of counts produced by querying the database can also be read
  as a Produced Work, which needs only the §4.3 notice; the lawyer question (§5.4) asks which
  reading holds. Until then, the cautious reading: if it ships in the app, §4.2 requires
  conveying it "only under the terms of this License" (ODC-By), with the licence URI in the
  file and the docs, and §4.4 forbids further restrictions. Ship it as a separate file under
  ODC-By and keep glosses in a separate file. Publishing it DRM-free at a public URL is
  optional good practice, not an ODC-By obligation (ODC-By has no technological-measures
  clause; that requirement belongs to CC BY-SA case B in `vocabulary-frequency-plan.md`
  §1.2).
- **Server-only use** (ranks held in Supabase, clients get "teach next") conveys nothing
  and needs only attribution as good practice.
- **Do not merge** CC BY-SA sources (Wikipedia) into the shipped table, or it becomes
  CC BY-SA.

---

## §5 Open questions and owner decisions

1. **The 9 December additions** need reviewer confirmation, especially the answer-polarity
   rule in `yes-no-answers-and-tags` and the B1 placement of `everyday-euphemisms-and-taboo`.
2. **`docs/curriculum/README.md` index row for sw** still says 211 (51/40/39/36/28/17); it
   should read 51/46/41/37/28/17 = 220. Not edited here (outside this session's files): to the
   README's owner, together with the sw recognition-only list (§1) for the README's
   recognition-only section.
3. **HCS 2.0:** the map's §3 said "use for internal checking", which conflicts with the
   NonCommercial licence; corrected in the map today to "not used without the ELRA
   commercial licence". Owner decision: buy ELRA-W0119 or drop HCS.
4. **Lawyer check** on ODC-By for a bundled table derived from crawled third-party text: is the
   table a Derivative Database (§4.2 notice and ODC-By terms) or a Produced Work (§4.3 notice
   only), and are those notices enough given Common Crawl's Terms of Use?
5. **Lemma rules for extended verbs** (map §6.9) must be decided before targets are enforced.
6. **Transcript scoring granularity:** character- or morpheme-level comparison (§3) needs an
   engineering decision.
7. **Leipzig licence** to be read at the source by a human (anti-bot page).
8. Carried from the map §6: -li-/-me- order, copula omission, Kenyan acceptance list,
   implosive and aspiration claims, conjoined-noun concord default (days of the week settled
   in review).
9. **FE-21 exemption** from the one-productive-use rule for the four recognition-only grammar
   concepts (§1), as for the other maps in `docs/curriculum/README.md`.
10. **Question intonation** (`question-intonation`, A5): the penultimate-peak description is
    [I]; check Ashton 1944 and Maw & Kelly 1975 before any pitch scoring.
11. **Common Voice `sw` licence** to be re-confirmed on Mozilla Data Collective.

---

## §6 Sources

Opened today, 9 December 2026 [V]:
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2 (raw
  `README.md`); shard https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/resolve/main/data/swh_Latn/test/000_00000.parquet
- ODC-By 1.0: https://opendatacommons.org/licenses/by/1-0/
- Common Crawl Terms of Use: https://commoncrawl.org/terms-of-use
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs (raw `README.md`)
- Common Voice 17.0 card (notice of move to Mozilla Data Collective):
  https://huggingface.co/datasets/mozilla-foundation/common_voice_17_0
- Leipzig: https://wortschatz.uni-leipzig.de/en/download/Swahili (anti-bot page) and
  https://downloads.wortschatz-leipzig.de/corpora/swa_newscrawl_2011_10K.tar.gz
- FrequencyWords: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/sw/sw_50k.txt (404)
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md
- UD guess: https://raw.githubusercontent.com/UniversalDependencies/UD_Swahili-Ref/master/README.md (404)

Okiri documents [V-doc]: `docs/curriculum/sw.md`, `docs/curriculum/can-do.md`,
`docs/curriculum/README.md`, `docs/curriculum/notes/README.md`, `docs/launch-languages.md`
(§2.3, §4.1), `docs/vocabulary-frequency-plan.md` (§1, §3.7),
`docs/content-sources/by-language/african-creole.md` (§1).

Reference grammars and dictionaries (not read for this file, [I]; full entries in the map
§7): Mohamed 2001; Ashton 1944; Thompson & Schleicher 2001; Contini-Morava 1994; TUKI 2004;
KICD, TIE and KNEC syllabi; Steere 1870 (PD tales), Taylor 1891 and Velten 1907 (PD proverb
and text sources); Maw & Kelly 1975 (intonation, cited in review).
