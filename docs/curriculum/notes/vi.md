# Vietnamese (vi): teaching notes, completeness check and frequency plan

**Status:** author draft, session 8 (languages B), 9 December 2026, **revised by the resolver the
same day** after two independent AI reviews (`docs/curriculum/reviews/vi.md`). AI only: no
native-speaker review exists for this work and none is assumed or promised; the two AI
reviewers stand in. Format:
`docs/curriculum/notes/README.md`.

**Variety taught** (from the map, `docs/curriculum/vi.md`): Northern Vietnamese as spoken in
Hanoi, six tones, produced and graded from the first lesson. Southern Vietnamese (Ho Chi Minh
City) is recognised in listening from A2 and **accepted, never marked wrong**, in production;
Central Vietnamese is recognition only from C1. Orthography: *chữ Quốc ngữ* with every vowel mark
and tone mark always shown (owner decision, no fading aid). Both tone-mark placements (*hòa* /
*hoà*) and the standard *i*/*y* doublets are accepted in grading; one house style is displayed
(map judgement call 3).

**What was verified today (9 December 2026):**
- the map validates after this session's revision [V computed: `python3
  docs/curriculum/validate.py docs/curriculum/vi.md`, 216 concepts, OK; 220 after the resolver's
  revision, OK];
- the licence of the primary frequency source, FrequencyWords, at its GitHub README and LICENSE
  file; its Vietnamese 2018 `vi_full.txt` and `vi_50k.txt` downloaded and measured [V,
  V computed] (§4);
- the OPUS OpenSubtitles attribution request, on the OPUS page [V] (§4);
- wordfreq's README: Vietnamese supported with three sources (Wikipedia, subtitles, web), data
  CC BY-SA 4.0 [V] (§4);
- the underthesea LICENSE (Apache 2.0), the VnCoreNLP LICENSE (GPL-3.0), pyvi's licence in its
  PyPI metadata (MIT), the UD Vietnamese-VTB LICENSE and README (CC BY-SA 4.0) [V] (§4);
- a Leipzig Corpora Collection Vietnamese archive (`vie_news_2022_10K`) downloaded: it contains
  **no licence statement**, and the Leipzig terms and usage pages served a bot check [V] (§4).
- by the resolver: the FrequencyWords README "License" section re-read, and ranks and counts of
  *hòa*, *hoà*, *nhỉ* (rank 350), *bao*, *giờ*, *chỉ*, *thôi*, *bằng*, *tớ*, *cậu*, *tui*,
  *cũng* and *đều* computed from `vi_50k.txt` [V, V computed].
Not verified today: the pyvi GitHub LICENSE file (404 at the path tried; the GitHub API was not
available to this session), the UD VTB data files (rate-limited, HTTP 429), the KNL framework
descriptors (Circular 17/2015). Every Vietnamese form, rule and placement below is [I] unless
tagged otherwise.

**Rule kept throughout:** no Vietnamese sentences. Particles, function words, tone names, single
citation forms and two-word labels appear only as labels (`can-do.md` §3).

---

## §1 Completeness check

The map was checked against every item of the checklist (`notes/README.md` §5) and against what
Vietnamese itself needs. The author added sixteen concepts and re-described two; the resolver
then added four (`con-as-for-topic-switch`, `only-chi-thoi`, `means-bang-and-about-ve`,
`question-intonation`), re-levelled `epistemic-hedges` from B2 to B1 and re-described several
(map header, "Revision" and "Resolver revision", 9 Dec 2026).

### Grammar (G)

| # | Area | Covered by | Notes |
|---|---|---|---|
| G1 | Identity, description, existence, location | `copula-la`, `adjective-predicates`, `co-have-and-there-is`, `location-o-and-motion-verbs`, added: `location-nouns` (A1) | *là* only before nouns; adjectives are predicates with no copula; *có* for existence and having |
| G2 | Nominal marking | `plural-cac-nhung`, `classifiers-basic`, `classifiers-extended`, `demonstratives`, added: `measure-words-and-containers` (A2) | No gender, case or articles. Definiteness is carried by classifier plus noun, demonstratives and *cái*; noted in the classifier blocks |
| G3 | Pronouns, pro-drop | `personal-reference-kinship`, `choosing-the-pronoun-pair` (*tớ*/*cậu*), `demonstratives`, `possession-cua`, `reciprocal-and-reflexive`, `ellipsis-in-speech`, added: `plural-and-third-person-pronouns` (A1), `con-as-for-topic-switch` (A1) | Clusivity (*chúng tôi* / *chúng ta*) was missing; now in the new concept |
| G4 | Verb agreement | `no-inflection` | N/A as morphology: nothing agrees; the concept teaches the absence |
| G5 | Present / non-past | `no-inflection`, `time-words-not-tense`, `aspect-da-dang-se` | |
| G6 | Past / perfective | `time-words-not-tense`, `aspect-da-dang-se`, `just-vua-moi`, `completion-xong-het`, `telling-what-you-did` | |
| G7 | Future / prospective / intention | `aspect-da-dang-se` (*sẽ*), `hopes-plans-ambitions` (*dự định*), added: `still-no-longer-about-to` (*sắp*, *định*, A2) | *định* added to the map row by the resolver |
| G8 | Aspect | `aspect-da-dang-se`, `roi-and-chua`, `just-vua-moi`, `completion-xong-het`, `experience-and-frequency`, added: `still-no-longer-about-to` (*vẫn*, *còn*, *nữa*) | Progressive *đang*, habitual *thường*, experiential *từng*, completive *xong*/*rồi*, continuative *vẫn* |
| G9 | Negation, negative pronouns, scope | `negation-khong`, `roi-and-chua` (*chưa*), `imperatives-and-invitations` (*đừng*), `negation-extended`, `indefinite-question-words` | |
| G10 | Questions | `yes-no-questions` (re-described: tags *phải không*, *đúng không*; *có phải (là) ... không*), `question-words` (*bao giờ*, *vì sao* added), `or-questions-hay`, `question-particles-extended`, added: `indirect-questions` (B1) | |
| G11 | Imperatives, requests, hortatives | `imperatives-and-invitations` (*nào*, *cấm* added to the row), `polite-requests`, `sentence-final-particles-basic` | Hortative *đi*, *nào*; prohibitive *đừng*, *cấm* on signs |
| G12 | Modality | `modal-verbs` (*biết* plus a verb for learned skills), `epistemic-hedges` (B1), added: `advice-and-obligation-nen-phai` (A2) | Advice *nên* had no home before |
| G13 | Comparison | `comparatives`, `cang-cang` | Equality *bằng*, *như*; superlative *nhất* |
| G14 | Quantity | `numbers-time`, `classifiers-basic`, `quantifiers-moi-moi-tung`, `large-numbers-and-figures`, added: `ordinals-and-fractions`, `measure-words-and-containers`, `only-chi-thoi` (A2) | Restrictive *chỉ ... thôi* added by the resolver |
| G15 | Space, motion, direction | `location-o-and-motion-verbs`, `serial-verbs-and-directionals`, `directions-vocab`, added: `location-nouns` (A1), `means-bang-and-about-ve` (A2) | Place nouns (*trên*, *dưới*, *trong*) were missing; means *bằng* and *về* "about" added by the resolver |
| G16 | Time, sequence, duration, frequency | `time-words-not-tense`, `numbers-time`, `days-months-seasons`, `when-khi-luc`, `time-clauses`, `experience-and-frequency`, added: `duration-bao-lau` (A2) | |
| G17 | Coordination | `connectors-basic`, `everyday-connectors` | |
| G18 | Adverbial subordination | `because-vi-nen`, `if-neu-thi`, `when-khi-luc`, `purpose-de`, `concession-tuy-nhung`, `time-clauses`, `formal-clause-linking`, `cause-and-consequence` | |
| G19 | Relative clauses | `relative-clauses-ma`, `long-noun-phrases` | |
| G20 | Complements, reported speech, indirect questions | `reported-speech`, added: `indirect-questions` (B1) | |
| G21 | Conditionals | `if-neu-thi`, `topic-thi`, added: `counterfactuals-gia-ma-le-ra` (B2) | No verb change; unreal meaning from *giá mà*, *đã*, *lẽ ra* |
| G22 | Voice and valency | `passive-duoc-bi`, `passive-agent-do-boi`, `causatives`, `cho-uses` (benefactive), `reciprocal-and-reflexive`, `result-complements` | No middle or applicative morphology |
| G23 | Mood, evidentials | `epistemic-hedges` (re-described: hearsay *nghe nói*; re-levelled to B1), `hopes-plans-ambitions` (*ước*), added: `wishes-and-congratulations` (optative *chúc*, A2), `counterfactuals-gia-ma-le-ra` | N/A as morphology: no subjunctive or evidential inflection |
| G24 | Non-finite forms, serial verbs | `serial-verbs-and-directionals`, `result-complements`, `purpose-de`, `nominalisers` | No infinitives or participles; verbs chain directly |
| G25 | Information structure | `con-as-for-topic-switch` (A1), `topic-thi`, `cleft-and-emphasis`, `emphasis-chinh-ngay-ca`, `stylistic-choice`, `contrastive-emphasis` | Topic fronting of objects is taught inside `topic-thi` |
| G26 | Word formation | `reduplicatives-intro`, `sino-vietnamese-roots`, `nominalisers`, `word-building`, `four-syllable-idioms`, added: `reduplication-patterns` (B1) | Ideophonic doubled words (sound and shape) recognised inside `reduplication-patterns` |
| G27 | Discourse and final particles | `sentence-final-particles-basic`, `question-particles-extended`, `discourse-particles`, `spoken-fillers`, added: `interjections-and-backchannels` (A2) | |
| G28 | Ellipsis, cohesion | `ellipsis-in-speech`, `written-cohesion`, `formal-clause-linking`, `argument-connectors` | `long-noun-phrases` removed from this row by the resolver: it is phrase-internal reading, not cross-sentence cohesion |
| G29 | Honorific and politeness forms | `personal-reference-kinship`, `choosing-the-pronoun-pair`, `respect-markers-a-da-vang`, `respect-vocabulary`, `pronoun-shifts` | Lexical, not morphological: pronoun choice and particles |
| G30 | Literary, archaic, formal-written (recognition) | `literary-particles-recognition`, `headline-grammar`, `legal-and-administrative-formulas`, `classical-vietnamese-reading` | Hán and Nôm characters are named as cultural background inside `classical-vietnamese-reading`, not taught as a script |

### Pronunciation (P)

| # | Covered by | Notes |
|---|---|---|
| P1 Segments, hard contrasts | `vowel-letters`, `short-vowels-a-breve-circumflex`, `centring-diphthongs`, `d-and-dd`, `initial-consonant-spellings`, `hanoi-initial-mergers`, `final-consonants` | |
| P2 Stress, length, tone | `six-tones`, `tone-marks`, `hoi-vs-nga`, `syllable-timed-rhythm`, added: `tone-combinations` (A2) | Tone is lexical; no lexical stress contrast |
| P3 Connected speech | `tones-in-fast-speech`, `connected-speech-reductions`, `tone-combinations` | Little tone sandhi; Southern fused forms recognition only. `ellipsis-in-speech` (grammar) removed from this row |
| P4 Intonation | added: `question-intonation` (A2, resolver), `final-particle-intonation`, `contrastive-emphasis`, `expressive-intonation`, `prosody-for-precision` | Particle-less and echo questions: raised register and final lengthening over the tones [I] |
| P5 Script–sound, reading aloud | `tone-marks`, `vowel-letters`, `syllable-structure`, `initial-consonant-spellings`, `alphabet-and-spelling-aloud`, `centring-diphthongs`, `broadcast-pronunciation` | |
| P6 Regional accents | `southern-sounds-recognition`, `southern-speech-in-media`, `central-and-regional-accents`, `regional-accents` | |

### Vocabulary (V)

| # | Covered by | Notes |
|---|---|---|
| V1 Shared ids | All 103 shared ids of `can-do.md` §2 | 102 of 103 before the resolver added `question-intonation` [V computed today against `can-do.md` §2 by Reviewer B and the resolver; `validate.py` checks can-do coverage, not shared-id use] |
| V2 Lemma targets | Map §3: ~1,000 / 2,000 / 3,000 / 5,000 / 8,000+ / 12,000+ words after segmentation | Bands in §4.5 below |
| V3 Word formation, collocation | `sino-vietnamese-roots`, `word-building`, `verb-noun-collocations`, `reduplication-patterns`, `four-syllable-idioms` | |
| V4 Culture-bound | `family-vocab`, `personal-reference-kinship`, `food-drink-vocab`, `respect-vocabulary`, `proverbs-and-references`, added: `tet-festivals-and-customs-vocab` (A2), `extended-kinship-and-in-laws` (B1) | |

### Register (R) and script (S)

| # | Covered by | Notes |
|---|---|---|
| R1 Address, politeness | `choosing-the-pronoun-pair`, `greetings-politeness`, `respect-markers-a-da-vang`, `calling-people-oi`, `polite-requests`, `respect-vocabulary`, `formal-register`, `pronoun-shifts`, `extended-kinship-and-in-laws` | |
| R2 Spoken vs written, online | `informal-messages`, `formal-register`, `professional-writing-register`, `online-tone-and-register`, `interjections-and-backchannels` | |
| R3 Varieties, code-switching | `northern-southern-vocabulary`, `southern-sounds-recognition`, `southern-speech-in-media`, `code-switching-with-english`, `social-meaning-of-variation`, `cross-cultural-mediation` | |
| R4 Strong language | `strong-language-awareness`, `choosing-the-pronoun-pair` (*tao*/*mày*) | Recognition only |
| S1 Orthography | `tone-marks`, `vowel-letters`, `d-and-dd`, `initial-consonant-spellings`, `centring-diphthongs`, `syllable-structure` | Latin script; no script track (brief §2.3) |
| S2 Typing and input | added: `typing-telex-and-vni` (A1); `informal-messages` (text without marks) | Typing stacked marks is a real learner skill, unlike Malay. A1 typed items on both paths offer a mark picker (§2 preamble) |
| S3 Reading aids and fading | `tone-marks` | **N/A for fading by owner decision:** marks are always shown and never faded. The only aid is audio on tap; a tone-contour icon is available on request on word cards and is not faded (the map has no fading aid) |

### Vietnamese-specific needs beyond the checklist

