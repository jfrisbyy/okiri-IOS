# isiZulu (zu): teaching notes, completeness check and frequency plan

**Status:** author draft for session 8 (languages B) of the 24-hour push, 9 December 2026.
AI-written; no native-speaker review is assumed or promised. Two independent AI reviewer
passes and their resolution are in `docs/curriculum/reviews/zu.md`. **Resolver revision (9 Dec
2026):** both reviews applied as logged there (forms corrected in about 25 blocks, the feed path
and mastery evidence brought in line with `MasteryRule`, `exclusive-ka-not-yet` moved to B1, the
frequency plan given an African Storybook low-band companion, a residual-lemma rule and a full
credit string).

**Variety taught** (from the map, `docs/curriculum/zu.md` header): standard isiZulu, the
written standard of schools (CAPS), Isolezwe, Ilanga, SABC Izindaba and Ukhozi FM, spelled by
the PanSALB isiZulu spelling and orthography rules (revised 2023). Urban Durban and Gauteng
isiZulu with English mixing, and English numbers, prices and clock times in speech, are
accepted in grading and labelled. Iscamtho, youth slang, hlonipha avoidance vocabulary and
regional accents are recognition only. Zimbabwean (Northern) Ndebele is recognised at C2 as a
closely related, largely mutually intelligible separate language, not as an isiZulu accent.
isiXhosa and isiNdebele (South African and Zimbabwean) are not taught.

**What was verified today (9 December 2026).**
- The map passes `validate.py` after this session's eighteen additions: **215 concepts, 197
  counted for level-up** [V computed, `python3 docs/curriculum/validate.py docs/curriculum/zu.md`].
- The SADiLaR repository records for the **NCHLT isiZulu Text Corpora**, **NCHLT isiZulu
  Annotated Text Corpora**, **NCHLT isiZulu Lemmatiser**, **NCHLT isiZulu POS and Lemma
  annotated corpus** and **Morphologically annotated corpus for isiZulu** were opened and
  their licence fields read (§4.1, §6) [V].
- `corpora.nchlt.zu.zip` (14,032,245 bytes) and `lemmatiser.nchlt.zu.zip` (1,996,509 bytes)
  were downloaded; both README licence sections and the corpus file header were read, and
  the clean corpus was counted (§4.4) [V, V computed].
- The Creative Commons Attribution 2.5 South Africa legal code was opened and §3 and §4 read
  [V]. The ZulMorph 1.0.5 package metadata on PyPI was opened: it carries the Apache 2.0
  licence text with "Copyright 2025 Laurette Pretorius, Sonja Bosch" [V].
- The FineWeb-2 dataset card (`license: odc-by`; "released under the Open Data Commons
  Attribution License (ODC-By) v1.0 … also subject to CommonCrawl's Terms of Use"; a
  `zul_Latn` config) and the FLEURS dataset card (`license: cc-by-4.0`) were opened [V].
- Not reachable today: the Leipzig Corpora Collection Zulu download page (anti-bot
  challenge page, 4,375 bytes) [V]; FrequencyWords (`content/2018/zu/zu_50k.txt` returned
  HTTP 429, and the GitHub API is not enabled for this session) [V]. wordfreq's README does
  not list Zulu [V].

**Evidence tags.** [V] opened today at a source in §6; [V computed] computed today from a
named file; [V-doc] from an Okiri document (named); [V-att] a form the map records as attested
in FLEURS `zu_za` or in Isolezwe or Ilanga headlines (the map's 8 December reading, carried
here as [V-doc `zu.md`]); [I] my knowledge, unchecked; *(judgement)* a placement or policy
choice. **Every grammar, usage, tone and error claim in §2 and §3 is [I] unless tagged
otherwise**: no reference grammar (Poulos and Msimang 1998, Doke, *Complete Zulu*) was read
at inventory level for this file, as for the map.

**No invented isiZulu sentences.** Forms below are morphemes, concords, affixes, particles,
function words and single citation forms, used as labels (`can-do.md` §3). Where the map
names a fixed formula, this file refers to it by label and does not extend it.

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks the eighteen concepts added
to the map today (map header, "Revision (9 Dec 2026, session 8)").

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | be, there is, location | `copulative-ngu-yi`, `existential-kukhona-akukho`, `having-na`, `copulative-tenses-zu`, added: `descriptive-copulative-zu` | No verb "to be" in the present: identifying ngu-/yi-, descriptive copulatives (concord + adjective or relative stem) and the se- locative copulative were missing as a unit |
| G2 | Nominal marking | `noun-classes-intro-zu`, `noun-classes-full-zu`, `augment-and-vocative-zu`, `class-agreement-zu`, `adjectives-concord-intro`, `relative-stems-zu`, `loanword-adaptation-zu` | No articles, case or gender; the initial vowel (augment) and object-concord doubling carry some definiteness and specificity (`augment-and-vocative-zu`, `subject-inversion-and-topic-zu`) |
| G3 | Pronouns, pro-drop | `personal-pronouns-zu`, `class-pronouns-zu`, `possessive-pronouns-zu`, `demonstratives-zu`, `reflexive-zi`, `subject-concords-zu` | Pro-drop through the subject concord; reflexive -zi- is a verb prefix |
| G4 | Verb agreement | `subject-concords-zu`, `class-agreement-zu`, `object-concords-zu` | Subject and object agreement by person and class |
| G5 | Present | `present-tense-ya-long-form` | The long/short (disjoint/conjoint) alternation is the isiZulu-specific load |
| G6 | Past / perfective | `recent-past-ile`, `remote-past-a`, `negative-past-and-future`, `narrative-consecutive-zu` | |
| G7 | Future | `future-zo`, `remote-future-yo`, `negative-past-and-future` | |
| G8 | Aspect | `aspect-sa-se`, `past-continuous-be`, `compound-tenses-intro-zu`, `exclusive-ka-not-yet` (B1 since 9 Dec), `negative-past-and-future` (-kaze 'never, ever'), `fine-mood-and-aspect-choice-zu`, added: `auxiliary-deficient-verbs-zu` | Habitual and repetitive meaning is carried by deficient verbs (-vame, -hlale, -phinde), which were missing |
| G9 | Negation | `negation-present-a-i`, `negative-past-and-future` (incl. -zange, -kaze, 'not yet' chunk), `negative-relative-and-participial`, `negative-moods-full`, `exclusive-ka-not-yet`, added: `negative-indefinites-zu` | Nobody, nothing and never (the augmentless noun after a negative, lutho, neze) were missing |
| G10 | Questions | `yes-no-questions-zu`, `question-words-zu`, `question-intonation` | Tags na, yini, angithi in `yes-no-questions-zu`; indirect questions with ukuthi in `reported-speech-zu` |
| G11 | Imperatives, hortatives | `imperative-zu`, `subjunctive-zu` (masi-), `polite-requests`, `negative-moods-full`, added: `prohibitions-musa-zu` | "Don't" existed only at B2; added at A2 |
| G12 | Modality | `potential-nga` (can, may, ability with -azi), `obligation-kufanele`, `infinitive-uku` (want, like), `conditional-uma-ngabe` | Desire through -funa and -fisa (`hopes-plans-ambitions`) |
| G13 | Comparison | `comparison-kuno`, `superlative-zu`, added: `similarity-njenga-zu` | Equality and likeness were missing |
| G14 | Quantity | `numbers-with-nouns-zu`, `numbers-time`, `quantifiers-onke-nye`, added: `numerals-above-five-and-ordinals-zu` | No classifiers; numbers above five are nouns, and ordinals use the possessive; English numbers in speech are accepted |
| G15 | Space, motion | `locative-e-ini`, `locative-ku-people`, `directions-vocab`, `descriptive-copulative-zu` (se-), added: `locative-adverbs-kwa-zu`, `instrumental-nga-zu` | Motion verbs (-ya, -vela, -buya) take the same locative; the applicative adds direction (`applicative-el`) |
| G16 | Time | `numbers-time`, `days-months-seasons`, `time-clauses-uma-lapho`, `sequencing-a-story`, added: `duration-and-frequency-zu` | Frequency and duration (njalo, ka- + numeral, kusukela) were missing |
| G17 | Coordination | `conjunctions-na-futhi-kodwa`, `everyday-connectors` | |
| G18 | Adverbial clauses | `time-clauses-uma-lapho`, `participial-mood-zu`, `purpose-and-result-zu`, `concessive-clauses-zu`, `cause-and-consequence` | |
| G19 | Relatives | `relative-stems-zu`, `relative-clauses-zu` (incl. relative + na- 'who has'), `negative-relative-and-participial`, added: `oblique-and-possessive-relatives-zu` | Object, locative and possessor (whose) relatives with resumptive concords were missing |
| G20 | Complements, reported speech | `reported-speech-zu`, `subjunctive-zu` (complement after -funa ukuthi) | -thi as quotative and ukuthi as complementiser |
| G21 | Conditionals | `conditional-uma-ngabe`, `fine-mood-and-aspect-choice-zu` | Real: uma / uma ngabe + participial. Counterfactual: ukube in the if-clause, ngabe + compound past or potential in the main clause (resolver fix: ukube was missing). ngabe alone = perhaps |
| G22 | Voice, valency | `passive-w`, `passive-agent-ngu`, `applicative-el`, `causative-is`, `reciprocal-an`, `stative-ek`, `extension-stacking`, `verb-extension-families`, added: `reversive-and-other-extensions-zu` | Reversive -ulul- was missing |
| G23 | Mood | `subjunctive-zu`, `participial-mood-zu`, `potential-nga`, `negative-moods-full` | No grammatical evidential; hearsay through kuthiwa (`passive-w`) and kusho (`reported-speech-zu`) |
| G24 | Non-finite forms | `infinitive-uku`, `participial-mood-zu`, added: `auxiliary-deficient-verbs-zu` | No serial verbs as such; deficient verbs plus a participial or subjunctive complement fill that role |
| G25 | Information structure | `emphasis-and-clefts-zu`, `headline-syntax-zu`, `present-tense-ya-long-form` (conjoint/disjoint), added: `subject-inversion-and-topic-zu` | Subject inversion with ku- and object-concord doubling needed a B1 home before the C1 clefts |
| G26 | Word formation | `word-building`, `verb-extension-families`, `ideophones-zu`, `loanword-adaptation-zu`, added: `reduplication-zu`, `diminutive-and-feminine-suffixes-zu` | Reduplication and -ana/-kazi were missing |
| G27 | Discourse particles | `spoken-fillers`, added: `discourse-particles-zu` | -ke, phela, nje, impela had only a phrasing mention |
| G28 | Cohesion, reference | `written-cohesion`, `class-pronouns-zu`, `demonstratives-zu` (second position for anaphora), `relaying-detailed-arguments` | Class concords track referents across sentences |
| G29 | Honorific morphology | N/A as dedicated morphology. Respect is carried by the plural of respect (`respect-plural-address`), kin terms (`kin-and-respect-address-zu`), hlonipha (`hlonipha-respect-basics`, `hlonipha-avoidance-recognition`) and clan names (`clan-names-izithakazelo`) | The plural of respect is grammatical in form (2pl concords) but not a separate paradigm |
| G30 | Literary, archaic | `archaic-and-literary-forms-zu`, `izibongo-and-poetic-language`, `literary-and-journalistic-register` | Disjunctive older spellings and Bible-era forms (recognition) |

### Pronunciation (P)

| # | Area | Covered by |
|---|---|---|
| P1 | Segments, hard contrasts | `clicks-c-q-x`, `click-variants-zu`, `lateral-fricatives-hl-dl`, `aspiration-p-ph-t-th-k-kh`, `implosive-b-vs-bh`, `five-vowels-zu`, added: `syllabic-nasals-and-prenasalised-zu` |
| P2 | Stress, length, tone | `penultimate-stress-zu`, `tone-awareness-zu`, `tone-pairs-recognition`, `prosody-for-precision` |
| P3 | Connected speech | `connected-speech-zu` (coalescence, elision); coalescence also inside `having-na`, `possessive-concord-of`, `instrumental-nga-zu` |
| P4 | Intonation | `question-intonation`, `intonation-for-meaning-zu`, `expressive-intonation` |
| P5 | Script–sound, reading aloud | `alphabet-and-spelling-aloud`, added: `word-division-and-spelling-zu` (reading long conjunctive words) |
| P6 | Regional accents | `kzn-and-gauteng-accent-recognition`, `regional-accents` |

### Vocabulary (V)

| # | Area | Covered by |
|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 shared ids used at their default levels [V-doc map "Shared ids"] |
| V2 | Cumulative lemma targets | Map "Vocabulary targets per level": ~1,000 / 2,000 / 3,000 / 5,000 / 7,000+ / 10,000+ (planning numbers); rank bands in §4.6 |
| V3 | Word formation, collocation | `word-building`, `verb-extension-families`, `verb-noun-collocations`, `reduplication-zu`, `diminutive-and-feminine-suffixes-zu`, `loanword-adaptation-zu` |
| V4 | Culture-bound vocabulary | `family-vocab`, `kin-and-respect-address-zu`, `ceremony-and-custom-vocab-zu` (ilobolo, umemulo, funerals, amadlozi), `traditional-authority-register`, `clan-names-izithakazelo`, `nature-and-animals-vocab` (cattle), `ideophones-zu` |

### Register (R)

| # | Area | Covered by |
|---|---|---|
| R1 | Address, politeness | `greetings-politeness`, `kin-and-respect-address-zu`, `respect-plural-address`, `polite-requests`, `hlonipha-respect-basics`, `clan-names-izithakazelo`, `traditional-authority-register` |
| R2 | Spoken vs written, online | `informal-messages`, `formal-register`, `headline-syntax-zu`, `professional-writing-register`, `literary-and-journalistic-register`, `online-tone-and-register` |
| R3 | Varieties, code-switching | `standard-and-urban-zulu-awareness`, `english-code-switching-zu`, `code-switching-awareness-zu`, `urban-zulu-iscamtho-recognition`, `youth-slang-recognition-zu`, `register-switching`, `social-meaning-of-variation` |
| R4 | Strong language, taboo | added: `euphemisms-and-taboo-topics-zu` (B1), `strong-language-awareness` (C1), `hlonipha-avoidance-recognition` (C1) |

### Script and orthography (S)

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | `alphabet-and-spelling-aloud`, added: `word-division-and-spelling-zu`. Latin script with no diacritics; tone and vowel length are not written; conjunctive word division, capitals inside words and hyphens before loans are the conventions to teach. No script track needed |
| S2 | Typing and input | `word-division-and-spelling-zu`: any Latin keyboard; no special characters. The grader must not fold click letters (c, q, x) into other letters |
| S3 | Reading aids and fading | N/A for script aids in running text: there are no marks to fade. Two isiZulu aids: (1) **morpheme segmentation** of long conjunctive words (concord, tense, stem, extension and final vowel coloured), faded per learner when
`word-division-and-spelling-zu` is mastered (not at a fixed level); (2) **tone marks on pronunciation cards only** (acute for high on a citation form, as dictionaries do), never in running text *(judgement)* |

### Language-specific concepts beyond the checklist

- **Noun classes and agreement:** `noun-classes-intro-zu`, `noun-classes-full-zu`,
  `class-agreement-zu`, `augment-and-vocative-zu`, `class-pronouns-zu`.
- **The verb's slots and moods:** `subject-concords-zu`, `object-concord-chunks`,
  `object-concords-zu`, `present-tense-ya-long-form` (conjoint/disjoint), `participial-mood-zu`,
  `subjunctive-zu`, `potential-nga`, `auxiliary-deficient-verbs-zu`.
- **Vowel coalescence** across morpheme boundaries: `having-na`, `possessive-concord-of`,
  `instrumental-nga-zu`, `similarity-njenga-zu`, `connected-speech-zu`.
