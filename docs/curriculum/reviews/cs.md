```gate
language: cs
reviewer_a: workflow reviewA:cs 2026-12-09 (linguistic accuracy)
reviewer_b: workflow reviewB:cs 2026-12-09 (pedagogy and completeness)
independent: yes
resolver: workflow resolver:cs 2026-12-09; migrated to STANDARD.md §2.6 by the session 8 migration agent 2026-12-09
findings_a: 20
findings_b: 14
applied: 33
rejected: 0
owner: 1
open: 0
evidence_pass: 2026-12-09
evidence_sources_fetched: 10
evidence_sources_unreachable: 2
evidence_tags_upgraded: 3
evidence_claims_corrected: 2
q2_check: 5 sampled, 0 errors, upgrades stand
```

# Czech (cs): reviews and disagreement log

**Status:** resolver's file, session 8 (languages B), 9 December 2026, migrated the same day to
the shared standard (`docs/languages/STANDARD.md` §2.6). Files reviewed and resolved:
`docs/curriculum/cs.md` (the map) and the interim `docs/curriculum/notes/cs.md`, whose
pronunciation and frequency sections are now `docs/curriculum/phonology/cs.md` and
`docs/curriculum/frequency/cs.md`. Changes made after the reviews are listed at the end
("Post-review changes (migration)").

**Who reviewed.** Both reviewers were AI, and so is the resolver. Each reviewer worked without
seeing the other's findings. **No native speaker of Czech and no Czech linguist checked any of
this work, and none is promised.** Where the AI reviewers could not settle a point, it is logged
below with status `owner` (an owner decision or later check is needed), not hidden.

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
  (224 concepts; 60/45/46/32/24/17; 201 for level-up; 225, 60/46/46/32/24/17 and 202 after the
  migration). A script confirmed 224 notes blocks whose ids, levels, categories and order match the
  implementation list exactly, with no duplicates (225 entries after the migration).

---

## Reviewer A (linguistic accuracy)