Each has its own concept: lexical tone with voice quality (`six-tones`, `hoi-vs-nga`,
`tone-combinations`, `tones-in-fast-speech`); stacked diacritics and two encodings
(`tone-marks`, `vowel-letters`, `typing-telex-and-vni`); syllable spacing and segmentation
(`syllable-structure`); isolating grammar (`no-inflection`, `time-words-not-tense`,
`aspect-da-dang-se`); head-first noun phrases (`head-first-noun-phrase`, `long-noun-phrases`);
classifiers and measures (`classifiers-basic`, `classifiers-extended`,
`measure-words-and-containers`); kinship-based person reference and its social meaning
(`personal-reference-kinship`, `plural-and-third-person-pronouns`, `choosing-the-pronoun-pair`,
`pronoun-shifts`, `extended-kinship-and-in-laws`); sentence-final and attitude particles
(`sentence-final-particles-basic`, `question-particles-extended`, `discourse-particles`,
`interjections-and-backchannels`); serial verbs and result complements
(`serial-verbs-and-directionals`, `result-complements`); the adversative and beneficial passives
(`passive-duoc-bi`); topic–comment (`topic-thi`); reduplication and ideophones
(`reduplicatives-intro`, `reduplication-patterns`, `four-syllable-idioms`); the Sino-Vietnamese
layer (`sino-vietnamese-roots`, `word-building`, `synonym-precision`, `academic-lexicon`); the
North–South split (`hanoi-initial-mergers`, `southern-sounds-recognition`,
`northern-southern-vocabulary`, `southern-speech-in-media`); Tết and ancestor customs
(`tet-festivals-and-customs-vocab`, `wishes-and-congratulations`).
Not applicable: grammatical gender, noun classes, case, verb agreement, evidential morphology,
honorific verb morphology, lexical stress.

---

## §2 Grammar and usage notes, per concept

Grouped by level, then category, in map order. **220 blocks, one per concept id.** "Mastery"
is what the app should see before marking a concept known; it never includes pronunciation for
level-up (D8), but a wrong tone **mark** in a written answer is a wrong word (brief §2.3).

**Defaults for every block (resolver, 9 December 2026):**
- **Mastery threshold.** Unless a block says otherwise: recognition and recall items at 8 of 10,
  with evidence on two different days; grammar also needs one productive use; vocabulary needs
  80% recall on the concept's item set.
- **Feed path (D6).** Recognition is a micro-lesson MCQ in the feed; recall is a concept-tagged
  quick check on a later day, in tiles or typed form; production is three Say-it lines with
  accepted variants (Northern and Southern forms, both tone-mark placements, *i*/*y* doublets),
  or a Talk/Text scene target checked for correct use. Every grammar, phrasing and register block
  has a **Feed:** line; recognition-only concepts say "recognition only".
- **A1 input mode.** Every typed A1 item, lesson or feed, offers a mark picker (vowel marks, *đ*,
  tone marks) or tone tiles. Free Telex or VNI typing is practised from A2
  (`typing-telex-and-vni`) and is not a prerequisite of any counted concept.
- **Tone in answers** (owner decision to confirm, §5 item 11). Written answers are strict: a
  wrong or missing tone mark is a wrong word, with placement variants accepted. Spoken answers on
  counted concepts are judged on the target word or structure with tone-insensitive matching
  (NFC, tone marks folded for that comparison only). Tone feedback is shown separately and never
  fails the item. So pronunciation does not enter level-up (D8), and an ASR auto-correction of a
  tone slip cannot count as evidence about tone.
- **Rubrics from B1 up.** Phrasing and register blocks from B1 carry a **Mastery evidence:** line:
  task length, what the AI judge checks, rubric dimensions scored 1–4, threshold, two days.
- **Pronunciation.** Every pronunciation concept has a receptive criterion that can be met
  without speech scoring, so no pronunciation concept can block a dependent permanently (the app
  gates Foundation items on prerequisite mastery: `AppStore.arePrerequisitesMet`).
- **Recognition-only ids** (for `recognitionOnlyIds`): `literary-particles-recognition`,
  `headline-grammar`, `classical-vietnamese-reading` (grammar; the FE-21 exemption request in
  `docs/curriculum/README.md` applies), `connected-speech-reductions`,
  `central-and-regional-accents`, `informal-messages` (reading), `code-switching-with-english`,
  `strong-language-awareness`.

### A1

#### `no-inflection` · A1 · grammar
- **Form:** one invariant form per word; no endings for person, number, tense, gender or case [I].
- **Meaning and use:** meaning comes from word order, function words and context; this is the frame for every later concept.
- **Typical errors:** es, fr, pt-BR, hi learners hunt for endings and over-mark time and number; en learners add plural and past markers everywhere.
- **Teach and test:** a one-card contrast at lesson one ("one form, always"); recognition items with mixed persons and times; mastery (recognition) = invented person, tense or plural markers spotted and rejected in tiles, 8 of 10 on two days; productive evidence is collected in `time-words-not-tense` and `aspect-da-dang-se`.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `svo-word-order` · A1 · grammar
- **Form:** subject, verb, object; time phrases at the start or the end of the clause [I].
- **Meaning and use:** the base statement order; topic-first variants come with `topic-thi` (B1).
- **Typical errors:** hi learners put the verb last; zh-Hans learners put place phrases before the verb; locative *ở* phrases normally follow the verb phrase, though a fronted locative is grammatical as a topic and is accepted [I].
- **Teach and test:** word tiles, then reordering, then free typing; mastery = correct order in free production over two sessions *(judgement)*.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `head-first-noun-phrase` · A1 · grammar
- **Form:** (quantifier), number, classifier, noun, adjective, then possessor and demonstrative; both orders of possessor and demonstrative are accepted [I] (verify).
- **Meaning and use:** every noun phrase; the most frequent early structure.
- **Typical errors:** en and zh-Hans learners put the describer first (map §5, the most persistent early error); es, fr, pt-BR transfer adjective-after-noun but not the final demonstrative.
- **Teach and test:** tiles with colour-coded slots; feedback that names the order; mastery = 90% correct order in free noun phrases *(judgement)*.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `copula-la` · A1 · grammar
- **Form:** *là* between two noun phrases; *không phải là* to negate; questions with *có phải (là) ... không* or the tag *phải không*, answered *phải* or *không phải* [I].
- **Meaning and use:** naming, jobs, nationality, identity; never before an adjective.
- **Typical errors:** en, es, fr, pt-BR learners insert *là* before adjectives (map §5); learners negate with *không là*.
- **Teach and test:** sorting task (noun or adjective after the subject?); mastery = no *là* before adjectives and correct negation in introductions.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `adjective-predicates` · A1 · grammar
- **Form:** subject plus adjective; *rất* before, *lắm* and *quá* after [I].
- **Meaning and use:** adjectives behave like verbs: negated with *không*, questioned with *có ... không*.
- **Typical errors:** inserting *là*; placing *lắm* before the adjective; doubling *rất* and *lắm*.
- **Teach and test:** describe-the-picture items; mastery = correct intensifier position in free description.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `negation-khong` · A1 · grammar
- **Form:** *không* before a verb or adjective; *không phải* before a noun or to correct [I].
- **Meaning and use:** the default negator; *chưa* (not yet) is in `roi-and-chua`, *đừng* in `imperatives-and-invitations`.
- **Typical errors:** *không* before a noun; using *không* where *chưa* is the polite "not yet".
- **Teach and test:** sorting and correction items; mastery = correct choice between *không* and *không phải* in production.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `yes-no-questions` · A1 · grammar
- **Form:** *có ... không* frame, final *không*; *có phải (là) ... không* and tag *phải không* for *là* sentences; tag *đúng không*; answers *có*, *không*, a repeated verb, or *vâng*/*dạ* to an older person [I].
- **Meaning and use:** the frame asks neutrally; the tags check a guess; *vâng*/*dạ* mean "yes, I hear you" as much as agreement.
- **Typical errors:** answering with *có* to a *là* question (needs *phải*/*đúng*); en learners answer a negative question with English logic.
- **Teach and test:** question-answer matching; mastery = correct frame (including *có phải ... không* for *là* sentences) and a fitting answer in role-play; a plain *có*/*không* or *phải*/*không phải* answer counts, and *vâng*/*dạ* are scored in `respect-markers-a-da-vang`.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `question-words` · A1 · grammar
- **Form:** *gì*, *ai*, *đâu*, *nào*, *mấy*, *bao nhiêu*, *tại sao* / *vì sao*, *bao giờ* (Northern, frequent) / *khi nào* (both regions), *thế nào* (Northern) / *sao* (Southern) [I].
- **Meaning and use:** the word stays where the answer would go; *bao giờ* and *khi nào* at the start ask about the future, at the end about the past (a frequent rule in teaching grammars [I], to be checked).
- **Typical errors:** en, es, fr, pt-BR learners front every question word; *mấy* for large numbers (it expects small ones); *bao giờ* missed in Northern listening because only *khi nào* was taught.
- **Teach and test:** answer-in-place items; mastery = correct word and position in role-play.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `roi-and-chua` · A1 · grammar
- **Form:** final *chưa* in questions; answers *rồi* or *chưa* [I].
- **Meaning and use:** "already / not yet"; the eaten-yet greeting is a greeting, not a meal invitation.
- **Typical errors:** answering *không* (sounds like "never will"); treating the eaten-yet greeting literally.
- **Teach and test:** chunk first, then contrast with *không*; mastery = *chưa* used for open possibilities in role-play.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `personal-reference-kinship` · A1 · grammar
- **Form:** *tôi*, *mình*, *bạn* and the kinship words *anh*, *chị*, *em*, *cô*, *chú*, *bác*, *ông*, *bà*, *cháu* used for both I and you [I].
- **Meaning and use:** the pair is set by relative age and relation; the same word is "I" from one speaker and "you" from the other.
- **Typical errors:** using only *tôi* and *bạn* (stiff); calling an older stranger *bạn*; mixing pair members (*anh* with *tôi* in warm talk sounds distant).
- **Teach and test:** pair cards with age pictures; mastery = consistent pair in a whole dialogue; register choice is scored in `choosing-the-pronoun-pair`.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `plural-cac-nhung` · A1 · grammar
- **Form:** bare noun for one or many; *các* (all of a known set), *những* (some, a set of), numbers, *nhiều* [I].
- **Meaning and use:** plural marked only when it matters; *các* also forms polite plural address (*các bạn*).
- **Typical errors:** *các* and *những* swapped; adding a plural word after a number.
- **Teach and test:** picture contrast (all of these vs some); mastery = no plural word after numbers, correct *các*/*những* in context.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `classifiers-basic` · A1 · grammar
- **Form:** number, classifier, noun; *con* (animals, some objects), *cái* (most objects), *chiếc*, *người* [I].
- **Meaning and use:** needed after numbers and with demonstratives; classifier plus noun with no number also signals a specific, known thing (a definiteness effect [I]). Speech drops the classifier in fixed places (map judgement call 6).
- **Typical errors:** en, es, fr, pt-BR, hi learners omit it after numbers; zh-Hans learners transfer Mandarin pairings.
- **Teach and test:** learn each noun with its classifier on the word card; mastery = correct classifier in counting tasks for A1 nouns.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `demonstratives` · A1 · grammar
- **Form:** *này*, *đó*/*đấy*, *kia*, *ấy* after the noun phrase; *đây*, *đó* alone [I].
- **Meaning and use:** near, middle, far and already-mentioned; *ấy* is the link to `plural-and-third-person-pronouns`.
- **Typical errors:** placing them before the noun; *này* used alone as a pronoun.
- **Teach and test:** pointing tasks with distance pictures; mastery = correct position and distance choice.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `possession-cua` · A1 · grammar
- **Form:** possessed, *của*, possessor; *của* usually dropped for family and close things [I].
- **Meaning and use:** ownership and relation; *của* kept for emphasis or contrast.
- **Typical errors:** en and zh-Hans reversed order; over-using *của* with family members.
- **Teach and test:** family-tree and bag-contents items; mastery = correct order, *của* dropped where natives drop it (both accepted).
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `time-words-not-tense` · A1 · grammar
- **Form:** *hôm qua*, *hôm nay*, *ngày mai*, *bây giờ*, *lúc nãy* and similar [I].
- **Meaning and use:** time comes from time words and context; the verb never changes.
- **Typical errors:** looking for a past form; placing time words mid-clause.
- **Teach and test:** timeline cards; mastery = correct time reference with time words alone.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `aspect-da-dang-se` · A1 · grammar
- **Form:** *đã*, *đang*, *sẽ* before the verb [I].
- **Meaning and use:** optional, used when time or progress is not already clear; *đã* also marks completion or emphasis.
- **Typical errors:** en, es, fr, pt-BR learners put *đã* on every past verb (map §5, the most common error); *sẽ* with a future time word where natives drop it.
- **Teach and test:** feedback that removes redundant markers as "correct but heavy"; mastery = markers used where needed and omitted where a time word is present.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `co-have-and-there-is` · A1 · grammar
- **Form:** *có*, *không có*; *có* also the yes word [I].
- **Meaning and use:** having and existence in one verb; asking a shop whether it has something.
- **Typical errors:** hi learners build possession with a postposition-like pattern; learners use *là* for existence.
- **Teach and test:** shop and room scenarios; mastery = correct existential and possessive use in transactions.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `modal-verbs` · A1 · grammar
- **Form:** *muốn*, *cần*, *phải*, *có thể* before the verb; *biết* plus a verb for a learned skill (swimming, a language); *được* after the verb [I].
- **Meaning and use:** want, need, must, can; *được* after the verb for being able or allowed; advice *nên* is in `advice-and-obligation-nen-phai`.
- **Typical errors:** *được* placed before the verb for ability (it means something else there: `passive-duoc-bi`); *có thể* over-used where *được* is natural; *có thể* for a learned skill where *biết* is natural.
- **Teach and test:** request and permission role-plays; mastery = correct modal and position for the intent.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `imperatives-and-invitations` · A1 · grammar
- **Form:** bare verb plus *đi*; hortative *nào* (let's); *đừng*; *cấm* on signs; *hãy* (signs, writing); *mời*; *cho* plus a pronoun for asking [I].
- **Meaning and use:** instructions softened by kinship words and particles; *mời* both invites and offers.
- **Typical errors:** bare imperatives to elders; *hãy* in casual speech (stiff).
- **Teach and test:** sign reading and order-at-a-stall tasks; mastery = softened request to an older stranger.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `location-o-and-motion-verbs` · A1 · grammar
- **Form:** *ở*; *đi*, *đến*/*tới*, *về*, *ra*, *vào* followed directly by the place [I].
- **Meaning and use:** location and destination with no preposition; *về* for going home or back.
- **Typical errors:** adding a "to" word after *đi*; *ở* used for motion.
- **Teach and test:** map tasks; mastery = correct verb and no extra preposition.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `sentence-final-particles-basic` · A1 · grammar
- **Form:** *nhé* (Northern) / *nha* (Southern), *à*, *ạ* [I].
- **Meaning and use:** *nhé* softens a proposal, *à* checks a surprise, *ạ* adds respect; taught in fixed uses first.
- **Typical errors:** dropping all particles (sounds curt); *nhé* to an elder in a request without *ạ*.
- **Teach and test:** chunk-only at A1; recognition in dialogues; mastery = particles in their fixed frames, not freely.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `plural-and-third-person-pronouns` · A1 · grammar
- **Form:** *chúng tôi* (we, not you), *chúng ta* (we, including you), *chúng mình*, *các* plus a kinship word, *họ*, kinship word plus *ấy*, *nó* [I].
- **Meaning and use:** clusivity matters in invitations and speeches; *nó* is for children, animals and things and is rude for an adult outside close family [I].
- **Typical errors:** every launch native language lacks clusivity, so learners default to one "we"; *nó* for an adult; *họ* for a single person.
- **Teach and test:** picture items showing who is included; mastery = correct *chúng tôi*/*chúng ta* where inclusion is clear, and no *nó* for adults.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `location-nouns` · A1 · grammar
- **Form:** *trên*, *dưới*, *trong*, *ngoài*, *trước*, *sau*, *bên cạnh*, *giữa* before the place noun; the *bên*- and *phía*- compounds (*bên trong*, *phía trước*) [I]. *gần* and *xa* (near, far) are adjectives and are taught in `directions-vocab`.
- **Meaning and use:** these are nouns of place, so they follow *ở* or a motion verb; *trong* and *ngoài* also mean inside and outside a place.
- **Typical errors:** en, es, fr, pt-BR learners omit *ở*; hi learners put the place word after the noun.
- **Teach and test:** room and street pictures; mastery = correct place word and order in describing a scene.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `con-as-for-topic-switch` · A1 · grammar
- **Form:** *còn* plus a noun or pronoun at the start of a turn; *còn ... thì* for contrast; *cũng* before the verb as the "me too" reply [I].
- **Meaning and use:** switches the topic to a new person or thing ("and you?", "as for ..."), the first move after answering a greeting question; *cũng* returns the same answer. Told apart from *còn* "still" (`still-no-longer-about-to`, A2) by position: at the start of the turn, before a noun.
- **Typical errors:** en, es, fr, pt-BR learners translate "and you" with *và*; *cũng* placed at the end like English "too".
- **Teach and test:** chunk first inside the greeting exchange, then contrast frames; mastery = *còn* used to return a question in 4 of 5 greeting dialogues and *cũng* before the verb, on two days.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `everyday-vocab` · A1 · vocabulary
- **Scope:** core high-frequency words in spoken-list order, counted as segmented words, not syllables (map §3).
- **Size and band:** part of the A1 ~1,000-word target; ranks 1–1,000 after segmentation (§4.5).
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant if any, audio.
- **Teach and test:** recognition then recall; mastery = recall with correct tone marks (mark picker at A1).

#### `numbers-time` · A1 · vocabulary
- **Scope:** numbers with *mươi*, *trăm*, *nghìn* (*ngàn*), *triệu*; the changed forms *mốt*, *tư*, *lăm* (Northern *nhăm* accepted and recognised); prices in *đồng* and spoken *k*; *giờ*, *phút*, *rưỡi*, *kém* [I] (map judgement call 9).
- **Size and band:** numbers to the billions plus about 15 time words; hand-pinned *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Meaning and use:** prices and clock time; zero in the tens (*linh*/*lẻ*) recognised.
- **Typical errors:** using *năm* where *lăm* is required; reading 1,000 as a decimal.
- **Teach and test:** listening to prices and times; mastery = correct numbers heard and entered with marks (mark picker at A1).