- **Locatives:** `locative-e-ini`, `locative-ku-people`, `locative-adverbs-kwa-zu`.
- **Verb extensions:** seven concepts under G22.
- **Clicks and lateral fricatives:** `clicks-c-q-x`, `click-variants-zu`, `lateral-fricatives-hl-dl`.
- **Unwritten tone and depressor consonants:** `tone-awareness-zu`, `tone-pairs-recognition`.
- **Ideophones:** `ideophones-zu`, `storytelling-and-anecdote`.
- **Respect:** kin terms, the plural of respect, hlonipha, clan praise names, traditional
  authority vocabulary.
- **Code-switching with English:** `english-code-switching-zu`, `code-switching-awareness-zu`,
  `loanword-adaptation-zu`.
- **Praise poetry:** `izibongo-and-poetic-language`.
- **Not applicable to isiZulu:** classifiers, grammatical gender, case, articles, grammatical
  evidentials, serial verbs as a construction type, honorific verb paradigms, script tracks.

**Concept count:** 215 ids in the map; 215 blocks in §2 [V computed, checked by script after
writing].

### Feed path and mastery evidence (resolver addition, 9 Dec 2026)

`MasteryRule` (`ios/Okiri/Services/MasteryRule.swift` [V-doc code]) accepts three evidence kinds:
recognition, recall and productive use, on at least two days. A productive concept needs
recognition and recall; a grammar concept also needs one productive use
(`Tuning.masteryRequiresProductiveUse`). Recognition-only concepts (map §5.1) need recognition
only. Every "Mastery" line in §2 names evidence of these kinds; self-assessment and imitation are
practice, never evidence.

**Feed path (what counts outside lessons):**

| Category | Feed evidence that counts | Kind |
|---|---|---|
| vocabulary | tap on a caption word resolved to its lemma, then answered gloss check; clip comprehension multiple choice on a taught lemma | recognition |
| vocabulary | caption retype or Say-it of a taught word | recall |
| grammar | tap on a **segmented** concord, tense marker, extension or locative affix plus the follow-up check | recognition |
| grammar | Say-it or retype of a feed line containing the form | recall |
| phrasing, register | clip comprehension of the situation (who, how polite, which frame) | recognition |
| pronunciation | listening discrimination built from a clip | recognition (outside level-up, D8) |

**Dependency (open item, owner: the ZulMorph wrapper of `docs/languages/zu.md` §2.2):** until
ZulMorph segments captions into morphemes, a tap on a long conjunctive word cannot be attributed
to a concord or affix, so **grammar concepts earn evidence on the lesson path only**; vocabulary
concepts may earn feed recognition through lemma lookup once the lemma table exists. Pre-teaching
from clip band shares uses the same lemma table.

---

## §2 Grammar and usage notes, per concept

Every block is [I] unless tagged. Native languages served: en, es, zh-Hans, hi, pt-BR, fr.
Mastery lines use the evidence kinds above; "rec" = recognition, "recall", "prod" = productive use.

### A1

#### `noun-classes-intro-zu` · A1 · grammar
- **Form:** four pairs: 1/2 um(u)-/aba-, 7/8 isi-/izi-, 5/6 i(li)-/ama-, 9/10 i(n)-/izi(n)-; um- before polysyllabic stems, umu- before monosyllabic ones.
- **Meaning and use:** every noun is stored with its singular and plural; the prefix decides every concord that follows. People sit in 1/2; the other pairs mix meanings.
- **Typical errors:** all: learning nouns without their plural; en, zh-Hans: treating the prefix as removable; es, pt-BR, fr: expecting two genders.
- **Teach and test:** two pairs at a time with colour per class; sort-by-prefix, singular-to-plural recall, listening for the prefix. Mastery: correct plural for 80% of taught nouns without a hint.

#### `augment-and-vocative-zu` · A1 · grammar
- **Form:** initial vowel a-, i-, u- before the class prefix; dropped in the vocative, on a noun that follows a first-position (preposed) demonstrative, and after negatives (A2 `negative-indefinites-zu`); kept when the demonstrative follows the noun.
- **Meaning and use:** citation forms keep it; calling someone drops it (the kin terms of address are the A1 case).
- **Typical errors:** all: keeping the vowel when calling someone; dropping it in subject position.
- **Teach and test:** pairs of citation and vocative for kin terms; choose-the-form items in a greeting frame. Mastery: vocative forms correct in role-play greetings.

#### `personal-pronouns-zu` · A1 · grammar
- **Form:** mina, wena, yena, thina, nina, bona; short forms after na- (nami, nawe, naye...).
- **Meaning and use:** emphasis, contrast and one-word answers; never required as subject because the concord carries it.
- **Typical errors:** en, fr, pt-BR, es: using the pronoun before every verb; all: expecting he/she distinction in yena.
- **Teach and test:** contrastive turn pairs (me versus you) as listening; one-word answers. Mastery: pronoun used only for contrast or after na- in short exchanges.

#### `subject-concords-zu` · A1 · grammar
- **Form:** ngi-, u- (you), u- (he/she, class 1), si-, ni-, ba-; class 1 is a- in the subjunctive, e- in the participial, and ka- after the negative a- (aka-).
- **Meaning and use:** every finite verb starts with one; the two u- forms differ in tone only (§3).
- **Typical errors:** en, zh-Hans: leaving the verb bare; all: using ba- for any plural noun subject regardless of class.
- **Teach and test:** person drills with one stem; listening for who acts. Mastery: right concord for the six persons in free writing.

#### `present-tense-ya-long-form` · A1 · grammar
- **Form:** disjoint SC + -ya- + stem when the verb is phrase-final; conjoint SC + stem when an object, adverb or complement follows.
- **Meaning and use:** the same present tense; -ya- signals that nothing new follows the verb (information structure, see `subject-inversion-and-topic-zu`). Never in the negative.
- **Typical errors:** all: -ya- before an object (soft error), or dropping it at sentence end; es, fr: reading -ya- as a separate tense.
- **Teach and test:** paired chunks (verb alone, verb plus object); choose long or short in gap fills. Mastery (form-level, resolver change): rec of SC + -ya- on a phrase-final verb and of SC + stem in the taught verb + object chunks, recall of both on two days, one prod use of a taught chunk. The free conjoint/disjoint choice is soft-graded here (map §5.3) and evidenced at B1 `subject-inversion-and-topic-zu`.

#### `copulative-ngu-yi` · A1 · grammar
- **Form:** ngu- before u- nouns (augment dropped); ng- before a- and o- nouns (vowel kept: class 2 and 2a); yi- before i- nouns. Pronoun copulatives as labels: yimi, nguwe, nguye, yithi, yini (you pl.; homograph of 'what'), yibo.
- **Meaning and use:** identifying (it is, he is, this is a...); no separate verb in the present.
- **Typical errors:** en, es, fr, pt-BR, hi: looking for a "to be" word; all: ngu- before i- nouns.
- **Teach and test:** naming tasks from pictures; choose ngu-/ng-/yi-; pronoun copulatives as answers to ngubani. Mastery: rec + recall of the right prefix on unseen nouns of the four A1 classes; prod use in an introduction.

#### `negation-present-a-i` · A1 · grammar
- **Form:** a- + SC (angi-, awu-, aka-, asi-, ani-, aba-) + stem with final -i; class concords follow the same pattern (aku-, ali-, azi-).
- **Meaning and use:** the present negative; -ya- disappears; aka- for class 1 is irregular against u-.
- **Typical errors:** all: keeping -ya-; keeping final -a; en: adding a separate "no".
- **Teach and test:** affirmative-to-negative transformation; listening for the a- prefix. Mastery: negative forms correct for six persons and two vowel-initial stems.

#### `existential-kukhona-akukho` · A1 · grammar
- **Form:** kukhona / akukho; with persons ngikhona, ukhona, akekho, abakho; class forms with -khona.
- **Meaning and use:** there is / isn't, be present; ngikhona also answers "how are you".
- **Typical errors:** all: using a copulative ngu- for existence; en: building "there" from a locative.
- **Teach and test:** shop and taxi-rank availability tasks; presence roll-call. Mastery: correct affirmative and negative in a transaction task.

#### `yes-no-questions-zu` · A1 · grammar
- **Form:** statement order with question intonation; optional tags na (enclitic), yini, angithi; answers yebo, cha.
- **Meaning and use:** angithi seeks agreement; yebo is also a greeting reply and general acknowledgement.
- **Typical errors:** en, fr: inverting or adding a question word; zh-Hans: expecting a sentence-final particle to be obligatory.
- **Teach and test:** intonation discrimination, tag choice, short answers. Mastery: understands and produces tagged and intonation questions in a role-play.

#### `question-words-zu` · A1 · grammar
- **Form:** ngubani, -ni (enclitic on the verb) or yini, -phi and kuphi, nini, kanjani, kungani, malini, -ngaki (agreeing).
- **Meaning and use:** many attach to the verb (what, where); -ngaki agrees with the counted noun's class.
- **Typical errors:** en, es, fr, pt-BR: fronting the question word; all: not attaching -ni and -phi.
- **Teach and test:** answer-matching, attach-the-enclitic items, information-gap tasks. Mastery: correct question form for who, what, where, when, how much.

#### `possessive-pronouns-zu` · A1 · grammar
- **Form:** possessive concord of the possessed noun + -mi, -kho, -khe, -ithu, -inu, -bo (wami, bami, lami, sami, zami, yami). Kin nouns have special possessed forms (labels): umame, ubaba (my/our mother, father), unyoko, uyihlo (your), unina, uyise (his/her), also ubabakho, umamakho; the regular possessive is common in everyday speech too.
- **Meaning and use:** agreement with the thing possessed, not the owner.
- **Typical errors:** fr, es, pt-BR: agreeing with the owner; all: one invariant form; using unyoko and uyihlo casually (unyoko also underlies strong insults, `strong-language-awareness`).
- **Teach and test:** family and object labelling, class-matching items. Mastery: correct concord on the A1 classes in introductions.

#### `demonstratives-zu` · A1 · grammar
- **Form:** first position lo, laba, le, leli, la, lesi, lezi, lolu, lobu, lokhu; second position (lowo, labo, lezo, lokho...) for recognition.
- **Meaning and use:** pointing and anaphora. Placed before the noun, the demonstrative takes the noun **without** its initial vowel (lo + augmentless noun); placed after the noun, the noun keeps it [I: Doke; PM98] (verify with attested text).
- **Typical errors:** all: one form for all classes; keeping the noun's initial vowel after a preposed demonstrative (en, es, fr, pt-BR, hi, zh-Hans alike: no parallel); zh-Hans: placing a measure-like word.
- **Teach and test:** point-and-say; match demonstrative to noun. Mastery: first position correct for the A1 classes.

#### `adjectives-concord-intro` · A1 · grammar
- **Form:** attributive adjective concord (om(u)-, aba-, en-, ezin-, esi-, eli-, ama-) + stems -khulu, -ncane, -ningi, -hle, -dala, -sha, -de, -fushane.
- **Meaning and use:** the small closed class of true adjectives; most describing words are relatives (A2).
- **Typical errors:** all: using the noun prefix instead of the adjective concord; nasal assimilation missed in class 9/10 (en- + -khulu).
- **Teach and test:** colour-coded noun + adjective pairs; build-the-phrase. Mastery: correct concord on two stems across four classes.

#### `having-na` · A1 · grammar
- **Form:** SC + na- + noun, with coalescence na + i > ne, na + u > no, na + a > na; negative a- + SC + na-.
- **Meaning and use:** having, being with, and "and/with" between nouns.
- **Typical errors:** all: no coalescence (na- + noun spelled apart); en, es, fr: looking for a verb "have".
- **Teach and test:** possessions and family size; coalescence drills by vowel. Mastery: correct coalesced form on unseen nouns.

#### `locative-e-ini` · A1 · grammar
- **Form:** e- + stem + -ini for most nouns including um(u)- (classes 1/3) and ubu- nouns; o- for class 11 u(lu)- nouns and a few others (learn as chunks); with -o > -weni, -u > -wini and palatalisation (-mb- > -nj-, -ph- > -sh-, -b- > -tsh-, -m- > -ny-); some nouns take e- only.
- **Meaning and use:** one form covers at, in, to and from; the verb gives direction.
- **Typical errors:** all: adding a preposition word; skipping palatalisation; en, fr: separate forms for to and from.
- **Teach and test:** place nouns first as chunks, then rules by final vowel; listening for location. Mastery: correct locative for regular nouns, chunks for the irregular ones.

#### `future-zo` · A1 · grammar
- **Form:** SC + -zo- + stem (contracted from -za uku-); 1sg ngizo-.
- **Meaning and use:** near and general future, plans and promises.
- **Typical errors:** all: keeping uku- in full; using -ya- with -zo-.
- **Teach and test:** weekend-plan tasks; transformation from present. Mastery: -zo- used correctly for plans in short writing.

#### `recent-past-ile` · A1 · grammar
- **Form:** disjoint -ile (phrase-final), conjoint -e (followed). Contracted perfects (labels): -hlala > -hlezi, -lala > -lele, -khathala > -khathele, -ma > -mi.
- **Meaning and use:** today's events; on stative verbs the perfect expresses a **present state** (tired, sitting, standing, asleep), the trap `feelings-vocab` flags.
- **Typical errors:** all: -ile before an object; en: expecting a separate auxiliary.
- **Teach and test:** "what did you do today" tasks; long/short choice. Mastery: correct alternation in 80% of items.

#### `imperative-zu` · A1 · grammar
- **Form:** bare stem (sg), stem + -ni (pl); yi- before monosyllabic stems, y- before vowel-initial stems; OC + stem + -e when an object concord is present; woza/wozani for 'come' (yiza heard as a variant, recognition); softeners ake and the ngicela frame.
- **Meaning and use:** direct commands are fine among equals and to children; elders get requests (`polite-requests`).
- **Typical errors:** all: bare commands to elders; missing yi- on -dla; yi- instead of y- on vowel stems; final -a kept after an object concord.
- **Teach and test:** classroom and direction instructions; plural for groups. Mastery: rec + recall of sg/pl, yi-/y- and OC + -e forms; prod: softener used with an elder in role-play.

#### `infinitive-uku` · A1 · grammar
- **Form:** uku- + stem + -a; ukw- before a vowel-initial stem; class 15 noun.
- **Meaning and use:** after -funa, -thanda, -azi, -ya; also the dictionary-entry form and a noun.
- **Typical errors:** all: conjugating the second verb; en: separate "to".
- **Teach and test:** want/like + activity chunks. Mastery: infinitive after the A1 verbs in free speech.

#### `object-concord-chunks` · A1 · grammar
- **Form:** fixed chunks with -m-, -ku-, -ngi- before the stem (love, know, help).
- **Meaning and use:** the high-frequency social chunks before the system (A2).
- **Typical errors:** all: putting the object concord after the verb; en: free pronoun as object.
- **Teach and test:** chunk recognition and recall; note that the imperative chunk with an OC ends in -e (`imperative-zu`). Mastery: rec + recall of the taught chunks; prod use of one in a scene.

#### `numbers-with-nouns-zu` · A1 · grammar
- **Form:** 'one' with a noun is -dwa (oyedwa, eyodwa) or the bare prefix + -nye (munye, inye); counting 'one' is kunye; -bili, -thathu, -ne, -hlanu take the adjective concord (ababili, ezimbili); English numbers accepted.
- **Meaning and use:** counting people and things; prices and times mostly in English in speech [I] (map judgement call 3).
- **Typical errors:** all: invariant numbers; nasal assimilation in class 10; using omunye (another, `quantifiers-onke-nye`) for 'one'.
- **Teach and test:** count-and-say with pictures; English allowed for prices. Mastery: agreeing 1–5 for the A1 classes.