Reference inventory used: MŠMT reference level descriptions (A1–B2), RP-TP and Naughton/PMČ,
all from memory [I]; none opened. `validate.py` run: OK.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| A1 | map, notes | notes `accusative-singular`; map row | blocker | Soft feminine *-e* nouns are given as unchanged in the accusative; they take *-i* (*ulice* → *ulici*). Only consonant-final feminines (*-ost*, *-eň* types) stay unchanged. The map row gives only "-a to -u for feminines". Ending tiles would teach a false A1 ending. | applied |
| A2 | map, notes | map and notes `two-way-prepositions` | major | *v* listed as two-way with the accusative for "where to"; spatial motion into a place is *do* + genitive, *v* + accusative only in time and abstract uses. The map now contradicts `motion-to-places`. | applied |
| A3 | notes | notes `reported-speech-pry` | major | *prý* called second-position and "*prý* at the start" listed as an error; *prý* is a sentence particle, not a clitic, and clause-initial *prý* is standard. | applied |
| A4 | map, notes | map and notes `indefinite-and-negative-pronouns` | major | The *-si* series (*kdosi*) called spoken; it is bookish. *nějakej* is not a *-si* form but the Common Czech *-ej* of *nějaký*. | applied |
| A5 | notes | notes `conditional-polite`, `conditional-full`, `past-conditional-and-concession` | major | *byl bych* treated as an error; it is the present conditional of *být*. The past conditional is *byl bych* + a second *-l* form. Correct Czech would be marked wrong. | applied |
| A6 | map, notes | map and notes `consonant-and-vowel-alternations` | major | The fleeting *e* (*pes*/*psa*, *den*/*dne*, *dárek*/*dárku*; inserted *e* in *sester*, *oken*) is missing everywhere, though every *-ek*/*-ec* noun and the A2 diminutives depend on it. | applied |
| A7 | map, notes | map and notes `nominative-plural` | major | Masculine animate *-ové* and *-é* (*synové*, *učitelé*, *občané*) left out; learners will overgeneralise *-i*. | applied |
| A8 | map, notes | map `aby-clauses`, `relative-ktery-and-co`, `aspect-in-narrative-and-commands` | major | Full Czech sentences or clauses (*chci, abys přišel*; *ten kluk, co tam byl*; *nedělej to*) in descriptions that ship, against `can-do.md` §3; notes §0 claims there are none. | applied |
| A9 | notes | notes `instrumental-case-full` | minor | Nominative after *být* for jobs listed as an error; it is the neutral form; the instrumental is formal or marks a role, and is required with *stát se*. | applied |
| A10 | notes | notes `comparative-superlative` | minor | "*než* takes the nominative" is wrong (same case as the compared element); "fr, es: *jako* for than" is an implausible transfer. | applied |
| A11 | map, notes | map `body-vocab`; notes `noun-gender-and-animacy` | minor | *nohy* is a regular plural (only the dual oblique forms are irregular); masculine animates in *-a* and *-e* are not mentioned. | applied |
| A12 | notes | notes `introducing-yourself` | minor | Age frame "*je mi* + number + *let*" ignores *rok* (1) and *roky* (2–4). | applied |
| A13 | map, notes | map `modal-verbs`, `numbers-time`, `adverbs-from-adjectives` | minor | Standard forms presented as spoken: *můžu* is codified standard (*mohu* more formal); *ve tři* is standard; *víc* and *dřív* are standard, *líp* colloquial. | applied |
| A14 | map, notes (§3 now phonology) | map `first-syllable-stress`, notes §2 and §3 | minor | Three different wordings of preposition stress; give one. | applied |
| A15 | map, notes | map and notes `present-conjugation-types` | minor | The *-ne-* (*-nout*, *začít*) and *-je-* (*pít*) types are missing. | applied |
| A16 | map, notes | map and notes `past-tense-l-participle`, `clitic-cluster-order`, `motion-verbs-determinate`, `if-clauses-kdyby-jestli` | minor | Missing: 2sg *-s* contractions (*byls*, *ses*, *sis*); the *po-* future of all one-way motion verbs; spoken *kdybysme*. | applied |
| A17 | map | map placements | minor | Check against RP-TP: dates needed at A1–A2 but `numerals-ordinal-and-dates` is B1; `reflexive-svuj` usually A2; `two-way-prepositions` taught as chunks at A1. | applied |
| A18 | map, notes | notes `transgressives-recognition`; map `passive-participles`, `days-months-seasons`, `letter-sound-correspondence` | minor | Incomplete transgressive endings; *hotovo* is a short adjective, not a participle; garbled "with v and v or ve for days"; "ch, i and y said alike" reads as one sound. | applied |
| A19 | map, notes | map variety section, `spoken-vs-written-czech`, `common-czech-*` | minor | *hovorová čeština* is contested as a variety (codified label; spoken continuum *běžně mluvená čeština*); Common Czech 3pl *-aj*/*-ej* and stem *ej* (*bejt*) missing. | applied |
| A20 | map, notes | map `titles-and-address`, `vocative`, `two-way-prepositions` | minor | No home for *-ová* surnames and name declension; posture verbs of state and change (*sedět*/*sednout si*) missing. | applied |

**Reviewer A overall:** linguistically sound map with the Czech-specific concepts all present;
1 blocker, 7 majors, 12 minors. FAIL until A1–A8 are fixed; PASS WITH OPEN ITEMS expected after,
the open items being placement checks against RP-TP and MŠMT.

---

## Reviewer B (pedagogy and completeness)

