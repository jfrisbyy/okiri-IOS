# Vietnamese (vi): grammar and usage notes

```gate
language: vi
concepts: 221
written_by: session 8 author agent and resolver (9 Dec 2026); migrated to docs/languages/STANDARD.md §2.2 by the session 8 migration agent, 2026-12-09
```

**Status:** author draft, session 8 (languages B), 9 December 2026, revised by the resolver the
same day after two independent AI reviews (`docs/curriculum/reviews/vi.md`), then **migrated to
the shared standard** (`docs/languages/STANDARD.md` §2.2) on 9 December 2026. AI only: no
native-speaker review exists for this work and none is assumed or promised; the two AI reviewers
stand in.

**What moved in the migration.** The interim file (format `docs/curriculum/notes/README.md`) held
four parts. The completeness table (old §1) is now the coverage block and the interim table in
the map's `## Completeness checklist` (`docs/curriculum/vi.md`). The pronunciation, tone and
phoneme notes (old §3) are now `docs/curriculum/phonology/vi.md`. The frequency plan (old §4) is
now `docs/curriculum/frequency/vi.md`. The per-concept blocks (old §2) are the entries below, one
per concept id in map order, with their content kept and their bullets mapped to the five
STANDARD fields: Form ← Form, Scope, Contrast, Frame by label (and Size and band for vocabulary);
Use ← Meaning and use, Situation (and Register boundary where errors were also recorded);
Pitfalls ← Typical errors, else Register boundary, else the map §5 contrast notes for the id;
Teach and prove ← Teach and test plus the Feed, Mastery, Mastery evidence, Scoring,
Minimal-pair families and Each entry carries lines, kept with their labels; Sources ← the map
row's Source column with its evidence tags. Where an old block had no error line and the map has
no contrast note for the id, the Pitfalls field says so and names the general trap [I]. One
entry is new: `confusable-verbs` (B1), added in the migration (map header, review file
"Post-review changes").

**Variety taught** (from the map, `docs/curriculum/vi.md`): Northern Vietnamese as spoken in
Hanoi, six tones, produced and graded from the first lesson. Southern Vietnamese (Ho Chi Minh
City) is recognised in listening from A2 and **accepted, never marked wrong**, in production;
Central Vietnamese is recognition only from C1. Orthography: *chữ Quốc ngữ* with every vowel mark
and tone mark always shown (owner decision, no fading aid). Both tone-mark placements (*hòa* /
*hoà*) and the standard *i*/*y* doublets are accepted in grading; one house style is displayed
(map judgement call 3).

**Source abbreviations** (full entries in the map §7): **TH** Thompson, *A Vietnamese Reference
Grammar* [I]; **NDH** Nguyễn Đình-Hoà (1997), *Vietnamese* [I]; **KB** Kirby (2011), "Vietnamese
(Hanoi Vietnamese)", *JIPA* 41(3) [I; its vowel and tone figures are cited by Wikipedia
"Vietnamese phonology", read 2026-12-09, see `phonology/vi.md`]; **QD** Decision 1989/QĐ-BGDĐT
(2018) on textbook spelling [V, secondary]; **FW** FrequencyWords (`frequency/vi.md`); **CEFR**
the can-do layer (`can-do.md` §1); **usage** the author's knowledge of everyday usage [I];
**brief** `docs/languages/vi.md`.

**What was verified (9 December 2026):**
- the map validates [V computed: `python3 docs/curriculum/validate.py docs/curriculum/vi.md`,
  216 concepts after the author's revision, 220 after the resolver's, 221 after the migration,
  OK each time];
- the licence of the primary frequency source and its counts: now in `frequency/vi.md`, re-read
  and re-computed in the migration [V, V computed];
- the OPUS OpenSubtitles attribution request, wordfreq's README, the underthesea, VnCoreNLP, pyvi
  and UD Vietnamese-VTB licences, the Leipzig archive (no licence inside): `frequency/vi.md` [V];
- by the resolver: ranks and counts of *hòa*, *hoà*, *nhỉ* (rank 350), *bao*, *giờ*, *chỉ*,
  *thôi*, *bằng*, *tớ*, *cậu*, *tui*, *cũng* and *đều* computed from `vi_50k.txt` [V computed];
- in the migration: the ranks of the ten verbs in `confusable-verbs` from `vi_full.txt`, and the
  Wikipedia "Vietnamese phonology" article for the inventory in `phonology/vi.md` [V computed;
  V, secondary].
Not verified: the pyvi GitHub LICENSE file, the UD VTB data files, the KNL framework descriptors
(Circular 17/2015), and every reference grammar. Every Vietnamese form, rule and placement below
is [I] unless tagged otherwise.

**Rule kept throughout:** no Vietnamese sentences. Particles, function words, tone names, single
citation forms and two-word labels appear only as labels (`can-do.md` §3; STANDARD ground rules).

**Defaults for every entry (resolver, 9 December 2026; "block" below means entry):**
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
- **Tone in answers** (owner decision to confirm, Open questions item 11). Written answers are strict: a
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

---

## A1

### `no-inflection`
- **Form:** One invariant form per word; no endings for person, number, tense, gender or case [I].
- **Use:** Meaning comes from word order, function words and context; this is the frame for every later concept.
- **Pitfalls:** es, fr, pt-BR, hi learners hunt for endings and over-mark time and number; en learners add plural and past markers everywhere.
- **Teach and prove:** A one-card contrast at lesson one ("one form, always"); recognition items with mixed persons and times; mastery (recognition) = invented person, tense or plural markers spotted and rejected in tiles, 8 of 10 on two days; productive evidence is collected in `time-words-not-tense` and `aspect-da-dang-se`. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `svo-word-order`
- **Form:** Subject, verb, object; time phrases at the start or the end of the clause [I].
- **Use:** The base statement order; topic-first variants come with `topic-thi` (B1).
- **Pitfalls:** hi learners put the verb last; zh-Hans learners put place phrases before the verb; locative *ở* phrases normally follow the verb phrase, though a fronted locative is grammatical as a topic and is accepted [I]. hi: Hindi is verb-final with modifiers before the noun; both orders are reversed in Vietnamese. (map §5 contrast notes [I])
- **Teach and prove:** Word tiles, then reordering, then free typing; mastery = correct order in free production over two sessions *(judgement)*. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `head-first-noun-phrase`
- **Form:** (quantifier), number, classifier, noun, adjective, then possessor and demonstrative; both orders of possessor and demonstrative are accepted [I] (verify).
- **Use:** Every noun phrase; the most frequent early structure.
- **Pitfalls:** en and zh-Hans learners put the describer first (map §5, the most persistent early error); es, fr, pt-BR transfer adjective-after-noun but not the final demonstrative. en: the noun comes first and the demonstrative last, the reverse of English. es: adjectives after the noun feel familiar; demonstratives at the end do not. zh-Hans: modifiers follow the noun, the reverse of Chinese; the most persistent structural error for Chinese speakers. hi: Hindi is verb-final with modifiers before the noun; both orders are reversed in Vietnamese. (map §5 contrast notes [I])
- **Teach and prove:** Tiles with colour-coded slots; feedback that names the order; mastery = 90% correct order in free noun phrases *(judgement)*. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `copula-la`
- **Form:** *là* between two noun phrases; *không phải là* to negate; questions with *có phải (là) ... không* or the tag *phải không*, answered *phải* or *không phải* [I].
- **Use:** Naming, jobs, nationality, identity; never before an adjective.
- **Pitfalls:** en, es, fr, pt-BR learners insert *là* before adjectives (map §5); learners negate with *không là*. en: English speakers put *là* before adjectives. (map §5 contrast notes [I])
- **Teach and prove:** Sorting task (noun or adjective after the subject?); mastery = no *là* before adjectives and correct negation in introductions. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `adjective-predicates`
- **Form:** Subject plus adjective; *rất* before, *lắm* and *quá* after [I].
- **Use:** Adjectives behave like verbs: negated with *không*, questioned with *có ... không*.
- **Pitfalls:** Inserting *là*; placing *lắm* before the adjective; doubling *rất* and *lắm*. en: English speakers put *là* before adjectives. (map §5 contrast notes [I])
- **Teach and prove:** Describe-the-picture items; mastery = correct intensifier position in free description. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `negation-khong`
- **Form:** *không* before a verb or adjective; *không phải* before a noun or to correct [I].
- **Use:** The default negator; *chưa* (not yet) is in `roi-and-chua`, *đừng* in `imperatives-and-invitations`.
- **Pitfalls:** *không* before a noun; using *không* where *chưa* is the polite "not yet".
- **Teach and prove:** Sorting and correction items; mastery = correct choice between *không* and *không phải* in production. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `yes-no-questions`
- **Form:** *có ... không* frame, final *không*; *có phải (là) ... không* and tag *phải không* for *là* sentences; tag *đúng không*; answers *có*, *không*, a repeated verb, or *vâng*/*dạ* to an older person [I].
- **Use:** The frame asks neutrally; the tags check a guess; *vâng*/*dạ* mean "yes, I hear you" as much as agreement.
- **Pitfalls:** Answering with *có* to a *là* question (needs *phải*/*đúng*); en learners answer a negative question with English logic.
- **Teach and prove:** Question-answer matching; mastery = correct frame (including *có phải ... không* for *là* sentences) and a fitting answer in role-play; a plain *có*/*không* or *phải*/*không phải* answer counts, and *vâng*/*dạ* are scored in `respect-markers-a-da-vang`. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `question-words`
- **Form:** *gì*, *ai*, *đâu*, *nào*, *mấy*, *bao nhiêu*, *tại sao* / *vì sao*, *bao giờ* (Northern, frequent) / *khi nào* (both regions), *thế nào* (Northern) / *sao* (Southern) [I].
- **Use:** The word stays where the answer would go; *bao giờ* and *khi nào* at the start ask about the future, at the end about the past (a frequent rule in teaching grammars [I], to be checked).
- **Pitfalls:** en, es, fr, pt-BR learners front every question word; *mấy* for large numbers (it expects small ones); *bao giờ* missed in Northern listening because only *khi nào* was taught.
- **Teach and prove:** Answer-in-place items; mastery = correct word and position in role-play. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `roi-and-chua`
- **Form:** Final *chưa* in questions; answers *rồi* or *chưa* [I].
- **Use:** "already / not yet"; the eaten-yet greeting is a greeting, not a meal invitation.
- **Pitfalls:** Answering *không* (sounds like "never will"); treating the eaten-yet greeting literally. zh-Hans: close to Chinese aspect usage in spirit; the particles do not map one to one. (map §5 contrast notes [I])
- **Teach and prove:** Chunk first, then contrast with *không*; mastery = *chưa* used for open possibilities in role-play. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `personal-reference-kinship`
- **Form:** *tôi*, *mình*, *bạn* and the kinship words *anh*, *chị*, *em*, *cô*, *chú*, *bác*, *ông*, *bà*, *cháu* used for both I and you [I].
- **Use:** The pair is set by relative age and relation; the same word is "I" from one speaker and "you" from the other.
- **Pitfalls:** Using only *tôi* and *bạn* (stiff); calling an older stranger *bạn*; mixing pair members (*anh* with *tôi* in warm talk sounds distant). en: English *I* and *you* have no single safe equivalent; teach the pairs early. hi: Hindi's graded *tū*, *tum*, *āp* and kinship address give a good intuition for the pronoun system, though the forms differ. (map §5 contrast notes [I])
- **Teach and prove:** Pair cards with age pictures; mastery = consistent pair in a whole dialogue; register choice is scored in `choosing-the-pronoun-pair`. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `plural-cac-nhung`
- **Form:** Bare noun for one or many; *các* (all of a known set), *những* (some, a set of), numbers, *nhiều* [I].
- **Use:** Plural marked only when it matters; *các* also forms polite plural address (*các bạn*).
- **Pitfalls:** *các* and *những* swapped; adding a plural word after a number.
- **Teach and prove:** Picture contrast (all of these vs some); mastery = no plural word after numbers, correct *các*/*những* in context. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `classifiers-basic`
- **Form:** Number, classifier, noun; *con* (animals, some objects), *cái* (most objects), *chiếc*, *người* [I].
- **Use:** Needed after numbers and with demonstratives; classifier plus noun with no number also signals a specific, known thing (a definiteness effect [I]). Speech drops the classifier in fixed places (map judgement call 6).
- **Pitfalls:** en, es, fr, pt-BR, hi learners omit it after numbers; zh-Hans learners transfer Mandarin pairings. en: no English equivalent beyond "a piece of"; taught with the noun. zh-Hans: the idea is familiar; the inventory and the frequent dropping in speech differ. (map §5 contrast notes [I])
- **Teach and prove:** Learn each noun with its classifier on the word card; mastery = correct classifier in counting tasks for A1 nouns. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I] (verify); map row in `docs/curriculum/vi.md` [V-doc]