#### `family-vocab` · A1 · vocabulary
- **Scope:** core family words, which double as pronouns; older and younger siblings; the first father's/mother's-side split (fuller set in `extended-kinship-and-in-laws`).
- **Size and band:** about 20 terms; hand-pinned *(planning number)*.
- **Each entry carries:** age direction (older/younger), side of family, Northern/Southern variant (*bố*/*ba*, *mẹ*/*má*) [I].
- **Typical errors:** one word for sibling; mixing paternal and maternal words.
- **Teach and test:** family-tree tasks; mastery = correct words in a self-description.

#### `food-drink-vocab` · A1 · vocabulary
- **Scope:** dishes, drinks and street-food words as on menu boards; Northern/Southern names.
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** classifier, variant tag, audio in both varieties where names differ.
- **Teach and test:** menu reading and ordering; mastery = order from a menu board.

#### `home-vocab` · A1 · vocabulary
- **Scope:** rooms, furniture, household objects, with classifiers.
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** picture labelling and room description with `location-nouns`; mastery = describe a room.

#### `colors-vocab` · A1 · vocabulary
- **Scope:** colour words after the noun, often with *màu*; *xanh* covers blue and green, split by follow-up words: *xanh lá* for green; for blue, Northern *xanh da trời* or *xanh nước biển* is taught and *xanh dương* (Southern-leaning, also national) is accepted [I].
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Typical errors:** en learners expect one word per colour; colour placed before the noun.
- **Teach and test:** colour-object matching; mastery = correct order and the *xanh* split.

#### `body-vocab` · A1 · vocabulary
- **Scope:** body parts, ready for `health-vocab`.
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** picture labelling; mastery = recall with tones.

#### `clothing-vocab` · A1 · vocabulary
- **Scope:** everyday clothes with classifiers (*cái*, *chiếc*, *đôi*), *áo dài* by name; *mặc* (wear on body) versus *đội* (head) and *đi*/*mang* (feet) [I].
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** dressing tasks; mastery = correct wear-verb per item.

#### `weather-vocab` · A1 · vocabulary
- **Scope:** heat, cold, rain, humidity; four seasons North, wet and dry South.
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** forecast cards; mastery = describe today's weather.

#### `places-town-vocab` · A1 · vocabulary
- **Scope:** market, shop, pagoda, school, hospital, bus stop as on signs.
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** sign reading; mastery = identify places from signs.

#### `directions-vocab` · A1 · vocabulary
- **Scope:** left, right, straight on, turn, *gần* and *xa* (near, far; moved here from `location-nouns`) inside instructions to a driver.
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** ride-hailing role-play; mastery = give a three-step route.

#### `jobs-vocab` · A1 · vocabulary
- **Scope:** common jobs with *là*; Sino-Vietnamese job words (*bác sĩ*, *kỹ sư*) as whole words at A1.
- **Size and band:** about 40 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** introductions; mastery = state own job and ask others'.

#### `days-months-seasons` · A1 · vocabulary
- **Scope:** *thứ* plus number for weekdays, *chủ nhật*; *tháng* plus number; *tư* for four in *thứ tư* (Wednesday) and *tháng tư* (April), never *bốn* there; dates day-month-year; lunar *tháng giêng* and *tháng chạp* and the other Tết words recognised [I].
- **Size and band:** 7 days, 12 months, 4 seasons and about 10 date words; hand-pinned (§4.5).
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Typical errors:** reading *thứ hai* as "second day of the week" in the English sense (it is Monday) [I]; *tháng bốn* by analogy.
- **Teach and test:** calendar tasks; mastery = write a date correctly.

#### `common-adjectives` · A1 · vocabulary
- **Scope:** frequent describing words and opposites, ranked from the spoken list.
- **Size and band:** about 80 items (40 opposite pairs), drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** opposite pairs; mastery = recall in description tasks.

#### `common-verbs` · A1 · vocabulary
- **Scope:** most frequent verbs from the spoken list; light verbs (*làm*, *đi*, *có*, *được*) linked to their grammar concepts.
- **Size and band:** about 100 items, drawn from rank band 1–1,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** picture-action matching; mastery = recall with tones.

#### `six-tones` · A1 · pronunciation
- **Contrast:** *ngang*, *huyền*, *sắc*, *hỏi*, *ngã*, *nặng* (Hanoi): pitch height, contour and voice quality [I; KB].
- **Minimal-pair families:** the same syllable across all six tones; *ngang*/*huyền*; *sắc*/*nặng* on checked syllables.
- **Scoring:** transcript-only today (a wrong tone is a wrong letter in the ASR output); pitch plus voice-quality scoring later (§3).
- **Teach and test:** audio-first discrimination, then production with feedback; every word card shows its tones.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on six-way tone identification of single syllables, on two days.

#### `tone-marks` · A1 · pronunciation
- **Contrast:** five marks (grave, acute, hook, tilde, dot below) plus unmarked *ngang*, always shown, on the main vowel.
- **Scoring:** written answers: a wrong or missing mark is a wrong word; placement variants accepted (*hòa*/*hoà*).
- **Teach and test:** mark-to-tone matching; dictation with tone tiles; mastery = marks correct in dictation.

#### `vowel-letters` · A1 · pronunciation
- **Contrast:** *a ă â e ê i y o ô ơ u ư*; vowel marks are not tone marks; one letter can carry both.
- **Minimal-pair families:** *o*/*ô*/*ơ*, *u*/*ư*, *e*/*ê*, *a*/*ă*/*â*.
- **Scoring:** reliable in ASR transcripts (a different letter).
- **Teach and test:** listen-and-choose; mastery = correct vowel letter in dictation.

#### `syllable-structure` · A1 · pronunciation
- **Contrast:** spaces separate syllables, not words; onset, glide, vowel, final, tone.
- **Teach and test:** tap-a-word shows the whole segmented word (brief §2.3); mastery = learners treat two-syllable words as one word in counting tasks.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on marking word boundaries in syllable-spaced text, on two days.

#### `d-and-dd` · A1 · pronunciation
- **Contrast:** *đ* (a d sound) versus *d* (a z sound in Hanoi, y-like in the South) [I; KB].
- **Scoring:** reliable; *đ* is never folded into *d* in comparison (brief §2.3).
- **Teach and test:** minimal pairs by label; mastery = correct letter in dictation.

#### `initial-consonant-spellings` · A1 · pronunciation
- **Contrast:** *ng*/*ngh*, *g*/*gh*, *c*/*k*/*q* for one sound; *th* aspirated, *ph* an f, *kh* a fricative, *nh*, *gi*, *tr*.
- **Typical errors:** en learners read *th* as English th and *ph* as p-h; *ng* at the start of a word dropped.
- **Teach and test:** spelling-rule cards; mastery = correct spelling choice before *i*, *e*, *ê*.

#### `hanoi-initial-mergers` · A1 · pronunciation
- **Contrast:** *d*/*gi*/*r*, *s*/*x*, *ch*/*tr* sound alike in Hanoi; spelling keeps them apart.
- **Scoring:** not scored in speech (merged in the taught variety); spelled correctly in writing.
- **Teach and test:** each word learnt with its spelling; Southern *r*, *s*, *tr* accepted; mastery = spelling accuracy on taught words.

#### `final-consonants` · A1 · pronunciation
- **Contrast:** unreleased final *p*, *t*, *c*, *ch*; checked syllables take only *sắc* or *nặng*; lip closure in final *-ng*, *-c* after rounded vowels [I; KB].
- **Typical errors:** es, pt-BR add a vowel; fr, en release the stop; zh-Hans drop it.
- **Teach and test:** listen for finals; mastery = correct final letter in dictation.

#### `alphabet-and-spelling-aloud` · A1 · pronunciation
- **Contrast:** 29 letters; spelling a name with its vowel and tone marks; letter-name systems vary (map judgement call 10).
- **Teach and test:** spell-your-name task; mastery = name spelled aloud and understood.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 names written correctly from spelled-aloud audio, with marks, on two days.

#### `syllable-timed-rhythm` · A1 · pronunciation
- **Contrast:** every syllable full and toned; no weak vowels; fast speech shortens grammar words.
- **Typical errors:** en, pt-BR reduce unstressed syllables and lose their tones.
- **Teach and test:** shadowing; scored by transcript only.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on choosing the natural, even rendition from two audio options, on two days.

#### `typing-telex-and-vni` · A1 · pronunciation
- **Form:** the Telex keystrokes for vowel marks, *đ* and the five tone marks (brief §2.3 [V-doc]); VNI as the numeric alternative.
- **Meaning and use:** placed in pronunciation because it is the script-sound bridge, though it is a typing skill *(judgement)*; does not count for level-up.
- **Teach and test:** mark picker or tone tiles on every typed A1 item (lesson and feed); a Telex/VNI guide on the first typing lesson; free typing practised from A2; raw Telex is decoded before grading. Not a prerequisite of any counted concept.
- **Mastery (receptive-reachable):** ten marked words entered correctly with Telex, VNI or the picker, on two days.