Independent checks: `validate.py` OK at 224; 224 `####` blocks, one per id, ids, levels and
categories in map order; all 103 shared ids present; every can-do served; every id in the §1
table exists. Licence re-checked at the source with curl: the CNC comparative-lists page (CC BY
4.0, Michal Křen), the lemma zip (1,273,063 bytes; 126,973 lemmas; 98,386,634 tokens; coverage
figures reproduce), FrequencyWords README and `cs_full` (1,729,647 lines, 243,412,188 tokens),
the LINDAT CNC data agreement (research only; no commercial use of statistics), UD Czech-CAC (CC
BY-SA 4.0) and Simplemma. The licence and share-alike reasoning is correct.

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| B1 | notes | notes §2 | major | No mastery note covers the feed path; the two-day recognition/recall rule and the productive-use rule are never stated; some grammar has no productive route (`clitic-second-position` tiles only; `diminutives`, `prefixed-verbs-meaning`, `word-formation` by recognition only). | applied |
| B2 | notes | notes, 38 blocks | major | Bare scores with no item type ("8 of 10", "80% correct in 20 items", "rubric", "recall in context"). | applied |
| B3 | map, notes | notes; map grading notes | major | Recognition-only status inconsistent: five ids in the map, more in practice (`diminutives`, `prefixed-verbs-meaning`, `word-formation`, `colloquial-syntax`, `common-czech-endings` "production optional"), contradicting map rule 2 and the `literary-and-archaic-forms` row ("Productive transgressives"); cannot be loaded into the `productive` flag. | applied |
| B4 | map, notes | notes A1 blocks; map answer formats | major | A1 mastery asks for free writing (`no-articles`, `simple-online-posts`, `typing-czech-diacritics`) while the map allows free typing only from A2. | applied |
| B5 | map, notes | `i-y-spelling` (B1) | major | *i*/*y* graded from A1 (brief §2.3) and needed for past *-li*/*-ly* at A1, but taught at B1. | applied |
| B6 | notes §4 (now frequency) | notes §4 | major | SYN2015 (written) made primary, and raw FrequencyWords used, departing from the brief ("real speech first", pool captions primary, OpenSubtitles check only) and `vocabulary-frequency-plan.md` §1.3(6) without saying so; A1–A2 bands rest on written Czech. | applied |
| B7 | notes | notes vocabulary blocks | major | 16 blocks without a size target; themed sizes do not add up to the level targets; the remainder's route is not stated. | applied |
| B8 | map, notes | map prerequisites; notes | minor | `tykani-vs-vykani` (A1) tested on mixed agreement that needs the past tense and adjective agreement; `nominative-plural` and `vocative` need alternations taught at A2; `relative-ktery-and-co` lacks `adjective-declension-singular`. | applied |
| B9 | map, notes | `typing-czech-diacritics` | minor | As pronunciation it would be proven by Say it on the feed (cannot test typing) and is excluded from level-up although it serves writing can-dos. | owner |
| B10 | notes §1, §3 (now map checklist, phonology) | notes §1 S3, §3 | minor | S3 marked N/A although three reading aids exist; two contradicting fade points. | applied |
| B11 | notes | notes header and blocks | minor | Header claims chunks are referred to by id; clause-like frames appear, *nevadilo by vám* at the limit of `can-do.md` §3. | applied |
| B12 | notes §4 (now frequency) | notes §4 | minor | "Ranks" are TSV line positions, not the rank column; the promised CNC credit line is not written. | applied |
| B13 | map, notes | map legend; notes | minor | Map legend dated 8 December only; STANDARD.md wants a Sources field per concept. | applied |
| B14 | notes, map | notes §1 G27 | minor | Lowest particle concept is B1, but *no*, *tak*, *hele*, *teda* are in every A1–A2 clip with no concept to tag. | applied |

**Reviewer B overall:** no blockers, 7 majors, 7 minors; PASS WITH OPEN ITEMS once B1–B7 are
resolved or logged.

---

## Disagreement log

