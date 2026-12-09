# Czech (cs): reviews, resolution and verdict

**Status:** resolver's file, session 8 (languages B), 9 December 2026. Written to the standard
in `docs/curriculum/notes/README.md` §4. Files reviewed and resolved:
`docs/curriculum/cs.md` (the map) and `docs/curriculum/notes/cs.md` (the teaching notes).

**Who reviewed.** Both reviewers were AI, and so is the resolver. Each reviewer worked without
seeing the other's findings. **No native speaker of Czech and no Czech linguist checked any of
this work, and none is promised.** Where the AI reviewers could not settle a point, it is logged
below as open, not hidden.

**What the resolver checked independently today** (so decisions do not rest on the reviewers'
word alone):
- `MasteryRule.swift` and `FeedProving.swift` headers [V-doc]: mastery needs the earn line
  (about 85%), two different days, recognition and recall, and for grammar one productive use (a
  typed answer or correct use in a Talk or Text scene); a recognition-only concept
  (`productive == false`) is mastered on recognition alone; **Say it is practice and proves
  nothing**. This bears on B1, B3 and B9.
- `ConceptTaxonomy.swift` [V-doc]: the per-concept `productive` flag is set from
  `recognitionOnlyIds` (B3 is accurate).
- `docs/languages/cs.md` §2 ("Principle: real speech first"; pool captions primary until
  ORTOFON is cleared; OpenSubtitles "check only") and `vocabulary-frequency-plan.md` §1.3(6)
  ("Do not use … raw FrequencyWords (forms only, uncleaned)") [V-doc]: B6 is accurate.
- `syn2015_lemma_utf8.zip` re-downloaded today from
  https://wiki.korpus.cz/lib/exe/fetch.php/seznamy:syn2015_lemma_utf8.zip (1,273,063 bytes)
  [V computed]: *jo* is on line 654 with rank-column value 649, *prostě* line 363 (362),
  *vlastně* 291 (291), *díky* 272 (272); *čau* (18,444), *nashle* (36,158), *vole* (24,909),
  *kámoš* (6,842) and *hele* (4,078) have a blank rank column. B12 is accurate.
- `docs/curriculum/README.md` [V-doc]: the index still lists cs at 214 and its cs
  recognition-only list has two ids.
- Czech-language claims in A1–A20 were checked against the resolver's own knowledge [I]. No
  reference grammar, RP-TP, MŠMT description or ÚJČ handbook page was opened by anyone in this
  pass.
- After the edits: `python3 docs/curriculum/validate.py docs/curriculum/cs.md` reports OK
  (224 concepts; 60/45/46/32/24/17; 201 for level-up). A script confirmed 224 notes blocks whose
  ids, levels, categories and order match the implementation list exactly, with no duplicates.

---

## Reviewer A: linguistic accuracy

Reference inventory used: MŠMT reference level descriptions (A1–B2), RP-TP and Naughton/PMČ,
all from memory [I]; none opened. `validate.py` run: OK.