#### `introducing-yourself` · A1 · phrasing
- **Situation:** first meetings; name, age (asked to choose the pronoun pair), origin, home, job, languages.
- **Frame by label:** the *tên ... là* frame, *người* plus nationality, *làm* plus job, and the age question, all **taught as chunks first** [I]; `question-words` and `choosing-the-pronoun-pair` reinforce them later and are no longer prerequisites.
- **Register boundary:** age questions are normal here, unlike in en, es, fr, pt-BR.
- **Teach and test:** role-play; mastery = full introduction with a consistent pronoun pair, on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `likes-and-dislikes` · A1 · phrasing
- **Situation:** food, hobbies, places; *thích*, *không thích*, *ghét*, *ngon*.
- **Register boundary:** *ghét* is strong; softened forms preferred with elders [I].
- **Teach and test:** preference surveys; mastery = state and ask preferences.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `everyday-transactions` · A1 · phrasing
- **Situation:** market, stall, shop: ordering, *bao nhiêu*, polite bargaining, paying, takeaway.
- **Register boundary:** kinship address to the seller is expected (`personal-reference-kinship` is now a prerequisite); bare imperatives are rude.
- **Teach and test:** stall role-play with prices; mastery = complete a purchase with correct numbers.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `simple-online-posts` · A1 · phrasing
- **Situation:** short posts, reactions, form fields (family-middle-given name order).
- **Teach and test:** fill a form, write a two-line post; mastery = correct name order and marked text.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `relaying-simple-information` · A1 · phrasing
- **Situation:** passing on a name, number, price, time or place.
- **Teach and test:** read-a-sign-and-tell items; mastery = accurate relay of numbers and places.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `greetings-politeness` · A1 · register
- **Situation:** *xin chào*, *chào* plus a kinship word, *cảm ơn*, *xin lỗi*, *không có gì*; the eaten-yet greeting recognised.
- **Register boundary:** *chào* alone to an elder is curt; *xin chào* is formal or learner-like in casual speech [I].
- **Teach and test:** greeting by picture (age, setting); mastery = correct greeting plus kinship word in 4 of 5 pictured situations (`personal-reference-kinship` is now a prerequisite), on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `choosing-the-pronoun-pair` · A1 · register
- **Situation:** every conversation; pairs by age and relation; *tôi*/*bạn* as safe defaults; *mình*/*bạn* and Northern *tớ*/*cậu* between young friends and classmates (recognised, optionally produced) [I].
- **Register boundary:** *tao*/*mày* only between close friends, rude otherwise; recognised, never taught for production.
- **Teach and test:** scenario cards; mastery = right pair chosen for five age situations.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `respect-markers-a-da-vang` · A1 · register
- **Situation:** talking to elders, teachers, customers; *ạ* at the end, *dạ*/*vâng* for yes, *thưa* formally.
- **Register boundary:** *vâng* is Northern-leaning, *dạ* used North and South [I]; *ạ* is most polite with the kinship word, but bare short replies plus *ạ* (after *vâng*, *dạ*, *cảm ơn*) are natural; *ạ* to a younger person or a peer sounds odd or ironic.
- **Teach and test:** elder-dialogue items; mastery = *ạ* and *dạ* used to an older person.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

### A2

#### `classifiers-extended` · A2 · grammar
- **Form:** *quyển*/*cuốn*, *tờ*, *bức*, *quả*/*trái*, *đôi*, *bộ*, *cây*, *căn*, *ngôi*; a classifier alone as "the one" [I].
- **Meaning and use:** the classifier with a demonstrative and no noun picks out a known thing; classifier plus noun reads as specific [I].
- **Typical errors:** *cái* for everything (accepted in speech for many objects, but not for books, letters, paintings); zh-Hans transfer of Mandarin pairs.
- **Teach and test:** classifier on every noun card; shop tasks with the classifier alone; mastery = correct classifier for A2 nouns in writing.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `just-vua-moi` · A2 · grammar
- **Form:** *vừa*, *mới*, *vừa mới* before the verb; *mới* also "only then" [I].
- **Meaning and use:** recent past; *mới* after a time phrase means "not until".
- **Typical errors:** confusing the "only then" use with "new"; adding *đã* as well.
- **Teach and test:** timeline items; mastery = recent-past descriptions without redundant *đã*.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `completion-xong-het` · A2 · grammar
- **Form:** *xong* (finished), *hết* (used up, all), verb plus *rồi* [I].
- **Meaning and use:** task completion versus resources running out.
- **Typical errors:** *xong* for things that run out; *hết* for finished tasks.
- **Teach and test:** picture contrasts (finished eating vs no food left); mastery = correct choice in narration.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `experience-and-frequency` · A2 · grammar
- **Form:** *đã từng*, *chưa bao giờ*; *thường*, *hay*, *luôn*, *thỉnh thoảng* [I].
- **Meaning and use:** ever/never and how often; *hay* here is "often", not "or" (`or-questions-hay`).
- **Typical errors:** *không bao giờ* for "never yet" (it means "never will/never does").
- **Teach and test:** habit surveys; mastery = *chưa bao giờ* vs *không bao giờ* correct.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `comparatives` · A2 · grammar
- **Form:** *hơn*, *nhất*, *bằng*, *như*, *giống*; *kém* recognised [I].
- **Meaning and use:** adjective plus *hơn* plus standard; no "more" word before the adjective.
- **Typical errors:** en, es, fr, pt-BR put a "more" word first; zh-Hans put the standard before the adjective; equality *bằng* confused with means *bằng* (`means-bang-and-about-ve`).
- **Teach and test:** comparison pictures; mastery = correct order in free comparison.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `connectors-basic` · A2 · grammar
- **Form:** *và*, *với*, *nhưng*, *hoặc*, *rồi*, *sau đó* [I].
- **Meaning and use:** *và* joins clauses less than English "and"; *với* for "with" and in noun pairs.
- **Typical errors:** *và* overused between every clause.
- **Teach and test:** joining tasks; mastery = varied connectors in short narration.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `or-questions-hay` · A2 · grammar
- **Form:** *hay*, *hay là* in questions; *hoặc* in statements [I].
- **Meaning and use:** the question/statement split is the point.
- **Typical errors:** *hoặc* in either-or questions.
- **Teach and test:** sort items; mastery = correct choice in both.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `because-vi-nen` · A2 · grammar
- **Form:** *vì*, *tại vì*, *do*; *nên*, *cho nên*; as a pair or alone [I].
- **Meaning and use:** cause first is the default order; *do* is more formal.
- **Typical errors:** *nên* (so) confused with *nên* (should) in `advice-and-obligation-nen-phai`.
- **Teach and test:** cause-result cards; mastery = both orders used correctly.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `if-neu-thi` · A2 · grammar
- **Form:** *nếu ... thì*; in speech *nếu* often dropped or replaced by *mà* [I] (verify).
- **Meaning and use:** real conditions; *thì* marks the result clause.
- **Typical errors:** dropping *thì* in writing; putting the result first with *thì*.
- **Teach and test:** condition-result matching; mastery = correct frame in writing; spoken variants accepted.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `when-khi-luc` · A2 · grammar
- **Form:** *khi*, *lúc*, *hồi* at the start of the clause [I].
- **Meaning and use:** *hồi* for a past period, frequent in the South.
- **Typical errors:** *khi nào* (question) used as the conjunction.
- **Teach and test:** story-building items; mastery = correct conjunction placement.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `serial-verbs-and-directionals` · A2 · grammar
- **Form:** verbs in a row with no link; *lên*, *xuống*, *ra*, *vào*, *về*, *qua*, *lại* after a verb [I].
- **Meaning and use:** purpose and manner chains; direction words also carry abstract meanings later.
- **Typical errors:** inserting an "and" or "to" word between verbs.
- **Teach and test:** action-picture sequences; mastery = natural chains in narration.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `passive-duoc-bi` · A2 · grammar
- **Form:** *được* (good for the subject), *bị* (bad for the subject), with or without the doer [I].
- **Meaning and use:** affective passives, very frequent; *bị* also with adjectives and illness.
- **Typical errors:** neutral passives forced into *bị*/*được*; *bị* for good events.
- **Teach and test:** good-or-bad sorting; mastery = correct choice in event reports.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `cho-uses` · A2 · grammar
- **Form:** *cho* as give, for, let, and "to" after giving verbs [I].
- **Meaning and use:** one word, several roles; position decides.
- **Typical errors:** *cho* omitted after *gửi*, *đưa*; *cho* used as "for the purpose of" (`purpose-de`).
- **Teach and test:** role sorting; mastery = correct position for each role.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `purpose-de` · A2 · grammar
- **Form:** *để* plus verb for purpose; *để* in speech for "let me" [I].
- **Meaning and use:** purpose after the main clause is the default order.
- **Typical errors:** *cho* for purpose.
- **Teach and test:** purpose questions; mastery = *để* clauses in explanations.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `degree-words` · A2 · grammar
- **Form:** *rất*, *lắm*, *quá*, *hơi*, *khá*, *cực kỳ* [I].
- **Meaning and use:** *quá* as "too" and as an exclamation; *hơi* (a bit) often negative-tinged.
- **Typical errors:** stacking *rất* and *lắm*; *quá* read as always negative.
- **Teach and test:** intensity scales; mastery = correct position for each degree word.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `cung-and-deu` · A2 · grammar
- **Form:** *cũng*, *đều* before the verb; when both occur the order is *cũng đều* [I].
- **Meaning and use:** also; all/both. *đều cũng* is not the taught form. *cũng* as the "me too" reply is met as a chunk at A1 (`con-as-for-topic-switch`).
- **Typical errors:** placing *cũng* at the end like English "too"; putting *đều* before *cũng*.
- **Teach and test:** position tasks; mastery = correct position and order in free production.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `reduplicatives-intro` · A2 · grammar
- **Form:** full and partial doubled words as single words [I].
- **Meaning and use:** softening or intensifying; recognition first, the frequent ones produced (map §3 counts them with the base when only degree changes).
- **Typical errors:** splitting them as two words; inventing doubles.
- **Teach and test:** recognition in reading; mastery = meaning of frequent doubles recognised.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `still-no-longer-about-to` · A2 · grammar
- **Form:** *vẫn*, *còn*, *vẫn còn* before the verb; *nữa* after it; *không ... nữa*; *sắp* before the verb, often with final *rồi*; *định* before the verb for 'intend to' [I].
- **Meaning and use:** continuation, cessation and imminence, the "phase" meanings English carries with still/anymore/about to.
- **Typical errors:** *còn* (still) confused with contrastive *còn* (as for, `con-as-for-topic-switch`); *nữa* placed before the verb.
- **Teach and test:** timeline pictures (still raining, no longer raining, about to rain); mastery = correct choice and position in narration.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `duration-bao-lau` · A2 · grammar
- **Form:** *bao lâu*; a length of time after the verb; *được* plus time (so far); *mất* plus time (taken); *từ ... đến* [I].
- **Meaning and use:** how long something has lasted or took; *trong* plus time for "within".
- **Typical errors:** placing the duration before the verb (zh-Hans, hi); *khi nào* for "how long".
- **Teach and test:** journey and study-time questions; mastery = correct question and answer frames.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `advice-and-obligation-nen-phai` · A2 · grammar
- **Form:** *nên*, *không nên*; *phải*, *cần phải*; *không cần*, *không phải* (no need) [I].
- **Meaning and use:** advice versus duty; *không phải* plus verb is "don't have to", not prohibition.
- **Typical errors:** *không phải* read as "must not"; *phải* for polite advice (too strong).
- **Teach and test:** advice-column scenarios; mastery = correct strength for the situation.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `ordinals-and-fractions` · A2 · grammar
- **Form:** *thứ* plus number; special *thứ nhất* and *thứ tư*; *lần thứ*; *nửa*, *rưỡi*, *phần* [I] (verify).
- **Meaning and use:** rankings, floors, the nth time, halves; percentages recognised (`large-numbers-and-figures`).
- **Typical errors:** *thứ một* by analogy; confusing weekday *thứ* with ordinal *thứ*.
- **Teach and test:** race results and recipes; mastery = correct ordinals including the special forms.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `measure-words-and-containers` · A2 · grammar
- **Form:** *cân*/*ký*, *lạng*, *chai*, *cốc*/*ly*, *bát*/*chén*, *đĩa*, *gói*, *hộp* between number and noun [I].
- **Meaning and use:** market and café quantities; Northern taught, Southern accepted.
- **Typical errors:** adding a classifier as well; *ký* marked wrong (it must not be).
- **Teach and test:** market role-play; mastery = correct measure in orders.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `only-chi-thoi` · A2 · grammar
- **Form:** *chỉ* before the verb or the number; final *thôi*; *chỉ ... thôi* together; contrast with *mới* "only then" (`just-vua-moi`) [I].
- **Meaning and use:** restriction in shopping, prices, quantities and time; *thôi* alone at the end softens ("that's all", "just").
- **Typical errors:** *chỉ* placed at the end like English "only"; *thôi* read only as the verb "stop, enough"; *mới* and *chỉ* swapped.
- **Teach and test:** shop and quantity tasks; mastery = *chỉ* in the right position, with or without *thôi*, in 8 of 10 items on two days, plus one productive use in a purchase.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `means-bang-and-about-ve` · A2 · grammar
- **Form:** verb plus *bằng* plus means, instrument, material or language; verbs of talking and knowing plus *về* plus the topic [I].
- **Meaning and use:** by bus, with chopsticks, made of wood, in Vietnamese; *về* "about" is told apart from the motion verb *về* "go back" (`location-o-and-motion-verbs`).
- **Typical errors:** *với* for the instrument (it means "together with"); means *bằng* confused with equality *bằng* (`comparatives`); *về* left out after *nói*.
- **Teach and test:** transport and food pictures; sort means-*bằng* from equality-*bằng*; mastery = 8 of 10 on two days and one productive use about how you travel.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `shopping-money-vocab` · A2 · vocabulary
- **Scope:** prices, discounts, cash, QR bank transfer, e-wallets, receipts.
- **Size and band:** about 50 items, drawn from rank band 1,001–2,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** classifier or measure, spoken shortenings (*k* for thousand) tagged as spoken.
- **Teach and test:** checkout tasks; mastery = complete a purchase including payment method.

#### `travel-transport-vocab` · A2 · vocabulary
- **Scope:** motorbikes, ride-hailing, buses, trains, sleeper coaches, tickets, announcements.
- **Size and band:** about 50 items, drawn from rank band 1,001–2,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** announcement listening; mastery = book and follow a trip.

#### `health-vocab` · A2 · vocabulary
- **Scope:** illness (*ốm* North, *bệnh* South), symptoms with *bị*, clinic, pharmacy.
- **Size and band:** about 50 items, drawn from rank band 1,001–2,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** pharmacy role-play; mastery = describe symptoms with *bị*.

#### `daily-routine-vocab` · A2 · vocabulary
- **Scope:** routine verbs with time words; *mỗi* (*mỗi ngày*) and *tất cả* as A2 chunks (the full quantifier contrast stays in `quantifiers-moi-moi-tung`, B1).
- **Size and band:** about 50 items, drawn from rank band 1,001–2,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** my-day tasks; mastery = describe a day in order.

#### `leisure-sports-vocab` · A2 · vocabulary
- **Scope:** football, badminton, karaoke, cafés, going out.
- **Size and band:** about 50 items, drawn from rank band 1,001–2,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** invitation tasks; mastery = discuss weekend plans.

#### `describing-people` · A2 · vocabulary
- **Scope:** appearance and character, with comparatives.
- **Size and band:** about 50 items, drawn from rank band 1,001–2,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Register boundary:** comments on weight and looks are more direct than in en, es, fr [I]; recognised, not modelled for production.
- **Teach and test:** describe-a-person tasks; mastery = description with three features.

#### `feelings-vocab` · A2 · vocabulary
- **Scope:** feelings and moods, often with *thấy* (feel) [I].
- **Size and band:** about 50 items, drawn from rank band 1,001–2,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** emotion cards; mastery = say how you feel and why.

#### `nature-and-animals-vocab` · A2 · vocabulary
- **Scope:** rivers, rice fields, mountains, sea, plants, animals with *con*/*cây*.
- **Size and band:** about 50 items, drawn from rank band 1,001–2,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** picture labelling with classifiers; mastery = correct classifier plus noun.

#### `tet-festivals-and-customs-vocab` · A2 · vocabulary
- **Scope:** Tết and the lunar new year, mid-autumn festival, death anniversaries (*giỗ*), lucky money (*lì xì*), the ancestors' altar, pagodas and temples [I].
- **Size and band:** about 40 items; hand-pinned *(planning number)*.
- **Each entry carries:** lunar/solar calendar tag, culture note, Northern/Southern variant where one exists.
- **Register boundary:** religious and ancestor practices described neutrally; reviewed under brief §6.
- **Teach and test:** reading festival ads and greetings; mastery = explain three Tết customs in simple words.

#### `hoi-vs-nga` · A2 · pronunciation
- **Contrast:** *hỏi* (Hanoi: mainly low falling, with a final rise in careful speech) versus *ngã* (rising with a break), distinct in Hanoi, merged in the South [I; KB].
- **Minimal-pair families:** the same syllable with hook versus tilde.
- **Scoring:** transcript-only; Southern merger accepted in speech, but the spelling is graded; the scorer accepts both *hỏi* shapes.
- **Teach and test:** discrimination drills; spelling items for frequent words.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on *hỏi*/*ngã* discrimination and on spelling frequent words, on two days.

#### `short-vowels-a-breve-circumflex` · A2 · pronunciation
- **Contrast:** *ă*/*â* as short partners of *a*/*ơ*; length with the final consonant.
- **Teach and test:** minimal pairs by label; dictation.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on minimal-pair discrimination and dictation, on two days.

#### `centring-diphthongs` · A2 · pronunciation
- **Contrast:** *ia*/*iê*, *ua*/*uô*, *ưa*/*ươ* spelled by whether a final follows; *iê* is written *yê* at the start of a syllable and after the glide *u*, and *ia* as *ya* after the glide *u*; tone mark position on each (QD rule [V, secondary]).
- **Onsets *qu* and *gi*:** the *u* and *i* belong to the onset, not to a *ua*/*ia* diphthong, so the mark goes on the next vowel [I].
- **Teach and test:** spelling-rule drills; mastery = correct spelling and mark position, 8 of 10 on two days (written, so reachable without speech scoring).

#### `southern-sounds-recognition` · A2 · pronunciation
- **Contrast:** five tones, *v*/*d* as y-like sounds, merged finals [I].
- **Scoring:** recognition only; Southern production accepted, never required.
- **Teach and test:** paired North/South clips; mastery = comprehension of slow Southern speech.