Every rejected finding (none outright; part of B1's suggested fix, row 4) and every point where
the reviewers disagreed or the resolver left something unsettled. Status `resolved` or `owner`;
an `owner` row is also an item in the map's "Judgement calls to verify" (numbers 11–23). The
interim log had items marked open; at the migration each became an `owner` row, and the open
items of the interim verdict were added as rows 12–19.

| # | topic | reviewer A | reviewer B | resolution | reason | status |
|---|---|---|---|---|---|---|
| 1 | Level of `two-way-prepositions` (A17) | move to A2: the *na* + accusative/locative split is already taught as A1 chunks | not raised | kept at B1 (author), description corrected per A2 | its prerequisites are A1–A2, so a later move needs no other change; the RP-TP A2 and MŠMT B1 grammar lists decide, and nobody has read them | owner (map judgement call 11) |
| 2 | Level of `reflexive-svuj` (A17) | usually A2 | not raised | kept at B1 | the same check settles it | owner (map judgement call 11) |
| 3 | Where dates belong (A17) | dates are needed at A1–A2; `numerals-ordinal-and-dates` at B1 is late | not raised | re-levelled to A2, with an A1 chunk in `days-months-seasons` | RP-TP would confirm | owner (map judgement call 12) |
| 4 | Say it as a productive route (B1) | not raised | example fix used Say-it lines | that part rejected; productive routes are typed answers and Talk or Text scenes only | `MasteryRule.swift` and `FeedProving.swift`: Say it proves nothing | resolved |
| 5 | B8: prerequisites for `tykani-vs-vykani` or move its mixed-agreement test | not raised | either | the test moved to `titles-and-address` (A2) | adding the past tense as a prerequisite would delay `introducing-yourself` | resolved |
| 6 | B9: category of `typing-czech-diacritics` | not raised | make it register or vocabulary so it counts | kept as pronunciation (as `pl`), with typed-only proof | one category for typing concepts across languages; `docs/languages/STANDARD.md` does not settle it | owner (map judgement call 14) |
| 7 | Clause-level Czech in descriptions and notes (A8 against B11), and lexicalised formulae | major: three map clauses | minor: notes frames | severity treated as major for anything that ships; six map clauses and one notes frame replaced; short lexicalised formulae (*je mi zima*, *prší*, *bolí mě*) and two-word frames kept as labels | whether such formulae count as sentences under `can-do.md` §3 is a cross-language ruling | owner (map judgement call 15) |
| 8 | Which frequency source is primary (author against B6) | not raised | the brief says speech first; `vocabulary-frequency-plan.md` §1.3(6) | SYN2015 interim primary with stated departures; roles swap at 2M pool-caption words | an owner decision against two Okiri documents (`docs/curriculum/frequency/cs.md`) | owner (map judgement call 16) |
| 9 | B3: production of colloquial items against "production optional" | not raised | recognition-only status inconsistent | neutral colloquial vocabulary and Common Czech endings get typed recall and an informal-scene use; strong language, dialect and archaic forms stay recognition only | whether natives produce the form and whether a learner should | resolved |
| 10 | A19: keep the three-layer model | *hovorová čeština* is contested | not raised | kept as a teaching simplification with a note | the current descriptive literature (Cvrček et al.) decides | owner (map judgement call 17) |
| 11 | Standard status of forms (A13, A16, A18; interim notes §5 item 9) | *můžu*/*mohu*, *-uju*/*-uji*, *byls*/*ses*, short participle after *být*, *hotovo*, all [I] | not raised | applied as [I] | the ÚJČ *Internetová jazyková příručka* entries must be cited | owner (map judgement call 18) |
| 12 | Other AI-only placements (interim verdict item 1) | not raised | not raised | `consonant-and-vowel-alternations` and `imperative-full-and-at` at A2, the cases-as-chunks plan, and `vedet-znat-umet` at A2 (added at the migration) kept | nobody has read RP-TP or the MŠMT descriptions | owner (map judgement call 13) |
| 13 | Licence and product decisions (interim verdict item 2; interim notes §5 items 1–3, 5, 6) | not raised | B: licence reasoning correct | share-alike, lemma counting rule, OpenSubtitles provenance, ORTOFON/ORAL commercial licence, Simplemma data licences left to the owner | licence and product choices | owner (map judgement call 19) |
| 14 | Bundle flags (interim verdict item 3) | not raised | B3: recognition-only concepts must be declared | one list in the map's grading notes; FE-21-style exemption requested for three grammar concepts | an owner rule (FE-21) | owner (map judgement call 20) |
| 15 | Re-ranking pilot and the CNC credit line (interim verdict item 5) | not raised | B12 | credit line matched to the page's citation text at the migration [V]; the pilot on the top 3,000 lemmas still to run | the pilot needs the subtitle lemmatisation built | owner (map judgement call 21) |
| 16 | Per-concept productive frames for grammar concepts (B1 remainder; interim verdict item 6) | not raised | per-block rewrite | one evidence convention maps every block onto `MasteryRule`; frames written with the content | session 6 owns lesson generation (STANDARD §4.3) | owner (map judgement call 22) |
| 17 | Index `docs/curriculum/README.md` counts (interim verdict item 8) | not raised | not raised | left to the integrator; now 225 (60/46/46/32/24/17) | outside this session's files | owner (map judgement call 23) |
| 18 | `docs/languages/cs.md` (interim verdict item 9) | A19 (normaliser list) | B6 (frequency principle) | left to its owner: §2.1 row 1, the normaliser list, the "native review of 400 forms" plan | outside this session's files | owner (map judgement call 23) |
| 19 | STANDARD.md migration (B13; interim verdict item 10) | not raised | per-concept Sources field | done at this migration: five files, Sources on every entry | `docs/languages/STANDARD.md` | resolved |

No finding was rejected outright. The only blocker (A1) was applied, so no concept is pending.

---

## Resolution detail (resolver, 9 Dec 2026)

The resolver's table as written before the migration; "partly" there corresponds to `applied`
with a logged remainder (A17, B1) or `owner` (B9) in the tables above, and B13 was completed by
the migration.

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

## Post-review changes (migration)

Made at the migration to `docs/languages/STANDARD.md` on 9 December 2026 by the session 8
migration agent. **Neither reviewer saw these.** The interim verdict was PASS WITH OPEN ITEMS; its
only blocker (A1, the soft feminine accusative) had already been applied by the resolver, and the
migration re-checked the map row and implementation line (*-e* → *-i*, consonant-final feminines
unchanged). No blocker is outstanding and no concept is pending; nothing below reverses a reviewed
decision.

1. **New concept `vedet-znat-umet`** (A2, vocabulary; prerequisites `modal-verbs`,
   `accusative-singular`): *vědět*, *znát*, *umět* against *moct*. The universal domain
   `v-confusable-verbs` names the know/know contrast, and Czech had no concept for it. Map row,
   implementation list, level bullets, placement paragraph and totals updated (225 concepts, 202
   for level-up; A2 46); notes entry written; `validate.py` OK. Placement is AI judgement (map
   judgement call 13).
2. **Map: `## Completeness checklist`** with the ```` ```coverage ```` block: a row for each of the
   65 domains of STANDARD §3.3 (none `n/a`; where Czech lacks the French category, the row names
   the concepts that teach how Czech does without it), six `specific` rows, no `shared:` rows (all
   103 shared ids are in the map). The interim completeness table's language-specific needs and
   the reading-aids note moved with it. Judgement calls 11–23 added (the former open items) and a
   migration note in the header.
3. **Notes reformatted to the five standard fields.** New text, all [I]: the Use line of every
   vocabulary (42) and pronunciation (23) entry; the Pitfalls line of the 42 vocabulary, 23
   pronunciation and 69 phrasing and register entries that had none; every Sources line (from the
   map's Source column, with tags). Existing lines were moved, not rewritten; cross-references to
   the old §3 and §4 now point to the phonology and frequency files.
4. **Phonology file** (from interim notes §3 and the pronunciation blocks). New: the inventory
   checked against Šimáčková, Podlipský and Chládková (2012), the JIPA illustration of Czech, read
   today [V]: IPA tables, unaspirated *p t k*, non-retroflex post-alveolars, *ř* as a trilled
   fricative that behaves as an obstruent, the Bohemian–Moravian differences (glottal stop against
   voiced resyllabification, high front vowels by quality or by length, *í*/*ý* for *é*), fast-speech
   simplifications, and the minimal pairs and single words quoted from it. **One correction:** the
   interim notes said *v* "assimilates but does not trigger voicing" [I]; JIPA 2012 says it does
   not trigger it inside a word but does across a word boundary (always in Moravia, about half the
   time in Bohemia); the phonology file now says so. The TTS risk list in "Speech technology notes"
   is new and [I] ("not measured").