#### `conjunctions-na-futhi-kodwa` · A1 · grammar
- **Form:** na- (coalescing), futhi, kanye (na-), kodwa, noma.
- **Meaning and use:** joining nouns (na-) and clauses (futhi, kodwa); noma also "even if" later. Among the top FLEURS words [V-doc map]; noma, ukuthi, kanye, uma, futhi head the NCHLT form list too [V computed §4.4].
- **Typical errors:** all: using na- between clauses; en: "and" as a free word between nouns.
- **Teach and test:** sentence-joining items with these labels. Mastery: correct choice of na- vs futhi.

#### `descriptive-copulative-zu` · A1 · grammar
- **Form:** A1: predicative concord + the eight adjective stems, and SC + se- + locative (ngise-, use-, buse-). Relative-stem predicates (colours, -mnandi) are taught as whole chunks and analysed at A2 `relative-stems-zu`.
- **Meaning and use:** saying what something is like and where someone is; the A1 complement to `copulative-ngu-yi`.
- **Typical errors:** all: using the attributive form (with initial vowel) predicatively; using ngu- for description; dropping se-.
- **Teach and test:** picture description and "where are you" items; contrast attributive vs predicative. Mastery: correct predicative form for two adjective stems and the se- locative.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** the top ~300 lemmas of the frequency plan (§4) that are not owned by a themed id, with function words pinned (futhi, kodwa, uma, lapho, ukuthi, manje, kakhulu).
- **Size target:** ~300 lemmas within the A1 band (ranks 1–1,000, §4.6).
- **Each entry carries:** lemma (stem + class pair for nouns, root for verbs), citation form, tone pattern (audio, not marked), origin tag (Bantu, English, Afrikaans), register flag.
- **Teach and test:** spaced recall from audio and image; morpheme-aware tap glosses. Mastery: rec of 90% in context and recall of 80% from audio or image, on two days.

#### `numbers-time` · A1 · vocabulary
- **Scope:** isiZulu 1–10, ngo- with times and days, isikhathi; English clock times and prices as heard.
- **Size target:** ~40 items. **Band:** A1, survival.
- **Each entry carries:** class (numerals 6–10 are nouns), English equivalent used in speech, audio.
- **Teach and test:** listening for numbers in both languages; prices at a spaza. Mastery: understands prices and times said either way.

#### `family-vocab` · A1 · vocabulary
- **Scope:** umama, ubaba, ugogo, umkhulu, ingane, abazali, umfowethu, udadewethu, umfana, intombazane, kin plurals in 2a (o-); the special kin possessives umame, unyoko, uyihlo, unina, uyise as citation forms.
- **Size target:** ~30. **Each entry carries:** class 1a/2a marking, possessive short forms, address use (vocative) link to `kin-and-respect-address-zu`.
- **Typical trap:** en: brother/sister terms depend on the speaker's sex in some forms [I] (verify).
- **Teach and test:** family-tree tasks. Mastery: describes own family with correct plurals.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** ukudla, amanzi, inyama, isinkwa, uphuthu (verify), itiye, ubisi, staples and eating verbs.
- **Size target:** ~50. **Each entry carries:** class pair, mass/count note, origin tag.
- **Teach and test:** menu and shop recognition. Mastery: orders and names staples.

#### `home-vocab` · A1 · vocabulary
- **Scope:** ikhaya, indlu, rooms, furniture, household objects; many loans (itafula, ifasitela) [I].
- **Size target:** ~40. **Each entry carries:** class pair, loan origin, locative form.
- **Teach and test:** label-the-room; locative practice. Mastery: describes the home with locatives.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** -mhlophe, -mnyama, -bomvu, -luhlaza (blue/green, one stem), -phuzi; whole forms first.
- **Size target:** ~10 stems. **Each entry carries:** stem, relative concord pattern, the blue/green note.
- **Typical errors:** en, fr, es, pt-BR, hi, zh-Hans: expecting separate blue and green words; using the adjective concord.
- **Teach and test:** colour-object matching, then relative concord at A2. Mastery: rec of the stems and whole forms, recall of 8 of 10 whole forms from an image.

#### `body-vocab` · A1 · vocabulary
- **Scope:** ikhanda, isandla, unyawo, amehlo, and pain with -buhlungu.
- **Size target:** ~30. **Each entry carries:** class pair (irregular plurals flagged), locative.
- **Teach and test:** point-and-name; clinic role-play. Mastery: says what hurts.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** izingubo, shoes, shirt, loan-based items with class prefixes.
- **Size target:** ~25. **Each entry carries:** class pair, origin tag, hyphen rule where vowel-initial loans.
- **Teach and test:** shopping image recognition. Mastery: names worn items.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** rain (-na with class 5 subject), sun, cold, heat, wind; weather as a greeting topic.
- **Size target:** ~20. **Each entry carries:** verb vs noun use, class.
- **Teach and test:** weather icons to word; listening to a forecast clip. Mastery: rec 80% on forecast items, recall 80% of the ~20 items from icons.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** idolobha, isikole, isitolo, the taxi rank, umtholampilo (clinic) [I], isonto (church).
- **Size target:** ~40. **Each entry carries:** class pair and locative form (taught together).
- **Teach and test:** map tasks with locatives. Mastery: names and locates places.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** left, right, straight on, near (eduze), far (kude), kuphi; landmarks.
- **Size target:** ~20. **Each entry carries:** locative or adverb status.
- **Teach and test:** follow-the-route listening. Mastery: follows and gives two-step directions.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** uthisha, udokotela, iphoyisa [V-att], umshayeli, umhlengikazi; agent nouns in um-...-i preview.
- **Size target:** ~25. **Each entry carries:** class pair, loan origin, -kazi feminine where used.
- **Teach and test:** "what do you do" tasks. Mastery: states own and family jobs.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** uMsombuluko, uLwesibili to uLwesihlanu, uMgqibelo, iSonto; month names (English-derived and traditional); four seasons.
- **Size target:** ~30. **Each entry carries:** capital inside the word, class, both month systems tagged.
- **Typical errors:** all: capitalising the prefix instead of the stem; confusing isonto (week, church) and iSonto (Sunday).
- **Teach and test:** calendar tasks. Mastery: reads and says days and dates (verify the day names, map judgement call 2).

#### `common-adjectives` · A1 · vocabulary
- **Scope:** the adjective stems plus frequent relative stems (-mnandi, -banzi) and adverbs kahle, kabi.
- **Size target:** ~30. **Each entry carries:** adjective vs relative stem tag (decides the concord).
- **Teach and test:** opposites pairs; describe-the-picture. Mastery: uses eight stems with correct concord type.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the 40–60 most frequent verb roots (-hamba, -za, -dla, -funa, -azi, -bona, -thi, -enza, -sebenza, -hlala).
- **Size target:** ~60. **Each entry carries:** root, monosyllabic or vowel-initial flag (affects imperative, infinitive, passive), recent-past form.
- **Teach and test:** verb-in-frame recall; conjugation by tap. Mastery: uses 40 roots in the A1 tenses.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** letter values that differ from en/pinyin/Romance reading: c, q, x as clicks; hl, dl, ph, th, kh, bh, sh, ny as single sounds.
- **Scoring:** transcript-only today (did the recogniser hear the right word); spelling-aloud tasks scored by letter sequence.
- **Families by label:** click letters vs k; digraph vs two letters.
- **Teach and test:** spell your name; read short conjunctive words aloud. Mastery: reads unseen two-syllable words correctly.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** statement vs untagged yes/no question; contour not confirmed with reference audio (map judgement call 7).
- **Scoring:** listening discrimination only at launch; outside level-up (D8).
- **Families by label:** same words, two contours; with and without a tag.
- **Teach and test:** "question or statement?" listening. Mastery: 80% discrimination.

#### `five-vowels-zu` · A1 · pronunciation
- **Contrast:** five full vowels in every syllable; final vowels carry grammar (-a, -e, -i, -ile).
- **Scoring:** transcript-level (wrong final vowel = wrong word form); raised e/o variants not scored.
- **Families by label:** final -a vs -e vs -i (indicative, subjunctive, negative).
- **Teach and test:** final-vowel discrimination. Mastery: hears and says the final vowel that marks negation.

#### `penultimate-stress-zu` · A1 · pronunciation
- **Contrast:** stress and length on the penultimate syllable; shifts with suffixes (-ni, -ile, -yo).
- **Scoring:** not scored at launch; modelled in audio.
- **Families by label:** stem vs stem + suffix; syllabic m counted (A2 `syllabic-nasals-and-prenasalised-zu`).
- **Teach and test:** clap-the-stress; imitation as practice only (no evidence). Mastery: 80% on 'which syllable is long' listening discrimination.

#### `clicks-c-q-x` · A1 · pronunciation
- **Contrast:** dental c, (post)alveolar q, lateral x; and click vs k/t substitution.
- **Scoring:** transcript-only: the recogniser decides whether the click word was heard; generous at A1 (right click place). Phoneme scoring later (§3).
- **Families by label:** c vs q vs x in otherwise similar stems; click vs no click.
- **Teach and test:** articulation videos, then three-way discrimination, then imitation. Mastery: 80% three-way discrimination. Production is reported ('recogniser heard the target word') but not required.

#### `lateral-fricatives-hl-dl` · A1 · pronunciation
- **Contrast:** voiceless hl vs voiced dl vs l, sh, s.
- **Scoring:** transcript-only.
- **Families by label:** hl vs sh; dl vs l.
- **Teach and test:** contrast listening; production in core words (-hlala, -dla). Mastery: recogniser accepts the taught words.

#### `aspiration-p-ph-t-th-k-kh` · A1 · pronunciation
- **Contrast:** plain (often ejective) p, t, k vs aspirated ph, th, kh.
- **Scoring:** transcript-only.
- **Families by label:** p/ph, t/th, k/kh minimal pairs (to collect from the frequency list, not invented).
- **Teach and test:** en: suppress aspiration on plain stops; es, fr, pt-BR: add it on ph/th/kh; zh-Hans, hi: map from native contrast. Mastery: discrimination 80%.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meeting, class, family visit.
- **Frame by label:** name frame (igama + possessive -mi + copulative ngu-), origin (-vela + locative), residence (-hlala + locative), job.
- **Register boundary:** greet first; to elders, use the plural of respect from A2.
- **Teach and test:** guided self-introduction; mastery: a four-part introduction without prompts.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, music, sport preferences.
- **Frame by label:** -thanda (long form alone, short form + object), negative angi-...-i, -thanda + uku-.
- **Register boundary:** neutral.
- **Teach and test:** preference surveys; mastery: three likes and dislikes with correct long/short and negative.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** spaza shop, market, minibus-taxi fare.
- **Frame by label:** ngicela + noun, -funa, malini, numbers (English accepted), thanks.
- **Register boundary:** greet before asking; kin-term address to the seller.
- **Teach and test:** role-play with a scripted partner; mastery: completes a purchase and a fare exchange.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** WhatsApp status, short posts about the day.
- **Frame by label:** recent past -ile, greeting words, emoji; mixed English accepted.
- **Register boundary:** informal only.
- **Teach and test:** write a two-line post; mastery: understandable post with correct past form.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, number, price, time or place.
- **Frame by label:** -thi (says), locatives, numbers.
- **Register boundary:** neutral.
- **Teach and test:** read a sign, tell a partner; mastery: accurate relay of three facts.

#### `greetings-politeness` · A1 · register
- **Situation:** every encounter; greeting before any request is required.
- **Frame by label:** sawubona (one) vs sanibonani (several, or respect), yebo reply, unjani with ngikhona or ngiyaphila, ngiyabonga, the hamba/sala leave-taking pair.
- **Register boundary:** the plural greeting to elders is safer; skipping the greeting is rude.
- **Teach and test:** greeting sequences by picture context; mastery: correct sg/pl choice and full exchange.

#### `kin-and-respect-address-zu` · A1 · register
- **Situation:** addressing strangers and elders.
- **Frame by label:** baba, mama, gogo, mkhulu, bhuti, sisi, mfana, ntombazane (vocatives without the initial vowel; citation form intombazane, variant intombazana).
- **Register boundary:** never an elder's first name; bhuti and sisi for peers slightly older.
- **Teach and test:** choose-the-address from age pictures; mastery: right term in 90% of items.

#### `standard-and-urban-zulu-awareness` · A1 · register
- **Situation:** learners hear mixed city speech in the feed from day one.
- **Frame by label:** standard (school, Isolezwe, SABC) vs urban (English insertions, slang).
- **Register boundary:** both are real isiZulu; formal items expect the standard.
- **Teach and test:** label clips as standard or urban (recognition); mastery: 80% correct labelling.

### A2

#### `noun-classes-full-zu` · A2 · grammar
- **Form:** adds 1a/2a u-/o- (kin, names, many loans), 3/4 um(u)-/imi-, 11/10 u(lu)-/izi(n)-, 14 ubu- (abstracts), 15 uku- (infinitives), 17 ku- (locative), and loan placement (mostly 5/6, 7/8, 9/10, 1a/2a).
- **Meaning and use:** completes the class inventory used for agreement; semantic tendencies are aids only.
- **Typical errors:** all: 1a plurals with aba- instead of o-; class 11 plurals in class 10 forgotten; class 3 confused with class 1 (same prefix, different concords).
- **Teach and test:** class 1 vs 3 minimal sets with their concords; plural recall. Mastery: correct class concord on unseen nouns with regular prefixes.

#### `class-agreement-zu` · A2 · grammar
- **Form:** subject concords for all classes (u-, i-, li-, a-, si-, zi-, i-, zi-, lu-, bu-, ku-) and their spread to adjective, relative, possessive, demonstrative and pronoun.
- **Meaning and use:** one noun's class runs through the clause; the backbone of reading.
- **Typical errors:** all: person concords (ba-) for non-human plurals; class 3 nouns given class 1 concords.
- **Teach and test:** concord-chain building, error spotting in short labelled phrases. Mastery: 85% agreement across a three-word chain in writing.

#### `object-concords-zu` · A2 · grammar
- **Form:** -ngi-, -ku-, -m(u)-, -si-, -ni-, -ba- and class forms (-wu-, -yi-, -li-, -wa-, -si-, -zi-, -lu-, -bu-, -ku-) before the stem. The OC does not itself trigger -ya-: the usual rule holds (phrase-final verb or dislocated object → long form; adverb or new material after the verb → short form).
- **Meaning and use:** marks a known or topical object; with a postposed noun it doubles the object (see `subject-inversion-and-topic-zu`).
- **Typical errors:** all: free pronoun after the verb; wrong class OC; en, fr: object after the verb only.
- **Teach and test:** replace-the-object items; listening for the OC. Mastery: correct OC for persons and five classes.

#### `remote-past-a` · A2 · grammar
- **Form:** SC fused with -a- (nga-, wa-, wa- for class 1, sa-, na-, ba-, kwa-, za-...); final -a.
- **Meaning and use:** events before today and narrative; wathi and bathi frame reported speech [V-att].
- **Typical errors:** all: confusing 2sg and class 1 forms (both wa-, distinguished by tone and context); mixing with -ile for yesterday.
- **Teach and test:** today vs yesterday sorting; narrative retell with labels. Mastery: correct tense choice by time reference.

#### `negative-past-and-future` · A2 · grammar
- **Form:** a- + SC + stem + -anga (recent); a- + SC + -a- + stem + -anga (remote); a- + SC + -zuku- + stem (future); ngeke/angeke + subjunctive; emphatic past a- + SC + -zange + subjunctive; 'never (before)' a- + SC + -kaze + subjunctive; 'not yet' (a- + SC + -ka- + stem + -i) as a recognised chunk, analysed at B1 `exclusive-ka-not-yet`.
- **Meaning and use:** didn't, won't, will never; -zange is very common in speech and narrative for 'did not (at all)'; -kaze for 'never, not ever'.
- **Typical errors:** all: -ile kept in the negative; -zo- in the negative future.
- **Teach and test:** transformation chains; -zange and -kaze as chunks first. Mastery: rec + recall of the negative of the three tenses; prod use of one -zange or -kaze form; 'not yet' chunk rec only.