#### `tones-in-fast-speech` · A2 · pronunciation
- **Contrast:** tone shapes compressed in connected speech; grammar words shortened.
- **Teach and test:** listening at natural speed with slow-down; scored by transcript only.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on dictation of short natural-speed phrases (tone marks scored in the written answer), on two days.

#### `question-intonation` · A2 · pronunciation
- **Contrast:** particle-less and echo questions versus statements: raised pitch register, especially on the final syllable, and final lengthening, with the lexical tones kept (Đỗ, Trần and Boulakia 1998; Hạ 2012) [I].
- **Scoring:** recognition and feedback only; never fails an item; does not count for level-up (D8).
- **Teach and test:** question-or-statement judgements on clips and TTS pairs; shadowing with feedback.
- **Mastery (receptive):** 8 of 10 question-or-statement judgements, on two days.

#### `tone-combinations` · A2 · pronunciation
- **Contrast:** the 36 ordered tone pairs across two-syllable words; each tone keeps its shape next to another [I; teaching practice].
- **Scoring:** transcript-only today; later pitch scoring per syllable.
- **Teach and test:** pair drills on frequent two-syllable words; shadowing.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on naming both tones of two-syllable words heard, on two days.

#### `everyday-connectors` · A2 · phrasing
- **Situation:** joining simple sentences in speech and short writing.
- **Teach and test:** write a five-sentence paragraph; mastery = three different connectors.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `invitations-and-arrangements` · A2 · phrasing
- **Situation:** inviting, accepting, declining with a reason or "next time".
- **Register boundary:** direct refusal is face-threatening; a reason or promise is expected [I].
- **Teach and test:** chat role-play; mastery = a polite decline.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `online-transactions` · A2 · phrasing
- **Situation:** shopping and food apps, ride booking, cash on delivery, confirmations.
- **Teach and test:** app-screen reading; mastery = complete an order flow.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `relaying-the-main-point` · A2 · phrasing
- **Situation:** passing on the gist of a notice or announcement.
- **Teach and test:** relay tasks; mastery = main point and one detail relayed.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `group-task-language` · A2 · phrasing
- **Situation:** asking others' views, suggesting, dividing a task.
- **Teach and test:** group chat simulation; mastery = suggest and assign.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `telling-what-you-did` · A2 · phrasing
- **Situation:** short past narratives with *đã*, *rồi*, *xong*, *sau đó*.
- **Teach and test:** weekend story; mastery = ordered events without over-using *đã*.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `wishes-and-congratulations` · A2 · phrasing
- **Situation:** Tết, birthdays, weddings, exams, new jobs, recovery; in person and by message.
- **Frame by label:** *chúc* plus the addressee's kinship word plus the wish; *chúc mừng* for congratulations [I].
- **Register boundary:** to elders the kinship word and *ạ* are expected; wishes for health and peace before wealth to the old [I].
- **Teach and test:** card-writing and voice-message tasks; mastery = a wish with the right kinship word.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `interjections-and-backchannels` · A2 · phrasing
- **Situation:** reacting and showing you are listening: *ừ*, *ờ*, *dạ*, *ôi*, *ồ*, *trời ơi* [I].
- **Register boundary:** *ừ* and *ờ* only to equals or younger people; *dạ* to elders; *trời ơi* casual.
- **Teach and test:** listening for reactions; choose-the-reply items; mastery = no *ừ* to an elder.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `polite-requests` · A2 · register
- **Situation:** *làm ơn*, *cho ... với*, *nhờ*, *được không*, softened with *nhé*, *ạ*.
- **Register boundary:** *làm ơn* can sound impatient in some contexts [I] (verify).
- **Teach and test:** request scenarios; mastery = a softened request to a stranger.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `informal-messages` · A2 · register
- **Situation:** chat abbreviations and text without marks; read, not produced in graded writing.
- **Teach and test:** reading chat screenshots (Okiri-made); mastery = understand five common chat spellings.
- **Feed:** recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (§2 preamble).

#### `northern-southern-vocabulary` · A2 · register
- **Situation:** frequent pairs (bowl, spoon, pork, corn, fruit, ill, yes); Northern produced, both accepted.
- **Teach and test:** pair matching; mastery = recognise both forms.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `calling-people-oi` · A2 · register
- **Situation:** kinship word plus *ơi* to call a server, seller, friend.
- **Register boundary:** shouting *ơi* is normal in markets and restaurants [I].
- **Teach and test:** restaurant role-play; mastery = correct kinship word plus *ơi*.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

### B1

#### `topic-thi` · B1 · grammar
- **Form:** topic or frame phrase plus *thì* plus comment; object fronting without *thì* [I].
- **Meaning and use:** sets the frame (time, condition, contrast) and topicalises; very frequent in speech, also as a filler (`spoken-fillers`).
- **Typical errors:** zh-Hans learners equate it with a Mandarin pause particle (partly right); others avoid it and sound flat.
- **Teach and test:** contrast pairs with and without *thì*; mastery = *thì* used for contrastive topics in speaking tasks.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `relative-clauses-ma` · B1 · grammar
- **Form:** noun plus clause, with or without *mà* [I].
- **Meaning and use:** modifier after the noun, like adjectives; *mà* more frequent in speech and to avoid ambiguity.
- **Typical errors:** zh-Hans and hi learners put the clause before the noun; en learners look for a "who/which" pronoun.
- **Teach and test:** combine-two-sentences items; mastery = correct order in writing.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `reported-speech` · B1 · grammar
- **Form:** *nói*, *bảo*, *hỏi* plus *rằng*, *là* or nothing [I].
- **Meaning and use:** no backshift; pronouns re-chosen for the new speaker-listener pair.
- **Typical errors:** es, fr, pt-BR learners try to backshift; keeping the original kinship pronouns.
- **Teach and test:** relay tasks; mastery = correct pronoun re-choice in reports.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `concession-tuy-nhung` · B1 · grammar
- **Form:** *tuy*, *mặc dù*, *dù* paired with *nhưng*; *dù sao* [I].
- **Meaning and use:** both halves marked, unlike English "although".
- **Typical errors:** en learners drop *nhưng*, which is accepted in speech but expected in writing [I].
- **Teach and test:** join-the-clauses items; mastery = paired form in writing.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `cang-cang` · B1 · grammar
- **Form:** *càng ... càng*; *ngày càng* [I].
- **Meaning and use:** proportional change and increasing trends.
- **Typical errors:** a comparative word added after the adjective.
- **Teach and test:** trend descriptions; mastery = correct frame in two-clause items.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `quantifiers-moi-moi-tung` · B1 · grammar
- **Form:** *mỗi*, *mọi*, *từng*, *cả*, *tất cả*, *toàn bộ*, *hết* [I].
- **Meaning and use:** each (distributive), every, one by one, whole, all; *hết* after the verb.
- **Typical errors:** *mỗi* and *mọi* swapped; *tất cả* placed after the noun.
- **Teach and test:** picture sets; mastery = correct quantifier for distributive versus collective.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `reciprocal-and-reflexive` · B1 · grammar
- **Form:** *nhau*, *tự*, *chính* plus pronoun [I].
- **Meaning and use:** each other; by oneself; oneself emphatic.
- **Typical errors:** *tự* placed after the verb; *nhau* with a singular subject.
- **Teach and test:** action pictures; mastery = correct reciprocal and reflexive forms.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `causatives` · B1 · grammar
- **Form:** *bắt*, *khiến*, *làm cho*, *để cho* [I].
- **Meaning and use:** force, cause (often emotions), let.
- **Typical errors:** *cho* alone for "make someone".
- **Teach and test:** cause-effect stories; mastery = correct causer verb by meaning.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `result-complements` · B1 · grammar
- **Form:** verb plus *thấy*, *được*, *nổi*, *xong*, *mất* [I].
- **Meaning and use:** perceived, managed, able (with effort), finished, lost; negated as verb plus *không* plus result.
- **Typical errors:** omitting the result (*nhìn* vs *nhìn thấy*); wrong negation position.
- **Teach and test:** contrast pairs; mastery = correct complement in narration.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `negation-extended` · B1 · grammar
- **Form:** *chẳng*, *chả*, *không ... đâu*, *có ... đâu*, *không hề*, *chưa hề* [I].
- **Meaning and use:** emphatic and contradicting denial; *chả* Northern colloquial.
- **Typical errors:** *đâu* read as "where" in these frames.
- **Teach and test:** listening for emphatic denial; mastery = understand and use *không ... đâu*.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `question-particles-extended` · B1 · grammar
- **Form:** *hả*, *à*, *chứ*, *sao*, *nhỉ*, *cơ*, *vậy*/*thế* [I].
- **Meaning and use:** each signals expectation: surprise, assumed yes, seeking agreement, softening. *nhỉ* (Northern) seeks agreement after statements and, after question words, is a self-directed "I wonder / remind me" softener; Southern speech uses *ha*/*hen* for the agreement-seeking use [I].
- **Typical errors:** *hả* to elders (too casual); *nhỉ* in a request to an elder with no *ạ*.
- **Teach and test:** match particle to the speaker's attitude; mastery = appropriate particle in role-play.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `indefinite-question-words` · B1 · grammar
- **Form:** question word plus *cũng*; question words in negatives [I].
- **Meaning and use:** anyone, anything, anywhere; nobody, nothing in negatives.
- **Typical errors:** looking for separate indefinite words.
- **Teach and test:** transformation items; mastery = correct forms in free production.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `time-clauses` · B1 · grammar
- **Form:** *trước khi*, *sau khi*, *trong khi*, *từ khi*, *cho đến khi*; *vừa ... vừa* [I].
- **Meaning and use:** time-clause first is the default.
- **Typical errors:** *sau khi* with a noun (needs *sau*).
- **Teach and test:** story sequencing; mastery = varied time clauses in narration.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `emphasis-chinh-ngay-ca` · B1 · grammar
- **Form:** *chính*, *ngay*, *cả ... cũng*, *đến ... cũng* [I].
- **Meaning and use:** the very one, right (here/now), even.
- **Typical errors:** *cũng* omitted in the even-frame.
- **Teach and test:** emphasis transformations; mastery = correct even-frames.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `indirect-questions` · B1 · grammar
- **Form:** *không biết ... không*, *hỏi ... có ... không*, *xem ... không*, *liệu*; question words kept in place after *biết* and *hỏi* [I].
- **Meaning and use:** wondering, asking on someone's behalf, polite enquiry; *không biết* at the start softens a question.
- **Typical errors:** en learners use an "if/whether" word that does not exist; dropping the final *không*.
- **Teach and test:** relay-a-question tasks; mastery = correct embedded frames in mediation tasks.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `reduplication-patterns` · B1 · grammar
- **Form:** full doubles, partial doubles (shared initial or shared rhyme), and tone-register harmony between the halves: both from {*ngang*, *sắc*, *hỏi*} or both from {*huyền*, *ngã*, *nặng*} [I] (verify); ideophonic sound and shape words [I; NDH].
- **Meaning and use:** softening (a bit), intensifying, vividness; many doubled words are lexicalised and are their own words (map §3).
- **Typical errors:** inventing doubles from any adjective; a copied half whose tone breaks the register harmony.
- **Teach and test:** recognition and meaning-guessing in reading; production limited to frequent lexicalised items; mastery = meaning of new doubles guessed in context, 8 of 10 on two days, and the harmony rule applied in a choose-the-tone item.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `epistemic-hedges` · B1 · grammar
- **Level:** re-levelled from B2 to B1 by the resolver (9 December): *chắc*, *hình như*, *có lẽ* and *có vẻ* are everyday conversation words; *chắc* and *hình như* may be met as chunks earlier. `hedging-and-nuance` stays at B2.
- **Form:** *có lẽ*, *hình như*, *chắc*, *có vẻ*, *dường như*; hearsay *nghe nói*, *nghe đâu* [I].
- **Meaning and use:** degrees of certainty and second-hand information (the nearest Vietnamese has to evidentials, lexical only).
- **Typical errors:** *chắc* read as "sure" (often "probably") [I].
- **Teach and test:** certainty scales; mastery = hedge strength matched to evidence.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `work-and-study-vocab` · B1 · vocabulary
- **Scope:** jobs, offices, applications, schools, universities; Sino-Vietnamese terms linked to `sino-vietnamese-roots`.
- **Size and band:** about 60 items, drawn from rank band 2,001–3,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** CV and timetable tasks; mastery = describe your work or study.

#### `technology-internet-vocab` · B1 · vocabulary
- **Scope:** devices, apps, online services; English loans and Vietnamese forms both accepted.
- **Size and band:** about 60 items, drawn from rank band 2,001–3,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** settings-screen reading; mastery = explain a tech problem.

#### `housing-vocab` · B1 · vocabulary
- **Scope:** renting, deposits, utilities, alleys, neighbours.
- **Size and band:** about 60 items, drawn from rank band 2,001–3,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** rental ad reading; mastery = ask about a rental.

#### `everyday-admin-vocab` · B1 · vocabulary
- **Scope:** identity cards, residence registration, visas, banks, forms.
- **Size and band:** about 60 items, drawn from rank band 2,001–3,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** form filling; mastery = complete an admin form.

#### `false-friends` · B1 · vocabulary
- **Scope:** French-era loans with shifted meaning; Sino-Vietnamese words whose meaning differs from the Chinese source (zh-Hans); keyed by native language.
- **Size and band:** about 30 items per native language; hand-picked *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** contrast cards per native language; mastery = correct meaning in context.

#### `sino-vietnamese-roots` · B1 · vocabulary
- **Scope:** frequent Sino-Vietnamese syllables as meaning units for guessing compounds.
- **Size and band:** about 150 roots, drawn from rank band 2,001–3,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** root meaning, a few transparent compounds by label, register (formal).
- **Teach and test:** compound-guessing; mastery = correct guesses on unseen transparent compounds.

#### `loanwords` · B1 · vocabulary
- **Scope:** French-era loans (food, household, transport) and English loans; respelling conventions.
- **Size and band:** about 60 items, drawn from rank band 2,001–3,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Teach and test:** loan recognition; mastery = recognise respelt loans in reading.