5. **Frequency file** (from interim notes §4). The CC BY 4.0 legal code, the CNC comparative-lists
   page, the FrequencyWords README and the LINDAT CNC data agreement were re-read today [V]; the
   SYN2015 lemma zip was re-downloaded, pinned by sha256 and recounted (126,973 lemmas, 98,386,634
   tokens, coverage 63.5 / 72.0 / 76.8 / 82.5 / 87.0 / 90.3%, the same as the interim figures). The
   primary is unchanged and passes the licence rule. The credit line now matches the page's
   citation text (part of log row 15). New and *(judgement)*: the consolidated source table, the
   hand-pinned lists, the clitic-splitting rule, band edges (as French) and the band-to-concept
   plan.
6. **This file**: the findings tables were put in the standard columns; outcomes A17 and B1
   (formerly "partly") are `applied` with their remainders logged (rows 1–3, 4, 16), B13 is
   `applied` (completed by this migration), B9 is `owner` (row 6); the log took the standard
   columns and statuses, and the open items of the interim verdict became rows 12–19.

---

## Interim verdict (before the migration)

Kept as written by the resolver. At the migration every open item below became an `owner` row of
the disagreement log (rows 1–3 and 6–18) and a map judgement call (11–23), or was done (item 10,
row 19); none is open.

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

---

## Post-migration check (reviewer C)

**Who and what.** A third independent AI checker (lens: linguistic accuracy and evidence honesty),
9 December 2026, given only `docs/languages/STANDARD.md` §2 and the material listed under
"Post-review changes (migration)" above; it did not re-open the findings of reviewers A and B.
No native speaker or Czech linguist took part.