| # | Severity | Where | Finding |
|---|---|---|---|
| A1 | blocker | notes `accusative-singular`; map row | Soft feminine *-e* nouns are given as unchanged in the accusative; they take *-i* (*ulice* → *ulici*). Only consonant-final feminines (*-ost*, *-eň* types) stay unchanged. The map row gives only "-a to -u for feminines". Ending tiles would teach a false A1 ending. |
| A2 | major | map and notes `two-way-prepositions` | *v* listed as two-way with the accusative for "where to"; spatial motion into a place is *do* + genitive, *v* + accusative only in time and abstract uses. The map now contradicts `motion-to-places`. |
| A3 | major | notes `reported-speech-pry` | *prý* called second-position and "*prý* at the start" listed as an error; *prý* is a sentence particle, not a clitic, and clause-initial *prý* is standard. |
| A4 | major | map and notes `indefinite-and-negative-pronouns` | The *-si* series (*kdosi*) called spoken; it is bookish. *nějakej* is not a *-si* form but the Common Czech *-ej* of *nějaký*. |
| A5 | major | notes `conditional-polite`, `conditional-full`, `past-conditional-and-concession` | *byl bych* treated as an error; it is the present conditional of *být*. The past conditional is *byl bych* + a second *-l* form. Correct Czech would be marked wrong. |
| A6 | major | map and notes `consonant-and-vowel-alternations` | The fleeting *e* (*pes*/*psa*, *den*/*dne*, *dárek*/*dárku*; inserted *e* in *sester*, *oken*) is missing everywhere, though every *-ek*/*-ec* noun and the A2 diminutives depend on it. |
| A7 | major | map and notes `nominative-plural` | Masculine animate *-ové* and *-é* (*synové*, *učitelé*, *občané*) left out; learners will overgeneralise *-i*. |
| A8 | major | map `aby-clauses`, `relative-ktery-and-co`, `aspect-in-narrative-and-commands` | Full Czech sentences or clauses (*chci, abys přišel*; *ten kluk, co tam byl*; *nedělej to*) in descriptions that ship, against `can-do.md` §3; notes §0 claims there are none. |
| A9 | minor | notes `instrumental-case-full` | Nominative after *být* for jobs listed as an error; it is the neutral form; the instrumental is formal or marks a role, and is required with *stát se*. |
| A10 | minor | notes `comparative-superlative` | "*než* takes the nominative" is wrong (same case as the compared element); "fr, es: *jako* for than" is an implausible transfer. |
| A11 | minor | map `body-vocab`; notes `noun-gender-and-animacy` | *nohy* is a regular plural (only the dual oblique forms are irregular); masculine animates in *-a* and *-e* are not mentioned. |
| A12 | minor | notes `introducing-yourself` | Age frame "*je mi* + number + *let*" ignores *rok* (1) and *roky* (2–4). |
| A13 | minor | map `modal-verbs`, `numbers-time`, `adverbs-from-adjectives` | Standard forms presented as spoken: *můžu* is codified standard (*mohu* more formal); *ve tři* is standard; *víc* and *dřív* are standard, *líp* colloquial. |
| A14 | minor | map `first-syllable-stress`, notes §2 and §3 | Three different wordings of preposition stress; give one. |
| A15 | minor | map and notes `present-conjugation-types` | The *-ne-* (*-nout*, *začít*) and *-je-* (*pít*) types are missing. |
| A16 | minor | map and notes `past-tense-l-participle`, `clitic-cluster-order`, `motion-verbs-determinate`, `if-clauses-kdyby-jestli` | Missing: 2sg *-s* contractions (*byls*, *ses*, *sis*); the *po-* future of all one-way motion verbs; spoken *kdybysme*. |
| A17 | minor | map placements | Check against RP-TP: dates needed at A1–A2 but `numerals-ordinal-and-dates` is B1; `reflexive-svuj` usually A2; `two-way-prepositions` taught as chunks at A1. |
| A18 | minor | notes `transgressives-recognition`; map `passive-participles`, `days-months-seasons`, `letter-sound-correspondence` | Incomplete transgressive endings; *hotovo* is a short adjective, not a participle; garbled "with v and v or ve for days"; "ch, i and y said alike" reads as one sound. |
| A19 | minor | map variety section, `spoken-vs-written-czech`, `common-czech-*` | *hovorová čeština* is contested as a variety (codified label; spoken continuum *běžně mluvená čeština*); Common Czech 3pl *-aj*/*-ej* and stem *ej* (*bejt*) missing. |
| A20 | minor | map `titles-and-address`, `vocative`, `two-way-prepositions` | No home for *-ová* surnames and name declension; posture verbs of state and change (*sedět*/*sednout si*) missing. |

**Reviewer A overall:** linguistically sound map with the Czech-specific concepts all present;
1 blocker, 7 majors, 12 minors. FAIL until A1–A8 are fixed; PASS WITH OPEN ITEMS expected after,
the open items being placement checks against RP-TP and MŠMT.

---

## Reviewer B: learning design and evidence

Independent checks: `validate.py` OK at 224; 224 `####` blocks, one per id, ids, levels and
categories in map order; all 103 shared ids present; every can-do served; every id in the §1
table exists. Licence re-checked at the source with curl: the CNC comparative-lists page (CC BY
4.0, Michal Křen), the lemma zip (1,273,063 bytes; 126,973 lemmas; 98,386,634 tokens; coverage
figures reproduce), FrequencyWords README and `cs_full` (1,729,647 lines, 243,412,188 tokens),
the LINDAT CNC data agreement (research only; no commercial use of statistics), UD Czech-CAC (CC
BY-SA 4.0) and Simplemma. The licence and share-alike reasoning is correct.