### `demonstratives`
- **Form:** *này*, *đó*/*đấy*, *kia*, *ấy* after the noun phrase; *đây*, *đó* alone [I].
- **Use:** Near, middle, far and already-mentioned; *ấy* is the link to `plural-and-third-person-pronouns`.
- **Pitfalls:** Placing them before the noun; *này* used alone as a pronoun. en: the noun comes first and the demonstrative last, the reverse of English. (map §5 contrast notes [I])
- **Teach and prove:** Pointing tasks with distance pictures; mastery = correct position and distance choice. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `possession-cua`
- **Form:** Possessed, *của*, possessor; *của* usually dropped for family and close things [I].
- **Use:** Ownership and relation; *của* kept for emphasis or contrast.
- **Pitfalls:** en and zh-Hans reversed order; over-using *của* with family members.
- **Teach and prove:** Family-tree and bag-contents items; mastery = correct order, *của* dropped where natives drop it (both accepted). *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `time-words-not-tense`
- **Form:** *hôm qua*, *hôm nay*, *ngày mai*, *bây giờ*, *lúc nãy* and similar [I].
- **Use:** Time comes from time words and context; the verb never changes.
- **Pitfalls:** Looking for a past form; placing time words mid-clause. en: English speakers put *đã* on every past verb. Teach that it is added only when the time is unclear. (map §5 contrast notes [I])
- **Teach and prove:** Timeline cards; mastery = correct time reference with time words alone. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `aspect-da-dang-se`
- **Form:** *đã*, *đang*, *sẽ* before the verb [I].
- **Use:** Optional, used when time or progress is not already clear; *đã* also marks completion or emphasis.
- **Pitfalls:** en, es, fr, pt-BR learners put *đã* on every past verb (map §5, the most common error); *sẽ* with a future time word where natives drop it. en: English speakers put *đã* on every past verb. Teach that it is added only when the time is unclear. es: Spanish speakers expect a past form for every verb. zh-Hans: close to Chinese aspect usage in spirit; the particles do not map one to one. pt-BR: Portuguese speakers expect a past form for every verb. (map §5 contrast notes [I])
- **Teach and prove:** Feedback that removes redundant markers as "correct but heavy"; mastery = markers used where needed and omitted where a time word is present. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `co-have-and-there-is`
- **Form:** *có*, *không có*; *có* also the yes word [I].
- **Use:** Having and existence in one verb; asking a shop whether it has something.
- **Pitfalls:** hi learners build possession with a postposition-like pattern; learners use *là* for existence. hi: Hindi expresses possession with a postposition; Vietnamese uses a verb. (map §5 contrast notes [I])
- **Teach and prove:** Shop and room scenarios; mastery = correct existential and possessive use in transactions. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `modal-verbs`
- **Form:** *muốn*, *cần*, *phải*, *có thể* before the verb; *biết* plus a verb for a learned skill (swimming, a language); *được* after the verb [I].
- **Use:** Want, need, must, can; *được* after the verb for being able or allowed; advice *nên* is in `advice-and-obligation-nen-phai`.
- **Pitfalls:** *được* placed before the verb for ability (it means something else there: `passive-duoc-bi`); *có thể* over-used where *được* is natural; *có thể* for a learned skill where *biết* is natural.
- **Teach and prove:** Request and permission role-plays; mastery = correct modal and position for the intent. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `imperatives-and-invitations`
- **Form:** Bare verb plus *đi*; hortative *nào* (let's); *đừng*; *cấm* on signs; *hãy* (signs, writing); *mời*; *cho* plus a pronoun for asking [I].
- **Use:** Instructions softened by kinship words and particles; *mời* both invites and offers.
- **Pitfalls:** Bare imperatives to elders; *hãy* in casual speech (stiff).
- **Teach and prove:** Sign reading and order-at-a-stall tasks; mastery = softened request to an older stranger. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `location-o-and-motion-verbs`
- **Form:** *ở*; *đi*, *đến*/*tới*, *về*, *ra*, *vào* followed directly by the place [I].
- **Use:** Location and destination with no preposition; *về* for going home or back.
- **Pitfalls:** Adding a "to" word after *đi*; *ở* used for motion.
- **Teach and prove:** Map tasks; mastery = correct verb and no extra preposition. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `sentence-final-particles-basic`
- **Form:** *nhé* (Northern) / *nha* (Southern), *à*, *ạ* [I].
- **Use:** *nhé* softens a proposal, *à* checks a surprise, *ạ* adds respect; taught in fixed uses first.
- **Pitfalls:** Dropping all particles (sounds curt); *nhé* to an elder in a request without *ạ*.
- **Teach and prove:** Chunk-only at A1; recognition in dialogues; mastery = particles in their fixed frames, not freely. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** Usage [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `everyday-vocab`
- **Form:** Core high-frequency words in spoken-list order, counted as segmented words, not syllables (map §3). *Size and band:* part of the A1 ~1,000-word target; ranks 1–1,000 after segmentation (`frequency/vi.md`, Targets and bands).
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`, `cando.a1.listening`); the field as the map describes it: core high-frequency words in the order of the spoken frequency list; two-syllable words are learnt and counted as one word.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Recognition then recall; mastery = recall with correct tone marks (mark picker at A1). *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant if any, audio.
- **Sources:** Frequency plan [V-doc: `docs/curriculum/frequency/vi.md`; brief `docs/languages/vi.md` §2]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `numbers-time`
- **Form:** Numbers with *mươi*, *trăm*, *nghìn* (*ngàn*), *triệu*; the changed forms *mốt*, *tư*, *lăm* (Northern *nhăm* accepted and recognised); prices in *đồng* and spoken *k*; *giờ*, *phút*, *rưỡi*, *kém* [I] (map judgement call 9). *Size and band:* numbers to the billions plus about 15 time words; hand-pinned *(planning number)*.
- **Use:** Prices and clock time; zero in the tens (*linh*/*lẻ*) recognised.
- **Pitfalls:** Using *năm* where *lăm* is required; reading 1,000 as a decimal.
- **Teach and prove:** Listening to prices and times; mastery = correct numbers heard and entered with marks (mark picker at A1). *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** TH [I]; usage [I] (verify); map row in `docs/curriculum/vi.md` [V-doc]

### `family-vocab`
- **Form:** Core family words, which double as pronouns; older and younger siblings; the first father's/mother's-side split (fuller set in `extended-kinship-and-in-laws`). *Size and band:* about 20 terms; hand-pinned *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.speaking`, `cando.a1.vocabulary`); the field as the map describes it: family words, which are also the pronouns; older and younger siblings; father's-side and mother's-side relatives have different words (which ones at A1 is a judgement).
- **Pitfalls:** One word for sibling; mixing paternal and maternal words.
- **Teach and prove:** Family-tree tasks; mastery = correct words in a self-description. *Each entry carries:* age direction (older/younger), side of family, Northern/Southern variant (*bố*/*ba*, *mẹ*/*má*) [I].
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `food-drink-vocab`
- **Form:** Dishes, drinks and street-food words as on menu boards; Northern/Southern names. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`, `cando.a1.reading`); the field as the map describes it: dishes, drinks and street-food words as on a menu board, with Northern and Southern names where they differ.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Menu reading and ordering; mastery = order from a menu board. *Each entry carries:* classifier, variant tag, audio in both varieties where names differ.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `home-vocab`
- **Form:** Rooms, furniture, household objects, with classifiers. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`); the field as the map describes it: rooms, furniture and household objects.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Picture labelling and room description with `location-nouns`; mastery = describe a room. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `colors-vocab`
- **Form:** Colour words after the noun, often with *màu*; *xanh* covers blue and green, split by follow-up words: *xanh lá* for green; for blue, Northern *xanh da trời* or *xanh nước biển* is taught and *xanh dương* (Southern-leaning, also national) is accepted [I]. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`); the field as the map describes it: colour words after the noun, often with màu.
- **Pitfalls:** en learners expect one word per colour; colour placed before the noun.
- **Teach and prove:** Colour-object matching; mastery = correct order and the *xanh* split. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `body-vocab`
- **Form:** Body parts, ready for `health-vocab`. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`); the field as the map describes it: parts of the body.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Picture labelling; mastery = recall with tones. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `clothing-vocab`
- **Form:** Everyday clothes with classifiers (*cái*, *chiếc*, *đôi*), *áo dài* by name; *mặc* (wear on body) versus *đội* (head) and *đi*/*mang* (feet) [I]. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`); the field as the map describes it: everyday clothes, with áo dài by name.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Dressing tasks; mastery = correct wear-verb per item. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `weather-vocab`
- **Form:** Heat, cold, rain, humidity; four seasons North, wet and dry South. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`, `cando.a1.online`); the field as the map describes it: heat, cold, rain and humidity; four seasons in the North and a wet and a dry season in the South.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Forecast cards; mastery = describe today's weather. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `places-town-vocab`
- **Form:** Market, shop, pagoda, school, hospital, bus stop as on signs. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`, `cando.a1.reading`); the field as the map describes it: market, shop, pagoda, school, hospital and bus stop, as on signs.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Sign reading; mastery = identify places from signs. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `directions-vocab`
- **Form:** Left, right, straight on, turn, *gần* and *xa* (near, far; moved here from `location-nouns`) inside instructions to a driver. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.listening`, `cando.a1.vocabulary`); the field as the map describes it: left, right, straight on, turn, and gần and xa for near and far, inside instructions, for example to a motorbike-taxi driver.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Ride-hailing role-play; mastery = give a three-step route. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `jobs-vocab`
- **Form:** Common jobs with *là*; Sino-Vietnamese job words (*bác sĩ*, *kỹ sư*) as whole words at A1. *Size and band:* about 40 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.speaking`, `cando.a1.vocabulary`); the field as the map describes it: common jobs, said with là.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Introductions; mastery = state own job and ask others'. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `days-months-seasons`
- **Form:** *thứ* plus number for weekdays, *chủ nhật*; *tháng* plus number; *tư* for four in *thứ tư* (Wednesday) and *tháng tư* (April), never *bốn* there; dates day-month-year; lunar *tháng giêng* and *tháng chạp* and the other Tết words recognised [I]. *Size and band:* 7 days, 12 months, 4 seasons and about 10 date words; hand-pinned (`frequency/vi.md`, Targets and bands).
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`, `cando.a1.writing`); the field as the map describes it: thứ plus a number for weekdays and chủ nhật for Sunday, tháng plus a number for months, with tư for four in thứ tư and tháng tư; dates day-month-year; lunar tháng giêng and tháng chạp and the other Tết words recognised.
- **Pitfalls:** Reading *thứ hai* as "second day of the week" in the English sense (it is Monday) [I]; *tháng bốn* by analogy.
- **Teach and prove:** Calendar tasks; mastery = write a date correctly. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `common-adjectives`
- **Form:** Frequent describing words and opposites, ranked from the spoken list. *Size and band:* about 80 items (40 opposite pairs), drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`, `cando.a1.speaking`); the field as the map describes it: frequent describing words and their opposites.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted [I].
- **Teach and prove:** Opposite pairs; mastery = recall in description tasks. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** Frequency plan [V-doc: `docs/curriculum/frequency/vi.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `common-verbs`
- **Form:** Most frequent verbs from the spoken list; light verbs (*làm*, *đi*, *có*, *được*) linked to their grammar concepts. *Size and band:* about 100 items, drawn from rank band 1–1,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a1.vocabulary`); the field as the map describes it: the most frequent verbs from the spoken list.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted [I].
- **Teach and prove:** Picture-action matching; mastery = recall with tones. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** Frequency plan [V-doc: `docs/curriculum/frequency/vi.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `six-tones`
- **Form:** *ngang*, *huyền*, *sắc*, *hỏi*, *ngã*, *nặng* (Hanoi): pitch height, contour and voice quality [I; KB].
- **Use:** Serves `cando.a1.phonology`, `cando.a1.listening`: ngang, huyền, sắc, hỏi, ngã and nặng in Hanoi speech (pitch, contour and voice quality); a different tone is a different word, so each word is learnt with its tone from day one.
- **Pitfalls:** en: English uses pitch for intonation, not for word meaning; English speakers impose question rises and stress patterns that change tones. Train tones on every word, never as an add-on. es: Spanish stress is not tone; learners mark stressed syllables with a high pitch, which can turn a *ngang* or *huyền* syllable into *sắc*. zh-Hans: Mandarin's tones help with the idea but mislead on the details: Vietnamese has six (Hanoi) with voice-quality cues, and similar-looking contours do not map one to one. Teach the Vietnamese tones from audio, not from a Mandarin mapping. hi: Hindi is not tonal; pitch is used for intonation and emphasis. pt-BR: Portuguese stress and sentence melody are not tone; learners carry Portuguese intonation into Vietnamese. fr: French phrase-final prominence and rising questions interfere with tones. (map §5 contrast notes [I])
- **Teach and prove:** Audio-first discrimination, then production with feedback; every word card shows its tones. *Minimal-pair families:* the same syllable across all six tones; *ngang*/*huyền*; *sắc*/*nặng* on checked syllables. *Scoring:* transcript-only today (a wrong tone is a wrong letter in the ASR output); pitch plus voice-quality scoring later (`phonology/vi.md`). *Mastery (receptive, reachable without speech scoring):* 8 of 10 on six-way tone identification of single syllables, on two days.
- **Sources:** KB [I]; TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `tone-marks`
- **Form:** Five marks (grave, acute, hook, tilde, dot below) plus unmarked *ngang*, always shown, on the main vowel.
- **Use:** Serves `cando.a1.phonology`, `cando.a1.reading`: five marks (grave, acute, hook, tilde, dot below) and no mark for ngang, always shown and never faded, written on the main vowel.
- **Pitfalls:** en: English uses pitch for intonation, not for word meaning; English speakers impose question rises and stress patterns that change tones. Train tones on every word, never as an add-on. zh-Hans: the Latin script with stacked diacritics is the new skill. (map §5 contrast notes [I])
- **Teach and prove:** Mark-to-tone matching; dictation with tone tiles; mastery = marks correct in dictation. *Scoring:* written answers: a wrong or missing mark is a wrong word; placement variants accepted (*hòa*/*hoà*).
- **Sources:** QD [V, secondary]; TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `vowel-letters`
- **Form:** *a ă â e ê i y o ô ơ u ư*; vowel marks are not tone marks; one letter can carry both.
- **Use:** Serves `cando.a1.phonology`, `cando.a1.reading`: a, ă, â, e, ê, i, y, o, ô, ơ, u, ư: the breve, circumflex and horn make different vowels and are not tones; one letter can carry a vowel mark and a tone mark.
- **Pitfalls:** es: Spanish has five vowels; *ư*, *ơ*, *â* and the *e*/*ê* and *o*/*ô* pairs need training. zh-Hans: the Latin script with stacked diacritics is the new skill. pt-BR: Portuguese has open and closed *e* and *o*, which helps with *e*/*ê* and *o*/*ô*, but nasal vowels must not be carried into Vietnamese finals. fr: French has front rounded vowels but no *ư* or *ơ*; *ư* needs training. (map §5 contrast notes [I])
- **Teach and prove:** Listen-and-choose; mastery = correct vowel letter in dictation. *Minimal-pair families:* *o*/*ô*/*ơ*, *u*/*ư*, *e*/*ê*, *a*/*ă*/*â*. *Scoring:* reliable in ASR transcripts (a different letter).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `syllable-structure`
- **Form:** Spaces separate syllables, not words; onset, glide, vowel, final, tone.
- **Use:** Serves `cando.a1.reading`, `cando.a1.phonology`: spaces separate syllables, not words; many words have two syllables (học sinh, cà phê); onset, glide, vowel, final and tone.
- **Pitfalls:** All learners: reading each spaced syllable as a separate word and so mis-segmenting two-syllable words; en, es, fr, pt-BR: splitting or merging syllables by stress; zh-Hans: little difficulty with syllable units, more with the Latin spelling of them [I].
- **Teach and prove:** Tap-a-word shows the whole segmented word (brief §2.3); mastery = learners treat two-syllable words as one word in counting tasks. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on marking word boundaries in syllable-spaced text, on two days.
- **Sources:** TH [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `d-and-dd`
- **Form:** *đ* (a d sound) versus *d* (a z sound in Hanoi, y-like in the South) [I; KB].
- **Use:** Serves `cando.a1.phonology`, `cando.a1.reading`: đ is a d sound; plain d is a z sound in Hanoi and a y-like sound in the South.
- **Pitfalls:** en, es, fr, pt-BR: reading *d* as a d sound (it is z in Hanoi, y-like in the South) and *đ* as a plain d without the implosive quality; all: typing *d* for *đ* [I].
- **Teach and prove:** Minimal pairs by label; mastery = correct letter in dictation. *Scoring:* reliable; *đ* is never folded into *d* in comparison (brief §2.3).
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `initial-consonant-spellings`
- **Form:** *ng*/*ngh*, *g*/*gh*, *c*/*k*/*q* for one sound; *th* aspirated, *ph* an f, *kh* a fricative, *nh*, *gi*, *tr*.
- **Use:** Serves `cando.a1.phonology`, `cando.a1.reading`: ng and ngh, nh, kh, th (aspirated), ph (an f), gi, qu; c, k and q for one sound; gh and ngh before i, e and ê.
- **Pitfalls:** en learners read *th* as English th and *ph* as p-h; *ng* at the start of a word dropped. hi: Hindi speakers already contrast aspirated and unaspirated stops, which helps with *t* versus *th*; final unreleased stops and *ng* at the start of a word need practice. pt-BR: *nh* is close to Portuguese *nh*, a help [I]. The Quốc ngữ script was shaped in part by Portuguese missionaries' spelling [I]. (map §5 contrast notes [I])
- **Teach and prove:** Spelling-rule cards; mastery = correct spelling choice before *i*, *e*, *ê*.
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `hanoi-initial-mergers`
- **Form:** *d*/*gi*/*r*, *s*/*x*, *ch*/*tr* sound alike in Hanoi; spelling keeps them apart.
- **Use:** Serves `cando.a1.phonology`, `cando.a1.listening`: in Hanoi speech d, gi and r sound alike, as do s and x, and ch and tr; spelling keeps them apart, so each word's spelling is learnt with it; Southern r, s and tr accepted.
- **Pitfalls:** All: spelling by sound, so *d*/*gi*/*r*, *s*/*x* and *ch*/*tr* are confused in writing; learners who hear Southern speech produce a trilled or tapped *r* and retroflex *s*, *tr*, which is accepted [I].
- **Teach and prove:** Each word learnt with its spelling; Southern *r*, *s*, *tr* accepted; mastery = spelling accuracy on taught words. *Scoring:* not scored in speech (merged in the taught variety); spelled correctly in writing.
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `final-consonants`
- **Form:** Unreleased final *p*, *t*, *c*, *ch*; checked syllables take only *sắc* or *nặng*; lip closure in final *-ng*, *-c* after rounded vowels [I; KB].
- **Use:** Serves `cando.a1.phonology`, `cando.a1.listening`: final p, t, c and ch are unreleased, and those syllables take only sắc or nặng; Hanoi final -nh and -ch; lip closure in final -ng and -c after o, ô and u.
- **Pitfalls:** es, pt-BR add a vowel; fr, en release the stop; zh-Hans drop it. es: Spanish rarely ends syllables in stops; learners add a vowel or drop the final. hi: Hindi speakers already contrast aspirated and unaspirated stops, which helps with *t* versus *th*; final unreleased stops and *ng* at the start of a word need practice. pt-BR: Brazilian speakers tend to add a vowel after a final stop. fr: French speakers release final stops. (map §5 contrast notes [I])
- **Teach and prove:** Listen for finals; mastery = correct final letter in dictation.
- **Sources:** KB [I]; TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `alphabet-and-spelling-aloud`
- **Form:** 29 letters; spelling a name with its vowel and tone marks; letter-name systems vary (map judgement call 10).
- **Use:** Serves `cando.a1.writing`, `cando.a1.phonology`: the 29 letters, and spelling a name aloud with its vowel and tone marks; letter names and the sound-based names used in schools both exist (native check).
- **Pitfalls:** All: naming vowel and tone marks inconsistently when spelling aloud; en, fr learners use their own letter names; mixing the two Vietnamese naming systems (map judgement call 10) [I].
- **Teach and prove:** Spell-your-name task; mastery = name spelled aloud and understood. *Mastery (receptive, reachable without speech scoring):* 8 of 10 names written correctly from spelled-aloud audio, with marks, on two days.
- **Sources:** Author knowledge [I] (verify); map row in `docs/curriculum/vi.md` [V-doc]

### `syllable-timed-rhythm`
- **Form:** Every syllable full and toned; no weak vowels; fast speech shortens grammar words.
- **Use:** Serves `cando.a1.phonology`: every syllable is full and keeps its tone; there is no English-style weak vowel, though fast speech shortens grammar words.
- **Pitfalls:** en, pt-BR reduce unstressed syllables and lose their tones.
- **Teach and prove:** Shadowing; scored by transcript only. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on choosing the natural, even rendition from two audio options, on two days.
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `introducing-yourself`
- **Form:** *Frame by label:* the *tên ... là* frame, *người* plus nationality, *làm* plus job, and the age question, all **taught as chunks first** [I]; `question-words` and `choosing-the-pronoun-pair` reinforce them later and are no longer prerequisites.
- **Use:** First meetings; name, age (asked to choose the pronoun pair), origin, home, job, languages.
- **Pitfalls:** *Register boundary:* age questions are normal here, unlike in en, es, fr, pt-BR.
- **Teach and prove:** Role-play; mastery = full introduction with a consistent pronoun pair, on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer, as French D3 [V-doc: `can-do.md` §1, `curriculum-map.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `likes-and-dislikes`
- **Form:** Frames and forms named in the map row (labels only): thích, không thích and ghét, and ngon for food
- **Use:** Food, hobbies, places; *thích*, *không thích*, *ghét*, *ngon*.
- **Pitfalls:** *Register boundary:* *ghét* is strong; softened forms preferred with elders [I].
- **Teach and prove:** Preference surveys; mastery = state and ask preferences. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer, as French D3 [V-doc: `can-do.md` §1, `curriculum-map.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `everyday-transactions`
- **Form:** Frames and forms named in the map row (labels only): Ordering, asking prices with bao nhiêu, bargaining politely in a market, paying, and asking to take food away
- **Use:** Market, stall, shop: ordering, *bao nhiêu*, polite bargaining, paying, takeaway.
- **Pitfalls:** *Register boundary:* kinship address to the seller is expected (`personal-reference-kinship` is now a prerequisite); bare imperatives are rude.
- **Teach and prove:** Stall role-play with prices; mastery = complete a purchase with correct numbers. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `simple-online-posts`
- **Form:** Frames and forms named in the map row (labels only): Short posts about what you did or liked, reactions, and form fields (full name in family-middle-given order, date of birth, address)
- **Use:** Short posts, reactions, form fields (family-middle-given name order).
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `introducing-yourself`, `likes-and-dislikes`, `aspect-da-dang-se`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Fill a form, write a two-line post; mastery = correct name order and marked text. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `can-do.md` §1, `curriculum-map.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `relaying-simple-information`
- **Form:** Frames and forms named in the map row (labels only): Passing on a name, number, price, time or place from a sign, notice or person
- **Use:** Passing on a name, number, price, time or place.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `numbers-time`, `location-o-and-motion-verbs`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Read-a-sign-and-tell items; mastery = accurate relay of numbers and places. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `can-do.md` §1, `curriculum-map.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `greetings-politeness`
- **Form:** Frames and forms named in the map row (labels only): xin chào, and chào plus a kinship word; cảm ơn, xin lỗi and không có gì; the have-you-eaten greeting recognised as a greeting
- **Use:** *xin chào*, *chào* plus a kinship word, *cảm ơn*, *xin lỗi*, *không có gì*; the eaten-yet greeting recognised.
- **Pitfalls:** *Register boundary:* *chào* alone to an elder is curt; *xin chào* is formal or learner-like in casual speech [I].
- **Teach and prove:** Greeting by picture (age, setting); mastery = correct greeting plus kinship word in 4 of 5 pictured situations (`personal-reference-kinship` is now a prerequisite), on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `choosing-the-pronoun-pair`
- **Form:** Frames and forms named in the map row (labels only): anh and em, chị and em, cô and cháu by age; tôi and bạn as safe defaults with peers; mình and bạn, and Northern tớ and cậu, between young friends; tao and mày only between close friends and rude otherwise
- **Use:** Every conversation; pairs by age and relation; *tôi*/*bạn* as safe defaults; *mình*/*bạn* and Northern *tớ*/*cậu* between young friends and classmates (recognised, optionally produced) [I].
- **Pitfalls:** *Register boundary:* *tao*/*mày* only between close friends, rude otherwise; recognised, never taught for production. en: English *I* and *you* have no single safe equivalent; teach the pairs early. (map §5 [I])
- **Teach and prove:** Scenario cards; mastery = right pair chosen for five age situations. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `respect-markers-a-da-vang`
- **Form:** Frames and forms named in the map row (labels only): ạ at the end of a sentence to an older person, dạ and vâng for yes (dạ in both North and South), thưa in formal address
- **Use:** Talking to elders, teachers, customers; *ạ* at the end, *dạ*/*vâng* for yes, *thưa* formally.
- **Pitfalls:** *Register boundary:* *vâng* is Northern-leaning, *dạ* used North and South [I]; *ạ* is most polite with the kinship word, but bare short replies plus *ạ* (after *vâng*, *dạ*, *cảm ơn*) are natural; *ạ* to a younger person or a peer sounds odd or ironic. hi: Hindi's graded *tū*, *tum*, *āp* and kinship address give a good intuition for the pronoun system, though the forms differ. (map §5 [I])
- **Teach and prove:** Elder-dialogue items; mastery = *ạ* and *dạ* used to an older person. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `plural-and-third-person-pronouns`
- **Form:** *chúng tôi* (we, not you), *chúng ta* (we, including you), *chúng mình*, *các* plus a kinship word, *họ*, kinship word plus *ấy*, *nó* [I].
- **Use:** Clusivity matters in invitations and speeches; *nó* is for children, animals and things and is rude for an adult outside close family [I].
- **Pitfalls:** Every launch native language lacks clusivity, so learners default to one "we"; *nó* for an adult; *họ* for a single person.
- **Teach and prove:** Picture items showing who is included; mastery = correct *chúng tôi*/*chúng ta* where inclusion is clear, and no *nó* for adults. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `location-nouns`
- **Form:** *trên*, *dưới*, *trong*, *ngoài*, *trước*, *sau*, *bên cạnh*, *giữa* before the place noun; the *bên*- and *phía*- compounds (*bên trong*, *phía trước*) [I]. *gần* and *xa* (near, far) are adjectives and are taught in `directions-vocab`.
- **Use:** These are nouns of place, so they follow *ở* or a motion verb; *trong* and *ngoài* also mean inside and outside a place.
- **Pitfalls:** en, es, fr, pt-BR learners omit *ở*; hi learners put the place word after the noun.
- **Teach and prove:** Room and street pictures; mastery = correct place word and order in describing a scene. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `con-as-for-topic-switch`
- **Form:** *còn* plus a noun or pronoun at the start of a turn; *còn ... thì* for contrast; *cũng* before the verb as the "me too" reply [I].
- **Use:** Switches the topic to a new person or thing ("and you?", "as for ..."), the first move after answering a greeting question; *cũng* returns the same answer. Told apart from *còn* "still" (`still-no-longer-about-to`, A2) by position: at the start of the turn, before a noun.
- **Pitfalls:** en, es, fr, pt-BR learners translate "and you" with *và*; *cũng* placed at the end like English "too".
- **Teach and prove:** Chunk first inside the greeting exchange, then contrast frames; mastery = *còn* used to return a question in 4 of 5 greeting dialogues and *cũng* before the verb, on two days. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `typing-telex-and-vni`
- **Form:** The Telex keystrokes for vowel marks, *đ* and the five tone marks (brief §2.3 [V-doc]); VNI as the numeric alternative.
- **Use:** Placed in pronunciation because it is the script-sound bridge, though it is a typing skill *(judgement)*; does not count for level-up.
- **Pitfalls:** All: tone mark typed before the vowel mark or on the wrong vowel; *dd* not used for *đ*; Telex letters (*s*, *f*, *r*, *x*, *j*) left in the text when the input method is off [I].
- **Teach and prove:** Mark picker or tone tiles on every typed A1 item (lesson and feed); a Telex/VNI guide on the first typing lesson; free typing practised from A2; raw Telex is decoded before grading. Not a prerequisite of any counted concept. *Mastery (receptive-reachable):* ten marked words entered correctly with Telex, VNI or the picker, on two days.
- **Sources:** Brief §2.3 [V-doc]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]


## A2

### `classifiers-extended`
- **Form:** *quyển*/*cuốn*, *tờ*, *bức*, *quả*/*trái*, *đôi*, *bộ*, *cây*, *căn*, *ngôi*; a classifier alone as "the one" [I].
- **Use:** The classifier with a demonstrative and no noun picks out a known thing; classifier plus noun reads as specific [I].
- **Pitfalls:** *cái* for everything (accepted in speech for many objects, but not for books, letters, paintings); zh-Hans transfer of Mandarin pairs. zh-Hans: the idea is familiar; the inventory and the frequent dropping in speech differ. (map §5 contrast notes [I])
- **Teach and prove:** Classifier on every noun card; shop tasks with the classifier alone; mastery = correct classifier for A2 nouns in writing. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `just-vua-moi`
- **Form:** *vừa*, *mới*, *vừa mới* before the verb; *mới* also "only then" [I].
- **Use:** Recent past; *mới* after a time phrase means "not until".
- **Pitfalls:** Confusing the "only then" use with "new"; adding *đã* as well.
- **Teach and prove:** Timeline items; mastery = recent-past descriptions without redundant *đã*. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `completion-xong-het`
- **Form:** *xong* (finished), *hết* (used up, all), verb plus *rồi* [I].
- **Use:** Task completion versus resources running out.
- **Pitfalls:** *xong* for things that run out; *hết* for finished tasks.
- **Teach and prove:** Picture contrasts (finished eating vs no food left); mastery = correct choice in narration. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `experience-and-frequency`
- **Form:** *đã từng*, *chưa bao giờ*; *thường*, *hay*, *luôn*, *thỉnh thoảng* [I].
- **Use:** Ever/never and how often; *hay* here is "often", not "or" (`or-questions-hay`).
- **Pitfalls:** *không bao giờ* for "never yet" (it means "never will/never does").
- **Teach and prove:** Habit surveys; mastery = *chưa bao giờ* vs *không bao giờ* correct. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `comparatives`
- **Form:** *hơn*, *nhất*, *bằng*, *như*, *giống*; *kém* recognised [I].
- **Use:** Adjective plus *hơn* plus standard; no "more" word before the adjective.
- **Pitfalls:** en, es, fr, pt-BR put a "more" word first; zh-Hans put the standard before the adjective; equality *bằng* confused with means *bằng* (`means-bang-and-about-ve`).
- **Teach and prove:** Comparison pictures; mastery = correct order in free comparison. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `connectors-basic`
- **Form:** *và*, *với*, *nhưng*, *hoặc*, *rồi*, *sau đó* [I].
- **Use:** *và* joins clauses less than English "and"; *với* for "with" and in noun pairs.
- **Pitfalls:** *và* overused between every clause.
- **Teach and prove:** Joining tasks; mastery = varied connectors in short narration. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `or-questions-hay`
- **Form:** *hay*, *hay là* in questions; *hoặc* in statements [I].
- **Use:** The question/statement split is the point.
- **Pitfalls:** *hoặc* in either-or questions.
- **Teach and prove:** Sort items; mastery = correct choice in both. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `because-vi-nen`
- **Form:** *vì*, *tại vì*, *do*; *nên*, *cho nên*; as a pair or alone [I].
- **Use:** Cause first is the default order; *do* is more formal.
- **Pitfalls:** *nên* (so) confused with *nên* (should) in `advice-and-obligation-nen-phai`.
- **Teach and prove:** Cause-result cards; mastery = both orders used correctly. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `if-neu-thi`
- **Form:** *nếu ... thì*; in speech *nếu* often dropped or replaced by *mà* [I] (verify).
- **Use:** Real conditions; *thì* marks the result clause.
- **Pitfalls:** Dropping *thì* in writing; putting the result first with *thì*.
- **Teach and prove:** Condition-result matching; mastery = correct frame in writing; spoken variants accepted. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I] (verify); map row in `docs/curriculum/vi.md` [V-doc]