**What was checked.**
- The new concept `vedet-znat-umet`: map row, implementation line, placement (A2) and
  prerequisites (`modal-verbs`, `accusative-singular`, both A1), coverage row
  `v-confusable-verbs` and the notes entry. Correct for Czech; placement stays AI judgement (map
  judgement call 13). The notes entry's Pitfalls line had wrong native-language claims (C2).
- The `## Completeness checklist` coverage block: all 71 rows read against Czech grammar [I]; no
  false claim found (for example no subjunctive, no sequence of tenses, no future perfect, the
  pluperfect only literary, *-oucí*/*-ící* participles, *totiž* never clause-initial).
- Notes text written at the migration: the Use and Pitfalls lines of all 136 vocabulary,
  pronunciation, phrasing and register entries were read, and, prioritising grammar, the Form and
  Pitfalls lines of the 45 A1–A2 grammar entries (moved, not rewritten) were read for drift.
  Three wrong native-language claims corrected (C1–C3); no invented Czech sentence found; the
  new Sources lines are honestly tagged ([I] for every unread reference, [V-doc] for Okiri files).
- Phonology: the IPA tables and every [V] statement re-read against the JIPA 2012 PDF, downloaded
  again today from http://www.fon.hum.uva.nl/katerina/documents/illustration-of-Czech.pdf [V, 9 Dec
  2026]. The consonant chart, the commutation words (*rád*/*řád*, *ťápota*, *ďábel*, *ňadra*,
  *chápat*, *hádka*, *cár*, *čáp*), the vowel words (*syt*/*sít*), *uhel*/*úhel*, *plocha*/*plochá*,
  *moře*/*do moře*, *vlk*, *kopr*, *pstruh*, *mzda*, *pták*, *lpět*, *dbát*, *která*, *jednou*,
  *hodně*, *závod aut*, *bez dechu*/*bez tebe*, *prosba*, *lebka*, *k lesu*, *vplout*, *tvar*,
  *sval*, *kouř*, *přes*, *oči*/*voči*, *malé*/*malý*, *délka*/*dýlka*, the 1.3 and 1.7 duration
  ratios, the 3.5 frequency ratio and the *v* correction (log item 4 of the migration) are all in
  the article as quoted. Every quoted minimal pair is a real pair of real words. Two
  descriptions were inexact (C4, C5).
- Frequency: the primary did not change (SYN2015 lemma file, CC BY 4.0). Re-checked today with
  curl [V, 9 Dec 2026]: the CC BY 4.0 legal code at
  https://creativecommons.org/licenses/by/4.0/legalcode.en (HTTP 200; the grant to "reproduce
  and Share … and produce, reproduce, and Share Adapted Material" and the §3(a) retention list
  are there; no NonCommercial term); the CNC comparative-lists page (HTTP 200; "Toto dílo
  podléhá licenci Creative Commons CC BY 4.0 International — Michal Křen" and the citation text
  quoted in the file); the lemma zip re-downloaded: sha256
  4536f9ac59b373f15eb002ae7befe9a4a6700a9c5b5c2b8aa80bbebd1c35fa4f, 1,273,063 bytes, 126,973
  lines, 98,386,634 tokens, coverage 63.5 / 72.0 / 76.8 / 82.5 / 87.0 / 90.3% at 1k / 2k / 3k /
  5k / 8k / 12k, and *vědět*, *znát*, *umět* on lines 55, 218 and 391 [V computed]. The gate
  values `commercial_use: yes` and `share_alike: no` are accurate. No finding (C6).