#### `possessive-concord-of` · A2 · grammar
- **Form:** concord of the possessed (wa-, ba-, ya-, la-, a-, sa-, za-, lwa-, ba-, kwa-) + possessor with coalescence; ka- before class 1a possessors.
- **Meaning and use:** "of" relations; agrees with the possessed.
- **Typical errors:** all: no coalescence; agreeing with the possessor; missing ka- with names and kin.
- **Teach and test:** build-the-possessive from two nouns. Mastery: correct concord and vowel for unseen pairs.

#### `locative-ku-people` · A2 · grammar
- **Form:** ku- + noun without initial vowel (persons, 1a), ki- + pronoun (kimi, kuwe, kuye...), kwa- for "at X's place" and named areas.
- **Meaning and use:** to, at, from a person; e-...-ini is never used with people.
- **Typical errors:** all: e-...-ini on person nouns; wrong pronoun form after ku-.
- **Teach and test:** going-to-someone tasks. Mastery: correct choice between e-...-ini and ku-.

#### `relative-stems-zu` · A2 · grammar
- **Form:** relative concord (o-, aba-, o-, e-, eli-, a-, esi-, ezi-, e-, ezi-, olu-, obu-, oku-) + relative stem (-mnandi, -bomvu, -banzi, -lula).
- **Meaning and use:** the large open class of describing words; colours belong here.
- **Typical errors:** all: using the adjective concord with relative stems; dropping the concord.
- **Teach and test:** sort stems into adjective vs relative; describe-the-object. Mastery: correct concord type for ten stems.

#### `subjunctive-zu` · A2 · grammar
- **Form:** SC + stem + -e; 1sg ngi-, class 1 a-; hortative ma- + SC (masi-, mangi-); negative -nga-...-i (A2 `prohibitions-musa-zu`).
- **Meaning and use:** after ukuze, -funa ukuthi, in sequences of commands, polite requests and suggestions.
- **Typical errors:** all: indicative -a after ukuze; class 1 u- instead of a-.
- **Teach and test:** purpose and suggestion items. Mastery: correct mood after the three triggers.

#### `potential-nga` · A2 · grammar
- **Form:** SC + -nga- + stem; negative SC + -nge- + stem + -e; ukwazi for knowing how.
- **Meaning and use:** can, could, may, possibility, permission questions.
- **Typical errors:** all: confusing -nga- potential with negative -nga-; en: separate "can" word.
- **Teach and test:** permission and ability tasks. Mastery: correct affirmative and negative potential.

#### `passive-w` · A2 · grammar
- **Form:** -w- before final -a; -iwa after monosyllabic and vowel-initial stems; palatalisation of labials (-ph- > -shw-, -b- > -tshw-, -m- > -nyw-).
- **Meaning and use:** very frequent in news (kuthiwa, kwenziwa [V-att]); agent at B2 (`passive-agent-ngu`).
- **Typical errors:** all: no palatalisation; zh-Hans, en: building a passive with an auxiliary.
- **Teach and test:** active-to-passive on high-frequency stems; news headline reading. Mastery: recognises passives in headlines; produces regular ones.

#### `applicative-el` · A2 · grammar
- **Form:** -el- before final vowel (-thengela, -bhalela); -el- + -w- for applied passive.
- **Meaning and use:** for, to, at, on behalf of; adds a beneficiary or direction.
- **Typical errors:** all: separate "for" word; en, fr: putting the beneficiary after a preposition.
- **Teach and test:** buy-for-someone tasks. Mastery: correct applicative with an OC for the beneficiary.

