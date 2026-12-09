# Turkish (tr): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026; revised by the session 8
resolver the same day after two independent AI reviews (`docs/curriculum/reviews/tr.md`). Written to the standard in
`docs/curriculum/notes/README.md`. AI-drafted only: no native speaker, Turkish teacher or Turkish
linguist has reviewed it, and none is assumed or promised. Two independent AI reviewer passes
follow in `docs/curriculum/reviews/tr.md` (the resolver's file, not this one).

**Variety taught:** Standard Turkish (*Türkiye Türkçesi*), the educated spoken and written
language of Türkiye based on Istanbul speech, spelt to the Türk Dil Kurumu *Yazım Kılavuzu*;
the casual spoken forms every speaker uses (*bi*, the *-iyo* forms, *gelcem*) are taught from
A1 for listening and casual production, never required in writing [V-doc:
`docs/curriculum/tr.md`, "Variety, orthography and the frequency-first decision"]. Regional,
Cypriot, Balkan and diaspora Turkish are recognised as full varieties from B2 and C1.

**What was verified today (9 December 2026).**
- The map `docs/curriculum/tr.md` after this session's revision: **238 concepts**, 215 counted
  for level-up, `validate.py` OK [V computed: `python3 docs/curriculum/validate.py
  docs/curriculum/tr.md`].
- **FrequencyWords:** the repository `README.md` ("MIT License for code. CC-by-sa-4.0 for
  content.") and `LICENSE` (MIT, "Copyright (c) 2016 Hermit Dave"), and the file
  `content/2018/tr/tr_full.txt`, downloaded and counted [V; V computed; URLs in §6].
- **The CC BY-SA 4.0 legal code**, §3(b) ShareAlike, read at creativecommons.org [V].
- **UD Turkish-BOUN** `LICENSE.txt` (CC BY-SA 4.0) and **UD Turkish-IMST** `LICENSE.txt`
  (CC BY-NC-SA 3.0) [V]. The BOUN `.conllu` files could not be downloaded (GitHub answered 429
  Too Many Requests), so no lemma counts from BOUN are given.
- **Zemberek-NLP** `LICENSE` (Apache License 2.0, "Copyright 2018 Ahmet A. Akın, Mehmet D.
  Akın") and **TRmorph** `LICENSE` (MIT-style permission notice, "Copyright (c) 2011-2015 Çağrı
  Çöltekin") [V].
- **Not read:** the Leipzig Corpora Collection. Its pages returned an anti-bot ("Making sure
  you're not a bot!") page and the download directory returned 403 Forbidden, so Leipzig is not
  cleared here. UD Turkish-Kenet and -Penn licence files returned 429 to the author; the resolver
  re-fetched both later the same day (HTTP 200): "The treebank is licensed under the Creative
  Commons License Attribution-ShareAlike 4.0 International." [V; URLs in §6].

**Evidence tags.** [V] opened today at the URL in §6; [V computed] computed today from a named
file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **Every Turkish form in this file is a label**
(an ending, particle, function word, single citation form, or a lexicalised formula such as
*kolay gelsin*) and is [I] unless tagged. The author's map revision still carried some invented
clauses in older descriptions; the resolver replaced them with labels in both files
(`reviews/tr.md`, A3), so neither file now contains an example sentence (`can-do.md` §3).

---

## §1 Completeness check

Checklist from `notes/README.md` §5. "Added" marks a concept added to the map in this session
(revision note in the map header). "Re-described" marks a description widened in this session.

### Grammar (G)

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `personal-endings-copula`, `var-and-yok`, `having-benim-var`, `locative-da`, `copula-past-ydi`, `possibility-abilir-and-dir`, added: `olmak-as-be` | Zero copula in the present third person; the person endings are the copula; *olmak* supplies "be" in the future, infinitive, aorist, imperative and necessity and had no home before |
| G2 | Nominal marking | `no-gender-and-o`, `no-definite-article-bir`, `plural-lar-ler`, `locative-da`, `dative-a`, `ablative-dan`, `accusative-specific-object`, `genitive-possessive-construction`, `with-ile-la`, `possessive-suffixes`, `noun-compounds-si`, `pronoun-case-forms` | No gender, no definite article; six cases (nominative, accusative, dative, locative, ablative, genitive) plus the instrumental/comitative *-(y)la*; definiteness of objects marked by the accusative; no classifiers (but *tane*, see G14) |
| G3 | Pronouns, pro-drop | `personal-pronouns-and-drop`, `demonstratives-bu-su-o`, `pronoun-case-forms`, `possessive-suffixes`, `ki-adjective-suffix` (*benimki*), `reflexive-reciprocal`, `indefinite-pronouns`, `hic-and-negative-pronouns` | Pro-drop is the norm |
| G4 | Verb agreement, person marking | `personal-endings-copula`, `present-continuous-iyor`, `simple-past-di`, `conditional-sa`, `imperative-and-in`, `optative-alim` | Four person-ending sets (copula type, *-dı*/*-sa* type, imperative, optative) are taught with the tense that carries them; optional third-plural *-lar* in the notes of `personal-endings-copula` |
| G5 | Present | `present-continuous-iyor`, `aorist-ir-ar`, `formal-continuous-makta` | |
| G6 | Past | `simple-past-di`, `reported-past-mis`, `past-continuous-iyordu`, `copula-past-ydi` | |
| G7 | Future, intention | `future-acak`, `future-in-past-acakti`, `want-istemek-infinitive`, `optative-alim` | |
| G8 | Aspect | `present-continuous-iyor`, `aorist-ir-ar`, `past-continuous-iyordu`, `reported-past-mis` (resultative), `formal-continuous-makta`, `aspectual-and-modal-nuance`, added: `compound-verbs-iver-adur` | The helper-verb compounds (*-ıver*, *-adur*, *-akal*, *-ayaz*) were missing |
| G9 | Negation | `verb-negation-and-degil`, `var-and-yok`, `hic-and-negative-pronouns`, `ability-abil` (*-ama*), `aorist-ir-ar` (*-maz*) | Negative concord with *hiç*, *kimse*, *hiçbir* |
| G10 | Questions | `question-particle-mi`, `question-words`, `question-particle-with-tenses` (re-described: tag *değil mi?*; resolver: alternative questions with two *mi*, *yoksa*), `question-intonation`, added: `indirect-questions` | |
| G11 | Imperatives, requests, prohibitions, hortatives | `imperative-and-in` (resolver: negative *-ma/-me* for *sen* and *siz* at A1), `optative-alim`, `polite-requests` (resolver: apologies), added: `third-person-imperative-sin` | Third-person *-sın* (the source of *olsun*, *kolay gelsin*), the written *-(y)ınız* and the urging *-sana/-sene* were missing; prohibitions now sit in the A1 imperative |
| G12 | Modality | `want-istemek-infinitive`, `need-lazim-gerek`, `ability-abil`, `necessity-mali-lazim` (re-described: *-mak zorunda*), `possibility-abilir-and-dir`, `epistemic-modality`, `indirect-politeness` | Permission through *-abilir miyim?* and *-sa olur mu?* in `polite-requests` and `indirect-politeness` |
| G13 | Comparison | `comparative-superlative` (re-described: equality with *kadar* and *gibi*), `postpositions-case-governed` | |
| G14 | Quantity | `numbers-time`, `plural-lar-ler`, `indefinite-pronouns` (*bazı*, *birkaç*), added: `ordinals-distributives-tane` | Ordinals, distributives, *tane*, *yarım* and *yüzde* were missing |
| G15 | Space, motion, direction | `locative-da`, `dative-a`, `ablative-dan`, `spatial-nouns-ust-alt`, `case-governing-verbs`, `directions-vocab`, `demonstratives-bu-su-o` (*burada*, *buraya*, *buradan*) | Direction lives in the case endings |
| G16 | Time | `numbers-time`, `days-months-seasons`, `locative-da` (clock time), `postpositions-case-governed` (*-dan sonra*, *-dan önce*), `temporal-clauses`, added: `duration-dir-and-dan-beri` | Duration *-dır*, *-dan beri*, *önce* (ago) and frequency words were missing |
| G17 | Coordination | `coordinating-conjunctions`, `everyday-connectors`, `converbs-ip-arak`, added: `paired-conjunctions` | *hem … hem*, *ne … ne*, *ya … ya* were missing |
| G18 | Adverbial subordination | `purpose-mak-icin` (re-described: *-ması için*), `converbs-ip-arak`, `temporal-clauses` (resolver: *-(y)ana kadar*, *-(y)ıncaya kadar* for until), `reason-clauses`, `concessive-clauses`, `advanced-converbs` (resolver: *-acağına*, *-mak yerine* for instead of), `participle-case-chains`, `ki-conjunction-and-diye` (*öyle ki* for result) | |
| G19 | Relative clauses | `subject-relative-an`, `object-relative-dik`, `complex-participles`, `participle-case-chains` | No relative pronoun; prenominal participles |
| G20 | Complement clauses, reported speech, indirect questions | `nominal-complements-dik-ma`, `ki-conjunction-and-diye`, `reported-speech-in-news`, added: `indirect-questions` | Embedded questions (*-ıp -madığını*, a question word plus *-dığını*) had no home |
| G21 | Conditionals | `conditional-sa`, `unreal-conditional`, `epistemic-modality` (*-mış olsaydı*), `concessive-clauses` (*-sa da*) | |
| G22 | Voice, valency | `passive-il-in`, `causative`, `reflexive-reciprocal`, `stacked-voice`, `verb-derivation` | No applicative (N/A) |
| G23 | Mood, evidentiality | `optative-alim`, `third-person-imperative-sin`, `unreal-conditional` (*keşke*), `reported-past-mis`, `evidential-imis`, `reported-speech-in-news`, `possibility-abilir-and-dir` (*-dır*), `epistemic-modality` | Evidential *-mış* is grammatical in Turkish and taught at A2 and B1 |
| G24 | Non-finite forms | `want-istemek-infinitive` (*-mak*), `personal-verbal-noun-ma`, `noun-adjective-derivation` (re-described: *-(y)ış*), `subject-relative-an`, `object-relative-dik`, `converbs-ip-arak`, `advanced-converbs`, `compound-verbs-iver-adur` | No serial verbs (N/A); converbs do that work |
| G25 | Information structure | `sov-word-order`, `focus-stress`, `post-verbal-elements`, `marked-word-order`, `stylistic-word-order`, added: `focus-particles-bile-de-ise` | Preverbal focus; *ise* as contrastive topic; no clefts in the English sense (pseudo-clefts with *-an* plus *-dır* noted under `complex-participles`) |
| G26 | Word formation | `noun-compounds-si`, `productive-suffixes-ci-li-siz-lik`, `adverbs-and-ca`, `reduplication`, `verb-derivation`, `noun-adjective-derivation`, `word-building`, added: `diminutives-cik` | Diminutive and endearment *-cık*, *-cağız*, *-cığım* were missing |
| G27 | Discourse particles | `discourse-particles`, `spoken-fillers`, `focus-particles-bile-de-ise`, `fine-modification` | Sentence-final *ya*, *işte*, *be*, *ki* under `discourse-particles` (map description now names *be* and *ki* too) |
| G28 | Ellipsis, cohesion | `personal-pronouns-and-drop`, `post-verbal-elements`, `written-cohesion`, `complex-sentence-architecture`, added: `suspended-affixation` | Suspended affixation (one ending for several conjuncts) is a Turkish cohesion device |
| G29 | Honorifics, politeness morphology | `sen-vs-siz`, `imperative-and-in` (*-(y)ın*), `third-person-imperative-sin` (*-(y)ınız*), `polite-requests`, `hanim-bey-titles`, `fictive-kin-address`, `indirect-politeness` | Grammaticalised as second-person plural address and the plural imperative |
| G30 | Literary, archaic, formal-written | `archaic-and-ottoman-forms-recognition`, `legal-and-official-style`, `formal-continuous-makta`, `literary-and-journalistic-register`, `rare-and-literary-lexicon` | Recognition only for the Ottoman-era forms |

### Pronunciation (P)

| # | Area | Covered by |
|---|---|---|
| P1 | Inventory, hard contrasts | `eight-vowels`, `dotless-i`, `front-rounded-vowels`, `soft-g`, `c-c-s-letters`, `loanword-pronunciation`, added: `double-consonants` |
| P2 | Stress, length, tone | `word-stress-and-exceptions`, `stress-shifting-suffixes`, `focus-stress`, `circumflex-and-loan-vowel-length`, `soft-g` (lengthening), `double-consonants`; no tone (N/A) |
| P3 | Connected speech | `spoken-turkish-reductions`, `connected-speech-reductions` (re-described: names the assimilations) |
| P4 | Intonation | `question-intonation`, `focus-stress`, `intonation-patterns`, `expressive-intonation`, `prosody-for-precision` |
| P5 | Script–sound, reading aloud | `alphabet-and-spelling-aloud`, `c-c-s-letters`, `dotless-i`, `soft-g`, `reading-aloud-fluency` |
| P6 | Regional accents | `regional-pronunciation-recognition`, `dialect-pronunciation`, `regional-accents` |

### Vocabulary (V)

| # | Area | Covered by |
|---|---|---|
| V1 | Shared ids of `can-do.md` §2 | All 103 present [V computed: every shared id in `can-do.md` §2 found in the implementation list in this session] |
| V2 | Cumulative lemma targets | Map, "Vocabulary targets per level" (~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+); rank bands in §4 here |
| V3 | Word formation, collocation | `productive-suffixes-ci-li-siz-lik`, `light-verbs-etmek-olmak`, `verb-derivation`, `noun-adjective-derivation`, `word-building`, `verb-noun-collocations`, `diminutives-cik`, `loanword-doublets` |
| V4 | Culture-bound vocabulary | `family-vocab` (maternal and paternal kin terms), `fictive-kin-address`, `situational-formulas`, `food-drink-vocab`, added: `holidays-and-religious-expressions` |

### Register (R)

| # | Area | Covered by |
|---|---|---|
| R1 | Address, politeness | `sen-vs-siz`, `hanim-bey-titles`, `fictive-kin-address`, `greetings-politeness` (resolver: *pardon*, *affedersiniz*, *efendim*), `polite-requests` (resolver: *özür dilerim*, *kusura bakma/bakmayın* and replies), `formal-register`, `indirect-politeness` |
| R2 | Spoken vs written, online | `spoken-turkish-reductions`, `informal-messages`, `spoken-vs-written-turkish`, `everyday-colloquial-turkish`, `online-tone-and-register` |
| R3 | Varieties, code-switching | `regional-pronunciation-recognition`, `dialect-awareness`, `social-meaning-of-variation`, `loanword-doublets`, added: `code-switching-recognition` |
| R4 | Strong language, taboo | `strong-language-awareness` (C1, recognition only; re-described by the resolver to cover pejorative group labels and taboo reference). **Feed rule:** clips tagged strong are filtered until this concept is unlocked; A1–B1 feeds also filter clips tagged mild; from B2, clips tagged mild pass with a strength card. Whether an earlier recognition concept is wanted stays an owner question (§5) |

### Script and orthography (S)

| # | Area | Covered by |
|---|---|---|
| S1 | Orthography | `alphabet-and-spelling-aloud`, `dotless-i`, `apostrophe-proper-nouns` (resolver: digits, abbreviations, no apostrophe before derivational suffixes), `coordinating-conjunctions` (*de/da* apart), `question-particle-mi` (*mi* apart), `circumflex-and-loan-vowel-length`, `orthography-and-norm-points`; Latin script, no script track |
| S2 | Typing and input | added: `typing-turkish-letters`; ASCII chat in `informal-messages` |
| S3 | Reading aids and fading | N/A as a concept: the spelling is close to phonemic. The aids are UI, not concepts *(judgement)*: (1) **suffix-boundary display** in tap-to-learn (stem and endings coloured) shown on every word at A1, on new or long chains only at A2–B1, on tap only from B2; (2) a stress mark on the exceptions of `word-stress-and-exceptions` (place names, loans, unstressable endings), faded by B1 (§3) |

### Language-specific needs beyond the checklist

| Need | Concept ids |
|---|---|
| Vowel harmony (two-way and four-way) choosing every ending | `e-type-vowel-harmony`, `i-type-vowel-harmony` |
| Consonant changes at morpheme boundaries, and lexical stem changes (dropped vowels, doubled consonants, loans with front endings) | `suffix-consonant-alternation`, `buffer-consonants`, `consonant-softening`, `e-type-vowel-harmony`, `i-type-vowel-harmony` |
| Suffix chains in a fixed order, taught as chunks first | `present-continuous-iyor`, `question-particle-with-tenses`, `stacked-voice`, `suspended-affixation` |
| Specific-object marking (differential object marking) | `accusative-specific-object` |
| *have* without a verb | `var-and-yok`, `having-benim-var` |
| Evidential *-mış* | `reported-past-mis`, `evidential-imis`, `reported-speech-in-news`, `epistemic-modality` |
| Participle-based relatives and nominal clauses | `subject-relative-an`, `object-relative-dik`, `nominal-complements-dik-ma`, `participle-case-chains`, `indirect-questions` |
| Converbs in place of conjunctions | `converbs-ip-arak`, `temporal-clauses`, `advanced-converbs` |
| Helper-verb compounds | `compound-verbs-iver-adur` |
| Reduplication, *m*-doubling, intensive prefixes | `reduplication` |
| Words after the verb in speech | `post-verbal-elements` |
| Dotted and dotless *i* in casing, grading and typing | `dotless-i`, `typing-turkish-letters`, `alphabet-and-spelling-aloud` |
| Formulas of the moment and fictive kin address | `situational-formulas`, `fictive-kin-address`, `holidays-and-religious-expressions` |
| Arabic- and Persian-origin doublets and the language reform | `loanword-doublets`, `academic-lexicon`, `archaic-and-ottoman-forms-recognition`, `social-meaning-of-variation` |
| Nominal style of news and law | `nominal-style-news`, `formal-continuous-makta`, `legal-and-official-style` |

---

## §2 Grammar and usage notes, per concept

238 blocks, one per concept id, by level, then by category (grammar, vocabulary,
pronunciation, phrasing, register), in map order within each category. "Mastery" names the
evidence the mastery engine counts; recognition-only concepts say so. Native-language codes:
en, es, zh-Hans, hi, pt-BR, fr.

### Mastery profiles (added by the resolver, 9 Dec 2026)

Every block ends with "Evidence: profile X". The profile says what counts as mastery evidence on
each path. All profiles sit on the shared rule (`curriculum-map.md` §2 item 3 and the §8
checklist [V-doc]): recognition on one day, recall on a later day without repeating the same
item, and for grammar at least one productive use; only graded answers count. A threshold written
in a block is the lesson threshold for that concept and replaces the profile's default count, not
its item kinds or the two-day rule. The feed formats marked "new" (concept-tagged recall quick
checks, Say-it lines, Talk/Text scene targets) are decided but not built, so the feed cannot prove
any concept today [V-doc: `curriculum-map.md` §2 item 3]; the feed column says what content each
concept needs once they exist.

| Profile | Applies to | Lesson evidence | Feed evidence |
|---|---|---|---|
| **G** grammar | grammar concepts not flagged recognition only (98) | ≥ 10 graded items: choose-the-ending tiles and match (recognition, day 1); arrange or fill-in (recall, a later day); at least one typed fill-in or translation, or a correct use in a Talk/Text scene (productive use). Default threshold 80% | Micro lesson ≥ 3 items (recognition); ≥ 2 concept-tagged recall quick checks (new); ≥ 3 Say-it lines with accepted variants, the spoken forms (*-iyo*, *bi*, *gelcem* from A2) accepted alongside the full ones (new); ≥ 1 Talk/Text scene target with a correct-use check (new). Two independent productive routes (typed, Say-it, scene) |
| **V** vocabulary | vocabulary concepts (43) | ≥ 12 graded items across the concept's list: pick the meaning or picture (recognition); type the word with its object form where the stem changes (recall); two days. Each entry carries: dictionary form; the object form where it softens, drops a vowel or doubles (`consonant-softening`); stress mark if irregular; aorist vowel for verbs; loan or doublet tag; the case governed | Tap-to-learn quiz cards (recognition); type-the-word quick checks (recall, new). Lemmas of the level's band outside the topic concepts are proved per lemma through the vocabulary model (§4, "Concept sizes") |
| **P** pronunciation | pronunciation concepts (23); excluded from level-up (D8) | Which-did-you-hear minimal pairs and contour judgements (recognition); dictation or choose-the-spelling from audio (recall). Speaking is transcript-only feedback until a phoneme or prosody scorer exists (§3) | Hear-and-pick cards (recognition); ≥ 3 Say-it lines per concept that isolate the contrast (new; for example *ı/i* pairs, geminates, the syllable before *mi*), scored transcript-only |
| **F** phrasing and register, A1–B1 | phrasing and register concepts at A1–B1 (33) | Pick the frame for the situation or the reaction in a clip (recognition); complete or arrange the frame, or a typed reply in a chat scene (recall and use); register fit judged in scenes; two days | Pick-the-frame taps (recognition); a typed reply quick check (new); ≥ 3 Say-it lines of the frame (new); a scene target (new) |
| **O** open production, B2–C2 | phrasing and register concepts at B2–C2 not flagged recognition only (37) | Frames proved as in F. The open task named in the block is lesson-only and AI-graded on four criteria, 0–4 each: task achievement; coherence and connectors; range and accuracy of the concept's frames; register fit. Pass = ≥ 11 of 16 with no criterion below 2, on two tasks on different days | Recognition only (spot the frame, judge the register); the feed is not expected to prove open production at B2+ |
| **R** recognition only | `colloquial-grammar-recognition`, `archaic-and-ottoman-forms-recognition`, `strong-language-awareness`, `code-switching-recognition` (4) | ≥ 85% (or the block's threshold) over ≥ 10 recognition or comprehension items, two days; no recall, no production | Comprehension taps on tagged clips |

The engine applies **R** only to ids on the recognition-only list (`ConceptTaxonomy` flag via the
index in `docs/curriculum/README.md`, which today names only the two tr grammar ids); the index
owner must add `strong-language-awareness` and `code-switching-recognition` (§5).

### A1

#### `no-gender-and-o` · A1 · grammar
- **Form:** *o* (he, she, it), *onlar* (they); no gender endings anywhere.
- **Meaning and use:** one third-person pronoun; gender only from names, kin words or context.
- **Typical errors:** es, fr, pt-BR, hi: hunting for a feminine form or "correcting" *o* by context; en, zh-Hans: little trouble (spoken Mandarin *tā* is a bridge).
- **Teach and test:** one card at the start, then listening items where *o* is resolved from context. Mastery: no invented gender forms in 10 productions.
- **Evidence:** profile G.

#### `no-definite-article-bir` · A1 · grammar
- **Form:** *bir* (a, one); no "the"; definiteness of objects by the accusative (`accusative-specific-object`).
- **Meaning and use:** *bir* is often left out before a non-specific noun; placed before the noun, after an adjective (*güzel bir*).
- **Typical errors:** en, es, fr, pt-BR: *bir* on every noun, or a demonstrative used as "the"; hi: transfers English article habits.
- **Teach and test:** contrast card with and without *bir*; error-spotting of surplus *bir*. Mastery: adjective-*bir*-noun order right in 4 of 5 items.
- **Evidence:** profile G.

#### `personal-pronouns-and-drop` · A1 · grammar
- **Form:** *ben, sen, o, biz, siz, onlar*.
- **Meaning and use:** the ending marks person, so the pronoun is added only for contrast or emphasis; overuse sounds insistent.
- **Typical errors:** en, fr, zh-Hans: always state the pronoun; es, pt-BR: drop it naturally (positive transfer).
- **Teach and test:** hear person from the ending; produce without a pronoun. Mastery: pronoun omitted where neutral in 4 of 5 productions.
- **Evidence:** profile G.

#### `e-type-vowel-harmony` · A1 · grammar
- **Form:** two-way endings: *a* after back vowels (*a, ı, o, u*), *e* after front vowels (*e, i, ö, ü*): *-lar/-ler*, *-da/-de*, *-dan/-den*.
- **Meaning and use:** the last vowel of the stem chooses the vowel of the ending; loans may break it (the ending follows the last vowel as pronounced, a closed set of loans with a palatal *l, k* or *t* takes *e*: *saatler*, *roller*; carried on the word card).
- **Typical errors:** all six: choosing by the first vowel, or freezing one variant; zh-Hans: no model for vowel copying at all.
- **Teach and test:** tile items offering both variants on known chunks, then new stems. Mastery: 90% correct variant across 20 mixed items, harmony errors logged separately from case errors.
- **Evidence:** profile G.

#### `i-type-vowel-harmony` · A1 · grammar
- **Form:** four-way endings with *ı, i, u, ü*: after *a, ı* → *ı*; *e, i* → *i*; *o, u* → *u*; *ö, ü* → *ü* (*-ım/-im/-um/-üm*, *mı/mi/mu/mü*).
- **Meaning and use:** every possessive, accusative, *-dı* past and question particle uses it. A closed set of loans with a palatal *l, k* or *t* takes front endings (*saati*, *rolü*, *golü*), carried on the word card.
- **Typical errors:** all: defaulting to *i*; es, pt-BR, en: cannot hear *ı* and *ü* yet (`dotless-i`, `front-rounded-vowels`).
- **Teach and test:** after `e-type-vowel-harmony`; four-option tiles, then typed endings. Mastery: 85% correct over 20 items in two sessions.
- **Evidence:** profile G.

#### `suffix-consonant-alternation` · A1 · grammar
- **Form:** after a voiceless consonant (*f, s, t, k, ç, ş, h, p*), *d* → *t* and *c* → *ç* at the start of an ending (*-da/-ta*, *-dı/-tı*, *-cı/-çı*).
- **Meaning and use:** voicing assimilation written in the spelling; the mnemonic word schools use is a label.
- **Typical errors:** all: writing *d* after voiceless stems; fr, es: knowing the sound but not the spelling rule.
- **Teach and test:** tiles with *d/t* choices on known chunks (place names, *-dı* past). Mastery: 90% over 15 items, scored as spelling-morphology, not word choice.
- **Evidence:** profile G.

#### `buffer-consonants` · A1 · grammar
- **Form:** *y* between vowels (accusative, dative, *-(y)ım*), *s* in the third-person possessive after a vowel, *n* before a case ending after that possessive and in *onu, onun, bunu*.
- **Meaning and use:** Turkish avoids vowel clusters across a boundary.
- **Typical errors:** all: dropping the buffer (two vowels in a row), or using *y* where *n* is needed after the possessive.
- **Teach and test:** contrast cards of vowel-final and consonant-final stems; build-the-word tiles. Mastery: 85% over 15 items.
- **Evidence:** profile G.

#### `consonant-softening` · A1 · grammar
- **Form:** final *p, ç, t, k* → *b, c, d, ğ* before a vowel-initial ending; *nk* → *ng* (*renk*, *rengi*); most one-syllable words and many loans keep the hard consonant. Two further lexical stem changes: a closed list of two-syllable nouns drops its second vowel before a vowel-initial ending (*isim*, *ağız*, *burun*, *oğul*, *şehir*: *ismim*, *ağzım*, *burnum*), and some Arabic loans double the final consonant (*hak*, *his*, *af*: *hakkı*, *hissi*, *affı*).
- **Meaning and use:** lexical: whether a word softens, drops a vowel or doubles is stored with the word (vocabulary cards carry the object form).
- **Typical errors:** all: softening one-syllable words or failing to soften frequent polysyllables; keeping the vowel (*isimim*) or the single consonant (*haki*); writing *renki*; reading *ğ* as *g*.
- **Teach and test:** abstracted from word cards already known (`everyday-vocab` is now its prerequisite and stores both forms); recognition first (find the dictionary form), then production. Mastery: correct stem in 80% of at least 15 accusative and possessive items on known words, over two days.
- **Evidence:** profile G.

#### `personal-endings-copula` · A1 · grammar
- **Form:** *-(y)ım, -sın, —, -(y)ız, -sınız, -lar* on nouns, adjectives and place forms; the third person has no ending (*-dır* optional, `possibility-abilir-and-dir`); third-plural *-lar* often dropped for things.
- **Meaning and use:** the present "be"; also the person endings of *-iyor*, *-acak*, *-mış*, the aorist.
- **Typical errors:** en, es, fr, pt-BR: looking for a separate verb "be"; zh-Hans: omitting the ending (Mandarin drops the copula before adjectives).
- **Teach and test:** chunks first (identity, nationality, job), then the table. Mastery: correct ending in 9 of 10 self-description items.
- **Evidence:** profile G.

#### `plural-lar-ler` · A1 · grammar
- **Form:** *-lar/-ler*; no plural after numerals, *çok*, *birkaç*, *kaç*.
- **Meaning and use:** plural only where plurality is not already shown; *-lar* also marks respect or approximation later (recognition).
- **Typical errors:** en, es, fr, pt-BR, hi: plural after numbers; zh-Hans: omitting it where needed (positive after numbers).
- **Teach and test:** counted-noun items alternating with bare plurals. Mastery: no plural after numerals in 10 items.
- **Evidence:** profile G.

#### `var-and-yok` · A1 · grammar
- **Form:** *var* (there is, exists), *yok* (there is not); past *vardı/yoktu*; question with *mı*.
- **Meaning and use:** among the most frequent words in speech [V computed: *var* rank 13 and *yok* rank 24 in FrequencyWords `tr_full`]; existence, availability, "have" (`having-benim-var`).
- **Typical errors:** all: using *değil* for absence; en: wanting a verb "have".
- **Teach and test:** shop and room chunks; listening for *var/yok* answers. Mastery: correct *var/yok/değil* choice in 9 of 10 items.
- **Evidence:** profile G.

#### `possessive-suffixes` · A1 · grammar
- **Form:** *-(ı)m, -(ı)n, -(s)ı, -(ı)mız, -(ı)nız, -ları*, with harmony and buffer *s*.
- **Meaning and use:** possession on the possessed noun; the pronoun owner is optional.
- **Typical errors:** all: putting the owner word without the suffix; confusing third-person *-ı* (possessive) with accusative *-ı*.
- **Teach and test:** family and object chunks, then person drills; disambiguation items for *-ı*. Mastery: 85% correct over 20 mixed items.
- **Evidence:** profile G.

#### `genitive-possessive-construction` · A1 · grammar
- **Form:** owner *-(n)ın* + owned *-(s)ı*; *benim, senin, onun, bizim, sizin, onların*.
- **Meaning and use:** "X's Y"; both parts are marked (double marking).
- **Typical errors:** en, fr, es, pt-BR: marking only one side; hi: *kā/kī* transfer helps for order (positive) but not for double marking.
- **Teach and test:** names plus family words; then noun owners. Mastery: both markers present in 8 of 10.
- **Evidence:** profile G.

#### `noun-compounds-si` · A1 · grammar
- **Form:** noun + noun-*(s)ı*, no genitive on the first noun.
- **Meaning and use:** naming kinds (menus, signs, stops), not ownership; contrast with the genitive construction; stress falls on the first noun (`word-stress-and-exceptions`).
- **Typical errors:** all: adding a genitive (turns a kind into an owner) or dropping *-(s)ı*.
- **Teach and test:** menu and sign reading first; sort compound versus genitive. Mastery: 80% correct in a sorting set of 10.
- **Evidence:** profile G.

#### `having-benim-var` · A1 · grammar
- **Form:** (owner genitive) + possessed-possessive + *var/yok*.
- **Meaning and use:** "I have / I don't have"; the genitive pronoun is optional.
- **Typical errors:** en, es, fr, pt-BR: a verb for "have" from the dictionary used in place of *var*; hi: positive (similar possessive existential).
- **Teach and test:** chunk-first with family and objects. Mastery: 9 of 10 "have" items produced with *var/yok* and the right possessive.
- **Evidence:** profile G.

#### `present-continuous-iyor` · A1 · grammar
- **Form:** stem + *-(ı)yor* + person ending; stem-final *a/e* narrows to *ı/i/u/ü*; *-yor* itself never harmonises.
- **Meaning and use:** now, around now, and much of the general present in speech; the most frequent tense.
- **Typical errors:** all: harmonising *-yor*, or keeping the stem's *a/e*; en: using it only for "-ing" moments.
- **Teach and test:** chunks first (*geliyorum*), then segmentation; listening for the spoken *-iyo* (`spoken-turkish-reductions`). Mastery: 85% correct forms across six persons.
- **Evidence:** profile G.

#### `verb-negation-and-degil` · A1 · grammar
- **Form:** *-ma/-me* after the stem (before tense); *değil* + person ending after nouns and adjectives.
- **Meaning and use:** verbal versus nominal negation; *değil* never negates a verb form directly in this sense.
- **Typical errors:** all: *değil* after a verb; placing *-ma* after the tense.
- **Teach and test:** sorting items (verb or noun predicate), then production. Mastery: right negator in 9 of 10.
- **Evidence:** profile G.

#### `question-particle-mi` · A1 · grammar
- **Form:** *mı/mi/mu/mü*, written apart, after the questioned word; person ending attached to it with the copula and *-iyor*.
- **Meaning and use:** yes/no questions; position marks what is asked.
- **Typical errors:** all: writing it joined; wrong harmony; es, fr, pt-BR, en: relying on intonation alone.
- **Teach and test:** chunk questions, then moving *mi* to change focus. Mastery: correct form and spacing in 8 of 10 typed items.
- **Evidence:** profile G.

#### `question-words` · A1 · grammar
- **Form:** *ne, kim, nerede, nereye, nereden, ne zaman, nasıl, kaç, ne kadar, neden, niye, hangi*.
- **Meaning and use:** placed before the verb; never combined with *mi*; *nerede/nereye/nereden* carry the three cases.
- **Typical errors:** en, es, fr, pt-BR: fronting the question word; using *mi* plus a question word.
- **Teach and test:** listening for location versus direction; ordering tiles. Mastery: 8 of 10 correct in order and case.
- **Evidence:** profile G.

#### `sov-word-order` · A1 · grammar
- **Form:** subject, object, verb; modifiers before heads; the slot before the verb is the focus.
- **Meaning and use:** neutral order; the order shifts to put new information before the verb.
- **Typical errors:** en, es, fr, pt-BR, zh-Hans: SVO transfer; hi: positive (SOV).
- **Teach and test:** word-order tiles with a "what is new?" prompt. Mastery: verb-final in 9 of 10 neutral items.
- **Evidence:** profile G.

#### `locative-da` · A1 · grammar
- **Form:** *-da/-de/-ta/-te*; apostrophe after proper names.
- **Meaning and use:** in, at, on; clock time; with *var* for location of things.
- **Typical errors:** en, es, fr, pt-BR: separate prepositions; confusing locative *-da* with the conjunction *de* (written apart).
- **Teach and test:** "where is" chunks, then picture items. Mastery: correct variant in 9 of 10.
- **Evidence:** profile G.

#### `dative-a` · A1 · grammar
- **Form:** *-(y)a/-(y)e*; pronoun forms *bana, sana* at A2.
- **Meaning and use:** direction to, recipient, and verbs that govern it (A2).
- **Typical errors:** all: locative for direction; dropping the buffer *y*.
- **Teach and test:** location versus direction contrast cards. Mastery: 85% correct location/direction choice of at least 10 items over two days.
- **Evidence:** profile G.

#### `ablative-dan` · A1 · grammar
- **Form:** *-dan/-den/-tan/-ten*.
- **Meaning and use:** from, through, out of; later "than" and verbs that govern it.
- **Typical errors:** all: mixing with the locative in fast listening; hi: positive (*se*).
- **Teach and test:** origin chunks (where you are from), then movement items. Mastery: 85% across mixed case items.
- **Evidence:** profile G.

#### `accusative-specific-object` · A1 · grammar
- **Form:** *-(y)ı/-i/-u/-ü*, *-nı* after the third-person possessive.
- **Meaning and use:** marks a specific (known, named, pronoun, possessed) direct object; a bare object is non-specific and usually sits right before the verb.
- **Typical errors:** all six: never using it, or using it on every object; hi: *ko* is a partial bridge (positive but different scope).
- **Teach and test:** tiles that first ask "specific or not?"; pictures with one versus any. Mastery: correct choice in 80% of 20 contrast items, logged as its own concept.
- **Evidence:** profile G.

#### `with-ile-la` · A1 · grammar
- **Form:** *ile*, usually suffixed *-(y)la/-(y)le*.
- **Meaning and use:** with (company), by (means of transport and instrument), and "and" between nouns.
- **Typical errors:** all: harmony slips once attached; en: using it for "with" in describing features (that is *-lı*, A2).
- **Teach and test:** transport and company chunks. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `demonstratives-bu-su-o` · A1 · grammar
- **Form:** *bu, şu, o*; *burası, şurası, orası*; *burada, şurada, orada*; *n* in case forms (*bunu, şunu, onu*).
- **Meaning and use:** near, pointed-at, far; *şu* is "this one here I'm pointing at".
- **Typical errors:** all: two-way systems mapped onto three; dropping *n*.
- **Teach and test:** pointing tasks in shop scenes. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `apostrophe-proper-nouns` · A1 · grammar
- **Form:** apostrophe before inflectional endings on proper names, on numbers written in digits (*5'te*) and on abbreviations (*PTT'ye*); none before derivational suffixes on names (*-lı*, *-ca*, *-laş*: *İstanbullu*, *Türkçe*); abbreviation endings harmonise with the spoken letter names (*TDK'ye*); none on common nouns.
- **Meaning and use:** spelling rule, graded as a spelling note, not grammar.
- **Typical errors:** all: apostrophe on common nouns, or none on names; an apostrophe before *-lı* in origin words (`introducing-yourself`); harmonising an abbreviation's ending with its last written letter instead of the letter name.
- **Teach and test:** typing city and person names with endings, origin words with *-lı*, clock times in digits. Mastery: 9 of 10 in writing tasks over two days.
- **Evidence:** profile G.

#### `want-istemek-infinitive` · A1 · grammar
- **Form:** *istemek* + noun (accusative if specific) or + *-mak/-mek*.
- **Meaning and use:** want; the infinitive is the dictionary form.
- **Typical errors:** all: conjugating the second verb; en: adding a pronoun.
- **Teach and test:** ordering chunks, then plans. Mastery: 9 of 10.
- **Evidence:** profile G.

#### `simple-past-di` · A1 · grammar
- **Form:** *-dı* with four-way harmony and *t*, plus the short person endings *-m, -n, —, -k, -nız, -lar*.
- **Meaning and use:** witnessed, completed past; contrast with *-mış* at A2.
- **Typical errors:** all: using the long copula endings; *-dı/-tı* slips.
- **Teach and test:** "what did you do" chunks; then all persons. Mastery: 85% correct over 20 items.
- **Evidence:** profile G.

#### `imperative-and-in` · A1 · grammar
- **Form:** bare stem for *sen*; *-(y)ın* for *siz*; with *lütfen*; negative with *-ma/-me* for both (*gelme*, *gelmeyin*).
- **Meaning and use:** commands, instructions and "don't"; *-(y)ın* is the polite default with strangers; prohibitions on signs often use the impersonal passive (`passive-il-in`) or *-mayınız* (`third-person-imperative-sin`).
- **Typical errors:** all: bare stem to strangers (rude); placing the negative after the person ending; fr, es, pt-BR: positive with *tu/vous* mapping.
- **Teach and test:** listening to positive and negative instructions; production with the right address. Mastery: 8 of 10 with the right person and polarity, over two days.
- **Evidence:** profile G.

#### `coordinating-conjunctions` · A1 · grammar
- **Form:** *ve, ama, fakat, veya, ya da*; *de/da* (also) written apart.
- **Meaning and use:** joining words and clauses; *de/da* after the word it adds.
- **Typical errors:** all: writing *de* joined (a common native slip too); *ve* between clauses where Turkish prefers a converb (later).
- **Teach and test:** typed items flag joined *de*. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `need-lazim-gerek` · A1 · grammar
- **Form:** noun + *lazım* / *gerek*; *bana … lazım* recognised.
- **Meaning and use:** "I need X" in shops and services.
- **Typical errors:** en, es, fr, pt-BR: looking for a verb "need".
- **Teach and test:** shopping chunks; *bana … lazım* is a fixed chunk and the A2 pronoun forms (`pronoun-case-forms`) are not scored here. Mastery: 4 of 5 service tasks over two days.
- **Evidence:** profile G.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** ~400 core nouns, pronouns and function words for people, things and daily life; size target within the A1 ~1,000-lemma band.
- **Frequency band:** lemma ranks 1–1,000 (§4), after the hand-pinned list.
- **Each entry carries:** dictionary form, accusative and possessive forms where the stem softens or loses a vowel (*-ğ*, *-b*, *nk* → *ng*, dropped vowel, doubled consonant), front endings on palatal-final loans, stress mark if irregular, loan origin tag.
- **Teach and test:** picture recognition, typed recall with the object form. Mastery: 80% recall after spaced review of at least 12 items over two days.
- **Evidence:** profile V.

#### `numbers-time` · A1 · vocabulary
- **Scope:** 0–1,000,000, prices in lira and kuruş, clock times with *buçuk*, *çeyrek*, *geçiyor*, *var*, dates.
- **Size and band:** ~60 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Notes:** no *bir* before *yüz* and *bin*; time expressions take case endings (*-da*, *-a*); after digits the ending follows an apostrophe (*5'te*, `apostrophe-proper-nouns`).
- **Teach and test:** listening for prices and times; typed numbers. Mastery: 90% on listening items of at least 12 items over two days.
- **Evidence:** profile V.

#### `family-vocab` · A1 · vocabulary
- **Scope:** immediate family, elder siblings (*abla*, *ağabey*), maternal and paternal aunts and uncles (*teyze, hala, dayı, amca*), in-laws later.
- **Size and band:** ~35 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Each entry carries:** possessive forms; whether it is also used as fictive kin (A2).
- **Teach and test:** family-tree items with possessives. Mastery: 80% recall of at least 12 items over two days.
- **Evidence:** profile V.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** menu items, breakfast, tea and coffee, bakery and market words, as noun compounds.
- **Size and band:** ~80 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields; also loan tag (many Arabic, Persian, Greek and Italian loans), the compound form on menus (`noun-compounds-si`).
- **Notes:** compounds carry *-(s)ı*; tea culture vocabulary.
- **Teach and test:** menu reading; ordering items. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, appliances, with the locative.
- **Size and band:** ~50 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Teach and test:** picture scenes with location. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** basic colours; *siyah* and *kara*, *beyaz* and *ak* (fixed uses), *lacivert*, *mavi*.
- **Size and band:** ~15 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Notes:** colour words before the noun; intensive forms at B1 (`reduplication`).
- **Teach and test:** picture items. Mastery: 90% of at least 12 items over two days.
- **Evidence:** profile V.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts with possessive endings; *ağrımak* for pain.
- **Size and band:** ~35 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields; also the dropped-vowel forms (*ağzım*, *burnum*).
- **Teach and test:** pharmacy-scene listening. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** clothes, sizes, colours in shop scenes; the accusative for the item tried.
- **Size and band:** ~30 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Teach and test:** shop dialogues (listening), matching. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** weather nouns and the fixed verb pairs (rain falls, snow falls), *hava* plus adjective.
- **Size and band:** ~25 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Teach and test:** forecast listening. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** shops and services as on signs (*eczane, bakkal, durak*), with the locative and dative.
- **Size and band:** ~45 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields; also the compound form used on signs, place-name stress where irregular.
- **Teach and test:** sign reading, map tasks. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** *sağ, sol, düz, karşı*, turn and go verbs with the dative.
- **Size and band:** ~20 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Teach and test:** listening to directions on a map. Mastery: 4 of 5 routes followed.
- **Evidence:** profile V.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** job titles (*-cı* forms, loans), with person endings.
- **Size and band:** ~35 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Notes:** gender-neutral forms; *kadın* plus title only when gender matters.
- **Teach and test:** self-description items. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days, months, seasons; capitals only inside a full date (`orthography-and-norm-points`).
- **Size and band:** ~25 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Teach and test:** calendar items with the locative. Mastery: 90% of at least 12 items over two days.
- **Evidence:** profile V.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** ~80 frequent adjectives; before the noun; no agreement; also adverbs (`adverbs-and-ca`).
- **Size and band:** ~80 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Teach and test:** opposites, description items. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `common-verbs` · A1 · vocabulary
- **Scope:** ~100 most frequent verbs with *-mak/-mek* infinitive, aorist vowel tag (*-ar* or *-ır*, needed at A2), and the case they govern.
- **Size and band:** ~100 lemmas (lemma ranks 1–1,000, §4); entries carry the profile V fields.
- **Teach and test:** picture-action items in *-iyor*. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `eight-vowels` · A1 · pronunciation
- **Contrast:** *a e ı i o ö u ü* in a 2×2×2 grid (front/back, rounded/unrounded, high/low).
- **Scoring:** transcript-only today (did the ASR hear the intended word); phoneme scoring later.
- **Minimal-pair families:** *ı/i*, *u/ü*, *o/ö*, *ı/u* in one-syllable words (labels only in the card).
- **Teach and test:** vowel grid card shown with every harmony item; discrimination drills. Recognition evidence only (pronunciation is not counted for level-up, D8).
- **Evidence:** profile P.

#### `dotless-i` · A1 · pronunciation
- **Contrast:** *ı* (close back unrounded) versus *i*; capitals *I* and *İ*.
- **Scoring:** discrimination and transcript match; casing of *I/İ* checked in typing items.
- **Errors:** all six: *ı* heard as *i* or a schwa; en: as the vowel of "the"; es, pt-BR, fr: as *i*.
- **Teach and test:** minimal-pair listening; spelling items. Mastery evidence: 90% discrimination of at least 10 items over two days.
- **Evidence:** profile P.

#### `front-rounded-vowels` · A1 · pronunciation
- **Contrast:** *ö, ü* versus *o, u* and each other.
- **Errors:** en, es, pt-BR, hi, zh-Hans (zh has *ü* for one: partial positive); fr: positive.
- **Teach and test:** lip-rounding video card; discrimination drills. Feedback only beyond discrimination.
- **Evidence:** profile P.

#### `soft-g` · A1 · pronunciation
- **Contrast:** *ğ* is not a consonant to articulate: it lengthens a preceding back vowel, is a glide between front vowels, and never begins a word.
- **Errors:** all: saying a hard *g*; es: a Spanish fricative *g* (accepted at first, noted).
- **Teach and test:** reading-aloud items with *ğ*; ASR transcript must show the intended word. Feedback only.
- **Evidence:** profile P.

#### `c-c-s-letters` · A1 · pronunciation
- **Contrast:** *c* /dʒ/, *ç* /tʃ/, *ş* /ʃ/, *j* /ʒ/ (rare).
- **Errors:** en, fr, es, pt-BR: *c* read as /k/ or /s/; zh-Hans (pinyin *c* = /tsʰ/): strong negative transfer.
- **Teach and test:** reading-aloud of words with each letter; letter-sound matching. Mastery evidence: 90% letter-sound matching of at least 10 items over two days.
- **Evidence:** profile P.

#### `word-stress-and-exceptions` · A1 · pronunciation
- **Contrast:** default final stress moving with endings; exceptions: most place names (Sezer stress), many loans, some adverbs, noun compounds (stress on the first member, `noun-compounds-si`), before unstressable endings.
- **Scoring:** feedback only.
- **Teach and test:** stress mark on exceptions in early captions (fades by B1); listen-and-tap the stressed syllable.
- **Evidence:** profile P.

#### `spoken-turkish-reductions` · A1 · pronunciation
- **Contrast:** *bi* for *bir*; *-iyo, -iyom, -iyosun*; *napıyosun*. The contracted future (*gelcem*) is introduced with `future-acak` at A2, not here.
- **Use:** recognised from the start; produced in casual tasks; never required, never in formal writing.
- **Evidence:** subtitles use the full forms: *gidiyorum* rank 498 (497 after the *İ* fold) versus *gidiyom* rank 247,516 raw and 245,142 after the *İ* fold in FrequencyWords `tr_full` (ties ordered as in the file) [V computed, 9 Dec 2026], so ranks for these forms come from speech, not subtitles (§4).
- **Teach and test:** paired listening (full and reduced); informal production accepted. Recognition mastery: 80% match over at least 10 items on two days.
- **Evidence:** profile P.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** 29 letters, letter names (*a, be, ce, çe, …*), no *q, w, x* (said by their foreign names in email addresses).
- **Teach and test:** dictation of names and emails. Mastery evidence: 4 of 5 spellings correct.
- **Evidence:** profile P.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** yes/no question peak on the syllable before *mi*, then fall; question-word questions fall.
- **Scoring:** feedback only.
- **Teach and test:** shadowing with the pitch curve shown; contrast with an English final rise.
- **Evidence:** profile P.

#### `typing-turkish-letters` · A1 · pronunciation
- **Contrast:** typing *ç ğ ı İ ö ş ü*: iOS Turkish keyboard (separate *ı* key; long press elsewhere), Turkish Q and F layouts; the answer field carries a Turkish key row.
- **Use:** graded answers need the letters; chat without them is accepted in informal tasks with a note (`informal-messages`).
- **Pitfalls:** auto-capitalisation on a non-Turkish keyboard turns *i* into *I* (should be *İ*); the grader folds case with Turkish rules (§3).
- **Teach and test:** one setup card, then typed items. Mastery evidence: Turkish letters present in 9 of 10 formal typed answers.
- **Evidence:** profile P.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings, forms, class.
- **Frame by label:** name chunk, origin with *-lı/-li*, residence with *-da*, age with *yaşında*, job with person endings; questions in *sen* or *siz*.
- **Chunk note:** origin words in *-lı* (no apostrophe before *-lı*: `apostrophe-proper-nouns`) and *yaşında* are taught as fixed chunks; the A2 suffix (`productive-suffixes-ci-li-siz-lik`) is not scored here.
- **Register boundary:** *siz* with adults met for the first time.
- **Teach and test:** role-play with an AI partner; mastery when 4 of 5 exchanges complete without help.
- **Evidence:** profile F.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** small talk about food, hobbies.
- **Frame by label:** *sevmek* with the accusative (specific) or the infinitive; the aorist *severim* for general taste; *hoşuma gidiyor* with the dative-like structure.
- **Chunk note:** *severim* is taught as a fixed chunk; the aorist (`aorist-ir-ar`, A2) is not scored here.
- **Teach and test:** survey tasks; mastery: 4 of 5 with the right object marking, the chunk scored as a whole, over two days.
- **Evidence:** profile F.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** café, corner shop, market, taxi.
- **Frame by label:** *… var mı?*, item + *lütfen*, *ne kadar?*, the bill chunk.
- **Teach and test:** role-plays; listening for prices. Mastery: 4 of 5 transactions completed.
- **Evidence:** profile F.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** social posts, reactions, form fields.
- **Frame by label:** past *-dı* plus an adjective; form labels *ad, soyad, doğum tarihi*.
- **Teach and test:** short post-writing with a model; form filling. Mastery: 3 posts accepted by the grader.
- **Evidence:** profile F.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a time, price, place from a sign or a person.
- **Teach and test:** mediation items (read a sign, tell a friend). Mastery: 4 of 5 details right.
- **Evidence:** profile F.

#### `greetings-politeness` · A1 · register
- **Situation:** daily greetings and thanks, getting someone's attention, answering the phone or being called.
- **Frame by label:** *merhaba, selam, günaydın*; the *hoş geldiniz / hoş bulduk* pair; *teşekkürler, sağ ol, rica ederim*; *kolay gelsin* and *afiyet olsun* as chunks; *pardon* and *affedersiniz* (excuse me, to get attention or pass); *efendim* (answering the phone, answering when called, and *efendim?* for "sorry, I did not hear").
- **Register boundary:** *selam* and *sağ ol* informal; *teşekkür ederim* neutral-formal; *affedersiniz* more polite than *pardon*; *efendim?* is the polite "sorry?", a bare *ne?* is blunt [I].
- **Typical errors:** en, es, fr, pt-BR: using *özür dilerim* (an apology, `polite-requests`) to get attention; reading *efendim* only as "sir/madam".
- **Teach and test:** situation-to-formula matching on short clips (a phone call, a waiter, a crowded bus). Mastery: 8 of 10 over two days.
- **Evidence:** profile F.

#### `sen-vs-siz` · A1 · register
- **Situation:** every address.
- **Frame by label:** *sen* (friends, family, children, peers online); *siz* (strangers, older people, service, writing, plural).
- **Errors:** en, zh-Hans: no T/V habit; fr, es, pt-BR: positive.
- **Teach and test:** scenario cards; mastery: 9 of 10 choices.
- **Evidence:** profile F.

#### `hanim-bey-titles` · A1 · register
- **Situation:** addressing and referring to adults.
- **Frame by label:** given name + *Hanım* / *Bey*; *Sayın* + surname in writing (B1).
- **Errors:** en, fr, es: surname plus title.
- **Teach and test:** scenario items. Mastery: 4 of 5.
- **Evidence:** profile F.

### A2

#### `future-acak` · A2 · grammar
- **Form:** *-(y)acak/-(y)ecek* + person ending, *k* → *ğ* before a vowel; spoken contractions recognised and accepted informally.
- **Meaning and use:** plans and predictions; also firm intention; as a participle later (`object-relative-dik`).
- **Typical errors:** all: forgetting the softening in the first person; en: using *-iyor* for all futures (sometimes right: *-iyor* for scheduled near future).
- **Teach and test:** plan chunks, then person drills; listening for the contracted forms. Mastery: 85% correct over 15 items.
- **Evidence:** profile G.

#### `aorist-ir-ar` · A2 · grammar
- **Form:** *-r* after vowels; *-ar/-er* after most one-syllable stems; *-ır* (four-way) after longer stems and the thirteen one-syllable exceptions; negative *-maz/-mez*, first person *-mam/-mayız*.
- **Meaning and use:** habits, general truths, willingness, offers and polite requests in question form.
- **Typical errors:** all: wrong vowel for one-syllable stems (stored on the verb card); using *-iyor* in offers; en: reading it as a simple future.
- **Teach and test:** offers and habits as chunks; the exceptions as a card set. Mastery: 80% correct form choice over 20 verbs.
- **Evidence:** profile G.

#### `ability-abil` · A2 · grammar
- **Form:** *-(y)abil-* + tense; negative *-(y)ama-/-(y)eme-* (inability).
- **Meaning and use:** can, be able, permission questions with the aorist; the negative is not *-abil* + *-ma*.
- **Typical errors:** all: building the negative from *-abil*; harmony on *-abil* (it has fixed *i*).
- **Teach and test:** request and ability chunks, then contrast with inability. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `necessity-mali-lazim` · A2 · grammar
- **Form:** *-malı/-meli* + person; verbal noun *-ma* + possessive + *lazım/gerek*; *-mak zorunda* + person ending.
- **Meaning and use:** *-malı* is advice or moral must; *lazım/gerek* is everyday need and must; *zorunda* is external obligation ("have to").
- **Typical errors:** en, es, fr, pt-BR: one form for all; *zorunda* without person endings.
- **Teach and test:** three-way choice items with situation prompts. Mastery: 80% appropriate choice of at least 10 items over two days.
- **Evidence:** profile G.

#### `optative-alim` · A2 · grammar
- **Form:** *-(y)alım/-(y)elim* (let's); *-(y)ayım/-(y)eyim* + *mı* (shall I).
- **Meaning and use:** suggestions and offers; *-alım mı?* softens a suggestion.
- **Typical errors:** all: using the future for suggestions.
- **Teach and test:** planning dialogues. Mastery: 4 of 5.
- **Evidence:** profile G.

#### `past-continuous-iyordu` · A2 · grammar
- **Form:** *-iyor* + *-du* + short person endings.
- **Meaning and use:** background to a past event, and past habits ("used to").
- **Typical errors:** es, fr, pt-BR: map onto the imperfect well (positive); en: overusing *-dı* for background.
- **Teach and test:** story items with background and event. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `copula-past-ydi` · A2 · grammar
- **Form:** *-(y)dı* (*idi*) on nouns, adjectives, place forms; with *var/yok*.
- **Meaning and use:** "was" for states and places.
- **Typical errors:** all: inventing a verb; dropping *y* after vowels.
- **Teach and test:** "where were you" items. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `reported-past-mis` · A2 · grammar
- **Form:** *-mış* (four-way) + person endings.
- **Meaning and use:** past not witnessed, inferred from results, or just realised; the default for news heard second-hand and for stories.
- **Typical errors:** all: using it as a plain past; en, es, fr, pt-BR: no grammatical evidential to map onto; hi, zh-Hans: same.
- **Teach and test:** paired scenes (saw it versus found out); recognition first, then simple production. Mastery: 75% correct choice over 12 scenes.
- **Evidence:** profile G.

#### `spatial-nouns-ust-alt` · A2 · grammar
- **Form:** owner-genitive + *üst, alt, ön, arka, yan, iç, ara, karşı* + possessive + case.
- **Meaning and use:** on, under, in front, behind, beside, inside, between, opposite; location versus direction by the case.
- **Typical errors:** all: dropping a link in the chain; en: using these as prepositions before the noun.
- **Teach and test:** picture scenes. Mastery: 8 of 10 full chains.
- **Evidence:** profile G.

#### `postpositions-case-governed` · A2 · grammar
- **Form:** bare or genitive (pronouns) + *için, gibi, kadar, ile*; dative + *göre, kadar, doğru*; ablative + *sonra, önce, beri, başka*.
- **Meaning and use:** postpositions follow the noun and choose its case.
- **Typical errors:** all: preposition order; wrong case with *göre/sonra*.
- **Teach and test:** case-plus-postposition tiles. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `comparative-superlative` · A2 · grammar
- **Form:** ablative + (*daha*) + adjective; *en* + adjective; *kadar* (as … as) and *gibi* (like).
- **Meaning and use:** comparison; *daha* is optional when the ablative is present.
- **Typical errors:** en, es, fr, pt-BR: "than" as a separate word; the standard of comparison left without *-dan* when it is stated; *daha* alone is fine when the standard is implicit.
- **Teach and test:** comparing pictures. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `pronoun-case-forms` · A2 · grammar
- **Form:** *beni, bana, bende, benden, benim*; irregular dative *bana, sana*; *onu, ona* with *n*.
- **Meaning and use:** pronoun objects and complements; frequent in speech (*bana* rank 22 [V computed]).
- **Typical errors:** all: regular forms for *bana/sana*.
- **Teach and test:** case drills in chunks. Mastery: 9 of 10.
- **Evidence:** profile G.

#### `case-governing-verbs` · A2 · grammar
- **Form:** verbs with dative (*binmek, inanmak, başlamak, yardım etmek*) and ablative (*korkmak, hoşlanmak, nefret etmek*); stored on the verb card.
- **Meaning and use:** case is lexical for these verbs.
- **Typical errors:** all: accusative by English logic.
- **Teach and test:** verb cards with their case; production items. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `personal-verbal-noun-ma` · A2 · grammar
- **Form:** *-ma/-me* + possessive (+ case).
- **Meaning and use:** "my going", the base of necessity, wishes (`nominal-complements-dik-ma`) and purpose with a new subject.
- **Typical errors:** all: confusing with the negative *-ma* (stress differs: `stress-shifting-suffixes`).
- **Teach and test:** necessity chunks, then segmentation. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `purpose-mak-icin` · A2 · grammar
- **Form:** *-mak için*; *-ma* + possessive + *için* for another subject; dative infinitive *-maya* after verbs like *başlamak*.
- **Meaning and use:** "in order to"; same versus different subject.
- **Typical errors:** all: *-mak için* with a different subject.
- **Teach and test:** reasons for actions. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `hic-and-negative-pronouns` · A2 · grammar
- **Form:** *hiç, kimse, hiçbir şey, hiçbir yer, hiçbir zaman* + negative verb; *hiç* in questions = ever.
- **Meaning and use:** negative concord is obligatory.
- **Typical errors:** en: a positive verb with *kimse*; es, fr, pt-BR: positive (concord).
- **Teach and test:** question-answer pairs. Mastery: 9 of 10.
- **Evidence:** profile G.

#### `adverbs-and-ca` · A2 · grammar
- **Form:** *-ca/-ce/-ça/-çe*; adjectives as adverbs unchanged; language names in *-ca*; *olarak* (as, in the capacity of; and in adverbs such as *genel olarak*).
- **Meaning and use:** manner; "in Turkish"; *-ca* is unstressed.
- **Typical errors:** all: adding *-ca* to every adverb.
- **Teach and test:** language and manner items. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `productive-suffixes-ci-li-siz-lik` · A2 · grammar
- **Form:** *-cı* (agent), *-lı* (with, from a place), *-sız* (without), *-lık* (thing for, abstract).
- **Meaning and use:** the first word-building learners can use; transparent derivations count with their root (§4).
- **Typical errors:** all: wrong harmony and *c/ç*; zh-Hans, en: compounds instead.
- **Teach and test:** build-a-word tiles; guess-the-meaning items. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `question-particle-with-tenses` · A2 · grammar
- **Form:** *mi* + person in *-iyor*, *-acak*, aorist; after the person ending in *-dı*; tag *değil mi?*; alternative questions with two *mi* particles (X *mi*, Y *mi*) and *yoksa* (or, in questions).
- **Meaning and use:** yes/no questions in every tense; the tag checks agreement.
- **Typical errors:** all: person ending on the verb in *-iyor* questions; *mi* placement in the *-dı* past; en, es, fr, pt-BR: *veya* or *ya da* for "or" in a question where *yoksa* is natural.
- **Teach and test:** tense-by-tense tiles, then free questions. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `light-verbs-etmek-olmak` · A2 · grammar
- **Form:** noun + *etmek, olmak, yapmak, vermek, almak*; the noun's case requirement stays (*-a yardım etmek*).
- **Meaning and use:** a large share of verbs; *etmek* active, *olmak* change of state, *edilmek* passive.
- **Typical errors:** all: wrong light verb; spelling the joined forms (*affetmek*) apart.
- **Teach and test:** cards store noun + light verb + case. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `olmak-as-be` · A2 · grammar
- **Form:** *olmak* in the future, infinitive, aorist, imperative, necessity and after modals; *olacak*, *olmuş* for *var/yok*.
- **Meaning and use:** "be" wherever the person endings cannot go, and "become".
- **Typical errors:** all: attaching *-acak* to a noun directly; en: confusing "be" and "become".
- **Teach and test:** future-plan items about jobs and places. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `third-person-imperative-sin` · A2 · grammar
- **Form:** *-sın/-sınlar*; formal written *-(y)ınız* (*-mayınız* for prohibitions); the urging *-sana/-sene* of casual speech.
- **Meaning and use:** let him, may it be; the formulas of the moment are built on it; *-(y)ınız* in signs and written instructions; *-sana/-sene* urges a friend (recognised at A2, produced in casual tasks from B1).
- **Typical errors:** all: reading *-sın* as "you"; bare stem in formal writing; *-sana* used with strangers (too familiar).
- **Teach and test:** recognising formulas and signs; producing *-sın* in wishes and *-(y)ınız* in a written notice. Mastery: 8 of 10 over two days.
- **Evidence:** profile G.

#### `duration-dir-and-dan-beri` · A2 · grammar
- **Form:** time span + *-dır/-dir/-tır*; *-dan beri*; *önce*, *sonra* after a time span; frequency words.
- **Meaning and use:** duration continuing to now uses the present (*-iyor*), unlike English perfect.
- **Typical errors:** en, fr, es, pt-BR: past tense with duration; confusing durational *-dır* with probability *-dır*.
- **Teach and test:** "how long" questions about self. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `ordinals-distributives-tane` · A2 · grammar
- **Form:** *-(ı)ncı* ordinals; *-(ş)ar* distributives; *tane*; *yarım/buçuk*; *yüzde*.
- **Meaning and use:** floors, dates, rankings; "one each"; counting objects in shops with *tane*.
- **Typical errors:** all: *yarım* versus *buçuk* (alone versus after a number); zh-Hans: overusing *tane* as a classifier everywhere.
- **Teach and test:** shop and building items. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** shops, market units (kilo, *tane*), prices, discounts, card payment, receipts.
- **Size and band:** ~80 lemmas (lemma ranks 1,001–2,000, §4); entries carry the profile V fields.
- **Teach and test:** listening to prices, shop role-plays. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** tickets, the city card, bus, *dolmuş*, ferry, coach, delays and announcements, with *binmek/inmek* and the dative/ablative.
- **Size and band:** ~90 lemmas (lemma ranks 1,001–2,000, §4); entries carry the profile V fields; also place names with their stress mark (Sezer stress), the case governed (*binmek* + dative, *inmek* + ablative).
- **Teach and test:** announcement listening. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `health-vocab` · A2 · vocabulary
- **Scope:** symptoms, doctor, pharmacy, *geçmiş olsun*.
- **Size and band:** ~70 lemmas (lemma ranks 1,001–2,000, §4); entries carry the profile V fields; also the case each verb governs.
- **Teach and test:** pharmacy dialogues. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** routine verbs in the aorist; time words.
- **Size and band:** ~60 lemmas (lemma ranks 1,001–2,000, §4); entries carry the profile V fields.
- **Teach and test:** describe a day. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** hobbies, football and clubs, tea gardens, going out.
- **Size and band:** ~80 lemmas (lemma ranks 1,001–2,000, §4); entries carry the profile V fields; also loan tag for English sports loans.
- **Teach and test:** likes and plans. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character, many in *-lı/-sız*.
- **Size and band:** ~70 lemmas (lemma ranks 1,001–2,000, §4); entries carry the profile V fields.
- **Teach and test:** describe pictures. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** emotion words and the case each takes; frequent chunks for boredom and annoyance.
- **Size and band:** ~50 lemmas (lemma ranks 1,001–2,000, §4); entries carry the profile V fields; also the case each word governs (*-dan korkmak*, *-a kızmak*).
- **Teach and test:** situation-to-feeling items. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** landscape, sea, plants, animals, as noun compounds.
- **Size and band:** ~80 lemmas (lemma ranks 1,001–2,000, §4); entries carry the profile V fields.
- **Teach and test:** picture recall. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `holidays-and-religious-expressions` · A2 · vocabulary
- **Scope:** *bayram*, *Ramazan*, *kandil*, national days by date, the greeting for each, and religious-origin formulas (*inşallah*, *maşallah*, condolence formula).
- **Size and band:** ~40 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields; also the reply formula, and a "used by religious and secular speakers" note.
- **Notes:** used across religious and secular speakers as social formulas; taught as usage, never as belief; *inşallah* ranks about 6,100 after Turkish-aware folding in subtitles [V computed], higher in speech [I].
- **Teach and test:** situation-to-formula matching; calendar items. Mastery: 4 of 5 situations.
- **Evidence:** profile V.

#### `circumflex-and-loan-vowel-length` · A2 · pronunciation
- **Contrast:** *â, î, û* for long vowels or palatal *k, g, l* in some loans (*kâr/kar*, *hâlâ/hala*); unmarked long vowels in Arabic and Persian loans.
- **Scoring:** missing circumflex accepted in typing; length feedback only.
- **Teach and test:** pairs in reading; dictation with tolerance.
- **Evidence:** profile P.

#### `stress-shifting-suffixes` · A2 · pronunciation
- **Contrast:** unstressable endings (*-ma* negative, *mi*, copula endings, *-ken*, *-ca*, *-la*, *-dır*) put stress before them.
- **Scoring:** feedback only.
- **Teach and test:** contrast of negative *-ma* and verbal noun *-ma* by stress; listening.
- **Evidence:** profile P.

#### `focus-stress` · A2 · pronunciation
- **Contrast:** sentence stress on the preverbal focus; the verb after it is low.
- **Teach and test:** shadowing with focus marked; question-answer pairs. Feedback only.
- **Evidence:** profile P.

#### `double-consonants` · A2 · pronunciation
- **Contrast:** geminate versus single consonants, held for about twice as long [I].
- **Errors:** en, fr, es, pt-BR, zh-Hans: simplify geminates; hi: positive (geminates exist).
- **Scoring:** transcript-only; length feedback later.
- **Teach and test:** reading aloud of frequent words with double letters; spelling dictation.
- **Evidence:** profile P.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** short narratives and messages.
- **Frame by label:** *ve, ama, sonra, çünkü, yani, o yüzden*, *-dan sonra*.
- **Teach and test:** join-the-sentences items with given chunks. Mastery: 4 of 5 joined texts.
- **Evidence:** profile F.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining, fixing a time.
- **Frame by label:** *-alım mı?*, aorist questions, *-acak* for plans; declining with a reason and a wish.
- **Register boundary:** declining softened, never a bare no.
- **Teach and test:** message exchanges. Mastery: 3 complete arrangements.
- **Evidence:** profile F.

#### `online-transactions` · A2 · phrasing
- **Situation:** booking, ordering, registering online.
- **Frame by label:** form fields, confirmation messages with *-(y)ınız* and the passive.
- **Teach and test:** simulated forms. Mastery: 3 completed.
- **Evidence:** profile F.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on a notice or message.
- **Frame by label:** *-mış* for reported content; *diyor* chunks.
- **Teach and test:** read-then-tell items. Mastery: 4 of 5 main points.
- **Evidence:** profile F.

#### `group-task-language` · A2 · phrasing
- **Situation:** simple shared tasks.
- **Frame by label:** asking opinions (*sen ne dersin?*), *-alım*, agreeing.
- **Teach and test:** AI-partner task. Mastery: task completed in 2 sessions.
- **Evidence:** profile F.

#### `telling-what-you-did` · A2 · phrasing
- **Situation:** weekend, trip, work.
- **Frame by label:** *-dı* chain with time words and connectors.
- **Teach and test:** short spoken and written accounts. Mastery: 3 accepted accounts.
- **Evidence:** profile F.

#### `situational-formulas` · A2 · phrasing
- **Situation:** someone working, ill, eating, cooking for you, starting something, bereaved.
- **Frame by label:** *kolay gelsin, geçmiş olsun, afiyet olsun, elinize sağlık, hayırlı olsun, başınız sağ olsun* and their replies.
- **Register boundary:** formulas are expected; missing them reads as cold [I].
- **Teach and test:** picture-situation matching, then production. Mastery: 5 of 6 situations.
- **Evidence:** profile F.

#### `polite-requests` · A2 · register
- **Situation:** service and strangers: asking, and apologising when something goes wrong.
- **Frame by label:** *-abilir misiniz?*, aorist questions, *rica etsem*, *lütfen*; apologies: *özür dilerim*, and *kusura bakma* (sen) / *kusura bakmayın* (siz) for small faults and interruptions; replies: *önemli değil*, *sorun değil*, and *estağfurullah* for recognition (a modest reply to thanks, praise or an apology) [I].
- **Register boundary:** bare imperative only with friends; *kusura bakmayın* and *özür dilerim* with strangers; the sen/siz split as in `sen-vs-siz`.
- **Typical errors:** en: one "sorry" for every case (attention, apology, sympathy); es, pt-BR, fr: *pardon* for a real apology.
- **Teach and test:** request and apology scenarios rated for politeness; pick-the-reply items. Mastery: 4 of 5 request scenarios and 4 of 5 apology scenarios, over two days.
- **Evidence:** profile F.

#### `informal-messages` · A2 · register
- **Situation:** chat with friends.
- **Frame by label:** spoken forms in writing, abbreviations (*slm, tmm, nbr*), ASCII typing.
- **Evidence:** *slm* and *tmm* rank about 116,000 and 135,000 in subtitles [V computed]: chat forms are rare there, so their weight comes from pool captions and comments (§4).
- **Register boundary:** accepted in informal tasks with a note; flagged in formal ones.
- **Teach and test:** chat exchanges. Mastery: 3 accepted exchanges.
- **Evidence:** profile F.

#### `fictive-kin-address` · A2 · register
- **Situation:** shops, taxis, neighbours, teachers, colleagues.
- **Frame by label:** *abi, abla, amca, teyze, kardeşim, hocam*.
- **Register boundary:** age and familiarity decide; *hocam* is widely used beyond teachers [I]; avoid with officials in formal settings.
- **Teach and test:** scenario choice items. Mastery: 4 of 5.
- **Evidence:** profile F.

### B1

#### `conditional-sa` · B1 · grammar
- **Form:** *-sa/-se* + short person endings on a verb (usually after the aorist or another tense); *ise* / *-(y)sa* after nouns and place forms.
- **Meaning and use:** real conditions; *-sa* on a bare stem also gives wishes and suggestions.
- **Typical errors:** all: putting "if" as a separate word only (*eğer* is optional and still needs *-sa*); wrong person set.
- **Teach and test:** if-then chunks, then segmentation. Mastery: 80% correct over 15 items.
- **Evidence:** profile G.

#### `unreal-conditional` · B1 · grammar
- **Form:** *-sa* + *-dı* (*-saydı*) in the if-part; aorist + *-dı* (*-ırdı*) in the main part; *keşke* + *-sa*.
- **Meaning and use:** hypothetical and counterfactual; regrets and wishes.
- **Typical errors:** en, es, fr, pt-BR: mapping tense by tense from their own system.
- **Teach and test:** "what would you do" prompts. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `subject-relative-an` · B1 · grammar
- **Form:** verb + *-(y)an/-(y)en* before the noun; negative *-mayan*.
- **Meaning and use:** relative clause where the head is the subject; also "the one who".
- **Typical errors:** en, es, fr, pt-BR: postnominal order and a relative word; zh-Hans: positive (prenominal *de*).
- **Teach and test:** build-the-phrase tiles from two facts. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `object-relative-dik` · B1 · grammar
- **Form:** *-dık* + possessive (subject's person) before the head; *-acak* + possessive for the future; *k* → *ğ*.
- **Meaning and use:** relatives on objects, places, times; the subject goes into the genitive.
- **Typical errors:** all: using *-an* where *-dık* is needed; missing the genitive on the subject.
- **Teach and test:** contrast sets *-an* versus *-dık*; tiles. Mastery: 75% over 20 items.
- **Evidence:** profile G.

#### `nominal-complements-dik-ma` · B1 · grammar
- **Form:** *-dık* + possessive + case (facts); *-ma* + possessive + case (wishes, requests, evaluations).
- **Meaning and use:** that-clauses as nouns before the main verb.
- **Typical errors:** all: wrong nominaliser for the verb class; dropping the possessive.
- **Teach and test:** verb cards tagged fact or wish; transformation items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `converbs-ip-arak` · B1 · grammar
- **Form:** *-(y)ıp* (and then; shares tense), *-(y)arak* (by, while), *-madan* (without).
- **Meaning and use:** chaining actions without *ve*.
- **Typical errors:** all: putting tense on both verbs; *-ıp* with negation scope confusion.
- **Teach and test:** sequence pictures. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `temporal-clauses` · B1 · grammar
- **Form:** *-(y)ken*, *-(y)ınca*, *-dıktan sonra*, *-madan önce*, *-dığında*, *-(y)ana kadar* and *-(y)ıncaya kadar* (until).
- **Meaning and use:** when, while, after, before, until; *-(y)ıncaya kadar* is the more formal "until".
- **Typical errors:** all: conjunction search; *-ken* harmony (none: invariant).
- **Teach and test:** timeline items. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `reason-clauses` · B1 · grammar
- **Form:** *-dığı için*, *çünkü*, *-dan dolayı*, *diye*.
- **Meaning and use:** *çünkü* in speech after the main clause; nominal forms before it.
- **Typical errors:** all: only *çünkü*.
- **Teach and test:** cause-effect items. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `passive-il-in` · B1 · grammar
- **Form:** *-ıl* after consonants, *-n* after vowels, *-ın* after *l*; impersonal passive of intransitives.
- **Meaning and use:** signs, rules, news; the agent is rarely stated.
- **Typical errors:** all: wrong allomorph; adding an agent phrase where none is used.
- **Teach and test:** sign reading, transformation items. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `causative` · B1 · grammar
- **Form:** *-dır/-tır*, *-t*, *-ır*, *-ar* (lexically chosen).
- **Meaning and use:** make or have someone do; many transitives are causatives of intransitives.
- **Typical errors:** all: wrong allomorph; case of the causee (dative or accusative).
- **Teach and test:** service scenes (have something done). Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `reflexive-reciprocal` · B1 · grammar
- **Form:** *kendi*, *kendim*, *kendini*; *birbiri*; verbs in *-ın* (reflexive) and *-ış* (reciprocal).
- **Meaning and use:** self-directed and mutual actions.
- **Typical errors:** es, fr, pt-BR: reflexive pronouns where Turkish uses *-ın* verbs.
- **Teach and test:** picture items. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `evidential-imis` · B1 · grammar
- **Form:** *-(y)mış* (*imiş*) after nouns and tense forms (*-iyormuş*, *-acakmış*).
- **Meaning and use:** hearsay, inference, surprise; also storytelling and polite distance.
- **Typical errors:** all: using *-dı* when reporting what one was told.
- **Teach and test:** told versus saw items; listening for surprise. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `ki-adjective-suffix` · B1 · grammar
- **Form:** locative + *-ki*; time words + *-ki*; genitive + *-ki* (*benimki*); does not harmonise except in a few words.
- **Meaning and use:** "the one in/at", "today's", "mine".
- **Typical errors:** all: harmonising *-ki*; confusing with the conjunction *ki* (written apart).
- **Teach and test:** spelling and meaning items. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `ki-conjunction-and-diye` · B1 · grammar
- **Form:** *ki* (that, so that) written apart; *diye* after a quote or intention.
- **Meaning and use:** speech reporting in conversation: direct quote + *dedi*, or *dedi ki* + quote; *diye* also for purpose.
- **Typical errors:** all: indirect speech by back-shifting tense (Turkish does not).
- **Teach and test:** report-what-they-said items. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `future-in-past-acakti` · B1 · grammar
- **Form:** *-acak* + *-tı*.
- **Meaning and use:** plans that did not happen; was about to.
- **Typical errors:** en: overusing it for conditionals.
- **Teach and test:** changed-plan stories. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `possibility-abilir-and-dir` · B1 · grammar
- **Form:** *-abilir* (may); *-dır* on forms (probably; formal fact).
- **Meaning and use:** *-dır* in speech is a guess, in writing a statement of fact (notices, textbooks).
- **Typical errors:** all: reading every *-dır* as certainty.
- **Teach and test:** guess-from-context items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `post-verbal-elements` · B1 · grammar
- **Form:** subject, object or adverb placed after the verb; low pitch.
- **Meaning and use:** backgrounded or afterthought material in casual speech; never new information.
- **Typical errors:** all: putting new information after the verb.
- **Teach and test:** listening first; then casual production in chat and Say-it items. Mastery: 80% over at least 10 recognition items, plus 2 casual productions (a typed chat reply or a Say-it line) with known material placed after the verb, counted separately, on two days.
- **Evidence:** profile G.

#### `reduplication` · B1 · grammar
- **Form:** full repetition; intensive prefix (first syllable + *p, m, r, s*); *m*-doubling.
- **Meaning and use:** manner, intensity, "and the like" (dismissive, informal).
- **Typical errors:** all: inventing intensive prefixes (they are lexical).
- **Teach and test:** recognition, then the frequent set produced. Mastery: 80% over at least 10 recognition items, plus 2 typed productions from the frequent set (a repeated adverb, an intensive adjective), on two days.
- **Evidence:** profile G.

#### `indefinite-pronouns` · B1 · grammar
- **Form:** *biri, bir şey, bir yer, herkes, her şey, bazı, birkaç, hepsi*.
- **Meaning and use:** someone, something; *her* + singular noun.
- **Typical errors:** all: plural after *her*.
- **Teach and test:** substitution items. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `paired-conjunctions` · B1 · grammar
- **Form:** *hem … hem*, *ne … ne* (with a positive verb), *ya … ya*, *gerek … gerek(se)*.
- **Meaning and use:** both, neither, either; *ne … ne* carries the negation itself.
- **Typical errors:** en, es, fr, pt-BR: adding verbal negation to *ne … ne*.
- **Teach and test:** combining two facts. Mastery: 8 of 10.
- **Evidence:** profile G.

#### `focus-particles-bile-de-ise` · B1 · grammar
- **Form:** *de/da* (also, even), *bile* (even), *sadece, yalnız, ancak* (only), *ise/-sa* (as for).
- **Meaning and use:** placed after the focused word; *ise* contrasts topics, frequent in writing.
- **Typical errors:** all: placing them before the word; joining *de*.
- **Teach and test:** "which word is in focus" items; placement tiles. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `diminutives-cik` · B1 · grammar
- **Form:** *-cık/-cik/-cuk/-cük* and *-çık* forms; *-cağız*; *-cığım* in address; final *k* dropped before them.
- **Meaning and use:** small, dear, poor thing; affectionate address in families.
- **Typical errors:** all: forming them on any noun; es, pt-BR: overusing them (their diminutives are freer).
- **Teach and test:** recognition first; the frequent forms produced. Mastery: 80% over at least 10 recognition items, plus 2 productions of frequent forms (a *-cığım* address in a family chat scene, a *küçücük*-type adjective), on two days.
- **Evidence:** profile G.

#### `indirect-questions` · B1 · grammar
- **Form:** question word + *-dığını/-acağını*; *-ıp -madığını* for whether; with *bilmek, sormak, merak etmek*.
- **Meaning and use:** embedded questions in requests and reports.
- **Typical errors:** all: keeping *mi* or direct-question order inside.
- **Teach and test:** "ask whether / tell me when" transformations. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** workplaces, schooling, exams, CVs, meetings; light-verb pairs.
- **Size and band:** ~120 lemmas (lemma ranks 2,001–3,000, §4); entries carry the profile V fields.
- **Teach and test:** job-ad reading, interviews. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** devices, apps, social media; English loans in Turkish spelling and native coinages side by side.
- **Size and band:** ~100 lemmas (lemma ranks 2,001–3,000, §4); entries carry the profile V fields; also loan tag and Turkish spelling of the loan, with its doublet coinage if any.
- **Teach and test:** UI-reading items. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, deposits, building fees, repairs, neighbours.
- **Size and band:** ~80 lemmas (lemma ranks 2,001–3,000, §4); entries carry the profile V fields.
- **Teach and test:** ad reading, complaint role-play. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** offices, forms, ID, residence permits, the e-government portal, appointments.
- **Size and band:** ~100 lemmas (lemma ranks 2,001–3,000, §4); entries carry the profile V fields; also doublet tag where the official text uses the older word.
- **Teach and test:** form reading. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `false-friends` · B1 · vocabulary
- **Scope:** per native language: French loans with shifted meaning, English look-alikes, Persian/Arabic loans shared with hi (Urdu-Hindi) with different meanings.
- **Size and band:** ~40 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Teach and test:** contrast cards keyed by native language. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `everyday-slang-and-loans` · B1 · vocabulary
- **Scope:** *aynen, valla, harbiden, cidden, kanka, efsane* and the like; age and setting tags.
- **Size and band:** ~60 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields; also register tag (casual), never shown as standard.
- **Evidence:** in subtitles *aynen* ranks 560, *valla* 7,752, *kanka* 3,993 [V computed]; speech will rank them differently.
- **Teach and test:** listening in vlogs; informal production only. Mastery: 80% recognition of at least 12 items over two days.
- **Evidence:** profile V.

#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** syllable-final *r* dropped, merged vowels around *ğ*, *n* → *m* before *b*, short-ending vowels lost, *h* weakened.
- **Scoring:** recognition only; never required.
- **Teach and test:** slow/fast pairs; dictation of fast speech into standard spelling.
- **Evidence:** profile P.

#### `intonation-patterns` · B1 · pronunciation
- **Contrast:** statements, *mi* questions, lists, surprise, politeness.
- **Teach and test:** shadowing; identify-the-attitude items. Feedback only.
- **Evidence:** profile P.

#### `loanword-pronunciation` · B1 · pronunciation
- **Contrast:** French and English loans pronounced and spelt the Turkish way; foreign names.
- **Errors:** fr, en: native pronunciation of the loan.
- **Teach and test:** read-aloud and spelling of loans. Feedback only.
- **Evidence:** profile P.

#### `discourse-particles` · B1 · phrasing
- **Situation:** conversation.
- **Frame by label:** *yani, işte, hani, ya, şey, zaten, artık, bari, sanki, acaba*; sentence-final *ya*, *be*, *ki*.
- **Register boundary:** *be* is very familiar; avoid with strangers.
- **Teach and test:** "what does the particle add" items from clips. Mastery: 75% recognition; 3 appropriate productions of at least 10 items over two days.
- **Evidence:** profile F.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** holding the turn.
- **Frame by label:** *şey, yani, ee, işte, nasıl desem*.
- **Teach and test:** spoken tasks with prompted fillers. Mastery: fillers used, no long silence in 3 tasks.
- **Evidence:** profile F.

#### `idioms` · B1 · phrasing
- **Situation:** everyday speech.
- **Frame by label:** body-part idioms (*göz, baş, el, kafa, can*) as citation forms.
- **Teach and test:** meaning-matching; production of 20 frequent ones. Mastery: 80% recognition of at least 10 items over two days.
- **Evidence:** profile F.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** stories and plots.
- **Frame by label:** *önce, sonra, ondan sonra, en sonunda*, converbs.
- **Teach and test:** retell a clip. Mastery: 2 accepted retellings.
- **Evidence:** profile F.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** discussions, comments.
- **Frame by label:** *bence, bana göre, -dığını düşünüyorum, sence?*.
- **Teach and test:** opinion prompts. Mastery: 3 accepted.
- **Evidence:** profile F.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining.
- **Frame by label:** *çünkü, bu yüzden, -dığı için, -dan dolayı*.
- **Teach and test:** cause-effect tasks. Mastery: 3 accepted.
- **Evidence:** profile F.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shop, office, flat.
- **Frame by label:** problem statement, polite request, *maalesef*.
- **Register boundary:** *siz* and softening throughout.
- **Teach and test:** complaint role-plays. Mastery: 2 resolved.
- **Evidence:** profile F.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** plans and hopes.
- **Frame by label:** *-mak istiyorum, umarım, inşallah* (everyday, across speakers), *olmak* for becoming, conditionals.
- **Teach and test:** future-self talk. Mastery: 2 accepted.
- **Evidence:** profile F.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** social media and forums.
- **Frame by label:** reaction words, *sen* by default online, emojis.
- **Teach and test:** reply-to-post items. Mastery: 3 accepted.
- **Evidence:** profile F.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a text.
- **Frame by label:** *-mış*, *-dığını söylüyor*.
- **Teach and test:** read-and-summarise. Mastery: 3 accepted.
- **Evidence:** profile F.

#### `checking-understanding` · B1 · phrasing
- **Situation:** clarifying.
- **Frame by label:** repeat-back with *yani*, *doğru mu anladım?*, *değil mi?*, embedded questions.
- **Teach and test:** dialogue items. Mastery: 8 of 10 recognition items, plus 3 accepted repair moves in dialogue items or a Talk scene, on two days.
- **Evidence:** profile F.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people.
- **Frame by label:** *diyor ki*, *diye*.
- **Teach and test:** three-party simulations. Mastery: 2 accepted.
- **Evidence:** profile F.

#### `formal-register` · B1 · register
- **Situation:** formal letters and emails.
- **Frame by label:** *Sayın* + surname or title, *-(y)ınız*, *Saygılarımla*.
- **Register boundary:** no spoken forms, no *sen*.
- **Teach and test:** email writing. Mastery: 2 accepted.
- **Evidence:** profile F.

#### `spoken-vs-written-turkish` · B1 · register
- **Situation:** choosing forms for speech or writing.
- **Frame by label:** the spoken forms and post-verbal order versus their written equivalents.
- **Register boundary:** described neutrally; never mocking speakers.
- **Teach and test:** convert chat to written and back. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile F.

#### `indirect-politeness` · B1 · register
- **Situation:** softening requests and refusals.
- **Frame by label:** *acaba*, *rica etsem*, *mümkünse*, *-sa iyi olur*, *-sa olur mu?*.
- **Teach and test:** politeness-rating items. Mastery: 4 of 5.
- **Evidence:** profile F.

### B2

#### `complex-participles` · B2 · grammar
- **Form:** *-mış olan*, *-acak olan*, *-makta olan*; participles as nouns with plural and possessive (*-enler*, *-dıklarım*); pseudo-clefts with *-an* + *-dır*.
- **Meaning and use:** written precision; headless relatives everywhere in speech.
- **Typical errors:** all: losing the possessive on headless *-dık* forms.
- **Teach and test:** reading items; unpack into two sentences. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `nominal-style-news` · B2 · grammar
- **Form:** stacked *-ma/-mak/-ış* nominals with case and possessive; noun-compound chains.
- **Meaning and use:** headlines and official prose compress clauses into noun phrases.
- **Typical errors:** all: reading left to right as English.
- **Teach and test:** "unpack the headline" items; recognition before production. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `formal-continuous-makta` · B2 · grammar
- **Form:** *-makta* + copula, usually *-dır*.
- **Meaning and use:** written and broadcast continuous; rare in speech.
- **Typical errors:** all: using it in conversation (sounds stiff).
- **Teach and test:** register-choice items. Mastery: 80% recognition; correct in 2 formal texts of at least 10 items over two days.
- **Evidence:** profile G.

#### `verb-derivation` · B2 · grammar
- **Form:** *-la, -laş, -lan, -al, -a, -sa* on nouns and adjectives.
- **Meaning and use:** making verbs; meanings are partly predictable.
- **Typical errors:** all: over-generating.
- **Teach and test:** guess-the-meaning items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `noun-adjective-derivation` · B2 · grammar
- **Form:** *-sal/-sel*, *-ım*, *-gı*, *-ıntı*, *-msı*, *-(y)ış*.
- **Meaning and use:** abstract nouns, relational adjectives, manner nouns (*-(y)ış*).
- **Typical errors:** all: wrong harmony; reform coinages unfamiliar.
- **Teach and test:** word-family items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `advanced-converbs` · B2 · grammar
- **Form:** *-dıkça*, *-casına*, *-maksızın*, *-dığı halde*, *-mak üzere*, *-r … -maz*, *-acağına* and *-mak yerine* (instead of), *-maktansa* (rather than, recognition).
- **Meaning and use:** the more, as if, without, although, about to, as soon as, instead of.
- **Typical errors:** all: meaning confusions between *-dıkça* and *-ınca*.
- **Teach and test:** matching and transformation. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `concessive-clauses` · B2 · grammar
- **Form:** *-sa da*, *-masına rağmen* (*rağmen* takes the dative: *-ma* + possessive + dative), *her ne kadar … -sa da*, *-dığı halde*.
- **Meaning and use:** although, even if.
- **Typical errors:** all: *rağmen* with the nominative or ablative instead of the dative; the dative lost after the possessive (*-ması rağmen* for *-masına rağmen*).
- **Teach and test:** argument items. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile G.

#### `reported-speech-in-news` · B2 · grammar
- **Form:** *-dığını söyledi/belirtti*, passive reporting verbs, *-mış* for distance.
- **Meaning and use:** attribution in news; *-mış* marks unverified claims.
- **Typical errors:** all: *-dı* where the source is not verified.
- **Teach and test:** report a news item. Mastery: 2 accepted.
- **Evidence:** profile G.

#### `stacked-voice` · B2 · grammar
- **Form:** causative + passive; double causatives; reflexive + causative.
- **Meaning and use:** news and official language.
- **Typical errors:** all: wrong order of voice suffixes.
- **Teach and test:** segmentation items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `epistemic-modality` · B2 · grammar
- **Form:** *-mış olmalı*, *-mış olabilir*, *-mış olsaydı*, *-mış gibi*.
- **Meaning and use:** inference about the past; as if.
- **Typical errors:** all: mixing obligation and inference readings of *-malı*.
- **Teach and test:** detective-style inference items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `marked-word-order` · B2 · grammar
- **Form:** inverted sentences (*devrik cümle*), fronted topics.
- **Meaning and use:** songs, poetry, emphatic speech, titles.
- **Typical errors:** all: treating them as errors.
- **Teach and test:** recognition in lyrics; reorder items (rebuild the neutral order, and produce a marked order for a given emphasis). Mastery: 80% over at least 10 recognition items, plus 2 correct reorder productions, on two days.
- **Evidence:** profile G.

#### `participle-case-chains` · B2 · grammar
- **Form:** *-dığı/-acağı* + case or postposition (*-dığında*, *-dığına göre*, *-dığı kadarıyla*, *-dığı için*).
- **Meaning and use:** when, according to, as far as, because.
- **Typical errors:** all: dropping the possessive.
- **Teach and test:** transformation items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `compound-verbs-iver-adur` · B2 · grammar
- **Form:** *-(y)ıver*, *-(y)adur* / *-ıp dur*, *-(y)akal*, *-(y)ayaz*, *-(y)agel*.
- **Meaning and use:** *-ıver* (quick, casual, friendly requests) is frequent in speech; the others are mostly written or literary [I].
- **Typical errors:** all: reading *-ıver* as "give"; confusing *-ayaz* (nearly) with ability.
- **Teach and test:** recognition for all; production of *-ıver* in requests. Mastery: 80% over at least 10 recognition items, plus 2 productions of *-ıver* in a request (typed or Say-it), counted separately, on two days.
- **Evidence:** profile G.

#### `suspended-affixation` · B2 · grammar
- **Form:** one shared ending on the last of coordinated words (possessive, case, copula, some tense endings).
- **Meaning and use:** writing and careful speech; not every ending can be suspended [I].
- **Typical errors:** all: repeating every ending (correct but heavy) or suspending an ending that cannot be shared.
- **Teach and test:** reading recognition; editing items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** news, broadcasting, press; reporting verbs.
- **Size and band:** ~200 lemmas (lemma ranks 3,001–5,000, §4); entries carry the profile V fields.
- **Teach and test:** headline comprehension. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** institutions, elections, municipalities, public debate; neutral terms only (`docs/languages/tr.md` §6, never-auto politics) [V-doc].
- **Size and band:** ~200 lemmas (lemma ranks 3,001–5,000, §4); entries carry the profile V fields.
- **Teach and test:** reading balanced reports. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** companies, inflation, exchange rates, prices.
- **Size and band:** ~180 lemmas (lemma ranks 3,001–5,000, §4); entries carry the profile V fields.
- **Teach and test:** news items. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** science, climate, earthquakes and preparedness.
- **Size and band:** ~180 lemmas (lemma ranks 3,001–5,000, §4); entries carry the profile V fields.
- **Notes:** earthquake topics handled with care (bereavement) [I].
- **Teach and test:** explainer comprehension. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** literature, cinema, series (*dizi*), music, art.
- **Size and band:** ~150 lemmas (lemma ranks 3,001–5,000, §4); entries carry the profile V fields.
- **Teach and test:** reviews. Mastery: 80% of at least 12 items over two days.
- **Evidence:** profile V.

#### `word-building` · B2 · vocabulary
- **Scope:** roots and suffix families; guessing unknown words.
- **Size and band:** ~200 lemmas (lemma ranks 3,001–5,000, §4); entries carry the profile V fields.
- **Teach and test:** family-tree items. Mastery: 75% correct guesses of at least 12 items over two days.
- **Evidence:** profile V.

#### `loanword-doublets` · B2 · vocabulary
- **Scope:** Arabic- and Persian-origin words beside reform coinages; register and stance of each choice.
- **Size and band:** ~120 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Each entry carries:** both members linked, a register tag, frequency of each.
- **Teach and test:** choose-the-register items. Mastery: 75% of at least 12 items over two days.
- **Evidence:** profile V.

#### `regional-pronunciation-recognition` · B2 · pronunciation
- **Contrast:** Black Sea, Eastern, Aegean features as heard on media.
- **Scoring:** recognition only; never marked wrong.
- **Teach and test:** comprehension of regionally coloured clips.
- **Evidence:** profile P.

#### `reading-aloud-fluency` · B2 · pronunciation
- **Contrast:** stress and rhythm across long words and phrases.
- **Teach and test:** read-aloud with ASR transcript match; prosody feedback only.
- **Evidence:** profile P.

#### `argument-connectors` · B2 · phrasing
- **Situation:** argument in writing and speech.
- **Frame by label:** *bir yandan, öte yandan, ayrıca, üstelik, buna rağmen, sonuç olarak*, paired conjunctions.
- **Teach and test:** essay outlines. Mastery: 2 accepted texts.
- **Evidence:** profile O.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and opposing.
- **Frame by label:** *-sa da*, *gerçi*, *ama*, *rağmen*.
- **Teach and test:** debate turns. Mastery: 3 accepted.
- **Evidence:** profile O.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** group talk.
- **Frame by label:** inviting views, building on others.
- **Teach and test:** AI-group simulation. Mastery: 1 session completed.
- **Evidence:** profile O.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** *galiba, sanırım, herhalde, belki, bir ölçüde*, *-dır*.
- **Teach and test:** rewrite-to-soften items. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile O.

#### `online-collaboration` · B2 · phrasing
- **Situation:** group work online.
- **Frame by label:** linking contributions, handling disagreement.
- **Teach and test:** shared-doc simulation. Mastery: 1 task.
- **Evidence:** profile O.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without offence.
- **Frame by label:** *katılıyorum ama*, *haklısınız ama*, *bence öyle değil*.
- **Teach and test:** debate turns rated for politeness. Mastery: 3 accepted.
- **Evidence:** profile O.

#### `reformulating` · B2 · phrasing
- **Situation:** clarifying one's own words.
- **Frame by label:** *yani*, *başka bir deyişle*, *demek istediğim*.
- **Teach and test:** paraphrase tasks. Mastery: 3 accepted.
- **Evidence:** profile O.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** mediating complex texts.
- **Frame by label:** reporting verbs, attribution.
- **Teach and test:** summarise an article for a friend. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** pros and cons.
- **Frame by label:** introduction, points, conclusion connectors.
- **Teach and test:** short essays. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** precise verb choice.
- **Frame by label:** fixed noun-verb pairs as cards.
- **Teach and test:** fill-the-verb items. Mastery: 80% of at least 10 items over two days.
- **Evidence:** profile O.

#### `professional-writing-register` · B2 · register
- **Situation:** reports, applications, professional email.
- **Frame by label:** formal openings and closings, *-makta*, passive.
- **Teach and test:** writing tasks. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `everyday-colloquial-turkish` · B2 · register
- **Situation:** vlogs, podcasts, talk shows.
- **Frame by label:** spoken forms, slang, particles, post-verbal elements.
- **Teach and test:** clip comprehension; casual replies. Mastery: 80% comprehension of at least 10 items over two days.
- **Evidence:** profile O.

#### `media-register` · B2 · register
- **Situation:** reading the media landscape.
- **Frame by label:** public broadcaster, commercial, online and tabloid styles.
- **Register boundary:** balanced sourcing (map and `docs/languages/tr.md` §6) [V-doc].
- **Teach and test:** compare two reports. Mastery: 2 accepted analyses.
- **Evidence:** profile O.

### C1

#### `colloquial-grammar-recognition` · C1 · grammar
- **Form:** contracted futures, *-iyo* in every person, dropped *mi* and endings, fast-speech fusion.
- **Meaning and use:** recognition only, with social meaning; never mocked, never required.
- **Typical errors:** all: misparsing contracted forms.
- **Teach and test:** dictation of fast speech into standard forms. Mastery: 80% recognition of at least 10 items over two days.
- **Evidence:** profile R.

#### `complex-sentence-architecture` · C1 · grammar
- **Form:** long left-branching sentences with stacked participles and nominal clauses.
- **Meaning and use:** literary and academic prose.
- **Typical errors:** all: losing track of the head noun.
- **Teach and test:** parse-and-paraphrase; writing long sentences. Mastery: 2 accepted texts.
- **Evidence:** profile G.

#### `aspectual-and-modal-nuance` · C1 · grammar
- **Form:** choices among *-iyor*, aorist, *-makta*; *-dı* and *-mış*; *-malı* and *-sa iyi olur*.
- **Meaning and use:** stance and register through tense-aspect choice.
- **Typical errors:** all: aorist versus *-iyor* in generic statements.
- **Teach and test:** choose-and-justify items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `legal-and-official-style` · C1 · grammar
- **Form:** *-dığı takdirde*, *-mak kaydıyla*, *-mak suretiyle*, heavy nominalisation.
- **Meaning and use:** laws, contracts, official letters; read at C1, rarely written.
- **Typical errors:** all: misreading conditions.
- **Teach and test:** reading items with paraphrase. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile G.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** academic and abstract vocabulary, reform coinages and older equivalents.
- **Size and band:** ~600 lemmas (lemma ranks 5,001–8,000, §4); entries carry the profile V fields.
- **Teach and test:** academic reading. Mastery: 75% of at least 12 items over two days.
- **Evidence:** profile V.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** *atasözleri*, *deyimler*, Nasreddin Hoca, shared cultural references, as citation forms.
- **Size and band:** ~150 lemmas (placed by can-do, tagged outside the rank audit); entries carry the profile V fields.
- **Teach and test:** meaning-matching; explaining references. Mastery: 75% of at least 12 items over two days.
- **Evidence:** profile V.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** near-synonyms including doublets.
- **Size and band:** ~300 lemmas (lemma ranks 5,001–8,000, §4); entries carry the profile V fields.
- **Teach and test:** best-word items. Mastery: 75% of at least 12 items over two days.
- **Evidence:** profile V.

#### `colloquial-lexicon` · C1 · vocabulary
- **Scope:** slang, youth language, forum and social-media words; tagged so they never count as standard evidence.
- **Size and band:** ~250 lemmas (lemma ranks 5,001–8,000, §4); entries carry the profile V fields.
- **Teach and test:** clip comprehension. Mastery: 75% recognition of at least 12 items over two days.
- **Evidence:** profile V.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** irony, surprise, emphasis, attitude.
- **Teach and test:** identify-attitude listening; shadowing. Feedback only.
- **Evidence:** profile P.

#### `dialect-pronunciation` · C1 · pronunciation
- **Contrast:** Black Sea, Eastern and Southeastern, Aegean, Cypriot and Balkan features.
- **Scoring:** recognition only.
- **Teach and test:** comprehension of tagged clips.
- **Evidence:** profile P.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** debating complex subjects.
- **Frame by label:** argument structures, rhetorical questions with *mi*.
- **Teach and test:** AI debate. Mastery: 2 sessions.
- **Evidence:** profile O.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** mediating culture.
- **Teach and test:** explain a reference to a non-Turkish friend. Mastery: 3 accepted.
- **Evidence:** profile O.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural idiom use.
- **Teach and test:** spontaneous use in conversation tasks. Mastery: idioms used appropriately in 3 tasks.
- **Evidence:** profile O.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** reading irony online and in speech.
- **Frame by label:** ironic particles and intonation.
- **Teach and test:** spot-the-irony items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile O.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** leading a group.
- **Teach and test:** facilitation simulation. Mastery: 1 session.
- **Evidence:** profile O.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** anecdotes and jokes (*fıkra*).
- **Frame by label:** *-mış* storytelling, timing, the punchline.
- **Teach and test:** tell a short anecdote. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining sources.
- **Teach and test:** synthesis writing with attribution. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns, suffix play, comedy styles.
- **Teach and test:** explain-the-joke items. Mastery: 70% of at least 10 items over two days.
- **Evidence:** profile O.

#### `written-cohesion` · C1 · phrasing
- **Situation:** long texts.
- **Frame by label:** connectors, participial linking, suspended affixation, word order.
- **Teach and test:** essays. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `register-switching` · C1 · register
- **Situation:** shifting between *siz* and *sen*, formal and colloquial.
- **Teach and test:** role-plays with a register change. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `online-tone-and-register` · C1 · register
- **Situation:** platforms and audiences.
- **Teach and test:** rewrite a post for two audiences. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `strong-language-awareness` · C1 · register
- **Situation:** recognising swearing and insults and their strength; pejorative labels for groups (*Almancı* can be one, by context [V-doc: `docs/languages/tr.md` §6]); taboo topics and references, including what Law 5816 protects (Atatürk's memory) [V-doc: same].
- **Register boundary:** recognition only; no production items; tagged in the feed. Feed rule (R4): clips tagged strong stay filtered until this concept is unlocked; from B2, clips tagged mild pass with a strength card.
- **Teach and test:** strength-rating and "who is this said about, and how does it land" items. Mastery: 75% over at least 10 recognition items, on two days.
- **Evidence:** profile R.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** literary prose, columns, quality journalism.
- **Teach and test:** style-identification items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile O.

#### `dialect-awareness` · C1 · register
- **Situation:** dialect groups and cross-border varieties.
- **Register boundary:** full varieties, never deviations; Azerbaijani and other Turkic languages are related languages.
- **Teach and test:** identify-the-variety items. Mastery: 70% of at least 10 items over two days.
- **Evidence:** profile O.

#### `official-turkish` · C1 · register
- **Situation:** letters from authorities.
- **Teach and test:** explain an official letter in plain Turkish. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `code-switching-recognition` · C1 · register
- **Situation:** English in office and tech talk, German-Turkish in the diaspora, contact with Kurdish, Arabic and other languages of Türkiye.
- **Register boundary:** recognition and description only; no speaker is judged; politically sensitive topics are never auto-generated [V-doc: `docs/languages/tr.md` §6].
- **Teach and test:** "what does the mix signal" items from clips. Mastery: 70% recognition of at least 10 items over two days.
- **Evidence:** profile R.

### C2

#### `archaic-and-ottoman-forms-recognition` · C2 · grammar
- **Form:** Persian-style *-ı* noun phrases, Arabic plurals and patterns, older suffixes, Ottoman-era vocabulary; Arabic script not taught.
- **Meaning and use:** recognition only, in older texts, names and fixed phrases.
- **Typical errors:** hi (Urdu-Hindi): positive for Persian and Arabic vocabulary.
- **Teach and test:** reading with glosses. Mastery: 70% recognition of at least 10 items over two days.
- **Evidence:** profile R.

#### `stylistic-word-order` · C2 · grammar
- **Form:** marked orders across long sentences.
- **Meaning and use:** rhythm and emphasis in style.
- **Teach and test:** rewrite for emphasis. Mastery: 2 accepted texts.
- **Evidence:** profile G.

#### `orthography-and-norm-points` · C2 · grammar
- **Form:** *de/da*, *ki*, *mi* apart or joined; compounds; apostrophe (inflection only; after digits and abbreviations; never before derivational suffixes); circumflex; capitals in dates.
- **Meaning and use:** points natives also look up; graded as spelling notes.
- **Teach and test:** proofreading items. Mastery: 90% of at least 10 items over two days.
- **Evidence:** profile G.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotations of near-synonyms and doublets.
- **Size and band:** ~300 lemmas (lemma ranks 8,001–12,000, §4); entries carry the profile V fields.
- **Teach and test:** choose-and-justify. Mastery: 75% of at least 12 items over two days.
- **Evidence:** profile V.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** rare, literary and dated words.
- **Size and band:** ~800 lemmas (lemma ranks 8,001–12,000, §4); entries carry the profile V fields.
- **Teach and test:** literary reading. Mastery: 70% of at least 12 items over two days.
- **Evidence:** profile V.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** stress and melody for fine distinctions.
- **Teach and test:** shadowing; feedback only.
- **Evidence:** profile P.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** following regional speech at natural speed.
- **Scoring:** comprehension only.
- **Teach and test:** comprehension items.
- **Evidence:** profile P.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusion and sophisticated wordplay.
- **Teach and test:** explain allusions. Mastery: 70% of at least 10 items over two days.
- **Evidence:** profile O.

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding to agreement.
- **Teach and test:** consensus simulation. Mastery: 1 session.
- **Evidence:** profile O.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, irony.
- **Teach and test:** text analysis. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `fine-modification` · C2 · phrasing
- **Situation:** fine shades of meaning.
- **Frame by label:** particles, focus words, degree words.
- **Teach and test:** paraphrase-with-nuance items. Mastery: 75% of at least 10 items over two days.
- **Evidence:** profile O.

#### `genre-conventions` · C2 · phrasing
- **Situation:** reports, reviews, essays, complex letters.
- **Teach and test:** genre writing. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** defusing conflict online.
- **Teach and test:** reply simulations. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring mid-sentence.
- **Teach and test:** spontaneous speaking tasks. Mastery: smooth repair in 3 tasks.
- **Evidence:** profile O.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what regional, social, generational variation and doublet choice signal.
- **Register boundary:** no ranking of speakers.
- **Teach and test:** analysis items. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, diplomacy, formal public speech.
- **Teach and test:** formal writing. Mastery: 2 accepted.
- **Evidence:** profile O.

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating norms of address, hospitality, directness and formulas.
- **Teach and test:** mediation role-plays. Mastery: 2 accepted.
- **Evidence:** profile O.

---

## §3 Pronunciation, tone and phoneme notes

All [I] unless tagged; sources as in the map (Zimmer & Orgun 1992; Göksel & Kerslake 2005).

**Inventory.**
- **Vowels (8):** *a e ı i o ö u ü*, a symmetric grid of front/back, rounded/unrounded and
  high/low (`eight-vowels`). The grid is the same one vowel harmony runs on, so the pronunciation
  card and the harmony card share one picture. *e* has a more open variant before some
  consonants (*l, r, m, n*), not taught as a contrast.
- **Length:** no native vowel-length contrast; long vowels in Arabic and Persian loans (often
  unmarked, some with a circumflex) and compensatory length from *ğ* after back vowels
  (`circumflex-and-loan-vowel-length`, `soft-g`). **Geminate consonants** are contrastive in
  length and spelt double (`double-consonants`).
- **Consonants:** stops *p b t d k g* (with fronted *k, g* next to front vowels and, marked by
  a circumflex on the vowel, in some loans), affricates *ç c*, fricatives *f v s z ş j h*, nasals
  *m n*, *l* (clear next to front vowels, darker next to back vowels), *v* (weakened to a
  bilabial [β] or [w] next to rounded vowels, as in *tavuk*, *dövmek*: an allophone ASR and TTS
  must accept), tap or trill *r*
  (devoiced or fricated at the end of a word), glide *y*, and *ğ* (no consonant of its own in
  the standard: lengthening or a glide).
- **Stress:** mostly word-final, shifting rightward as endings are added; exceptions: place
  names with their own pattern (Sezer stress), many loans, some adverbs, and unstressable
  endings that put stress on the syllable before them, and noun compounds, which are stressed on
  the first member (`word-stress-and-exceptions`, `stress-shifting-suffixes`,
  `noun-compounds-si`). No tone (N/A for tone).

**Hard contrasts per native language** (feeding the contrast notes in the map):
- **en:** *ı*, *ö*, *ü*; reading *c* as /k/ or /s/; aspirating where Turkish does not matter
  (accepted); final *r*; English-style vowel reduction in unstressed syllables (Turkish keeps full
  vowels); question rise instead of the *mi* contour.
- **es:** five-vowel system (no *ı, ö, ü*); *c*, *ş*, *j* letters; Spanish *h* is silent and
  Spanish *j* is /x/, so learners may drop Turkish *h* or over-velarise it; tap *r* shared
  (positive); geminates simplified.
- **zh-Hans:** pinyin letter values interfere (*c* = /tsʰ/, *j* = /tɕ/, *ü* shared but *i* after
  sibilants differs); voicing contrast *b/p, d/t, g/k* is aspiration in Mandarin; syllable-final
  consonants (Mandarin allows only *n, ng*) and clusters; final *r*.
- **hi:** *ö, ü* absent; *ı* close to a central vowel (partial); voicing contrast present
  (positive); geminates present (positive); retroflex habits on *t, d* to be avoided.
- **pt-BR:** palatalised *t, d* before *i* must not carry over; nasal vowels before *m, n* must
  not appear; *ı* absent; final *-e* and *-o* raising must not carry over.
- **fr:** *ö, ü* present (positive); uvular *r* to be replaced by a tap (accepted at first);
  phrase-final stress close to Turkish word-final stress (positive); nasal vowels to be avoided.

**Connected speech** (`spoken-turkish-reductions`, `connected-speech-reductions`):
syllable-final *r* loss in frequent words; *-iyor* reduced to *-iyo* before consonants and at
the end; vowel loss in short endings; *n* → *m* before *b*; *ğ*-vowel merging; fast-speech fusion
of the future. **Subtitles spell the full forms:** in FrequencyWords `tr_full` the full
*gidiyorum* ranks 498 and *bilmiyorum* 96, while *gidiyom* ranks 247,516 raw (245,142 after the
*İ* fold) and *bilmiyom* about 272,000 [V computed; the *gidiyom* figures re-run by the resolver
on 9 Dec 2026, ties ordered as in the file], so the spoken forms must be modelled from speech (pool captions and
transcripts), never from the subtitle list.

**Intonation:** falling declaratives; yes/no questions with *mi* peak on the syllable before
*mi* and then fall; question-word questions fall; list intonation with rises on non-final items;
the focused word before the verb carries the nuclear accent and the verb is deaccented
(`focus-stress`, `question-intonation`, `intonation-patterns`).

**Script–sound mapping:** nearly one letter, one sound, the main exceptions being *ğ*, the
circumflex, fronted *k/g/l* in loans, and stress (unwritten). Reading aloud is therefore an A1
skill, and the reading gate needs no separate script track *(judgement)*.

**ASR and TTS.**
- **ASR:** the owner's Omnilingual-based route covers Turkish (`tur_Latn`, CER 2.1 per the
  results table cited in `docs/languages/tr.md` S6) [V-doc]. Risks for grading: ASR output may
  normalise spoken forms to standard spelling or the reverse; it may drop the space before *mi*
  or *de*; casing of *I/İ* in transcripts must go through the Turkish casing layer before any
  comparison (§4 normalisation) [I].
- **Pronunciation assessment:** Azure's pronunciation-assessment locales do not include tr-TR
  [V-doc: map, "Pronunciation inventory notes"], so there is no commercial phoneme-scoring
  benchmark. Today scoring is transcript-only (did the ASR hear the intended word); the vowel
  contrasts *ı/i*, *ö/o*, *ü/u* and the letters *c/ç/ş* are the first candidates for phoneme
  scoring later *(judgement)*.
- **TTS:** MMS-TTS `tur` is CC BY-NC 4.0 [V-doc: `docs/languages/tr.md` S7] and cannot be used
  commercially; commercial TTS voices must be checked for (a) correct stress on place names and
  loans, (b) the *mi* question contour, (c) *ğ* lengthening, (d) reading of the circumflex. A
  50-item TTS acceptance list built from the concept ids above is an open task (§5).

**What the pronunciation card must show:** the vowel grid (shared with harmony); the four
reading-trap letters (*c ç ş ğ*) with audio; *ı* versus *i* in both cases (*I/ı*, *İ/i*); stress
marked only on exceptions (faded by B1); the *mi* question curve; geminates held; spoken
reductions shown beside the full form, labelled "speech", never as an error.

---

## §4 Frequency vocabulary plan

**Primary published source: FrequencyWords 2018 `tr_full` (OpenSubtitles 2018), content
CC BY-SA 4.0, lemmatised by Okiri with Zemberek-NLP.** Long-term ranking source: Okiri's own
pool-caption and transcript counts, as `docs/languages/tr.md` §2.1 plans.

- **Licence checked at the source today (9 December 2026)** [V]: the repository README says,
  under "License": "MIT License for code. CC-by-sa-4.0 for content." The `LICENSE` file is the
  MIT licence text ("Copyright (c) 2016 Hermit Dave", "Permission is hereby granted, free of
  charge, …"), which covers the code only. The README names the source as "OpenSubtitles2018"
  on OPUS. URLs: https://github.com/hermitdave/FrequencyWords (README and LICENSE read through
  raw.githubusercontent.com).
- **The file** `content/2018/tr/tr_full.txt` was downloaded today: **2,035,629 word-form
  types, 224,163,257 tokens** [V computed]. Format: one form and its count per line. Top forms
  are function words and particles (*bir, bu, ne, ve, için, mi, de, o, ben, çok*) [V computed].
- **Not "raw FrequencyWords"** [V-doc: `vocabulary-frequency-plan.md` §1.3 item 6 says "Do
  not use … raw FrequencyWords (forms only, uncleaned)"]: what Okiri ranks is the processed list,
  re-cased with Turkish rules, normalised (ASCII, spoken and circumflex forms), lemmatised with
  Zemberek and split by BOUN proportions, so the plan's objection (forms only, uncleaned) is met
  by the method below. The owner still confirms this reading (§5).
- **Why it is primary** *(judgement)*: it is the only large Turkish list whose licence was
  readable at the source today and allows commercial use; subtitles are the closest open proxy
  for the dialogue the feed carries (the same reasoning as Lexique for French,
  `vocabulary-frequency-plan.md` §1.3) [V-doc]; and it is the same family of list other
  languages-B maps use, so the pipeline is shared.
- **Why the readiness brief ranked it "check only"** [V-doc: `docs/languages/tr.md` §2.1 row 8]:
  real speech is the goal, and the pool does not exist yet. This plan keeps that goal: the subtitle
  list bootstraps the A1–B2 bands now and is re-weighted by pool counts once the pool reaches the
  brief's ≥2M running words. The change of role is mine *(judgement)*; see §5.
- **Its weaknesses, measured today** [V computed on `tr_full`]:
  1. **Locale-blind lower-casing.** Capital *İ* was left upper-case: **41,363 types contain
     *İ*, 0.88% of all tokens**; *İyi* ranks 60 beside *iyi* at 27. Capital *I* was lower-cased
     to *i*, creating false forms: *işık* ranks 5,320 beside the real *ışık* at 1,642. No stray
     combining dot (U+0307) was found.
  2. **ASCII-typed subtitles.** Among the top 5,000 forms, 23 are ASCII twins of a higher-ranked
     Turkish-letter form (for example *degil*, *hayir*, *icin*, *sey*, *iste*), and some are
     real words in their own right (*su* and *şu*, *ise* and *işe*, *don* and *dön*), so blind
     restoration is wrong.
  3. **Spoken forms nearly absent** (§3): *gidiyom* 245,142 and *gelcem* 318,716 after the *İ*
     fold (247,516 and 322,137 raw, re-run by the resolver);
     chat forms *slm* about 116,000 and *tmm* about 135,000 (after the *İ* fold below).
  4. **Translation bias:** much of the corpus is translated English-language film [I], so
     Turkish realia rank low (*bayram* about 11,900, *Ramazan* about 43,200 after folding).
  5. The underlying subtitles carry no formal licence (OPUS asks for citation)
     [V-doc: `vocabulary-frequency-plan.md` §1.1].

**Companions.**
- **UD Turkish-BOUN** (CC BY-SA 4.0) for lemma-and-tag calibration of ambiguous forms. Licence
  read today [V]: "The treebank is licensed under the Creative Commons License
  Attribution-ShareAlike 4.0 International." The data files were not downloaded (GitHub 429
  today), so its size is not given here. UD Turkish-Kenet and -Penn are CC BY-SA 4.0: their
  `LICENSE.txt` files, re-fetched by the resolver (HTTP 200), say "The treebank is licensed under
  the Creative Commons License Attribution-ShareAlike 4.0 International." [V; URLs in §6].
- **Never UD Turkish-IMST** for anything Okiri ships or trains: its licence file, read today,
  says it "is distributed under the license CreativeCommons BY-NC-SA 3.0" [V], and that licence's
  §4(c) bars use "primarily intended for or directed toward commercial advantage" [V].
- **Okiri pool captions and transcripts** (`docs/languages/tr.md` §2.1 rows 1–2): Okiri's own
  counts, never redistributed; storage terms still open (`backend-clip-pool.md`) [V-doc].

**Fallback if share-alike is unacceptable to the owner:** pool counts alone once ≥2M words exist,
with the hand-pinned A1 list (`docs/languages/tr.md` §2.2 step 5) until then. **Not cleared
today:** the Leipzig Corpora Collection (its pages returned an anti-bot page and the download
directory 403, so no licence text was read; CC BY per Wiktionary only [V-doc:
`vocabulary-frequency-plan.md` §1.1]); the Spoken Turkish Corpus (non-commercial research under a
signed agreement, as reported in search results quoted by the map, unverified [I]); the Turkish National Corpus (research access after registration
[V-doc: map]); wordfreq (CC BY-SA 4.0 data but frozen and forms only [V-doc:
`vocabulary-frequency-plan.md` §1.1]). What would clear a spoken source: written commercial terms
from METU for STC, or a Leipzig licence read at the source (both in §5).

**Lemmatiser and segmenter: Zemberek-NLP** (morphological analysis, disambiguation,
normalisation). **Licence checked today** [V]: the `LICENSE` file begins "Copyright 2018 Ahmet A.
Akın, Mehmet D. Akın. Licensed under the Apache License, Version 2.0". **Cross-check: TRmorph**
(finite-state analyser and generator), whose `LICENSE` is an MIT-style permission notice
("Copyright (c) 2011-2015 Çağrı Çöltekin. Permission is hereby granted, free of charge, …") [V].
Nothing GPL, AGPL or NC is used (VNLP is AGPL-3.0 [V-doc: `docs/languages/tr.md` §2.3]).
**Method** *(judgement)*:
1. Turkish-aware case folding first (below), then the spoken-form and ASCII table
   (`docs/languages/tr.md` §2.2 step 2).
2. Analyse each form with Zemberek. Forms with one lemma add their full count to it.
3. Forms with several analyses (frequent in Turkish: a possessive *-ı* against an accusative
   *-ı*, *-ma* negative against verbal noun, homographs) split their count by the proportions
   the same form shows in BOUN (hand-annotated, CC BY-SA); forms absent from BOUN split by
   Zemberek's own disambiguator run over pool sentences once they exist; otherwise equally,
   with a flag. Flagged forms in the top 12,000 lemmas get an LLM check with a confidence flag.
4. Lemma = root plus derivation for opaque derivations; **transparent derivations**
   (`productive-suffixes-ci-li-siz-lik`, `diminutives-cik`) and **noun + light verb** pairs
   (`light-verbs-etmek-olmak`) count with their root, and **doublets** count separately
   (map, "Vocabulary targets per level") [V-doc].
5. Forms that stay unanalysed (names, English, typos) are dropped from ranking and logged.

**Normalisation** *(judgement for the choices; facts [V computed] where marked)*:
- Unicode NFC; strip any stray U+0307.
- **Turkish casing:** map *İ* → *i* and *I* → *ı* before lower-casing (Python has no Turkish
  locale lower-casing [V-doc: `docs/languages/tr.md` §2.3]). On this file, *İ* survives as a
  capital, so folding it merges forms like *İyi* into *iyi* [V computed]. False *i*-forms from a
  locale-blind *I* → *i* (*işık*) are repaired only when the form is unknown to Zemberek and the
  *ı*-variant is known; otherwise they are left alone.
- **ASCII spellings:** restore a Turkish letter only when the ASCII form is not itself a Turkish
  word and exactly one restoration is known; ambiguous pairs (*su/şu*, *ise/işe*) are dropped
  from ranking, never guessed.
- **Spoken forms** (*bi*, *-iyo*, *-iyom*, contracted futures) and chat abbreviations map to their
  standard lemmas; their own ranks for the spoken-form card come from pool counts.
- **Circumflex:** *â, î, û* folded to *a, i, u* for counting only, except the pairs where it
  separates words (*kâr/kar*, *hâlâ/hala*), which stay apart.
- **Apostrophe forms:** endings after an apostrophe count to the proper name, and proper names
  are dropped from ranking except place, holiday and institution names that vocabulary concepts
  teach.

**Rank bands per level** (cumulative lemma targets from the map, after the steps above)
*(judgement)*:

| Level | Lemma ranks taught or expected | Cumulative target | Form coverage at that many forms (raw / after the *İ* fold) [V computed, `tr_full`] |
|---|---|---|---|
| A1 | 1–1,000 | ~1,000 | 57.0% / 57.2% |
| A2 | 1,001–2,000 | ~2,000 | 64.2% / 64.4% |
| B1 | 2,001–3,000 | ~3,000 | 68.3% / 68.6% |
| B2 | 3,001–5,000 | ~5,000 | 73.4% / 73.6% |
| C1 | 5,001–8,000+ | ~8,000+ | 77.9% / 78.1% |
| C2 | 8,001–12,000+ | ~12,000+ | 81.4% / 81.6% |

Form coverage is a floor: one Turkish lemma has a very large number of forms, so lemma coverage
at the same count is far higher; the lemma curve is computed after the Zemberek step, not
estimated here. Can-do-driven items (holidays, formulas, admin words, regional words) are placed by
can-do, not by rank, and are tagged so they do not distort the coverage audit. The hand-pinned
A1 list (`docs/languages/tr.md` §2.2 step 5) sits above rank 1.

**Concept sizes per level** (added by the resolver; sizes are planning targets in each
vocabulary block of §2) *(judgement)*:

| Level | Vocabulary concepts and sizes (lemmas) | Sum | Level increment | Rest of the increment |
|---|---|---|---|---|
| A1 | everyday 400, common verbs 100, common adjectives 80, food and drink 80, numbers and time 60, home 50, places 45, family 35, body 35, jobs 35, clothing 30, weather 25, days and months 25, directions 20, colours 15 | 1,035 | ~1,000 | none; grammar and phrasing chunks overlap the list |
| A2 | travel 90, shopping 80, leisure 80, nature 80, health 70, describing people 70, routine 60, feelings 50, holidays 40 | 620 | ~1,000 | ~380 |
| B1 | work and study 120, technology 100, admin 100, housing 80, slang 60, false friends 40 | 500 | ~1,000 | ~500 |
| B2 | news 200, politics 200, word building 200, business 180, science 180, arts 150, doublets 120 | 1,230 | ~2,000 | ~770 |
| C1 | academic 600, synonyms 300, colloquial 250, proverbs 150 | 1,300 | ~3,000 | ~1,700 |
| C2 | rare and literary 800, connotation 300 | 1,100 | ~4,000 | ~2,900 |

The topic concepts are the themed core. The rest of each increment is met in the feed and proved
per lemma through the vocabulary model; those lemmas count toward the level's lemma target, are
not tied to a concept id, and do not gate level-up.

**Share-alike consequence** (`vocabulary-frequency-plan.md` §1.2) [V-doc; CC BY-SA 4.0 §3(b)
read today [V]: "if You Share Adapted Material You produce, the following conditions also apply.
The Adapter's License You apply must be a Creative Commons license with the same License
Elements, this version or later, or a BY-SA Compatible License."]:
- **Server-only use** (ranks in Supabase `word_frequency`, used to order teaching and tag clips):
  nothing is shared, so share-alike is not triggered for copyright; attribution kept as good
  practice. **Caveat** [V-doc: `vocabulary-frequency-plan.md` §1.2, case A, confidence
  "Medium for the database right, if clients eventually receive ranks for thousands of lemmas
  through per-clip payloads"]: per-clip payloads carry a band only, never a rank, and are capped
  at the lemmas of that clip; if clients ever accumulate ranks for thousands of lemmas, treat it
  as case B (bundled table under CC BY-SA 4.0).
- **A rank table bundled in the app** (lemma, rank, band, form-to-lemma map): that file, and only
  that file, is released under CC BY-SA 4.0, credited to FrequencyWords (Hermit Dave) and
  OpenSubtitles/OPUS (Lison and Tiedemann 2016), marked as modified (re-cased, normalised,
  lemmatised with Zemberek), and published DRM-free at a public URL. If BOUN proportions are baked
  into it, BOUN is credited too (also CC BY-SA 4.0, compatible).
- **Not affected:** lesson content, glosses (kept in a separate file keyed by lemma), app code,
  backend, pool counts, user data.
- **Zemberek (Apache-2.0)** used server-side needs no release; if it is ever bundled, its
  licence and NOTICE go into the app's credits [I].

---

## §5 Open questions and owner decisions

1. **Primary source role.** This plan makes FrequencyWords `tr_full` the primary *published*
   source now, with pool counts taking over the ranking once ≥2M words exist; the readiness brief
   had it as "check only" behind the pool. Owner to confirm the change of role, or keep the brief
   and ship A1–A2 from the hand-pinned list until the pool is ready.
2. **Share-alike:** accept CC BY-SA 4.0 for a bundled rank file (case B), or keep ranks
   server-only (case A).
3. **Spoken sources:** ask METU for written commercial terms for the Spoken Turkish Corpus; read
   the Leipzig terms from a browser session (the anti-bot page blocked the script today).
4. **BOUN download** (429 today): fetch the `.conllu` files and compute the lemma-split table.
   (Kenet and Penn licence files: confirmed CC BY-SA 4.0 by the resolver, §6.)
5. **Strong language before C1 (R4).** Turkish casual video carries frequent swearing [V-doc:
   `docs/languages/tr.md` §6]. The resolver chose the feed rule in §1 R4 (strong-tagged clips
   filtered until `strong-language-awareness` is unlocked; mild-tagged clips from B2 with a
   strength card) and widened the concept to pejorative labels and taboo reference. Owner: confirm,
   or ask for a B1/B2 recognition-only concept instead (as the Greek map added).
6. **Levels of the new A2 concepts** (`olmak-as-be`, `duration-dir-and-dan-beri`,
   `third-person-imperative-sin`): courses may teach *-dır* duration and *olsun* as A1 chunks;
   check against the Maarif programme and *Yedi İklim* (map, judgement call 2).
7. **`compound-verbs-iver-adur`:** whether *-ıver* should be produced from B1 in requests.
8. **`code-switching-recognition`:** wording for Kurdish contact must stay neutral; a second AI
   reviewer should check it against `docs/languages/tr.md` §6 (no native or community reviewer is
   assumed).
9. **README index row** (`docs/curriculum/README.md`, tr: 64/41/43/34/25/17, 224) is now stale
   (65/47/47/36/26/17, 238). This session may only touch the tr files; the index owner should
   update it.
10. **Suspended affixation constraints** (which endings may be suspended) are [I] and need
    checking against Kornfilt and Göksel & Kerslake before items are authored.
11. **TTS acceptance list** (§3): 50 items covering place-name stress, *mi* contour, *ğ*,
    circumflex, geminates, compound stress and the [β]/[w] allophone of *v*, run against any
    commercial voice before launch.
12. **Recognition-only index entries.** `strong-language-awareness` and
    `code-switching-recognition` now end "recognition only" in the map; the index owner adds
    them to the tr recognition-only list in `docs/curriculum/README.md` (with
    `colloquial-grammar-recognition` and `archaic-and-ottoman-forms-recognition`). Until then the
    engine would ask recall of them.
13. **FrequencyWords licence in the brief.** `docs/languages/tr.md` §2.1 row 8 and S15 still say
    "FrequencyWords code MIT" without the content licence; the brief's owner should add "content
    (word lists) CC BY-SA 4.0".
14. **A1 load.** A1 has 65 concepts, 55 counted for level-up, the heaviest A1 among the maps
    without a script track (fi 58, hu 61, pl 60 in the README index [V-doc]). The case for keeping
    it: most A1 grammar ids are small, regular rules taught inside chunks, and many are met
    together in one lesson (harmony, buffers and the case endings). Candidates for re-levelling to
    A2 with a note, ids unchanged, if pilot data show the band is too long: `with-ile-la`,
    `apostrophe-proper-nouns`, `noun-compounds-si`, and `demonstratives-bu-su-o` beyond the
    chunks. Owner decision; not changed in this pass.
15. **Level placements against the Ortak Metin and TYS** (map judgement call 2): the future,
    the *-sa* conditional, *-ken* and the *-(y)an* participle may sit one level lower in
    CEFR-aligned Turkish courses [I]. Read the Ortak Metin level descriptors and the TYS
    specification before content is authored.
16. **Apology and attention formulas** (*pardon*, *affedersiniz*, *efendim*, *özür dilerim*,
    *kusura bakma/bakmayın*, *estağfurullah*): their register notes are [I]; check against a
    pragmatics source before items are written.

---

## §6 Sources

Read today (9 December 2026) [V]:
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
- FrequencyWords LICENSE: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE
- FrequencyWords Turkish list (downloaded and counted):
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/tr/tr_full.txt
- Creative Commons BY-SA 4.0 legal code (§3(b)): https://creativecommons.org/licenses/by-sa/4.0/legalcode.en
- UD Turkish-BOUN licence: https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-BOUN/master/LICENSE.txt
- UD Turkish-IMST licence: https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-IMST/master/LICENSE.txt
- Zemberek-NLP licence: https://raw.githubusercontent.com/ahmetaa/zemberek-nlp/master/LICENSE
- TRmorph licence: https://raw.githubusercontent.com/coltekin/TRmorph/master/LICENSE
- UD Turkish-Kenet licence (re-fetched by the resolver, HTTP 200):
  https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-Kenet/master/LICENSE.txt
- UD Turkish-Penn licence (re-fetched by the resolver, HTTP 200):
  https://raw.githubusercontent.com/UniversalDependencies/UD_Turkish-Penn/master/LICENSE.txt

Tried today, not read:
- Leipzig Corpora Collection: https://wortschatz.uni-leipzig.de/en/download/Turkish and
  https://wortschatz.uni-leipzig.de/en/usage (anti-bot page);
  https://downloads.wortschatz-leipzig.de/corpora/ (403 Forbidden).
- UD Turkish-BOUN data files (GitHub 429).

Computed today [V computed]: counts, ranks and coverage from `tr_full.txt` (scripts in the
session scratchpad, not committed); `validate.py` on the revised map; the check that all 103
shared ids of `can-do.md` §2 are present.

Okiri documents [V-doc]: `docs/curriculum/tr.md` (map, sources and judgement calls);
`docs/curriculum/can-do.md`; `docs/curriculum/notes/README.md`; `docs/curriculum/README.md`;
`docs/languages/tr.md` (§2 frequency plan, §2.3 engine and casing, §6 sensitivity, S6, S7, S15,
S16); `docs/content-sources/by-language/slavic-greek-turkish.md` (Turkish section);
`docs/vocabulary-frequency-plan.md` §1; `ios/Okiri/Models/ConceptTaxonomy.swift` (concepts are
loaded as a per-language bundle by code; the French array is not extended).

Reference grammars (cited from memory, [I]): Göksel and Kerslake, *Turkish: A Comprehensive
Grammar* (2005); Lewis, *Turkish Grammar* (2000); Kornfilt, *Turkish* (1997); Zimmer and Orgun,
"Turkish", *JIPA* (1992); Lewis, *The Turkish Language Reform* (1999); TDK, *Yazım Kılavuzu*.