| # | file | concept or section | severity | finding | outcome |
|---|---|---|---|---|---|
| C1 | notes | `days-months-seasons` (Pitfalls, written at the migration) | minor | "en, fr: capital letters carried over": French writes days and months in lower case, as Czech does; only en transfers capitals among the six native languages served. | applied: en only, with fr, es, pt-BR named as lower-case |
| C2 | notes | `vedet-znat-umet` (Pitfalls, new entry) | major | "en, zh-Hans, hi: one verb for know" is false for zh-Hans (*zhīdào* / *rènshi* / *huì* roughly match *vědět* / *znát* / *umět*) and only half true for hi; the fr/es/pt-BR error named (*moct* for a skill) is the English transfer, while the Romance transfer is *savoir*/*saber* + infinitive carried over as *vědět* + infinitive. | applied: Pitfalls line rewritten per language (new claims about hi and zh-Hans tagged [I]); Sources line notes the correction |
| C3 | notes | `health-vocab` (Pitfalls, written at the migration) | minor | "en, es, fr: the person in the nominative with *bolet*": es (and pt-BR) use a dative experiencer (*me duele*, *me dói*), so their transfer is the dative *mi*, not the nominative. | applied: en, fr nominative; es, pt-BR dative |
| C4 | phonology | Inventory, vowel table (*í*, *ý*, Bohemian column) | minor | Given as iː; JIPA 2012 deliberately does not give the Bohemian long high front vowel the full length mark (only about 1.3 times as long; quality carries the contrast). | applied: cell reworded to say so |
| C5 | phonology | `vowel-length`, `vowel-length-contrasts` (Minimal pairs) | minor | *plocha* / *plochá* called "a case-ending contrast"; in JIPA 2012 it is the noun 'area' against the adjective 'flat (f)', two different words. The pair is a real minimal pair and stays. | applied: description corrected in both entries |
| C6 | frequency | gate block, Sources, Checks | — | Primary unchanged; licence, commercial-use and share-alike claims, checksum, counts, coverage and the three `vedet-znat-umet` line positions all reproduce today. | applied (no change needed) |
| C7 | phonology, notes | Prosody (intonation); `intonation-patterns` Common errors and Pitfalls | minor | The yes/no rise-fall is called Bohemian [I]; JIPA 2012 does not cover intonation, and the checker could not settle whether the cadence is regional or general Czech. Text left as is, tagged [I]. | owner (map judgement call 24) |

**Result.** 7 rows: 5 corrections applied, 1 check with no change, 1 `owner`. No blocker, no
concept added, renamed, re-levelled or deleted, no open item. The gate counts above are those of
reviewers A and B and are unchanged; open stays 0. No owner row of the disagreement log asked for
this check, so none was removed.

---

## Evidence pass (sources fetched)

Evidence pass of 9 December 2026 (STANDARD ground rules): the external sources the five Czech
files cite were fetched and read; a tag was upgraded only where the fetched text states the claim.
Existing [V] tags whose sources were re-read were also re-dated and given the full tag form
(8 such retags, not counted as upgrades). Dankovičová (1997) is the earlier JIPA illustration; the
file's inventory rests on the 2012 illustration, which updates it.

| # | source | URL | result | claims checked | upgraded | corrected |
|---|---|---|---|---|---|---|
| 1 | Šimáčková, Podlipský, Chládková (2012), "Czech spoken in Bohemia and Moravia", JIPA 42(2) 225–232 | http://www.fon.hum.uva.nl/katerina/documents/illustration-of-Czech.pdf | fetched 2026-12-09 (PDF, text extracted) | consonant and vowel tables; prevoicing, non-retroflex sibilants, /r̝/ as obstruent, syllabic r/l, final devoicing, assimilation, *v*, glottal stop, stress, rhythm, 1.3 and 1.7 length ratios, all quoted words; *ů*; *ý/í* for *é* | 1 | 1 |
| 2 | CC BY 4.0 legal code | https://creativecommons.org/licenses/by/4.0/legalcode.en | fetched 2026-12-09 | §2(a)(1) grant, §3(a)(1) attribution, no NC, no share-alike | 0 | 0 |
| 3 | CNC comparative frequency lists (SYN2000 to SYN2015) | https://wiki.korpus.cz/doku.php/seznamy:srovnavaci_seznamy | fetched 2026-12-09 | licence line, 100 million words per corpus, eight columns, frequency at least 10, page date 2016-09-14, citation text | 0 | 0 |
| 4 | CNC ORTOFON page | https://wiki.korpus.cz/doku.php/en:cnk:ortofon | fetched 2026-12-09 | v3 tokens 2,976,742, 243 h, 1,121 speakers, two-tier transcription | 0 | 0 |
| 5 | Čermák and Křen, *A Frequency Dictionary of Czech* (Routledge) | https://routledge.com/9780415576628 | fetched 2026-12-09 | 5,000 words, 2011, 296 pages, print and eBook, 100-million-word corpus | 2 | 0 |
| 6 | Azure Speech language support | https://learn.microsoft.com/en-us/azure/ai-services/speech-service/language-support | fetched 2026-12-09 | pronunciation assessment list of 33 locales has no cs-CZ | 0 | 0 |
| 7 | Internetová jazyková příručka (ÚJČ) | https://prirucka.ujc.cas.cz | fetched 2026-12-09 | site exists, run by the ÚJČ, has a Výslovnost chapter; no pronunciation claim of the files was checked against an article | 0 | 0 |
| 8 | MVČR, Czech language exam | https://mvcr.cz/npo/clanek/czech-language-exam.aspx | fetched 2026-12-09 (archived page) | exam certificate required for permanent residence; no level or date stated | 0 | 1 |
| 9 | Čeština pro cizince, exam portal | https://cestina-pro-cizince.cz/trvaly-pobyt/en/ | fetched 2026-12-09 | the permanent-residence exam is the A2 exam; date not stated | 0 | (see row 8) |
| 10 | Government Regulation 31/2016 (extra check, not cited) | https://www.zakonyprolidi.cz/cs/2016-31 | fetched 2026-12-09 | §2: level at least A2 of the CEFR; no start date | 0 | 0 |
| 11 | MŠMT reference levels for Czech as a foreign language (A1, A2, B1, B2) | https://msmt.gov.cz/vzdelavani/skolstvi-v-cr/referencni-urovne-pro-cestinu-jako-cizi-jazyk | unreachable: page returns only its title (content loaded by script) with WebFetch and curl | none | 0 | 0 |
| 12 | Dankovičová (1997), "Czech", JIPA 27(1–2) 77–80 | https://doi.org/10.1017/S0025100300005442 | unreachable (text): Cambridge landing page read (bibliography confirmed), article body paywalled | bibliographic details only | 0 | 0 |

Tags upgraded from [I] to [V]: `cs.md` Vocabulary targets, Frequency Dictionary "5,000 most
frequent words"; `frequency/cs.md` source table, same row, corpus and format; `phonology/cs.md`
Connected speech, *ý*/*í* for *é* in Common Czech sound changes.

