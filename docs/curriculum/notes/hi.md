# Hindi (hi): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026, **revised by the resolver the
same day** after two AI reviews (`docs/curriculum/reviews/hi.md`: 28 findings, every one
resolved or logged). AI only: no native speaker,
Hindi linguist or Hindi teacher has reviewed these notes, and none is assumed or promised. Two
independent AI reviewer passes are the next step (`docs/curriculum/reviews/hi.md`, the
resolver's job). Written to the interim format of `docs/curriculum/notes/README.md`, which now
says it is superseded by `docs/languages/STANDARD.md`; migration to that standard is listed in
§5.

**Variety taught** (from the map, `docs/curriculum/hi.md` header): Standard Hindi as spoken in
Delhi and the north Indian cities (the Khari Boli-based standard), written in Devanagari in the
Central Hindi Directorate spelling standard. The spoken forms natives use are taught (ये and वो
for both numbers, -के for -कर, पर for लेकिन). Vocabulary from every layer (inherited,
Sanskrit-derived, Perso-Arabic, English) is normal Hindi; formal Sanskrit-derived doublets are a
register choice from B1. Hinglish is taught as a register: Hindi grammar carries the sentence,
English words natives use are accepted, and pure Hindi is never wrong. Regional Hindi, Urdu,
the poetic Urdu register and older literary Hindi are recognition only.

**What was verified today (9 December 2026):**
- the map validates after this session's 25 additions (`python3 docs/curriculum/validate.py
  docs/curriculum/hi.md`: 226 concepts, OK) [V computed], and all 103 shared ids of `can-do.md`
  §2 are in it [V computed];
- the wordfreq README licence section and its Hindi row in the language table; wordfreq 3.1.1's
  Hindi list loaded and measured [V; V computed], §4;
- the FrequencyWords README and LICENSE, and the Hindi 2018 file `content/2018/hi/hi_full.txt`
  (downloaded and measured) [V; V computed], §4;
- the Leipzig Corpora Collection's licence as declared in its own API description, and that
  nine Hindi corpus archives exist on the download host; the terms page itself returned an
  anti-bot page and was **not** read [V], §4;
- the Hugging Face licence metadata of `ai4bharat/IndicVoices` (and its Hindi split sizes),
  `ai4bharat/Shrutilipi`, `ai4bharat/sangraha`, `ai4bharat/Aksharantar` and
  `stanfordnlp/stanza-hi`; the IndicVoices card itself is gated and was **not** read [V], §4;
- the UD Hindi HDTB README licence line [V], §4;
- PyPI licence metadata of `indic-nlp-library` 0.92, `stanza` 1.15.1, `indic-transliteration`
  2.3.115, `ai4bharat-transliteration` 1.1.3 and `wordfreq` 3.1.1 [V], §4.

**Resolver checks today (9 December 2026):** the Central Hindi Directorate PDF downloaded and
its title page and §3.6.2 (anusvara and chandrabindu) read [V]; `curriculum-map.md` §8 and D6,
`ConceptTaxonomy.swift` (`recognitionOnlyIds`, line 640), `docs/languages/hi.md` §2.1 row 7
(COMI-LINGUA) and `non-latin-foundation.md` (nine common matras) read [V-doc]; `validate.py`
re-run after the edits (226 concepts, OK) [V computed].

**Evidence tags.** [V] read today at a source listed in §6; [V computed] computed today from a
named file; [V-doc] from another Okiri document (named); [I] my own knowledge, unchecked;
*(judgement)* a placement or policy choice. **In §2, every linguistic statement not tagged
otherwise is [I]**; the forms come from the map, whose forms are all [I]. No Hindi example
sentences appear in this file: only postpositions, endings, particles, function words,
citation forms, letters and transcription labels (`can-do.md` §3).

**Counts.** The map has **226** concepts (A1 71, A2 47, B1 42, B2 29, C1 21, C2 16) and §2 has
**226** notes blocks, one per id, grouped by level and then by category (grammar, vocabulary,
pronunciation, phrasing, register), in the order of the map's level bullets [V computed].

---

## §1 Completeness check

Checklist from `docs/curriculum/notes/README.md` §5. "added" marks a concept added to the map on
9 December 2026 (the map's "Revision (9 Dec 2026, session 8)" note).

### Grammar

| # | Area | Covered by | Note |
|---|---|---|---|
| G1 | Identity, description, existence, location | `copula-hona-present`, `core-postpositions-hi` (में, पर for location), `having-ke-paas`, added: `copula-past-tha` | होना covers identity, existence and location; no separate existential verb |
| G2 | Nominal marking | `noun-gender-hi`, `plurals-direct`, `oblique-case`, `possessive-ka-ke-ki`, `adjective-agreement-hi`, added: `core-postpositions-hi`, `differential-object-ko`, `vocative-case-hi` | Two genders, direct/oblique/vocative case, postpositions; no articles (definiteness through को and एक); no classifiers (N/A) |
| G3 | Pronouns, possessives, demonstratives, reflexives, pro-drop | `pronouns-hi`, `possessive-ka-ke-ki`, `demonstratives-hi`, `reflexive-apna`, added: `reflexive-khud-and-reciprocal`, `discourse-reference-hi` (dropped arguments) | Fused forms (मुझे, उसे) in `pronouns-hi`; pro-drop is common but less than in Korean or Japanese [I] |
| G4 | Verb agreement and person marking | `present-habitual`, `future-ga`, `past-intransitive`, `ergative-ne`, `adjective-agreement-hi` | Agreement is in gender and number (participles) and person (auxiliaries, future, subjunctive) |
| G5 | Present / non-past | `copula-hona-present`, `present-habitual`, `present-progressive` | |
| G6 | Past / perfective | `past-intransitive`, `ergative-ne`, `perfect-tenses`, `past-habitual-and-progressive`, added: `copula-past-tha` | |
| G7 | Future / intention | `future-ga`, `obligation-hai-padna-chahiye` (-ना है for plans), `ne-vaala-agent` (about to), `infinitive-want-chahna` | |
| G8 | Aspect | `present-habitual`, `present-progressive`, `perfect-tenses`, `compound-verbs-intro`, `compound-verb-choice`, `continuative-and-repetitive`, added: `inceptive-ne-lagna` | Compound verbs carry completive and directional nuance |
| G9 | Negation, negative pronouns, scope | `negation-nahin-na-mat`, added: `indefinites-koi-kuch`, `jab-tak-clauses` (expletive नहीं) | |
| G10 | Questions | `yes-no-questions-kya`, `question-words-hi`, `question-intonation`, `indirect-questions-and-ki`, added: `tag-and-softener-na` | Wh-words stay in place before the verb |
| G11 | Imperatives, requests, prohibitions, hortatives | `imperatives-three-levels` (re-described: the infinitive as instruction), `negation-nahin-na-mat` (मत), `subjunctive-basic` (let's), `polite-requests`, added: `tag-and-softener-na`, `permissive-ne-dena` | |
| G12 | Modality | `ability-sakna`, `infinitive-want-chahna`, `obligation-hai-padna-chahiye`, `presumptive-hoga`, `subjunctive-basic`, added: `skills-with-aana`, `manage-to-paana`, `permissive-ne-dena` | |
| G13 | Comparison | `comparison-se-zyada`, added: `equality-jaisa-jitna` | |
| G14 | Quantity | `numbers-1-to-100`, `numbers-time`, added: `large-numbers-lakh-crore`, `indefinites-koi-kuch` (कुछ, कोई with numbers), `approximative-sa` (बहुत-सा) | No classifiers (N/A) |
| G15 | Spatial relations, motion | `sov-and-postpositions`, `directions-vocab`, `compound-postpositions`, `oblique-infinitive-purpose` (going to do), added: `core-postpositions-hi` | |
| G16 | Time expressions | `numbers-time`, `days-months-seasons`, `time-clauses-jab-tab`, `participles-hua-te-hue` (-ते ही), `present-habitual` (frequency words हमेशा, अक्सर, कभी-कभी, रोज़; resolver), added: `duration-se-and-tak`, `jab-tak-clauses` | Frequency was missing until the resolver's pass (reviewer B5) |
| G17 | Coordination | A1: और, लेकिन, या pinned in `everyday-vocab` (resolver); A2: `everyday-connectors` (re-described: या, न … न), `conjunctive-kar` | A1 coordination was missing until the resolver's pass (reviewer B5) |
| G18 | Adverbial subordination | `time-clauses-jab-tab`, `cause-and-consequence`, `oblique-infinitive-purpose`, `subjunctive-and-mood-extended` (ताकि), `concession-and-opposition`, `conditionals-agar-to`, added: `jab-tak-clauses` | |
| G19 | Relative clauses | `relative-jo-vo-basic`, `participles-hua-te-hue`, `participial-written-syntax`, added: `relative-jis-jin-forms` | Correlative type |
| G20 | Complement clauses, reported speech, indirect questions | `reported-speech-ki`, `indirect-questions-and-ki`, `subjunctive-and-mood-extended` | |
| G21 | Conditionals | `conditionals-agar-to`, `counterfactual-conditionals`, `presumptive-and-contingent-past` | |
| G22 | Voice and valency | `passive-jana`, `passive-agent-dwara`, `causatives`, `double-causatives`, `dative-subjects-mujhe` (experiencer), added: `reflexive-khud-and-reciprocal` (reciprocal), `permissive-ne-dena` | No applicative (N/A) |
| G23 | Mood, evidentials | `subjunctive-basic`, `subjunctive-and-mood-extended`, `presumptive-hoga`, `presumptive-and-contingent-past` | No grammatical evidential; the presumptive is epistemic [I] |
| G24 | Non-finite forms | `infinitive-want-chahna`, `oblique-infinitive-purpose`, `conjunctive-kar`, `participles-hua-te-hue`, `ne-vaala-agent`, `compound-verbs-intro` (verb + verb, the serial-verb-like construction), added: `infinitive-agreement` | |
| G25 | Information structure | `sov-and-postpositions`, `emphatic-particles-hi-bhi-to`, added: `word-order-and-focus-hi` | |
| G26 | Word formation | `conjunct-verbs-karna-hona`, `word-building`, `tatsama-word-formation`, `ne-vaala-agent` (-वाला), `causatives`, added: `reduplication-and-echo-words`, `approximative-sa` | |
| G27 | Discourse and sentence-final particles | `emphatic-particles-hi-bhi-to`, `spoken-fillers`, `ji-and-respect-markers`, added: `tag-and-softener-na` | |
| G28 | Ellipsis, cohesion, reference | `written-cohesion`, `reformulating`, `argument-connectors`, added: `discourse-reference-hi` | |
| G29 | Honorific and politeness morphology | `tu-tum-aap`, `imperatives-three-levels`, `ji-and-respect-markers`, `respectful-plural-and-honorifics`, `polite-requests` | Grammaticalised in pronoun choice, verb agreement and imperative forms |
| G30 | Literary, archaic, formal-written grammar | `participial-written-syntax`, `formal-literary-syntax`, `literary-hindi-recognition`, `literary-and-journalistic-register` | |

### Pronunciation

| # | Area | Covered by | Note |
|---|---|---|---|
| P1 | Segments and hard contrasts | `aspiration-and-voicing`, `dental-and-retroflex`, `vowel-length-and-quality`, `nasal-vowels`, `retroflex-flaps`, `loanword-sounds`, added: `geminate-consonants` | |
| P2 | Stress, length, tone, pitch accent | `vowel-length-and-quality`, `phrase-stress-hi`, added: `geminate-consonants` (consonant length) | No tone; weak, weight-based word stress [I] |
| P3 | Connected speech | `schwa-deletion-in-speech`, `connected-speech-hi`, `vowel-reduction-fast-speech`, added: `h-coloured-vowels` | |
| P4 | Intonation | `question-intonation`, `phrase-stress-hi`, `expressive-intonation`, `prosody-for-precision` | |
| P5 | Script–sound mapping, reading aloud | The 14 `script-` concepts at A1, `script-rare-signs` and `script-devanagari-numerals` (A2), `alphabet-and-spelling-aloud`, `script-schwa-deletion` | Letter values that differ from the grid and breathy sonorants added to `script-varga-grid`, `script-common-conjuncts`, `script-matras` (resolver) |
| P6 | Regional accents | `standard-and-regional-sounds`, `regional-hindi-recognition`, `regional-accents` | |

### Vocabulary

| # | Area | Covered by | Note |
|---|---|---|---|
| V1 | Shared vocabulary ids | All 103 shared ids of `can-do.md` §2 are in the map [V computed] | |
| V2 | Cumulative lemma targets | Map § Vocabulary targets: ~1,000 / 2,000 / 3,000 / 5,000 / 7,500+ / 10,000+ | Rank bands in §4; English spans not counted |
| V3 | Word formation and collocation | `conjunct-verbs-karna-hona`, `verb-noun-collocations`, `word-building`, `tatsama-word-formation`, `register-doublets`, added: `reduplication-and-echo-words` | |
| V4 | Culture-bound vocabulary | `family-vocab` (both sides of the family), `food-drink-vocab`, `clothing-vocab`, added: `kinship-address-terms`, `festivals-and-religion-vocab`, `large-numbers-lakh-crore` | |

### Register

| # | Area | Covered by | Note |
|---|---|---|---|
| R1 | Address and politeness | `greetings-politeness`, `tu-tum-aap`, `ji-and-respect-markers`, `respectful-plural-and-honorifics`, `polite-requests`, added: `kinship-address-terms` | |
| R2 | Spoken vs written, online writing | `informal-messages`, `online-comments-and-replies`, `formal-register`, `professional-writing-register`, `news-hindi-register`, `online-tone-and-register` | Romanised Hindi chat included |
| R3 | Varieties and code-switching | `hinglish-everyday-register`, `english-loans-in-hindi`, `hinglish-register-choice`, `hinglish-social-varieties`, `register-switching`, `regional-hindi-recognition`, `urdu-poetic-register`, `hindi-urdu-continuum`, `social-meaning-of-variation` | |
| R4 | Strong language and taboo | `strong-language-awareness` | Recognition only; caste and community slurs are named as a category in its notes, never listed |

### Script and orthography

| # | Area | Covered by | Note |
|---|---|---|---|
| S1 | Script track | 14 `script-` concepts at A1, `script-rare-signs` and `script-devanagari-numerals` at A2, `alphabet-and-spelling-aloud`; the reading gate on `script-reading-fluency` | Filed as pronunciation (outside level-up, D8) |
| S2 | Typing and input | `script-keyboard-input`, `informal-messages` (romanised typing) | Devanagari keyboard, transliteration keyboard, romanised input |
| S3 | Reading aids and fading | Map § Reading aids; `script-reading-fluency` | Learner romanisation fades per akshara; tap-to-read stays |

### Hindi-specific needs beyond the checklist

- **Direct/oblique case and postpositions:** `oblique-case`, `core-postpositions-hi` (added),
  `compound-postpositions`, `possessive-ka-ke-ki`, `vocative-case-hi` (added).
- **Split ergativity (ने):** `ergative-ne`, `ergative-edge-cases`, `ergative-in-complex-verbs`,
  `infinitive-agreement` (added), `manage-to-paana` (added: a verb that blocks ने).
- **Experiencer (dative) subjects:** `dative-subjects-mujhe`, `having-ke-paas`,
  `lagna-constructions`, `skills-with-aana` (added), `obligation-hai-padna-chahiye`.
- **Compound and conjunct verbs** (the Hindi equivalent of serial verbs): `compound-verbs-intro`,
  `compound-verb-choice`, `conjunct-verbs-karna-hona`, `verb-noun-collocations`.
- **Correlative clauses:** `relative-jo-vo-basic`, `relative-jis-jin-forms` (added),
  `time-clauses-jab-tab`, `equality-jaisa-jitna` (added), `jab-tak-clauses` (added).
- **Differential object marking:** `differential-object-ko` (added).
- **Reduplication and echo words:** `reduplication-and-echo-words` (added), `approximative-sa`
  (added).
- **Three-level address and respectful plural:** `tu-tum-aap`, `imperatives-three-levels`,
  `respectful-plural-and-honorifics`, `kinship-address-terms` (added).
- **Vocabulary layers and register doublets:** `register-doublets`, `synonym-precision`,
  `tatsama-word-formation`, `urdu-poetic-register`, `connotation-and-nuance`.
- **Hinglish and romanised chat:** the seven Hinglish and register concepts under R3, and
  `informal-messages`.
- **Indian number system:** `large-numbers-lakh-crore` (added).
- **Schwa deletion and gemination in the script:** `script-schwa-deletion`,
  `schwa-deletion-in-speech`, `geminate-consonants` (added).
- **Not applicable:** lexical tone, noun classes beyond two genders, classifiers, articles,
  applicatives, grammatical evidentials, ideophones as a word class (Hindi has sound-symbolic
  echo and reduplicated forms, covered by `reduplication-and-echo-words`) [I].

---

## §2 Grammar and usage notes, per concept

**How to read the mastery and feed lines (added by the resolver, 9 December 2026).**
- **The mastery rule** (`curriculum-map.md` §8 [V-doc]): correct answers on **two different
  days**, both a recognition item and a recall item, and for grammar one productive use (typed,
  Say-it or a scene). A threshold in a block ("8/10", "85%") applies on each of the two days, with
  different items each day. Where a block names an outcome without a number, the default is 8/10
  recognition on day one, 8/10 recall on a later day, and for grammar one correct productive
  use. B1–C2 phrasing and register blocks that name a task carry a **Mastery evidence** line: a
  judge check that the learner's turn uses a frame from "Frame by label" and keeps the register
  boundary, C-level rubric ≥ 3 of 4, on two days.
- **Recognition-only concepts** (the map's list, `hi.md` § Proving content 1) are proved on
  recognition and comprehension only, never asked for in production.
- **Feed path** (owner decision D6: both paths must be able to level a learner up). Each
  grammar, phrasing and register block has a **Feed** line. The standard feed set is: a micro
  lesson of at least 3 recognition items; at least 2 concept-tagged recall quick checks shown
  on a later day; at least 3 Say-it lines with accepted variants; 1 Talk or Text scene prompt
  that names the concept as a target, with a correct-use check. Hindi constraints on every
  feed item: both learner genders accepted in Say-it lines (agreement follows the learner's
  gender setting, or either form without one); Hinglish and pure-Hindi variants accepted
  alternatives; romanised input only in chat-style scenes; both negated-present forms
  accepted. Recognition-only concepts use the recognition route only: micro lesson plus two
  later-day comprehension checks, with no Say-it or scene.
- **Pronunciation** (D8: outside level-up). Until phoneme scoring exists, pronunciation mastery
  is listening discrimination (the block's threshold on two days) plus a Say-it item scored on
  transcript identity only where the error changes the word. Production-quality criteria
  (breathiness, nasality, prosody) wait for phoneme scoring and are feedback only until then.
  Feed: Say-it lines that isolate the sound.

### A1

#### `sov-and-postpositions` · A1 · grammar
- **Form:** subject – object – verb; postpositions after the noun phrase (में, पर, से, को); auxiliaries (है, था) after the main verb.
- **Meaning and use:** the frame every A1 item fills. Order is flexible for focus (B2 `word-order-and-focus-hi`), but the verb-final default is what learners produce.
- **Typical errors:** en, es, fr, pt-BR speakers put the verb second and the relation word first; zh-Hans speakers keep verb–object order. Heritage learners usually have the order already.
- **Teach and test:** tile ordering with chunks; recognition that the relation word follows; mastery = verb-final order and postposition after the noun in 10 free items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `noun-gender-hi` · A1 · grammar
- **Form:** masculine and feminine; masculine -आ and feminine -ई as tendencies; many exceptions (consonant-final nouns of both genders; feminine -आ nouns form a sizeable Sanskrit-derived class, including all -ता abstracts, as in भाषा, कविता, सभा, and others such as हवा, दवा).
- **Meaning and use:** gender drives agreement on adjectives, possessives, participles and the future; every noun card carries it.
- **Typical errors:** en and zh-Hans learners ignore gender; es, fr, pt-BR learners transfer their own gender for the translation (wrong for many nouns); English loans get an unpredictable gender.
- **Teach and test:** gender shown by colour on every noun card; sorting drills; mastery = correct agreement with 50 frequent nouns, not gender recitation.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `plurals-direct` · A1 · grammar
- **Form:** masculine -आ → -ए; masculine consonant-final unchanged; feminine -ई → -इयाँ; feminine consonant-final → -एँ.
- **Meaning and use:** direct-case plural (subjects without ने, unmarked objects); plural also marks respect for one person (B1).
- **Typical errors:** adding -एँ to masculine nouns (all); forgetting the nasal in -इयाँ (spelling note only).
- **Teach and test:** four-cell table as a reveal card, then picture items; mastery = correct plural for unseen nouns of each class.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `oblique-case` · A1 · grammar
- **Form:** singular masculine -आ → -ए before a postposition; plural -ओं in all genders; consonant-final singulars unchanged; masculine -आ kinship and Sanskrit-derived nouns (पिता, चाचा, मामा, दादा, नाना, राजा, नेता) do not change in the singular (oblique plural still -ओं).
- **Meaning and use:** every noun followed by a postposition is oblique; the most frequent hidden rule in Hindi; learnt first with घर, कमरा, लड़का, दिन.
- **Typical errors:** leaving the direct form before a postposition (all learners, persistently); using -ओं in the direct plural; *चाचे for चाचा, *पिते for पिता (over-applying the rule).
- **Teach and test:** contrast cards direct vs oblique; fill the noun before में and को; mastery = 85% correct oblique forms in tile and typed items, including plural -ओं.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `pronouns-hi` · A1 · grammar
- **Form:** मैं, हम, तू, तुम, आप, यह/ये, वह/वो; oblique मुझ, तुझ, उस, इस, उन, इन; fused objects मुझे, तुझे, उसे, इसे, हमें, तुम्हें, उन्हें (म्ह and न्ह are breathy sonorants, read as one sound); हम for I in some regions and styles (recognised: it takes masculine plural agreement, also when the speaker is a woman); लोग as a plural (हम लोग, आप लोग).
- **Meaning and use:** third-person pronouns are demonstratives (near and far), not gendered; subject pronouns may be dropped when clear.
- **Typical errors:** looking for he/she (en, es, fr, pt-BR); writing मैं को for मुझे (all); zh-Hans learners leave pronouns uninflected.
- **Teach and test:** pronoun + को → fused form as a chunk table; recognition of हम for I in clips; mastery = correct fused forms in 10 production items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `copula-hona-present` · A1 · grammar
- **Form:** हूँ (मैं), है (तू, यह, वह), हो (तुम), हैं (हम, आप, ये, वो plural). In negated present tenses the auxiliary है/हैं is often dropped after नहीं (taught in `present-habitual` and `negation-nahin-na-mat`); the copula itself drops only in fixed chunks (पता नहीं, कोई बात नहीं).
- **Meaning and use:** identity, description, location and existence; the auxiliary of the present tenses.
- **Typical errors:** है with तुम or आप (all); omitting the copula at A1 (zh-Hans); dropping it everywhere after hearing casual negatives.
- **Teach and test:** subject–copula matching tiles; mastery = correct copula for all six pronouns in speaking and typing.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `possessive-ka-ke-ki` · A1 · grammar
- **Form:** का (masc sg direct), के (masc pl or oblique), की (fem); मेरा, तेरा, तुम्हारा, आपका, उसका, हमारा with the same three endings.
- **Meaning and use:** possession and most of English of; agrees with the possessed noun, not the owner.
- **Typical errors:** agreeing with the owner (es, fr, pt-BR possessive habits; en learners guess); का in front of an oblique head.
- **Teach and test:** owner–thing pictures with mixed genders; mastery = correct ending with possessed nouns of both genders in direct and oblique.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `adjective-agreement-hi` · A1 · grammar
- **Form:** -आ adjectives: -आ, -ए, -ई; invariable adjectives (सुंदर, लाल, ख़राब); feminine has no separate plural (-ई).
- **Meaning and use:** agreement in gender, number and case with the noun; the same pattern as participles, so it is taught before the habitual.
- **Typical errors:** -ईं plural on adjectives (overgeneralising verb forms); inflecting invariable adjectives.
- **Teach and test:** noun–adjective pairing tiles; mastery = correct forms in 20 mixed items including oblique.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `demonstratives-hi` · A1 · grammar
- **Form:** यह/ये near, वह/वो far; oblique इस/उस (sg), इन/उन (pl); place words यहाँ, वहाँ; spoken ये and वो for both numbers.
- **Meaning and use:** this/that and he/she/it/they; the spoken forms are the default taught, the written यह and वह for reading.
- **Typical errors:** reading यह as written instead of the spoken ये (heritage learners do the opposite in writing); missing the oblique before postpositions.
- **Teach and test:** near/far picture items; mastery = correct oblique before postpositions and reading both spellings.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `present-habitual` · A1 · grammar
- **Form:** stem + -ता/-ती/-ते + हूँ/है/हो/हैं; negative नहीं + participle, with or without the auxiliary (both correct; the auxiliary-less form is the common spoken one); frequency words हमेशा, अक्सर, कभी-कभी, रोज़ (G16).
- **Meaning and use:** habits, general truths, the simple present of English; also scheduled future in speech.
- **Typical errors:** participle agreeing with the object or not at all (en, zh-Hans); -ती with a male speaker (gender of the speaker matters); frequency word put at the end of the clause (en). Keeping or dropping the auxiliary after नहीं is never an error (map grading note 4).
- **Teach and test:** speaker-gender setting in onboarding; both genders accepted when unknown; mastery = correct participle and auxiliary for self and others.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `present-progressive` · A1 · grammar
- **Form:** stem + रहा/रही/रहे + auxiliary.
- **Meaning and use:** action in progress and near-future plans; contrasted with the habitual.
- **Typical errors:** using the progressive for habits (en speakers under "-ing" influence, pt-BR estar habit); adding -ता before रहा.
- **Teach and test:** contrast pairs habitual vs progressive with pictures; mastery = correct choice in 80% of context items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `future-ga` · A1 · grammar
- **Form:** subjunctive ending + -गा/-गे/-गी: -ऊँगा, -एगा, -ओगे, -एँगे; feminine -ऊँगी, -एगी, -ओगी, -एँगी; irregular होगा, लूँगा, दूँगा.
- **Meaning and use:** future and predictions; casual speech also uses the progressive or -ना है for plans.
- **Typical errors:** wrong person vowel (-एगा with मैं); forgetting gender in -गी.
- **Teach and test:** weekend-plan items; the कल check (tomorrow, with the future) sits here; mastery = correct future for all persons of three frequent verbs.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `past-intransitive` · A1 · grammar
- **Form:** perfective participle: -आ/-ए/-ई/-ईं; irregular गया, किया (A2), हुआ, लिया, दिया (A2 with ने).
- **Meaning and use:** completed motion and change with जाना, आना, पहुँचना, उठना, बैठना; agrees with the subject; the gateway to ने at A2.
- **Typical errors:** adding है (makes a perfect); regular *जाया for गया; feminine plural nasal missed.
- **Teach and test:** "where I went" items with intransitive verbs; the कल check (yesterday, with the past) sits here. **A1 chunk:** first-person मैंने + five to eight fixed perfectives (किया, खाया, देखा, लिया and the like) learnt whole and not analysed until A2 `ergative-ne`. Mastery = correct agreement for both genders, plus the chunks produced in a two-slot post (`simple-online-posts`).
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `negation-nahin-na-mat` · A1 · grammar
- **Form:** नहीं before the verb; मत with imperatives; न in subjunctive, in न … न and in tags (A2 `tag-and-softener-na`).
- **Meaning and use:** नहीं is the default; मत is direct and fine with तुम; न is softer.
- **Typical errors:** नहीं after the verb (en, es transfer of placement in some structures); मत with आप in formal contexts (sounds blunt); keeping है in casual negative habituals is not an error.
- **Teach and test:** sort sentences by negator (as labels); mastery = correct negator choice in imperative vs statement items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `yes-no-questions-kya` · A1 · grammar
- **Form:** क्या at the start, or no marker with rising intonation (`question-intonation`); statement order kept.
- **Meaning and use:** both forms are natural; क्या at the start does not mean what.
- **Typical errors:** reading initial क्या as what (all); inverting subject and verb (en, fr, es).
- **Teach and test:** listening items that separate the question क्या from what; mastery = correct interpretation in 9/10 audio items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `question-words-hi` · A1 · grammar
- **Form:** क्या, कौन, कहाँ, कब, क्यों, कैसे, कितना (agreeing: कितने, कितनी), कौन-सा; oblique किस, किन; किसका and किसको.
- **Meaning and use:** wh-in-situ before the verb; कितने का for prices is a frequent chunk.
- **Typical errors:** moving the question word to the front (en, es, fr, pt-BR); कौन for which instead of कौन-सा.
- **Teach and test:** answer-matching items; mastery = correct position and agreement of कितना.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `dative-subjects-mujhe` · A1 · grammar
- **Form:** experiencer + को (or fused मुझे, तुम्हें, उसे) + पसंद होना, पता होना, चाहिए, अच्छा लगना.
- **Meaning and use:** liking, needing, knowing and feeling; the verb agrees with the thing liked or needed, not the person.
- **Typical errors:** मैं + पसंद (all); agreeing the verb with the experiencer; es and pt-BR learners transfer gustar/gostar partially (positive for gustar).
- **Teach and test:** chunk first (four frames), then swap nouns; mastery = experiencer in को and agreement with the theme in free items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `having-ke-paas` · A1 · grammar
- **Form:** owner + के पास (मेरे पास) + है/हैं for things; possessive का/के/की for relatives and body parts; को for illnesses and feelings.
- **Meaning and use:** Hindi has no have verb; the choice of frame depends on what is possessed.
- **Typical errors:** looking for a have verb (all); के पास for relatives (en, es).
- **Teach and test:** three-frame sorting by possessed item. **A1 mastery is chunk-level** *(judgement, reviewer B7)*: recognition of the three frames plus formulaic first-person production (मेरे पास + thing); full control (other owners, negatives, past) is expected from A2 items that reuse it.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `imperatives-three-levels` · A1 · grammar
- **Form:** तू: bare stem; तुम: stem + -ओ; आप: stem + -इए (irregular दीजिए, लीजिए, कीजिए); -इएगा polite future (recognition); the infinitive -ना as a later or softer instruction (recognition).
- **Meaning and use:** the form must match the pronoun; learners produce the आप form by default.
- **Typical errors:** mixing levels in one request (all); bare stem to strangers (rude); irregular कीजिए missed.
- **Teach and test:** level-matching items with a set relationship; mastery = correct आप imperative of 15 frequent verbs; infinitive imperative recognised in audio.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `ability-sakna` · A1 · grammar
- **Form:** stem + सकना, which carries the tense (सकता हूँ, सका, सकूँगा).
- **Meaning and use:** can and may; permission questions; the past सका with no ने.
- **Typical errors:** infinitive before सकना (*जाना सकता) (all); ने with सका.
- **Teach and test:** stem extraction then tiles; contrast with `skills-with-aana`. **A1 mastery is chunk-level** (B7): recognition in present and future plus formulaic first-person production (stem + सकता/सकती हूँ, question with सकते हैं); the past सका and full paradigm from A2 items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `infinitive-want-chahna` · A1 · grammar
- **Form:** infinitive (-ना) + चाहना in the habitual; noun + चाहिए is the more common way to want a thing (`dative-subjects-mujhe`).
- **Meaning and use:** wanting to do; with a noun, चाहना can sound like longing (register note).
- **Typical errors:** stem instead of infinitive (*जा चाहता); using चाहना for things where चाहिए is natural.
- **Teach and test:** contrast चाहिए (thing) vs -ना चाहना (action). **A1 mastery is chunk-level** (B7): correct frame choice in 8/10 recognition items, and first-person -ना चाहता/चाहती हूँ produced; other persons from A2.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `copula-past-tha` · A1 · grammar
- **Form:** था (masc sg), थे (masc pl, respect), थी (fem sg), थीं (fem pl); negative नहीं था.
- **Meaning and use:** was, were, there was; later the past auxiliary of -ता था, -रहा था and perfect forms (A2).
- **Typical errors:** looking for person endings as in हूँ and हैं, or adding हूँ after था; the nasal of थीं missed; heritage learners often fine.
- **Teach and test:** "where I was" and "how it was" items; mastery = correct gender and number agreement in production.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `core-postpositions-hi` · A1 · grammar
- **Form:** में, पर (spoken पे), से, तक, को after the oblique; fused pronoun forms (मुझसे, उसमें, आपको).
- **Meaning and use:** में in; पर on, at; से from, with, by, since, than; तक up to and until; को to, for, the experiencer and definite objects (A2 `differential-object-ko`).
- **Typical errors:** one-to-one mapping with English prepositions (से covers six English words); पर for in a vehicle (natives use में); forgetting the oblique.
- **Teach and test:** picture-to-postposition items, one use at a time; mastery = 85% correct choice among the five in context.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `skills-with-aana` · A1 · grammar
- **Form:** person + को (मुझे, आपको) + skill or language + आना agreeing with the skill (आता, आती, आते).
- **Meaning and use:** knowing a language, cooking, driving; the natural answer to whether someone speaks Hindi; सकना is about ability on an occasion.
- **Typical errors:** मैं + आता (all); using सकना or जानना for languages where natives use आना (en, es, fr).
- **Teach and test:** chunk first, then swap skills of both genders (हिंदी is feminine). **A1 mastery is chunk-level** (B7): recognition of the frame plus first-person production (मुझे + skill + आता/आती है) with feminine and masculine skills; other persons and the negative from A2.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** the core people, objects and daily-life words outside the topic sets; function words and pronouns are pinned by hand (brief §2.2), including the A1 connectors और, लेकिन, या (G17).
- **Size and band:** ~400 lemmas from ranks 1–1,000 of the §4 list, after the topic sets take theirs.
- **Each entry carries:** Devanagari, learner romanisation, gender for nouns, plural class, oblique-invariant flag where it applies, register layer (everyday, Sanskrit-derived, Perso-Arabic, English), audio.
- **Teach and test:** tap-to-learn plus spaced review; English loans natives use are accepted and labelled; mastery = recognition in audio and Devanagari, recall for the top 300.

#### `numbers-1-to-100` · A1 · vocabulary
- **Scope:** every number to 100, each irregular (उन- for 19–79, built on the next ten: उनतीस, उनतालीस; 89 नवासी and 99 निन्यानवे are irregular); English numbers accepted for prices, times and phone numbers.
- **Size and band:** 100 items, staged by tens, with 1–20, the tens and 25, 50, 75 first.
- **Each entry carries:** Devanagari spelling, digit, audio, the English equivalent natives use.
- **Teach and test:** listening first (prices, platforms); recall typed as digits; mastery = 90% listening accuracy on random numbers; production of the full set is not required at A1 *(judgement)*.

#### `numbers-time` · A1 · vocabulary
- **Scope:** rupees and paise, बजे for o'clock, साढ़े (half past), सवा (quarter past), पौने (quarter to), डेढ़ and ढाई for 1:30 and 2:30, dates, कल for both yesterday and tomorrow, परसों.
- **Size and band:** ~40 items, all in the top 2,000.
- **Each entry carries:** the clock value as a picture, audio, and the English time natives often use instead.
- **Teach and test:** clock faces and price tags; mastery = correct time and price in listening. कल is taught here as one word; the yesterday/tomorrow check needs tense and sits in `past-intransitive` and `future-ga`.

#### `family-vocab` · A1 · vocabulary
- **Scope:** parents, siblings, children; father's side (दादा, दादी, चाचा, चाची, बुआ) and mother's side (नाना, नानी, मामा, मामी, मौसी); भाई and बहन also for cousins.
- **Size and band:** ~30 lemmas; the side distinction is the point.
- **Each entry carries:** a family-tree position, gender, the respectful plural use, and an oblique-invariant flag for -आ kin terms (चाचा, मामा, दादा, नाना, पिता do not take -ए).
- **Teach and test:** family-tree items; mastery = correct term for each side; cousin usage recognised.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** roti, rice, dal, sabzi, chai, water, sweets, fruit; vegetarian defaults and asking about meat and egg; many dish names are proper names.
- **Size and band:** ~60 lemmas, ranks to 3,000 allowed for dish words (off-band flagged).
- **Each entry carries:** gender, countability (दाल is uncountable), audio.
- **Teach and test:** menu and market items; mastery = ordering and asking in role play.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, kitchen items, घर and मकान (home vs building).
- **Size and band:** ~40 lemmas.
- **Each entry carries:** gender, oblique form for location (the -ए oblique before में).
- **Teach and test:** room pictures with में and पर; mastery = location phrases with oblique nouns.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** लाल, नीला, हरा, पीला, काला, सफ़ेद, भूरा, गुलाबी, नारंगी; which agree (-आ) and which do not.
- **Size and band:** ~12 lemmas.
- **Each entry carries:** agreement class.
- **Teach and test:** colour + noun of both genders; mastery = correct agreement for नीला and पीला with feminine nouns.

#### `body-vocab` · A1 · vocabulary
- **Scope:** head, stomach, hands, feet, eyes, teeth, back; pain with दर्द होना and को.
- **Size and band:** ~30 lemmas.
- **Each entry carries:** gender, the possessive frame (मेरा or मेरी agreeing with the body part).
- **Teach and test:** pointing items and a pharmacy role play; mastery = saying where it hurts.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** कुर्ता, साड़ी, सलवार, दुपट्टा and Western clothes, mostly English words (शर्ट, जींस); पहनना.
- **Size and band:** ~25 lemmas.
- **Each entry carries:** gender (English loans have assigned gender), plural.
- **Teach and test:** picture naming; mastery = describe what someone wears with colours.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** गर्मी, सर्दी/ठंड, बारिश, धूप, the monsoon; feelings of heat and cold with को and लगना.
- **Size and band:** ~20 lemmas.
- **Each entry carries:** gender, the frame (बारिश होना).
- **Teach and test:** weather pictures; mastery = describe today's weather and how it feels.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** बाज़ार, दुकान, स्टेशन, अस्पताल, मंदिर, मस्जिद, गुरुद्वारा, school, bank; many English words.
- **Size and band:** ~40 lemmas.
- **Each entry carries:** gender, oblique, whether English or Hindi is the usual word.
- **Teach and test:** map items with में and पर; mastery = name and locate 20 places.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** दाएँ, बाएँ, सीधे, आगे, पीछे, पास, दूर; compound postpositions के पास, के सामने, के पीछे as A1 chunks (analysed in A2 `compound-postpositions`); route-giving uses the आप imperative (prerequisite `imperatives-three-levels`).
- **Size and band:** ~20 items.
- **Each entry carries:** whether it needs के.
- **Teach and test:** route-following audio; mastery = give and follow a three-step route.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** jobs, many said in English (doctor, teacher, engineer), with Hindi words where common (दुकानदार, किसान, ड्राइवर as loan).
- **Size and band:** ~30 lemmas.
- **Each entry carries:** gender behaviour (most English job words are used for both genders).
- **Teach and test:** self-introduction items; mastery = say and ask what someone does.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** days (सोमवार to रविवार, with इतवार recognised), Gregorian months as used in daily life, the seasons (गर्मी, बरसात, सर्दी); the Hindu calendar months recognised only.
- **Size and band:** ~30 items.
- **Each entry carries:** gender, the postposition used (को with days).
- **Teach and test:** calendar items; mastery = schedule questions answered with day and date.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** बड़ा, छोटा, अच्छा, बुरा, नया, पुराना, गरम, ठंडा, आसान, मुश्किल and their opposites.
- **Size and band:** ~50 lemmas, ranks 1–1,500.
- **Each entry carries:** agreement class (-आ or invariable).
- **Teach and test:** opposites pairs; mastery = correct agreement in description items.

#### `common-verbs` · A1 · vocabulary
- **Scope:** the most frequent verbs as infinitives (होना, करना, जाना, आना, देना, लेना, खाना, पीना, देखना, बोलना); transitivity marked for later ने.
- **Size and band:** ~60 verbs, ranks 1–1,000.
- **Each entry carries:** infinitive, stem, transitivity, irregular perfective (गया, किया, दिया, लिया), whether it takes ने.
- **Teach and test:** stem extraction and conjugation tiles; mastery = habitual and future forms of 30 verbs.

#### `script-devanagari-basics` · A1 · pronunciation
- **Contrast:** the abugida idea: consonant letters carry an inherent a; matras replace it; the headline joins letters in a word; the danda (।) ends a sentence.
- **Scoring:** recognition only (tap the akshara, read the syllable); no audio scoring needed.
- **Minimal-pair families:** consonant with and without a matra (क / का / कि as labels).
- **Teach and test:** one-screen explainer then akshara builder; mastery = two correct recognition items per idea; part of the reading gate.

#### `script-vowel-letters` · A1 · pronunciation
- **Contrast:** short/long pairs अ/आ, इ/ई, उ/ऊ; ए, ऐ, ओ, औ (all long); ऋ recognised only, said ri.
- **Scoring:** recognition and read-aloud; long/short scored weakly by transcript where it changes the word.
- **Minimal-pair families:** short vs long initial vowel words.
- **Teach and test:** letter-sound matching; mastery = two correct recognition items per letter.

#### `script-matras` · A1 · pronunciation
- **Contrast:** the nine common matras ा ि ी ु ू े ै ो ौ, the count `non-latin-foundation.md` uses [V-doc], plus ृ as a tenth, less frequent sign taught for recognition and read [rɪ] (कृपया, A2 `polite-requests`); ि written before the consonant but read after it; ु ू under the letter, with the special shapes of रु and रू.
- **Scoring:** recognition and building items.
- **Minimal-pair families:** ि vs ी, ु vs ू on the same consonant.
- **Teach and test:** matra builder card (`build` type in `non-latin-foundation.md` [V-doc]); mastery = two correct items per matra.

#### `script-consonants-core` · A1 · pronunciation
- **Contrast:** the frequency sets: क र न म ह स त ल, then ज प ब य व द ग, then the rest.
- **Scoring:** recognition; each letter learnt in a real frequent word.
- **Minimal-pair families:** none at this step; sound contrasts are in the varga grid.
- **Teach and test:** sound first, then shape; mastery = two correct recognition items per letter.

#### `script-varga-grid` · A1 · pronunciation
- **Contrast:** the five rows (velar, palatal, retroflex, dental, labial) and the columns (voiceless, aspirated, voiced, breathy voiced, nasal). Hindi values that differ from the grid: ष said like श; ण often said n; ङ and ञ occur only before a stop of their row (§3 gap 4).
- **Scoring:** recognition of row and column; the sound contrasts are scored in `aspiration-and-voicing` and `dental-and-retroflex`.
- **Minimal-pair families:** column contrasts within a row.
- **Teach and test:** grid card with audio per cell; mastery = place 20 letters on the grid.

#### `script-confusable-letters` · A1 · pronunciation
- **Contrast:** घ/ध, ब/व, म/भ, प/ष/य, ख against र+व, ड/ड़; and the sound-alike families.
- **Scoring:** recognition in minimal pairs.
- **Minimal-pair families:** the look-alike pairs above, shown in real words.
- **Teach and test:** `confusable` card [V-doc: `non-latin-foundation.md`]; mastery = 90% on mixed look-alike items.

#### `script-schwa-deletion` · A1 · pronunciation
- **Contrast:** written inherent a that is not said: word-final usually, but kept after some final clusters (the -त्र, -क्य type: मित्र, पत्र, वाक्य) and in monosyllables (न); medial in the VC_CV environment (Ohala's rule) [I].
- **Scoring:** read-aloud items scored by the recogniser on word identity; the schwa itself needs phoneme scoring later.
- **Minimal-pair families:** two- and three-syllable words read with and without the medial a (labels in the card only).
- **Teach and test:** `reveal` card showing spelling vs said syllables, with the final-cluster exception class as its own card; those words also go into the romanisation exception lexicon `non-latin-foundation.md` plans [V-doc]; mastery = correct reading of 20 words with medial deletion and 5 with a kept final a.

#### `script-nasal-marks` · A1 · pronunciation
- **Contrast:** anusvara (ं) for a nasal consonant before a consonant (हिंदी), and, in the standard itself, for a nasal vowel whose vowel sign rises above the headline (में, मैं, हैं, नहीं: "to save space", CHD §3.6.2.5 (ख) [V, read 9 Dec 2026]); chandrabindu (ँ) for other nasal vowels (हाँ, आँख, यहाँ, and feminine plurals -याँ, -एँ); much print also uses the dot where chandrabindu is standard.
- **Scoring:** recognition; answers with the dot for chandrabindu accepted (normaliser, `non-latin-foundation.md` §7.2 [V-doc]); chandrabindu with an above-headline sign is flagged as non-standard but not failed. Learners are told that में and हैं are the standard spellings, not sloppy ones.
- **Minimal-pair families:** oral vs nasal vowel words (`nasal-vowels`).
- **Teach and test:** spot-the-nasal items; mastery = reading हाँ, मैं, में, हैं, हिंदी correctly.

#### `script-common-conjuncts` · A1 · pronunciation
- **Contrast:** half forms, stacked forms and the virama; the 20 most frequent clusters only (क्य, स्त, प्र, त्र, क्ष, ज्ञ and the like); doubled letters for geminates. Readings that differ from the parts: क्ष read kʃ, ज्ञ read gy (not j + ñ). म्ह, न्ह, ल्ह are read as one breathy sonorant (तुम्हें, उन्हें, कुल्हाड़ी), not as n + a separate h.
- **Scoring:** recognition and read-aloud.
- **Minimal-pair families:** cluster vs schwa-separated spellings.
- **Teach and test:** conjunct builder card; mastery = two correct items per conjunct in the set.

#### `script-r-forms` · A1 · pronunciation
- **Contrast:** reph (र् on top of the next consonant), rakar (stroke under the consonant), the special रु and रू shapes.
- **Scoring:** recognition.
- **Minimal-pair families:** reph vs rakar placement in frequent words.
- **Teach and test:** build-and-read items; mastery = correct reading of 10 frequent r-cluster words.

#### `script-nuqta-letters` · A1 · pronunciation
- **Contrast:** ड़ ढ़ (native flaps, dot required) against ज़ फ़ क़ ख़ ग़ (loan sounds, dot optional for learners).
- **Scoring:** spelling tolerance as the normaliser: strip nukta except after ड and ढ (`non-latin-foundation.md` §7.2 [V-doc]).
- **Minimal-pair families:** ड/ड़ and ढ/ढ़ in real words.
- **Teach and test:** flaps traced, loan letters recognised; mastery = ड़ and ढ़ never dropped in typing items.

#### `script-handwriting-strokes` · A1 · pronunciation
- **Contrast:** stroke order and direction; headline last.
- **Scoring:** tracing checker (`headlineLast` rule [V-doc: `non-latin-foundation.md`]); exact order only for the matras.
- **Minimal-pair families:** none.
- **Teach and test:** finger tracing for the vowels, 31 consonants, ड़ ढ़ and 20 conjuncts; mastery = each traced twice with direction correct.

#### `script-keyboard-input` · A1 · pronunciation
- **Contrast:** Devanagari keyboard, transliteration keyboard and romanised typing.
- **Scoring:** typed answers through the normaliser; romanised answers accepted in chat tasks.
- **Minimal-pair families:** none.
- **Teach and test:** guided typing of 20 words; mastery = typing a short message in Devanagari with either keyboard.

#### `script-reading-fluency` · A1 · pronunciation
- **Contrast:** decoding at speed without romanisation; the reading gate.
- **Scoring:** timed recognition of words, signs and captions; aids switch off when passed.
- **Minimal-pair families:** none.
- **Teach and test:** gate test of real signs, menus and caption lines (single words and labels); mastery = passing the gate; A1 cannot complete without it.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** the traditional order (vowels, then the varga rows), letter names, spelling a name by akshara, writing foreign names in Devanagari.
- **Scoring:** recognition and dictation.
- **Minimal-pair families:** none.
- **Teach and test:** spell-your-name item; mastery = writing own name and city in Devanagari.

#### `aspiration-and-voicing` · A1 · pronunciation
- **Contrast:** four-way stops (voiceless, voiceless aspirated, voiced, breathy voiced) at five places; breathy voice also occurs on sonorants (म्ह, न्ह, ल्ह; §3), recognised here.
- **Scoring:** transcript-only today where the wrong stop yields another word; phoneme scoring later (MMS or Omnilingual, brief §4 [V-doc]).
- **Minimal-pair families:** the काल/खाल/गाल family and its parallels at other places.
- **Teach and test:** listening discrimination first, then repetition; mastery = 85% discrimination; production scored once the card exists.

#### `dental-and-retroflex` · A1 · pronunciation
- **Contrast:** dental त थ द ध against retroflex ट ठ ड ढ.
- **Scoring:** transcript-only where it changes the word; phoneme scoring later.
- **Minimal-pair families:** dental vs retroflex initial in frequent words.
- **Teach and test:** tongue-position video; discrimination items; mastery = 80% discrimination; en speakers' alveolar t heard as retroflex is accepted at A1 with a note *(judgement)*.

#### `vowel-length-and-quality` · A1 · pronunciation
- **Contrast:** short vs long pairs differing in quality (ɪ/iː, ʊ/uː, ə/aː); ऐ and औ as monophthongs.
- **Scoring:** transcript where the word changes; otherwise feedback only.
- **Minimal-pair families:** the दिन/दीन type.
- **Teach and test:** discrimination then repetition; mastery = 80% discrimination.

#### `nasal-vowels` · A1 · pronunciation
- **Contrast:** oral vs nasal vowels in frequent words (हाँ, मैं, में, हैं, नहीं).
- **Scoring:** feedback only (recognisers rarely change the word).
- **Minimal-pair families:** है/हैं, सास/साँस, पूछ/पूँछ, and हंस/हँस (the pair CHD §3.6.2.3 itself gives [V]); the contrast is robust for long vowels, marginal for short ones.
- **Teach and test:** listening first; mastery = recognition of the nasal plural auxiliary हैं in audio.

#### `question-intonation` · A1 · pronunciation
- **Contrast:** final rise on yes/no questions with or without क्या; wh-questions fall.
- **Scoring:** feedback only.
- **Minimal-pair families:** the same words as statement and question (audio only).
- **Teach and test:** statement or question? listening items; mastery = 90% identification.

#### `geminate-consonants` · A1 · pronunciation
- **Contrast:** short vs long consonant (written as a doubled conjunct): the पता/पत्ता and बचा/बच्चा families.
- **Scoring:** transcript where the word changes; duration scoring later.
- **Minimal-pair families:** single vs double medial consonant.
- **Teach and test:** reveal the doubled letter, then hold-the-consonant repetition; mastery = 80% discrimination in audio.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings; Indian small talk asks early about family, marriage, work and where you live.
- **Frame by label:** name with मेरा नाम + है; origin with से; job with the copula; the expected questions recognised.
- **Register boundary:** आप forms throughout; personal questions are normal and can be answered briefly.
- **Teach and test:** guided role play; mastery = a five-part self-introduction and answers to the four common questions.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, films, cricket, music.
- **Frame by label:** पसंद होना with को; अच्छा लगना as an unanalysed A1 chunk (analysed in A2 `lagna-constructions`); भी for me too; नहीं for not.
- **Register boundary:** neutral; English words natives use for hobbies accepted.
- **Teach and test:** preference survey items; mastery = three likes and one dislike with the dative frame.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `everyday-transactions` · A1 · phrasing
- **Situation:** shop, market, auto-rickshaw, chai stall; UPI or cash.
- **Frame by label:** कितने का, दीजिए, the price in rupees, polite bargaining with थोड़ा कम; भैया and दीदी as address.
- **Register boundary:** आप and kin-term address; bargaining is normal at markets, not in fixed-price shops.
- **Teach and test:** role plays with listening for prices; mastery = complete a purchase and an auto fare negotiation.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `simple-online-posts` · A1 · phrasing
- **Situation:** a short post or comment about what you did or liked.
- **Frame by label:** past intransitive, मैंने + a few fixed perfectives as chunks, पसंद, बहुत अच्छा; emoji; romanised Hindi accepted. Form filling: the field labels नाम, शहर, पता, फ़ोन नंबर.
- **Register boundary:** informal; Devanagari or romanised both accepted.
- **Teach and test:** guided post with two slots; mastery = a two-line post with correct agreement, one line using a मैंने chunk (no analysis of ने required), and a simple form filled with the right field content in 4/4 fields, on two days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a platform number, time, price or name from a sign or announcement.
- **Frame by label:** numbers and times; बजे; प्लेटफ़ॉर्म नंबर as a chunk; who has the ticket or key with के पास (the reason for the `having-ke-paas` prerequisite); inviting others to add something with आप + -इए imperative or a क्या question (labels).
- **Register boundary:** neutral.
- **Teach and test:** listen to a short announcement, type the fact; mastery = 9/10 facts correct, plus one invitation frame chosen correctly in 2/2 group-chat items.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `greetings-politeness` · A1 · register
- **Situation:** greeting and leave-taking by community and setting: नमस्ते and नमस्कार, आदाब, सत श्री अकाल recognised; thanks and sorry (often English in cities; धन्यवाद and शुक्रिया).
- **Frame by label:** greeting words with जी; the joined-hands gesture.
- **Register boundary:** नमस्ते is safe everywhere; community greetings are recognised and answered in kind, never imposed *(judgement)*.
- **Teach and test:** situation-to-greeting matching; mastery = an appropriate greeting and thanks in three settings.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `tu-tum-aap` · A1 · register
- **Situation:** choosing the pronoun and verb form for strangers, elders, friends and children.
- **Frame by label:** आप default; तुम for friends and equals; तू intimate or rude; agreement and imperative follow.
- **Register boundary:** learners use आप by default; तू is recognised, produced only in tasks that set intimacy.
- **Teach and test:** relationship-setting items; mastery = consistent level within a turn.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `ji-and-respect-markers` · A1 · register
- **Situation:** showing respect to elders, seniors and strangers.
- **Frame by label:** name or title + जी; हाँ जी and जी हाँ; plural agreement for one respected person.
- **Register boundary:** जी is warm and safe; plural agreement is produced from B1 (`respectful-plural-and-honorifics`).
- **Teach and test:** reply-choice items; mastery = जी used with names and in answers to elders.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `hinglish-everyday-register` · A1 · register
- **Situation:** everyday urban speech mixing English words into Hindi grammar.
- **Frame by label:** English nouns and verbs inside the Hindi frame (English verb + करना at A2).
- **Register boundary:** mixing is normal in cities and online; pure Hindi is never marked wrong; heavy English in formal tasks is flagged from B1. Hindi and Urdu share one spoken base, so everyday Perso-Arabic words (ज़रूर, शायद, दिल) are ordinary Hindi, not Urdu insertions; formal Urdu is C2 `hindi-urdu-continuum`.
- **Teach and test:** recognition of English spans in captions; mastery = accepting both a Hinglish and a Hindi answer as right.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `kinship-address-terms` · A1 · register
- **Situation:** addressing a shopkeeper, driver, waiter, older woman or child.
- **Frame by label:** भैया, दीदी, अंकल, आंटी, बेटा (to a child), title + जी.
- **Register boundary:** choose by age and gender; अंकल and आंटी for older people in cities; using a bare name or "hey" to a stranger sounds rude [I].
- **Teach and test:** picture-to-address items; mastery = appropriate term in five service situations.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

### A2

#### `ergative-ne` · A2 · grammar
- **Form:** subject + ने with transitive perfective verbs; verb agrees with an unmarked object; masculine singular default when the object has को; pronoun forms मैंने, तुमने, उसने, उन्होंने.
- **Meaning and use:** the core of the past in Hindi; intransitive verbs do not take ने (a few bodily-action verbs are exceptions, B1 `ergative-edge-cases`); the मैंने chunks of A1 are analysed here.
- **Typical errors:** ने with intransitives, missing ने with transitives, agreement with the subject (all; the most persistent error for en, es, fr, pt-BR, zh-Hans); heritage learners often drop ने.
- **Teach and test:** transitivity sort first, then agreement tiles; mastery = 85% correct ने and agreement over 20 mixed past items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `past-habitual-and-progressive` · A2 · grammar
- **Form:** -ता था (used to), -रहा था (was doing).
- **Meaning and use:** childhood habits and background in stories.
- **Typical errors:** using the simple past for used to (all); ने with -ता था (none needed).
- **Teach and test:** "when I was small" items; mastery = correct choice of habitual vs progressive past.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `perfect-tenses` · A2 · grammar
- **Form:** perfective + है (present perfect), + था (past perfect); ने rules apply.
- **Meaning and use:** experience and relevance; in speech the simple past often replaces the present perfect.
- **Typical errors:** forcing English present-perfect uses into Hindi (all); missing ने in the perfect. The simple past where English has a perfect is natural and accepted.
- **Teach and test:** recognition first; mastery = correct ने and agreement in perfect forms.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `compound-verbs-intro` · A2 · grammar
- **Form:** main verb stem + light verb (जाना, लेना, देना, बैठना, डालना), the light verb inflected.
- **Meaning and use:** completion, suddenness, benefit to self (लेना) or others (देना); very frequent in perfective and imperative speech.
- **Typical errors:** overusing them in negatives (natives rarely use them there); ने rules with लेना/देना vs जाना.
- **Teach and test:** chunk-first (the 15 most frequent compounds); mastery = recognition of the light verb's nuance and use of 10 compounds.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `conjunct-verbs-karna-hona` · A2 · grammar
- **Form:** noun or adjective + करना (transitive) or होना (intransitive); English verb + करना.
- **Meaning and use:** the productive verb-making pattern; the noun may control agreement with ने.
- **Typical errors:** wrong transitivity pair (करना vs होना); treating the noun as an object with को.
- **Teach and test:** pair cards (शुरू करना/होना); mastery = correct pair choice in 15 items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `obligation-hai-padna-chahiye` · A2 · grammar
- **Form:** को + infinitive + है (plan, duty), + पड़ना (compulsion), + चाहिए (should).
- **Meaning and use:** must, have to, should; very frequent in daily planning.
- **Typical errors:** nominative subject (all); पड़ना for mild duty.
- **Teach and test:** three-way meaning sort; mastery = correct frame in context items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `subjunctive-basic` · A2 · grammar
- **Form:** -ऊँ, -ए, -ओ, -एँ.
- **Meaning and use:** suggestions (let's), permission questions (shall I), wishes, after शायद.
- **Typical errors:** using the future instead (all); missing the nasal in -एँ.
- **Teach and test:** offer and suggestion items; mastery = correct subjunctive in 8/10 suggestions.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `conjunctive-kar` · A2 · grammar
- **Form:** stem + -कर (written), -के (spoken); irregular करके.
- **Meaning and use:** having done X, then Y; also manner.
- **Typical errors:** inflecting the first verb fully plus और (en, es); *करकर.
- **Teach and test:** two-picture sequence items; mastery = correct -के chains.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `compound-postpositions` · A2 · grammar
- **Form:** के/की + second element: के बाद, से पहले, के लिए, के साथ, के बारे में, की तरह, के बिना, के अंदर, के ऊपर.
- **Meaning and use:** after, before, for, with, about, like, without; with pronouns fused (मेरे लिए, आपके साथ).
- **Typical errors:** का instead of के (all); missing the oblique; की तरह gender of की.
- **Teach and test:** set-by-set; mastery = 85% correct in gap items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `comparison-se-zyada` · A2 · grammar
- **Form:** X + से + (ज़्यादा/कम) + adjective; सबसे for superlative.
- **Meaning and use:** comparison without a comparative ending.
- **Typical errors:** looking for -er forms (en); ज़्यादा alone without से.
- **Teach and test:** comparison of pictures; mastery = correct से frame and सबसे.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `relative-jo-vo-basic` · A2 · grammar
- **Form:** जो … वो (correlative); spoken जो after the noun.
- **Meaning and use:** the one who/which; the correlative is the native pattern.
- **Typical errors:** English-like relative after the noun without the correlative (accepted in speech); missing वो.
- **Teach and test:** joining two clauses with tiles; mastery = correct correlative in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `reflexive-apna` · A2 · grammar
- **Form:** अपना/अपने/अपनी agreeing like का.
- **Meaning and use:** own; replaces मेरा, उसका when the owner is the subject.
- **Typical errors:** उसका where अपना is required (all; changes the meaning to someone else's); अपना with a non-subject owner.
- **Teach and test:** co-reference pictures; mastery = correct अपना/उसका choice.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `lagna-constructions` · A2 · grammar
- **Form:** को + लगना for opinions, feelings (भूख, प्यास, डर), and time taken (समय लगना).
- **Meaning and use:** one of the most frequent verbs; agreement with the feeling or time.
- **Typical errors:** nominative subject (all); confusion with -ने लगना (`inceptive-ne-lagna`).
- **Teach and test:** use-type sort; mastery = correct frame for opinion, hunger and duration.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `emphatic-particles-hi-bhi-to` · A2 · grammar
- **Form:** ही (only, exactly), भी (also, even), तो (as for, contrast, then); fusions यही, वही, अभी, तभी.
- **Meaning and use:** position changes meaning; very frequent in speech.
- **Typical errors:** placing them before the word they modify (en, es); overusing तो.
- **Teach and test:** position-meaning items with audio; mastery = correct reading of scope in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `time-clauses-jab-tab` · A2 · grammar
- **Form:** जब … तब; spoken जब … तो.
- **Meaning and use:** when-clauses; correlative order.
- **Typical errors:** omitting तब/तो (accepted in speech); using कब for when in statements (en).
- **Teach and test:** joining two events; mastery = correct जब not कब.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `oblique-infinitive-purpose` · A2 · grammar
- **Form:** -ने (oblique infinitive) + जाना/आना; -ने के लिए for purpose.
- **Meaning and use:** going to do; in order to.
- **Typical errors:** -ना before जाना (all).
- **Teach and test:** destination-purpose items; mastery = correct -ने form.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `differential-object-ko` · A2 · grammar
- **Form:** को on human and definite or specific objects; no को on indefinite inanimate objects; एक for specific indefinites.
- **Meaning and use:** the nearest thing Hindi has to articles; with ने, a को object leaves the verb masculine singular.
- **Typical errors:** को on every object (overgeneralising), or never (en, zh-Hans); es speakers transfer personal "a" (helpful for humans).
- **Teach and test:** human/thing and specific/any sorting; mastery = correct को in 8/10 object items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `indefinites-koi-kuch` · A2 · grammar
- **Form:** कोई (someone, any), कुछ (something, some), कहीं (somewhere), कभी (sometime); with नहीं: nobody, nothing, nowhere, never; oblique किसी.
- **Meaning and use:** negative pronouns are indefinite + नहीं; कोई with a number for about.
- **Typical errors:** looking for a separate nobody word (en, es); कोई before postpositions instead of किसी.
- **Teach and test:** कुछ and कोई are met at A1 as chunks (recognition; A1-frequency words); question–negative answer pairs; mastery = correct indefinite + नहीं in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `inceptive-ne-lagna` · A2 · grammar
- **Form:** oblique infinitive (-ने) + लगना in any tense.
- **Meaning and use:** began to; very frequent in narratives; no ने even with transitive verbs.
- **Typical errors:** confusing with `lagna-constructions`; adding ने.
- **Teach and test:** story-sequence items; mastery = correct form and no ने.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `duration-se-and-tak` · A2 · grammar
- **Form:** period + से + present (ongoing); तक for until and by; बार for times; हर for every.
- **Meaning and use:** where English uses have been doing, Hindi uses the present with से.
- **Typical errors:** perfect tense for ongoing duration (en, es, fr, pt-BR); के लिए for for (en).
- **Teach and test:** how-long items; mastery = present + से in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `reduplication-and-echo-words` · A2 · grammar
- **Form:** full reduplication (धीरे-धीरे, अलग-अलग, कौन-कौन); echo words replacing the first sound with व-.
- **Meaning and use:** distribution, repetition, intensity, and an "and so on" sense; casual register for echo words.
- **Typical errors:** reading echo words as mistakes; overusing them in formal tasks.
- **Teach and test:** recognition from captions first, then a small set of fixed reduplications produced; mastery = meaning of the pattern in listening.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `tag-and-softener-na` · A2 · grammar
- **Form:** ना or न after a statement (tag), after an imperative (softener), है ना.
- **Meaning and use:** seeking agreement, coaxing; tone separates friendly from impatient.
- **Typical errors:** reading it as negation (all); using it with strangers in formal settings.
- **Teach and test:** audio items: tag, coax or negation?; mastery = 9/10 correct readings.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** prices, discount, UPI, change, sizes, returns, bill; many English words.
- **Size and band:** ~50 lemmas, ranks to 2,000.
- **Each entry carries:** gender, register layer, English equivalent natives use.
- **Teach and test:** shopping app and market items; mastery = a return or exchange role play.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** train, metro, bus, auto, app cab, platform, ticket, seat, delay.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** gender, English loans flagged.
- **Teach and test:** announcement listening; mastery = book and ask about a train.

#### `health-vocab` · A2 · vocabulary
- **Scope:** symptoms, chemist, doctor, medicine; को + illness frame (बुख़ार होना).
- **Size and band:** ~40 lemmas.
- **Each entry carries:** frame (को + noun + होना).
- **Teach and test:** pharmacy role play; mastery = describe two symptoms.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** waking, bathing, meals, work, travel, sleep; compound verb chunks.
- **Size and band:** ~40 lemmas.
- **Each entry carries:** transitivity for ne.
- **Teach and test:** day-description items; mastery = a routine in the habitual and the past.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** cricket first, films, music, festivals as outings, travel.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** English cricket terms as used in Hindi commentary.
- **Teach and test:** match-clip items; mastery = talk about a hobby for 30 seconds.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character adjectives.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** agreement class; whether a word is sensitive (skin colour words handled with care).
- **Teach and test:** describe-a-photo items; mastery = four-attribute description with agreement.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** happy, sad, angry, worried, bored; with होना and लगना.
- **Size and band:** ~30 lemmas.
- **Each entry carries:** frame (nominative adjective or dative noun).
- **Teach and test:** emoji-to-feeling items; mastery = say how you feel with the right frame.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** monsoon, rivers, mountains, common animals.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** gender (animals often have fixed gender regardless of sex).
- **Teach and test:** picture naming; mastery = describe a landscape.

#### `english-loans-in-hindi` · A2 · vocabulary
- **Scope:** the English words that are simply Hindi now (station, ticket, phone, office), their Indian pronunciation, assigned gender and Hindi plurals.
- **Size and band:** ~150 items; not counted as Hindi lemmas in targets but taught.
- **Each entry carries:** Devanagari spelling, gender, plural, ऑ where used.
- **Teach and test:** gender-of-loan items; mastery = correct agreement with 20 loans.

#### `large-numbers-lakh-crore` · A2 · vocabulary
- **Scope:** सौ, हज़ार, लाख, करोड़; comma grouping (1,00,000); ordinals पहला, दूसरा, तीसरा, चौथा, then -वाँ; fractions आधा, डेढ़, ढाई, सवा, पौना.
- **Size and band:** ~25 items, all high frequency in prices and news.
- **Each entry carries:** digit form with Indian grouping, audio, agreement for ordinals.
- **Teach and test:** price tags and headline numbers; mastery = convert lakh/crore figures in listening.

#### `festivals-and-religion-vocab` · A2 · vocabulary
- **Scope:** main festivals of every community (दिवाली, होली, ईद, क्रिसमस, गुरुपर्व (गुरपुरब accepted) and others), places of worship, पूजा, नमाज़, व्रत and रोज़ा, festival greetings.
- **Size and band:** ~40 lemmas.
- **Each entry carries:** community, neutral gloss, greeting used.
- **Teach and test:** calendar and greeting items; mastery = appropriate festival greeting; content passes the brief §6 sensitivity policy [V-doc].

#### `script-rare-signs` · A2 · pronunciation
- **Contrast:** visarga, ऋ, ऑ, rarer conjuncts and stacked forms; recognition only.
- **Scoring:** recognition.
- **Minimal-pair families:** ऑ vs आ in loans.
- **Teach and test:** reading items with the signs; mastery = correct reading of 10 words.

#### `script-devanagari-numerals` · A2 · pronunciation
- **Contrast:** Devanagari digits १–९ and ०; recognition only.
- **Scoring:** recognition; digits are equal in answers.
- **Minimal-pair families:** look-alike digits (the shapes for 1 and 9) [I].
- **Teach and test:** matching items; mastery = reading prices in Devanagari digits.

#### `retroflex-flaps` · A2 · pronunciation
- **Contrast:** ड़ ढ़ (flaps between vowels and finally) vs ड ढ (stops, word-initial and after nasals).
- **Scoring:** feedback only; spelling is checked strictly.
- **Minimal-pair families:** flap vs stop in frequent words.
- **Teach and test:** listening first; mastery = 80% discrimination.

#### `schwa-deletion-in-speech` · A2 · pronunciation
- **Contrast:** deletion in verb forms, compounds and longer words; formal reading keeps some schwas.
- **Scoring:** read-aloud recognised by word identity; phoneme scoring later.
- **Minimal-pair families:** verb stems before endings.
- **Teach and test:** reveal cards; mastery = natural reading of 20 inflected verbs.

#### `connected-speech-hi` · A2 · pronunciation
- **Contrast:** reduced है, merged postpositions, fast negatives, क्या reduced.
- **Scoring:** listening only.
- **Minimal-pair families:** none.
- **Teach and test:** dictation of slow vs fast clip lines (single phrases from real captions); mastery = 80% dictation accuracy.

#### `phrase-stress-hi` · A2 · pronunciation
- **Contrast:** weight-based word stress, phrase-final prominence; no tone.
- **Scoring:** feedback only.
- **Minimal-pair families:** none.
- **Teach and test:** shadowing; mastery (B10) = listening discrimination of phrase-final prominence, 80% on two days; "no tone-like pitch on every syllable" (zh-Hans learners) is a production-quality criterion that waits for phoneme scoring.

#### `h-coloured-vowels` · A2 · pronunciation
- **Contrast:** short a next to h said as an open e or o in standard speech (कहना, रहना, पहला, बहुत).
- **Scoring:** feedback only; both pronunciations accepted.
- **Minimal-pair families:** none; the point is recognising the frequent verbs.
- **Teach and test:** listening to the verbs; mastery = recognition in fast audio.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining ideas in speech and short messages.
- **Frame by label:** और, लेकिन/पर, इसलिए, तो, फिर, क्योंकि, या, न … न.
- **Register boundary:** पर and मगर spoken; लेकिन neutral.
- **Teach and test:** और, लेकिन, या are already A1 (pinned in `everyday-vocab`); this concept adds इसलिए, क्योंकि, तो, फिर and न … न. The `conjunctive-kar` prerequisite is kept because -के/-कर is the commonest spoken "and then" link and is contrasted with और फिर. Mastery = three connectors in a short spoken turn.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, suggesting a time, accepting, declining politely.
- **Frame by label:** subjunctive suggestions; चलें-type proposals; the indirect no with देखना.
- **Register boundary:** indirect refusals are normal; a blunt no is rude.
- **Teach and test:** role play; mastery = accept and decline in two ways each.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `online-transactions` · A2 · phrasing
- **Situation:** delivery apps, UPI, train booking, OTP.
- **Frame by label:** English UI words inside Hindi; imperatives of apps.
- **Register boundary:** app Hindi is formal; chat support is Hinglish.
- **Teach and test:** app-screen reading items; mastery = complete a booking flow.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on the gist of a message or announcement.
- **Frame by label:** कहना कि and बताना कि as frames.
- **Register boundary:** neutral.
- **Teach and test:** listen and relay; mastery = main point in one sentence of the learner's own.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `group-task-language` · A2 · phrasing
- **Situation:** planning with friends or colleagues.
- **Frame by label:** सोचना with आप for asking views; subjunctive suggestions; ठीक है for agreement.
- **Register boundary:** तुम among peers, आप in mixed groups.
- **Teach and test:** group-plan simulation; mastery = suggest, ask and agree.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `polite-requests` · A2 · register
- **Situation:** asking a favour of a stranger or senior.
- **Frame by label:** ज़रा, कृपया (formal), -इए and -इएगा, question-form requests.
- **Register boundary:** कृपया in notices and formal speech; ज़रा in everyday speech.
- **Teach and test:** request-softening items; mastery = two polite request forms in role play.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `informal-messages` · A2 · register
- **Situation:** chat with friends and family.
- **Frame by label:** romanised Hindi with free spelling, English mixing, abbreviations, emoji; Devanagari shown alongside.
- **Register boundary:** romanised chat is normal for most users; not used in formal tasks.
- **Teach and test:** read and reply to real-style messages; mastery = a reply that the converter reads correctly.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

### B1

#### `conditionals-agar-to` · B1 · grammar
- **Form:** अगर/यदि … तो with future, subjunctive or perfective in the if-clause.
- **Meaning and use:** real and likely conditions; the perfective in the if-clause for a single future event is frequent in speech.
- **Typical errors:** omitting तो (accepted in speech, flagged in writing); future in both clauses always (en).
- **Teach and test:** three if-clause forms as a reveal; mastery = correct conditional in 8/10 items.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `presumptive-hoga` · B1 · grammar
- **Form:** होगा/होगी/होंगे with present participles or nouns; -ता होगा, -रहा होगा.
- **Meaning and use:** guesses about now (must be, probably is); very frequent in speech.
- **Typical errors:** reading it as future (all).
- **Teach and test:** guess-from-picture items; mastery = presumptive vs future distinguished in listening.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `passive-jana` · B1 · grammar
- **Form:** perfective participle + जाना, agreeing; agent with से or द्वारा (B2).
- **Meaning and use:** notices, news and formal speech; with नहीं and से, inability (recognised).
- **Typical errors:** overusing the passive where Hindi uses an active or intransitive verb (en).
- **Teach and test:** notice-reading items; mastery = recognition and production of common passives.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `participles-hua-te-hue` · B1 · grammar
- **Form:** perfective + हुआ (adjectival), -ते हुए (while), -ते ही (as soon as).
- **Meaning and use:** description and simultaneous actions.
- **Typical errors:** agreement of हुआ; using -ते हुए for sequence.
- **Teach and test:** picture description with participles; mastery = three participle types used correctly.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `causatives` · B1 · grammar
- **Form:** intransitive–transitive–causative sets (बनना, बनाना, बनवाना pattern) by vowel change and -आ/-वा.
- **Meaning and use:** do vs get done; the -वा form for services (getting a haircut, getting a shirt made).
- **Typical errors:** wrong member of the set (all); a helper verb like English make.
- **Teach and test:** set-completion items; mastery = correct member for 15 verb sets.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `reported-speech-ki` · B1 · grammar
- **Form:** कहना/बताना + कि + original tense; colloquial direct quotation.
- **Meaning and use:** reported speech keeps the original tense and often the original pronoun.
- **Typical errors:** backshifting tenses (en, fr, es).
- **Teach and test:** report-the-message items; mastery = no backshift in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `compound-verb-choice` · B1 · grammar
- **Form:** the nuance of जाना, लेना, देना, डालना, उठना, बैठना, पड़ना, निकलना.
- **Meaning and use:** completion, suddenness, benefit, regret; not in negatives and some questions.
- **Typical errors:** compound in negatives (all); wrong light verb.
- **Teach and test:** choose-the-light-verb items; mastery = 80% correct.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `continuative-and-repetitive` · B1 · grammar
- **Form:** -ता रहना (keep doing), -ता जाना (gradual change).
- **Meaning and use:** continuation and gradual processes.
- **Typical errors:** confusing with the progressive.
- **Teach and test:** contrast items; mastery = correct form in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `ergative-edge-cases` · B1 · grammar
- **Form:** three groups by label: never ने (लाना); optional or variable (समझना, बोलना, भूलना; बोलना takes ने increasingly in colloquial speech); intransitive bodily-action verbs with ने (छींकना, खाँसना, थूकना; नहाना optional).
- **Meaning and use:** fine-tuning the A2 rule.
- **Typical errors:** ने with लाना (all, by transitivity logic); no ने with छींकना or खाँसना (by intransitivity logic).
- **Teach and test:** list-based recognition by group; mastery = correct ने choice for these eight verbs (variable ones accepted either way) in 8/10 items on two days.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `indirect-questions-and-ki` · B1 · grammar
- **Form:** पता होना कि, मालूम होना कि; question word in the embedded clause; कि after thinking verbs.
- **Meaning and use:** I don't know where…, ask whether….
- **Typical errors:** omitting कि; inversion (en, fr).
- **Teach and test:** embedding items; mastery = 8/10 correct.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `ne-vaala-agent` · B1 · grammar
- **Form:** oblique infinitive + वाला (agreeing): the one who, about to; noun + वाला (seller, from a place).
- **Meaning and use:** very frequent; about to with है or था.
- **Typical errors:** -ना वाला (all); agreement of वाला.
- **Teach and test:** the about-to use is recognised from A2 in frequent chunks (it is very frequent and often taught in the first year, A14); three uses sorted; mastery = correct form and agreement.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `vocative-case-hi` · B1 · grammar
- **Form:** masculine singular -ए (as oblique), plural -ओ without the nasal.
- **Meaning and use:** calling and addressing; speeches, songs and parents calling children.
- **Typical errors:** adding the nasal (oblique plural) in address.
- **Teach and test:** recognition in clips first; mastery = identification in listening and correct written form.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `reflexive-khud-and-reciprocal` · B1 · grammar
- **Form:** खुद, अपने आप, आपस में, एक-दूसरे (with postpositions: एक-दूसरे को, एक-दूसरे से).
- **Meaning and use:** oneself, by oneself, each other.
- **Typical errors:** अपना for each other; खुद as an object pronoun everywhere.
- **Teach and test:** picture items; mastery = correct choice in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `manage-to-paana` · B1 · grammar
- **Form:** stem + पाना, intransitive pattern, no ने.
- **Meaning and use:** could not manage to; more common negative than positive.
- **Typical errors:** ने with पाया (all); सकना where natives use पाना for failure.
- **Teach and test:** excuse items; mastery = correct form without ने.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `permissive-ne-dena` · B1 · grammar
- **Form:** oblique infinitive + देना; person allowed with को.
- **Meaning and use:** let, allow.
- **Typical errors:** confusing with the compound verb with देना; -ना + देना.
- **Teach and test:** permission items; mastery = correct -ने देना in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `equality-jaisa-jitna` · B1 · grammar
- **Form:** जैसा (like, as), जैसा … वैसा, जितना … उतना, agreeing; बराबर.
- **Meaning and use:** likeness and equal degree.
- **Typical errors:** missing agreement; using की तरह for degree.
- **Teach and test:** comparison items; mastery = correct correlatives in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `jab-tak-clauses` · B1 · grammar
- **Form:** जब तक … तब तक; जब तक with नहीं for until.
- **Meaning and use:** as long as; until with expletive नहीं (the clause is not negative).
- **Typical errors:** reading the नहीं as negation (all); omitting it.
- **Teach and test:** meaning-choice items; mastery = correct interpretation of the expletive नहीं.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `relative-jis-jin-forms` · B1 · grammar
- **Form:** जिस, जिन, जिसे, जिन्हें, जिसने, जिन्होंने; correlatives उस, उन.
- **Meaning and use:** relative pronoun before postpositions and with ने.
- **Typical errors:** जो before a postposition (all); missing ने form.
- **Teach and test:** joining items with postpositions; mastery = correct oblique relative in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `infinitive-agreement` · B1 · grammar
- **Form:** infinitive as masculine noun (-ना, oblique -ने); in obligation with a feminine object, -नी.
- **Meaning and use:** careful speech and writing agree; casual speech often keeps -ना.
- **Typical errors:** forcing agreement everywhere; never agreeing in writing.
- **Teach and test:** recognition first, both accepted in speech; mastery = agreement in formal writing tasks.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `approximative-sa` · B1 · grammar
- **Form:** -सा/-सी/-से after adjectives, pronouns and nouns; fixed कौन-सा, बहुत-सा.
- **Meaning and use:** -ish, rather, like; softens.
- **Typical errors:** not agreeing -सा; overuse.
- **Teach and test:** recognition from captions; mastery = meaning in context.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** office, exams, college, coaching; mostly English nouns in Hindi grammar.
- **Size and band:** ~80 lemmas, ranks 2,000–3,000.
- **Each entry carries:** gender, register layer.
- **Teach and test:** job-interview role play; mastery = describe your work or study.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** apps, phones, online services; English words with करना.
- **Size and band:** ~60 items; English spans not counted.
- **Each entry carries:** conjunct verb frame.
- **Teach and test:** troubleshooting dialogue; mastery = explain a phone problem.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, landlord, flat, society, deposit.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** gender; English words flagged.
- **Teach and test:** flat-hunting items; mastery = ask about rent and rules.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** bank, Aadhaar-type ID, forms, office.
- **Size and band:** ~50 lemmas.
- **Each entry carries:** formal and everyday word.
- **Teach and test:** form-filling items; mastery = complete a form in Devanagari.

#### `false-friends` · B1 · vocabulary
- **Scope:** English words with Indian meanings, and Hindi words that look like cognates; keyed by native language.
- **Size and band:** ~40 items.
- **Each entry carries:** the meaning in Indian usage vs elsewhere.
- **Teach and test:** meaning-choice items; mastery = 8/10.

#### `register-doublets` · B1 · vocabulary
- **Scope:** everyday vs formal Sanskrit-derived pairs (मदद/सहायता, कोशिश/प्रयास).
- **Size and band:** ~100 pairs.
- **Each entry carries:** layer label for both members.
- **Teach and test:** register-matching items; mastery = choose the formal member in formal tasks.

#### `loanword-sounds` · B1 · pronunciation
- **Contrast:** ज़ फ़ ऑ and English clusters; variants accepted.
- **Scoring:** feedback only.
- **Minimal-pair families:** none required.
- **Teach and test:** listening to speakers who do and do not use them; recognition only (now in the map's recognition-only list); mastery = 8/10 sound-identification items on two days.

#### `vowel-reduction-fast-speech` · B1 · pronunciation
- **Contrast:** shortened and centralised vowels and dropped syllables in fast speech and songs.
- **Scoring:** listening only.
- **Minimal-pair families:** none.
- **Teach and test:** dictation of fast clips; mastery = 75% accuracy.

#### `spoken-fillers` · B1 · phrasing
- **Situation:** keeping a turn and softening.
- **Frame by label:** मतलब, यार, अच्छा, वैसे, actually, basically.
- **Register boundary:** यार with friends only.
- **Teach and test:** filler-function items; mastery = two fillers used appropriately.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `idioms` · B1 · phrasing
- **Situation:** frequent muhavare in speech and captions.
- **Frame by label:** idioms attested in Okiri captions only.
- **Register boundary:** some are informal.
- **Teach and test:** meaning-in-context items; mastery = 10 idioms recognised.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** telling what happened.
- **Frame by label:** पहले, फिर, उसके बाद, आख़िर में, -के chains.
- **Register boundary:** neutral.
- **Teach and test:** picture-story telling; mastery = five-step story with ने and agreement.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `expressing-opinion` · B1 · phrasing
- **Situation:** giving and justifying views.
- **Frame by label:** लगना with को, मेरे ख़याल से, मेरी राय में, क्योंकि.
- **Register boundary:** मेरी राय में is more formal.
- **Teach and test:** opinion prompts; mastery = opinion with a reason.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** explaining why.
- **Frame by label:** क्योंकि, इसलिए, की वजह से, के कारण.
- **Register boundary:** के कारण formal.
- **Teach and test:** cause-effect pairing; mastery = both directions used.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** shop, office, landlord.
- **Frame by label:** polite requests, problem description, subjunctive for what you want done.
- **Register boundary:** firm but आप.
- **Teach and test:** complaint role play; mastery = problem + request.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** future plans and wishes.
- **Frame by label:** सोचना, इरादा, subjunctive, conditionals.
- **Register boundary:** neutral.
- **Teach and test:** plans interview; mastery = three plans with reasons.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comment sections in Hindi and Hinglish, romanised.
- **Frame by label:** reactions, questions, agreement.
- **Register boundary:** hostile comments recognised, not produced.
- **Teach and test:** reply items; mastery = an appropriate reply.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on the gist of an article.
- **Frame by label:** reported speech with कि; the passive of बताना as a frame.
- **Register boundary:** neutral to formal.
- **Teach and test:** summary of a short article; mastery = main points without copying.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `checking-understanding` · B1 · phrasing
- **Situation:** confirming what was said.
- **Frame by label:** मतलब with a question rise, repeating back with कि.
- **Register boundary:** neutral.
- **Teach and test:** confirmation items; mastery = check and confirm.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between a Hindi speaker and someone else.
- **Frame by label:** reported speech, कहना in the progressive.
- **Register boundary:** keeps the original politeness level.
- **Teach and test:** three-way role play; mastery = accurate relay.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `formal-register` · B1 · register
- **Situation:** offices, interviews, announcements.
- **Frame by label:** आप, -इए, passives, Sanskrit-derived vocabulary.
- **Register boundary:** formal Hindi vs Hinglish office speech.
- **Teach and test:** register-rewrite items; mastery = formal version of a short request.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `hinglish-register-choice` · B1 · register
- **Situation:** choosing between Hinglish and Hindi.
- **Frame by label:** where each fits.
- **Register boundary:** Hinglish with friends and many offices; Hindi in news, government and formal writing.
- **Teach and test:** setting-to-register items; mastery = 8/10.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `respectful-plural-and-honorifics` · B1 · register
- **Situation:** talking to and about respected people.
- **Frame by label:** plural agreement for one person, आप forms, जी.
- **Register boundary:** elders absent from the conversation still take plural.
- **Teach and test:** agreement items about elders; mastery = plural agreement in 8/10.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

### B2

#### `counterfactual-conditionals` · B2 · grammar
- **Form:** अगर … imperfective participle (-ता), तो … -ता; with होता for the past.
- **Meaning and use:** would have, if only; the same participle in both clauses.
- **Typical errors:** future or subjunctive in both clauses (all); missing agreement.
- **Teach and test:** regret items; mastery = correct counterfactual in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `passive-agent-dwara` · B2 · grammar
- **Form:** agent + द्वारा (formal) or से with the passive.
- **Meaning and use:** news and official writing.
- **Typical errors:** ने with passives.
- **Teach and test:** news-reading items; mastery = recognition and formal writing production.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `participial-written-syntax` · B2 · grammar
- **Form:** long pre-nominal participial phrases.
- **Meaning and use:** news and essays; replaces relative clauses.
- **Typical errors:** reading them as main clauses.
- **Teach and test:** parsing items; mastery = correct identification of head noun.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `double-causatives` · B2 · grammar
- **Form:** -वाना with से for the intermediate agent.
- **Meaning and use:** having something done by someone.
- **Typical errors:** को instead of से for the intermediary.
- **Teach and test:** service scenarios; mastery = 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `subjunctive-and-mood-extended` · B2 · grammar
- **Form:** subjunctive after चाहना कि, ताकि, शायद, ज़रूरी है कि; formal requests.
- **Meaning and use:** wishes about others, purpose clauses.
- **Typical errors:** future after चाहना कि (all).
- **Teach and test:** wish and purpose items; mastery = subjunctive in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `presumptive-and-contingent-past` · B2 · grammar
- **Form:** perfective + होगा (must have); contingent perfective + हो.
- **Meaning and use:** guesses about the past; hypothetical past.
- **Typical errors:** reading as future perfect only.
- **Teach and test:** detective items; mastery = correct guess forms.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `ergative-in-complex-verbs` · B2 · grammar
- **Form:** ने and agreement with compound verbs (the light verb decides) and conjunct verbs (the noun may agree).
- **Meaning and use:** fine agreement in the perfective.
- **Typical errors:** ने with जाना compounds; agreement with the wrong element.
- **Teach and test:** agreement items; mastery = 80%.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `word-order-and-focus-hi` · B2 · grammar
- **Form:** focus position before the verb; fronted topics; post-verbal afterthoughts; particle placement.
- **Meaning and use:** reading emphasis in speech and writing.
- **Typical errors:** fixed SOV everywhere (stiff); misreading post-verbal material.
- **Teach and test:** emphasis-choice items with audio; mastery = correct focus reading in 8/10.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `discourse-reference-hi` · B2 · grammar
- **Form:** dropped arguments, यही and वही, उक्त and निम्नलिखित (formal).
- **Meaning and use:** tracking reference across sentences.
- **Typical errors:** repeating full nouns every sentence (all); misreading dropped subjects.
- **Teach and test:** who-did-what items on texts. Mastery: recognition = 8/10 who-did-what items; recall on a later day = restore the dropped referent (choose the noun) 8/10; productive = a four-sentence summary in which dropped subjects and यही/वही are used without ambiguity (scene or typed, rubric ≥ 3 of 4).
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** news vocabulary, formal Sanskrit-derived.
- **Size and band:** ~150 lemmas, ranks 3,000–5,000.
- **Each entry carries:** layer label, everyday equivalent.
- **Teach and test:** headline items; mastery = gist of a TV news item.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** elections, parliament, policy, social issues.
- **Size and band:** ~150 lemmas.
- **Each entry carries:** neutral gloss; sensitivity flag where needed.
- **Teach and test:** news summary items; mastery = discuss a policy neutrally.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** markets, companies, prices; lakh and crore in context.
- **Size and band:** ~120 lemmas.
- **Each entry carries:** English equivalent often used.
- **Teach and test:** business-news items; mastery = explain a price change.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** climate, health, technology terms.
- **Size and band:** ~120 lemmas.
- **Each entry carries:** formal and English variants.
- **Teach and test:** explainer items; mastery = summarise an explainer.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** film, music, literature, festivals.
- **Size and band:** ~120 lemmas.
- **Each entry carries:** layer label.
- **Teach and test:** review items; mastery = review a film.

#### `word-building` · B2 · vocabulary
- **Scope:** prefixes and suffixes from both layers (-ता, -त्व, -ई, -दार, बे-, ना-, अ-, -पन).
- **Size and band:** ~40 affixes.
- **Each entry carries:** layer, meaning, example base.
- **Teach and test:** decompose-the-word items; mastery = meaning of unseen derived words.

#### `standard-and-regional-sounds` · B2 · pronunciation
- **Contrast:** regional features (s/sh, z/j, vowel shifts).
- **Scoring:** recognition only; never marked wrong.
- **Minimal-pair families:** none.
- **Teach and test:** accent clips; recognition only (in the map's list); mastery = comprehension questions on two clips, 8/10 on two different days.

#### `argument-connectors` · B2 · phrasing
- **Situation:** building an argument.
- **Frame by label:** इसके अलावा, दूसरी ओर, इसलिए, हालाँकि.
- **Register boundary:** formal-neutral.
- **Teach and test:** essay outline; mastery = four connectors.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding and opposing.
- **Frame by label:** हालाँकि, फिर भी, के बावजूद.
- **Register boundary:** neutral-formal.
- **Teach and test:** argument items; mastery = concession + counterpoint.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** moving a discussion along.
- **Frame by label:** inviting views with आप and the subjunctive.
- **Register boundary:** formal-polite.
- **Teach and test:** moderator role; mastery = invite, summarise, move on.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims.
- **Frame by label:** शायद, लगना, presumptive, -सा.
- **Register boundary:** neutral.
- **Teach and test:** hedge-insertion items; mastery = three hedges.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `online-collaboration` · B2 · phrasing
- **Situation:** work group chats.
- **Frame by label:** Hinglish task language.
- **Register boundary:** colleague-polite.
- **Teach and test:** group-chat simulation; mastery = coordinate a task.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing with elders and seniors.
- **Frame by label:** hedges, जी, indirect disagreement.
- **Register boundary:** direct contradiction of elders is avoided.
- **Teach and test:** disagreement role play; mastery = disagree without offence.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `reformulating` · B2 · phrasing
- **Situation:** clarifying.
- **Frame by label:** मतलब, यानी, दूसरे शब्दों में.
- **Register boundary:** यानी neutral; दूसरे शब्दों में formal.
- **Teach and test:** rephrase items; mastery = two reformulations.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** passing on arguments from a report.
- **Frame by label:** reported speech, passive with द्वारा.
- **Register boundary:** neutral-formal.
- **Teach and test:** report relay; mastery = three arguments relayed accurately.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** essays and talks.
- **Frame by label:** intro, points, conclusion markers.
- **Register boundary:** formal.
- **Teach and test:** essay task; mastery = a structured essay.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed noun–verb pairs.
- **Frame by label:** noun + करना, होना, लेना, देना.
- **Register boundary:** neutral.
- **Teach and test:** collocation matching; mastery = 80%.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `professional-writing-register` · B2 · register
- **Situation:** office emails, letters, government letters.
- **Frame by label:** formal salutations, आप forms; often English in practice.
- **Register boundary:** formal Hindi for government.
- **Teach and test:** letter task; mastery = a formal letter.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `news-hindi-register` · B2 · register
- **Situation:** TV and print news.
- **Frame by label:** Sanskrit-derived vocabulary, passive syntax.
- **Register boundary:** digital news is plainer.
- **Teach and test:** news comprehension; mastery = gist and register identification.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `hinglish-social-varieties` · B2 · register
- **Situation:** heavy-English, corporate, Mumbai and youth styles.
- **Frame by label:** recognition only.
- **Register boundary:** never required in production.
- **Teach and test:** style identification; recognition only; mastery = 8/10 style-identification items on each of two different days, different clips each day.
- **Feed:** recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.

### C1

#### `formal-literary-syntax` · C1 · grammar
- **Form:** formal order variation, long participial and correlative chains, formal connectives (अतः, एवं, तथा).
- **Meaning and use:** essays, editorials and fiction.
- **Typical errors:** reading inverted order as an error; heritage learners lack it entirely.
- **Teach and test:** parsing and paraphrase items; mastery = accurate paraphrase of formal paragraphs.
- **Feed:** standard set (§2 preamble); the scene check looks for the form in "Form" used correctly at least once.

#### `tatsama-word-formation` · C1 · vocabulary
- **Scope:** Sanskrit roots, prefixes and compounds (samas) in formal vocabulary.
- **Size and band:** ~60 roots and affixes; words in ranks 5,000–7,500.
- **Each entry carries:** root, meaning, sandhi note.
- **Teach and test:** decompose items; mastery = meaning of unseen formal words.

#### `urdu-poetic-register` · C1 · vocabulary
- **Scope:** Perso-Arabic vocabulary of songs, shayari and ghazals; recognition only.
- **Size and band:** ~200 words; off-band.
- **Each entry carries:** nuqta spelling, everyday equivalent.
- **Teach and test:** song-line meaning items (two-line limit); recognition only; mastery = meaning choice 8/10 on two different days, different lines each day.

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** academic Hindi vocabulary.
- **Size and band:** ~300 lemmas, ranks 5,000–7,500.
- **Each entry carries:** layer, everyday equivalent.
- **Teach and test:** reading items; mastery = comprehension of an academic paragraph.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** लोकोक्तियाँ, references to films and epics.
- **Size and band:** ~80 items, attested only.
- **Each entry carries:** meaning and source.
- **Teach and test:** meaning-in-context items (recognition); recall = choose the proverb for a described situation on a later day; productive = use one attested proverb correctly in a scene, judged by the correct-use check (C1 idiomatic use is productive, so the concept is not recognition-only); 8/10 on recognition and recall.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** choosing between everyday, Sanskrit-derived and Perso-Arabic synonyms.
- **Size and band:** ~150 sets.
- **Each entry carries:** layer and register.
- **Teach and test:** best-fit items; mastery = 80%.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** sarcasm, surprise, emphasis.
- **Scoring:** feedback only.
- **Minimal-pair families:** same words, different attitude (audio only).
- **Teach and test:** attitude identification; mastery = 8/10.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** TV-debate and comment-thread style arguing, without shouting.
- **Frame by label:** argument connectors, rhetorical questions.
- **Register boundary:** firm but civil.
- **Teach and test:** debate task; mastery = a persuasive turn.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining films, festivals, epics, cricket.
- **Frame by label:** explanation frames.
- **Register boundary:** neutral, respectful of all communities.
- **Teach and test:** explain-a-reference task; mastery = clear explanation.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** using muhavare naturally.
- **Frame by label:** attested idioms only.
- **Register boundary:** informal ones flagged.
- **Teach and test:** use-in-context items; mastery = natural use of five idioms.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** sarcasm and taunts (ताने) in speech and comedy.
- **Frame by label:** recognition of tone and wording.
- **Register boundary:** recognition first.
- **Teach and test:** clip items; mastery = 8/10.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** leading a meeting or family discussion.
- **Frame by label:** seniority-aware turn management.
- **Register boundary:** respectful plural for seniors.
- **Teach and test:** chair role; mastery = steer to a decision.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** stand-up and storyteller style.
- **Frame by label:** narrative tenses, fillers, timing.
- **Register boundary:** informal.
- **Teach and test:** tell-an-anecdote task; mastery = a two-minute story.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining several articles or clips.
- **Frame by label:** reporting and comparison frames.
- **Register boundary:** formal.
- **Teach and test:** synthesis task; mastery = combined account.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns across Hindi and English, rhymes, memes.
- **Frame by label:** recognition of the play.
- **Register boundary:** informal.
- **Teach and test:** explain-the-joke items; mastery = 7/10.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `written-cohesion` · C1 · phrasing
- **Situation:** linking long formal texts.
- **Frame by label:** formal connectives and reference.
- **Register boundary:** formal.
- **Teach and test:** essay task; mastery = cohesive essay.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `register-switching` · C1 · register
- **Situation:** moving between Hinglish, everyday and formal Hindi in one conversation.
- **Frame by label:** layer choice, pronoun choice.
- **Register boundary:** switching is natural; mismatched register is the error.
- **Teach and test:** multi-setting role play; mastery = appropriate switches.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `online-tone-and-register` · C1 · register
- **Situation:** comment-section and creator styles; hostile styles recognised.
- **Frame by label:** recognition of tone markers.
- **Register boundary:** hostile styles never produced.
- **Teach and test:** tone identification; mastery = 8/10.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `strong-language-awareness` · C1 · register
- **Situation:** swearing and insults in film and online; recognition only.
- **Frame by label:** categories only (kinship insults, caste and community slurs); no lists produced.
- **Register boundary:** never produced in tasks.
- **Teach and test:** severity recognition; mastery = recognise offensive register.
- **Feed:** recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** editorials, columns, fiction.
- **Frame by label:** formal syntax and vocabulary.
- **Register boundary:** formal.
- **Teach and test:** reading items; mastery = comprehension and style identification.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `regional-hindi-recognition` · C1 · register
- **Situation:** Mumbai speech, Haryanvi, Bihari and other regional Hindi in films and clips; recognition only.
- **Frame by label:** typical regional markers.
- **Register boundary:** never required in production.
- **Teach and test:** clip identification; recognition only; mastery = comprehension questions on two regional clips, 8/10 on two different days.
- **Feed:** recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.

### C2

#### `literary-hindi-recognition` · C2 · grammar
- **Form:** older literary Hindi; Braj and Awadhi forms in poetry and devotional songs.
- **Meaning and use:** recognition only; needs the recognition-only exemption.
- **Typical errors:** reading archaic forms as modern.
- **Teach and test:** glossed reading items; recognition only (FE-21-type exemption, map grading note 1); mastery = meaning choice 8/10 on two different days.
- **Feed:** recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotation across the Sanskrit, Perso-Arabic and English layers.
- **Size and band:** ~200 sets.
- **Each entry carries:** connotation label.
- **Teach and test:** best-fit items; mastery = 80%.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** rare and literary words.
- **Size and band:** ranks 7,500–10,000+.
- **Each entry carries:** layer, register.
- **Teach and test:** reading items; recognition only (now in the map's list); mastery = meaning choice in context 8/10 on two different days.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** emphasis and phrasing to separate meanings.
- **Scoring:** feedback only.
- **Minimal-pair families:** same words, different focus.
- **Teach and test:** shadowing; mastery = intended meaning conveyed.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** fast regional speech; recognition only.
- **Scoring:** listening only.
- **Minimal-pair families:** none.
- **Teach and test:** clip comprehension; recognition only; mastery = comprehension questions on two clips, 8/10 on two different days.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to epics, film dialogue and poetry.
- **Frame by label:** recognition and explanation.
- **Register boundary:** respectful of religious texts.
- **Teach and test:** explain items; mastery = 7/10.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `building-consensus` · C2 · phrasing
- **Situation:** agreement in a family or office hierarchy.
- **Frame by label:** hedged proposals, deference.
- **Register boundary:** seniority-aware.
- **Teach and test:** negotiation task. Mastery: a scene correct-use check (D7) that the learner's turn contains a hedged proposal frame, an आप-level deference marker to the senior and no तू, with the C2 rubric ≥ 3 of 4, on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** explaining slant, framing, register in Hindi news.
- **Frame by label:** analysis vocabulary.
- **Register boundary:** neutral.
- **Teach and test:** analysis task; mastery = clear explanation.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `fine-modification` · C2 · phrasing
- **Situation:** fine shades of certainty and politeness.
- **Frame by label:** presumptive, subjunctive, hedges.
- **Register boundary:** neutral.
- **Teach and test:** nuance items; mastery = 80%.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `genre-conventions` · C2 · phrasing
- **Situation:** invitations, condolences, speeches, columns.
- **Frame by label:** fixed opening and closing formulas by label.
- **Register boundary:** formal; community conventions differ.
- **Teach and test:** genre tasks; mastery = appropriate conventions.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `managing-online-friction` · C2 · phrasing
- **Situation:** calming a heated comment thread.
- **Frame by label:** de-escalation frames.
- **Register boundary:** civil.
- **Teach and test:** thread simulation. Mastery: the reply contains an acknowledgement frame and a de-escalating proposal, no insult and no तू, in the thread's register (judge check), rubric ≥ 3 of 4, on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** restructuring mid-sentence.
- **Frame by label:** मतलब, यानी, restarts.
- **Register boundary:** neutral.
- **Teach and test:** spontaneous speech; mastery = smooth repair.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the situation above and checks for one frame by label used correctly.

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what English mixing, word layer and regional features say about a speaker.
- **Frame by label:** analysis.
- **Register boundary:** avoid stereotyping.
- **Teach and test:** discussion task; mastery = nuanced explanation.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** official, parliamentary and ceremonial Hindi.
- **Frame by label:** formal honorific language.
- **Register boundary:** formal.
- **Teach and test:** speech-reading items; mastery = comprehension and short formal speech.
- **Mastery evidence:** the named task, judge check that the turn uses a frame from "Frame by label" and keeps the register boundary; rubric ≥ 3 of 4 on two different days.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `cross-cultural-mediation` · C2 · register
- **Situation:** mediating on family, hierarchy and directness.
- **Frame by label:** explanation and hedging.
- **Register boundary:** respectful.
- **Teach and test:** mediation task. Mastery: the reply states each side's norm in one frame and proposes a hedged way forward (judge check), rubric ≥ 3 of 4, on two different days.
- **Feed:** standard set; the scene sets the relationship or setting and checks the register choice (address level, layer or script).

#### `hindi-urdu-continuum` · C2 · register
- **Situation:** spoken Urdu and the shared Hindustani base; recognition only for Urdu.
- **Frame by label:** vocabulary differences in formal registers; script difference explained.
- **Register boundary:** respectful framing; Urdu script not taught.
- **Teach and test:** comprehension of Urdu speech clips; recognition only; mastery = comprehension questions on two clips, 8/10 on two different days. The shared spoken base is already framed at A1 (`hinglish-everyday-register`).
- **Feed:** recognition route only (micro lesson plus two later-day comprehension checks); no Say-it or scene.

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I; Ohala 1983, McGregor]:
- **Vowels:** ten oral vowels in practice, written as five short/long pairs plus ए ऐ ओ औ:
  ə, aː, ɪ, iː, ʊ, uː, eː, ɛː, oː, ɔː. Short and long pairs differ in **quality as well as
  length** (`vowel-length-and-quality`). ऐ and औ are long monophthongs [ɛː] and [ɔː] in
  standard speech; diphthongal pronunciations are regional. The long vowels have contrastive
  **nasal** partners in frequent words (`nasal-vowels`); nasal short vowels are marginal. Short a next to h is coloured towards
  [ɛ] or [ɔ] in standard Delhi speech (`h-coloured-vowels`).
- **Stops:** five places (velar, palatal affricate, retroflex, dental, labial), each with a
  **four-way laryngeal contrast**: voiceless, voiceless aspirated, voiced, breathy voiced
  (`aspiration-and-voicing`). Dental and retroflex contrast (`dental-and-retroflex`). Retroflex
  flaps ड़ ढ़ occur between vowels and word-finally (`retroflex-flaps`).
- **Other consonants:** nasals (m, n, ɳ, plus ŋ and ɲ before homorganic stops), r (tap or
  trill), l, ʋ (between v and w), j, s, ʃ, ɦ (breathy). **Breathy sonorants** [mʱ nʱ lʱ rʱ ɽʱ],
  written as a conjunct with ह (म्ह, न्ह, ल्ह), occur in A1 forms (तुम्हें, उन्हें, तुम्हारा,
  जिन्हें, उन्होंने) and are read as one sound (`script-common-conjuncts`,
  `aspiration-and-voicing`). Loan sounds z, f, q, x, ɣ are written with
  nukta and merged with j, ph, k, kh, g by many speakers (`loanword-sounds`).
- **Length:** consonant gemination is contrastive (`geminate-consonants`); vowel length as above.
- **Stress and tone:** **no lexical tone**; word stress is weak and predictable from syllable
  weight; prominence is mainly phrasal (`phrase-stress-hi`).

**Hard contrasts per native language** (summary; detail in `hi.md` § Contrast notes):

| Native | Hardest | Positive transfer |
|---|---|---|
| en | four-way stops (aspiration by position in English; breathy voice new), dental vs retroflex (English alveolar heard as retroflex), schwa deletion when reading romanisation, nasal vowels, short/long quality | many English loans; stress-light rhythm is not a problem |
| es | aspiration, breathy voice, retroflexes, nasal vowels, ɛ/ɔ | dental t d, voicing contrast, tapped r |
| zh-Hans | voicing and breathy voice (Mandarin contrasts aspiration only), final consonants, gemination, pitch on every syllable | aspiration contrast; retroflex sibilants as a start on retroflex place |
| pt-BR | aspiration, retroflexes, palatalised t/d before i must not transfer | nasal vowels, ɛ/ɔ |
| fr | aspiration, breathy voice, retroflexes, stress expectations | nasal vowels, dental t d, ɛ/ɔ |

**Connected speech:** schwa deletion in compounds and inflected verbs
(`schwa-deletion-in-speech`), reduced है and fused postpositions, fast negatives
(`connected-speech-hi`), vowel shortening in songs and fast speech
(`vowel-reduction-fast-speech`), nasal assimilation before stops (anusvara read as the
homorganic nasal) [I].

**Intonation:** yes/no questions rise at the end and need not have क्या
(`question-intonation`); wh-questions fall; focus is marked by pitch prominence on the
pre-verbal item and by particles (`word-order-and-focus-hi`); attitude (sarcasm, surprise) at
C1 (`expressive-intonation`).

**Script–sound mapping:** near-phonemic, with four systematic gaps the reading card must
show: (1) **schwa deletion**, the inherent a usually not said word-finally (kept after some
final clusters of the -त्र, -क्य type, as in मित्र, वाक्य, and in monosyllables) and dropped in
the VC_CV environment (Ohala's rule, with exceptions in compounds and some morphological
boundaries) [I]; (2) **anusvara** standing for any homorganic nasal consonant, and, in the
standard itself, for a nasal vowel whose vowel sign rises above the headline (में, हैं, नहीं;
CHD §3.6.2.5 (ख) [V, read 9 Dec 2026]), with chandrabindu for other nasal vowels; (3) nukta
letters that many speakers do not distinguish; (4) **letters whose Hindi value differs from
the grid:** ष said like श, ज्ञ said gy, क्ष said kʃ, ऋ and ृ said ri, ण often n in speech, ङ and
ञ only before a stop of their row [I]. TTS checks and the romanisation layer use the same
list. Gemination is spelled as a conjunct of the same
consonant, and ि is written before the consonant it follows in speech.

**What ASR and TTS can and cannot do** [I unless tagged]:
- **ASR:** Hindi is high-resource; the brief routes caption ASR to ElevenLabs Scribe, Deepgram
  and Azure, with Omnilingual `hin_Deva` (Apache-2.0) for open alignment [V-doc:
  `docs/languages/hi.md` §4]. Transcript-only scoring today can judge word identity (aspiration,
  retroflexion, vowel length or gemination where the error makes another word), and nothing
  finer. Code-mixed Hinglish needs a recogniser that keeps English words in Latin or as loans;
  romanised output must be normalised before scoring.
- **Not scorable from a transcript:** aspiration and retroflexion when the word is still
  recognised, breathy voice, nasalisation, schwa deletion, the h-coloured vowels, prosody. These
  wait for the pronunciation card's phoneme scoring (MMS at the Practice level, Omnilingual as the
  commercial replacement, Azure `hi-IN` assessment as a benchmark) [V-doc: brief §4].
- **TTS:** good Hindi voices exist (ElevenLabs, Azure) [V-doc: brief §4]; risks are schwa
  deletion in rare words and names, English loans read with Hindi or English phonology
  inconsistently, and nukta letters. Feed TTS Devanagari, not romanisation, and keep a
  pronunciation lexicon for names and loans *(judgement)*.

**What the pronunciation card must show:** the word in Devanagari with the learner
romanisation as said (schwa deletion applied), the four-way grid cell of the target stop, a
dental/retroflex tongue diagram, the nasal mark highlighted, the doubled letter highlighted for
geminates, the minimal-pair family by label, normal and slowed audio, and a "listen only" badge
for recognition-only concepts (`standard-and-regional-sounds`, `regional-accents`).

---

## §4 Frequency vocabulary plan

### 4.1 Primary source (licence checked today)

**wordfreq 3.1.1, Hindi (`hi`)** (Robyn Speer), used server-side through the library.
- URL: https://github.com/rspeer/wordfreq (README read 9 December 2026 via
  raw.githubusercontent.com) [V]; package `wordfreq` 3.1.1 on PyPI, licence "Apache-2.0" in
  its metadata [V].
- **Licence wording, README** (section "License"): "`wordfreq` is freely redistributable under
  the Apache license (see `LICENSE.txt`), and it includes data files that may be
  redistributed under a Creative Commons Attribution-ShareAlike 4.0 license" [V]. The same
  section names the CC-licensed inputs (Wikipedia, the Leeds Internet Corpus, ParaCrawl) and
  OpenSubtitles "with attribution" [V].
- **The author's condition on conversion** (README, "Can I convert wordfreq to a more
  convenient form…"): "No. The CSV format does not have any space for attribution or license
  information, and therefore does not follow the CC-By-SA license" [V]. The README also says
  "the data is unlikely to be updated again" [V].
- **Hindi row** in the README's language table: Hindi, `hi`, 4 sources, "Large" yes, with
  Wikipedia, web, Twitter and Reddit, and **no subtitles and no news** [V].

**Computed today from wordfreq 3.1.1 `top_n_list('hi')`** [V computed]:
- 26,604 forms in the list; 23,914 are Devanagari-only (97.5% of the frequency mass);
  Latin-letter tokens 1.72% of the mass (English spans, not counted as Hindi); digits 0.42%.
- Token coverage by the top N Devanagari **forms** (not lemmas), measured inside the list:
  1,000 → 76.2%; 2,000 → 83.6%; 3,000 → 87.5%; 5,000 → 91.9%; 7,500 → 94.7%; 10,000 → 96.5%.
  Coverage is overstated because the list's long tail is cut; lemma coverage will be higher at
  each rank because Hindi inflects (forms per lemma not measured today).
- The top of the list is postpositions, auxiliaries and pronouns (के, है, में, की, से, और, को,
  का, हैं, पर); the hand-pinned function words of brief §2.2 are confirmed.
- **Spelling variants are both present and must be merged** before ranking: जरूर (no nukta) is
  about twice as frequent as ज़रूर; हिन्दी and हिंदी are almost equal; गए is about four times
  गये; लिए about twelve times लिये. The flap ढ़ is not optional: पढना without the dot is a
  rare misspelling of पढ़ना (about a tenth as frequent) [V computed].

**Why it is the primary for now** *(judgement)*: it is the only large Hindi list whose licence
was read at the source today and allows commercial use. Its weaknesses: written and social
register (no film or speech), frozen, forms not lemmas, and the author's request not to export
it to CSV. The plan therefore uses it **server-side only** as the interim ranking spine and
replaces it with a spoken source as soon as one clears (4.3).

### 4.2 Lemmatiser, tokeniser and their licences

- **Indic NLP Library** (`indic-nlp-library` 0.92, MIT on PyPI, read today) [V]: Unicode
  normalisation (nukta, ZWJ/ZWNJ, danda) and tokenisation.
- **Lemmatiser: Okiri's own rule-based suffix stripper plus an Okiri-authored lexicon**
  (brief §E.1 [V-doc]), owned by Okiri, no third-party licence. It handles: noun direct/oblique
  and plural endings; adjective agreement; verb participles and auxiliaries to the infinitive;
  the irregular perfectives (गया, किया, दिया, लिया, हुआ) by table; fused pronoun forms
  (मुझे, उसे, उन्हें, मैंने) mapped to their pronoun; conjunct verbs (noun + करना/होना) and
  compound postpositions (के लिए, के बाद) detected as multiword units.
- **Stanza** (`stanza` 1.15.1, Apache 2.0 on PyPI [V]; the `stanfordnlp/stanza-hi` model is tagged
  Apache-2.0 on Hugging Face [V]) is trained on the Hindi UD treebank, whose README says
  "License: CC BY-NC-SA 4.0" [V, UD_Hindi-HDTB README]. **Use for internal evaluation only**;
  do not ship its lemmas or train on HDTB *(judgement; the NonCommercial term reaches the data
  even if the model files carry Apache-2.0 [I])*.
- **English-span tagger** (§4.4 step 5): word-level language ID trained or checked on
  **COMI-LINGUA** (Hindi-English code-mixed text in both scripts, CC BY 4.0 per its paper,
  arXiv 2503.21670) [V-doc: `docs/languages/hi.md` §2.1 row 7, itself V, secondary]; the dataset
  terms were not opened today, so it is used for training and testing the tagger only until they
  are.
- **Romanised input:** IndicXlit (`ai4bharat-transliteration` 1.1.3, MIT on PyPI [V]); its
  training set Aksharantar carries only a generic "cc" tag on Hugging Face [V], so its exact
  terms are still open (brief §E.2 [V-doc]). Romanised text is not part of the frequency count.

### 4.3 Fallback, companions and the planned replacement

| Role | Source | Licence (status today) | Use |
|---|---|---|---|
| **Planned primary (spoken)** | IndicVoices Hindi transcripts (AI4Bharat): 445,160 train and 5,530 validation utterances in the `hindi` config [V, Hugging Face API]; extempore and conversational speech (brief §2.1 [V-doc]) | Card metadata `license: cc-by-4.0` [V]; the dataset is gated ("auto") and the card text and gate terms returned HTTP 401, so **not read** [V] | Replaces wordfreq for A1–B1 ranks once a logged-in owner account reads and accepts the gate terms and they add no commercial restriction. CC BY has no share-alike |
| **Spoken cross-check** | FrequencyWords `hi` 2018 (Hermit Dave, from OPUS OpenSubtitles 2018) | README: "MIT License for code. CC-by-sa-4.0 for content." [V]; LICENSE is MIT, "Copyright (c) 2016 Hermit Dave" [V] | Small: 21,309 forms, 738,357 tokens, danda counted as a token [V computed]. 626 of its top 1,000 Devanagari forms are in wordfreq's top 1,000, and 65 of the top 100 [V computed]. Used to flag conversational words (pronouns तुम, interjections) that wordfreq under-ranks. Its upstream, OpenSubtitles, has unclear rights for the subtitle texts (brief §2.1 [V-doc]), so it stays a cross-check and never the sole source of a shipped rank |
| **Long-term spoken source** | Okiri pool captions and Scribe transcripts | Okiri's own counts; transcript storage terms open (`backend-clip-pool.md`) [V-doc] | Primary ranking source once ≥ 3M words (brief §2.1 [V-doc]) |
| **News and written register** | Shrutilipi (AIR news transcripts) | Hugging Face tag `cc-by-4.0`, gated [V] | B2 news bands |
| **Reading difficulty** | Sangraha (cleaned web text) | Hugging Face tag `cc-by-4.0`, not gated [V] | C1–C2 written ranks; never the A-level spine |
| Not used until cleared | Leipzig Corpora Collection, Hindi (`hin_news_2019/2020/2022_10K`, `hin_wikipedia_2016/2021_10K`, `hin_mixed_2019_10K`, `hin_newscrawl_2017_10K`, `hin-in_web_2015_10K`, `hin_news_2011_10K` all answer HTTP 200 on the download host [V]) | The LCC API description declares `"license": {"name": "CC BY 4.0"}` with terms of service at `https://wortschatz-leipzig.de/usage` [V]; the terms page returned an anti-bot page and was **not** read [V] | Best no-share-alike written source if the terms page confirms CC BY 4.0 for the corpus downloads |
| Evaluation only | UD Hindi HDTB; Stanza Hindi model | CC BY-NC-SA 4.0 [V] | Never shipped or trained on |

### 4.4 Normalisation before counting

1. Unicode NFC; remove ZWJ and ZWNJ; drop danda (।, ॥) and punctuation tokens.
2. **Nukta:** strip U+093C for counting **except after ड and ढ** (the precomposed-nukta
   pitfall, `non-latin-foundation.md` §7.2 [V-doc]); the display form keeps the nukta where the
   standard writes it.
3. **Nasals:** chandrabindu folded to anusvara, and a half-nasal before a consonant folded to
   anusvara (हिन्दी → हिंदी) for counting; display follows the Directorate standard.
4. **Variant spellings** from a reviewed table merged (गये/गए, लिये/लिए, नयी/नई, and the like).
5. **English spans:** Latin-letter tokens excluded from the Hindi count and tagged as English;
   English words written in Devanagari (स्टेशन) are counted as Hindi loans but flagged so they do
   not crowd out native words in A1 targets *(judgement)*.
6. **Digits** (Western and Devanagari) excluded; numbers come from the pinned number lists.
7. **Lemma policy:** nouns under the direct singular; adjectives under the masculine singular;
   verbs under the infinitive (participles, perfectives, subjunctive and future forms too);
   causative pairs as separate lemmas linked as one learning item; fused pronoun forms under
   their pronoun; conjunct verbs and compound postpositions as multiword units.
8. **Proper names** (people, parties, places such as मोदी, कांग्रेस, which reach wordfreq's top
   200 [V computed]) excluded from teaching ranks and kept for a reading set.

### 4.5 Rank bands per level (cumulative lemma targets from `hi.md` § Vocabulary targets)

| Level | Cumulative receptive target | Rank band taught | Form coverage at the band's end, wordfreq `hi` Devanagari forms [V computed] | Note |
|---|---|---|---|---|
| A1 | ~1,000 | 1–1,000, plus pinned function words, numbers to 100 and the script-track words | 76.2% (forms) | Topic sets may go off-band, flagged |
| A2 | ~2,000 | 1,001–2,000 | 83.6% | Lakh/crore and festival words pinned |
| B1 | ~3,000 | 2,001–3,000 | 87.5% | Register doublets add Sanskrit-derived members off-band |
| B2 | ~5,000 | 3,001–5,000 | 91.9% | News words from Shrutilipi once cleared |
| C1 | ~7,500+ | 5,001–7,500 | 94.7% | Academic and Urdu poetic words off-band |
| C2 | ~10,000+ | 7,501–10,000+ | 96.5% at 10,000 forms | wordfreq's 23,914 Devanagari forms will yield fewer lemmas than 10,000 plus a tail [I]; C2 needs Sangraha or Leipzig |

English spans are never counted (map § Vocabulary targets). Topic vocabulary concepts draw from
the band at or below their level first, then add the low-frequency topic words the can-do needs,
flagged as off-band.

### 4.6 Share-alike consequence (per `vocabulary-frequency-plan.md` §1.2 [V-doc])

- **Server-side ranks** (Supabase `word_frequency`; clients get "teach these next"): nothing
  to release; credit wordfreq (Robyn Speer) and its sources in About → Credits as good
  practice. **Confidence:** high for copyright; **medium** for database-style sharing if client
  payloads expose ranks in bulk (`vocabulary-frequency-plan.md` §1.2 [V-doc]). So payloads carry
  per-clip bands and "next words" only, never rank lists.
- **The server table and the author's request.** Loading wordfreq into a server table is an
  internal, licence-compliant use (CC BY-SA governs sharing, not internal use). The author's
  "do not convert to CSV" is a request, not a licence term; Okiri honours it by never exporting
  or publishing the table.
- **A rank-and-lemma table bundled in the app** derived from wordfreq or FrequencyWords would be
  Adapted Material under **CC BY-SA 4.0**: that file, and only that file, would be released
  under CC BY-SA 4.0 with credit, version, a note that it was modified, a licence link, and a
  DRM-free public copy. Because wordfreq's author also asks that the data not be flattened to
  CSV, **do not bundle a wordfreq-derived table** *(judgement)*; keep wordfreq server-side, and
  if an offline table is needed, derive it from IndicVoices (CC BY 4.0: attribution only, no
  share-alike) once its gate terms are read.
- **Not affected:** lesson content, glosses (kept in a separate file keyed by lemma), app code,
  backend, clip-pool measurements, user data.

### 4.7 What would fully clear a spoken primary

1. A logged-in owner account opens `ai4bharat/IndicVoices`, reads the gate terms and the card,
   and confirms they add nothing beyond CC BY 4.0 (no NonCommercial clause, no redistribution
   limit on derived counts).
2. Or a readable copy of `https://wortschatz-leipzig.de/usage` (a browser session or an email
   to `wort@informatik.uni-leipzig.de`, the contact in the API description [V]) confirming CC BY
   4.0 for the Hindi downloads; that clears the written companion, not the spoken one.
3. Until then, wordfreq (server-side) plus FrequencyWords (cross-check) is the cleared basis.

---

## §5 Open questions and owner decisions

1. **IndicVoices gate terms** (§4.7): needs a logged-in human; decides whether the spoken
   primary replaces wordfreq.
2. **Leipzig terms page:** unread (anti-bot); until read, Leipzig is not used.
3. **Aksharantar exact licence** behind IndicXlit (Hugging Face shows only "cc") [V]: confirm
   before shipping romanised-input conversion.
4. **Stanza Hindi model:** tagged Apache-2.0 but trained on CC BY-NC-SA data; owner or counsel to
   decide whether evaluation-only is the right boundary (this file assumes it is).
5. **Standard migration:** `docs/curriculum/notes/README.md` now says it is superseded by
   `docs/languages/STANDARD.md`; this file follows the interim format as the session task
   required. Migrating it (file names, gate blocks, coverage block) is the owner's or the
   resolver's next step.
6. **Index drift (not my files):** `docs/curriculum/README.md` still lists hi with 201 concepts
   (A1 66 … C2 16); the map now has 226 (A1 71, A2 47, B1 42, B2 29, C1 21, C2 16). The owner of
   that file to update.
7. **Learner gender for agreement** (`present-habitual`, `past-intransitive`,
   `copula-past-tha`): an optional onboarding choice, both forms accepted without one, as ru
   and el (`non-latin-foundation.md` §7.2 [V-doc]); confirm for hi.
8. **h-coloured vowels and nukta sounds:** taught for recognition and accepted either way;
   whether the pronunciation card scores them at all is open.
9. **Infinitive agreement** (`infinitive-agreement`): accept the non-agreeing casual form in
   speech tasks and require agreement only in formal writing; confirm.
10. **Festival and religion vocabulary** (`festivals-and-religion-vocab`) and
    `strong-language-awareness`: every gloss passes the brief §6 editorial policy; two AI
    reviewers check wording; no native review exists.
11. **Every form in the map and these notes is [I].** The two AI reviewers check them against
    references they can open; nothing has been native-checked and nothing will be promised as
    such.
12. **Script concept category** (pronunciation here, as ko; grammar in ru): one convention for
    all non-Latin maps is still an owner decision (map judgement call 1).
13. **Added by the resolver (9 Dec 2026):** (a) the learner-curriculum references named in the
    map (Kendriya Hindi Sansthan levels; Hindi-Urdu Flagship and STARTALK curricula) are
    unopened, so placements, including `ne-vaala-agent` and `indefinites-koi-kuch`, rest on AI
    judgement; (b) the `relaying-simple-information` ← `having-ke-paas` edge is kept with a stated
    reason; the owner may drop it (removing prerequisites was outside this pass); (c) the
    mastery-evidence and feed lines from B1 to C2 are category defaults, and refining them per
    block is content-authoring work; (d) the A1 chunk route for मैंने + fixed perfectives and the
    chunk-level A1 mastery of four grammar concepts are *(judgement)* calls to confirm.

---

## §6 Sources

Read today (9 December 2026) [V]:
- wordfreq README: https://raw.githubusercontent.com/rspeer/wordfreq/master/README.md
- wordfreq 3.1.1 package (installed in a scratch virtual environment and measured):
  https://pypi.org/pypi/wordfreq/json (Apache-2.0)
- FrequencyWords README: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/README.md
- FrequencyWords LICENSE: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/LICENSE
- FrequencyWords Hindi list: https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/hi/hi_full.txt
  (downloaded; `hi_50k.txt` returned HTTP 404)
- UD Hindi HDTB README: https://raw.githubusercontent.com/UniversalDependencies/UD_Hindi-HDTB/master/README.md
  ("License: CC BY-NC-SA 4.0"; the LICENSE.txt request was rate-limited, HTTP 429)
- Leipzig Corpora Collection API description: https://api.wortschatz-leipzig.de/ws/v3/api-docs;
  available corpora: https://api.wortschatz-leipzig.de/ws/corpora/availableCorpora; Hindi
  archives on https://downloads.wortschatz-leipzig.de/corpora/ (HTTP HEAD only); terms page
  https://wortschatz-leipzig.de/usage returned an anti-bot page (not read)
- Hugging Face API: https://huggingface.co/api/datasets/ai4bharat/IndicVoices (licence and
  split sizes), …/ai4bharat/Shrutilipi, …/ai4bharat/sangraha, …/ai4bharat/Aksharantar,
  https://huggingface.co/api/models/stanfordnlp/stanza-hi; the IndicVoices README
  (https://huggingface.co/datasets/ai4bharat/IndicVoices/raw/main/README.md) returned HTTP 401
- PyPI metadata: https://pypi.org/pypi/indic-nlp-library/json (0.92, MIT),
  https://pypi.org/pypi/stanza/json (1.15.1, Apache 2.0),
  https://pypi.org/pypi/indic-transliteration/json (2.3.115, MIT),
  https://pypi.org/pypi/ai4bharat-transliteration/json (1.1.3, MIT)

Computed today [V computed]: the wordfreq `hi` coverage, script shares and variant counts and
the FrequencyWords size and overlap in §4, with wordfreq 3.1.1; the map's concept counts and
shared-id coverage with `validate.py` and a check against `can-do.md` §2; the block count and
order of §2 against the map.

Okiri documents [V-doc]: `docs/curriculum/hi.md`; `docs/curriculum/can-do.md`;
`docs/curriculum/notes/README.md`; `docs/curriculum/README.md`; `docs/languages/hi.md` (§1, §2,
§E, §4, §6); `docs/content-sources/by-language/asian.md` (§4 Hindi);
`docs/vocabulary-frequency-plan.md` §1; `docs/non-latin-foundation.md` (§7.1, §7.2 and the script
tables); `ios/Okiri/Models/ConceptTaxonomy.swift` (concepts load by stable id, so ids are never
renamed); `docs/curriculum/notes/ru.md` and `ko.md` (format).

Reference works, not opened today [I]: McGregor, R. S., *Outline of Hindi Grammar* (OUP);
Snell, R. & Weightman, S., *Complete Hindi*; Kachru, Y. (2006) *Hindi* (John Benjamins); Ohala, M.
(1983) *Aspects of Hindi Phonology*; Kachru, B. (1978) on code-mixing; Abbi, A. (1992)
*Reduplication in South Asian Languages*; Kidwai, A. (2000) *XP-Adjunction in Universal Grammar*;
and the Central Hindi Directorate standard, which is now partly read: see below.

Read by the resolver today (9 December 2026) [V]: Central Hindi Directorate, *Devanagari lipi
evam Hindi vartani ka manakikaran*, revised edition 2024,
https://chd.education.gov.in/sites/default/files/devanagarilipiandhindivartanikamankikaran.pdf
(title page; §3.6.2 on anusvara and chandrabindu, including §3.6.2.3 and §3.6.2.5). The map's
header previously gave the title as "tatha"; the title page says एवं (evam), and the map is
corrected.