### `when-khi-luc`
- **Form:** *khi*, *lúc*, *hồi* at the start of the clause [I].
- **Use:** *hồi* for a past period, frequent in the South.
- **Pitfalls:** *khi nào* (question) used as the conjunction.
- **Teach and prove:** Story-building items; mastery = correct conjunction placement. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `serial-verbs-and-directionals`
- **Form:** Verbs in a row with no link; *lên*, *xuống*, *ra*, *vào*, *về*, *qua*, *lại* after a verb [I].
- **Use:** Purpose and manner chains; direction words also carry abstract meanings later.
- **Pitfalls:** Inserting an "and" or "to" word between verbs.
- **Teach and prove:** Action-picture sequences; mastery = natural chains in narration. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `passive-duoc-bi`
- **Form:** *được* (good for the subject), *bị* (bad for the subject), with or without the doer [I].
- **Use:** Affective passives, very frequent; *bị* also with adjectives and illness.
- **Pitfalls:** Neutral passives forced into *bị*/*được*; *bị* for good events.
- **Teach and prove:** Good-or-bad sorting; mastery = correct choice in event reports. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `cho-uses`
- **Form:** *cho* as give, for, let, and "to" after giving verbs [I].
- **Use:** One word, several roles; position decides.
- **Pitfalls:** *cho* omitted after *gửi*, *đưa*; *cho* used as "for the purpose of" (`purpose-de`).
- **Teach and prove:** Role sorting; mastery = correct position for each role. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `purpose-de`
- **Form:** *để* plus verb for purpose; *để* in speech for "let me" [I].
- **Use:** Purpose after the main clause is the default order.
- **Pitfalls:** *cho* for purpose.
- **Teach and prove:** Purpose questions; mastery = *để* clauses in explanations. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `degree-words`
- **Form:** *rất*, *lắm*, *quá*, *hơi*, *khá*, *cực kỳ* [I].
- **Use:** *quá* as "too" and as an exclamation; *hơi* (a bit) often negative-tinged.
- **Pitfalls:** Stacking *rất* and *lắm*; *quá* read as always negative.
- **Teach and prove:** Intensity scales; mastery = correct position for each degree word. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `cung-and-deu`
- **Form:** *cũng*, *đều* before the verb; when both occur the order is *cũng đều* [I].
- **Use:** Also; all/both. *đều cũng* is not the taught form. *cũng* as the "me too" reply is met as a chunk at A1 (`con-as-for-topic-switch`).
- **Pitfalls:** Placing *cũng* at the end like English "too"; putting *đều* before *cũng*.
- **Teach and prove:** Position tasks; mastery = correct position and order in free production. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `reduplicatives-intro`
- **Form:** Full and partial doubled words as single words [I].
- **Use:** Softening or intensifying; recognition first, the frequent ones produced (map §3 counts them with the base when only degree changes).
- **Pitfalls:** Splitting them as two words; inventing doubles.
- **Teach and prove:** Recognition in reading; mastery = meaning of frequent doubles recognised. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `shopping-money-vocab`
- **Form:** Prices, discounts, cash, QR bank transfer, e-wallets, receipts. *Size and band:* about 50 items, drawn from rank band 1,001–2,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`, `cando.a2.interaction`); the field as the map describes it: prices, discounts, cash, bank transfer by QR code, e-wallets, quantities and receipts.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Checkout tasks; mastery = complete a purchase including payment method. *Each entry carries:* classifier or measure, spoken shortenings (*k* for thousand) tagged as spoken.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `travel-transport-vocab`
- **Form:** Motorbikes, ride-hailing, buses, trains, sleeper coaches, tickets, announcements. *Size and band:* about 50 items, drawn from rank band 1,001–2,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`, `cando.a2.listening`); the field as the map describes it: motorbikes, ride-hailing, buses, trains and sleeper coaches, tickets and announcements.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Announcement listening; mastery = book and follow a trip. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `health-vocab`
- **Form:** Illness (*ốm* North, *bệnh* South), symptoms with *bị*, clinic, pharmacy. *Size and band:* about 50 items, drawn from rank band 1,001–2,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`); the field as the map describes it: feeling ill (ốm in the North, bệnh in the South), the clinic and the pharmacy.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Pharmacy role-play; mastery = describe symptoms with *bị*. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `daily-routine-vocab`
- **Form:** Routine verbs with time words; *mỗi* (*mỗi ngày*) and *tất cả* as A2 chunks (the full quantifier contrast stays in `quantifiers-moi-moi-tung`, B1). *Size and band:* about 50 items, drawn from rank band 1,001–2,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`, `cando.a2.speaking`); the field as the map describes it: the day's routine with time words.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** My-day tasks; mastery = describe a day in order. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `leisure-sports-vocab`
- **Form:** Football, badminton, karaoke, cafés, going out. *Size and band:* about 50 items, drawn from rank band 1,001–2,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`); the field as the map describes it: football, badminton, karaoke, cafés and going out.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Invitation tasks; mastery = discuss weekend plans. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `describing-people`
- **Form:** Appearance and character, with comparatives. *Size and band:* about 50 items, drawn from rank band 1,001–2,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`, `cando.a2.speaking`); the field as the map describes it: appearance and character.
- **Pitfalls:** *Register boundary:* comments on weight and looks are more direct than in en, es, fr [I]; recognised, not modelled for production.
- **Teach and prove:** Describe-a-person tasks; mastery = description with three features. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `feelings-vocab`
- **Form:** Feelings and moods, often with *thấy* (feel) [I]. *Size and band:* about 50 items, drawn from rank band 1,001–2,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`); the field as the map describes it: feelings and moods.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Emotion cards; mastery = say how you feel and why. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `nature-and-animals-vocab`
- **Form:** Rivers, rice fields, mountains, sea, plants, animals with *con*/*cây*. *Size and band:* about 50 items, drawn from rank band 1,001–2,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`, `cando.a2.reading`); the field as the map describes it: rivers, rice fields, mountains, the sea, plants and animals with their classifiers.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Picture labelling with classifiers; mastery = correct classifier plus noun. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `hoi-vs-nga`
- **Form:** *hỏi* (Hanoi: mainly low falling, with a final rise in careful speech) versus *ngã* (rising with a break), distinct in Hanoi, merged in the South [I; KB].
- **Use:** Serves `cando.a2.phonology`, `cando.a2.listening`: the two tones learners confuse most; distinct in Hanoi (ngã with a break in the voice), merged in Southern speech, where speakers also mix them in spelling; both are graded in writing.
- **Pitfalls:** All: *hỏi* and *ngã* confused in listening and spelling; learners taught by Southern speakers merge them (accepted in speech, graded in spelling); zh-Hans learners may map them onto a Mandarin tone [I].
- **Teach and prove:** Discrimination drills; spelling items for frequent words. *Minimal-pair families:* the same syllable with hook versus tilde. *Scoring:* transcript-only; Southern merger accepted in speech, but the spelling is graded; the scorer accepts both *hỏi* shapes. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on *hỏi*/*ngã* discrimination and on spelling frequent words, on two days.
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `short-vowels-a-breve-circumflex`
- **Form:** *ă*/*â* as short partners of *a*/*ơ*; length with the final consonant.
- **Use:** Serves `cando.a2.phonology`: ă and â as short partners of a and ơ, and how vowel length interacts with the final consonant.
- **Pitfalls:** es: Spanish has five vowels; *ư*, *ơ*, *â* and the *e*/*ê* and *o*/*ô* pairs need training. (map §5 contrast notes [I])
- **Teach and prove:** Minimal pairs by label; dictation. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on minimal-pair discrimination and dictation, on two days.
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `centring-diphthongs`
- **Form:** *ia*/*iê*, *ua*/*uô*, *ưa*/*ươ* spelled by whether a final follows; *iê* is written *yê* at the start of a syllable and after the glide *u*, and *ia* as *ya* after the glide *u*; tone mark position on each (QD rule [V, secondary]). *Onsets qu and gi:* the *u* and *i* belong to the onset, not to a *ua*/*ia* diphthong, so the mark goes on the next vowel [I].
- **Use:** Serves `cando.a2.phonology`, `cando.a2.reading`: one sound with two spellings, depending on whether a final follows (iê is written yê at the start of a syllable and after the glide u, and ia as ya after the glide u), and where the tone mark goes on each; after qu and gi the u and i belong to the onset, so the mark goes on the next vowel.
- **Pitfalls:** All: *ia* written where *iê* is needed before a final and vice versa; *yê*/*ya* after the glide *u* missed; tone mark placed on the wrong vowel, especially after *qu* and *gi* [I].
- **Teach and prove:** Spelling-rule drills; mastery = correct spelling and mark position, 8 of 10 on two days (written, so reachable without speech scoring).
- **Sources:** QD [V, secondary]; TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `southern-sounds-recognition`
- **Form:** Five tones, *v*/*d* as y-like sounds, merged finals [I].
- **Use:** Serves `cando.a2.listening`, `cando.a2.phonology`: five tones, v and d as y-like sounds, merged finals after some vowels; understood from A2, accepted in production, never required.
- **Pitfalls:** All learners taught in Hanoi speech: failing to recognise Southern *v*/*d*/*gi* as one y-like sound, the merged *hỏi*/*ngã*, and merged finals; treating Southern speech as wrong [I].
- **Teach and prove:** Paired North/South clips; mastery = comprehension of slow Southern speech. *Scoring:* recognition only; Southern production accepted, never required.
- **Sources:** KB [I]; usage [I] (verify); map row in `docs/curriculum/vi.md` [V-doc]

### `tones-in-fast-speech`
- **Form:** Tone shapes compressed in connected speech; grammar words shortened.
- **Use:** Serves `cando.a2.listening`, `cando.a2.phonology`: tones in connected speech, shortened grammar words, and pitch on question particles within their own tones.
- **Pitfalls:** en, es, fr, pt-BR: flattening the tones of content words along with the grammar words; expecting citation-form tones in natural-speed clips and missing words [I].
- **Teach and prove:** Listening at natural speed with slow-down; scored by transcript only. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on dictation of short natural-speed phrases (tone marks scored in the written answer), on two days.
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `everyday-connectors`
- **Form:** Frames and forms named in the map row (labels only): Joining sentences with và, nhưng, vì, nên and sau đó
- **Use:** Joining simple sentences in speech and short writing.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `connectors-basic`, `because-vi-nen`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Write a five-sentence paragraph; mastery = three different connectors. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `invitations-and-arrangements`
- **Form:** Frames and forms named in the map row (labels only): Inviting, accepting, and declining politely with a reason or a promise of next time
- **Use:** Inviting, accepting, declining with a reason or "next time".
- **Pitfalls:** *Register boundary:* direct refusal is face-threatening; a reason or promise is expected [I].
- **Teach and prove:** Chat role-play; mastery = a polite decline. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `online-transactions`
- **Form:** Frames and forms named in the map row (labels only): Ordering on shopping and food apps, booking rides, paying on delivery, and the confirmation messages
- **Use:** Shopping and food apps, ride booking, cash on delivery, confirmations.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `simple-online-posts`, `shopping-money-vocab`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** App-screen reading; mastery = complete an order flow. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `can-do.md` §1, `curriculum-map.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `relaying-the-main-point`
- **Form:** Frames and forms named in the map row (labels only): Passing on the main point of a short notice, message or announcement
- **Use:** Passing on the gist of a notice or announcement.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `relaying-simple-information`, `connectors-basic`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Relay tasks; mastery = main point and one detail relayed. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `can-do.md` §1, `curriculum-map.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `group-task-language`
- **Form:** Frames and forms named in the map row (labels only): Asking what others think, suggesting, agreeing and dividing up a simple task
- **Use:** Asking others' views, suggesting, dividing a task.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `invitations-and-arrangements`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Group chat simulation; mastery = suggest and assign. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer, as French D9 [V-doc: `can-do.md` §1, `curriculum-map.md`]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `telling-what-you-did`
- **Form:** Frames and forms named in the map row (labels only): A short series of past events with đã, rồi, xong and sau đó
- **Use:** Short past narratives with *đã*, *rồi*, *xong*, *sau đó*.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `completion-xong-het`, `experience-and-frequency`, `connectors-basic`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Weekend story; mastery = ordered events without over-using *đã*. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `polite-requests`
- **Form:** Frames and forms named in the map row (labels only): làm ơn, cho ... với, nhờ, được không, and softening with nhé and ạ
- **Use:** *làm ơn*, *cho ... với*, *nhờ*, *được không*, softened with *nhé*, *ạ*.
- **Pitfalls:** *Register boundary:* *làm ơn* can sound impatient in some contexts [I] (verify).
- **Teach and prove:** Request scenarios; mastery = a softened request to a stranger. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `informal-messages`
- **Form:** Frames and forms named in the map row (labels only): Chat abbreviations and typing without marks, read but not produced in graded writing; emoji and stickers
- **Use:** Chat abbreviations and text without marks; read, not produced in graded writing.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `choosing-the-pronoun-pair`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Reading chat screenshots (Okiri-made); mastery = understand five common chat spellings. *Feed:* recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `northern-southern-vocabulary`
- **Form:** Frames and forms named in the map row (labels only): The frequent pairs (bowl, spoon, pork, corn, fruit, ill, yes); Northern produced, both accepted
- **Use:** Frequent pairs (bowl, spoon, pork, corn, fruit, ill, yes); Northern produced, both accepted.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `food-drink-vocab`), and the general trap is treating the other region's word as wrong: both are accepted, never marked wrong (map header) [I].
- **Teach and prove:** Pair matching; mastery = recognise both forms. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `calling-people-oi`
- **Form:** Frames and forms named in the map row (labels only): ơi after a kinship word to call someone (a server, a stall holder, a friend), and kinship words for strangers in shops
- **Use:** Kinship word plus *ơi* to call a server, seller, friend.
- **Pitfalls:** *Register boundary:* shouting *ơi* is normal in markets and restaurants [I].
- **Teach and prove:** Restaurant role-play; mastery = correct kinship word plus *ơi*. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `still-no-longer-about-to`
- **Form:** *vẫn*, *còn*, *vẫn còn* before the verb; *nữa* after it; *không ... nữa*; *sắp* before the verb, often with final *rồi*; *định* before the verb for 'intend to' [I].
- **Use:** Continuation, cessation and imminence, the "phase" meanings English carries with still/anymore/about to.
- **Pitfalls:** *còn* (still) confused with contrastive *còn* (as for, `con-as-for-topic-switch`); *nữa* placed before the verb.
- **Teach and prove:** Timeline pictures (still raining, no longer raining, about to rain); mastery = correct choice and position in narration. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `duration-bao-lau`
- **Form:** *bao lâu*; a length of time after the verb; *được* plus time (so far); *mất* plus time (taken); *từ ... đến* [I].
- **Use:** How long something has lasted or took; *trong* plus time for "within".
- **Pitfalls:** Placing the duration before the verb (zh-Hans, hi); *khi nào* for "how long".
- **Teach and prove:** Journey and study-time questions; mastery = correct question and answer frames. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `advice-and-obligation-nen-phai`
- **Form:** *nên*, *không nên*; *phải*, *cần phải*; *không cần*, *không phải* (no need) [I].
- **Use:** Advice versus duty; *không phải* plus verb is "don't have to", not prohibition.
- **Pitfalls:** *không phải* read as "must not"; *phải* for polite advice (too strong).
- **Teach and prove:** Advice-column scenarios; mastery = correct strength for the situation. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `ordinals-and-fractions`
- **Form:** *thứ* plus number; special *thứ nhất* and *thứ tư*; *lần thứ*; *nửa*, *rưỡi*, *phần* [I] (verify).
- **Use:** Rankings, floors, the nth time, halves; percentages recognised (`large-numbers-and-figures`).
- **Pitfalls:** *thứ một* by analogy; confusing weekday *thứ* with ordinal *thứ*.
- **Teach and prove:** Race results and recipes; mastery = correct ordinals including the special forms. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I] (verify); map row in `docs/curriculum/vi.md` [V-doc]

### `measure-words-and-containers`
- **Form:** *cân*/*ký*, *lạng*, *chai*, *cốc*/*ly*, *bát*/*chén*, *đĩa*, *gói*, *hộp* between number and noun [I].
- **Use:** Market and café quantities; Northern taught, Southern accepted.
- **Pitfalls:** Adding a classifier as well; *ký* marked wrong (it must not be).
- **Teach and prove:** Market role-play; mastery = correct measure in orders. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `tet-festivals-and-customs-vocab`
- **Form:** Tết and the lunar new year, mid-autumn festival, death anniversaries (*giỗ*), lucky money (*lì xì*), the ancestors' altar, pagodas and temples [I]. *Size and band:* about 40 items; hand-pinned *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.a2.vocabulary`, `cando.a2.reading`); the field as the map describes it: tết and the lunar new year, the mid-autumn festival, death anniversaries, lucky money, the ancestors' altar, pagodas and temples, as met in greetings, ads and family talk.
- **Pitfalls:** *Register boundary:* religious and ancestor practices described neutrally; reviewed under brief §6.
- **Teach and prove:** Reading festival ads and greetings; mastery = explain three Tết customs in simple words. *Each entry carries:* lunar/solar calendar tag, culture note, Northern/Southern variant where one exists.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `only-chi-thoi`
- **Form:** *chỉ* before the verb or the number; final *thôi*; *chỉ ... thôi* together; contrast with *mới* "only then" (`just-vua-moi`) [I].
- **Use:** Restriction in shopping, prices, quantities and time; *thôi* alone at the end softens ("that's all", "just").
- **Pitfalls:** *chỉ* placed at the end like English "only"; *thôi* read only as the verb "stop, enough"; *mới* and *chỉ* swapped.
- **Teach and prove:** Shop and quantity tasks; mastery = *chỉ* in the right position, with or without *thôi*, in 8 of 10 items on two days, plus one productive use in a purchase. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `means-bang-and-about-ve`
- **Form:** Verb plus *bằng* plus means, instrument, material or language; verbs of talking and knowing plus *về* plus the topic [I].
- **Use:** By bus, with chopsticks, made of wood, in Vietnamese; *về* "about" is told apart from the motion verb *về* "go back" (`location-o-and-motion-verbs`).
- **Pitfalls:** *với* for the instrument (it means "together with"); means *bằng* confused with equality *bằng* (`comparatives`); *về* left out after *nói*.
- **Teach and prove:** Transport and food pictures; sort means-*bằng* from equality-*bằng*; mastery = 8 of 10 on two days and one productive use about how you travel. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `question-intonation`
- **Form:** Particle-less and echo questions versus statements: raised pitch register, especially on the final syllable, and final lengthening, with the lexical tones kept (Đỗ, Trần and Boulakia 1998; Hạ 2012) [I].
- **Use:** Serves `cando.a2.phonology`, `cando.a2.listening`: particle-less and echo questions marked by a raised pitch register and lengthening on the final syllable, with the tones kept; recognition and feedback only.
- **Pitfalls:** en, es, fr, pt-BR: adding a sentence-final rise that overrides the last syllable's tone (a *huyền* or *nặng* syllable heard as *sắc*); zh-Hans, hi: no specific interference expected [I].
- **Teach and prove:** Question-or-statement judgements on clips and TTS pairs; shadowing with feedback. *Scoring:* recognition and feedback only; never fails an item; does not count for level-up (D8). *Mastery (receptive):* 8 of 10 question-or-statement judgements, on two days.
- **Sources:** Đỗ, Trần and Boulakia 1998 [I]; Hạ 2012 [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `tone-combinations`
- **Form:** The 36 ordered tone pairs across two-syllable words; each tone keeps its shape next to another [I; teaching practice].
- **Use:** Serves `cando.a2.phonology`, `cando.a2.listening`: the six tones in combination across two-syllable words, drilled as pairs so each tone holds its shape next to another.
- **Pitfalls:** All: a tone correct in isolation drifts next to another tone (the second of two falling or two rising tones flattened); en speakers stress one syllable of the pair and reduce the other [I].
- **Teach and prove:** Pair drills on frequent two-syllable words; shadowing. *Scoring:* transcript-only today; later pitch scoring per syllable. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on naming both tones of two-syllable words heard, on two days.
- **Sources:** KB [I]; teaching practice [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `wishes-and-congratulations`
- **Form:** *Frame by label:* *chúc* plus the addressee's kinship word plus the wish; *chúc mừng* for congratulations [I].
- **Use:** Tết, birthdays, weddings, exams, new jobs, recovery; in person and by message.
- **Pitfalls:** *Register boundary:* to elders the kinship word and *ạ* are expected; wishes for health and peace before wealth to the old [I].
- **Teach and prove:** Card-writing and voice-message tasks; mastery = a wish with the right kinship word. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `interjections-and-backchannels`
- **Form:** Frames and forms named in the map row (labels only): ừ, ờ, dạ, ôi, ồ, trời ơi and the short surprised and agreeing replies: which show you are listening, and which are too casual for an older person
- **Use:** Reacting and showing you are listening: *ừ*, *ờ*, *dạ*, *ôi*, *ồ*, *trời ơi* [I].
- **Pitfalls:** *Register boundary:* *ừ* and *ờ* only to equals or younger people; *dạ* to elders; *trời ơi* casual.
- **Teach and prove:** Listening for reactions; choose-the-reply items; mastery = no *ừ* to an elder. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]


## B1

### `topic-thi`
- **Form:** Topic or frame phrase plus *thì* plus comment; object fronting without *thì* [I].
- **Use:** Sets the frame (time, condition, contrast) and topicalises; very frequent in speech, also as a filler (`spoken-fillers`).
- **Pitfalls:** zh-Hans learners equate it with a Mandarin pause particle (partly right); others avoid it and sound flat.
- **Teach and prove:** Contrast pairs with and without *thì*; mastery = *thì* used for contrastive topics in speaking tasks. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `relative-clauses-ma`
- **Form:** Noun plus clause, with or without *mà* [I].
- **Use:** Modifier after the noun, like adjectives; *mà* more frequent in speech and to avoid ambiguity.
- **Pitfalls:** zh-Hans and hi learners put the clause before the noun; en learners look for a "who/which" pronoun. zh-Hans: modifiers follow the noun, the reverse of Chinese; the most persistent structural error for Chinese speakers. (map §5 contrast notes [I])
- **Teach and prove:** Combine-two-sentences items; mastery = correct order in writing. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `reported-speech`
- **Form:** *nói*, *bảo*, *hỏi* plus *rằng*, *là* or nothing [I].
- **Use:** No backshift; pronouns re-chosen for the new speaker-listener pair.
- **Pitfalls:** es, fr, pt-BR learners try to backshift; keeping the original kinship pronouns.
- **Teach and prove:** Relay tasks; mastery = correct pronoun re-choice in reports. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `concession-tuy-nhung`
- **Form:** *tuy*, *mặc dù*, *dù* paired with *nhưng*; *dù sao* [I].
- **Use:** Both halves marked, unlike English "although".
- **Pitfalls:** en learners drop *nhưng*, which is accepted in speech but expected in writing [I].
- **Teach and prove:** Join-the-clauses items; mastery = paired form in writing. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `cang-cang`
- **Form:** *càng ... càng*; *ngày càng* [I].
- **Use:** Proportional change and increasing trends.
- **Pitfalls:** A comparative word added after the adjective.
- **Teach and prove:** Trend descriptions; mastery = correct frame in two-clause items. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `quantifiers-moi-moi-tung`
- **Form:** *mỗi*, *mọi*, *từng*, *cả*, *tất cả*, *toàn bộ*, *hết* [I].
- **Use:** Each (distributive), every, one by one, whole, all; *hết* after the verb.
- **Pitfalls:** *mỗi* and *mọi* swapped; *tất cả* placed after the noun.
- **Teach and prove:** Picture sets; mastery = correct quantifier for distributive versus collective. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `reciprocal-and-reflexive`
- **Form:** *nhau*, *tự*, *chính* plus pronoun [I].
- **Use:** Each other; by oneself; oneself emphatic.
- **Pitfalls:** *tự* placed after the verb; *nhau* with a singular subject.
- **Teach and prove:** Action pictures; mastery = correct reciprocal and reflexive forms. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `causatives`
- **Form:** *bắt*, *khiến*, *làm cho*, *để cho* [I].
- **Use:** Force, cause (often emotions), let.
- **Pitfalls:** *cho* alone for "make someone".
- **Teach and prove:** Cause-effect stories; mastery = correct causer verb by meaning. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `result-complements`
- **Form:** Verb plus *thấy*, *được*, *nổi*, *xong*, *mất* [I].
- **Use:** Perceived, managed, able (with effort), finished, lost; negated as verb plus *không* plus result.
- **Pitfalls:** Omitting the result (*nhìn* vs *nhìn thấy*); wrong negation position.
- **Teach and prove:** Contrast pairs; mastery = correct complement in narration. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `negation-extended`
- **Form:** *chẳng*, *chả*, *không ... đâu*, *có ... đâu*, *không hề*, *chưa hề* [I].
- **Use:** Emphatic and contradicting denial; *chả* Northern colloquial.
- **Pitfalls:** *đâu* read as "where" in these frames.
- **Teach and prove:** Listening for emphatic denial; mastery = understand and use *không ... đâu*. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `question-particles-extended`
- **Form:** *hả*, *à*, *chứ*, *sao*, *nhỉ*, *cơ*, *vậy*/*thế* [I].
- **Use:** Each signals expectation: surprise, assumed yes, seeking agreement, softening. *nhỉ* (Northern) seeks agreement after statements and, after question words, is a self-directed "I wonder / remind me" softener; Southern speech uses *ha*/*hen* for the agreement-seeking use [I].
- **Pitfalls:** *hả* to elders (too casual); *nhỉ* in a request to an elder with no *ạ*.
- **Teach and prove:** Match particle to the speaker's attitude; mastery = appropriate particle in role-play. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** NDH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `indefinite-question-words`
- **Form:** Question word plus *cũng*; question words in negatives [I].
- **Use:** Anyone, anything, anywhere; nobody, nothing in negatives.
- **Pitfalls:** Looking for separate indefinite words.
- **Teach and prove:** Transformation items; mastery = correct forms in free production. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `time-clauses`
- **Form:** *trước khi*, *sau khi*, *trong khi*, *từ khi*, *cho đến khi*; *vừa ... vừa* [I].
- **Use:** Time-clause first is the default.
- **Pitfalls:** *sau khi* with a noun (needs *sau*).
- **Teach and prove:** Story sequencing; mastery = varied time clauses in narration. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `emphasis-chinh-ngay-ca`
- **Form:** *chính*, *ngay*, *cả ... cũng*, *đến ... cũng* [I].
- **Use:** The very one, right (here/now), even.
- **Pitfalls:** *cũng* omitted in the even-frame.
- **Teach and prove:** Emphasis transformations; mastery = correct even-frames. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `work-and-study-vocab`
- **Form:** Jobs, offices, applications, schools, universities; Sino-Vietnamese terms linked to `sino-vietnamese-roots`. *Size and band:* about 60 items, drawn from rank band 2,001–3,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b1.vocabulary`); the field as the map describes it: jobs, offices, applications, schools and universities.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** CV and timetable tasks; mastery = describe your work or study. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `technology-internet-vocab`
- **Form:** Devices, apps, online services; English loans and Vietnamese forms both accepted. *Size and band:* about 60 items, drawn from rank band 2,001–3,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b1.vocabulary`, `cando.b1.online`); the field as the map describes it: devices, apps and online services, with English loans and their Vietnamese forms.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Settings-screen reading; mastery = explain a tech problem. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `housing-vocab`
- **Form:** Renting, deposits, utilities, alleys, neighbours. *Size and band:* about 60 items, drawn from rank band 2,001–3,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b1.vocabulary`); the field as the map describes it: renting, deposits, utilities, alleys and neighbours.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Rental ad reading; mastery = ask about a rental. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `everyday-admin-vocab`
- **Form:** Identity cards, residence registration, visas, banks, forms. *Size and band:* about 60 items, drawn from rank band 2,001–3,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b1.vocabulary`, `cando.b1.reading`); the field as the map describes it: identity cards, residence registration, visas, banks and forms.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Form filling; mastery = complete an admin form. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `false-friends`
- **Form:** French-era loans with shifted meaning; Sino-Vietnamese words whose meaning differs from the Chinese source (zh-Hans); keyed by native language. *Size and band:* about 30 items per native language; hand-picked *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b1.vocabulary`); the field as the map describes it: words that look like words in the learner's language but differ in meaning, keyed by native language.
- **Pitfalls:** es: few; some French loans are recognisable through Spanish cognates (*cà phê*, café), others are not (*ga*, from French gare) [I]. fr: French loans from the colonial period are frequent in everyday words (food, household, transport) and recognisable once respelt; a few have shifted meaning. (map §5 contrast notes [I])
- **Teach and prove:** Contrast cards per native language; mastery = correct meaning in context. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; contrast notes [V-doc: map §5]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `sino-vietnamese-roots`
- **Form:** Frequent Sino-Vietnamese syllables as meaning units for guessing compounds. *Size and band:* about 150 roots, drawn from rank band 2,001–3,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b1.vocabulary`, `cando.b1.reading`); the field as the map describes it: sino-Vietnamese syllables as meaning units (learn, country, family, big) for guessing compound words.
- **Pitfalls:** zh-Hans: a large share of formal vocabulary is Sino-Vietnamese and recognisable to Chinese speakers once the sound correspondences are learnt; some compounds have shifted meaning, and the native word order inside some compounds differs. A strong head start at B1–C1. (map §5 contrast notes [I])
- **Teach and prove:** Compound-guessing; mastery = correct guesses on unseen transparent compounds. *Each entry carries:* root meaning, a few transparent compounds by label, register (formal).
- **Sources:** NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `loanwords`
- **Form:** French-era loans (food, household, transport) and English loans; respelling conventions. *Size and band:* about 60 items, drawn from rank band 2,001–3,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b1.vocabulary`); the field as the map describes it: french-era loans and English loans in modern speech, and how they are respelt.
- **Pitfalls:** fr: French loans from the colonial period are frequent in everyday words (food, household, transport) and recognisable once respelt; a few have shifted meaning. (map §5 contrast notes [I])
- **Teach and prove:** Loan recognition; mastery = recognise respelt loans in reading. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs).
- **Sources:** NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `final-particle-intonation`
- **Form:** Attitude through particles, length and pitch range, tones unchanged.
- **Use:** Serves `cando.b1.phonology`, `cando.b1.listening`: how speakers add surprise, doubt or warmth through particles, length and range without changing the tones.
- **Pitfalls:** en, es, fr, pt-BR: expressing attitude by English-style pitch contours instead of particles and length, which changes the tones [I].
- **Teach and prove:** Listen-and-judge-attitude items. *Scoring:* feedback only; not scored. *Mastery (receptive, reachable without speech scoring):* 8 of 10 listen-and-judge-attitude items, on two days.
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `connected-speech-reductions`
- **Form:** Southern fused third-person forms, colloquial negation, Northern fast forms; recognition only.
- **Use:** Serves `cando.b1.listening`, `cando.b1.phonology`: southern fused third-person pronouns, Southern colloquial negation, and Northern fast forms; recognition only, full forms in production.
- **Pitfalls:** All: not recognising Southern fused third-person forms and fast negation, then taking them for unknown words; producing reduced forms in graded writing [I].
- **Teach and prove:** Listening with full-form transcripts. *Scoring:* never required in production. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on matching fast forms to their full forms, on two days.
- **Sources:** Usage [I]; placement *(judgement)*; map row in `docs/curriculum/vi.md` [V-doc]

### `discourse-particles`
- **Form:** Frames and forms named in the map row (labels only): mà, chứ, đấy, cơ, thôi, kìa and đi: what each adds about the speaker's attitude and the listener
- **Use:** Attitude in spoken turns: *mà*, *chứ*, *đấy*, *cơ*, *thôi*, *kìa*, *đi*.
- **Pitfalls:** *Register boundary:* several are too familiar for elders without *ạ*.
- **Teach and prove:** Choose-the-particle in dialogue; mastery = appropriate particle in two contexts each. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** NDH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `spoken-fillers`
- **Form:** Frames and forms named in the map row (labels only): Fillers such as thì, kiểu, cái and the hesitation sounds that buy time
- **Use:** Buying time: *thì*, *kiểu*, *cái*, hesitation sounds.
- **Pitfalls:** *Register boundary:* *kiểu* is youthful [I].
- **Teach and prove:** Listening; recognition first, then choose-the-filler in a turn. *Mastery:* the fitting filler chosen in 8 of 10 turns, and ten fillers recognised in clips, on two days. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `idioms`
- **Form:** Frames and forms named in the map row (labels only): High-frequency idioms of everyday speech, with their register
- **Use:** High-frequency idioms with register labels.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `everyday-vocab`), and no typical failure specific to idioms was recorded; using an idiom literally or in the wrong register is expected but not checked [I].
- **Teach and prove:** Meaning-in-context; mastery = correct use of three idioms. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `sequencing-a-story`
- **Form:** Frames and forms named in the map row (labels only): Telling a story or a film plot in order with time clauses and sequence words
- **Use:** Stories and plots with time clauses and sequence words.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `time-clauses`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Retell a short clip; mastery = clear sequence. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `expressing-opinion`
- **Form:** Frames and forms named in the map row (labels only): Giving and asking for opinions with brief reasons
- **Use:** Opinions with *nghĩ*, *thấy*, *theo* plus a pronoun [I].
- **Pitfalls:** *Register boundary:* blunt disagreement with elders avoided.
- **Teach and prove:** Opinion prompts; mastery = opinion plus reason. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `cause-and-consequence`
- **Form:** Frames and forms named in the map row (labels only): Reasons and results with vì, do, nên, vì vậy and cho nên
- **Use:** Reasons and results with *vì*, *do*, *nên*, *vì vậy*, *cho nên*.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `because-vi-nen`, `concession-tuy-nhung`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Explain-why tasks; mastery = linked cause and result. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `complaints-and-problems`
- **Form:** Frames and forms named in the map row (labels only): Explaining a problem with bị, complaining politely and asking for a fix in shops, offices and rented rooms
- **Use:** Problems with *bị*, polite complaints in shops, offices, rentals.
- **Pitfalls:** *Register boundary:* face-saving softeners expected.
- **Teach and prove:** Complaint role-play; mastery = problem stated and fix requested politely. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `hopes-plans-ambitions`
- **Form:** Frames and forms named in the map row (labels only): Hopes and plans with hy vọng, dự định, muốn and ước
- **Use:** *hy vọng*, *dự định*, *muốn*, *ước*.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `modal-verbs`, `if-neu-thi`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Future-plan tasks; mastery = plan and hope distinguished. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `online-comments-and-replies`
- **Form:** Frames and forms named in the map row (labels only): Commenting on posts, replying to others and asking for clarification
- **Use:** Comments, replies, clarifications, with online pronoun choices.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `expressing-opinion`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Reply-to-post tasks on Okiri-made posts; mastery = relevant reply. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `summarising-a-short-text`
- **Form:** Frames and forms named in the map row (labels only): Passing on the information in a clear, short text on a familiar subject
- **Use:** Passing on a short clear text.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `relaying-the-main-point`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Summary tasks; mastery = key points kept. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `checking-understanding`
- **Form:** Frames and forms named in the map row (labels only): Repeating back, asking for repetition and confirming details
- **Use:** Repeating back, asking for repetition, confirming with *phải không*.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `yes-no-questions`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Dictation-confirmation tasks; mastery = confirm details correctly. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `informal-go-between`
- **Form:** Frames and forms named in the map row (labels only): Relaying what one person says to another, choosing the pronoun pair afresh for each side
- **Use:** Relaying between two people, re-choosing the pronoun pair for each side.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `relaying-the-main-point`, `choosing-the-pronoun-pair`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Three-party simulations; mastery = correct pairs for both sides. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `formal-register`
- **Form:** Frames and forms named in the map row (labels only): Formal emails and letters: Kính gửi, Quý khách, chúng tôi, and the layout of an official letter
- **Use:** Formal emails and letters: *Kính gửi*, *Quý khách*, *chúng tôi*, letter layout.
- **Pitfalls:** *Register boundary:* no kinship pronouns in official letters.
- **Teach and prove:** Email writing; mastery = correct opening, closing and pronouns. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `code-switching-with-english`
- **Form:** Frames and forms named in the map row (labels only): When young urban speakers mix English into Vietnamese and when they do not; recognising mixed speech without treating it as wrong
- **Use:** Urban mixing; recognised without being marked wrong.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `informal-messages`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Listening to mixed speech; mastery = comprehension, not production. *Mastery evidence:* comprehension items at 8 of 10 on two days; no production scored. *Feed:* recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `respect-vocabulary`
- **Form:** Frames and forms named in the map row (labels only): Respectful words for elders and at ceremonies (xin phép, kính, cụ), and the face-saving way to refuse
- **Use:** *xin phép*, *kính*, *cụ*; face-saving refusals.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `respect-markers-a-da-vang`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Elder and ceremony scenarios; mastery = polite refusal. *Mastery evidence:* in a 60–90-word message or a four-turn exchange, the frame used correctly at least twice; AI-judge rubric (task, frame, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `indirect-questions`
- **Form:** *không biết ... không*, *hỏi ... có ... không*, *xem ... không*, *liệu*; question words kept in place after *biết* and *hỏi* [I].
- **Use:** Wondering, asking on someone's behalf, polite enquiry; *không biết* at the start softens a question.
- **Pitfalls:** en learners use an "if/whether" word that does not exist; dropping the final *không*.
- **Teach and prove:** Relay-a-question tasks; mastery = correct embedded frames in mediation tasks. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `reduplication-patterns`
- **Form:** Full doubles, partial doubles (shared initial or shared rhyme), and tone-register harmony between the halves: both from {*ngang*, *sắc*, *hỏi*} or both from {*huyền*, *ngã*, *nặng*} [I] (verify); ideophonic sound and shape words [I; NDH].
- **Use:** Softening (a bit), intensifying, vividness; many doubled words are lexicalised and are their own words (map §3).
- **Pitfalls:** Inventing doubles from any adjective; a copied half whose tone breaks the register harmony.
- **Teach and prove:** Recognition and meaning-guessing in reading; production limited to frequent lexicalised items; mastery = meaning of new doubles guessed in context, 8 of 10 on two days, and the harmony rule applied in a choose-the-tone item. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `epistemic-hedges`
- **Form:** *có lẽ*, *hình như*, *chắc*, *có vẻ*, *dường như*; hearsay *nghe nói*, *nghe đâu* [I].
- **Use:** Degrees of certainty and second-hand information (the nearest Vietnamese has to evidentials, lexical only).
- **Pitfalls:** *chắc* read as "sure" (often "probably") [I].
- **Teach and prove:** Certainty scales; mastery = hedge strength matched to evidence. *Level:* re-levelled from B2 to B1 by the resolver (9 December): *chắc*, *hình như*, *có lẽ* and *có vẻ* are everyday conversation words; *chắc* and *hình như* may be met as chunks earlier. `hedging-and-nuance` stays at B2. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; re-levelled from B2 *(judgement)*; map row in `docs/curriculum/vi.md` [V-doc]

### `extended-kinship-and-in-laws`
- **Form:** *nội* (father's side) and *ngoại* (mother's side). Northern (taught): *bác* for a parent's **older** sibling on either side; *chú* for the father's younger brother; *cô* for the father's younger sister; *cậu* for the mother's brother (younger, in Northern usage); *dì* for the mother's younger sister. Southern (accepted): *dì* for a mother's sister of any age, *bác* for the father's older sibling, *cậu* for a mother's brother of any age. Relatives by marriage: *thím* (wife of *chú*), *mợ* (wife of *cậu*), *dượng* (husband of *cô* or *dì*); in-laws; birth-order names (*cả* in the North; *Hai*, *Ba* in the South) [I] (verify). *Size and band:* about 25 terms; hand-pinned (`frequency/vi.md` Targets and bands, B1).
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b1.vocabulary`, `cando.b1.interaction`); the field as the map describes it: nội and ngoại for the two sides; in Northern usage bác for a parent's older sibling on either side, chú and cô for the father's younger brother and sister, cậu for the mother's (younger) brother and dì for her younger sister, with the Southern system accepted; thím, mợ and dượng for relatives by marriage; in-laws; and birth-order names (cả in the North; Hai, Ba in the South).
- **Pitfalls:** *Register boundary:* Southern birth-order address starts at *Hai* for the eldest [I]; recognised, not required. Southern kinship uses are accepted, never marked wrong.
- **Teach and prove:** Family-tree tasks with both sides; mastery = correct term for six relatives (Northern or Southern system accepted), on two days. *Each entry carries:* side, relative age, region, and whether the word also serves as a pronoun.
- **Sources:** TH [I]; usage [I] (verify); map row in `docs/curriculum/vi.md` [V-doc]