#### `comparison-kuno` · A2 · grammar
- **Form:** kuna-/kune-/kuno- (coalesced with the compared noun's initial vowel), kakhulu, -dlula, -ngcono.
- **Meaning and use:** more than, better than; often the descriptive copulative + kuno-.
- **Typical errors:** all: no coalescence; es, fr: separate "more" word.
- **Teach and test:** compare-two-pictures. Mastery: correct comparative frame with three stems.

#### `time-clauses-uma-lapho` · A2 · grammar
- **Form:** uma and lapho + participial verb, taught as chunks for 1sg, 2sg and class 1 (e-); the subjunctive prerequisite in the map is ordering only (the subjunctive is **not** used here).
- **Meaning and use:** when and if; taught as patterns before `participial-mood-zu`.
- **Typical errors:** all: indicative instead of participial; uma with subjunctive.
- **Teach and test:** routine tasks with "when". Mastery (A2, resolver change): rec + recall of uma/lapho with the participial chunks for 1sg, 2sg and class 1; one prod use. The full participial concord set is mastery evidence for B1 `participial-mood-zu`.

#### `obligation-kufanele` · A2 · grammar
- **Form:** kufanele, kumele, kumelwe + subjunctive (or uku-).
- **Meaning and use:** must, should, need to; frequent in notices (the NCHLT government corpus ranks kufanele and kumele in its top ten forms [V computed §4.4]).
- **Typical errors:** all: indicative after kufanele; conjugating kufanele for person.
- **Teach and test:** rule and advice tasks. Mastery: correct subjunctive after the three triggers.

#### `quantifiers-onke-nye` · A2 · grammar
- **Form:** -onke with concord (wonke, bonke, yonke, zonke, lonke, sonke, konke); -nye with adjective concord (omunye, abanye, ezinye); -phi (which).
- **Meaning and use:** all, every, other, some, which.
- **Typical errors:** all: one form for all classes; -nye vs -dwa confusion.
- **Teach and test:** concord drills with plural nouns. Mastery: correct -onke for six classes.

#### `reflexive-zi` · A2 · grammar
- **Form:** -zi- in the OC slot for all persons and classes; lexicalised -zizwa (feel).
- **Meaning and use:** self-directed action; feelings.
- **Typical errors:** all: free reflexive pronoun; zh-Hans, en: "self" as separate word.
- **Teach and test:** feelings and grooming tasks. Mastery: correct -zi- position.

#### `class-pronouns-zu` · A2 · grammar
- **Form:** wona, yona, lona, sona, zona, lona, bona, khona; with na- (nalo, naso, nazo).
- **Meaning and use:** it/they for things; emphasis and after na-.
- **Typical errors:** all: using yena for things; class mismatch.
- **Teach and test:** replace-the-noun items. Mastery: correct pronoun for six classes.

#### `negative-indefinites-zu` · A2 · grammar
- **Form:** negative verb + augmentless noun (muntu, lutho as the nothing noun), akekho, akukho, neze, nhlobo, ngeke.
- **Meaning and use:** nobody, nothing, not at all, never.
- **Typical errors:** all: keeping the initial vowel after the negative; es, fr, pt-BR: double negation calqued with an extra word.
- **Teach and test:** answer-in-the-negative items. Mastery: correct augment drop and lutho use.

#### `prohibitions-musa-zu` · A2 · grammar
- **Form:** musa (sg), musani (pl) + uku- or subjunctive; negative subjunctive unga-...-i.
- **Meaning and use:** don't; softer prohibitions with ake + negative subjunctive; signs and rules.
- **Typical errors:** all: present negative instead of prohibitive; -a kept after -nga-.
- **Teach and test:** classroom and safety rules. Mastery: correct sg/pl prohibition.

#### `similarity-njenga-zu` · A2 · grammar
- **Form:** njenga- + noun with coalescence (njengo-, njenge-), -fana na-, ngokufanayo, njengoba (as, since) [V-att].
- **Meaning and use:** equality and likeness; njengoba also as a conjunction (B1).
- **Typical errors:** all: no coalescence; confusing likeness with comparison kuno-.
- **Teach and test:** "like X" picture pairs. Mastery: correct coalesced forms.

#### `numerals-above-five-and-ordinals-zu` · A2 · grammar
- **Form:** isithupha, isikhombisa, isishiyagalombili, isishiyagalolunye, ishumi; amashumi + numeral; ordinals with possessive concord (-okuqala, -esibili, -esithathu).
- **Meaning and use:** news, dates, formal text; English numbers dominate speech [I].
- **Typical errors:** all: adjective concord on noun numerals; skipping the possessive in ordinals.
- **Teach and test:** reading numbers in notices; ordinals for floors and dates. Mastery: reads numbers to 100 and ordinals 1–10.

#### `locative-adverbs-kwa-zu` · A2 · grammar
- **Form:** phezu, ngaphansi, eduze, phakathi, ngaphandle, phambi, emva, ngaphakathi + kwa- + noun (coalesced), or + the possessive pronoun for a pronoun object (the kwa- + -khe, -mi type).
- **Meaning and use:** spatial and temporal relations; ngaphandle also "without", emva also "after".
- **Typical errors:** all: no kwa-; en, fr, es: one-word preposition calque.
- **Teach and test:** where-is-it pictures. Mastery: six relations correct.

#### `duration-and-frequency-zu` · A2 · grammar
- **Form:** njalo, kaningi, kanye, kabili, kathathu, kusukela, kuze kube, ngo- + time or day.
- **Meaning and use:** how often, since when, until when.
- **Typical errors:** all: using numerals without ka- for "times"; ngo- coalescence missed.
- **Teach and test:** routine and schedule tasks. Mastery: describes frequency and duration of three activities.

#### `instrumental-nga-zu` · A2 · grammar
- **Form:** nga- + noun with coalescence (nge-, ngo-, nga-), ngesi- for languages, ka- adverbs (kahle, kancane, kakhulu), ngoku- + infinitive (manner).
- **Meaning and use:** by (transport), with (tool), in (language), manner.
- **Typical errors:** all: na- (with = together) vs nga- (with = by means of); no coalescence.
- **Teach and test:** transport and language tasks. Mastery: correct na-/nga- choice.

#### `word-division-and-spelling-zu` · A2 · grammar
- **Form:** conjunctive word division (concords, markers, locatives, possessives joined); capital inside a word after a prefix; hyphen before vowel-initial loans, capitals and numerals (PanSALB rules, text not read [V-doc map]).
- **Meaning and use:** reading long words; writing formally; typing on any keyboard.
- **Typical errors:** all: writing concords apart (disjunctive habit from Sotho or English); capitalising the prefix; zh-Hans: spacing by morpheme.
- **Teach and test:** segment-the-word and join-the-morphemes tasks; flagged not failed below B2 (map §5.2). Mastery (A2, resolver change): rec 80% on segment-the-word for unseen words of the taught classes, recall of concord + stem joined in typed items, one prod use in a typed message. The B1 rule 'formal items written conjunctively' is a grading rule, not this concept's mastery. The S3 segmentation aid fades for a learner when this concept is mastered. A1 reading of conjunctive words is carried by `alphabet-and-spelling-aloud` plus the always-on segmentation aid.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** imali, change, price, rand and cents, spaza, market, supermarket terms; much English in speech.
- **Size target:** ~40. **Each entry carries:** class pair, English-in-speech flag.
- **Teach and test:** price listening in both languages. Mastery: completes a purchase with change.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** itekisi, ibhasi, imoto, isitimela, the rank, fares, minibus-taxi hand signs (culture note).
- **Size target:** ~35. **Each entry carries:** class, loan origin, locative.
- **Teach and test:** route and fare tasks. Mastery: plans a trip by taxi.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness, the clinic, medicine, feeling better; -gula, umuthi (also tree and traditional medicine).
- **Size target:** ~35. **Each entry carries:** class, polysemy note (umuthi).
- **Teach and test:** clinic role-play. Mastery: describes symptoms.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** waking, washing, cooking, working, sleeping verbs and times of day.
- **Size target:** ~35. **Each entry carries:** root, reflexive or applicative forms.
- **Teach and test:** routine narration. Mastery: describes a day with time words.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** football (umdlali, umdlalo, abalandeli [V-att]), music, church, visiting.
- **Size target:** ~40. **Each entry carries:** class, loan origin.
- **Teach and test:** match report listening. Mastery: talks about weekend leisure.

#### `describing-people` · A2 · vocabulary
- **Scope:** height, build, age, character with adjective and relative stems.
- **Size target:** ~30. **Each entry carries:** stem type (adjective or relative).
- **Teach and test:** describe-the-person. Mastery: five descriptors with correct concord.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** -jabula, -dabuka, -khathala, -thukuthela, -saba; -zizwa frame.
- **Size target:** ~25. **Each entry carries:** verb (stative recent past for states).
- **Typical trap:** states use the recent past, often a contracted perfect (-khathele, -hlezi: present state) [I]; see `recent-past-ile`.
- **Teach and test:** emoji-to-word. Mastery: correct tense for states.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** animals, cattle terms, land, rivers, mountains.
- **Size target:** ~40. **Each entry carries:** class (animals mostly 9/10), cultural note for cattle.
- **Teach and test:** picture naming. Mastery: names 30 items.

#### `loanword-adaptation-zu` · A2 · vocabulary
- **Scope:** class assignment of English and Afrikaans loans, vowel insertion into clusters, hyphen rule.
- **Size target:** pattern concept, ~30 model loans. **Each entry carries:** source word, origin tag, class.
- **Teach and test:** guess-the-loan from audio; adapt an English word. Mastery: rec of adapted loans in headlines (80%), recall: give the class prefix and form for 10 model loans.

#### `implosive-b-vs-bh` · A2 · pronunciation
- **Contrast:** implosive b vs depressor bh (slack or breathy-voiced stop that lowers the following tone).
- **Scoring:** transcript-only.
- **Families by label:** b/bh in stems from the frequency list.
- **Teach and test:** hi: Hindi bh is a closer start than English b but not identical (verify with learner-corpus audio); en: English b is neither; discrimination then imitation. Mastery: 75% discrimination.

#### `click-variants-zu` · A2 · pronunciation
- **Contrast:** plain (c, q, x), aspirated (ch, qh, xh), voiced (gc, gq, gx), nasal (nc, nq, nx), and the voiced nasal series (ngc, ngq, ngx).
- **Scoring:** transcript-only; generous until B1.
- **Families by label:** place-by-manner grid.
- **Teach and test:** grid listening, then production of the nasal series. Mastery: recognises variants in core words.

#### `tone-awareness-zu` · A2 · pronunciation
- **Contrast:** high vs low tone, unwritten; depressor consonants lower following tones.
- **Scoring:** listening only, outside level-up (D8).
- **Families by label:** the two u- subject concords; tone-only pairs (to be collected with audio).
- **Teach and test:** zh-Hans: reassure but warn tone is grammatical too and shifts in context (high-tone shift, depressors, §3.1); listening discrimination. Mastery: hears the 2sg/class 1 contrast in context (80%).

#### `syllabic-nasals-and-prenasalised-zu` · A2 · pronunciation
- **Contrast:** syllabic m in um- before polysyllabic stems; prenasalised mb, nd, ng, nk, nj, ny word-initially.
- **Scoring:** transcript-only.
- **Families by label:** um- + consonant vs umu- + consonant.
- **Teach and test:** en, es, fr, pt-BR: epenthetic vowel or dropped nasal; count syllables, imitate (practice). Mastery: 80% on 'how many syllables' listening items; production reported, not required.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in speech and messages.
- **Frame by label:** ngoba, ngakho, bese (+ subjunctive), ngemva kwalokho, kodwa, futhi.
- **Register boundary:** neutral.
- **Teach and test:** join-the-sentences; mastery: three connectors used correctly in a short text.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining, fixing a time.
- **Frame by label:** masi- (let's), -zo- (plans), ngo- (times), potential -nga- for "could you".
- **Register boundary:** decline with a reason and thanks.
- **Teach and test:** message exchange; mastery: completes an arrangement.

#### `online-transactions` · A2 · phrasing
- **Situation:** airtime, data, mobile money, delivery messages.
- **Frame by label:** English technical words with isiZulu frames.
- **Register boundary:** informal-neutral.
- **Teach and test:** read and act on service messages; mastery: correct actions.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a voice note or announcement.
- **Frame by label:** -thi, uthe / bathe (recent past of -thi), remote past for older news.
- **Register boundary:** neutral.
- **Teach and test:** listen and summarise in one line; mastery: main point correct.

#### `group-task-language` · A2 · phrasing
- **Situation:** working with others on a simple task.
- **Frame by label:** masi-, -cabanga ukuthi, who-does-what with SC.
- **Register boundary:** let elders speak first.
- **Teach and test:** collaborative task in app; mastery: suggests and agrees.

#### `polite-requests` · A2 · register
- **Situation:** asking anyone for anything, especially elders.
- **Frame by label:** ngicela + subjunctive or noun, ake + subjunctive, ngiyacela, plural of respect.
- **Register boundary:** never a bare imperative to an elder.
- **Teach and test:** rewrite commands as requests; mastery: request form chosen by addressee.

#### `informal-messages` · A2 · register
- **Situation:** WhatsApp, voice notes.
- **Frame by label:** shortened spellings, English words, emoji; voice notes as default.
- **Register boundary:** not for elders unknown to you or formal contacts.
- **Teach and test:** match message to recipient; mastery: register-appropriate reply.

#### `english-code-switching-zu` · A2 · register
- **Situation:** city talk mixing English words into isiZulu frames.
- **Frame by label:** English stems with isiZulu prefixes and concords.
- **Register boundary:** accepted in speech and chat; never required; formal items expect isiZulu.
- **Teach and test:** recognise mixed speech; mastery: understands mixed clips.

#### `respect-plural-address` · A2 · register
- **Situation:** elders, strangers, in-laws.
- **Frame by label:** sanibonani, 2pl ni- concords, third-person reference.
- **Register boundary:** singular to peers and children.
- **Teach and test:** choose sg or pl by addressee picture; mastery: 90% correct.

### B1

#### `participial-mood-zu` · B1 · grammar
- **Form:** participial SC: class 1 e-, class 2 be-, class 6 e- (the -a of a-, ba-, a- becomes -e); class 3 keeps u-; other classes and persons unchanged; negative -nga-...-i; used after uma, lapho, njengoba, -bona, and in while-clauses.
- **Meaning and use:** subordinate situation (while, when, as); also complements of perception verbs.
- **Typical errors:** all: indicative u- and a- forms in subordinate clauses; fr, es: subjunctive by analogy.
- **Teach and test:** link to the A2 patterns, then name the mood; transformation main-to-subordinate. Mastery: correct participial for persons and class 1/2.

#### `relative-clauses-zu` · B1 · grammar
- **Form:** relative concord + verb, suffix -yo when clause-final (disjoint); subject relatives first; relative concord + coalesced na- for 'who/which has' (labels: one of the most frequent relative types in speech and news).
- **Meaning and use:** the person who, the things that; object relatives in `oblique-and-possessive-relatives-zu` (B2).
- **Typical errors:** all: separate relative pronoun; missing -yo or adding it before an object.
- **Teach and test:** combine-two-clauses tasks with labels. Mastery: subject relatives for persons and four classes.

#### `past-continuous-be` · B1 · grammar
- **Form:** be- + participial SC + stem (bengi-, ubu-, ube-, besi-, beni-, bebe-); bekuyi- for "it was".
- **Meaning and use:** was doing, used to (with context), past states.
- **Typical errors:** all: remote past for ongoing past; wrong participial concord.
- **Teach and test:** "what were you doing" tasks. Mastery: correct forms for persons.

#### `conditional-uma-ngabe` · B1 · grammar
- **Form:** real: uma or uma ngabe + participial. Counterfactual: ukube in the if-clause; ngabe + compound past or potential in the main clause. ngabe alone = perhaps, I wonder (hedging).
- **Meaning and use:** real and hypothetical conditions; counterfactual refined at C2.
- **Typical errors:** all: future in the if-clause; building the counterfactual on ngabe alone without ukube; en: would-word calque.
- **Teach and test:** if-then matching. Mastery: rec + recall of real conditions and prod use of one; ukube … ngabe counterfactual rec + recall (prod refined at C2).

#### `causative-is` · B1 · grammar
- **Form:** -is- (-isa); many causatives are lexicalised (regular in form, own meaning: -sebenzisa use, -fundisa teach).
- **Meaning and use:** make, let, help do; many causatives are separate dictionary words.
- **Typical errors:** all: "make" as a separate verb; over-applying to lexicalised stems.
- **Teach and test:** base vs causative pairs. Mastery: recognises and forms ten pairs.

#### `reciprocal-an` · B1 · grammar
- **Form:** -an- (-ana) with plural subjects; with na- for the other party.
- **Meaning and use:** each other, together; lexicalised (-hlangana meet).
- **Typical errors:** all: singular subject without na-.
- **Teach and test:** relationship descriptions. Mastery: correct plural subject agreement.

#### `stative-ek` · B1 · grammar
- **Form:** -ek- (-eka); kwenzeka, kudingeka [V-att].
- **Meaning and use:** happen, be possible, be needed, get done (agentless).
- **Typical errors:** all: confusing with the passive; adding an agent.
- **Teach and test:** passive vs stative contrast. Mastery: rec 80% passive vs stative choice; recall: form the -ek- stative of a taught root in a gap fill; one prod use.

#### `reported-speech-zu` · B1 · grammar
- **Form:** -thi (say, think) as quotative; ukuthi (that); kusho (according to); question complements with ukuthi.
- **Meaning and use:** reporting statements and questions; tense is not backshifted.
- **Typical errors:** en, fr, es, pt-BR: backshifting; hi, zh-Hans: omitting ukuthi.
- **Teach and test:** report a voice note. Mastery: accurate report with ukuthi.

#### `aspect-sa-se` · B1 · grammar
- **Form:** persistive -sa- (still), negative -sa- + -i (no longer); exclusive se- (already, now) on SC.
- **Meaning and use:** still, no longer, already, by now.
- **Typical errors:** all: confusing -sa- and se-; adding a separate adverb.
- **Teach and test:** before-and-after pictures. Mastery: correct choice of still/already/no longer.

#### `exclusive-ka-not-yet` · B1 · grammar
- **Form:** a- + SC + -ka- + stem + -i; participial e- + -ka-. Re-levelled B2 → B1 by the resolver (9 Dec); the chunk is recognised from A2 (`negative-past-and-future`).
- **Meaning and use:** not yet; pairs with se- (already) and -sa- (still); constant in everyday exchanges.
- **Typical errors:** all: -sa- for not yet; en, fr, es, pt-BR: a past negative plus a separate 'yet' word; final -a kept.
- **Teach and test:** yet/already/still triads. Mastery: rec 80% choice; recall of the form for persons; one prod use.

#### `copulative-tenses-zu` · B1 · grammar
- **Form:** future kuzoba + noun, past bekungu-/bekuyi-, negative akusiye, akuyona, akuyiwo.
- **Meaning and use:** was, will be, isn't with nouns.
- **Typical errors:** all: using ngu- in the negative.
- **Teach and test:** identity across time. Mastery: three tenses and the negative.

#### `purpose-and-result-zu` · B1 · grammar
- **Form:** ukuze + subjunctive; ngakho, ngenxa yalokho; ngenxa ya- (because of).
- **Meaning and use:** so that, therefore, because of.
- **Typical errors:** all: indicative after ukuze; ngoba with a noun.
- **Teach and test:** cause-purpose sorting. Mastery: correct mood and connector.

#### `superlative-zu` · B1 · grammar
- **Form:** comparative + kuna- + class pronoun + -onke (than all, agreeing with the compared class; label), kakhulu with relatives.
- **Meaning and use:** the most, the best.
- **Typical errors:** all: missing class agreement in the "all" phrase.
- **Teach and test:** rank-the-items. Mastery: correct agreement in the superlative frame.

#### `negative-relative-and-participial` · B1 · grammar
- **Form:** relative or participial concord + -nga- + stem + -i (ongahambi, engazi).
- **Meaning and use:** who doesn't, without doing, not knowing.
- **Typical errors:** all: a- negative inside a relative.
- **Teach and test:** negate-the-clause items. Mastery: correct -nga- placement.

#### `compound-tenses-intro-zu` · B1 · grammar
- **Form:** be- + second verb (bengizo-, bengi-...-ile); recognition of others.
- **Meaning and use:** had done, was going to.
- **Typical errors:** all: two independent SCs without be-.
- **Teach and test:** recognition first, then the two common forms. Mastery: produces "was going to" and "had done".

#### `auxiliary-deficient-verbs-zu` · B1 · grammar
- **Form:** -vame, -hlale, -phinde, -buye, -cishe, -sheshe, -ze, -vele + participial, subjunctive or infinitive complement (each verb its own pattern); the negative experiential -kaze and emphatic -zange are taught in A2 `negative-past-and-future` (the earlier '-ke (ever)' entry was a slip for -kaze).
- **Meaning and use:** habit (usually, always), repetition (again), near-miss (nearly), sequence (until, eventually); isiZulu's way to express many adverb meanings.
- **Typical errors:** all: using a free adverb word; wrong complement mood.
- **Teach and test:** one auxiliary at a time with its complement; meaning-matching. Mastery: five auxiliaries used with correct complements.

#### `subject-inversion-and-topic-zu` · B1 · grammar
- **Form:** impersonal ku- + verb + postposed subject (no subject agreement with it); OC + verb + postposed object; conjoint form for new information.
- **Meaning and use:** introducing new subjects, focusing, topicalising known objects; frequent in news and stories.
- **Typical errors:** all: agreeing the verb with a postposed subject; en, fr: rigid SVO.
- **Teach and test:** reading headlines and story openings; choose word order for new vs known. Mastery: rec of inversion in news; recall of the conjoint/disjoint choice at 85% (moved here from A1 `present-tense-ya-long-form`); prod OC doubling.

#### `reduplication-zu` · B1 · grammar
- **Form:** stem doubling (verb, adjective, ideophone); stress on the penultimate of the whole.
- **Meaning and use:** doing a bit, here and there, repeatedly; intensity.
- **Typical errors:** all: doubling the prefix too; reading as emphasis only.
- **Teach and test:** meaning-guessing from known stems. Mastery: rec of meaning, recall: form the reduplicated stem of 5 taught verbs; one prod use.

#### `diminutive-and-feminine-suffixes-zu` · B1 · grammar
- **Form:** -ana, -anyana with palatalisation (-mb- > -nj-, -ph- > -sh-); -kazi (female, big, important); citation intombazane (variant intombazana).
- **Meaning and use:** size, affection, contempt; lexicalised diminutives.
- **Typical errors:** all: no sound change; -kazi read only as "female".
- **Teach and test:** form and meaning pairs. Mastery: forms diminutives of regular nouns.

#### `discourse-particles-zu` · B1 · grammar
- **Form:** -ke (enclitic), phela, nje, impela, -bo, angithi, yebo-ke. (-ze removed by the resolver: it is the deficient verb 'until, eventually', `auxiliary-deficient-verbs-zu`.)
- **Meaning and use:** stance, softening, emphasis, agreement-seeking; heavy in radio talk and conversation.
- **Typical errors:** all: overuse; wrong placement of enclitics.
- **Teach and test:** clip-based recognition, then one particle at a time in dialogues. Mastery: rec 80% particle-meaning in clips; recall of -ke and nje in gap fills; one prod use in a Talk or Text scene.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** workplace, school, university, applications (abafundi [V-att]).
- **Size target:** ~60. **Each entry carries:** class, English-in-speech flag.
- **Teach and test:** job ad reading. Mastery: discusses work and study.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** phone, data, apps, social media; English loans plus coined isiZulu terms (recognised).
- **Size target:** ~40. **Each entry carries:** loan vs coinage tag.
- **Teach and test:** app-setting tasks. Mastery: rec 80% on tech-message items; recall 80% of the ~40 items (English loan or isiZulu term accepted).

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, township and suburb housing, water and electricity problems.
- **Size target:** ~40. **Each entry carries:** class, locative.
- **Teach and test:** complaint scenarios. Mastery: describes housing problems.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** Home Affairs, ID, banks, municipality, grants, forms; the NCHLT government corpus is rich here [V computed §4.4: isicelo, umthetho in the top 25 forms].
- **Size target:** ~50. **Each entry carries:** formal/English alternates.
- **Teach and test:** form-filling, notice reading. Mastery: completes a simple form.

#### `false-friends` · B1 · vocabulary
- **Scope:** per native language; English loans whose meaning shifted; Xhosa or Sotho look-alikes heard in Gauteng.
- **Size target:** ~30 per native language. **Each entry carries:** native-language key, contrast note.
- **Teach and test:** trap items in reading. Mastery: avoids listed traps.

#### `ideophones-zu` · B1 · vocabulary
- **Scope:** sound-symbolic words with -thi or -enza; manner, silence, suddenness, colour intensity (examples attested only, map judgement call 2).
- **Size target:** ~30. **Each entry carries:** governing verb, meaning field, audio (prosody matters).
- **Teach and test:** clip-based recognition from storytelling and radio. Mastery: rec of 20 in context; recall of 10 with their governing verb from a meaning cue.

#### `verb-extension-families` · B1 · vocabulary
- **Scope:** one root with its extensions and deverbative nouns.
- **Size target:** ~20 families. **Each entry carries:** root, extended forms, nouns, lexicalisation flag.
- **Teach and test:** guess-the-meaning from the root. Mastery: 70% correct guesses on unseen family members.

#### `tone-pairs-recognition` · B1 · pronunciation
- **Contrast:** lexical tone-only pairs and the subject-concord tone contrast.
- **Scoring:** listening only, outside level-up.
- **Families by label:** pairs to be collected from reference audio (not invented).
- **Teach and test:** discrimination with audio; note that high-tone shift (a high surfacing earlier, often on the antepenult) and depressor consonants change how a pair sounds in context [I, verify with reference audio]. Mastery: 70% discrimination.

#### `connected-speech-zu` · B1 · pronunciation
- **Contrast:** coalescence and elision across morphemes and words; dropped -ya- and initial vowels in fast speech.
- **Scoring:** listening comprehension only.
- **Families by label:** a+i, a+u merges; vowel elision at word junctions.
- **Teach and test:** slow vs fast versions of the same clip. Mastery: understands fast clips with known words.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** real conversation and radio.
- **Frame by label:** manje, nje, phela, angithi, English "so"; see `discourse-particles-zu`.
- **Register boundary:** informal speech.
- **Teach and test:** filler spotting in clips; mastery: natural use in voice replies.

#### `idioms` · B1 · phrasing
- **Situation:** everyday conversation and media.
- **Frame by label:** izisho attested in captions or a cited source only.
- **Register boundary:** some idioms are for older speakers.
- **Teach and test:** meaning-matching; mastery: understands 20 attested idioms.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling what happened.
- **Frame by label:** remote past, ngemva kwalokho, bese, ekugcineni.
- **Register boundary:** neutral.
- **Teach and test:** picture-story retell; mastery: five-step sequence.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** discussions, comments.
- **Frame by label:** -cabanga ukuthi, ngokubona kwami, -vumelana na- (negative to disagree).
- **Register boundary:** soften with elders.
- **Teach and test:** opinion with reason; mastery: two reasons given.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why.
- **Frame by label:** ngoba, ngenxa ya-, ngakho, okuholela ku-.
- **Register boundary:** neutral.
- **Teach and test:** cause-effect chains; mastery: correct connectors.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** service cuts, wrong orders, late taxis.
- **Frame by label:** greeting, polite request, problem statement, ngicela + resolution.
- **Register boundary:** politeness even in complaint.
- **Teach and test:** role-play; mastery: resolves the problem politely.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future plans.
- **Frame by label:** -themba, -fisa, -zo-, uma conditions.
- **Register boundary:** neutral.
- **Teach and test:** goal description; mastery: three plans with conditions.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** social media comments.
- **Frame by label:** reactions, agreement particles, mixed isiZulu/English.
- **Register boundary:** informal; respect still expected.
- **Teach and test:** reply to posts; mastery: appropriate replies.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** news items and notices.
- **Frame by label:** reported speech, kusho.
- **Register boundary:** neutral.
- **Teach and test:** three-line summary; mastery: main points accurate.

#### `checking-understanding` · B1 · phrasing
- **Situation:** clarifying in conversation.
- **Frame by label:** -sho ukuthi, phinda (repeat), ngiyaxolisa.
- **Register boundary:** neutral.
- **Teach and test:** clarification turns; mastery: repairs a misunderstanding.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between an isiZulu speaker and another.
- **Frame by label:** -thi, ukuthi, kusho.
- **Register boundary:** keep respect forms when relaying an elder's words.
- **Teach and test:** mediation task; mastery: accurate relay.

#### `formal-register` · B1 · register
- **Situation:** letters, notices, radio, meetings.
- **Frame by label:** full forms, isiZulu words over English, plural of respect.
- **Register boundary:** formal vs urban mixed.
- **Teach and test:** register sorting; mastery: rewrite an informal note formally.

#### `hlonipha-respect-basics` · B1 · register
- **Situation:** behaviour with elders and in-laws.
- **Frame by label:** no names for elders, kin terms, plurals, lowered voice and gaze.
- **Register boundary:** avoidance vocabulary is C1 recognition only.
- **Teach and test:** scenario judgement; mastery: correct choices in scenarios.

#### `social-formulas-zu` · B1 · register
- **Situation:** apologies, condolences, congratulations, group thanks.
- **Frame by label:** siyabonga, ngiyaxolisa, halala, condolence formulas (attested only).
- **Register boundary:** condolence formulas follow the family's practice.
- **Teach and test:** match formula to event; mastery: 90%.

#### `euphemisms-and-taboo-topics-zu` · B1 · register
- **Situation:** death, illness, body, sex; talk before elders.
- **Frame by label:** -dlula emhlabeni (pass away) as a label; -khothama for the death of the king and royal or senior traditional leaders [V-att: Ilanga form ekhotheme], never for ordinary people.
- **Register boundary:** direct words are rude before elders; the royal verb is never used for ordinary people (see B2 `traditional-authority-register`).
- **Teach and test:** pick the respectful form; mastery: 90% correct register choice.

### B2

#### `negative-moods-full` · B2 · grammar
- **Form:** negative subjunctive (-nga-...-i), negative imperative (unga-...-i, musa), negative potential (-nge-...-e), negative infinitive (ukunga-...-i), negative participial.
- **Meaning and use:** the full negative system; builds on A2 `prohibitions-musa-zu`.
- **Typical errors:** all: present-negative a- inside non-indicative moods; -a kept.
- **Teach and test:** mood-by-mood negation tables, then mixed items. Mastery: 80% correct across five moods.

#### `passive-agent-ngu` · B2 · grammar
- **Form:** passive verb + copulative ngu-/yi-/ng- + agent noun (coalesced).
- **Meaning and use:** done by; news and official text.
- **Typical errors:** all: a separate "by" word; nga- instead of ngu-.
- **Teach and test:** headline transformation. Mastery: produces agent passives.

#### `extension-stacking` · B2 · grammar
- **Form:** fixed order of stacked extensions (-isis-, -el-, -an-, -is-, -ek-, -w-), e.g. applicative + reciprocal, causative + passive.
- **Meaning and use:** precise valency changes; common in formal text.
- **Typical errors:** all: wrong order; dropping one extension.
- **Teach and test:** parse-the-stem tasks. Mastery: rec: parses three-extension forms (80%); recall: build a two-extension stem in the right order; one prod use.

#### `remote-future-yo` · B2 · grammar
- **Form:** SC + -yo- + stem; negative a- + SC + -yuku-.
- **Meaning and use:** remote or less certain future; less frequent than -zo- in speech (verify with the caption corpus).
- **Typical errors:** all: -yo- in the relative suffix sense.
- **Teach and test:** recognition in formal and older speech. Mastery: recognises and forms.

#### `concessive-clauses-zu` · B2 · grammar
- **Form:** nakuba, noma, ngisho noma + participial.
- **Meaning and use:** although, even if.
- **Typical errors:** all: indicative after nakuba.
- **Teach and test:** concession in argument texts. Mastery: produces two concessive patterns.

#### `headline-syntax-zu` · B2 · grammar
- **Form:** verb-first headlines; impersonal ku- + conjoint recent past (-e, passive -we) with a postposed subject (Kuboshwe, Kuqashwe type); disjoint perfect (-ile, passive -iwe) when the verb agrees with a dislocated subject (Ligwetshiwe type) [V-att headlines; analysis I]. See `subject-inversion-and-topic-zu`.
- **Meaning and use:** reading Isolezwe and Ilanga.
- **Typical errors:** all: reading the first noun as subject.
- **Teach and test:** headline-to-gist items with real headlines (attested only). Mastery: rec: correct gist for 80% of headlines; recall: order tiles (verb, ku-, subject) into headline order; prod: rewrite a gloss as a verb-first headline label in a Text scene.

#### `oblique-and-possessive-relatives-zu` · B2 · grammar
- **Form:** relative concord of the subject + OC agreeing with the head (object relatives); lapho or locative relatives; possessive relatives with a possessive pronoun agreeing with the head.
- **Meaning and use:** the book that I read, the place where, the person whose; news and formal writing.
- **Typical errors:** all: relative concord of the head instead of the subject; missing resumptive OC.
- **Teach and test:** combine-two-clauses with labels; reading items. Mastery: object relatives produced, possessive relatives recognised.

#### `reversive-and-other-extensions-zu` · B2 · grammar
- **Form:** reversive -ulul-/-ul-, intensive -isis-, perfective -elel-, positional -am-.
- **Meaning and use:** undo, do thoroughly, completely; mostly lexicalised.
- **Typical errors:** all: reading reversives as base verbs.
- **Teach and test:** family guessing. Mastery: rec of reversives and intensives (80%); recall: form the reversive of 3 taught stems in a gap fill; one prod use.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** courts, police, municipalities, SABC and newspaper words (enkantolo, isidumbu [V-att]).
- **Size target:** ~120. **Each entry carries:** class, formal register tag.
- **Teach and test:** headline reading. Mastery: recall 80% of the 120 items from headline gloss cards, plus clip gist multiple choice (rec) at 80%.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** elections, parties, service delivery, protest (abavoti, ababhikishi [V-att]).
- **Size target:** ~100. **Each entry carries:** class, acronym hyphenation.
- **Teach and test:** news clips. Mastery: rec 80% on clip gist items; recall 80% of the 100 items from gloss cards.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** prices, taxes, unemployment, business.
- **Size target:** ~80. **Each entry carries:** English alternate.
- **Teach and test:** economy items. Mastery: recall 80% of the 80 items; rec 80% on a price/jobs clip.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** drought, floods, climate, health science.
- **Size target:** ~80. **Each entry carries:** coined vs loan tag.
- **Teach and test:** weather and health news. Mastery: rec 80% on report gist items; recall 80% of the 80 items.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** maskandi, isicathamiya, gqom, amapiano; drama, literature.
- **Size target:** ~70. **Each entry carries:** genre tags, loan flags.
- **Teach and test:** music and TV clips. Mastery: recall 80% of the 70 items plus one prod use in a Text scene.

#### `word-building` · B2 · vocabulary
- **Scope:** agentive um-...-i, instrumental isi-...-o, abstract ubu-, infinitive nouns, compounds.
- **Size target:** pattern concept, ~40 model words. **Each entry carries:** root, pattern.
- **Teach and test:** derive-the-noun tasks. Mastery: correct derivation from known roots.

#### `kzn-and-gauteng-accent-recognition` · B2 · pronunciation
- **Contrast:** KZN rural, KZN urban, Gauteng speech.
- **Scoring:** recognition only (listening multiple choice).
- **Families by label:** vowel quality, click weakening, English insertions.
- **Teach and test:** label-the-clip. Mastery: 70% correct.

#### `intonation-for-meaning-zu` · B2 · pronunciation
- **Contrast:** emphasis, surprise and politeness contours over lexical tone.
- **Scoring:** listening only.
- **Families by label:** neutral vs emphatic readings.
- **Teach and test:** match contour to meaning. Mastery: 70%.

#### `argument-connectors` · B2 · phrasing
- **Situation:** discussion and writing.
- **Frame by label:** okokuqala, ngaphezu kwalokho, nokho, ngakolunye uhlangothi, ekugcineni.
- **Register boundary:** formal.
- **Teach and test:** structure an argument; mastery: four connectors used correctly.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** debate.
- **Frame by label:** nakuba, kodwa-ke, nokho.
- **Register boundary:** neutral.
- **Teach and test:** concede-then-oppose; mastery: correct patterns.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** group talk.
- **Frame by label:** inviting turns, summarising, respect for elders' order.
- **Register boundary:** formal-neutral.
- **Teach and test:** chair a mini discussion; mastery: everyone invited.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** cautious claims.
- **Frame by label:** kungenzeka, mhlawumbe, cishe, kubonakala sengathi.
- **Register boundary:** neutral.
- **Teach and test:** hedge a claim; mastery: appropriate hedges.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group chats, shared tasks.
- **Frame by label:** referring to others' messages, clarifying.
- **Register boundary:** informal-neutral.
- **Teach and test:** shared task; mastery: misunderstanding resolved.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing, especially with elders.
- **Frame by label:** softeners, hedges, plural of respect.
- **Register boundary:** never blunt with elders.
- **Teach and test:** role-play; mastery: disagreement without offence.

#### `reformulating` · B2 · phrasing
- **Situation:** saying it another way.
- **Frame by label:** ngamanye amazwi, ngisho ukuthi.
- **Register boundary:** neutral.
- **Teach and test:** paraphrase tasks; mastery: accurate paraphrase.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** reporting a debate.
- **Frame by label:** reported speech, kusho, connectors.
- **Register boundary:** neutral.
- **Teach and test:** summarise a radio debate; mastery: both sides relayed.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essays and talks.
- **Frame by label:** introduction, points, conclusion with connectors.
- **Register boundary:** formal.
- **Teach and test:** short essay; mastery: coherent structure.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** natural phrasing.
- **Frame by label:** -thatha + isinqumo (a label pair; attest in the corpus before content uses it), other pairs from the frequency corpus only.
- **Register boundary:** some formal.
- **Teach and test:** collocation matching; mastery: 80%.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, emails, notices.
- **Frame by label:** government isiZulu (Vuk'uzenzele; NCHLT's government domain as a model) [V computed §4.4].
- **Register boundary:** standard only.
- **Teach and test:** write a notice; mastery: correct register.

#### `code-switching-awareness-zu` · B2 · register
- **Situation:** where mixing is normal vs where pure isiZulu is expected.
- **Frame by label:** city talk and chat vs news, ceremonies, rural elders.
- **Register boundary:** explicit.
- **Teach and test:** judge-the-setting; mastery: 85%.

#### `urban-zulu-iscamtho-recognition` · B2 · register
- **Situation:** comedy, music, youth speech.
- **Frame by label:** township slang items, attested only.
- **Register boundary:** recognition only.
- **Teach and test:** clip comprehension; mastery: gist of slang clips.

#### `traditional-authority-register` · B2 · register
- **Situation:** news and speech about the king and amakhosi.
- **Frame by label:** iSilo, iNkosi, amakhosi, -khothama [V-att].
- **Register boundary:** respect vocabulary only for these referents.
- **Teach and test:** news reading; mastery: correct interpretation.

### C1

**Mastery for C1–C2 phrasing and register blocks (resolver rule, 9 Dec):** where a block below
says "mastery: <outcome>", the evidence is rec 80% on a clip or text item about the frame,
recall of the frame's labels in a gap fill, and (productive concepts) one prod use in a Talk or
Text scene judged by the rubric judge at its pass threshold. Recognition-only concepts (map §5.1)
need the rec item only.

#### `narrative-consecutive-zu` · C1 · grammar
- **Form:** chains of remote-past and consecutive forms in storytelling (verify the consecutive forms against Poulos and Msimang).
- **Meaning and use:** izinganekwane and oral narrative.
- **Typical errors:** all: switching tense mid-chain.
- **Teach and test:** retell a PD tale (Callaway 1868 per `african-creole.md` §11 [V-doc]). Mastery: consistent narrative chain.

#### `emphasis-and-clefts-zu` · C1 · grammar
- **Form:** ngu-/yi- + noun + relative clause (clefts); topic fronting; right-dislocation with OC.
- **Meaning and use:** focus and contrast.
- **Typical errors:** all: no relative concord after the cleft.
- **Teach and test:** focus transformation. Mastery: produces clefts.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** university and government terminology; when English is used instead.
- **Size target:** ~300. **Each entry carries:** domain, English alternate.
- **Teach and test:** academic reading. Mastery: rec 80% on term-to-definition matching; recall 70% of the 300 items (isiZulu term or the accepted English one).

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** izaga and izisho attested in captions or cited sources.
- **Size target:** ~60. **Each entry carries:** source citation, meaning, usage note.
- **Teach and test:** meaning-matching. Mastery: interprets 40.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms and register.
- **Size target:** ~100 sets. **Each entry carries:** register tag.
- **Teach and test:** choose-the-best-word. Mastery: 80%.

#### `ceremony-and-custom-vocab-zu` · C1 · vocabulary
- **Scope:** weddings, ilobolo, umemulo, funerals, amadlozi.
- **Size target:** ~80. **Each entry carries:** cultural note, sensitivity flag.
- **Teach and test:** culture texts. Mastery: recall 80% of the 80 items; one prod use explaining a custom in a Text scene (rubric-judged).

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** irony, surprise, storytelling, praise contours.
- **Scoring:** listening only.
- **Families by label:** narrative vs conversational delivery.
- **Teach and test:** clip matching. Mastery: 70%.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** talk radio, meetings.
- **Frame by label:** persuasion moves with connectors.
- **Register boundary:** formal-neutral.
- **Teach and test:** debate task; mastery: persuasive turn.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining custom, history, music, sport.
- **Frame by label:** definitions, examples.
- **Register boundary:** respectful.
- **Teach and test:** explain to an outsider; mastery: clear explanation.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural conversation.
- **Frame by label:** attested idioms, ideophones.
- **Register boundary:** register-aware.
- **Teach and test:** conversation; mastery: natural use.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** comedy, talk shows.
- **Frame by label:** intonation, particles.
- **Register boundary:** informal.
- **Teach and test:** detect irony; mastery: 70%.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** guiding groups.
- **Frame by label:** open questions, summaries.
- **Register boundary:** formal-neutral.
- **Teach and test:** lead a discussion; mastery: goals met.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** telling stories.
- **Frame by label:** narrative chains, ideophones, the folktale opening and closing formulas (attested only).
- **Register boundary:** informal-traditional.
- **Teach and test:** tell a story; mastery: engaging narrative.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining isiZulu and English sources.
- **Frame by label:** reported speech, connectors.
- **Register boundary:** formal.
- **Teach and test:** synthesis task; mastery: accurate synthesis.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** comedy.
- **Frame by label:** puns, teasing, tone play.
- **Register boundary:** informal.
- **Teach and test:** joke comprehension; mastery: explains jokes.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame by label:** class pronouns, demonstratives, connectors.
- **Register boundary:** formal.
- **Teach and test:** cohesive essay; mastery: clear reference.

#### `register-switching` · C1 · register
- **Situation:** deep, standard and mixed speech.
- **Frame by label:** lexical and phonetic choices.
- **Register boundary:** explicit.
- **Teach and test:** rewrite for audience; mastery: appropriate switching.

#### `online-tone-and-register` · C1 · register
- **Situation:** online spaces.
- **Frame by label:** humour, respect, call-outs.
- **Register boundary:** platform norms.
- **Teach and test:** judge posts; mastery: 80%.

#### `strong-language-awareness` · C1 · register
- **Situation:** insults and taboo words in media.
- **Frame by label:** recognition only; no production items. Includes insults built on the kin possessive unyoko (your mother), which are far stronger than any English gloss.
- **Register boundary:** some words far stronger than their English gloss.
- **Teach and test:** severity rating; mastery: recognition.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** features, editorials, literature.
- **Frame by label:** formal vocabulary and syntax.
- **Register boundary:** written formal.
- **Teach and test:** reading; mastery: comprehension.

#### `youth-slang-recognition-zu` · C1 · register
- **Situation:** social media and youth speech.
- **Frame by label:** current slang, attested only, refreshed from captions.
- **Register boundary:** recognition only.
- **Teach and test:** clip comprehension; mastery: gist.

#### `hlonipha-avoidance-recognition` · C1 · register
- **Situation:** rural speech and drama.
- **Frame by label:** avoidance substitutes for in-laws' names and syllables (recognition only; current use to verify).
- **Register boundary:** never required of learners.
- **Teach and test:** recognition in drama clips; mastery: identifies avoidance speech.

#### `clan-names-izithakazelo` · C1 · register
- **Situation:** warmth and respect via clan praise names.
- **Frame by label:** isithakazelo of the addressee's clan.
- **Register boundary:** use only when invited.
- **Teach and test:** recognition and appropriate-use judgement; mastery: correct judgement.

### C2

#### `izibongo-and-poetic-language` · C2 · grammar
- **Form:** parallelism, praise names, archaic forms in izibongo, isicathamiya and maskandi lyrics.
- **Meaning and use:** recognition only; needs the recognition-only exemption for grammar (map §5.1).
- **Typical errors:** all: literal reading; en, fr: expecting rhyme rather than parallelism.
- **Teach and test:** analysis of attested public-domain texts. Mastery: rec 80% on device-identification items (parallelism, praise name, archaic form) on two days.

#### `archaic-and-literary-forms-zu` · C2 · grammar
- **Form:** older disjunctive spellings, archaic tenses (Doke-era, Bible).
- **Meaning and use:** recognition only.
- **Typical errors:** all: mistaking old spelling for errors.
- **Teach and test:** reading older texts (Callaway 1868 [V-doc]). Mastery: rec 80% on modern-equivalent matching for the listed older spellings and forms.

#### `fine-mood-and-aspect-choice-zu` · C2 · grammar
- **Form:** near-equivalent TAM and mood choices (e.g. -zo- vs -yo-, -ile vs remote past, participial vs indicative, ukube … ngabe counterfactuals with compound forms).
- **Meaning and use:** precise distinctions of time distance, certainty and backgrounding in narrative, argument and formal writing.
- **Typical errors:** all: defaulting to one form; en, fr, es, pt-BR: mapping isiZulu past distance onto their own past tenses; zh-Hans, hi: leaving time to adverbs.
- **Teach and test:** choose-the-nuance items, then rewriting. Mastery: rec 80% choose-the-nuance; recall: transform 10 forms on cue; one prod use in a Text scene.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** shades of meaning and social overtones.
- **Size target:** ~150 items. **Each entry carries:** connotation note.
- **Teach and test:** nuance choice. Mastery: 80%.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literary and deep isiZulu vocabulary.
- **Size target:** ranks above ~7,000 (§4.6). **Each entry carries:** source.
- **Teach and test:** literary reading. Mastery (recognition-only, map §5.1 since 9 Dec): rec 80% on gloss matching of listed items in attested texts.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** full tone, length and intonation control.
- **Scoring:** not scored at launch.
- **Families by label:** tone-sensitive pairs.
- **Teach and test:** imitation with feedback later (practice, no evidence). Mastery: 80% on contour matching (which reading carries which meaning) in listening items.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** northern and southern KZN and Gauteng isiZulu; recognising Zimbabwean (Northern) Ndebele as a related separate language.
- **Scoring:** recognition only.
- **Families by label:** accent features.
- **Teach and test:** label-the-clip. Mastery: 70%.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to proverbs, songs, history.
- **Frame by label:** attested allusions only.
- **Register boundary:** varies.
- **Teach and test:** explain allusions; mastery: accurate explanation.

#### `building-consensus` · C2 · phrasing
- **Situation:** community-meeting style.
- **Frame by label:** consensus moves.
- **Register boundary:** formal.
- **Teach and test:** consensus task; mastery: agreement reached.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** analysing slant and irony.
- **Frame by label:** analytical vocabulary.
- **Register boundary:** formal.
- **Teach and test:** text analysis; mastery: insightful analysis.

#### `fine-modification` · C2 · phrasing
- **Situation:** precise claims.
- **Frame by label:** hedges, intensifiers, auxiliaries.
- **Register boundary:** neutral.
- **Teach and test:** qualify claims; mastery: precise qualification.

#### `genre-conventions` · C2 · phrasing
- **Situation:** letters, speeches, eulogies, reviews.
- **Frame by label:** genre structures (attested models only).
- **Register boundary:** genre-specific.
- **Teach and test:** genre writing; mastery: conventions met.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** heated threads.
- **Frame by label:** de-escalation moves.
- **Register boundary:** tactful.
- **Teach and test:** reply to conflict; mastery: de-escalated.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** speaking around difficulty.
- **Frame by label:** restarts, reformulation.
- **Register boundary:** neutral.
- **Teach and test:** spontaneous speech; mastery: smooth repair.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what variation signals.
- **Frame by label:** rural, urban, iscamtho, Gauteng forms.
- **Register boundary:** analysis only.
- **Teach and test:** discuss clips; mastery: accurate analysis.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** parliament, courts, traditional councils.
- **Frame by label:** formal set phrases (attested only).
- **Register boundary:** highest formality.
- **Teach and test:** reading and listening; mastery: comprehension.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating generations, urban-rural, insiders-outsiders.
- **Frame by label:** explanation and respect strategies.
- **Register boundary:** context-dependent.
- **Teach and test:** mediation task; mastery: successful mediation.

---

## §3 Pronunciation, tone and phoneme notes

All [I] unless tagged; the map's "Pronunciation inventory notes" and contrast notes are the
base [V-doc `zu.md`].

### 3.1 Inventory

- **Vowels:** five, a e i o u, no reduction; raised variants of e and o before high vowels
  are not scored. Final vowels carry mood and tense.
- **Clicks:** three places (dental c, postalveolar q, lateral x) by five manners: plain (c,
  q, x), aspirated (ch, qh, xh), voiced/depressor (gc, gq, gx), nasal (nc, nq, nx) and voiced
  nasal (ngc, ngq, ngx). In the NCHLT clean corpus, tokens containing the letter c are 4.0%,
  q 4.6%, x 1.1% [V computed §4.4]: clicks are frequent enough to matter from A1.
- **Laterals:** voiceless hl and voiced dl fricatives (5.3% and 2.9% of NCHLT tokens contain
  them [V computed]), plus l.
- **Stops:** plain (often ejective) p, t, k vs aspirated ph, th, kh; implosive b vs depressor
  (slack or breathy-voiced) bh; voiced d, g; k may be voiced in some words.
- **Fricatives and affricates:** f, v, s, z, sh, h, hh (voiced h, depressor), j, tsh.
- **Nasals:** m, n, ny, ng (velar, before g/k), syllabic m in um-; prenasalised clusters.
- **Tone:** two level tones (high and low) with falling contours; not written. Lexical and
  grammatical functions (2sg u- vs class 1 u- concord). **Depressor consonants** (bh, d, g,
  v, z, hh, j, dl, gc, gq, gx and voiced nasal clicks) lower following high tones and can block or
  shift a high tone. **High-tone shift:** a high tone often surfaces to the left of where it is
  underlyingly, commonly on the antepenultimate syllable, so a word's pitch shape changes with
  suffixes and context [I, verify with reference audio]. Tone-only pairs and the 2sg/class 1
  concord contrast must be heard in context, not only in isolation.
- **Stress and length:** penultimate stress with vowel lengthening, phrase-final strongest.
- **Syllables:** open (C)V, nasal + consonant onsets; syllabic m.

### 3.2 Hard contrasts per native language

| Native | Hardest | Advantage |
|---|---|---|
| en | clicks, hl/dl, unaspirated p/t/k, implosive b, five full vowels, tone | none for clicks; South African English speakers hear isiZulu daily |
| es | clicks, hl/dl, aspirated ph/th/kh, tone | five vowels; unaspirated stops |
| zh-Hans | clicks, laterals, pinyin c/q/x mapping, implosive b | tone concept; aspiration contrast |
| hi | clicks, hl/dl, tone; Hindi bh is a closer start than English b for depressor bh but not identical | aspiration contrast; retroflex vs dental awareness helps with c vs q |
| pt-BR | clicks, hl/dl, vowel reduction and nasal vowels to suppress, tone | unaspirated stops |
| fr | clicks, hl/dl, final stress to move, final vowels to keep, tone | unaspirated stops |

### 3.3 Connected speech and intonation

- **Coalescence** at morpheme boundaries is written (na + i > ne, nga + u > ngo) and must be
  taught as grammar; in fast speech further elision occurs (initial vowels, -ya-) and is
  listening-only.
- **Phrase-final lengthening** marks the end of the phonological phrase and interacts with the
  conjoint/disjoint verb forms.
- **Questions:** untagged yes/no questions rely on intonation. Working hypothesis [I, verify
  with reference audio, map call 7]: the penultimate lengthening is reduced or suspended and the
  pitch register is raised. Tags na, yini, angithi are more reliable for learners.
- **Emphasis and emotion:** pitch range and lengthening over the lexical tones; ideophones
  have their own expressive prosody.

### 3.4 Script–sound mapping

- Near-phonemic Latin orthography, no diacritics; tone and length unmarked.
- Digraphs and trigraphs are single sounds (hl, dl, ph, th, kh, bh, sh, ny, hh, ch, qh, xh,
  gc, gq, gx, nc, nq, nx, ngc, ngq, ngx, tsh).
- Conjunctive writing makes long words; reading aloud needs morpheme segmentation as an aid
  (S3). Capitals inside words (3.87% of NCHLT tokens begin lower-case then switch to a capital
  [V computed]) and hyphens (1.4% of tokens [V computed]) do not change pronunciation.

### 3.5 What ASR and TTS can and cannot do

- **ASR:** Omnilingual `zul_Latn` (Apache-2.0) 28.4% WER and MMS 33.3% WER on the Okiri
  comparison [V-doc `omnilingual-vs-mms.md`]; asr-africa W2V2-BERT and Whisper models fine-tuned
  on NCHLT report 7.89% and 8.20% WER on read speech [V-doc `languages/zu.md` §7.1]. Read
  speech flatters them; urban mixed speech will be worse.
- **Pronunciation assessment:** no vendor offers isiZulu (Azure's list has no `zu-ZA` [V-doc
  map]); scoring is transcript-only at launch (did the recogniser hear the target word), with
  an own phoneme scorer later evaluated on the isiZulu Second Language Learner Speech Corpus
  (CC BY-SA 4.0) [V-doc map].
- **Tone:** neither ASR transcripts nor the planned scorer judge tone; tone stays listening-only
  and outside level-up (D8).
- **TTS:** voice availability and quality are covered in `docs/languages/zu.md` §4 [V-doc];
  Lwazi TTS data is CC BY-NC-ND and not usable commercially without a licence [V-doc].

### 3.6 What the pronunciation card must show

1. The word in standard spelling, segmented by morpheme (fading per learner once
   `word-division-and-spelling-zu` is mastered).
2. Reference audio at natural and slow speed.
3. Click and lateral letters highlighted with place-of-articulation icons.
4. Penultimate syllable marked (length), syllabic m marked.
5. Tone shown as a high/low contour from reference audio (dictionary acute on the citation
   form, card only), labelled "not scored".
6. Native-language warnings from §3.2.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: NCHLT isiZulu Text Corpora (licence checked today)

- **What:** the isiZulu part of the NCHLT Text project (South African Department of Arts and
  Culture; Centre for Text Technology, North-West University), SADiLaR record
  https://hdl.handle.net/20.500.12185/321, file `corpora.nchlt.zu.zip` (13.38 MB on the
  record; 14,032,245 bytes downloaded), dated 2014-05-30 [V]. It holds 926 source documents,
  a RAW and a CLEAN corpus (`CORP.NCHLT.zu.CLEAN.2.0.txt`), a word-form frequency lexicon
  (`FREQ.LEX.NCHLT.zu.txt`, 54,370 lines) and named-entity lists [V].