| # | Severity | Where | Finding |
|---|---|---|---|
| B1 | major | notes §2 | No mastery note covers the feed path; the two-day recognition/recall rule and the productive-use rule are never stated; some grammar has no productive route (`clitic-second-position` tiles only; `diminutives`, `prefixed-verbs-meaning`, `word-formation` by recognition only). |
| B2 | major | notes, 38 blocks | Bare scores with no item type ("8 of 10", "80% correct in 20 items", "rubric", "recall in context"). |
| B3 | major | notes; map grading notes | Recognition-only status inconsistent: five ids in the map, more in practice (`diminutives`, `prefixed-verbs-meaning`, `word-formation`, `colloquial-syntax`, `common-czech-endings` "production optional"), contradicting map rule 2 and the `literary-and-archaic-forms` row ("Productive transgressives"); cannot be loaded into the `productive` flag. |
| B4 | major | notes A1 blocks; map answer formats | A1 mastery asks for free writing (`no-articles`, `simple-online-posts`, `typing-czech-diacritics`) while the map allows free typing only from A2. |
| B5 | major | `i-y-spelling` (B1) | *i*/*y* graded from A1 (brief §2.3) and needed for past *-li*/*-ly* at A1, but taught at B1. |
| B6 | major | notes §4 | SYN2015 (written) made primary, and raw FrequencyWords used, departing from the brief ("real speech first", pool captions primary, OpenSubtitles check only) and `vocabulary-frequency-plan.md` §1.3(6) without saying so; A1–A2 bands rest on written Czech. |
| B7 | major | notes vocabulary blocks | 16 blocks without a size target; themed sizes do not add up to the level targets; the remainder's route is not stated. |
| B8 | minor | map prerequisites; notes | `tykani-vs-vykani` (A1) tested on mixed agreement that needs the past tense and adjective agreement; `nominative-plural` and `vocative` need alternations taught at A2; `relative-ktery-and-co` lacks `adjective-declension-singular`. |
| B9 | minor | `typing-czech-diacritics` | As pronunciation it would be proven by Say it on the feed (cannot test typing) and is excluded from level-up although it serves writing can-dos. |
| B10 | minor | notes §1 S3, §3 | S3 marked N/A although three reading aids exist; two contradicting fade points. |
| B11 | minor | notes header and blocks | Header claims chunks are referred to by id; clause-like frames appear, *nevadilo by vám* at the limit of `can-do.md` §3. |
| B12 | minor | notes §4 | "Ranks" are TSV line positions, not the rank column; the promised CNC credit line is not written. |
| B13 | minor | map legend; notes | Map legend dated 8 December only; STANDARD.md wants a Sources field per concept. |
| B14 | minor | notes §1 G27 | Lowest particle concept is B1, but *no*, *tak*, *hele*, *teda* are in every A1–A2 clip with no concept to tag. |

**Reviewer B overall:** no blockers, 7 majors, 7 minors; PASS WITH OPEN ITEMS once B1–B7 are
resolved or logged.

---

## Resolution table