### `confusable-verbs`
- **Form:** *biết*, *quen*, *hiểu*; *mang*, *đem*, *đưa*, *lấy*; *nói*, *kể*, *bảo* (single verbs, labels only) [I]. The motion verbs *đi*, *về*, *đến* stay in `location-o-and-motion-verbs`, and *biết* plus a verb for a skill in `modal-verbs`. *Size and band:* ten verbs, all in rank band 1–1,000 of the syllable list (*biết* 28, *nói* 29, *đưa* 151, *bảo* 154, *hiểu* 158, *lấy* 159, *mang* 327, *kể* 357, *đem* 689, *quen* 706) [V computed, FrequencyWords `vi_full.txt`, 9 Dec 2026]; hand-pinned at B1 for the contrast work.
- **Use:** *biết* for knowing a fact or how to do something, *quen* for being acquainted with a person or used to something, *hiểu* for understanding; *mang* for carrying or bringing along, *đem* for bringing or taking something somewhere, *đưa* for handing over or taking someone somewhere, *lấy* for taking or fetching; *nói* for saying or speaking, *kể* for telling a story or account, *bảo* for telling someone (to do something) [I]. Needed for B1 talk about people, errands and what others said (`cando.b1.vocabulary`, `cando.b1.speaking`).
- **Pitfalls:** en learners map English know, bring, take, say and tell one to one and pick by the English verb; es, pt-BR and fr learners may split *biết*/*quen* like saber/conocer, savoir/connaître, which helps only in part: *biết* is also used for knowing (of) a person, and *quen* is the acquaintance sense (verify), and the split says nothing about *hiểu*; *nói* used where *bảo* is needed for an instruction, and *kể* missed for stories [I].
- **Teach and prove:** Choose-the-verb items in short pictured situations (a fact, a person, a skill; an object handed, carried, fetched; a story, an instruction), then a typed fill-blank and a Say-it line per set; mastery = 8 of 10 choices right on two days and one productive use of each set in a Talk/Text scene target. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and three Say-it lines with accepted variants (preamble).
- **Sources:** TH [I]; usage [I]; ranks [V computed: FrequencyWords `vi_full.txt`, downloaded 2026-12-09, see `docs/curriculum/frequency/vi.md`]; added in the STANDARD migration (not seen by the reviewers: `docs/curriculum/reviews/vi.md`, Post-review changes)


## B2

### `nominalisers`
- **Form:** *sự*, *việc*, *cuộc*, *nỗi*, *niềm*, *tính* before a verb or adjective [I].
- **Use:** Action, event, sorrow-type and joy-type feelings, quality; the backbone of formal writing.
- **Pitfalls:** *sự* on everything (en "-tion" transfer); *nỗi* with positive feelings.
- **Teach and prove:** Sorting by meaning class; mastery = correct nominaliser in formal writing. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `passive-agent-do-boi`
- **Form:** *do*, *bởi* for the doer; neutral *được* in news and reports [I].
- **Use:** Written, neutral passives versus the affective *bị*/*được* of A2.
- **Pitfalls:** *bị* in neutral reports.
- **Teach and prove:** News transformation items; mastery = neutral passive in reports. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `formal-clause-linking`
- **Form:** *tuy nhiên*, *do đó*, *vì vậy*, *ngoài ra*, *bên cạnh đó*, *nhằm*, *nhờ* [I].
- **Use:** Written linking; *nhờ* for positive causes versus *do*/*vì* neutral.
- **Pitfalls:** Spoken connectors in formal essays.
- **Teach and prove:** Paragraph rewriting; mastery = formal linking in essays. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `large-numbers-and-figures`
- **Form:** *triệu*, *tỷ*, *nghìn tỷ*, *phần trăm*; comma for decimal, dot for thousands (verify) [I].
- **Use:** Reading news figures aloud and correctly.
- **Pitfalls:** en learners misread the separators.
- **Teach and prove:** Figure-reading in news; mastery = correct values from headlines. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** Usage (verify); Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `long-noun-phrases`
- **Form:** Head noun first, then stacked modifiers and clauses [I].
- **Use:** Reading news and reports from the head outwards.
- **Pitfalls:** zh-Hans learners read right-to-left modifier order.
- **Teach and prove:** Bracket-the-phrase reading tasks; mastery = correct head identified. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `cleft-and-emphasis`
- **Form:** *chính ... là*, *là ... mà*; sarcastic emphatic patterns recognised [I].
- **Use:** Focus and contrastive emphasis.
- **Pitfalls:** Overuse in neutral statements.
- **Teach and prove:** Focus transformations; mastery = correct focus in arguments. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `headline-grammar`
- **Form:** Dropped function words, stacked noun phrases; recognition only.
- **Use:** Reading headlines; never produced.
- **Pitfalls:** Reading headlines as fragments without a verb.
- **Teach and prove:** Match headline to story; mastery = gist from headlines. *Feed:* recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (preamble of this file).
- **Sources:** Usage [I]; recognition *(judgement)*; map row in `docs/curriculum/vi.md` [V-doc]

### `news-and-media-vocab`
- **Form:** Broadcast and press vocabulary, mostly Sino-Vietnamese; ranked from a written profile once one is cleared (`frequency/vi.md`, Sources). *Size and band:* about 80 items, drawn from rank band 3,001–5,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b2.vocabulary`, `cando.b2.listening`); the field as the map describes it: broadcast and press vocabulary, most of it Sino-Vietnamese.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Headline reading; mastery = news gist. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `society-politics-vocab`
- **Form:** State bodies, elections, law, social questions as worded in the press. *Size and band:* about 80 items, drawn from rank band 3,001–5,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b2.vocabulary`, `cando.b2.reading`); the field as the map describes it: state bodies, elections, law and social questions, as worded in the press.
- **Pitfalls:** *Register boundary:* sensitive topics follow brief §6; neutral wording only.
- **Teach and prove:** Explain an institution; mastery = correct terms in summaries. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `business-and-economy-vocab`
- **Form:** Companies, jobs market, prices, finance, trade. *Size and band:* about 80 items, drawn from rank band 3,001–5,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b2.vocabulary`); the field as the map describes it: companies, the job market, prices, finance and trade.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Report reading; mastery = summarise an economic news item. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `science-environment-vocab`
- **Form:** Climate, floods, typhoons, energy, the Mekong delta, health research. *Size and band:* about 80 items, drawn from rank band 3,001–5,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b2.vocabulary`, `cando.b2.reading`); the field as the map describes it: climate, floods, typhoons, energy, the Mekong delta and health research.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Explainer reading; mastery = explain an environmental issue. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese setting *(judgement)*; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `arts-culture-vocab`
- **Form:** Film, music, literature, reviews. *Size and band:* about 80 items, drawn from rank band 3,001–5,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b2.vocabulary`); the field as the map describes it: film, music, literature and reviews.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Review writing; mastery = short review. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `word-building`
- **Form:** Compounds from Sino-Vietnamese and native parts; Sino-Vietnamese modifier-first versus native head-first order inside compounds [I]. *Size and band:* about 40 patterns with their commonest compounds, drawn from rank band 3,001–5,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.b2.vocabulary`); the field as the map describes it: building and guessing compounds from Sino-Vietnamese and native parts.
- **Pitfalls:** zh-Hans: a large share of formal vocabulary is Sino-Vietnamese and recognisable to Chinese speakers once the sound correspondences are learnt; some compounds have shifted meaning, and the native word order inside some compounds differs. A strong head start at B1–C1. (map §5 contrast notes [I])
- **Teach and prove:** Compound analysis; mastery = guess unseen compounds. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `contrastive-emphasis`
- **Form:** Length, loudness, particles for contrast; tones unchanged.
- **Use:** Serves `cando.b2.phonology`: length, loudness and particles for contrast and correction, while the tones stay.
- **Pitfalls:** en, es, fr, pt-BR: marking contrast with pitch accent, which distorts the tone of the stressed syllable; underusing length and particles [I].
- **Teach and prove:** Correction dialogues. *Scoring:* feedback only. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on identifying the contrasted word in clips, on two days.
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `broadcast-pronunciation`
- **Form:** Careful Hanoi-based news speech, some speakers keeping *r*, *s*, *tr* distinct.
- **Use:** Serves `cando.b2.phonology`, `cando.b2.listening`: the careful Hanoi-based speech of national news readers, understood and optionally produced.
- **Pitfalls:** All: assuming news speech keeps *r*, *s*, *tr* distinct everywhere, or that it does not; difficulty with dense Sino-Vietnamese words at news speed [I].
- **Teach and prove:** News listening and shadowing. *Scoring:* optional in production; never required. *Mastery (receptive, reachable without speech scoring):* 8 of 10 comprehension items on news clips, on two days.
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `argument-connectors`
- **Form:** Frames and forms named in the map row (labels only): Adding, contrasting, conceding and concluding in an argument
- **Use:** Adding, contrasting, conceding, concluding.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `formal-clause-linking`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Argument outlines; mastery = connectors in a structured argument. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `concession-and-opposition`
- **Form:** Frames and forms named in the map row (labels only): Conceding a point and setting out the opposite
- **Use:** Conceding a point, setting out the opposite.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `concession-tuy-nhung`, `formal-clause-linking`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Debate turns; mastery = concession plus counterpoint. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `facilitating-a-discussion`
- **Form:** Frames and forms named in the map row (labels only): Inviting reactions, building on others' ideas and keeping a discussion moving
- **Use:** Inviting reactions and building on ideas.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `checking-understanding`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Group simulations; mastery = invite and build. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `hedging-and-nuance`
- **Form:** Frames and forms named in the map row (labels only): Softening claims with hedges and particles
- **Use:** Softening claims with hedges and particles.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `epistemic-hedges`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Rewrite-to-soften; mastery = appropriate hedging. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `online-collaboration`
- **Form:** Frames and forms named in the map row (labels only): Linking contributions to others' in group work online and handling misunderstandings
- **Use:** Linking online contributions, resolving misunderstandings.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `online-comments-and-replies`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Shared-doc simulation; mastery = constructive replies. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `polite-disagreement`
- **Form:** Frames and forms named in the map row (labels only): Disagreeing without loss of face, indirectly and with the right pronoun pair
- **Use:** Disagreeing without loss of face, indirectly, with the right pair.
- **Pitfalls:** *Register boundary:* direct contradiction of elders avoided.
- **Teach and prove:** Disagreement role-plays; mastery = indirect disagreement. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `reformulating`
- **Form:** Frames and forms named in the map row (labels only): Saying it another way, clarifying and correcting yourself
- **Use:** Saying it another way, clarifying.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `checking-understanding`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Paraphrase tasks; mastery = meaning kept. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `relaying-detailed-arguments`
- **Form:** Frames and forms named in the map row (labels only): Passing on detailed information and arguments from complex texts
- **Use:** Relaying detailed information and arguments.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `summarising-a-short-text`, `reported-speech`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Mediation tasks; mastery = arguments relayed accurately. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `structuring-an-argument`
- **Form:** Frames and forms named in the map row (labels only): Introducing, developing and concluding a line of argument
- **Use:** Introducing, developing, concluding.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `argument-connectors`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Essay plans; mastery = coherent structure. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `verb-noun-collocations`
- **Form:** Frames and forms named in the map row (labels only): Fixed verb and noun pairs of formal Vietnamese
- **Use:** Fixed verb-noun pairs of formal Vietnamese.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `nominalisers`), and no typical failure specific to collocations was recorded; the trap of building a collocation word for word from the native language is expected but not checked [I].
- **Teach and prove:** Collocation matching; mastery = correct pairs in formal writing. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `professional-writing-register`
- **Form:** Frames and forms named in the map row (labels only): Reports, minutes and work emails in formal Vietnamese
- **Use:** Reports, minutes, work emails.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `formal-register`, `nominalisers`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Write a report; mastery = formal register throughout. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `colloquial-and-youth-speech`
- **Form:** Frames and forms named in the map row (labels only): Youth and street words, mixed English and online slang, and when they fit
- **Use:** Youth and street words, online slang, mixed English.
- **Pitfalls:** *Register boundary:* recognised first; produced only in chat tasks.
- **Teach and prove:** Slang recognition; mastery = meaning and fit judged correctly. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `southern-speech-in-media`
- **Form:** Frames and forms named in the map row (labels only): Saigon speech in films, vlogs and comedy: vocabulary, particles and pronouns (tui for tôi), followed at normal speed
- **Use:** Saigon speech in films, vlogs, comedy at normal speed.
- **Pitfalls:** *Register boundary:* Southern forms accepted, never required.
- **Teach and prove:** Southern clips; mastery = comprehension at normal speed. *Mastery evidence:* in a 120–150-word text or a six-turn exchange, the named frames or connectors used correctly at least three times; rubric (task, accuracy, coherence, register) at least 3 of 4 on each; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `counterfactuals-gia-ma-le-ra`
- **Form:** *giá mà*, *giá như*; *nếu ... thì đã*; *lẽ ra*, *đáng lẽ*; *suýt* [I].
- **Use:** If only, what would have happened, should have, nearly; unreal meaning from these words and *đã*, not from verb forms.
- **Pitfalls:** es, fr, pt-BR learners look for a special verb form; *lẽ ra* used for present advice.
- **Teach and prove:** Regret and near-miss stories; mastery = correct counterfactual frames in speaking tasks. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]


## C1

### `literary-particles-recognition`
- **Form:** *chăng*, *ư*, *há* and other literary particles; recognition only [I].
- **Use:** Rhetorical questions and literary tone in literature, songs, speeches.
- **Pitfalls:** Reading them as errors or dialect.
- **Teach and prove:** Reading with glosses; mastery = rhetorical force recognised. *Feed:* recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (preamble of this file).
- **Sources:** NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `legal-and-administrative-formulas`
- **Form:** Fixed formulas of notices, contracts, regulations [I].
- **Use:** Reading official texts; limited production in formal letters.
- **Pitfalls:** Mixing spoken and formal forms.
- **Teach and prove:** Notice reading; mastery = obligations, deadlines and parties identified in 8 of 10 items across two notices, and one formula used correctly in a formal letter, on two days. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `ellipsis-in-speech`
- **Form:** Dropped subjects, objects and pronouns [I].
- **Use:** Fast conversation; recovered from context and the pronoun pair in force.
- **Pitfalls:** Learners over-supply pronouns and sound stiff.
- **Teach and prove:** Listening with gap reconstruction; mastery = dropped referents recovered in 8 of 10 clip items, and a four-turn reply with natural pronoun omission judged acceptable by the rubric, on two days. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `academic-lexicon`
- **Form:** Sino-Vietnamese academic and specialist vocabulary. *Size and band:* about 100 items, drawn from rank band 5,001–8,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.c1.vocabulary`, `cando.c1.reading`); the field as the map describes it: the Sino-Vietnamese vocabulary of university and specialist texts.
- **Pitfalls:** zh-Hans: a large share of formal vocabulary is Sino-Vietnamese and recognisable to Chinese speakers once the sound correspondences are learnt; some compounds have shifted meaning, and the native word order inside some compounds differs. A strong head start at B1–C1. (map §5 contrast notes [I])
- **Teach and prove:** Abstract reading; mastery = key terms recalled. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `proverbs-and-references`
- **Form:** Proverbs, folk verse, classic lines quoted in speech; PD sources only (`asian.md` §8 [V-doc]). *Size and band:* about 100 items, drawn from rank band 5,001–8,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.c1.vocabulary`, `cando.c1.mediation`); the field as the map describes it: proverbs, folk verse and lines of classic poetry quoted in speech and writing.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted [I].
- **Teach and prove:** Meaning-in-context; mastery = explain three proverbs. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `synonym-precision`
- **Form:** Sino-Vietnamese versus native near-synonyms by register and tone. *Size and band:* about 100 items, drawn from rank band 5,001–8,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.c1.vocabulary`, `cando.c1.writing`); the field as the map describes it: choosing between Sino-Vietnamese and native near-synonyms by register and tone.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted [I].
- **Teach and prove:** Choose-the-word by register; mastery = correct register choice. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `four-syllable-idioms`
- **Form:** Four-syllable fixed expressions and doubled patterns. *Size and band:* about 100 items, drawn from rank band 5,001–8,000 (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.c1.vocabulary`); the field as the map describes it: four-syllable fixed expressions and four-syllable doubled patterns of speech and writing.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted [I].
- **Teach and prove:** Meaning-in-context; mastery = use three appropriately. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `expressive-intonation`
- **Form:** Surprise, irony, impatience, warmth over the tones.
- **Use:** Serves `cando.c1.phonology`: intonation for surprise, irony, impatience and warmth over the tones.
- **Pitfalls:** en, es, fr, pt-BR: transferring their own expressive contours (rise for surprise, fall for finality) over Vietnamese tones; missing irony signalled by particles and length [I].
- **Teach and prove:** Attitude recognition in clips. *Scoring:* feedback only. *Mastery (receptive, reachable without speech scoring):* 8 of 10 attitude-identification items, on two days.
- **Sources:** KB [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `central-and-regional-accents`
- **Form:** Huế and North Central speech, rural Northern features; recognition only.
- **Use:** Serves `cando.c1.listening`, `cando.c1.phonology`: recognising Huế and North Central speech and rural Northern features; recognition only.
- **Pitfalls:** All: not recognising Huế and North Central tones and vowels as Vietnamese; over-generalising Southern features to Central speech [I].
- **Teach and prove:** Subtitled clips; mastery = gist at moderate speed. *Mastery (receptive, reachable without speech scoring):* 8 of 10 gist items on subtitled Central clips, on two days.
- **Sources:** Usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `debate-and-persuasion`
- **Form:** Frames and forms named in the map row (labels only): Persuading, rebutting and holding the floor
- **Use:** Persuading, rebutting, holding the floor.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `structuring-an-argument`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Debate simulations; mastery = rebuttal with evidence. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `explaining-cultural-references`
- **Form:** Frames and forms named in the map row (labels only): Explaining festivals, customs and references to people outside the culture
- **Use:** Explaining festivals, customs, references to outsiders.
- **Pitfalls:** fr: the colonial period is history with weight; content touching it is reviewed (brief §6). (map §5 contrast notes [I])
- **Teach and prove:** Explain-to-a-foreigner tasks; mastery = clear, accurate explanation. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `idiomatic-fluency`
- **Form:** Frames and forms named in the map row (labels only): Using idioms and colloquial phrases naturally
- **Use:** Natural idiom use.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `idioms`, `colloquial-and-youth-speech`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Dialogue tasks; mastery = idioms used fittingly. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `irony-and-understatement`
- **Form:** Frames and forms named in the map row (labels only): Recognising and using irony, understatement and teasing
- **Use:** Irony, understatement, teasing.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `cleft-and-emphasis`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Clip interpretation; mastery = irony identified. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `steering-a-discussion`
- **Form:** Frames and forms named in the map row (labels only): Guiding a group with open questions, summarising and weighing viewpoints
- **Use:** Open questions, summarising, weighing views.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `facilitating-a-discussion`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Moderation simulations; mastery = balanced summary. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `storytelling-and-anecdote`
- **Form:** Frames and forms named in the map row (labels only): Telling a story with pace, suspense and a point
- **Use:** Stories with pace and a point.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `sequencing-a-story`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Anecdote tasks; mastery = engaging structure. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `synthesis-of-sources`
- **Form:** Frames and forms named in the map row (labels only): Combining several sources into one account
- **Use:** Combining sources into one account.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `relaying-detailed-arguments`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Multi-source summaries; mastery = accurate synthesis. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `wordplay-and-humour`
- **Form:** Frames and forms named in the map row (labels only): Puns on tones and near-homophones, and syllable-swapping wordplay recognised
- **Use:** Puns on tones and near-homophones; syllable-swap wordplay recognised [I; NDH].
- **Pitfalls:** *Register boundary:* some syllable-swap wordplay is vulgar; recognition only.
- **Teach and prove:** Explain-the-joke; mastery = tone puns explained. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** NDH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `written-cohesion`
- **Form:** Frames and forms named in the map row (labels only): Cohesion devices for long, well-structured texts
- **Use:** Cohesion in long texts.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `argument-connectors`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Essay revision; mastery = cohesive essay. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `register-switching`
- **Form:** Frames and forms named in the map row (labels only): Moving between formal, neutral and colloquial Vietnamese as the situation changes
- **Use:** Moving between formal, neutral, colloquial.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `formal-register`, `colloquial-and-youth-speech`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Same message in three registers; mastery = appropriate shifts. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `online-tone-and-register`
- **Form:** Frames and forms named in the map row (labels only): Adapting tone and register in online exchanges on complex issues
- **Use:** Tone in online exchanges on complex issues.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `online-collaboration`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Thread replies; mastery = tone fits audience. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `strong-language-awareness`
- **Form:** Frames and forms named in the map row (labels only): Recognising swearing and insults and their force; never produced in graded work
- **Use:** Swearing and insults, their force; never produced in graded work.
- **Pitfalls:** *Register boundary:* includes *tao*/*mày* in anger; recognition only.
- **Teach and prove:** Force-rating items; mastery = force judged correctly. *Mastery evidence:* comprehension items at 8 of 10 on two days; no production scored. *Feed:* recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `literary-and-journalistic-register`
- **Form:** Frames and forms named in the map row (labels only): The style of literature, essays and the press
- **Use:** Style of literature, essays, press.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `news-and-media-vocab`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Style identification; mastery = register named and explained. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `pronoun-shifts`
- **Form:** Frames and forms named in the map row (labels only): Switching pronoun pairs mid-conversation to signal anger, distance, teasing or new closeness, and reading what such a switch means
- **Use:** Switching pairs mid-conversation for anger, distance, teasing, closeness.
- **Pitfalls:** *Register boundary:* read before used; production only in safe role-play.
- **Teach and prove:** Clip interpretation; mastery = meaning of a switch explained. *Mastery evidence:* in a 200–250-word text or an eight-turn exchange; rubric (task, accuracy, coherence, register) at least 3 of 4 on each, with the judge naming the devices it credited; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** NDH [I]; usage [I]; map row in `docs/curriculum/vi.md` [V-doc]