- **Licence at the source (opened 9 December 2026):**
  - SADiLaR record licence field: "Creative Commons Attribution 2.5 South Africa License" [V].
  - `zu/Info.NCHLT.Corpora.Readme.txt`, section 4: "These files are distributed under the
    Creative Commons Attribution 2.5 South Africa license. … all files are distributed under
    the same conditions." with "Attribute work to: South African Department of Arts and
    Culture & Centre for Text Technology (CTexT, North-West University, South Africa)" [V].
  - Corpus file header: "License: Creative Commons Attribution 2.5 South Africa … Name and
    version: NCHLT Clean isiZulu Text Corpus v2.0" [V].
- **CC BY 2.5 ZA legal code** (https://creativecommons.org/licenses/by/2.5/za/legalcode,
  opened today) [V]:
  - §3 grants the rights "to reproduce the Work; … to create and reproduce Derivative Works;
    … to distribute copies of, display publicly, perform publicly, and broadcast Derivative
    Works".
  - §4 restricts distribution of **the Work** ("only under the terms of this Licence, and You
    must include a copy of, or the Uniform Resource Identifier for, this Licence"), forbids
    technological measures on the Work inconsistent with the licence, and requires credit for
    the Work and any Derivative Works ("provide credit reasonable to the medium or means that
    You are utilizing"). There is **no NonCommercial and no ShareAlike term** in the text read.
- **Reading** *(judgement, not legal advice)*: commercial use is allowed with attribution. A
  lemma rank table derived from the corpus is a Derivative Work (or uncopyrightable facts),
  which Okiri may license as it likes, with credit. Okiri must not ship the corpus text
  itself under any terms other than CC BY 2.5 ZA. The underlying documents are mostly South
  African government documents plus about 20% of the files from the PulaImvula farming magazine
  (about 112k words; 190 of 926 source files, counted by Reviewer B today [V computed by the
  reviewer, `reviews/zu.md` B8]); the README says only "government domain". The corpus licence
  is the licence that applies to Okiri's use (lawyer check in §5, now including third-party
  magazine content).
- **Verdict: cleared for commercial use with attribution.**
- **Why it is primary despite its domain:** it is the only isiZulu text resource found today
  that is (a) licence-clear at the source, (b) large enough (1.47M tokens [V computed]), and
  (c) shipped together with a CC BY lemmatiser lexicon and CC BY gold lemma data from the same
  project (§4.3). Its weakness is register: government documents (health schemes, courts,
  education circulars). The brief's principle "real speech first" (`docs/languages/zu.md`
  §2 [V-doc]) is kept by re-weighting with spoken sources (§4.2) before any level band is
  frozen *(judgement)*.