#### `extended-kinship-and-in-laws` · B1 · vocabulary
- **Scope:** *nội* (father's side) and *ngoại* (mother's side). Northern (taught): *bác* for a parent's **older** sibling on either side; *chú* for the father's younger brother; *cô* for the father's younger sister; *cậu* for the mother's brother (younger, in Northern usage); *dì* for the mother's younger sister. Southern (accepted): *dì* for a mother's sister of any age, *bác* for the father's older sibling, *cậu* for a mother's brother of any age. Relatives by marriage: *thím* (wife of *chú*), *mợ* (wife of *cậu*), *dượng* (husband of *cô* or *dì*); in-laws; birth-order names (*cả* in the North; *Hai*, *Ba* in the South) [I] (verify).
- **Size and band:** about 25 terms; hand-pinned (§4.5, B1).
- **Each entry carries:** side, relative age, region, and whether the word also serves as a pronoun.
- **Register boundary:** Southern birth-order address starts at *Hai* for the eldest [I]; recognised, not required. Southern kinship uses are accepted, never marked wrong.
- **Teach and test:** family-tree tasks with both sides; mastery = correct term for six relatives (Northern or Southern system accepted), on two days.

#### `final-particle-intonation` · B1 · pronunciation
- **Contrast:** attitude through particles, length and pitch range, tones unchanged.
- **Scoring:** feedback only; not scored.
- **Teach and test:** listen-and-judge-attitude items.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 listen-and-judge-attitude items, on two days.

#### `connected-speech-reductions` · B1 · pronunciation
- **Contrast:** Southern fused third-person forms, colloquial negation, Northern fast forms; recognition only.
- **Scoring:** never required in production.
- **Teach and test:** listening with full-form transcripts.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on matching fast forms to their full forms, on two days.

#### `discourse-particles` · B1 · phrasing
- **Situation:** attitude in spoken turns: *mà*, *chứ*, *đấy*, *cơ*, *thôi*, *kìa*, *đi*.
- **Register boundary:** several are too familiar for elders without *ạ*.
- **Teach and test:** choose-the-particle in dialogue; mastery = appropriate particle in two contexts each.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `spoken-fillers` · B1 · phrasing
- **Situation:** buying time: *thì*, *kiểu*, *cái*, hesitation sounds.
- **Register boundary:** *kiểu* is youthful [I].
- **Teach and test:** listening; recognition first, then choose-the-filler in a turn.
- **Mastery:** the fitting filler chosen in 8 of 10 turns, and ten fillers recognised in clips, on two days.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `idioms` · B1 · phrasing
- **Situation:** high-frequency idioms with register labels.
- **Teach and test:** meaning-in-context; mastery = correct use of three idioms.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `sequencing-a-story` · B1 · phrasing
- **Situation:** stories and plots with time clauses and sequence words.
- **Teach and test:** retell a short clip; mastery = clear sequence.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `expressing-opinion` · B1 · phrasing
- **Situation:** opinions with *nghĩ*, *thấy*, *theo* plus a pronoun [I].
- **Register boundary:** blunt disagreement with elders avoided.
- **Teach and test:** opinion prompts; mastery = opinion plus reason.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `cause-and-consequence` · B1 · phrasing
- **Situation:** reasons and results with *vì*, *do*, *nên*, *vì vậy*, *cho nên*.
- **Teach and test:** explain-why tasks; mastery = linked cause and result.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `complaints-and-problems` · B1 · phrasing
- **Situation:** problems with *bị*, polite complaints in shops, offices, rentals.
- **Register boundary:** face-saving softeners expected.
- **Teach and test:** complaint role-play; mastery = problem stated and fix requested politely.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `hopes-plans-ambitions` · B1 · phrasing
- **Situation:** *hy vọng*, *dự định*, *muốn*, *ước*.
- **Teach and test:** future-plan tasks; mastery = plan and hope distinguished.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `online-comments-and-replies` · B1 · phrasing
- **Situation:** comments, replies, clarifications, with online pronoun choices.
- **Teach and test:** reply-to-post tasks on Okiri-made posts; mastery = relevant reply.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `summarising-a-short-text` · B1 · phrasing
- **Situation:** passing on a short clear text.
- **Teach and test:** summary tasks; mastery = key points kept.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `checking-understanding` · B1 · phrasing
- **Situation:** repeating back, asking for repetition, confirming with *phải không*.
- **Teach and test:** dictation-confirmation tasks; mastery = confirm details correctly.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `informal-go-between` · B1 · phrasing
- **Situation:** relaying between two people, re-choosing the pronoun pair for each side.
- **Teach and test:** three-party simulations; mastery = correct pairs for both sides.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `formal-register` · B1 · register
- **Situation:** formal emails and letters: *Kính gửi*, *Quý khách*, *chúng tôi*, letter layout.
- **Register boundary:** no kinship pronouns in official letters.
- **Teach and test:** email writing; mastery = correct opening, closing and pronouns.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `code-switching-with-english` · B1 · register
- **Situation:** urban mixing; recognised without being marked wrong.
- **Teach and test:** listening to mixed speech; mastery = comprehension, not production.
- **Mastery evidence:** comprehension items at 8 of 10 on two days; no production scored.
- **Feed:** recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (§2 preamble).

#### `respect-vocabulary` · B1 · register
- **Situation:** *xin phép*, *kính*, *cụ*; face-saving refusals.
- **Teach and test:** elder and ceremony scenarios; mastery = polite refusal.
- **Mastery evidence:** in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

### B2

#### `nominalisers` · B2 · grammar
- **Form:** *sự*, *việc*, *cuộc*, *nỗi*, *niềm*, *tính* before a verb or adjective [I].
- **Meaning and use:** action, event, sorrow-type and joy-type feelings, quality; the backbone of formal writing.
- **Typical errors:** *sự* on everything (en "-tion" transfer); *nỗi* with positive feelings.
- **Teach and test:** sorting by meaning class; mastery = correct nominaliser in formal writing.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `passive-agent-do-boi` · B2 · grammar
- **Form:** *do*, *bởi* for the doer; neutral *được* in news and reports [I].
- **Meaning and use:** written, neutral passives versus the affective *bị*/*được* of A2.
- **Typical errors:** *bị* in neutral reports.
- **Teach and test:** news transformation items; mastery = neutral passive in reports.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `formal-clause-linking` · B2 · grammar
- **Form:** *tuy nhiên*, *do đó*, *vì vậy*, *ngoài ra*, *bên cạnh đó*, *nhằm*, *nhờ* [I].
- **Meaning and use:** written linking; *nhờ* for positive causes versus *do*/*vì* neutral.
- **Typical errors:** spoken connectors in formal essays.
- **Teach and test:** paragraph rewriting; mastery = formal linking in essays.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `large-numbers-and-figures` · B2 · grammar
- **Form:** *triệu*, *tỷ*, *nghìn tỷ*, *phần trăm*; comma for decimal, dot for thousands (verify) [I].
- **Meaning and use:** reading news figures aloud and correctly.
- **Typical errors:** en learners misread the separators.
- **Teach and test:** figure-reading in news; mastery = correct values from headlines.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `long-noun-phrases` · B2 · grammar
- **Form:** head noun first, then stacked modifiers and clauses [I].
- **Meaning and use:** reading news and reports from the head outwards.
- **Typical errors:** zh-Hans learners read right-to-left modifier order.
- **Teach and test:** bracket-the-phrase reading tasks; mastery = correct head identified.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `cleft-and-emphasis` · B2 · grammar
- **Form:** *chính ... là*, *là ... mà*; sarcastic emphatic patterns recognised [I].
- **Meaning and use:** focus and contrastive emphasis.
- **Typical errors:** overuse in neutral statements.
- **Teach and test:** focus transformations; mastery = correct focus in arguments.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `headline-grammar` · B2 · grammar
- **Form:** dropped function words, stacked noun phrases; recognition only.
- **Meaning and use:** reading headlines; never produced.
- **Typical errors:** reading headlines as fragments without a verb.
- **Teach and test:** match headline to story; mastery = gist from headlines.
- **Feed:** recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (§2 preamble).

#### `counterfactuals-gia-ma-le-ra` · B2 · grammar
- **Form:** *giá mà*, *giá như*; *nếu ... thì đã*; *lẽ ra*, *đáng lẽ*; *suýt* [I].
- **Meaning and use:** if only, what would have happened, should have, nearly; unreal meaning from these words and *đã*, not from verb forms.
- **Typical errors:** es, fr, pt-BR learners look for a special verb form; *lẽ ra* used for present advice.
- **Teach and test:** regret and near-miss stories; mastery = correct counterfactual frames in speaking tasks.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `news-and-media-vocab` · B2 · vocabulary
- **Scope:** broadcast and press vocabulary, mostly Sino-Vietnamese; ranked from a written profile once one is cleared (§4.2).
- **Size and band:** about 80 items, drawn from rank band 3,001–5,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** headline reading; mastery = news gist.

#### `society-politics-vocab` · B2 · vocabulary
- **Scope:** state bodies, elections, law, social questions as worded in the press.
- **Size and band:** about 80 items, drawn from rank band 3,001–5,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Register boundary:** sensitive topics follow brief §6; neutral wording only.
- **Teach and test:** explain an institution; mastery = correct terms in summaries.

#### `business-and-economy-vocab` · B2 · vocabulary
- **Scope:** companies, jobs market, prices, finance, trade.
- **Size and band:** about 80 items, drawn from rank band 3,001–5,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** report reading; mastery = summarise an economic news item.

#### `science-environment-vocab` · B2 · vocabulary
- **Scope:** climate, floods, typhoons, energy, the Mekong delta, health research.
- **Size and band:** about 80 items, drawn from rank band 3,001–5,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** explainer reading; mastery = explain an environmental issue.

#### `arts-culture-vocab` · B2 · vocabulary
- **Scope:** film, music, literature, reviews.
- **Size and band:** about 80 items, drawn from rank band 3,001–5,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** review writing; mastery = short review.

#### `word-building` · B2 · vocabulary
- **Scope:** compounds from Sino-Vietnamese and native parts; Sino-Vietnamese modifier-first versus native head-first order inside compounds [I].
- **Size and band:** about 40 patterns with their commonest compounds, drawn from rank band 3,001–5,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** compound analysis; mastery = guess unseen compounds.

#### `contrastive-emphasis` · B2 · pronunciation
- **Contrast:** length, loudness, particles for contrast; tones unchanged.
- **Scoring:** feedback only.
- **Teach and test:** correction dialogues.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on identifying the contrasted word in clips, on two days.

#### `broadcast-pronunciation` · B2 · pronunciation
- **Contrast:** careful Hanoi-based news speech, some speakers keeping *r*, *s*, *tr* distinct.
- **Scoring:** optional in production; never required.
- **Teach and test:** news listening and shadowing.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 comprehension items on news clips, on two days.

#### `argument-connectors` · B2 · phrasing
- **Situation:** adding, contrasting, conceding, concluding.
- **Teach and test:** argument outlines; mastery = connectors in a structured argument.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `concession-and-opposition` · B2 · phrasing
- **Situation:** conceding a point, setting out the opposite.
- **Teach and test:** debate turns; mastery = concession plus counterpoint.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `facilitating-a-discussion` · B2 · phrasing
- **Situation:** inviting reactions and building on ideas.
- **Teach and test:** group simulations; mastery = invite and build.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `hedging-and-nuance` · B2 · phrasing
- **Situation:** softening claims with hedges and particles.
- **Teach and test:** rewrite-to-soften; mastery = appropriate hedging.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `online-collaboration` · B2 · phrasing
- **Situation:** linking online contributions, resolving misunderstandings.
- **Teach and test:** shared-doc simulation; mastery = constructive replies.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `polite-disagreement` · B2 · phrasing
- **Situation:** disagreeing without loss of face, indirectly, with the right pair.
- **Register boundary:** direct contradiction of elders avoided.
- **Teach and test:** disagreement role-plays; mastery = indirect disagreement.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `reformulating` · B2 · phrasing
- **Situation:** saying it another way, clarifying.
- **Teach and test:** paraphrase tasks; mastery = meaning kept.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `relaying-detailed-arguments` · B2 · phrasing
- **Situation:** relaying detailed information and arguments.
- **Teach and test:** mediation tasks; mastery = arguments relayed accurately.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `structuring-an-argument` · B2 · phrasing
- **Situation:** introducing, developing, concluding.
- **Teach and test:** essay plans; mastery = coherent structure.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `verb-noun-collocations` · B2 · phrasing
- **Situation:** fixed verb-noun pairs of formal Vietnamese.
- **Teach and test:** collocation matching; mastery = correct pairs in formal writing.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `professional-writing-register` · B2 · register
- **Situation:** reports, minutes, work emails.
- **Teach and test:** write a report; mastery = formal register throughout.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `colloquial-and-youth-speech` · B2 · register
- **Situation:** youth and street words, online slang, mixed English.
- **Register boundary:** recognised first; produced only in chat tasks.
- **Teach and test:** slang recognition; mastery = meaning and fit judged correctly.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `southern-speech-in-media` · B2 · register
- **Situation:** Saigon speech in films, vlogs, comedy at normal speed.
- **Register boundary:** Southern forms accepted, never required.
- **Teach and test:** Southern clips; mastery = comprehension at normal speed.
- **Mastery evidence:** in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

### C1

#### `literary-particles-recognition` · C1 · grammar
- **Form:** *chăng*, *ư*, *há* and other literary particles; recognition only [I].
- **Meaning and use:** rhetorical questions and literary tone in literature, songs, speeches.
- **Typical errors:** reading them as errors or dialect.
- **Teach and test:** reading with glosses; mastery = rhetorical force recognised.
- **Feed:** recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (§2 preamble).

#### `legal-and-administrative-formulas` · C1 · grammar
- **Form:** fixed formulas of notices, contracts, regulations [I].
- **Meaning and use:** reading official texts; limited production in formal letters.
- **Typical errors:** mixing spoken and formal forms.
- **Teach and test:** notice reading; mastery = obligations, deadlines and parties identified in 8 of 10 items across two notices, and one formula used correctly in a formal letter, on two days.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `ellipsis-in-speech` · C1 · grammar
- **Form:** dropped subjects, objects and pronouns [I].
- **Meaning and use:** fast conversation; recovered from context and the pronoun pair in force.
- **Typical errors:** learners over-supply pronouns and sound stiff.
- **Teach and test:** listening with gap reconstruction; mastery = dropped referents recovered in 8 of 10 clip items, and a four-turn reply with natural pronoun omission judged acceptable by the rubric, on two days.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `academic-lexicon` · C1 · vocabulary
- **Scope:** Sino-Vietnamese academic and specialist vocabulary.
- **Size and band:** about 100 items, drawn from rank band 5,001–8,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** abstract reading; mastery = key terms recalled.

#### `proverbs-and-references` · C1 · vocabulary
- **Scope:** proverbs, folk verse, classic lines quoted in speech; PD sources only (`asian.md` §8 [V-doc]).
- **Size and band:** about 100 items, drawn from rank band 5,001–8,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** meaning-in-context; mastery = explain three proverbs.

#### `synonym-precision` · C1 · vocabulary
- **Scope:** Sino-Vietnamese versus native near-synonyms by register and tone.
- **Size and band:** about 100 items, drawn from rank band 5,001–8,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** choose-the-word by register; mastery = correct register choice.