| Finding | Decision | What changed | Why |
|---|---|---|---|
| A1 | accepted | Map row and implementation line `accusative-singular`: feminine *-a* → *-u*, soft *-e* → *-i*, consonant-final feminines unchanged, animate *-a* (soft *-e*). Notes Form line rewritten; new typical error. | Correct [I]; A1 ending tiles would have taught a false form. |
| A2 | accepted | Map and notes `two-way-prepositions`: *na*, *před*, *za*, *nad*, *pod*, *mezi* two-way; *v* location-only, direction into is *do* + genitive (`motion-to-places`); new typical error. §1 G15 note updated. | Correct [I]; removes the contradiction with `motion-to-places`. |
| A3 | accepted | Notes `reported-speech-pry`: *prý* free in position, not a clitic; errors replaced (first-person source; redundant with a reporting verb). | Correct [I]; learners would have been marked wrong for normal Czech. |
| A4 | accepted | Map and notes `indefinite-and-negative-pronouns`: bookish *-si* series recognised in writing; spoken *nějakej* for *nějaký*; *-koli(v)* and *leda-* named. | Correct [I]. |
| A5 | accepted | Notes `conditional-polite` (new errors: gender of the *-l* form, *bych* after the verb); `conditional-full` (*byl bych* is the present conditional of *být*; past conditional *byl/byla bych* + *-l* of the main verb); `past-conditional-and-concession` Form and error lines. | Correct [I]. |
| A6 | accepted | Map and notes `consonant-and-vowel-alternations`: fleeting *e* added (lost in oblique cases, inserted in the genitive plural); genitive singular on every masculine card as the hook; reverse-lookup items; link to `diminutives`. §1 G2 note. | Correct [I]; no new id needed. |
| A7 | accepted | Map and notes `nominative-plural`: *-ové* and *-é* added, with an overgeneralisation error. | Correct [I]. |
| A8 | accepted | Labels replace the clauses in `aby-clauses`, `relative-ktery-and-co`, `aspect-in-narrative-and-commands` (table and implementation list). The resolver widened the sweep: `reflexive-passive-and-byt` (*tady se nekouří* → "*nekouří se* on signs"), `checking-understanding` (*jestli tomu dobře rozumím* → "*jestli* with *rozumět*"), `polite-requests` (see B11). Lexicalised formulae (*je mi zima*, *prší*, *bolí mě*) kept as labels. | `can-do.md` §3. |
| A9 | accepted | Notes `instrumental-case-full`: nominative neutral, instrumental formal or role, *stát se* + instrumental as the error target and a typed item. | Correct [I]. |
| A10 | accepted | Notes `comparative-superlative`: *než* + the case of the compared element; fr/es error replaced by "all: *jako* for *než*" and an object-comparison error. | Correct [I]. |
| A11 | accepted | Map and notes `body-vocab` (*nohy* regular; dual oblique *nohou*, *nohama*); map and notes `noun-gender-and-animacy` (masculine animates in *-a* and *-e*, natural gender wins). | Correct [I]. |
| A12 | accepted | Notes `introducing-yourself`: *rok* / *roky* / *let* by the numeral rule, using A1 concepts already in place. | Correct [I]; the A1 prerequisites already teach both patterns. |
| A13 | accepted | Map and notes `modal-verbs` (*můžu* and *mohu* both standard, *mohu* formal); `numbers-time` (*ve* + hour standard); `adverbs-from-adjectives` (*líp* colloquial; *víc*/*více*, *dřív*/*dříve* both standard); map rule 2 notes *můžu* as standard. | Correct [I]; the ÚJČ check is still open (open item 4). |
| A14 | accepted | One wording in the map row, the map's inventory notes, notes §2 and §3: a one-syllable preposition normally carries the stress; the noun may keep it with long or emphasised words; both accepted. | Consistency; Palková [I]. |
| A15 | accepted | Map and notes `present-conjugation-types`: *-ne-* and *-je-* types; mastery across six types. | Correct [I]. |
| A16 | accepted | `past-tense-l-participle` (2sg *-s* contractions recognised at A1, accepted in production); `clitic-cluster-order` Form; `motion-verbs-determinate` (*po-* future); `if-clauses-kdyby-jestli` (spoken *kdybysme*). | Correct [I]. |
| A17 | partly | **`numerals-ordinal-and-dates` re-levelled B1 → A2** (dated note in the map header and A2 placement paragraph; notes block moved to A2 in map order); A1 date chunk added to `days-months-seasons`. Counts: A2 45, B1 46; level-up 42/43. `reflexive-svuj` and `two-way-prepositions` kept at B1, with a placement note. | Dates are survival content; the other two are already met as chunks, and moving them without RP-TP in hand would be a second guess (disagreement log 1, 2). |
| A18 | accepted | Notes `transgressives-recognition`: full endings by label (present *-a*/*-e*, *-ouc*/*-íc*, *-ouce*/*-íce*; past *-v*/*-0*, *-vši*/*-ši*, *-vše*/*-še*). Map `passive-participles`: *hotovo* as a short adjective. Map `days-months-seasons` and `letter-sound-correspondence` reworded. | Correct [I]. |
| A19 | accepted | Map variety section and `spoken-vs-written-czech` (map and notes): *hovorová čeština* is a codified label, *běžně mluvená čeština* as a continuum; model kept as a teaching simplification. `common-czech-endings` (3pl *-aj*/*-ej*) and `common-czech-sound-changes` (stem *ej*) in map and notes. | Accurate [I]; the normaliser rule list in `docs/languages/cs.md` is outside this session's files (open item 9). |
| A20 | accepted | `titles-and-address` (map and notes): *-ová* (and *-á*) surnames, names declined in every case, with a form item. Posture pairs in `two-way-prepositions` (map and notes). No new id. | Reviewer offered this route. |
| B1 | partly | Notes §2 opens with an **evidence convention** mapping every block onto `MasteryRule` (two days; recognition and recall; a productive use for grammar by a typed answer or a Talk/Text scene; recognition-only on recognition alone) and the feed's proving cards; shorthand defaults defined; percentages are content-QA targets, not the engine threshold. `clitic-second-position`, `diminutives`, `prefixed-verbs-meaning`, `word-formation` now have productive routes. **Say-it lines are not used as a route**, contrary to B's example. | `MasteryRule.swift`: Say it proves nothing. Per-block frames for every grammar block are left to content authoring (open item 6). |
| B2 | accepted | The named bare lines rewritten with item type, threshold, day split and productive share: `aby-clauses`, `indefinite-and-negative-pronouns`, `reflexive-svuj`, `two-way-prepositions`, `time-clauses-nez-dokud`, `reflexive-sebe-and-reciprocals`, `impersonal-modal-predicates`, `correlative-structures`, `numeral-declension`, `dative-case`, `locative-case-full`, `instrumental-case-full`, `verb-government`, `stylistic-word-order`, `orthography-and-norm-points`, `complex-sentence-architecture`, `literary-and-archaic-forms`, and the "recall in context" vocabulary blocks (`work-and-study-vocab`, `society-politics-vocab`, `business-and-economy-vocab`, `science-environment-vocab`, `arts-culture-vocab`, `academic-lexicon`, `rare-and-literary-lexicon`). The convention defines the default for the rest. | The convention covers the remaining short lines; the 38-id list was not supplied, so the resolver rewrote the ids B named and every "recall in context" line. |
| B3 | accepted | One **recognition-only list** in the map's grading notes (the bundle's `productive = false` set): `relative-jenz-recognition`, `transgressives-recognition`, `literary-and-archaic-forms`, `strong-language-awareness`, `dialect-awareness`, plus the pronunciation concepts `glottal-stop-and-linking`, `connected-speech-reductions`, `moravian-and-bohemian-speech`, `dialect-pronunciation`, `regional-accents`. Productive evidence given to `diminutives`, `prefixed-verbs-meaning`, `word-formation`, `colloquial-syntax`, `common-czech-endings` (resolved toward map rule 2: Common Czech form typed on request or used in an informal Text scene), `everyday-slang-and-loans` and `colloquial-lexicon` (neutral items; offensive ones recognition-only). `literary-and-archaic-forms` row re-described ("the full transgressive paradigm … all recognised"). | Decided on whether natives produce the form and whether a learner should: swearing, dialect and archaic forms are not for use; the rest are. |
| B4 | accepted | Map answer formats: typed single-word or ending answers from A1 (the A1 productive route), free composition from A2. Notes: `no-articles` (error-spotting and tiles), `simple-online-posts` (guided 3-slot template), `typing-czech-diacritics` (10 typed words). | Matches `docs/languages/cs.md` §2.3 formats and gives A1 grammar a productive route the engine accepts. |
| B5 | accepted | Both options: past *-li*/*-ly* and nominative plural *-i*/*-y* taught and graded with their A1 concepts; stem *i*/*y* errors before B1 flagged with a note, not marked wrong. Recorded in the map grading notes, the B1 placement paragraph and the `i-y-spelling` block. | Removes the "graded before taught" gap without moving the listed words below B1. |
| B6 | accepted | Notes §4 names both departures; SYN2015 is the **interim** primary; FrequencyWords used only after normalisation and lemmatisation; roles swap when pool captions reach 2M words (captions primary for A1–B1, SYN2015 the written check); A1–A2 bands provisional until the re-ranking pilot. Owner decision added (notes §5 item 12). | B's reading of both documents is correct (re-read by the resolver). |
| B7 | accepted | Sizes added or normalised (`numbers-time` ~60, `days-months-seasons` ~25, `daily-routine-vocab`, `describing-people`; `word-building` stated as having no target of its own). §2 and §4 state the summed themed sizes (about 960 / 470 / 480 / 690 / 780 / 550) and that the rest of each band is taught through the frequency stream, counted toward the receptive estimate, not level-up. | *(judgement)* consistent with D8 and the concept-based level rule; same resolution as `pl`. |
| B8 | accepted | `tykani-vs-vykani`: mixed agreement recognised at A1, produced and tested in `titles-and-address` (A2) (map description and both notes blocks). `nominative-plural` and `vocative`: A1 mastery limited to forms without alternation plus taught lists. `relative-ktery-and-co` gains prerequisite `adjective-declension-singular` (map table and implementation list). | Moving the test was preferred to adding A1 prerequisites, which would have delayed `introducing-yourself` behind the past tense (disagreement log 5). |
| B9 | partly | `typing-czech-diacritics` block: proof is typed-only on both paths, with a defined typed check; category kept as pronunciation (excluded from level-up), logged as a cross-language decision with `pl`. | Recategorising one language alone would split the shared convention; session 7's STANDARD.md should settle it (open item 7). |
| B10 | accepted | §1 S3 row rewritten as covered; one fade schedule in §3 (stress dot off after A2; length colour and soft hint off after B1); the fade step added to `vowel-length`, `palatal-consonants`, `first-syllable-stress`. | Removes the contradiction. |
| B11 | accepted | Header corrected ("two- or three-word frames named as labels; longer frames described in English"); *nevadilo by vám* replaced by "the conditional of *vadit* with dative *vám*" in the map (table and list) and notes. | `can-do.md` §3. |
| B12 | accepted | §4: figures called line positions, with rank-column values given beside (re-checked today); credit line written. | Recounted by the resolver. |
| B13 | partly | Map evidence legend dated for both days. Notes §2 intro gives the default Sources for every block (PMČ and NA [I]; placement *(judgement)*) instead of 224 separate lines. | A per-block Sources field belongs to the STANDARD.md migration, which is a separate step (open item 10). |
| B14 | accepted | `spisovna-and-obecna-cestina` (A1) re-described to recognise *no*, *tak*, *hele*, *teda* in A1–A2 clips (map and notes); §1 G27 row says production starts at B1. | Gives the tap cards a concept to tag without a new id. |
| R1 (resolver) | — | Map judgement calls 1, 2, 6, 8 and the evidence legend promised a native reviewer, teachers and speakers from Moravia and Silesia; reworded to AI-only checks against named literature. | The session's AI-only rule; neither reviewer flagged it. |

Counts: 34 reviewer findings; 30 accepted, 4 partly (A17, B1, B9, B13), 0 rejected; plus one
resolver finding (R1), fixed.

---

## Disagreement log

1. **A17 (move `two-way-prepositions` to A2) against the author's placement (B1) and notes §5
   item 7.** A: the *na* + accusative/locative split is already taught as A1 chunks. Author: B1
   for the full set. **Outcome:** kept at B1, corrected per A2; its prerequisites are A1–A2, so
   a later move needs no other change. **Open:** settled by the RP-TP A2 and MŠMT B1 grammar
   lists.
2. **A17 (move `reflexive-svuj` to A2) against the author (B1).** **Outcome:** kept at B1.
   **Open:** the same check settles it.
3. **A17 (dates at A1–A2) against the author (B1).** **Outcome:** re-levelled to A2 with an A1
   chunk. **Open (minor):** RP-TP would confirm.
4. **B1 (Say-it lines as a productive route) against `MasteryRule.swift`.** B's example fix
   used Say-it lines. The engine says Say it proves nothing. **Outcome:** that part rejected;
   productive routes are typed answers and Talk/Text scenes only. Not open.
5. **B8: add prerequisites to `tykani-vs-vykani` or move its mixed-agreement test.** B offered
   either. **Outcome (resolver):** the test moved to `titles-and-address`, because adding the
   past tense as a prerequisite would delay `introducing-yourself`. Not open.
6. **B9: recategorise `typing-czech-diacritics`.** B: make it register or vocabulary so it
   counts. Author: pronunciation, as `pl`. **Outcome:** kept, with typed-only proof. **Open:**
   one category for typing concepts across languages (STANDARD.md).
7. **A8 (major) against B11 (minor): clause-level Czech in descriptions and notes.** A listed
   three map clauses as major; B called the notes frames minor. **Outcome:** treated as major
   for anything that ships; the resolver replaced six map clauses and the one notes frame.
   Short lexicalised formulae (*je mi zima*, *prší*, *bolí mě*) and two-word frames are kept as
   labels. **Open (minor):** whether *je mi zima*-type formulae count as sentences under
   `can-do.md` §3 is a cross-language ruling.
8. **Author against B6: which frequency source is primary.** Author: SYN2015 is the only
   licence-clear lemmatised list, and ORTOFON is now ruled out. B: the brief says speech first.
   **Outcome:** interim primary with stated departures and a swap at 2M caption words.
   **Open:** owner decision (notes §5 item 12).
9. **B3 (production for colloquial items) against the author ("production optional").**
   **Outcome:** neutral colloquial vocabulary and Common Czech endings get typed recall and an
   informal-scene use; strong language stays recognition-only. Not open.
10. **A19: whether to keep the three-layer model.** A: *hovorová čeština* is contested.
    **Outcome:** kept as a teaching simplification with a note. **Open (minor):** settled by
    reading the current descriptive literature (Cvrček et al.).
11. **A13, A16, A18 and notes §5 item 9: standard status of forms** (*můžu*/*mohu*, *-uju*/*-uji*,
    *byls*/*ses*, short participle after *být*, *hotovo*). All are [I] from the AI reviewers and
    resolver. **Open:** settled by the ÚJČ *Internetová jazyková příručka* entries, cited.

No finding was rejected outright; only part of B1's suggested fix (Say it) was not followed.

---

## Verdict

**PASS WITH OPEN ITEMS.**

The blocker (A1) and every major finding (A2–A8, B1–B7) have been applied. B1 is resolved
by the evidence convention plus productive routes for the concepts B named; only the per-block
frames for each grammar concept remain, written with the content. The map passes
`validate.py` (224 concepts, 60/45/46/32/24/17, 201 for level-up), and the notes have exactly
one block per concept id in map order. The verdict is not PASS because no Czech reference
inventory was read by anyone, and owner decisions remain.

**Open items:**
1. **Placement verification:** nobody has read RP-TP (Cvejnová et al.) or the MŠMT reference
   level descriptions. Check A1–B1 placements first, especially `numerals-ordinal-and-dates`
   (now A2), `two-way-prepositions` and `reflexive-svuj` (B1), `consonant-and-vowel-alternations`
   and `imperative-full-and-at` (A2), and the cases-as-chunks plan.
2. **Owner decisions:** SYN2015 as interim primary against pool captions first (notes §5 item
   12); share-alike (a CC BY-SA rank table in the app, or server-side ranks only, item 2); the
   lemma counting rule (item 1); OpenSubtitles provenance (item 6); ORTOFON/ORAL commercial
   licence or drop (item 3).
3. **Bundle flags:** `productive = false` for the recognition-only list in the map's grading
   notes, and the FE-21-style exemption for `relative-jenz-recognition`,
   `transgressives-recognition` and `literary-and-archaic-forms`.
4. **Norm checks (ÚJČ handbook):** *můžu*/*mohu*, *-uju*/*-uji*, 2sg *-s* contractions, short
   against long participle after *být*, the Common Czech spellings used on purpose.
5. **Re-ranking pilot** on the top 3,000 lemmas before A1–A2 content is authored (notes §4,
   §5 item 4); the CNC credit line matched to the page's citation text.
6. **Per-block productive frames** for grammar concepts, written with the content (B1).
7. **Category of typing concepts** across languages (pronunciation here and in `pl`): for
   STANDARD.md to settle (B9).
8. **Index:** `docs/curriculum/README.md` still lists cs at 214 (59/40/42/32/24/17). It should
   read 224 (60/45/46/32/24/17), with the cs recognition-only list extended. Outside this
   session's files; left to the integrator.
9. **`docs/languages/cs.md`** (outside this session's files): §2.1 row 1 still hopes for
   commercial ORTOFON counts, the normaliser list lacks 3pl *-aj*/*-ej* and stem *ej*, and §2.2
   item 2 plans "native review of 400 forms", which contradicts the AI-only rule. For its owner.
10. **STANDARD.md migration:** per-concept Sources fields and the five-file layout (B13).

Both reviewers and the resolver are AI. No native speaker checked this work, and none is
promised.