### 4.2 Companions and fallback

| Resource | Licence (status) | Role |
|---|---|---|
| Okiri pool transcripts (YouTube captions of feed clips, second-recogniser checked) | Okiri's own counts; storage terms open (`vocabulary-frequency-plan.md` §1.3) [V-doc] | **Spoken re-weighting**, the long-term main ranking signal per `languages/zu.md` §2.1; needs ≥ 1.5–2M running words [V-doc] |
| **African Storybook isiZulu** (CC BY 4.0 items only) | Per item: 405 books, 163 approved CC BY 4.0 + 129 unapproved CC BY; 31 + 9 CC BY-NC refused; 73 with no licence string excluded until hand-checked [V-doc `content-sources/by-language/african-creole.md` §12.1, rated P1 for A1–B1] | **A1–B2 low-band companion** (added by the resolver): narrative, child-directed text far closer to A1–B1 needs than government text; CC BY 4.0 adds attribution only, so it may enter the shipped table |
| Ukhozi FM and SABC Izindaba transcribed by Okiri | Counting only; audio rights stay with SABC [V-doc] | Second spoken signal; standard register |
| FLEURS `zu_za` transcripts | CC BY 4.0 [V, dataset card `license: cc-by-4.0`] | Read-speech cross-check (30,221 running words [V-doc]); attribution only |
| FineWeb-2 `zul_Latn` | ODC-By 1.0 plus Common Crawl Terms of Use [V, dataset card] | Written web comparison, spelling-variant table, analyser lexicon; **never ship its text**; a shipped derived table must be conveyed under ODC-By (`notes/sw.md` §4.7 pattern) |
| MADLAD-400 `zu` | ODC-By [V-doc `languages/zu.md`] | Lexicon attestation only |
| isiZulu Wikipedia | CC BY-SA [V-doc] | Not merged into any shipped table (would make it CC BY-SA) |
| Leipzig Corpora Collection (Zulu) | **Not cleared**: download page served an anti-bot challenge today [V] | None until a human reads the licence at the source |
| FrequencyWords | **Not checked**: `zu_50k.txt` returned HTTP 429 today [V]; OpenSubtitles has no en–zu pair [V-doc `languages/zu.md` §2.1], so a list, if it exists, would be tiny | None |
| wordfreq | No Zulu in the README language table [V] | None |