#### `four-syllable-idioms` · C1 · vocabulary
- **Scope:** four-syllable fixed expressions and doubled patterns.
- **Size and band:** about 100 items, drawn from rank band 5,001–8,000 (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** meaning-in-context; mastery = use three appropriately.

#### `expressive-intonation` · C1 · pronunciation
- **Contrast:** surprise, irony, impatience, warmth over the tones.
- **Scoring:** feedback only.
- **Teach and test:** attitude recognition in clips.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 attitude-identification items, on two days.

#### `central-and-regional-accents` · C1 · pronunciation
- **Contrast:** Huế and North Central speech, rural Northern features; recognition only.
- **Teach and test:** subtitled clips; mastery = gist at moderate speed.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 gist items on subtitled Central clips, on two days.

#### `debate-and-persuasion` · C1 · phrasing
- **Situation:** persuading, rebutting, holding the floor.
- **Teach and test:** debate simulations; mastery = rebuttal with evidence.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `explaining-cultural-references` · C1 · phrasing
- **Situation:** explaining festivals, customs, references to outsiders.
- **Teach and test:** explain-to-a-foreigner tasks; mastery = clear, accurate explanation.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `idiomatic-fluency` · C1 · phrasing
- **Situation:** natural idiom use.
- **Teach and test:** dialogue tasks; mastery = idioms used fittingly.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `irony-and-understatement` · C1 · phrasing
- **Situation:** irony, understatement, teasing.
- **Teach and test:** clip interpretation; mastery = irony identified.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `steering-a-discussion` · C1 · phrasing
- **Situation:** open questions, summarising, weighing views.
- **Teach and test:** moderation simulations; mastery = balanced summary.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `storytelling-and-anecdote` · C1 · phrasing
- **Situation:** stories with pace and a point.
- **Teach and test:** anecdote tasks; mastery = engaging structure.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `synthesis-of-sources` · C1 · phrasing
- **Situation:** combining sources into one account.
- **Teach and test:** multi-source summaries; mastery = accurate synthesis.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `wordplay-and-humour` · C1 · phrasing
- **Situation:** puns on tones and near-homophones; syllable-swap wordplay recognised [I; NDH].
- **Register boundary:** some syllable-swap wordplay is vulgar; recognition only.
- **Teach and test:** explain-the-joke; mastery = tone puns explained.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `written-cohesion` · C1 · phrasing
- **Situation:** cohesion in long texts.
- **Teach and test:** essay revision; mastery = cohesive essay.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `register-switching` · C1 · register
- **Situation:** moving between formal, neutral, colloquial.
- **Teach and test:** same message in three registers; mastery = appropriate shifts.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `online-tone-and-register` · C1 · register
- **Situation:** tone in online exchanges on complex issues.
- **Teach and test:** thread replies; mastery = tone fits audience.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `strong-language-awareness` · C1 · register
- **Situation:** swearing and insults, their force; never produced in graded work.
- **Register boundary:** includes *tao*/*mày* in anger; recognition only.
- **Teach and test:** force-rating items; mastery = force judged correctly.
- **Mastery evidence:** comprehension items at 8 of 10 on two days; no production scored.
- **Feed:** recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (§2 preamble).

#### `literary-and-journalistic-register` · C1 · register
- **Situation:** style of literature, essays, press.
- **Teach and test:** style identification; mastery = register named and explained.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `pronoun-shifts` · C1 · register
- **Situation:** switching pairs mid-conversation for anger, distance, teasing, closeness.
- **Register boundary:** read before used; production only in safe role-play.
- **Teach and test:** clip interpretation; mastery = meaning of a switch explained.
- **Mastery evidence:** in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

### C2

#### `classical-vietnamese-reading` · C2 · grammar
- **Form:** classical verse and heavily Sino-Vietnamese prose, with support; recognition only. Hán and Nôm characters named as background, not taught (§1 G30).
- **Meaning and use:** cultural literacy (the national poem, folk verse); PD texts only.
- **Typical errors:** reading literally without allusion.
- **Teach and test:** guided reading; mastery = explain a passage's meaning.
- **Feed:** recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (§2 preamble).

#### `stylistic-choice` · C2 · grammar
- **Form:** word order, topic and word-layer choices for style [I].
- **Meaning and use:** deliberate stylistic effect.
- **Typical errors:** Sino-Vietnamese overuse in casual text.
- **Teach and test:** style rewriting; mastery = a 120–150-word paragraph rewritten twice with a named change (topic fronting, a focus frame, or a Sino-Vietnamese/native word swap), the change made correctly in both and rubric (accuracy, register fit, effect) at least 3 of 4 each, on two days.
- **Feed:** micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (§2 preamble).

#### `connotation-and-nuance` · C2 · vocabulary
- **Scope:** connotation across near-synonyms and word layers.
- **Size and band:** about 120 items, drawn from rank band 8,001–12,000+ (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** nuance ranking; mastery = correct connotation judgements.

#### `rare-and-literary-lexicon` · C2 · vocabulary
- **Scope:** literary, archaic, specialist words; ranks beyond 8,000 (§4.5).
- **Size and band:** about 120 items, drawn from rank band 8,001–12,000+ (§4.5) plus hand pins *(planning number)*.
- **Each entry carries:** NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Teach and test:** reading with glosses; mastery = recognition.

#### `prosody-for-precision` · C2 · pronunciation
- **Contrast:** prosody for fine meaning.
- **Scoring:** feedback only.
- **Teach and test:** shadowing advanced clips.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 on choosing the reading that matches a stated meaning, on two days.

#### `regional-accents` · C2 · pronunciation
- **Contrast:** any regional and diaspora speech at natural speed.
- **Teach and test:** unsubtitled clips; mastery = full comprehension.
- **Mastery (receptive, reachable without speech scoring):** 8 of 10 comprehension items on unsubtitled regional clips, on two days.

#### `allusion-and-wordplay` · C2 · phrasing
- **Situation:** allusions to poetry, songs, films, memes.
- **Teach and test:** allusion identification; mastery = explained allusions.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `building-consensus` · C2 · phrasing
- **Situation:** guiding complex discussion to agreement.
- **Teach and test:** negotiation simulations; mastery = agreement reached.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `explaining-how-a-text-works` · C2 · phrasing
- **Situation:** slant, register, irony in a text.
- **Teach and test:** text analysis; mastery = clear analysis.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `fine-modification` · C2 · phrasing
- **Situation:** precise qualification of meaning.
- **Teach and test:** precision rewriting; mastery = exact meaning.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `genre-conventions` · C2 · phrasing
- **Situation:** speeches, reviews, reports, letters.
- **Teach and test:** genre writing; mastery = conventions met.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `managing-online-friction` · C2 · phrasing
- **Situation:** heated reactions online handled with tact.
- **Teach and test:** de-escalation tasks; mastery = calm, effective replies.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `self-repair-and-restructuring` · C2 · phrasing
- **Situation:** smooth restructuring around a difficulty.
- **Teach and test:** spontaneous speaking tasks; mastery = unnoticed repair.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (§2 preamble).

#### `social-meaning-of-variation` · C2 · register
- **Situation:** what Northern, Southern, Central, mixed and standard speech signal.
- **Register boundary:** no variety presented as incorrect.
- **Teach and test:** discussion tasks; mastery = nuanced explanation.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `institutional-and-diplomatic-register` · C2 · register
- **Situation:** institutions, ceremonies, diplomacy.
- **Teach and test:** speech and letter writing; mastery = appropriate register.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

#### `cross-cultural-mediation` · C2 · register
- **Situation:** North and South, homeland and diaspora, Vietnamese and the learner's culture.
- **Register boundary:** history with weight (war, migration, colonial period) is reviewed under brief §6.
- **Teach and test:** mediation tasks; mastery = balanced mediation.
- **Mastery evidence:** in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days.
- **Feed:** a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (§2 preamble).

---

## §3 Pronunciation, tone and phoneme notes

**Inventory** [I unless tagged; KB for Hanoi; map §4]:
- **Tones (Hanoi, six):** *ngang* (mid level, unmarked), *huyền* (low falling, grave), *sắc*
  (high rising, acute), *hỏi* (in Hanoi mainly low falling, with a final rise mostly in careful
  or isolated speech and possibly tense voice; hook above; the scorer accepts both shapes),
  *ngã* (rising with a glottal break, tilde),
  *nặng* (low, short, glottalised, dot below). **Voice quality** (creak, glottal closure) is part
  of *ngã* and *nặng* in Hanoi, so pitch alone does not identify them [I; KB]. Checked syllables
  (final *p*, *t*, *c*, *ch*) take only *sắc* or *nặng*.
- **Southern:** five tones (*hỏi* and *ngã* merged, realised as a dipping or rising contour),
  *nặng* without strong glottalisation;
  accepted, never targeted.
- **Vowels:** eleven monophthong qualities written with twelve letters (*i* and *y* largely one
  sound); short *ă* and *â*; centring diphthongs *iê*/*ia*, *uô*/*ua*, *ươ*/*ưa*; many glide
  combinations.
- **Initial consonants:** unaspirated *t*, *p* (only in loans initially), aspirated *th*;
  implosive-like *b*, *đ* [I; KB]; fricatives *ph*, *kh*, *s*, *x*, *v*, *d*/*gi*, *r*, *g*/*gh*,
  *h*; nasals *m*, *n*, *nh*, *ng*/*ngh*; *l*; *ch*, *tr*. Hanoi merges *d*/*gi*/*r*, *s*/*x*,
  *ch*/*tr* (`hanoi-initial-mergers`).
- **Finals:** *p*, *t*, *c*, *ch*, *m*, *n*, *nh*, *ng*, glides *i*/*y*, *o*/*u*; unreleased
  stops; lip closure with *-ng*, *-c* after rounded vowels.
- **Stress and length:** no lexical stress contrast; syllable-timed; phrase-final lengthening.

**Hard contrasts per native language** (from map §5, all [I]):
- **en:** tones as word identity; unaspirated *t* versus *th*; unreleased finals; initial *ng*;
  *ư*, *ơ*; no vowel reduction.
- **es:** tones; stress-as-pitch turning syllables into *sắc*; *ư*, *ơ*, *â*; added vowels after
  final stops.
- **zh-Hans:** tone categories do not map one to one from Mandarin; voice-quality cues of *ngã*
  and *nặng*; finals *-p*, *-t*, *-c* (absent in Mandarin); head-first order (grammar).
- **hi:** tones; aspiration contrast is a help for *t*/*th*; unreleased finals; initial *ng*.
- **pt-BR:** tones; nasal vowels must not carry over; added vowels after final stops; *nh* is a
  help.
- **fr:** tones; released final stops; phrase-final rise interfering with tones; *ư* new.

**Connected speech:** little tone sandhi; grammar words shorten and their tones flatten in fast
speech (`tones-in-fast-speech`); Southern fused pronouns and contractions are recognition only
(`connected-speech-reductions`). Production is always accepted in full form.

**Intonation:** layered over tones through particles, pitch range, length and loudness
(`final-particle-intonation`, `contrastive-emphasis`, `expressive-intonation`). Most questions
are marked by particles, but particle-less and echo questions are marked prosodically: the
pitch register is raised, especially on the final syllable, with final lengthening, while the
lexical tones are kept (Đỗ, Trần and Boulakia 1998; Hạ 2012) [I]. This is not an English-style
contour; it is taught for recognition and feedback in the shared `question-intonation` (A2),
added by the resolver.

**Script–sound mapping:** near one-to-one from spelling to sound in the taught variety except
the merged initials (spelling must be learnt per word), *c*/*k*/*q* and *g*/*gh*, *ng*/*ngh*
rules, *i*/*y*, and the two diphthong spellings. Tone marks are explicit for every syllable.
Text-layer facts [V computed from FrequencyWords `vi_full.txt`, today]: 3,726 of 94,644 entries
(1.35% of tokens) are not NFC, so NFC normalisation must precede every comparison (brief §2.3).

**What ASR and TTS can do** [V-doc: `docs/languages/vi.md` §0, checked 8 December]: Scribe in
its ≤ 5% WER bucket; Deepgram Nova-3 monolingual `vi` but not in the code-switching set; Azure
`vi-VN` transcription and pronunciation assessment; ElevenLabs v3, v4 and Flash v2.5 voices
(not Multilingual v2); Omnilingual CER 5.4 for `vie_Latn`; PhoWhisper BSD-3-Clause. Not yet
tested: tone accuracy on learner speech, Southern accent WER, whether Azure scores tones
separately. **Scoring today is transcript-only:** a tone error appears as a different letter in
the transcript, so it is caught only when the recogniser does not auto-correct it to a likely
word; the planned pitch and voice-quality check on the vowel (brief §4) must be validated on
real learner audio before it gives tone feedback. The merged Hanoi initials are never scored.

**What the pronunciation card must show:** the word in NFC with all marks (house-style
placement); each syllable's tone name and a contour icon on request (not faded; the map has
no fading aid); Hanoi reference audio, with Southern audio as an accepted alternative where the
word differs; the classifier for nouns; a slow and a natural-speed recording; no IPA by default
*(judgement)*.

---

## §4 Frequency vocabulary plan

### 4.1 Primary source: FrequencyWords, Vietnamese, 2018 release

- **What:** Hermit Dave's FrequencyWords, `content/2018/vi/vi_full.txt` (and `vi_50k.txt`),
  space-separated token counts from OPUS OpenSubtitles 2018 Vietnamese subtitles.
  URL: https://github.com/hermitdave/FrequencyWords (files fetched from
  https://raw.githubusercontent.com/hermitdave/FrequencyWords/master/content/2018/vi/).
- **Licence, checked at the source on 9 December 2026 [V]:** the README's "License" section
  reads "MIT License for code.<br> CC-by-sa-4.0 for content." The repository's `LICENSE` file is
  the MIT licence ("Copyright (c) 2016 Hermit Dave"), covering the code. The lists are content,
  so they are **CC BY-SA 4.0**: commercial use allowed, share-alike only for shared Adapted
  Material (4.6). This corrects the map's 8 December wording ("MIT code; subtitle rights
  unclear"), which named only the code licence.
- **Upstream attribution [V]:** the OPUS OpenSubtitles page
  (https://opus.nlpl.eu/legacy/OpenSubtitles.php, read 9 December 2026) says: "If you use the
  OpenSubtitle corpus: Please, add a link to http://www.opensubtitles.org/ to your website and
  to your reports and publications produced with the data!", and asks users to cite Lison and
  Tiedemann (2016). Okiri's credits carry both.
- **Size and coverage [V computed, today, from `vi_full.txt`]:** 94,644 entries (91,215 after
  NFC merging), 26,485,901 tokens. Coverage of running text by the top N **syllable** types:
  1,000 → 89.3%, 2,000 → 94.8%, 3,000 → 96.5%, 5,000 → 97.8%, 8,000 → 98.6%, 12,000 → 99.0%.
  These are syllable figures and overstate word coverage: a learner who knows *chúng* (rank 12)
  and *thể* (rank 31) does not thereby know *chúng ta* or *có thể*.
- **Register check [V computed]:** the list is translated film dialogue. Respect *ạ* is rank
  2,965 (300 tokens) and *dạ* 1,105, far below their weight in real polite speech [I]; *mày*
  (97) and *tao* (117) are over-ranked by film conflict; Northern *nhé* (183) outranks Southern
  *nha* (927). So **particles, pronouns and respect words are pinned by hand** (4.5), never
  ranked from this list *(judgement)*.
- **Variety check [V computed]** (all figures in this bullet and the next are **ranks** in the
  NFC-merged `vi_full.txt` list, a lower number being more frequent): *bát* rank 2,381 vs *chén*
  rank 1,977; *thìa* 5,256 vs *muỗng* 4,803; *nghìn* 1,803 vs *ngàn* 1,051; *ốm* 1,679 vs *bệnh* 343 (*bệnh* is also "disease" in both
  varieties). The list mixes varieties, often Southern-leaning; Northern–Southern pairs are
  merged as one teaching item before ranking (map §3).
- **Spelling-variant check [V computed], ranks:** *hòa* 878 vs *hoà* 2,407 (counts in `vi_50k`:
  3,402 vs 445, re-computed by the resolver on 9 December, matching the map header); *thủy* 923 vs *thuỷ* 2,290;
  *khỏe* 635 vs *khoẻ* 1,735; *kỹ* 899 vs *kĩ* 1,502; *lý* 221 vs *lí* 887. Variants are merged
  (4.4) so the house-style decision does not split counts.
- **Why this source, and its limits** *(judgement)*: it is the only Vietnamese frequency list
  whose licence was confirmed at the source today, it is dialogue-like (matching the feed), and
  its licence is the one already analysed in `vocabulary-frequency-plan.md` §1.2. Its limit is
  serious: it counts **syllables, not words**, and syllable counts cannot be re-segmented after
  the fact. It therefore ranks one-syllable words directly and sets the **order of the syllable
  inventory** (tone and spelling practice, `sino-vietnamese-roots`), while **word-level ranks**
  come from segmented counts (4.2, item 1).

### 4.2 Word-level ranking, fallback and companions

1. **Word-level ranks (needed for every level):** Okiri segments running text itself and counts
   words server-side: (a) **Okiri pool captions** (brief §2.1 source 1, the primary ranking
   source in the brief), split by Northern/Southern tag. Storing caption transcripts
   server-side needs a terms review first (`docs/backend-clip-pool.md`, open question 4), so
   this source is blocked until that review is done (§5 item 12); (b) the **OPUS OpenSubtitles 2018
   Vietnamese monolingual text**, the same text FrequencyWords counted, segmented with the tool
   in 4.3. OPUS carries an attribution request, not a licence [V, above]; the counts are Okiri's
   own measurements, kept server-side, with the attribution in Credits. Whether counts derived
   from unlicensed subtitle text may ship in an app bundle is a lawyer question (4.6); until it
   is answered, word-level ranks stay server-side.
2. **wordfreq** (https://github.com/rspeer/wordfreq, README read today [V]): Vietnamese `vi` is
   listed with 3 sources (Wikipedia, subtitles, web); "it includes data files that may be
   redistributed under a Creative Commons Attribution-ShareAlike 4.0 license"; the README says
   the data "is unlikely to be updated again" and asks that it not be converted to CSV because
   attribution gets stripped. Its Vietnamese tokenisation is by space, so it is syllable-level
   too [I]. Use: server-side cross-check only, never shipped.
3. **Leipzig Corpora Collection** (Vietnamese news, web, Wikipedia): `vie_news_2022_10K`
   downloaded today (10,000 sentences, 209,831 tokens, built 2023-03-17 per its `meta` file)
   [V computed]. **Not cleared:** the archive contains no licence or README file, and the
   Leipzig terms and usage pages served a bot check [V]. The CC BY 4.0 claim is second-hand
   (Wiktionary, per `vocabulary-frequency-plan.md` §1.1). What clears it: the licence statement
   read on the Leipzig terms page or in an official download README. Wanted for the written
   profile at B2+ (`news-and-media-vocab`, `verb-noun-collocations`).
4. **UD Vietnamese-VTB** (https://github.com/UniversalDependencies/UD_Vietnamese-VTB): README and
   LICENSE read today: "License: CC BY-SA 4.0", the LICENSE file is the CC BY-SA 4.0 legal code
   [V]. Gold word segmentation, news genre, converted from the VLSP treebank. Use: **segmenter
   evaluation** only (too small for ranking). The data file itself was rate-limited today (HTTP
   429), so no statistics were computed from it.
5. Not usable for the product list: VIVOS, Bud500, viVoice (CC BY-NC-SA) [V-doc: brief §2.1].

### 4.3 Segmenter (no lemmatiser needed)

Vietnamese does not inflect, so there is **no lemmatiser**; the unit is the segmented word after
normalisation (map §3). Segmenter licences checked today:
- **pyvi** (Trần Việt Trung): **MIT**, per its PyPI metadata (https://pypi.org/pypi/pyvi/json,
  read today: `license` "MIT", classifier "License :: OSI Approved :: MIT License", version
  0.1.1) [V]. The GitHub LICENSE file was not found at the path tried (404) [V]. The training
  data of its model is unknown [I]. **Recommended first segmenter** (brief §2.3), with
  `tokenizerId` `vi-pyvi-1`.
- **underthesea:** LICENSE file read today: Apache License 2.0 [V]
  (https://github.com/undertheseanlp/underthesea). Code cleared; each model's training-data
  licence must be checked before production use [I]. Second candidate.
- **VnCoreNLP / RDRsegmenter:** LICENSE read today: GNU General Public License v3 or later [V]
  (https://github.com/vncorenlp/VnCoreNLP). **Not used** on Okiri's server or in the app.
- **Learner dictionary override:** Okiri's own word list forces taught multi-syllable words to
  stay whole (brief §2.3).
- Evaluation: word-boundary F1 on UD VTB and on 200 pool caption lines segmented by an AI
  reviewer pair (no native segmenter is available for this work; logged in §5).

### 4.4 Normalisation

1. Unicode NFC on every token (3,726 non-NFC entries in the source, 1.35% of tokens [V
   computed]).
2. Lower-case; strip punctuation; keep hyphens in loans.
3. Tone-mark placement mapped to one canonical form (*hòa*/*hoà*, *thủy*/*thuỷ*, *khỏe*/*khoẻ*)
   by a syllable rule (brief §2.3); counts summed.