| # | file | concept or section | before | after | source |
|---|---|---|---|---|---|
| 1 | phonology | Sound and spelling, *ů* = *ú* | "JIPA 2012 lists both as /uː/ [V]" | [I]; JIPA 2012's vowel table lists only *ú* (*úd*) and does not mention *ů* (downgrade) | Šimáčková et al. (2012), p. 229 |
| 2 | map | Reference descriptions, RP-TP | "Since 1 September 2021 the permanent-residence exam is at A2 [V, Ministry of the Interior]" | A2 stays [V Čeština pro cizince portal]; the date 1 September 2021 is [I] (downgrade: neither fetched page states it) | cestina-pro-cizince.cz/trvaly-pobyt/en/, mvcr.cz page |

No row of the disagreement log was contradicted; no new log row was needed.

## Q2 spot-check (Fable 5.1, 2026-12-09)

**Q2: 5 sampled, 0 errors, upgrades stand.** Claims upgraded by the evidence pass were listed by diff of the four content files between `d0240afd` and the branch head (14 new `[V]`/`[V-att]` tags, duplicates on one line counted separately); sample = `random.Random("Q2-cs-2026-12-09").sample`, at least 10 % and at least 5. Each cited source was re-fetched by the checker itself with curl (WebFetch was not available in the session); PDFs were read with pdftotext or rendered to images; Wikipedia pages as raw wikitext. Error = the fetched text does not state the tagged claim or the cited section. Gate: at most 5 % errors.

| # | file:line | tag (short) | result | what the source says |
|---|---|---|---|---|
| 0 | `cs.md:114` | [V Internetová jazyková příručka, prirucka.ujc.cas.cz, read … | hold | prirucka.ujc.cas.cz: Ústav pro jazyk český AV ČR; chapter 'Výslovnost' |
| 1 | `cs.md:133` | [V Čeština pro cizince, cestina-pro-cizince.cz/trvaly-pobyt/… | hold | cestina-pro-cizince.cz/trvaly-pobyt/en: A2 exam for permanent residence; links Government Regulation 31/2016 |
| 5 | `cs.md:582` | [V Routledge product page, routledge.com/9780415576628, read… | hold | Routledge page: 5,000 most frequently used words |
| 7 | `cs.md:630` | [V Azure Speech language support, learn.microsoft.com/en-us/… | hold | Azure language-support page: pronunciation-assessment table lists 33 locales, cs-CZ not among them ('English to 32 more languages') |
| 12 | `frequency/cs.md:52` | [V Routledge product page, routledge.com/9780415576628, read… | hold | Routledge page: based on a 100 million word corpus |