**Fallback if NCHLT is withdrawn or found unusable:** FLEURS + pool transcripts (both clear,
smaller), with FineWeb-2 counts under ODC-By attribution for written frequency.

### 4.3 Lemmatiser and segmenter

- **Segmenter:** Unicode letter tokenisation with internal hyphen and apostrophe allowed;
  numbers, URLs and e-mail removed; NFC. Okiri code, no third-party licence.
- **Primary lemmatiser: ZulMorph** (Pretorius and Bosch), PyPI `zulmorph` 1.0.5, which carries
  the Apache License 2.0 text and "Copyright 2025 Laurette Pretorius, Sonja Bosch", classifier
  "License :: OSI Approved :: Apache Software License", and requires `foma>=1.0.0` [V]. The
  brief's flag about an older SADiLaR record listing a Xerox non-commercial toolkit
  requirement [V-doc `languages/zu.md` §2.2] concerns the original build; the PyPI package is
  compiled with foma (Apache 2.0 as published today). The foma licence itself was not opened
  today (§5). Use: analyse each token to root + class; Okiri's rules then choose the lemma.
- **Lexicon support: NCHLT isiZulu Lemmatiser** (https://hdl.handle.net/20.500.12185/317),
  `lemmatiser.nchlt.zu.zip`, licence "Creative Commons Attribution 2.5 South Africa" in the
  record and its README [V]. The executable is a Windows binary and was **not run**; its data
  files (`LemmaList.txt` 11,430 lines of form→lemma, `nouns.txt` 25,631, `verbs.txt` 5,839) are
  usable as a lookup and test set. Measured today: the LemmaList covers 53.9% of NCHLT clean
  tokens and maps them to 2,098 lemmas [V computed]. Its lemmas over-reduce in places (a
  causative form mapped to its base root; a kufanele form mapped to -fana) [V computed,
  inspection], so it is a cross-check, not the rule set.
- **Gold test data:** NCHLT isiZulu POS and Lemma annotated corpus
  (https://hdl.handle.net/20.500.12185/712), 45,921 tokens, quality-controlled, licence
  "Creative Commons Attribution 4.0 International" [V]; Morphologically annotated corpus for
  isiZulu (https://hdl.handle.net/20.500.12185/678), 45,933 tokens, "CC BY 4.0" [V].
  Use: measure ZulMorph + Okiri rules before ranking.
- **Lemma rules:** as the map's "What counts as a lemma" *(judgement)* [V-doc map]: noun stem
  with class pair; verb root with transparent extensions stripped and lexicalised ones kept;
  adjective and relative stems; function words and concords pinned; loans tagged by origin;
  English spans counted separately.

### 4.4 Measured today on the NCHLT clean corpus [V computed]

File `zu/2.Corpora/CORP.NCHLT.zu.CLEAN.2.0.txt`, licence header and `<fn>` file markers
removed, lower-cased NFC tokens of letters with internal hyphens and apostrophes; script kept
in the session scratchpad.
- **1,471,565 tokens; 195,405 word-form types; 58.9% of types occur once.**
- **Word-form coverage:** top 100 forms 18.5%, 1,000 41.0%, 2,000 50.0%, 5,000 61.9%, 10,000
  70.7%, 20,000 78.8%; 90% of tokens needs 64,244 forms. (Swahili FineWeb-2 forms reach 65.0%
  at 1,000 [V-doc `notes/sw.md` §4.4]; French lemmas 88.5% [V-doc
  `vocabulary-frequency-plan.md` §3.7].) Conjunctive writing scatters forms even more than
  Swahili: **lemmatise before setting any band.**
- **Top forms** are function words and government nouns: noma, ukuthi, kanye, uma, futhi,
  kufanele, lapho, ukuze, kumele, ukuba, abantu, umuntu, lokhu, khona, kakhulu, kodwa,
  umsebenzi, isicelo, umthetho, isikhathi. The function words match the FLEURS top five
  [V-doc map]; kufanele, kumele, isicelo and umthetho show the government skew.
- **Hyphenated tokens:** 1.4%; **tokens with a capital after a lower-case prefix:** 3.87%.
- **Spelling variants:** namuhla 315 vs namhlanje 211 tokens (both standard-adjacent; the map
  folds them).
- **926 source documents** (largest single domains: medical schemes, justice, education).

### 4.5 Normalisation

- NFC; lower-case for counting; proper nouns and NE-list entries (`NELIST.NCHLT.zu.txt`)
  excluded from bands.
- Capitals inside words folded for counting (eThekwini counted under its stem with a
  proper-noun tag).
- Hyphenated loans split at the hyphen: prefix to the class, stem to the loan lemma (origin
  tag English/Afrikaans).
- Coalesced forms (na-, nga-, njenga-, possessives, kuna-) split by the analyser into
  morpheme + noun lemma.
- Known variant pairs merged under one headword with a variant tag (namuhla/namhlanje and the
  table to be learnt from FineWeb-2 and FLEURS).
- Click letters never folded; disjunctive spellings in older or chat text re-joined before
  counting.
- **Domain correction:** cap any single source document's contribution (e.g. at 0.5% of
  tokens) and down-weight government-only lemmas until the spoken sources are merged
  *(judgement)*.
- Each lemma carries: class pair (nouns), stem type (adjective or relative), origin tag,
  register flag (formal, urban, slang), and a "spoken attested" flag from pool transcripts.

### 4.6 Rank bands per level

Cumulative receptive targets from the map (planning numbers, map "Vocabulary targets per
level") mapped to lemma rank bands as in `vocabulary-frequency-plan.md` §3.7:

| Level | Cumulative lemmas | Rank band owned |
|---|---|---|
| A1 | ~1,000 | 1–1,000 |
| A2 | ~2,000 | 1,001–2,000 |
| B1 | ~3,000 | 2,001–3,000 |
| B2 | ~5,000 | 3,001–5,000 |
| C1 | ~7,000+ | 5,001–7,000 |
| C2 | ~10,000+ | 7,001–10,000 |

**Who owns each band (resolver addition, B5).** Themed vocabulary concepts own only part of
each band (size targets in §2, summed):

| Level | Band size | Themed concepts own (≈) | Residual (≈) | Residual is carried by |
|---|---|---|---|---|
| A1 | 1,000 | ~750 (`everyday-vocab` 300 + 14 themed ids ~450) | ~250 | `everyday-vocab` (extended to the whole residual) |
| A2 | 1,000 | ~310 | ~690 | feed pre-teaching + VocabularyModel |
| B1 | 1,000 | ~370 | ~630 | feed pre-teaching + VocabularyModel |
| B2 | 2,000 | ~490 | ~1,510 | feed pre-teaching + VocabularyModel |
| C1–C2 | 5,000 | ~600 + `rare-and-literary-lexicon` | rest | feed pre-teaching + VocabularyModel |

**Residual rule:** residual lemmas are not concepts. They are taught as feed pre-teaching from
clip band shares and tracked per lemma by `VocabularyModel` (FE-6; held per language in `State/AppStore.swift`,
proven words read through `Models/ComprehensionContract.swift` [V-doc code, grep]), with the same evidence kinds (tap + check =
rec; retype or Say-it = recall). They do not gate concept mastery or level-up; the level's
themed concepts do. Each themed concept's size target fits inside its band.

**Freeze criterion (resolver addition, B7):** no A1–A2 band is frozen on NCHLT alone. It needs
NCHLT + FLEURS + African Storybook (CC BY items) merged with the domain correction of §4.5, and
is re-ranked when the pool transcripts reach the 1.5–2M-word target.

Coverage at each band is unknown until ZulMorph lemmatisation is run; the LemmaList cross-check
already shows that ~2,100 lemmas account for over half of all tokens [V computed], so the
A1–A2 bands are plausible. Survival vocabulary (greetings, kin address, taxi and spaza words,
numbers) is taught at its concept's level whatever its rank; government-domain lemmas are
held back from A1–A2 unless the spoken sources confirm them.

### 4.7 The share-alike consequence

- **CC BY 2.5 ZA is not share-alike.** A derived rank table is a Derivative Work that Okiri
  may license on its own terms, with the full credit §4(b) of the legal code asks for (title,
  licensor URI, a credit identifying use in a Derivative Work, prominence equal to other data
  credits), in About → Credits and in the table file's header:
  "Lemma ranks derived from NCHLT Clean isiZulu Text Corpus v2.0, South African Department of
  Arts and Culture & Centre for Text Technology (CTexT, North-West University),
  https://hdl.handle.net/20.500.12185/321, licensed CC BY 2.5 ZA
  (https://creativecommons.org/licenses/by/2.5/za/)".
- **Shipping the table (case B of `vocabulary-frequency-plan.md` §1.2)** needs attribution
  only; no obligation to release it, though publishing it openly is harmless. The DRM clause
  in §4 applies to the Work (the corpus), which Okiri does not ship.
- **Server-only use** (Supabase `word_frequency`, clients get "teach next") needs only
  attribution as good practice.
- **Companions change this if merged:** FineWeb-2 counts merged into a shipped table make it
  an ODC-By derivative database (convey under ODC-By, `notes/sw.md` §4.7); Wikipedia counts
  would make it CC BY-SA. **Rule:** the shipped table is built from NCHLT + FLEURS + African
  Storybook CC BY 4.0 items (per-item credit list) + Okiri's own transcript counts only; FineWeb-2 and MADLAD stay server-side checks *(judgement)*.
- **Lemmatiser data:** NCHLT LemmaList (CC BY 2.5 ZA) and the gold corpora (CC BY 4.0) need
  attribution if any derived lookup ships; ZulMorph (Apache 2.0) needs its licence and NOTICE
  retained if bundled; server-side use needs neither in the app.

---

## §5 Open questions and owner decisions

1. **The eighteen 9 December additions** need reviewer confirmation, especially the A1 placement
   of `descriptive-copulative-zu`, the deficient-verb list in `auxiliary-deficient-verbs-zu`,
   and the A2 placement of `prohibitions-musa-zu` (the B2 `negative-moods-full` description
   still says "negative imperative"; it now covers the rest of the system).
2. **`docs/curriculum/README.md` index row for zu** still reads 52/39/37/29/23/17 = 197. After
   the resolver's re-level it should read **53 | 48 | 44 | 30 | 23 | 17 | 215**. Owner of the fix:
   the session that owns `docs/curriculum/README.md` (session 7 / index maintainer); this
   session may not edit it.
3. **Lawyer check:** CC BY 2.5 ZA on a corpus of mostly South African government documents and
   about 20% PulaImvula farming-magazine files: does any separate state-copyright or third-party
   condition apply to a derived lemma table? (Reading today: the corpus licence governs; risk for
   a table of counts is low.)
4. **foma licence:** ZulMorph depends on foma; its licence was not opened today. Check before
   bundling; server-side use is unaffected by copyleft in any case.
5. **Domain balance:** decide the weight of NCHLT (government) against pool transcripts and
   radio before freezing A1–B1 bands; the brief prefers speech.
6. **Leipzig and FrequencyWords** to be read at the source by a human (anti-bot page, rate
   limit).
7. **Tone on cards:** confirm a source for citation-form tone (Doke and Vilakazi is all rights
   reserved; consult, do not copy) or derive from reference audio.
8. **Recognition-only grammar exemption** (`izibongo-and-poetic-language`,
   `archaic-and-literary-forms-zu`) as in the map §5.1. `rare-and-literary-lexicon` joined the
   recognition-only list on 9 December (vocabulary; no exemption needed). The other concepts
   Reviewer B listed were given recall and productive evidence instead.
10. **ZulMorph wrapper** (owner: `docs/languages/zu.md` §2.2): until it segments captions, grammar
    concepts earn evidence on the lesson path only (§1, "Feed path").
11. **African Storybook isiZulu:** hand-check the 73 books with no licence string before any
    enters the count.
9. Carried from the map's judgement calls: day names, ideophone examples, negative forms
   marked (verify), English numbers tolerance, the hyphen rule text, hlonipha avoidance
   currency, `question-intonation` contour, heritage placement.

---

## §6 Sources

Opened today, 9 December 2026 [V]:
- SADiLaR search API: https://repo.sadilar.org/server/api/discover/search/objects?query=NCHLT%20isiZulu
- NCHLT isiZulu Text Corpora: https://hdl.handle.net/20.500.12185/321 (record page
  https://repo.sadilar.org/handle/20.500.12185/321; file via
  https://repo.sadilar.org/server/api/core/bitstreams/ef1ff6be-caad-4280-aa51-9bf30bccda91/content)
- NCHLT isiZulu Annotated Text Corpora: https://repo.sadilar.org/handle/20.500.12185/315
- NCHLT isiZulu Lemmatiser: https://repo.sadilar.org/handle/20.500.12185/317 (file via
  https://repo.sadilar.org/server/api/core/bitstreams/89faeeaa-3c44-47d9-b751-6d3d03136d0b/content)
- NCHLT isiZulu POS and Lemma annotated corpus: https://repo.sadilar.org/handle/20.500.12185/712
- Morphologically annotated corpus for isiZulu: https://repo.sadilar.org/handle/20.500.12185/678
- CC BY 2.5 South Africa legal code: https://creativecommons.org/licenses/by/2.5/za/legalcode
- ZulMorph on PyPI: https://pypi.org/pypi/zulmorph/json
- FineWeb-2 dataset card: https://huggingface.co/datasets/HuggingFaceFW/fineweb-2/raw/main/README.md
- FLEURS dataset card: https://huggingface.co/datasets/google/fleurs/raw/main/README.md
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md
- Leipzig: https://wortschatz.uni-leipzig.de/en/download/Zulu (anti-bot challenge)
- FrequencyWords: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/zu/zu_50k.txt (HTTP 429)

Okiri documents [V-doc]: `docs/curriculum/zu.md`, `docs/curriculum/can-do.md`,
`docs/curriculum/README.md`, `docs/curriculum/notes/README.md`, `docs/curriculum/notes/sw.md`
(format and §4 patterns), `docs/languages/zu.md` (§1, §2, §4, §7),
`docs/content-sources/by-language/african-creole.md` (§0, §11),
`docs/vocabulary-frequency-plan.md` (§1.2, §1.3, §3.7), `docs/omnilingual-vs-mms.md`.

Reference grammars and dictionaries (not read for this file, [I]; entries in the map's
Sources): Poulos and Msimang 1998; Doke, *Textbook of Zulu Grammar*; Wilkes and Nkosi,
*Complete Zulu*; Doke and Vilakazi 1948; CAPS isiZulu FAL and SAL; PanSALB spelling rules
(2023 notice); Callaway 1868 (public-domain tales).