4. *i*/*y* doublets merged only from a reviewed list (*kĩ*/*kỹ*, *lí*/*lý*, *tỉ*/*tỷ*), never by
   a blanket rule.
5. *đ* is never folded to *d*; marks are never stripped for counting (stripping is for search
   only).
6. Segment syllables into words (4.3); transparent compounds count with their parts, doubled
   words with their base when only degree changes, Northern–Southern pairs once (map §3).
7. Chat spellings and text without marks are restored to standard forms before counting, or
   dropped if restoration confidence is low.
8. English insertions tagged and removed from the Vietnamese ranking; established loans in
   Vietnamese spelling stay.
9. Proper names removed with a names list (the source is lower-cased, so capitalisation cannot
   find them).

### 4.5 Rank bands per level (cumulative word targets from the map)

| Level | Cumulative words | Rank band (segmented words, after 4.4) | Hand-pinned regardless of rank |
|---|---|---|---|
| A1 | ~1,000 | 1–1,000 | kinship pronouns and *chúng tôi*/*chúng ta*, *không*, *có*, *là*, *rồi*, *chưa*, *được*, particles (*à*, *ạ*, *nhé*, *nhỉ*, *đi*, *ơi*), *dạ*, *vâng*, *còn*, *cũng*, *bao giờ*, classifiers, numbers, place nouns, greetings |
| A2 | ~2,000 | 1,001–2,000 | measure words, *chỉ*/*thôi*, *bằng*, *về*, *vẫn*/*còn*/*nữa*/*sắp*/*định*, Tết and festival words, backchannels, Northern–Southern pairs |
| B1 | ~3,000 | 2,001–3,000 | extended kinship, admin words, discourse particles, frequent Sino-Vietnamese roots |
| B2 | ~5,000 | 3,001–5,000 | news and institution words, checked against a written profile once one is cleared |
| C1 | ~8,000+ | 5,001–8,000 | proverbs, four-syllable idioms, legal formulas |
| C2 | ~12,000+ | 8,001–12,000+ | literary and classical items |

These are planning numbers, not research findings (map §3). The syllable coverage figures in 4.1
are not word coverage; word coverage per band is measured once segmented counts exist.

### 4.6 Share-alike consequence

Following `vocabulary-frequency-plan.md` §1.2 (CC BY-SA 4.0, verified there; the same licence
applies here):
- **Server-only use** (Supabase `word_frequency`, ranks used only to order teaching): nothing is
  shared, so share-alike is not triggered; attribution kept as good practice. Confidence, as in
  `vocabulary-frequency-plan.md` §1.2 Case A: high for copyright, **medium for the database
  right** if per-clip payloads eventually deliver ranks for thousands of words to clients
  ("insubstantial portions add up").
- **A rank table bundled in the app** derived from FrequencyWords (syllable, rank, band): that
  file, and only that file, goes out under CC BY-SA 4.0, credits Hermit Dave's FrequencyWords
  and OpenSubtitles/OPUS (link to opensubtitles.org; cite Lison and Tiedemann 2016), says it was
  modified (NFC-normalised, variant-merged, filtered, re-ranked), and is also published DRM-free
  at a public URL. If Okiri's word-level counts are merged into that table, the merged table is
  Adapted Material and goes out under the same licence.
- **Not affected:** lessons, glosses, examples, code, backend, user data. Glosses live in a
  separate file keyed by word, never as extra columns of the CC BY-SA table.
- **pyvi (MIT) and underthesea (Apache 2.0):** code licences; include their notices if bundled;
  no share-alike. Nothing GPL (VnCoreNLP), AGPL or NC ships.
- **Lawyer questions:** those of `vocabulary-frequency-plan.md` §1.5, plus: may word counts that
  Okiri computes from OPUS OpenSubtitles text (attribution request, no licence) ship in the app,
  and does the unlicensed upstream limit what the CC BY-SA list can grant?

---

## §5 Open questions and owner decisions

1. **No human review.** Every form, rule and placement here is AI-authored [I]; the reviews
   file adds two independent AI passes. No Vietnamese speaker has checked anything, and no such
   check is promised. The map's own judgement calls (map §6, e.g. "confirm with two teachers")
   were written before the AI-only rule; they stay open items, settled by AI review and owner
   decision, not by native reviewers.
2. **Word-level frequency:** the only cleared list is syllable-level. Decide whether A1–A2
   ordering waits for segmented pool counts or proceeds on the syllable list plus hand pins.
3. **Leipzig not cleared** (no licence in the archive; terms page behind a bot check).
4. **pyvi model data** and **underthesea model data**: training-data licences unknown.
5. **Forms in new concepts to verify** against references: *thứ tư* and *thứ nhất* as the only
   special ordinals (`ordinals-and-fractions`); Southern birth-order names
   (`extended-kinship-and-in-laws`); *không phải* plus verb as "no need"
   (`advice-and-obligation-nen-phai`); the tone-matching rule in `reduplication-patterns`;
   the *khi nào* position rule (`question-words`); decimal and thousands separators
   (`large-numbers-and-figures`).
6. **`typing-telex-and-vni` category:** filed as pronunciation (no level-up weight) because no
   category fits typing; owner may prefer vocabulary or a later `script` category.
7. **Tone scoring:** transcript-only today; pitch plus voice-quality scoring needs validation.
8. **House style** for tone-mark placement and *i*/*y* (map judgement call 3) is still open.
9. **Index files out of scope:** `docs/curriculum/README.md` lists vi at 200 concepts (now 220)
   and says vi leaves out `question-intonation` (lines 132–133; now used);
   `docs/languages/vi.md` §2.1 row 3 still gives the FrequencyWords licence as MIT. Their owners
   must update them.
10. **Map FW licence wording:** corrected by the resolver on 9 December (header and §7 now say
    content CC BY-SA 4.0, code MIT), with a dated note in the map.
11. **Owner decision: tone in spoken answers** (§2 preamble): tone-insensitive matching for
    Say-it answers on counted concepts, tone feedback shown separately. Proposed, not yet
    confirmed by the owner.
12. **Pool-caption terms review** (`docs/backend-clip-pool.md` open question 4) blocks word-level
    ranks from pool captions (4.2 item 1).
13. **Resolver changes resting on [I]:** the Northern kinship system and Southern variants
    (`extended-kinship-and-in-laws`), the tone-register harmony rule (`reduplication-patterns`),
    *cũng đều* order, *nhỉ* after question words, Hanoi *hỏi* as low falling, the
    `question-intonation` description, *tớ*/*cậu* and *tui*, *nhăm*, *xanh da trời*. Two AI
    readers agree on each; none was checked at a source today.
14. **Mastery defaults:** many blocks carry the category defaults of the §2 preamble; refining
    them per block is content-authoring work.

---

## §6 Sources

Read today, 9 December 2026:
- FrequencyWords README and LICENSE: https://github.com/hermitdave/FrequencyWords;
  `content/2018/vi/vi_full.txt` and `vi_50k.txt` downloaded and measured [V, V computed].
- OPUS OpenSubtitles page: https://opus.nlpl.eu/legacy/OpenSubtitles.php [V].
- wordfreq README: https://github.com/rspeer/wordfreq [V].
- pyvi PyPI metadata: https://pypi.org/pypi/pyvi/json [V]; GitHub LICENSE path 404 [V].
- underthesea LICENSE: https://raw.githubusercontent.com/undertheseanlp/underthesea/main/LICENSE [V].
- VnCoreNLP LICENSE: https://raw.githubusercontent.com/vncorenlp/VnCoreNLP/master/LICENSE.md [V].
- UD Vietnamese-VTB README and LICENSE:
  https://github.com/UniversalDependencies/UD_Vietnamese-VTB [V].
- Leipzig Corpora Collection: https://downloads.wortschatz-leipzig.de/corpora/vie_news_2022_10K.tar.gz
  (downloaded; no licence inside) and https://wortschatz.uni-leipzig.de/en/usage (bot check) [V].
- Validator: `python3 docs/curriculum/validate.py docs/curriculum/vi.md` [V computed].

Okiri documents [V-doc]: `docs/curriculum/vi.md` (map, its §4–§7), `docs/curriculum/can-do.md`,
`docs/curriculum/README.md`, `docs/languages/vi.md` (§0–§2), `docs/content-sources/by-language/asian.md`
§8, `docs/vocabulary-frequency-plan.md` §1, `docs/curriculum/notes/README.md`,
`docs/curriculum/notes/ms.md` (format).

Reference grammars, not opened today [I]: Thompson, *A Vietnamese Reference Grammar*; Nguyễn
Đình-Hoà (1997), *Vietnamese*; Kirby (2011), "Vietnamese (Hanoi Vietnamese)", *JIPA* 41(3).