## C2

### `classical-vietnamese-reading`
- **Form:** Classical verse and heavily Sino-Vietnamese prose, with support; recognition only. Hán and Nôm characters named as background, not taught (§1 G30).
- **Use:** Cultural literacy (the national poem, folk verse); PD texts only.
- **Pitfalls:** Reading literally without allusion.
- **Teach and prove:** Guided reading; mastery = explain a passage's meaning. *Feed:* recognition only: MCQ or meaning-tap items on clips and texts, on two days; no production item (preamble of this file).
- **Sources:** NDH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `stylistic-choice`
- **Form:** Word order, topic and word-layer choices for style [I].
- **Use:** Deliberate stylistic effect.
- **Pitfalls:** Sino-Vietnamese overuse in casual text.
- **Teach and prove:** Style rewriting; mastery = a 120–150-word paragraph rewritten twice with a named change (topic fronting, a focus frame, or a Sino-Vietnamese/native word swap), the change made correctly in both and rubric (accuracy, register fit, effect) at least 3 of 4 each, on two days. *Feed:* micro-lesson MCQ, a concept-tagged quick check on a later day, and one productive use: three Say-it lines with accepted variants or a Talk/Text scene target checked for the form (preamble of this file).
- **Sources:** TH [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `connotation-and-nuance`
- **Form:** Connotation across near-synonyms and word layers. *Size and band:* about 120 items, drawn from rank band 8,001–12,000+ (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.c2.vocabulary`); the field as the map describes it: awareness of connotation across near-synonyms and word layers.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted [I].
- **Teach and prove:** Nuance ranking; mastery = correct connotation judgements. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `rare-and-literary-lexicon`
- **Form:** Literary, archaic, specialist words; ranks beyond 8,000 (`frequency/vi.md`, Targets and bands). *Size and band:* about 120 items, drawn from rank band 8,001–12,000+ (`frequency/vi.md`, Targets and bands) plus hand pins *(planning number)*.
- **Use:** Recognised and recalled in the situations of its can-dos (`cando.c2.vocabulary`, `cando.c2.reading`); the field as the map describes it: literary, archaic and specialist words.
- **Pitfalls:** No field-specific trap was recorded by the author or the reviewers. The general ones apply: a wrong or missing tone mark makes another word (brief §2.3); a two-syllable word is one word, not two; Northern and Southern variants are both accepted; nouns are learnt with their classifier [I].
- **Teach and prove:** Reading with glosses; mastery = recognition. *Each entry carries:* NFC spelling with all marks, tone names per syllable, classifier for nouns, Northern/Southern variant tag, audio (Hanoi; Southern where the word differs); register tag (Sino-Vietnamese or native).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `prosody-for-precision`
- **Form:** Prosody for fine meaning.
- **Use:** Serves `cando.c2.phonology`: using prosody to make finer points of meaning clear.
- **Pitfalls:** All: pausing and phrasing that splits two-syllable words, which changes meaning; ambiguity left unresolved by prosody [I].
- **Teach and prove:** Shadowing advanced clips. *Scoring:* feedback only. *Mastery (receptive, reachable without speech scoring):* 8 of 10 on choosing the reading that matches a stated meaning, on two days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `regional-accents`
- **Form:** Any regional and diaspora speech at natural speed.
- **Use:** Serves `cando.c2.listening`, `cando.c2.phonology`: following any regional Vietnamese and diaspora speech at natural speed.
- **Pitfalls:** All: comprehension drops on rural Northern features (for example the *n*/*l* merger) and on diaspora speech with English or French mixing [I]; the *n*/*l* merger in many areas of Northern Vietnam is described [V, secondary: Wikipedia "Vietnamese phonology", read 2026-12-09].
- **Teach and prove:** Unsubtitled clips; mastery = full comprehension. *Mastery (receptive, reachable without speech scoring):* 8 of 10 comprehension items on unsubtitled regional clips, on two days.
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `allusion-and-wordplay`
- **Form:** Frames and forms named in the map row (labels only): Understanding allusions to classic poetry, songs, films and memes
- **Use:** Allusions to poetry, songs, films, memes.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `wordplay-and-humour`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Allusion identification; mastery = explained allusions. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `building-consensus`
- **Form:** Frames and forms named in the map row (labels only): Guiding discussion of complex topics towards agreement
- **Use:** Guiding complex discussion to agreement.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `steering-a-discussion`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Negotiation simulations; mastery = agreement reached. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `explaining-how-a-text-works`
- **Form:** Frames and forms named in the map row (labels only): Explaining slant, register, understatement and irony in a text
- **Use:** Slant, register, irony in a text.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `synthesis-of-sources`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Text analysis; mastery = clear analysis. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `fine-modification`
- **Form:** Frames and forms named in the map row (labels only): Precise qualification of meaning
- **Use:** Precise qualification of meaning.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `hedging-and-nuance`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Precision rewriting; mastery = exact meaning. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `genre-conventions`
- **Form:** Frames and forms named in the map row (labels only): Conventions of genres from speeches to reviews
- **Use:** Speeches, reviews, reports, letters.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `written-cohesion`), and at this level the typical failure is a spoken word or frame used in a text that needs the written one, or the reverse [I] (the same trap the author recorded for `formal-clause-linking`).
- **Teach and prove:** Genre writing; mastery = conventions met. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `managing-online-friction`
- **Form:** Frames and forms named in the map row (labels only): Handling misunderstandings and heated reactions online with tact
- **Use:** Heated reactions online handled with tact.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `online-tone-and-register`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** De-escalation tasks; mastery = calm, effective replies. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `self-repair-and-restructuring`
- **Form:** Frames and forms named in the map row (labels only): Restructuring around a difficulty so smoothly others hardly notice
- **Use:** Smooth restructuring around a difficulty.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `reformulating`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Spontaneous speaking tasks; mastery = unnoticed repair. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target that needs the frame, judged for frame and register, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `social-meaning-of-variation`
- **Form:** Frames and forms named in the map row (labels only): What Northern, Southern and Central speech, mixing and standard speech signal about speakers and situations
- **Use:** What Northern, Southern, Central, mixed and standard speech signal.
- **Pitfalls:** *Register boundary:* no variety presented as incorrect.
- **Teach and prove:** Discussion tasks; mastery = nuanced explanation. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `institutional-and-diplomatic-register`
- **Form:** Frames and forms named in the map row (labels only): The language of institutions, ceremonies and diplomacy
- **Use:** Institutions, ceremonies, diplomacy.
- **Pitfalls:** No pitfall of its own was recorded by the author or the reviewers; the traps are those of the concepts it combines (prerequisites: `legal-and-administrative-formulas`, `professional-writing-register`), and at this level the typical failure is a frame used with the wrong pronoun pair or register for the listener [I].
- **Teach and prove:** Speech and letter writing; mastery = appropriate register. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file).
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

### `cross-cultural-mediation`
- **Form:** Frames and forms named in the map row (labels only): Mediating between North and South, between Vietnam and its diaspora, and between Vietnamese and the learner's own culture
- **Use:** North and South, homeland and diaspora, Vietnamese and the learner's culture.
- **Pitfalls:** *Register boundary:* history with weight (war, migration, colonial period) is reviewed under brief §6. fr: the colonial period is history with weight; content touching it is reviewed (brief §6). (map §5 [I])
- **Teach and prove:** Mediation tasks; mastery = balanced mediation. *Mastery evidence:* in a 250–350-word text or a ten-turn exchange; rubric (task, accuracy, coherence, register) at least 4 of 4 on two dimensions and 3 on the others; on two days. *Feed:* a Talk/Text scene target with the addressee's age, relation or setting given, judged for the pronoun pair or register marker, plus a later-day quick check (preamble of this file). ---
- **Sources:** CEFR can-do layer [V-doc: `can-do.md` §1]; Vietnamese forms and rules [I]; map row in `docs/curriculum/vi.md` [V-doc]

---

## Open questions and owner decisions

Kept from the interim file. Its section numbers are the interim ones: §2 is the entries above ("§2 preamble" is the preamble of this file), §3 is now `docs/curriculum/phonology/vi.md`, and §4 with its subsections 4.1–4.6 is now `docs/curriculum/frequency/vi.md` (Sources, Build, Targets and bands, Licence obligations). The owner items among them are also rows of the disagreement log in `docs/curriculum/reviews/vi.md` and items of the map's "Judgement calls to verify".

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

## Sources

The sources read for the frequency plan and its licence are now listed in `docs/curriculum/frequency/vi.md`; the list below is the interim one, kept.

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
